#include "uart.hpp"

/* ---------------- Estado ---------------- */
volatile enum estado estado = OUVINDO;

/* Transmissao roda fora da interrupcao do botao */
struct k_work tx_work;

static const struct device *const uart_dev = DEVICE_DT_GET(DT_NODELABEL(uart1));

/* Fila de pacotes recebidos (preenchida pela ISR da UART) */
K_MSGQ_DEFINE(packet_q, 6 * sizeof(uint8_t), 8, 1);
static uint32_t ultimo_byte = 0;
static uint8_t pkt[PKT_LEN];
static int idx = 0;

/* ---------------- Sequencia do teste (README) ----------------
 * Cada par de cliques e uma rodada: 1o clique = FADE, 2o = DESLIGAR.
 *   rodada 0: proxima placa,          verde
 *   rodada 1: a placa depois dela,    vermelho
 *   rodada 2: a propria placa (eco),  azul
 * Ex.: placa 1 -> 2 (verde), 3 (vermelho), 1 (azul), e repete.     */
static const uint8_t cores[3][3] = {
	{   0, 255,   0 },   /* verde */
	{ 255,   0,   0 },   /* vermelho */
	{   0,   0, 255 },   /* azul */
};
static uint32_t cliques = 0;

/* ---------------- Pino TX: liga/desliga do barramento ---------------- */
static void tx_pino(uint32_t mux)
{
	PORTE->PCR[TX_PINO] = PORT_PCR_MUX(mux);
}

static bool barramento_livre(void)
{
	/* RAF (Receiver Active Flag) = bit 0 do registrador S2 da UART1.
	 *   1 -> esta chegando um byte agora (barramento ocupado)
	 *   0 -> o fio esta parado em 1 (barramento livre)        */
	return (UART1->S2 & UART_S2_RAF_MASK) == 0;
}

/* ---------------- Transmissao (estado TRANSMITINDO) ---------------- */
void transmitir(struct k_work *work)
{
	ARG_UNUSED(work);

	uint32_t rodada  = (cliques / 2) % 3;
	uint8_t  acao    = (cliques % 2 == 0) ? ACT_FADE : ACT_OFF;
	uint8_t  destino = ((PLACA_ID - 1 + rodada + 1) % NUM_PLACAS) + 1;

	cliques++;

	uint8_t pkt_tx[PKT_LEN] = { destino, cores[rodada][0], cores[rodada][1],
				    cores[rodada][2], acao, 0 };

	pkt_tx[5] = calc_xor(pkt_tx, 5);

	estado = TRANSMITINDO;
	printk("[PLACA %d] [ESTADO] TRANSMITINDO %s para a placa %u\n", PLACA_ID,
	       (acao == ACT_FADE) ? "FADE" : "DESLIGAR", destino);

	/* printk fica ANTES da checagem: entre "barramento livre" e
	 * "liga o TX" nao pode haver demora, senao outra placa pode
	 * comecar a transmitir nesse intervalo. */
	while (!barramento_livre()) {
		printk("[PLACA %d] Barramento ocupado. Tentando novamente em 20 ms\n", PLACA_ID);
		k_msleep(20);
	}

	tx_pino(TX_MUX_UART);                      /* 1. liga o TX no barramento */
	for (int i = 0; i < PKT_LEN; i++) {        /* 2. envia os 6 bytes */
		uart_poll_out(uart_dev, pkt_tx[i]);
	}
	while (!uart_irq_tx_complete(uart_dev)) {  /* 3. espera o ultimo bit sair */
	}
	tx_pino(TX_MUX_DESLIGA);                   /* 4. solta o barramento */

	estado = OUVINDO;
	printk("[PLACA %d] [ESTADO] OUVINDO\n", PLACA_ID);
}

/* ---------------- UART (interrupcao) ----------------
 * Junta TODOS os pacotes de 6 bytes do barramento: os das outras placas
 * e o eco dos que esta placa mesma enviou (e assim que ela recebe o
 * proprio pacote na rodada do azul). Quem filtra o ID e o process_packet.
 * Se passar mais de BYTE_TIMEOUT_MS sem bytes, o pacote incompleto e
 * descartado e a montagem recomeca do zero.                              */
static void uart_isr(const struct device *dev, void *user_data)
{
	uint8_t c;

	ARG_UNUSED(user_data);

	uart_irq_update(dev);

	if (!uart_irq_rx_ready(dev)) {
		return;
	}

	while (uart_fifo_read(dev, &c, 1) == 1) {
		uint32_t agora = k_uptime_get_32();

		if (agora - ultimo_byte > BYTE_TIMEOUT_MS) {
			idx = 0;
		}
		ultimo_byte = agora;

		pkt[idx++] = c;
		if (idx == PKT_LEN) {
			idx = 0;
			(void)k_msgq_put(&packet_q, pkt, K_NO_WAIT);
		}
	}
}

/* ---------------- Inicializacao ---------------- */
int uart_setup(void)
{
	if (!device_is_ready(uart_dev)) {
		printk("[PLACA %d] UART1 nao esta pronta\n", PLACA_ID);
		return -ENODEV;
	}

	tx_pino(TX_MUX_DESLIGA);  /* comeca OUVINDO: TX fora do barramento */

	int ret = uart_irq_callback_user_data_set(uart_dev, uart_isr, NULL);

	if (ret < 0) {
		printk("[PLACA %d] Erro ao registrar callback da UART: %d\n", PLACA_ID, ret);
		return ret;
	}
	uart_irq_rx_enable(uart_dev);
	return 0;
}
