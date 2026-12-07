/* API assíncrona emulada sobre a UART por interrupção: ver uart_assincrona.h. */

#include <errno.h>
#include <zephyr/kernel.h>
#include <zephyr/spinlock.h>

#include "uart_assincrona.h"

static struct {
	const struct device *dev;
	uart_callback_t callback;
	void *user_data;
	struct k_spinlock trava;

	/* TX: um buffer por vez */
	bool tx_ocupado;
	const uint8_t *tx_buf;
	size_t tx_len;
	size_t tx_pos;

	/* RX: o buffer atual e o próximo */
	bool rx_ativo;
	uint8_t *rx_buf;
	size_t rx_len;
	size_t rx_offset;   /* onde começam os bytes ainda não entregues */
	size_t rx_pendente; /* bytes recebidos e ainda não entregues */
	uint8_t *rx_proximo;
	size_t rx_proximo_len;
	int32_t rx_timeout_us;
} u;

static void ao_vencer_timeout(struct k_timer *timer);

/* Entrega os bytes recebidos quando a linha fica parada além do timeout. */
K_TIMER_DEFINE(timeout_rx, ao_vencer_timeout, NULL);

static void avisar(struct uart_event *evt)
{
	if (u.callback != NULL) {
		u.callback(u.dev, evt, u.user_data);
	}
}

/* UART_RX_RDY com os bytes recebidos e ainda não entregues, se houver. */
static void entregar_rx(void)
{
	struct uart_event evt = {.type = UART_RX_RDY};
	k_spinlock_key_t chave = k_spin_lock(&u.trava);

	if (u.rx_pendente == 0) {
		k_spin_unlock(&u.trava, chave);
		return;
	}
	evt.data.rx.buf = u.rx_buf;
	evt.data.rx.offset = u.rx_offset;
	evt.data.rx.len = u.rx_pendente;
	u.rx_offset += u.rx_pendente;
	u.rx_pendente = 0;
	k_spin_unlock(&u.trava, chave);

	avisar(&evt);
}

/* Buffer cheio: libera o atual e passa para o próximo, ou desliga o RX. */
static void trocar_buffer(void)
{
	struct uart_event liberado = {.type = UART_RX_BUF_RELEASED};
	struct uart_event seguinte;
	k_spinlock_key_t chave = k_spin_lock(&u.trava);

	liberado.data.rx_buf.buf = u.rx_buf;
	if (u.rx_proximo != NULL) {
		u.rx_buf = u.rx_proximo;
		u.rx_len = u.rx_proximo_len;
		u.rx_offset = 0;
		u.rx_pendente = 0;
		u.rx_proximo = NULL;
		u.rx_proximo_len = 0;
		seguinte.type = UART_RX_BUF_REQUEST;
	} else {
		/* Sem buffer para continuar: o RX para, como num driver de verdade. */
		u.rx_ativo = false;
		seguinte.type = UART_RX_DISABLED;
	}
	k_spin_unlock(&u.trava, chave);

	avisar(&liberado);
	avisar(&seguinte);
}

/* Um byte recebido, na interrupção da UART. */
static void receber(uint8_t c)
{
	bool cheio;
	k_spinlock_key_t chave = k_spin_lock(&u.trava);

	if (!u.rx_ativo) {
		/* RX desligado: o byte é descartado. */
		k_spin_unlock(&u.trava, chave);
		return;
	}
	u.rx_buf[u.rx_offset + u.rx_pendente] = c;
	u.rx_pendente++;
	cheio = (u.rx_offset + u.rx_pendente == u.rx_len);
	k_spin_unlock(&u.trava, chave);

	if (cheio) {
		k_timer_stop(&timeout_rx);
		entregar_rx();
		trocar_buffer();
	} else if (u.rx_timeout_us != SYS_FOREVER_US) {
		k_timer_start(&timeout_rx, K_USEC(u.rx_timeout_us), K_NO_WAIT);
	}
}

static void ao_vencer_timeout(struct k_timer *timer)
{
	ARG_UNUSED(timer);
	entregar_rx();
}

/* A UART pode receber mais um byte para enviar, na interrupção. */
static void transmitir(void)
{
	struct uart_event evt = {.type = UART_TX_DONE};
	bool terminou;
	uint8_t c;
	k_spinlock_key_t chave = k_spin_lock(&u.trava);

	if (u.tx_ocupado && u.tx_pos < u.tx_len) {
		c = u.tx_buf[u.tx_pos++];
		k_spin_unlock(&u.trava, chave);
		uart_fifo_fill(u.dev, &c, 1);
		return;
	}
	terminou = u.tx_ocupado;
	evt.data.tx.buf = u.tx_buf;
	evt.data.tx.len = u.tx_len;
	u.tx_ocupado = false;
	k_spin_unlock(&u.trava, chave);

	/* Desliga antes de avisar: o callback pode começar outro envio. */
	uart_irq_tx_disable(u.dev);
	if (terminou) {
		avisar(&evt);
	}
}

static void isr(const struct device *dev, void *user_data)
{
	uint8_t c;

	ARG_UNUSED(user_data);

	for (;;) {
		uart_irq_update(dev);
		if (uart_irq_is_pending(dev) <= 0) {
			break;
		}
		if (uart_irq_rx_ready(dev) > 0) {
			while (uart_fifo_read(dev, &c, 1) == 1) {
				receber(c);
			}
		}
		if (uart_irq_tx_ready(dev) > 0) {
			transmitir();
		}
	}
}

int uart_assinc_callback_set(const struct device *dev, uart_callback_t callback,
			     void *user_data)
{
	uint8_t lixo;
	int ret;

	if (!device_is_ready(dev)) {
		return -ENODEV;
	}
	if (u.dev != NULL && u.dev != dev) {
		return -EBUSY; /* só uma UART por vez */
	}
	u.dev = dev;
	u.callback = callback;
	u.user_data = user_data;

	ret = uart_irq_callback_user_data_set(dev, isr, NULL);
	if (ret < 0) {
		return ret;
	}
	/* A recepção fica sempre ligada; com o RX desligado, os bytes são
	 * descartados na interrupção, sem acumular no registrador.
	 */
	while (uart_poll_in(dev, &lixo) == 0) {
	}
	uart_irq_rx_enable(dev);
	return 0;
}

int uart_assinc_tx(const struct device *dev, const uint8_t *buf, size_t len, int32_t timeout)
{
	k_spinlock_key_t chave;

	ARG_UNUSED(timeout);

	if (dev != u.dev || buf == NULL || len == 0) {
		return -EINVAL;
	}
	chave = k_spin_lock(&u.trava);
	if (u.tx_ocupado) {
		k_spin_unlock(&u.trava, chave);
		return -EBUSY;
	}
	u.tx_ocupado = true;
	u.tx_buf = buf;
	u.tx_len = len;
	u.tx_pos = 0;
	k_spin_unlock(&u.trava, chave);

	uart_irq_tx_enable(dev);
	return 0;
}

int uart_assinc_rx_enable(const struct device *dev, uint8_t *buf, size_t len, int32_t timeout)
{
	struct uart_event pedido = {.type = UART_RX_BUF_REQUEST};
	k_spinlock_key_t chave;

	if (dev != u.dev || buf == NULL || len == 0) {
		return -EINVAL;
	}
	chave = k_spin_lock(&u.trava);
	if (u.rx_ativo) {
		k_spin_unlock(&u.trava, chave);
		return -EBUSY;
	}
	u.rx_buf = buf;
	u.rx_len = len;
	u.rx_offset = 0;
	u.rx_pendente = 0;
	u.rx_proximo = NULL;
	u.rx_proximo_len = 0;
	u.rx_timeout_us = timeout;
	u.rx_ativo = true;
	k_spin_unlock(&u.trava, chave);

	avisar(&pedido);
	return 0;
}

int uart_assinc_rx_buf_rsp(const struct device *dev, uint8_t *buf, size_t len)
{
	int ret = 0;
	k_spinlock_key_t chave;

	if (dev != u.dev || buf == NULL || len == 0) {
		return -EINVAL;
	}
	chave = k_spin_lock(&u.trava);
	if (!u.rx_ativo) {
		ret = -EACCES;
	} else if (u.rx_proximo != NULL) {
		ret = -EBUSY;
	} else {
		u.rx_proximo = buf;
		u.rx_proximo_len = len;
	}
	k_spin_unlock(&u.trava, chave);
	return ret;
}

int uart_assinc_rx_disable(const struct device *dev)
{
	struct uart_event evt = {.type = UART_RX_BUF_RELEASED};
	uint8_t *atual;
	uint8_t *proximo;
	k_spinlock_key_t chave;

	if (dev != u.dev) {
		return -EINVAL;
	}
	k_timer_stop(&timeout_rx);

	chave = k_spin_lock(&u.trava);
	if (!u.rx_ativo) {
		k_spin_unlock(&u.trava, chave);
		return -EFAULT;
	}
	u.rx_ativo = false; /* daqui em diante, a interrupção descarta os bytes */
	atual = u.rx_buf;
	proximo = u.rx_proximo;
	u.rx_proximo = NULL;
	k_spin_unlock(&u.trava, chave);

	entregar_rx(); /* o que já chegou e ainda não foi entregue */

	evt.data.rx_buf.buf = atual;
	avisar(&evt);
	if (proximo != NULL) {
		evt.data.rx_buf.buf = proximo;
		avisar(&evt);
	}
	evt.type = UART_RX_DISABLED;
	avisar(&evt);
	return 0;
}
