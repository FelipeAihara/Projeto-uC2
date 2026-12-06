"""Casos de teste da etapa 1 (echo bot), escritos antes da implementação.

Cada caso reseta a placa, espera a saudação e conversa com ela. A conversa
inteira, com o tempo de cada trecho, vai para docs/evidence/echo_bot/.

    python -m unittest discover -s testes -p "test_echo_bot.py" -v
"""
import re
import unittest

from uart_teste import EVIDENCIAS, Conversa

PASTA = EVIDENCIAS / "echo_bot"
SAUDACAO = (r"Hello! I'm your echo bot\.\r?\n"
            r"Tell me something and press enter:\r?\n")
TAMANHO_MAXIMO = 31   # buffer de 32 bytes, um deles para o '\0'


class TestEchoBot(unittest.TestCase):

    def setUp(self):
        self.conversa = Conversa()
        self.resultado = "FALHOU"
        self.conversa.resetar(espera=0)
        self.saudacao = self.conversa.esperar(SAUDACAO, timeout=3.0)

    def tearDown(self):
        nome, titulo = self.evidencia
        self.conversa.salvar(PASTA / nome, titulo, self.resultado)
        self.conversa.fechar()

    def exigir_saudacao(self):
        self.assertIsNotNone(self.saudacao,
                             "a placa não mostrou a saudação do echo bot em 3 s")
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
        self.resultado = f"PASSOU (eco em {latencia_ms:.1f} ms, medido no PC)"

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
        """CT7: depois do reset, as duas linhas de saudação em até 2 s."""
        self.evidencia = ("ct7_output.txt", "CT7 – Saudação depois do reset")
        self.conversa.limpar()
        self.conversa.resetar(espera=0)
        inicio = self.conversa.agora()
        saudacao = self.conversa.esperar(SAUDACAO, timeout=2.0)
        tempo = self.conversa.agora() - inicio

        self.assertIsNotNone(saudacao, "sem saudação em 2 s depois do reset")
        self.resultado = f"PASSOU (saudação {tempo:.2f} s depois do reset)"


if __name__ == "__main__":
    unittest.main()
