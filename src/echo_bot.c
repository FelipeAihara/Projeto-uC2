/*
 * Etapa 1: echo bot (seção 3 do README), na placa B.
 *
 * Baseado no exemplo oficial samples/drivers/uart/echo_bot do Zephyr 4.5:
 * a interrupção de recepção junta os caracteres numa linha e, no Enter, põe
 * a linha numa fila de mensagens; a thread principal tira cada linha da fila
 * e responde "Echo: <linha>". Diferenças em relação ao exemplo:
 *
 * - conversa pela UART1 (alias uart-enlace), o fio até a placa A, e não pelo
 *   console; o PC fala com o echo bot pela ponte da placa A;
 * - avisa as perdas que o exemplo descarta em silêncio: os caracteres além
 *   dos 31 de uma linha e as linhas que chegam com a fila cheia;
 * - um Enter com a linha vazia é ignorado. No exemplo, ele vira o primeiro
 *   caractere da linha seguinte: o '\n' de um "\r\n" entrava no próximo eco;
 * - LEDs de evidência (lib/led_status): o verde pisca a cada eco, e o
 *   vermelho acende quando uma linha é truncada ou perdida.
 */

#include <stdio.h>
#include <string.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/atomic.h>
#include <zephyr/sys/printk.h>

#include <led_status.h>

/* O fio até a placa A (boards/frdm_kl25z.overlay). */
#define UART_DEVICE_NODE DT_ALIAS(uart_enlace)

#define MSG_SIZE 32

/* Uma linha recebida, com quantos caracteres passaram dos 31. */
struct linha {
	char texto[MSG_SIZE];
	uint16_t descartados;
};

/* Fila de até 10 linhas, como no exemplo. */
K_MSGQ_DEFINE(uart_msgq, sizeof(struct linha), 10, 4);

static const struct device *const uart_dev = DEVICE_DT_GET(UART_DEVICE_NODE);

/* A linha em recepção: só a interrupção mexe nela. */
static struct linha rx;
static int rx_buf_pos;

/* Linhas que chegaram com a fila cheia e ainda não foram avisadas. */
static atomic_t linhas_perdidas;

/*
 * Lê os caracteres da UART até achar o fim da linha e põe a linha na fila.
 */
void serial_cb(const struct device *dev, void *user_data)
{
	uint8_t c;

	ARG_UNUSED(dev);
	ARG_UNUSED(user_data);

	uart_irq_update(uart_dev);

	if (uart_irq_rx_ready(uart_dev) <= 0) {
		return;
	}

	while (uart_fifo_read(uart_dev, &c, 1) == 1) {
		bool fim_de_linha = (c == '\n' || c == '\r');

		if (fim_de_linha && rx_buf_pos > 0) {
			rx.texto[rx_buf_pos] = '\0';
			if (rx.descartados > 0) {
				led_status_perda();
			}
			if (k_msgq_put(&uart_msgq, &rx, K_NO_WAIT) != 0) {
				atomic_inc(&linhas_perdidas);
				led_status_perda();
			}
			rx_buf_pos = 0;
			rx.descartados = 0;
		} else if (fim_de_linha) {
			/* Enter com a linha vazia, ou o '\n' de um "\r\n": ignora. */
		} else if (rx_buf_pos < (MSG_SIZE - 1)) {
			rx.texto[rx_buf_pos++] = c;
		} else {
			rx.descartados++;
		}
	}
}

/*
 * Envia um texto terminado em '\0', caractere por caractere, pelo fio.
 */
void print_uart(const char *buf)
{
	int msg_len = strlen(buf);

	for (int i = 0; i < msg_len; i++) {
		uart_poll_out(uart_dev, buf[i]);
	}
}

int main(void)
{
	struct linha tx;
	char aviso[64];

	if (!device_is_ready(uart_dev)) {
		printk("echo_bot: a UART1 (uart-enlace) nao esta pronta\n");
		return 0;
	}

	if (led_status_iniciar() != 0) {
		printk("echo_bot: os LEDs nao iniciaram; o eco segue sem eles\n");
	}

	int ret = uart_irq_callback_user_data_set(uart_dev, serial_cb, NULL);

	if (ret < 0) {
		printk("echo_bot: erro ao configurar a interrupcao da UART: %d\n", ret);
		return 0;
	}
	uart_irq_rx_enable(uart_dev);

	print_uart("Hello! I'm your echo bot.\r\n");
	print_uart("Tell me something and press enter:\r\n");

	while (k_msgq_get(&uart_msgq, &tx, K_FOREVER) == 0) {
		print_uart("Echo: ");
		print_uart(tx.texto);
		print_uart("\r\n");
		led_status_entregue();

		if (tx.descartados > 0) {
			snprintf(aviso, sizeof(aviso),
				 "Aviso: linha truncada, %u %s\r\n", tx.descartados,
				 tx.descartados == 1 ? "caractere descartado"
						     : "caracteres descartados");
			print_uart(aviso);
		}

		atomic_val_t perdidas = atomic_set(&linhas_perdidas, 0);

		if (perdidas > 0) {
			snprintf(aviso, sizeof(aviso), "Aviso: %ld %s\r\n", (long)perdidas,
				 perdidas == 1 ? "linha perdida" : "linhas perdidas");
			print_uart(aviso);
		}
	}
	return 0;
}
