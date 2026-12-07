"""Infraestrutura dos testes: o PC conduz as duas placas da bancada.

Cada FRDM-KL25Z tem um DAPLink, que dá ao PC uma porta serial USB (a UART0 da
placa) e uma sonda de depuração. Este módulo acha cada placa pelo número de
série do DAPLink, abre a porta serial dela, reseta a placa, envia bytes,
espera respostas e grava a conversa como evidência, com o tempo e a direção
de cada trecho.

As placas se chamam A e B (seção 2.3 do README). O número de série de cada
uma vem das variáveis de ambiente SERIE_PLACA_A e SERIE_PLACA_B; o padrão são
as placas desta bancada. A COM não identifica a placa: o número muda de um
computador para outro e com a ordem em que as placas entram no USB. Só um
programa por vez pode abrir uma porta: feche o Serial Monitor antes de testar.

O reset usa o pino de reset da placa, acionado pela sonda da própria placa
com o LinkServer (`probe <série> wiretimedreset`). Com a sonda escolhida pela
série, só a placa pedida reseta (CT0c). O break na serial, testado primeiro,
não reseta esta placa (CT0). O caminho do LinkServer vem de LINKSERVER, ou do
mais novo em C:/NXP.
"""
import glob
import os
import re
import subprocess
import time
from datetime import datetime
from pathlib import Path

import serial
from serial.tools import list_ports

BAUD = 115200
RAIZ = Path(__file__).resolve().parent.parent
EVIDENCIAS = RAIZ / "docs" / "evidence"

# Número de série do DAPLink de cada placa. O Windows e o LinkServer mostram o
# mesmo número (o LinkServer, em minúsculas).
SERIES = {
    "A": os.environ.get("SERIE_PLACA_A", "0200000026284E450028900666A40029CCA1000097969900"),
    "B": os.environ.get("SERIE_PLACA_B", "0200000026284E450005900666A4001CCCA1000097969900"),
}
VID_PID_DAPLINK = (0x0D28, 0x0204)


def _linkserver() -> str:
    if os.environ.get("LINKSERVER"):
        return os.environ["LINKSERVER"]
    candidatos = sorted(glob.glob("C:/NXP/LinkServer_*/LinkServer.exe"))
    if not candidatos:
        raise RuntimeError("LinkServer não encontrado: defina LINKSERVER")
    return candidatos[-1]


def placas_no_usb() -> dict:
    """Número de série -> COM de cada DAPLink ligado no USB."""
    return {p.serial_number.upper(): p.device
            for p in list_ports.comports()
            if (p.vid, p.pid) == VID_PID_DAPLINK and p.serial_number}


def porta_da_placa(placa: str) -> str:
    """A COM da placa A ou B, achada pelo número de série."""
    serie = SERIES[placa].upper()
    portas = placas_no_usb()
    if serie not in portas:
        raise RuntimeError(f"a placa {placa} (série {serie}) não está no USB. "
                           f"DAPLinks no USB: {portas or 'nenhum'}")
    return portas[serie]


def _visivel(dados: bytes) -> str:
    """Texto com \\r, \\n e bytes não imprimíveis à mostra."""
    texto = dados.decode("latin-1")
    texto = texto.replace("\\", "\\\\").replace("\r", "\\r").replace("\n", "\\n")
    return "".join(c if 32 <= ord(c) < 127 or c == "\\" else f"\\x{ord(c):02x}"
                   for c in texto)


def salvar_conversas(caminho: Path, titulo: str, conversas: list, resultado: str = ""):
    """Grava a conversa com uma ou mais placas como evidência, em ordem de tempo.

    Para os tempos serem comparáveis, as conversas precisam usar o mesmo
    relógio (o mesmo t0).
    """
    caminho.parent.mkdir(parents=True, exist_ok=True)
    trechos = sorted((trecho for c in conversas for trecho in c.registro),
                     key=lambda trecho: trecho[0])
    placas = ", ".join(f"placa {c.placa} (série {c.serie}, {c.porta})" for c in conversas)
    with open(caminho, "w", encoding="utf-8", newline="\n") as f:
        f.write(f"# {titulo}\n")
        f.write(f"# {datetime.now():%Y-%m-%d %H:%M:%S}, {placas}, {BAUD} bps\n")
        if resultado:
            f.write(f"# Resultado: {resultado}\n")
        f.write("\n")
        for t, direcao, dados in trechos:
            f.write(f"[{t:8.3f} s] {direcao}: \"{_visivel(dados)}\"\n")


class Conversa:
    """Uma sessão com uma placa. Tudo que passa pela porta fica registrado.

    Duas conversas podem usar o mesmo relógio (t0), para o registro de uma
    placa poder ser comparado com o da outra.
    """

    def __init__(self, placa: str = "A", t0: float = None):
        self.placa = placa
        self.serie = SERIES[placa]
        self.porta = porta_da_placa(placa)
        self.ser = serial.Serial(self.porta, BAUD, timeout=0.02)
        self.t0 = time.monotonic() if t0 is None else t0
        self.registro = []           # (tempo, "origem -> destino", bytes)
        self.recebido = bytearray()  # o que chegou desde o último limpar()

    def agora(self) -> float:
        return time.monotonic() - self.t0

    def ler_disponivel(self) -> bytes:
        """Lê o que já chegou à porta. Se nada chegou, espera até 20 ms."""
        dados = self.ser.read(self.ser.in_waiting or 1)
        if dados:
            self.registro.append((self.agora(), f"placa {self.placa} -> PC", dados))
            self.recebido += dados
        return dados

    def limpar(self):
        """Esquece o que já chegou (o registro continua com tudo)."""
        self.recebido.clear()

    def resetar(self, espera: float = 2.0):
        """Reseta a placa pelo pino de reset, com a sonda dela (LinkServer).

        Antes, lê e esquece o que já estava na porta, para um boot antigo não
        passar por um novo. A sonda é escolhida pelo número de série, então só
        esta placa reseta. O que a placa imprimir enquanto o LinkServer roda
        fica no buffer da porta e é lido depois, então o boot não se perde.
        """
        self.ouvir(0.2)
        self.limpar()
        self.registro.append((self.agora(), f"PC -> placa {self.placa}",
                              b"<reset pelo pino de reset>"))
        r = subprocess.run([_linkserver(), "probe", self.serie.lower(),
                            "wiretimedreset", "50"],
                           capture_output=True, text=True, timeout=30)
        if r.returncode != 0:
            raise RuntimeError(f"o LinkServer não resetou a placa {self.placa} "
                               f"(código {r.returncode}): "
                               f"{(r.stdout + r.stderr).strip()[-300:]}")
        self.registro.append((self.agora(), "PC", b"<LinkServer terminou o reset>"))
        self.ouvir(espera)

    def enviar(self, dados: bytes, pausa_por_byte: float = 0.0):
        """Envia os bytes. Com pausa_por_byte > 0, envia um por vez."""
        direcao = f"PC -> placa {self.placa}"
        if pausa_por_byte <= 0:
            self.registro.append((self.agora(), direcao, dados))
            self.ser.write(dados)
            return
        for b in dados:
            self.registro.append((self.agora(), direcao, bytes([b])))
            self.ser.write(bytes([b]))
            time.sleep(pausa_por_byte)

    def ouvir(self, segundos: float) -> bytes:
        """Lê tudo que chegar durante o tempo pedido."""
        fim = time.monotonic() + segundos
        inicio = len(self.recebido)
        while time.monotonic() < fim:
            self.ler_disponivel()
        return bytes(self.recebido[inicio:])

    def esperar(self, padrao: str, timeout: float):
        """Espera o padrão (regex) aparecer no que chegou. Retorna o match ou None."""
        fim = time.monotonic() + timeout
        regex = re.compile(padrao.encode("latin-1"))
        while True:
            achou = regex.search(self.recebido)
            if achou or time.monotonic() >= fim:
                return achou
            self.ler_disponivel()

    def linhas(self) -> list:
        """O que chegou desde o último limpar(), em linhas, sem \\r."""
        texto = self.recebido.decode("latin-1").replace("\r", "")
        return [linha for linha in texto.split("\n") if linha]

    def salvar(self, caminho: Path, titulo: str, resultado: str = ""):
        """Grava a conversa como evidência."""
        salvar_conversas(caminho, titulo, [self], resultado)

    def fechar(self):
        self.ser.close()
