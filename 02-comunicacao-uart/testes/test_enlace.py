"""Enlace UART1 entre as placas, pela ponte (seção 2.4 do README).

Com o firmware da ponte gravado, cada placa repassa, sem alterar nada, o que
chega do PC (UART0) para o fio (UART1), e o que chega pelo fio para o PC.
Assim o PC injeta bytes no enlace pela porta de uma placa e os lê na porta da
outra. A ponte avisa "ponte: pronta" no boot, antes de começar a repassar.

A montagem dos fios é declarada na variável de ambiente MONTAGEM:

- loopback: um jumper liga J2-18 a J2-20 na placa A, sem fios até a B (CT-E1).
- cruzada: o J2-18 de cada placa no J2-20 da outra, e GND com GND (J2-14),
  como na seção 2.3 do README (CT-E2 a CT-E5).

Os casos da outra montagem aparecem como "skipped", com o motivo: não passam.

    $env:MONTAGEM = "loopback"
    python -m unittest discover -s testes -p "test_enlace.py" -v
"""
import os
import random
import time
import unittest

from uart_teste import EVIDENCIAS, Conversa, salvar_conversas

MONTAGEM = os.environ.get("MONTAGEM", "")
PASTA = EVIDENCIAS / "enlace"
PRONTA = r"ponte: pronta"
PRAZO_MENSAGEM = 0.5  # s, para uma linha curta
PRAZO_RAJADA = 3.0    # s, para 2048 bytes (cerca de 0,18 s no fio, a 115200 bps)


def rajada(semente: int) -> bytes:
    """2048 bytes em ordem pseudoaleatória, com cada valor de 0 a 255 oito vezes."""
    dados = list(range(256)) * 8
    random.Random(semente).shuffle(dados)
    return bytes(dados)


def ouvir_todas(conversas, segundos: float):
    """Lê as portas de todas as placas durante o tempo pedido."""
    fim = time.perf_counter() + segundos
    while time.perf_counter() < fim:
        for c in conversas:
            c.ler_disponivel()


class _Enlace(unittest.TestCase):
    """Base dos casos: reseta as placas da montagem e espera a ponte em cada uma."""

    MONTAGEM = None
    PLACAS = ()

    def setUp(self):
        if MONTAGEM != self.MONTAGEM:
            self.skipTest(f"precisa da montagem {self.MONTAGEM} "
                          f"(MONTAGEM = {MONTAGEM or 'não definida'})")
        self.c = {}
        t0 = None
        try:
            for p in self.PLACAS:
                self.c[p] = Conversa(p, t0=t0)
                t0 = self.c[p].t0
            for p in self.PLACAS:
                self.c[p].resetar(espera=0)
                if not self.c[p].esperar(PRONTA, timeout=3.0):
                    raise AssertionError(f"a placa {p} não avisou 'ponte: pronta' depois do "
                                         f"reset: ela está com o firmware da ponte?")
        except BaseException:
            self._fechar()
            raise
        # Durante o reset de uma placa, o pino TX dela fica solto, e a outra
        # pode ler um byte de ruído no fio: espera e descarta.
        ouvir_todas(self.c.values(), 0.3)
        for c in self.c.values():
            c.limpar()

    def tearDown(self):
        self._fechar()

    def _fechar(self):
        for c in self.c.values():
            c.fechar()

    def transmitir(self, envios: dict, esperado: dict, prazo: float):
        """Envia os bytes pela porta de cada placa e lê todas as portas até cada
        placa ter recebido o que se espera dela, ou o prazo acabar. Depois, ouve
        mais 0,3 s para pegar bytes a mais. Devolve o tempo até chegar tudo, ou
        None se o prazo acabou."""
        inicio = time.perf_counter()
        for p, dados in envios.items():
            self.c[p].enviar(dados)
        chegou = None
        while time.perf_counter() < inicio + prazo:
            for c in self.c.values():
                c.ler_disponivel()
            if all(len(self.c[p].recebido) >= len(d) for p, d in esperado.items()):
                chegou = time.perf_counter() - inicio
                break
        ouvir_todas(self.c.values(), 0.3)
        return chegou

    def verificar(self, arquivo: str, titulo: str, esperado: dict, tempo, prazo: float):
        """Grava a evidência e confere que cada placa recebeu exatamente o
        esperado (nem um byte a mais), dentro do prazo."""
        resumo, problemas = [], []
        for p, dados in esperado.items():
            recebido = bytes(self.c[p].recebido)
            iguais = recebido == dados
            resumo.append(f"placa {p} recebeu {len(recebido)} bytes de {len(dados)} "
                          f"esperados ({'iguais' if iguais else 'DIFERENTES'})")
            if not iguais:
                i = next((k for k, (x, y) in enumerate(zip(recebido, dados)) if x != y),
                         min(len(recebido), len(dados)))
                problemas.append(f"placa {p}: esperava {len(dados)} bytes e recebeu "
                                 f"{len(recebido)}, diferentes a partir do byte {i}")
        if tempo is None:
            resumo.append(f"não chegou tudo em {prazo:.1f} s".replace(".", ","))
            problemas.append(f"os bytes não chegaram em {prazo:.1f} s".replace(".", ","))
        else:
            resumo.append(f"tudo chegou em {tempo * 1000:.0f} ms")
        salvar_conversas(PASTA / arquivo, titulo, list(self.c.values()), "; ".join(resumo))
        if problemas:
            self.fail("; ".join(problemas))


class TestLoopback(_Enlace):
    """CT-E1, com o jumper de loopback na placa A."""

    MONTAGEM = "loopback"
    PLACAS = ("A",)

    def test_ct_e1_loopback_na_placa_A(self):
        """CT-E1: o que o PC manda pela porta da A sai pelo fio e volta pela mesma porta."""
        msg = b"CT-E1: loopback na placa A\r\n"
        tempo = self.transmitir({"A": msg}, {"A": msg}, PRAZO_MENSAGEM)
        self.verificar("ct_e1_loopback.txt", "CT-E1 – Loopback na placa A",
                       {"A": msg}, tempo, PRAZO_MENSAGEM)


class TestCruzada(_Enlace):
    """CT-E2 a CT-E5, com as duas placas ligadas pelos fios cruzados."""

    MONTAGEM = "cruzada"
    PLACAS = ("A", "B")

    def test_ct_e2_de_A_para_B(self):
        """CT-E2: uma linha mandada pela porta da A chega à porta da B, e nada volta à A."""
        msg = b"CT-E2: da placa A para a B\r\n"
        tempo = self.transmitir({"A": msg}, {"B": msg}, PRAZO_MENSAGEM)
        self.verificar("ct_e2_a_para_b.txt", "CT-E2 – Da placa A para a B",
                       {"B": msg, "A": b""}, tempo, PRAZO_MENSAGEM)

    def test_ct_e3_de_B_para_A(self):
        """CT-E3: uma linha mandada pela porta da B chega à porta da A, e nada volta à B."""
        msg = b"CT-E3: da placa B para a A\r\n"
        tempo = self.transmitir({"B": msg}, {"A": msg}, PRAZO_MENSAGEM)
        self.verificar("ct_e3_b_para_a.txt", "CT-E3 – Da placa B para a A",
                       {"A": msg, "B": b""}, tempo, PRAZO_MENSAGEM)

    def test_ct_e4_rajada_de_A_para_B(self):
        """CT-E4: uma rajada de 2048 bytes, com todos os valores de byte, vai inteira da A à B."""
        dados = rajada(4)
        tempo = self.transmitir({"A": dados}, {"B": dados}, PRAZO_RAJADA)
        self.verificar("ct_e4_rajada.txt", "CT-E4 – Rajada de 2048 bytes da placa A para a B",
                       {"B": dados, "A": b""}, tempo, PRAZO_RAJADA)

    def test_ct_e5_rajadas_nos_dois_sentidos(self):
        """CT-E5: uma rajada de 2048 bytes em cada sentido, ao mesmo tempo; as duas chegam inteiras."""
        da_a, da_b = rajada(51), rajada(52)
        tempo = self.transmitir({"A": da_a, "B": da_b}, {"B": da_a, "A": da_b}, PRAZO_RAJADA)
        self.verificar("ct_e5_dois_sentidos.txt",
                       "CT-E5 – Rajadas de 2048 bytes nos dois sentidos ao mesmo tempo",
                       {"B": da_a, "A": da_b}, tempo, PRAZO_RAJADA)


if __name__ == "__main__":
    unittest.main()
