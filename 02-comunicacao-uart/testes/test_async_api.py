"""Casos de teste da etapa 2 (async API), escritos antes da implementação.

Bancada (seção 2.3 do README): o async API roda na placa B e usa a UART1 (o
fio). Os pacotes que a B envia chegam ao PC pela ponte da placa A, e o log da
B (Loop N: Sending K packets, RX is now ..., RX_RDY) sai pelo console dela.

CT1 a CT6 e CT8 usam uma gravação só, feita no setUpClass: o PC reseta a B e
ouve as duas portas por cinco ciclos de 5 s, mandando bytes pela porta da A
nos momentos certos. Cada caso confere uma parte da gravação. O CT7 precisa do
async API também na placa A e roda com PLACA_A=async.

    python -m unittest discover -s testes -p "test_async_api.py" -v
    $env:PLACA_A = "async"; python -m unittest discover -s testes -p "test_async_api.py" -v
"""
import os
import re
import threading
import time
import unittest

from pyocd.core.helpers import ConnectHelper

from uart_teste import EVIDENCIAS, SERIES, Conversa, salvar_conversas

PLACA_A = os.environ.get("PLACA_A", "ponte")
PASTA = EVIDENCIAS / "async_api"
CICLOS = 5
GPIOB_PDOR = 0x400FF040
PINO_VERDE = 19  # PTB19, aceso em nível baixo
DADOS_CT5 = b"0123456789abcdefghijklmnopqrstuvwxyzABCD"  # 40 bytes

RE_SENDING = re.compile(r"Loop (\d+): Sending (\d+) packets")
RE_RX = re.compile(r"RX is now (enabled|disabled)")
RE_PACOTE = re.compile(r"Loop (\d+): Packet: (\d+)$")
RE_HEX = re.compile(r"[0-9a-f]{2}")
RE_CARIMBO = re.compile(r"\[(\d+):(\d+):(\d+)\.(\d+),(\d+)\]")


def carimbos_dos_envios(linhas):
    """Hora da placa, em segundos, de cada 'Sending', pelo carimbo do log."""
    horas = []
    for _, linha in linhas:
        if RE_SENDING.search(linha):
            m = RE_CARIMBO.search(linha)
            if m:
                h, mi, s, ms, us = (int(x) for x in m.groups())
                horas.append(h * 3600 + mi * 60 + s + ms / 1000 + us / 1e6)
    return horas


def linhas_com_tempo(conversa):
    """Linhas completas que a placa mandou ao PC, com o tempo em que cada uma terminou de chegar."""
    linhas, resto = [], b""
    for t, direcao, dados in conversa.registro:
        if direcao != f"placa {conversa.placa} -> PC":
            continue
        resto += dados
        while b"\n" in resto:
            linha, resto = resto.split(b"\n", 1)
            linhas.append((t, linha.decode("latin-1").rstrip("\r")))
    return linhas


def analisar_log(linhas):
    """Do log de uma placa: envios (t, ciclo, K), estados do RX (t, ligado) e RX_RDY (t, bytes)."""
    envios, rx, rx_rdy = [], [], []
    atual = None
    for t, linha in linhas:
        m = RE_SENDING.search(linha)
        if m:
            envios.append((t, int(m.group(1)), int(m.group(2))))
        m = RE_RX.search(linha)
        if m:
            rx.append((t, m.group(1) == "enabled"))
        if "RX_RDY" in linha:
            atual = [t, bytearray()]
            rx_rdy.append(atual)
            continue
        if atual is not None and linha.startswith(" ") and "|" in linha:
            fichas = linha.split("|", 1)[0].split()
            if fichas and all(RE_HEX.fullmatch(f) for f in fichas):
                atual[1] += bytes(int(f, 16) for f in fichas)
                continue
        atual = None
    return envios, rx, [(t, bytes(b)) for t, b in rx_rdy]


def pacotes(linhas):
    """Pacotes 'Loop N: Packet: i' recebidos, como (t, N, i)."""
    achados = []
    for t, linha in linhas:
        m = RE_PACOTE.search(linha)
        if m:
            achados.append((t, int(m.group(1)), int(m.group(2))))
    return achados


def depois_do_boot(linhas):
    """As linhas depois do último banner de boot.

    O PC abre a porta antes de resetar a placa, e o que a execução anterior
    imprimiu nesse meio-tempo não pode entrar na conta (verde, tentativa 1).
    """
    inicio = 0
    for i, (_, linha) in enumerate(linhas):
        if "*** Booting Zephyr OS" in linha:
            inicio = i + 1
    return linhas[inicio:]


def a_partir_do_ciclo_0(achados):
    """Os pacotes a partir do último 'Loop 0: Packet: 0': os de antes são da execução anterior."""
    inicio = 0
    for i, (_, ciclo, pacote) in enumerate(achados):
        if ciclo == 0 and pacote == 0:
            inicio = i
    return achados[inicio:]


def rx_ligado_em(rx, t, margem=0.3):
    """Estado do RX no instante t pelo último 'RX is now' antes dele.

    None se ainda não há estado, ou se t cai a menos de `margem` de uma troca.
    """
    estado = None
    for t_troca, ligado in rx:
        if abs(t_troca - t) < margem:
            return None
        if t_troca < t:
            estado = ligado
    return estado


def _segundos(t):
    return f"{t:.3f}".replace(".", ",") + " s"


class _Gravacao:
    """Lê as portas de várias placas ao mesmo tempo."""

    def __init__(self, conversas):
        self.conversas = conversas

    def ouvir_ate(self, condicao, prazo):
        fim = time.perf_counter() + prazo
        while time.perf_counter() < fim:
            for c in self.conversas:
                c.ler_disponivel()
            if condicao():
                return True
        return False

    def ouvir(self, segundos):
        self.ouvir_ate(lambda: False, segundos)


class TestAsyncComPonte(unittest.TestCase):
    """CT1 a CT6 e CT8: async API na placa B, ponte na A."""

    resumo = []

    @classmethod
    def setUpClass(cls):
        if PLACA_A != "ponte":
            raise unittest.SkipTest(f"precisa da ponte na placa A (PLACA_A = {PLACA_A})")
        a = Conversa("A")
        try:
            b = Conversa("B", t0=a.t0)
        except Exception:
            a.fechar()
            raise
        cls.a, cls.b = a, b
        cls.amostras_led = []
        cls.sessao = None
        gravacao = _Gravacao([a, b])
        parar = threading.Event()
        leitor = None
        try:
            a.resetar(espera=0)
            if not a.esperar(r"ponte: pronta", timeout=3.0):
                raise AssertionError("a placa A não avisou 'ponte: pronta': grave a ponte nela")
            b.resetar(espera=0)

            # LED verde da B, lido pelo pyocd durante toda a gravação (CT8)
            cls.sessao = ConnectHelper.session_with_chosen_probe(
                unique_id=SERIES["B"].lower(), target_override="kl25z", connect_mode="attach")
            cls.sessao.open()
            alvo = cls.sessao.target

            def amostrar():
                while not parar.is_set():
                    v = alvo.read32(GPIOB_PDOR)
                    cls.amostras_led.append((a.agora(), not (v >> PINO_VERDE) & 1))

            leitor = threading.Thread(target=amostrar)
            leitor.start()

            def texto_b():
                """O console da B desde o banner do boot novo."""
                texto = b.recebido.decode("latin-1")
                inicio = texto.rfind("*** Booting Zephyr OS")
                return texto[inicio:] if inicio >= 0 else ""

            # O CT5 vai primeiro, com o buffer ainda vazio: na tentativa 1, o
            # Hello ocupava 5 bytes do buffer, e os 40 bytes saíram em 27 + 13.
            cls.t_hello_ligado = cls.t_ct5 = cls.t_ct6 = cls.t_hello_desligado = None
            if gravacao.ouvir_ate(lambda: "RX is now enabled" in texto_b(), 8.0):
                gravacao.ouvir(1.0)
                cls.t_ct5 = a.agora()
                a.enviar(DADOS_CT5)
                gravacao.ouvir(1.0)
                cls.t_hello_ligado = a.agora()
                a.enviar(b"Hello")
                gravacao.ouvir(1.0)
                cls.t_ct6 = a.agora()
                a.enviar(b"A")
                gravacao.ouvir(0.05)
                a.enviar(b"B")
                if gravacao.ouvir_ate(lambda: "RX is now disabled" in texto_b(), 6.0):
                    gravacao.ouvir(1.0)
                    cls.t_hello_desligado = a.agora()
                    a.enviar(b"Hello")
            gravacao.ouvir_ate(lambda: len(RE_SENDING.findall(texto_b())) >= CICLOS, 26.0)
            gravacao.ouvir(1.0)
        finally:
            parar.set()
            if leitor is not None:
                leitor.join()
            if cls.sessao is not None:
                cls.sessao.close()
            a.fechar()
            b.fechar()
            salvar_conversas(PASTA / "gravacao_ponte.txt",
                             "Etapa 2 – Gravação com o async API na placa B e a ponte na A",
                             [a, b], "porta da A: pacotes da B; console da B: log")

        cls.linhas_b = depois_do_boot(linhas_com_tempo(b))
        cls.envios, cls.rx, cls.rx_rdy = analisar_log(cls.linhas_b)
        cls.pacotes = a_partir_do_ciclo_0(pacotes(linhas_com_tempo(a)))

    @classmethod
    def tearDownClass(cls):
        PASTA.mkdir(parents=True, exist_ok=True)
        with open(PASTA / "resumo_ponte.txt", "w", encoding="utf-8", newline="\n") as f:
            f.write("# Etapa 2 – Resumo dos casos CT1 a CT6 e CT8 (async API na B, ponte na A)\n\n")
            for linha in cls.resumo:
                f.write(linha + "\n")

    def _rx_rdy_entre(self, inicio, duracao):
        return [dados for t, dados in self.rx_rdy if inicio <= t < inicio + duracao]

    def _exigir_ciclos(self):
        self.assertGreaterEqual(len(self.envios), CICLOS,
                                f"o log da B mostrou {len(self.envios)} ciclo(s) de {CICLOS}")

    def test_ct1_pacotes_a_cada_ciclo(self):
        """CT1: em cada ciclo, os K pacotes anunciados chegam pela porta da A, na ordem, sem sobra."""
        self._exigir_ciclos()
        anunciados = {ciclo: k for _, ciclo, k in self.envios}
        recebidos = {}
        for _, ciclo, i in self.pacotes:
            recebidos.setdefault(ciclo, []).append(i)
        for ciclo, k in anunciados.items():
            self.assertEqual(recebidos.get(ciclo, []), list(range(k)),
                             f"ciclo {ciclo}: anunciou {k} pacotes, chegaram {recebidos.get(ciclo, [])}")
        sobra = set(recebidos) - set(anunciados)
        self.assertFalse(sobra, f"pacotes de ciclos não anunciados: {sorted(sobra)}")
        self.resumo.append("CT1: " + ", ".join(f"ciclo {c}: {k} de {k}" for c, k in anunciados.items()))

    def test_ct2_recepcao_so_com_rx_ligado(self):
        """CT2: 'Hello' com o RX ligado gera RX_RDY 48 65 6c 6c 6f; com ele desligado, nada."""
        self.assertIsNotNone(self.t_hello_ligado, "o log da B não mostrou 'RX is now enabled'")
        self.assertIsNotNone(self.t_hello_desligado, "o log da B não mostrou 'RX is now disabled'")
        ligado = self._rx_rdy_entre(self.t_hello_ligado, 0.9)
        desligado = self._rx_rdy_entre(self.t_hello_desligado, 3.0)
        self.assertEqual(ligado, [b"Hello"], f"com o RX ligado: {ligado}")
        self.assertEqual(desligado, [], f"com o RX desligado: {desligado}")
        self.resumo.append("CT2: RX ligado -> RX_RDY 48 65 6c 6c 6f; RX desligado -> nenhum RX_RDY")

    def test_ct3_periodo_de_5_s(self):
        """CT3: o intervalo entre os ciclos fica entre 4,95 e 5,05 s, medido no PC a partir do ciclo 1."""
        self._exigir_ciclos()
        # O log do ciclo 0 sai enquanto o pyocd ainda reseta a placa e só é
        # lido depois: a hora de chegada dele não é a hora do envio (verde,
        # tentativa 2). Os intervalos contam a partir do ciclo 1.
        tempos = [t for t, ciclo, _ in self.envios if ciclo >= 1]
        intervalos = [b - a for a, b in zip(tempos, tempos[1:])]
        self.assertGreaterEqual(len(intervalos), 3,
                                f"só {len(intervalos)} intervalo(s) a partir do ciclo 1")
        for intervalo in intervalos:
            self.assertTrue(4.95 <= intervalo <= 5.05, f"intervalo de {intervalo:.3f} s")
        horas = carimbos_dos_envios(self.linhas_b)
        pela_placa = [b - a for a, b in zip(horas, horas[1:])]
        self.resumo.append("CT3: intervalos no PC, a partir do ciclo 1: "
                           + ", ".join(_segundos(i) for i in intervalos)
                           + "; pelo carimbo do log da placa, desde o ciclo 0: "
                           + ", ".join(_segundos(i) for i in pela_placa))

    def test_ct4_alternancia_do_rx(self):
        """CT4: o RX alterna a cada ciclo, começando ligado."""
        estados = [ligado for _, ligado in self.rx]
        self.assertGreaterEqual(len(estados), CICLOS, f"só {len(estados)} estados do RX no log")
        esperado = [i % 2 == 0 for i in range(len(estados))]
        self.assertEqual(estados, esperado)
        self.resumo.append("CT4: " + ", ".join("ligado" if e else "desligado" for e in estados))

    def test_ct5_troca_de_buffer(self):
        """CT5: 40 bytes com o RX ligado geram dois RX_RDY, de 32 e de 8 bytes."""
        self.assertIsNotNone(self.t_ct5, "o log da B não mostrou 'RX is now enabled'")
        eventos = self._rx_rdy_entre(self.t_ct5, 0.9)
        self.assertEqual([len(e) for e in eventos], [32, 8], f"RX_RDY: {eventos}")
        self.assertEqual(b"".join(eventos), DADOS_CT5)
        self.resumo.append("CT5: RX_RDY de 32 e de 8 bytes, com os 40 bytes na ordem")

    def test_ct6_timeout_separa_eventos(self):
        """CT6: 'A', 50 ms de pausa e 'B' geram dois RX_RDY separados."""
        self.assertIsNotNone(self.t_ct6, "o log da B não mostrou 'RX is now enabled'")
        eventos = self._rx_rdy_entre(self.t_ct6, 0.9)
        self.assertEqual(eventos, [b"A", b"B"], f"RX_RDY: {eventos}")
        self.resumo.append("CT6: dois RX_RDY, 41 e 42")

    def test_ct8_led_verde_a_cada_ciclo(self):
        """CT8: o verde acende perto de cada 'Sending' e está apagado no meio do ciclo."""
        self._exigir_ciclos()
        self.assertGreater(len(self.amostras_led), 100, "poucas amostras do pino do LED")
        inicio_amostras = self.amostras_led[0][0]
        conferidos = []
        for t, ciclo, _ in self.envios:
            if t - 0.3 < inicio_amostras:
                continue  # o ciclo começou antes de o pyocd abrir a sessão
            perto = [aceso for ta, aceso in self.amostras_led if t - 0.3 <= ta <= t + 0.3]
            meio = [aceso for ta, aceso in self.amostras_led if t + 2.4 <= ta <= t + 2.6]
            self.assertTrue(any(perto), f"ciclo {ciclo}: o verde não acendeu perto do envio")
            if meio:
                self.assertFalse(any(meio), f"ciclo {ciclo}: o verde aceso no meio do ciclo")
            conferidos.append(ciclo)
        self.assertGreaterEqual(len(conferidos), 2, f"só {len(conferidos)} ciclo(s) conferido(s)")
        self._gravar_led()
        self.resumo.append(f"CT8: verde aceso no envio e apagado no meio dos ciclos {conferidos}")

    @classmethod
    def _gravar_led(cls):
        PASTA.mkdir(parents=True, exist_ok=True)
        with open(PASTA / "ct8_leds.txt", "w", encoding="utf-8", newline="\n") as f:
            f.write("# CT8 – Pino do LED verde da placa B (PTB19, GPIOB_PDOR, lido pelo pyocd)\n")
            f.write(f"# {len(cls.amostras_led)} amostras; 'Sending' do log em "
                    + ", ".join(_segundos(t) for t, _, _ in cls.envios) + "\n\n")
            anterior = None
            for t, aceso in cls.amostras_led:
                if aceso != anterior:
                    f.write(f"[{t:8.3f} s] verde={'aceso' if aceso else 'apagado'}\n")
                    anterior = aceso


class TestAsyncNasDuasPlacas(unittest.TestCase):
    """CT7: async API nas duas placas, trocando pacotes pelo fio."""

    @classmethod
    def setUpClass(cls):
        if PLACA_A != "async":
            raise unittest.SkipTest(f"precisa do async API na placa A (PLACA_A = {PLACA_A})")
        a = Conversa("A")
        try:
            b = Conversa("B", t0=a.t0)
        except Exception:
            a.fechar()
            raise
        gravacao = _Gravacao([a, b])
        try:
            a.resetar(espera=0)
            gravacao.ouvir(2.5)  # defasa os ciclos das duas placas
            b.resetar(espera=0)
            gravacao.ouvir_ate(
                lambda: len(RE_SENDING.findall(b.recebido.decode("latin-1"))) >= CICLOS, 28.0)
            gravacao.ouvir(1.0)
        finally:
            a.fechar()
            b.fechar()
            salvar_conversas(PASTA / "gravacao_duas_placas.txt",
                             "Etapa 2 – Gravação com o async API nas duas placas",
                             [a, b], "console da A e console da B")
        cls.log = {p: analisar_log(depois_do_boot(linhas_com_tempo(c)))
                   for p, c in (("A", a), ("B", b))}

    def test_ct7_pacotes_so_com_rx_ligado(self):
        """CT7: os pacotes de uma placa aparecem na outra se, e só se, o RX dela estava ligado."""
        linhas_resumo = []
        conferidos = 0
        for origem, destino in (("A", "B"), ("B", "A")):
            envios, _, _ = self.log[origem]
            _, rx_destino, rx_rdy_destino = self.log[destino]
            recebido = b"".join(d for _, d in rx_rdy_destino).decode("latin-1")
            for t, ciclo, k in envios:
                ligado = rx_ligado_em(rx_destino, t)
                if ligado is None:
                    continue  # o destino ainda não tinha estado, ou trocou no mesmo instante
                achados = [i for i in range(k) if f"Loop {ciclo}: Packet: {i}\r\n" in recebido]
                if ligado:
                    self.assertEqual(achados, list(range(k)),
                                     f"{origem} -> {destino}, ciclo {ciclo}: RX ligado, chegaram {achados}")
                else:
                    self.assertEqual(achados, [],
                                     f"{origem} -> {destino}, ciclo {ciclo}: RX desligado, chegaram {achados}")
                conferidos += 1
                linhas_resumo.append(f"CT7: {origem} -> {destino}, ciclo {ciclo}, {k} pacote(s), "
                                     f"RX {'ligado' if ligado else 'desligado'}: {len(achados)} chegaram")
        self.assertGreaterEqual(conferidos, 4, f"só {conferidos} envio(s) conferido(s)")
        PASTA.mkdir(parents=True, exist_ok=True)
        with open(PASTA / "resumo_duas_placas.txt", "w", encoding="utf-8", newline="\n") as f:
            f.write("# Etapa 2 – CT7 (async API nas duas placas)\n\n" + "\n".join(linhas_resumo) + "\n")


if __name__ == "__main__":
    unittest.main()
