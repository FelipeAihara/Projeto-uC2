/*
 * Ponte da bancada (seção 2.4 do README): liga o PC (UART0, a porta serial
 * USB do DAPLink) ao enlace entre as placas (UART1, PTE0/PTE1).
 *
 * Repassa byte a byte, sem alterar nada, nos dois sentidos:
 *
 *   PC --UART0--> [do_pc]  --UART1--> fio
 *   PC <--UART0-- [do_fio] <--UART1-- fio
 *
 * As duas UARTs trabalham por interrupção. Cada sentido tem um buffer
 * circular: a interrupção de recepção de uma UART põe o byte no buffer e liga
 * a interrupção de transmissão da outra, que tira o byte do buffer e o envia.
 * As duas interrupções têm a mesma prioridade, então uma não interrompe a
 * outra, e cada buffer tem um só produtor e um só consumidor.
 *
 * As UARTs da KL25Z não têm FIFO: cada interrupção trata um byte. As duas
 * andam a 115200 bps, então os bytes saem no ritmo em que chegam, e o buffer
 * só absorve a diferença entre os dois lados.
 *
 * Depois do aviso "ponte: pronta", o firmware não imprime mais nada: o
 * console é a própria UART0, e um printk se misturaria aos bytes repassados.
 */

#include <zephyr/device.h>
#include <zephyr/devicetree.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>
#include <zephyr/sys/ring_buffer.h>

#define TAM_BUFFER 256

RING_BUF_DECLARE(do_pc, TAM_BUFFER);  /* chegou do PC, vai para o fio */
RING_BUF_DECLARE(do_fio, TAM_BUFFER); /* chegou do fio, vai para o PC */

/* Contadores de diagnóstico: o pyocd os lê sem parar a placa. */
static volatile uint32_t bytes_perdidos; /* chegaram com o buffer cheio */
static volatile uint32_t erros_uart0;    /* overrun, ruído, enquadramento ou paridade */

/* Um lado da ponte: uma UART, de onde vem e para onde vai o que passa por ela. */
struct lado {
	const struct device *uart;
	struct ring_buf *entrada;   /* recebe os bytes que chegam por esta UART */
	struct ring_buf *saida;     /* guarda os bytes que esta UART vai enviar */
	const struct device *outra; /* a UART que envia o que chega por esta */
	/*
	 * Só a UART0 (LPSCI) limpa os flags de erro. Nela, um overrun não
	 * limpo trava a recepção, e a limpeza é uma escrita no registrador de
	 * status. Na UART1, o driver limpa os flags lendo o registrador de
	 * dados, o que descartaria um byte recebido; ali a leitura normal de
	 * cada byte já limpa o overrun.
	 */
	bool limpar_erros;
};

static struct lado lado_pc = {
	.uart = DEVICE_DT_GET(DT_CHOSEN(zephyr_console)),
	.entrada = &do_pc,
	.saida = &do_fio,
	.outra = DEVICE_DT_GET(DT_ALIAS(uart_enlace)),
	.limpar_erros = true,
};

static struct lado lado_fio = {
	.uart = DEVICE_DT_GET(DT_ALIAS(uart_enlace)),
	.entrada = &do_fio,
	.saida = &do_pc,
	.outra = DEVICE_DT_GET(DT_CHOSEN(zephyr_console)),
	.limpar_erros = false,
};

static void isr(const struct device *dev, void *user_data)
{
	struct lado *l = user_data;
	uint8_t byte;

	for (;;) {
		uart_irq_update(dev);
		if (uart_irq_is_pending(dev) <= 0) {
			break;
		}

		if (l->limpar_erros && uart_err_check(dev) != 0) {
			erros_uart0++;
		}

		if (uart_irq_rx_ready(dev) > 0) {
			while (uart_fifo_read(dev, &byte, 1) == 1) {
				if (ring_buf_put(l->entrada, &byte, 1) == 0) {
					bytes_perdidos++;
				}
			}
			uart_irq_tx_enable(l->outra);
		}

		if (uart_irq_tx_ready(dev) > 0) {
			if (ring_buf_get(l->saida, &byte, 1) == 1) {
				uart_fifo_fill(dev, &byte, 1);
			} else {
				uart_irq_tx_disable(dev);
			}
		}
	}
}

int main(void)
{
	if (!device_is_ready(lado_pc.uart) || !device_is_ready(lado_fio.uart)) {
		printk("ponte: UART nao esta pronta\n");
		return 0;
	}

	/* Descarta o que chegou pelo fio antes da ponte começar. */
	uint8_t lixo;

	while (uart_poll_in(lado_fio.uart, &lixo) == 0) {
	}

	uart_irq_callback_user_data_set(lado_pc.uart, isr, &lado_pc);
	uart_irq_callback_user_data_set(lado_fio.uart, isr, &lado_fio);

	printk("ponte: pronta\n");

	uart_irq_rx_enable(lado_fio.uart);
	uart_irq_rx_enable(lado_pc.uart);
	return 0;
}
