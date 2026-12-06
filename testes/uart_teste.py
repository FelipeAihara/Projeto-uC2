"""Infraestrutura dos testes: o PC no papel da outra placa.

Abre a porta serial da FRDM-KL25Z (UART0, pelo DAPLink), reseta a placa,
envia bytes, espera respostas e grava a conversa como evidência, com o tempo
e a direção de cada trecho.

A porta vem da variável de ambiente PORTA_PLACA (padrão: COM15). Só um
programa por vez pode abrir a porta: feche o Serial Monitor antes de testar.

O reset usa o pino de reset da placa, acionado pelo probe com o LinkServer
(`probe '#1' wiretimedreset`). O break na serial, testado primeiro, não reseta
esta placa (CT0). O caminho do LinkServer vem de LINKSERVER, ou do mais novo
em C:/NXP.
"""
import glob
import os
import re
import subprocess
import time
from datetime import datetime
from pathlib import Path

import serial

PORTA = os.environ.get("PORTA_PLACA", "COM15")
BAUD = 115200
RAIZ = Path(__file__).resolve().parent.parent
EVIDENCIAS = RAIZ / "docs" / "evidence"


def _linkserver() -> str:
    if os.environ.get("LINKSERVER"):
        return os.environ["LINKSERVER"]
    candidatos = sorted(glob.glob("C:/NXP/LinkServer_*/LinkServer.exe"))
    if not candidatos:
        raise RuntimeError("LinkServer não encontrado: defina LINKSERVER")
    return candidatos[-1]


def _visivel(dados: bytes) -> str:
    """Texto com \\r, \\n e bytes não imprimíveis à mostra."""
    texto = dados.decode("latin-1")
    texto = texto.replace("\\", "\\\\").replace("\r", "\\r").replace("\n", "\\n")
    return "".join(c if 32 <= ord(c) < 127 or c == "\\" else f"\\x{ord(c):02x}"
                   for c in texto)


class Conversa:
    """Uma sessão com a placa. Tudo que passa pela porta fica registrado."""

    def __init__(self, porta: str = PORTA):
        self.porta = porta
        self.ser = serial.Serial(porta, BAUD, timeout=0.02)
        self.t0 = time.monotonic()
        self.registro = []           # (tempo, "PC -> placa" ou "placa -> PC", bytes)
        self.recebido = bytearray()  # o que chegou desde o último limpar()

    def agora(self) -> float:
        return time.monotonic() - self.t0

    def _ler_disponivel(self) -> bytes:
        dados = self.ser.read(self.ser.in_waiting or 1)
        if dados:
            self.registro.append((self.agora(), "placa -> PC", dados))
            self.recebido += dados
        return dados

    def limpar(self):
        """Esquece o que já chegou (o registro continua com tudo)."""
        self.recebido.clear()

    def resetar(self, espera: float = 2.0):
        """Reseta a placa pelo pino de reset (LinkServer, pelo probe da placa).

        O que a placa imprimir enquanto o LinkServer roda fica no buffer da
        porta e é lido depois, então o boot não se perde.
        """
        self.limpar()
        self.registro.append((self.agora(), "PC -> placa", b"<reset pelo pino de reset>"))
        subprocess.run([_linkserver(), "probe", "#1", "wiretimedreset", "50"],
                       capture_output=True, timeout=30, check=True)
        self.ouvir(espera)

    def enviar(self, dados: bytes, pausa_por_byte: float = 0.0):
        """Envia os bytes. Com pausa_por_byte > 0, envia um por vez."""
        if pausa_por_byte <= 0:
            self.registro.append((self.agora(), "PC -> placa", dados))
            self.ser.write(dados)
            return
        for b in dados:
            self.registro.append((self.agora(), "PC -> placa", bytes([b])))
            self.ser.write(bytes([b]))
            time.sleep(pausa_por_byte)

    def ouvir(self, segundos: float) -> bytes:
        """Lê tudo que chegar durante o tempo pedido."""
        fim = time.monotonic() + segundos
        inicio = len(self.recebido)
        while time.monotonic() < fim:
            self._ler_disponivel()
        return bytes(self.recebido[inicio:])

    def esperar(self, padrao: str, timeout: float):
        """Espera o padrão (regex) aparecer no que chegou. Retorna o match ou None."""
        fim = time.monotonic() + timeout
        regex = re.compile(padrao.encode("latin-1"))
        while True:
            achou = regex.search(self.recebido)
            if achou or time.monotonic() >= fim:
                return achou
            self._ler_disponivel()

    def linhas(self) -> list:
        """O que chegou desde o último limpar(), em linhas, sem \\r."""
        texto = self.recebido.decode("latin-1").replace("\r", "")
        return [linha for linha in texto.split("\n") if linha]

    def salvar(self, caminho: Path, titulo: str, resultado: str = ""):
        """Grava a conversa como evidência."""
        caminho.parent.mkdir(parents=True, exist_ok=True)
        with open(caminho, "w", encoding="utf-8", newline="\n") as f:
            f.write(f"# {titulo}\n")
            f.write(f"# {datetime.now():%Y-%m-%d %H:%M:%S}, porta {self.porta}, "
                    f"{BAUD} bps\n")
            if resultado:
                f.write(f"# Resultado: {resultado}\n")
            f.write("\n")
            for t, direcao, dados in self.registro:
                f.write(f"[{t:8.3f} s] {direcao}: \"{_visivel(dados)}\"\n")

    def fechar(self):
        self.ser.close()
