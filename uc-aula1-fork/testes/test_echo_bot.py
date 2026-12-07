"""Casos de teste da etapa 1 (echo bot), escritos antes da implementação.

Bancada (seção 2.3 do README): o echo bot roda na placa B e conversa pelo
fio (UART1). A placa A roda a ponte (seção 2.4): o PC escreve e lê pela
porta da A, e os bytes atravessam o fio até a B e voltam. O PC reseta a B
pela sonda dela e ouve o console da B (UART0), para conferir que o eco sai
pelo fio (CT8). O CT9 lê os pinos dos LEDs da B pelo pyocd, sem parar a placa.

Cada caso reseta a B, espera a saudação na porta da A e conversa com ela. A
conversa das duas placas, com o tempo de cada trecho, vai para
docs/evidence/echo_bot/.

Pré-condição: a ponte gravada na A e os fios na montagem cruzada.

    python -m unittest discover -s testes -p "test_echo_bot.py" -v
"""
import re
import threading
import time
import unittest

from pyocd.core.helpers import ConnectHelper

from uart_teste import EVIDENCIAS, SERIES, Conversa, salvar_conversas

PASTA = EVIDENCIAS / "echo_bot"
SAUDACAO = (r"Hello! I'm your echo bot\.\r?\n"
            r"Tell me something and press enter:\r?\n")
PONTE_PRONTA = r"ponte: pronta"
TAMANHO_MAXIMO = 31   # buffer de 32 bytes, um deles para o '\0'

# LEDs da placa B, acesos em nível baixo (devicetree da frdm_kl25z)
GPIOB_PDOR = 0x400FF040
PINO_VERDE = 19      # PTB19, led0
PINO_VERMELHO = 18   # PTB18, led2


class TestEchoBot(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        """A ponte na placa A é pré-condição de todos os casos: confere uma vez."""
        a = Conversa("A")
        try:
            a.resetar(espera=0)
            pronta = a.esperar(PONTE_PRONTA, timeout=3.0)
        finally:
            a.fechar()
        if not pronta:
            raise AssertionError("a placa A não avisou 'ponte: pronta' depois do reset: "
                                 "grave a ponte nela (seção 2.4 do README)")

    def setUp(self):
        self.resultado = "FALHOU"
        self.evidencia = None
        self.conversa = Conversa("A")  # o terminal: o PC fala com o echo bot pela ponte
        try:
            self.console_b = Conversa("B", t0=self.conversa.t0)  # console da B e reset da B
        except Exception:
            self.conversa.fechar()
            raise
        self.console_b.resetar(espera=0)
        self.saudacao = self.conversa.esperar(SAUDACAO, timeout=3.0)

    def tearDown(self):
        self.console_b.ouvir(0.1)  # o que o console da B mostrou e ainda não foi lido
        if self.evidencia:
            nome, titulo = self.evidencia
            salvar_conversas(PASTA / nome, titulo, [self.conversa, self.console_b],
                             self.resultado)
        self.conversa.fechar()
        self.console_b.fechar()

    def exigir_saudacao(self):
        self.assertIsNotNone(self.saudacao,
                             "a saudação do echo bot não chegou pela ponte em 3 s")
        self.conversa.limpar()

    def ecos(self):
        return [linha[len("Echo: "):] for linha in self.conversa.linhas()
                if linha.startswith("Echo: ")]

    def test_ct1_eco_basico(self):
        """CT1: 'Hello World!' + Enter volta como 'Echo: Hello World!' em até 100 ms."""
        self.evidencia = ("ct1_output.txt", "CT1 – Eco básico")
        self.exigir_saudacao()

        inicio = self.conversa.agora()
        self.conversa.enviar(b"Hello World!\r")
        eco = self.conversa.esperar(r"Echo: Hello World!\r\n", timeout=1.0)
        latencia_ms = (self.conversa.agora() - inicio) * 1000

        self.assertIsNotNone(eco, "não veio o eco")
        self.assertLess(latencia_ms, 100, f"eco demorou {latencia_ms:.0f} ms")
        self.resultado = f"PASSOU (eco em {latencia_ms:.1f} ms, medido no PC, ida e volta pelo fio)"

    def test_ct2_linha_vazia(self):
        """CT2: Enter sozinho (\\r, \\n ou \\r\\n) não gera resposta."""
        self.evidencia = ("ct2_output.txt", "CT2 – Linha vazia")
        self.exigir_saudacao()

        for terminador in (b"\r", b"\n", b"\r\n"):
            self.conversa.enviar(terminador)
        resposta = self.conversa.ouvir(0.5)

        self.assertEqual(resposta, b"", f"respondeu a linha vazia: {resposta!r}")
        self.resultado = "PASSOU (nenhuma resposta em 500 ms)"

    def test_ct3_linha_longa(self):
        """CT3: 50 caracteres ecoam os 31 primeiros e avisam os 19 descartados."""
        self.evidencia = ("ct3_output.txt", "CT3 – Linha longa")
        self.exigir_saudacao()

        linha = "".join(chr(ord("A") + i % 26) for i in range(50))
        self.conversa.enviar(linha.encode() + b"\r")
        aviso = self.conversa.esperar(r"Aviso: linha truncada, \d+ caracteres descartados",
                                      timeout=1.0)

        self.assertEqual(self.ecos(), [linha[:TAMANHO_MAXIMO]])
        self.assertIsNotNone(aviso, "não avisou a truncagem")
        self.assertIn(b"19 caracteres", aviso.group(0))
        self.resultado = "PASSOU (31 caracteres ecoados, 19 avisados)"

    def test_ct4_terminadores(self):
        """CT4: \\r, \\n e \\r\\n terminam a linha e geram um eco só cada."""
        self.evidencia = ("ct4_output.txt", "CT4 – Terminadores de linha")
        self.exigir_saudacao()

        self.conversa.enviar(b"abc\r")
        self.conversa.enviar(b"def\n")
        self.conversa.enviar(b"ghi\r\n")
        self.conversa.ouvir(0.5)

        self.assertEqual(self.ecos(), ["abc", "def", "ghi"])
        self.resultado = "PASSOU (três ecos, nenhum vazio)"

    def test_ct5_rajada(self):
        """CT5: 15 linhas enviadas de uma vez voltam todas, na ordem, sem aviso."""
        self.evidencia = ("ct5_output.txt", "CT5 – Rajada de 15 linhas")
        self.exigir_saudacao()

        linhas = [f"linha {i:02d}" for i in range(15)]
        self.conversa.enviar("".join(l + "\r" for l in linhas).encode())
        self.conversa.ouvir(1.0)

        self.assertEqual(self.ecos(), linhas)
        self.assertFalse(any(l.startswith("Aviso") for l in self.conversa.linhas()))
        self.resultado = "PASSOU (15 de 15 ecoadas, na ordem)"

    def test_ct6_sobrecarga(self):
        """CT6: 40 linhas de uma vez. Ecos em ordem, sem corrupção, perdas avisadas."""
        self.evidencia = ("ct6_output.txt", "CT6 – Sobrecarga de 40 linhas")
        self.exigir_saudacao()

        linhas = [f"carga {i:02d}" for i in range(40)]
        self.conversa.enviar("".join(l + "\r" for l in linhas).encode())
        self.conversa.ouvir(2.0)

        ecos = self.ecos()
        perdidas = sum(int(m.group(1)) for m in
                       (re.match(r"Aviso: (\d+) linhas? perdidas?", l)
                        for l in self.conversa.linhas()) if m)

        self.assertTrue(set(ecos) <= set(linhas), f"eco corrompido: {set(ecos) - set(linhas)}")
        self.assertEqual(ecos, sorted(ecos), "ecos fora de ordem")
        self.assertEqual(len(ecos) + perdidas, len(linhas),
                         f"{len(ecos)} ecoadas + {perdidas} avisadas != 40")
        self.resultado = f"PASSOU ({len(ecos)} ecoadas e {perdidas} perdidas avisadas)"

    def test_ct7_saudacao(self):
        """CT7: depois do reset da B, as duas linhas de saudação em até 2 s."""
        self.evidencia = ("ct7_output.txt", "CT7 – Saudação depois do reset")
        self.conversa.limpar()
        # O boot acontece enquanto o pyocd ainda roda (cerca de 1 s): o tempo
        # conta do início do comando de reset, então é um limite superior.
        inicio = self.conversa.agora()
        self.console_b.resetar(espera=0)
        saudacao = self.conversa.esperar(SAUDACAO, timeout=2.0 - (self.conversa.agora() - inicio))
        tempo = self.conversa.agora() - inicio

        self.assertIsNotNone(saudacao, "sem saudação em 2 s depois do início do reset")
        self.resultado = f"PASSOU (saudação {tempo:.2f} s depois do início do reset)"

    def test_ct8_eco_pelo_fio(self):
        """CT8: o eco sai pelo fio (UART1); o console da B não mostra 'Echo:' nem a saudação."""
        self.evidencia = ("ct8_output.txt", "CT8 – O eco sai pelo fio, não pelo console da B")
        self.exigir_saudacao()
        self.console_b.ouvir(0.1)
        boot_b = bytes(self.console_b.recebido)
        self.console_b.limpar()

        self.conversa.enviar(b"pelo fio\r")
        eco = self.conversa.esperar(r"Echo: pelo fio\r\n", timeout=1.0)
        console = self.console_b.ouvir(0.3)

        self.assertIsNotNone(eco, "o eco não chegou pela ponte")
        self.assertNotIn(b"Hello!", boot_b, "a saudação apareceu no console da B")
        self.assertNotIn(b"Echo:", console, "o eco apareceu no console da B")
        self.resultado = "PASSOU (eco pela porta da A; o console da B só mostrou o boot)"

    def test_ct9_leds(self):
        """CT9: o verde acende a cada eco; o vermelho só acende com a linha truncada (pinos lidos)."""
        self.evidencia = ("ct9_output.txt", "CT9 – LEDs de evidência")
        self.exigir_saudacao()

        amostras = []  # (tempo, verde aceso, vermelho aceso)
        parar = threading.Event()
        with ConnectHelper.session_with_chosen_probe(unique_id=SERIES["B"].lower(),
                                                     target_override="kl25z",
                                                     connect_mode="attach") as sessao:
            alvo = sessao.target

            def amostrar():
                while not parar.is_set():
                    v = alvo.read32(GPIOB_PDOR)
                    amostras.append((self.conversa.agora(),
                                     not (v >> PINO_VERDE) & 1,
                                     not (v >> PINO_VERMELHO) & 1))

            leitor = threading.Thread(target=amostrar)
            leitor.start()
            try:
                time.sleep(0.2)
                for i in range(3):
                    self.conversa.enviar(f"pisca {i}\r".encode())
                    self.conversa.ouvir(0.3)
                t_longa = self.conversa.agora()
                self.conversa.enviar(b"X" * 50 + b"\r")
                self.conversa.ouvir(0.5)
            finally:
                parar.set()
                leitor.join()

        antes = [a for a in amostras if a[0] < t_longa]
        depois = [a for a in amostras if a[0] >= t_longa]
        acendimentos = sum(1 for anterior, atual in zip(antes, antes[1:])
                           if atual[1] and not anterior[1])
        self._gravar_leds(amostras, t_longa)

        self.assertGreater(len(antes), 20, f"poucas amostras dos pinos: {len(antes)}")
        self.assertGreaterEqual(acendimentos, 3,
                                f"o verde acendeu {acendimentos} vez(es) com os 3 ecos")
        self.assertFalse(any(a[2] for a in antes), "o vermelho acendeu antes da linha longa")
        self.assertTrue(depois and depois[-1][2], "o vermelho não ficou aceso depois da linha longa")
        self.resultado = (f"PASSOU (verde acendeu {acendimentos} vezes com os 3 ecos; vermelho "
                          f"apagado antes e aceso depois da linha longa; {len(amostras)} amostras)")

    @staticmethod
    def _gravar_leds(amostras, t_longa):
        """Grava as mudanças de estado dos LEDs, com o tempo de cada uma."""
        PASTA.mkdir(parents=True, exist_ok=True)
        with open(PASTA / "ct9_leds.txt", "w", encoding="utf-8", newline="\n") as f:
            f.write("# CT9 – Estado dos pinos dos LEDs da placa B (GPIOB_PDOR, lido pelo pyocd)\n")
            f.write(f"# {len(amostras)} amostras; a linha de 50 caracteres saiu em {t_longa:.3f} s\n\n")
            anterior = None
            for t, verde, vermelho in amostras:
                estado = (verde, vermelho)
                if estado != anterior:
                    f.write(f"[{t:8.3f} s] verde={'aceso' if verde else 'apagado'} "
                            f"vermelho={'aceso' if vermelho else 'apagado'}\n")
                    anterior = estado


if __name__ == "__main__":
    unittest.main()
