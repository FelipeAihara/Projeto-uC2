#include "button.hpp"
#include "uart.hpp"   // tx_work e estado (o botao tambem checa "estado == TRANSMITINDO")

static const struct gpio_dt_spec botao = GPIO_DT_SPEC_GET(DT_ALIAS(sw0), gpios); /* PTA16 */
static struct gpio_callback botao_cb;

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

int botao_setup(void)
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