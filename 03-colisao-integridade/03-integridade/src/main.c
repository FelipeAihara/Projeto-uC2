/*
 * Sincronismo por botao - duas FRDM-KL25Z num barramento UART unico (Zephyr)
 *
 * O MESMO codigo roda nas duas placas. So muda o PLACA_ID (1 ou 2).
 *
 *   - Apertou o botao: a placa passa para TRANSMITINDO, liga o pino TX,
 *     envia um pacote TOGGLE para a outra placa, desliga o TX e volta
 *     para OUVINDO.
 *   - Recebeu um pacote para ela: faz o TOGGLE do LED
 *     (Placa 1 = vermelho, Placa 2 = verde).
 *
 * Pacote (igual ao da atividade 01-led-uart):  ID | R | G | B | ACAO | CHECK
 *   ID    = placa de destino
 *   ACAO  = 0x01 LIGAR, 0x02 DESLIGAR, 0x03 TOGGLE
 *   CHECK = XOR dos 5 primeiros bytes
 *
 * Pinos:
 *   UART1 (barramento, 115200 8N1): TX = PTE0 (com resistor de 1k), RX = PTE1
 *   UART0 (printk para o PC pelo USB SDA)
 *   Botao: PTA16 -> GND (pull-up interno)
 */

#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/sys/printk.h>
#include <zephyr/random/random.h>
#include <soc.h>   /* registradores da KL25Z (PORTE) */

/* ---------------- Configuracao ---------------- */
#ifndef PLACA_ID
#define PLACA_ID        2      /* troque para 2 antes de gravar a outra placa */
#endif

#define DESTINO_ID      ((PLACA_ID == 1) ? 2 : 1)

#define PKT_LEN         6
#define BYTE_TIMEOUT_MS 20     /* tempo maximo entre bytes de um mesmo pacote */
#define DEBOUNCE_MS     200    /* ignora toques no botao mais proximos que isso */

#define ACT_ON          0x01
#define ACT_OFF         0x02
#define ACT_TOGGLE      0x03

/* Pino TX da UART1 = PTE0. MUX 3 = TX da UART1, MUX 0 = pino desligado */
#define TX_PINO         0
#define TX_MUX_UART     3
#define TX_MUX_DESLIGA  0

/* ---------------- Hardware ---------------- */
static const struct device *const uart_dev = DEVICE_DT_GET(DT_NODELABEL(uart1));

/* Ordem: R, G, B */
static const struct gpio_dt_spec leds[3] = {
	GPIO_DT_SPEC_GET(DT_ALIAS(led2), gpios),   /* vermelho PTB18 */
	GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios),   /* verde    PTB19 */
	GPIO_DT_SPEC_GET(DT_ALIAS(led1), gpios),   /* azul     PTD1  */
};

static const struct gpio_dt_spec botao = GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios); /* PTA16 */
static struct gpio_callback botao_cb;

/* Fila de bytes recebidos (preenchida pela ISR da UART) */
K_MSGQ_DEFINE(rx_q, sizeof(uint8_t), 64, 1);

/* Fila do eco: bytes que chegam enquanto ESTA placa transmite */
K_MSGQ_DEFINE(eco_q, sizeof(uint8_t), 16, 1);

/* Transmissao roda fora da interrupcao do botao */
static struct k_work tx_work;

/* ---------------- Estado ---------------- */
enum estado { OUVINDO, TRANSMITINDO };
static volatile enum estado estado = OUVINDO;

static uint8_t cur_rgb[3];            /* cor atual (0 = canal apagado) */
static bool    led_on;                /* LED aceso agora? */
static bool    primeiro_pacote = true;

/* ---------------- Checksum ---------------- */
static uint8_t calc_xor(const uint8_t *d, size_t n)
{
	uint8_t x = 0;

	for (size_t i = 0; i < n; i++) {
		x ^= d[i];
	}
	return x;
}

/* ---------------- LED ---------------- */
static void led_apply(bool on)
{
	led_on = on;
	for (int i = 0; i < 3; i++) {
		gpio_pin_set_dt(&leds[i], on && cur_rgb[i] > 0);
	}
}

static void set_color(uint8_t r, uint8_t g, uint8_t b)
{
	cur_rgb[0] = r;
	cur_rgb[1] = g;
	cur_rgb[2] = b;
}

/* ---------------- Pino TX: liga/desliga do barramento ---------------- */
static void tx_pino(uint32_t mux)
{
	PORTE->PCR[TX_PINO] = PORT_PCR_MUX(mux);
}

/* ---------------- Verifica barramento ---------------- */

static bool barramento_livre(void)
{
	/* RAF (Receiver Active Flag) = bit 0 do registrador S2 da UART1.
	 *   1 -> esta chegando um byte agora (barramento ocupado)
	 *   0 -> o fio esta parado em 1 (barramento livre)        */
	return (UART1->S2 & UART_S2_RAF_MASK) == 0;
}

static void teste_de_loopback(const uint8_t *pkt_tx)
{
	uint8_t idx = 0, c, pkt_rx[PKT_LEN];
	while(idx < PKT_LEN && k_msgq_get(&eco_q, &c, K_NO_WAIT) == 0) pkt_rx[idx++] = c;
	k_msgq_purge(&eco_q);   /* descarta bytes que sobrarem (colisao) */

	if (idx != PKT_LEN) {
		printk("[PLACA %d] [ERRO] Eco incompleto (%u de %d bytes) - colisao?\n", PLACA_ID,
			(unsigned int)idx, PKT_LEN);
		return;
	}

	for (int i = 0; i < PKT_LEN; i++) {
		if (pkt_tx[i] != pkt_rx[i]) {
			printk("[PLACA %d] erro detectado!\n", PLACA_ID);
			printk("[PLACA %d] [TX] %02X %02X %02X %02X %02X %02X\n", PLACA_ID,
	    		pkt_tx[0], pkt_tx[1], pkt_tx[2], pkt_tx[3], pkt_tx[4], pkt_tx[5]);
			printk("[PLACA %d] [RX] %02X %02X %02X %02X %02X %02X\n", PLACA_ID,
	    		pkt_rx[0], pkt_rx[1], pkt_rx[2], pkt_rx[3], pkt_rx[4], pkt_rx[5]);
			return;
		}
	}

	printk("[PLACA %d] [TX] %02X %02X %02X %02X %02X %02X\n", PLACA_ID,
	    pkt_tx[0], pkt_tx[1], pkt_tx[2], pkt_tx[3], pkt_tx[4], pkt_tx[5]);
}

/* ---------------- Transmissao (estado TRANSMITINDO) ---------------- */
static void transmitir(struct k_work *work)
{
	ARG_UNUSED(work);

	/* Placa 1 manda verde para a Placa 2; Placa 2 manda vermelho para a Placa 1 */
	uint8_t r = (DESTINO_ID == 1) ? 255 : 0;
	uint8_t g = (DESTINO_ID == 2) ? 255 : 0;
	uint8_t pkt_tx[PKT_LEN] = { DESTINO_ID, r, g, 0, ACT_TOGGLE, 0 };

	pkt_tx[5] = calc_xor(pkt_tx, 5);

	// Muda um bit do primeiro pacote
	if (primeiro_pacote == true) {
		pkt_tx[3] = pkt_tx[3] ^ (1UL << 2);
		primeiro_pacote = false;
	}

	uint32_t espera_ms = 1 + (sys_rand32_get() % 10);   /* número de 1 a 10 */
	printk("Timeout aleatório de %d ms\n", espera_ms);
	k_msleep(espera_ms);

	// Verifica se o barramento está livre. 
	while (!barramento_livre()) {			 
		printk("[PLACA %d] Barramento ocupado. Tentando novamente em 20 ms\n", PLACA_ID);
		k_msleep(20);						  
	}
	
	estado = TRANSMITINDO;
	printk("[PLACA %d] [ESTADO] TRANSMITINDO\n", PLACA_ID);

	tx_pino(TX_MUX_UART);                      /* 1. liga o TX no barramento */
	for (int i = 0; i < PKT_LEN; i++) {        /* 2. envia os 6 bytes */
		uart_poll_out(uart_dev, pkt_tx[i]);
	}
	while (!uart_irq_tx_complete(uart_dev)) {  /* 3. espera o ultimo bit sair */
	}
	tx_pino(TX_MUX_DESLIGA);                   /* 4. solta o barramento */
	
    teste_de_loopback(pkt_tx);

	estado = OUVINDO;
	printk("[PLACA %d] [ESTADO] OUVINDO\n", PLACA_ID);
}

/* ---------------- Botao (interrupcao) ---------------- */
static void botao_isr(const struct device *dev, struct gpio_callback *cb, uint32_t pins)
{
	static int64_t ultimo_toque;
	int64_t agora = k_uptime_get();

	ARG_UNUSED(dev);
	ARG_UNUSED(cb);
	ARG_UNUSED(pins);

	if (agora - ultimo_toque < DEBOUNCE_MS || estado == TRANSMITINDO) {
		return;  /* repique do botao ou ja esta transmitindo */
	}
	ultimo_toque = agora;
	k_work_submit(&tx_work);
}

/* ---------------- Processamento do pacote ---------------- */
static void process_packet(const uint8_t *p)
{
	uint8_t id = p[0], r = p[1], g = p[2], b = p[3], act = p[4], chk = p[5];

	if (id != PLACA_ID) {
		return;
	}

	uint8_t expected = calc_xor(p, 5);

	if (chk != expected) {
		printk("[PLACA %d] [ERRO] CHECK invalido: recebido 0x%02X, calculado 0x%02X\n", PLACA_ID, chk, expected);
		return;
	}

	switch (act) {
	case ACT_ON:
		set_color(r, g, b);
		led_apply(true);
		printk("[PLACA %d] [OK] LIGAR  RGB=(%u,%u,%u)\n", PLACA_ID, r, g, b);
		break;
	case ACT_OFF:
		led_apply(false);
		printk("[PLACA %d] [OK] DESLIGAR\n", PLACA_ID);
		break;
	case ACT_TOGGLE:
		set_color(r, g, b);
		led_apply(!led_on);
		printk("[PLACA %d] [OK] TOGGLE -> %s\n", PLACA_ID, led_on ? "aceso" : "apagado");
		break;
	default:
		printk("[PLACA %d] [ERRO] ACAO desconhecida: 0x%02X\n", PLACA_ID, act);
		break;
	}
}

/* ---------------- UART (interrupcao) ---------------- */
static void uart_isr(const struct device *dev, void *user_data)
{
	uint8_t c;

	ARG_UNUSED(user_data);

	uart_irq_update(dev);

	if (!uart_irq_rx_ready(dev)) {
		return;
	}
	
	while (uart_fifo_read(dev, &c, 1) == 1) {
		struct k_msgq *fila = (estado == TRANSMITINDO) ? &eco_q : &rx_q;

		(void)k_msgq_put(fila, &c, K_NO_WAIT);
	}
}

/* ---------------- Inicializacao ---------------- */
static int uart_setup(void)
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

static int leds_setup(void)
{
	for (int i = 0; i < 3; i++) {
		if (!device_is_ready(leds[i].port)) {
			printk("[PLACA %d] GPIO do LED %d nao esta pronto\n", PLACA_ID, i);
			return -ENODEV;
		}
		gpio_pin_configure_dt(&leds[i], GPIO_OUTPUT_INACTIVE);
	}
	led_apply(false);
	return 0;
}

static int botao_setup(void)
{
	if (!device_is_ready(botao.port)) {
		printk("[PLACA %d] GPIO do botao nao esta pronto\n", PLACA_ID);
		return -ENODEV;
	}
	gpio_pin_configure_dt(&botao, GPIO_INPUT | GPIO_PULL_UP);
	gpio_pin_interrupt_configure_dt(&botao, GPIO_INT_EDGE_TO_ACTIVE);
	gpio_init_callback(&botao_cb, botao_isr, BIT(botao.pin));
	gpio_add_callback(botao.port, &botao_cb);
	return 0;
}

/* ---------------- main ---------------- */
int main(void)
{
	uint8_t pkt[PKT_LEN];
	size_t idx = 0;

	k_work_init(&tx_work, transmitir);

	if (leds_setup() != 0 || uart_setup() != 0 || botao_setup() != 0) {
		return 0;
	}

	printk("[PLACA %d] Pronta (destino = placa %d)\n", PLACA_ID, DESTINO_ID);
	printk("[PLACA %d] [ESTADO] OUVINDO\n", PLACA_ID);

	while (1) {
		uint8_t c;
		/* Primeiro byte: espera indefinidamente.
		 * Bytes seguintes: timeout curto -> detecta pacote truncado. */
		k_timeout_t to = (idx == 0) ? K_FOREVER : K_MSEC(BYTE_TIMEOUT_MS);

		if (k_msgq_get(&rx_q, &c, to) != 0) {
			printk("[PLACA %d] [ERRO] Pacote truncado (%u de %d bytes) - descartado\n", PLACA_ID,
			       (unsigned int)idx, PKT_LEN);
			idx = 0;   /* ressincroniza: proximo byte e inicio de pacote */
			continue;
		}

		pkt[idx++] = c;

		if (idx == PKT_LEN) {
			process_packet(pkt);
			idx = 0;
		}
	}
	return 0;
}
