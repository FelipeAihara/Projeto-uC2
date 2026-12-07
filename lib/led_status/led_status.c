/* LEDs de evidência: ver led_status.h. */

#include <errno.h>
#include <zephyr/drivers/gpio.h>
#include <zephyr/kernel.h>

#include "led_status.h"

static const struct gpio_dt_spec verde = GPIO_DT_SPEC_GET(DT_ALIAS(led0), gpios);
static const struct gpio_dt_spec vermelho = GPIO_DT_SPEC_GET(DT_ALIAS(led2), gpios);

static void apagar_verde(struct k_work *trabalho)
{
	ARG_UNUSED(trabalho);
	gpio_pin_set_dt(&verde, 0);
}

/* Apaga o verde LED_STATUS_PISCA_MS depois do último dado entregue. */
static K_WORK_DELAYABLE_DEFINE(apagador, apagar_verde);

int led_status_iniciar(void)
{
	if (!gpio_is_ready_dt(&verde) || !gpio_is_ready_dt(&vermelho)) {
		return -ENODEV;
	}

	int err = gpio_pin_configure_dt(&verde, GPIO_OUTPUT_INACTIVE);

	if (err == 0) {
		err = gpio_pin_configure_dt(&vermelho, GPIO_OUTPUT_INACTIVE);
	}
	return err;
}

void led_status_entregue(void)
{
	gpio_pin_set_dt(&verde, 1);
	k_work_reschedule(&apagador, K_MSEC(LED_STATUS_PISCA_MS));
}

void led_status_perda(void)
{
	gpio_pin_set_dt(&vermelho, 1);
}
