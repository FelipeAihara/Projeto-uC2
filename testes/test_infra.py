"""CT0 – Infraestrutura: o PC consegue resetar a placa e ler o boot.

Roda com qualquer firmware desta branch gravado. É pré-condição de todos os
outros casos: eles dependem do reset para começar de um estado conhecido.

    python -m unittest discover -s testes -p "test_infra.py" -v
"""
import unittest

from uart_teste import EVIDENCIAS, Conversa


class TestInfraestrutura(unittest.TestCase):

    def test_ct0_reset_e_boot(self):
        """CT0: depois do reset, a placa imprime o banner do Zephyr em até 3 s."""
        conversa = Conversa()
        try:
            conversa.resetar(espera=0)
            banner = conversa.esperar(r"\*\*\* Booting Zephyr OS", timeout=3.0)
            conversa.ouvir(0.5)
            resultado = "PASSOU" if banner else "FALHOU: nenhum banner em 3 s"
            conversa.salvar(EVIDENCIAS / "ct0_infraestrutura.txt",
                            "CT0 – Reset e leitura do boot", resultado)
            self.assertIsNotNone(banner, "nenhum banner do Zephyr depois do reset: "
                                         "ou o reset não aconteceu, ou o firmware não deu boot")
        finally:
            conversa.fechar()


if __name__ == "__main__":
    unittest.main()
