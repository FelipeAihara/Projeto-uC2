"""CT0 – Infraestrutura com duas placas: o PC acha cada placa, reseta e lê o boot.

Roda com qualquer firmware desta branch gravado nas duas placas, com ou sem
fios entre elas. É pré-condição dos outros casos: eles dependem de resetar a
placa certa e de começar de um estado conhecido.

Os resets acontecem uma vez, no setUpClass: primeiro o da placa A, depois o da
B, sempre ouvindo as duas portas durante a janela de 3 s que começa quando o
LinkServer termina o reset. Cada caso confere uma parte do que foi ouvido:

- CT0a: depois do reset de A, a placa A imprime o banner do Zephyr em até 3 s.
- CT0b: o mesmo para a placa B.
- CT0c: o reset de uma placa não reinicia a outra: a outra não imprime o banner.

A conversa das duas placas em cada reset fica em docs/evidence/ct0/.

    python -m unittest discover -s testes -p "test_infra.py" -v
"""
import re
import time
import unittest

from uart_teste import EVIDENCIAS, Conversa, salvar_conversas

BANNER = re.compile(rb"\*\*\* Booting Zephyr OS")
JANELA = 3.0  # segundos, contados do fim do reset
PASTA = EVIDENCIAS / "ct0"


def _segundos(t) -> str:
    return f"{t:.2f}".replace(".", ",") + " s"


def resetar_e_ouvir(alvo: str, outra: str) -> dict:
    """Reseta a placa alvo e ouve as duas portas durante a janela.

    Devolve, para cada placa, quanto o banner do Zephyr demorou depois do fim
    do reset, ou None se ele não veio. Grava a conversa das duas placas.
    """
    x = Conversa(alvo)
    try:
        y = Conversa(outra, t0=x.t0)
    except Exception:
        x.fechar()
        raise
    banner = {alvo: None, outra: None}
    try:
        y.ouvir(0.2)  # o que a outra placa já tinha impresso não conta
        y.limpar()
        x.resetar(espera=0)
        fim_do_reset = x.agora()
        limite = time.perf_counter() + JANELA
        while time.perf_counter() < limite:
            for c in (x, y):
                c.ler_disponivel()
                if banner[c.placa] is None and BANNER.search(c.recebido):
                    banner[c.placa] = c.agora() - fim_do_reset
    finally:
        x.fechar()
        y.fechar()

    def descrever(placa):
        if banner[placa] is None:
            return f"nenhum banner da placa {placa}"
        return f"banner da placa {placa} em {_segundos(banner[placa])}"

    salvar_conversas(PASTA / f"reset_placa_{alvo.lower()}.txt",
                     f"CT0 – Reset da placa {alvo}, ouvindo as placas {alvo} e {outra}",
                     [x, y],
                     f"{descrever(alvo)}; {descrever(outra)} "
                     f"(janela de {_segundos(JANELA)} depois do fim do reset)")
    return banner


class TestInfraestrutura(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.depois_do_reset = {
            "A": resetar_e_ouvir("A", "B"),
            "B": resetar_e_ouvir("B", "A"),
        }

    def test_ct0a_reset_e_boot_da_placa_A(self):
        """CT0a: depois do reset da placa A, ela imprime o banner do Zephyr em até 3 s."""
        self.assertIsNotNone(self.depois_do_reset["A"]["A"],
                             "nenhum banner da placa A depois do reset dela: ou o reset "
                             "não aconteceu, ou o firmware não deu boot")

    def test_ct0b_reset_e_boot_da_placa_B(self):
        """CT0b: depois do reset da placa B, ela imprime o banner do Zephyr em até 3 s."""
        self.assertIsNotNone(self.depois_do_reset["B"]["B"],
                             "nenhum banner da placa B depois do reset dela: ou o reset "
                             "não aconteceu, ou o firmware não deu boot")

    def test_ct0c_reset_so_da_placa_pedida(self):
        """CT0c: o reset de uma placa não reinicia a outra, nos dois sentidos."""
        if self.depois_do_reset["A"]["A"] is None or self.depois_do_reset["B"]["B"] is None:
            self.fail("inconclusivo: sem o banner da placa resetada, não dá para saber "
                      "se o reset chegou a alguma placa (ver CT0a e CT0b)")
        self.assertIsNone(self.depois_do_reset["A"]["B"],
                          "o reset da placa A reiniciou também a placa B")
        self.assertIsNone(self.depois_do_reset["B"]["A"],
                          "o reset da placa B reiniciou também a placa A")


if __name__ == "__main__":
    unittest.main()
