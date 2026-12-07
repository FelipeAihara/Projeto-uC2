#include "controlador.hpp"

static uint8_t cur_rgb[3];            /* cor atual (0 = canal apagado) */
static int brilho = 0;

struct k_work_delayable fade_work;

static LED leds[] = {
	LED(TPM2, 0, GPIOB, 18),   // Vermelho, PTB18
	LED(TPM2, 1, GPIOB, 19),   // Verde, PTB19
	LED(TPM0, 1, GPIOD, 1),    // Azul, PTD1
};

/* ---------------- Fade ----------------
 * Ciclo continuo: sobe o brilho de 0 ate a cor pedida (cur_rgb), um passo
 * a cada FADE_DURATION ms; ao chegar no maximo, apaga e comeca de novo.
 * So para quando chega outro comando (fade_stop). Os canais com 0 na cor
 * ficam apagados.                                                       */
void fade_handler(struct k_work *work)
{
	ARG_UNUSED(work);

	for (int i = 0; i < 3; i++) {
		leds[i].write(cur_rgb[i] * brilho / 255);
	}

	brilho = (brilho < 255) ? brilho + 1 : 0;   /* 255 -> volta para apagado */
	k_work_schedule(&fade_work, K_MSEC(FADE_DURATION));
}

static void set_color(uint8_t r, uint8_t g, uint8_t b)
{
	cur_rgb[0] = r;
	cur_rgb[1] = g;
	cur_rgb[2] = b;
}

/* Para o fade e espera ele terminar, se estiver rodando.
 * Tem que ser chamada ANTES de mexer em cur_rgb/brilho. */
static void fade_stop()
{
	struct k_work_sync sync;

	k_work_cancel_delayable_sync(&fade_work, &sync);
}

static void led_on()
{
	for (int i = 0; i < 3; i++) {
		leds[i].write(cur_rgb[i]);
	}
}

static void led_off()
{
	for (int i = 0; i < 3; i++) {
		leds[i].write(0);
	}
}

static void led_fade()
{
	brilho = 0;
	k_work_schedule(&fade_work, K_MSEC(FADE_DURATION));
}

void process_packet()
{
	uint8_t p[PKT_LEN];

	while (k_msgq_get(&packet_q, p, K_FOREVER) == 0) {
		uint8_t id = p[0], r = p[1], g = p[2], b = p[3], act = p[4], chk = p[5];

		if (id != PLACA_ID) {
			continue;   /* pacote para outra placa */
		}

		uint8_t expected = calc_xor(p, 5);

		if (chk != expected) {
			printk("[PLACA %d] [ERRO] CHECK invalido: recebido 0x%02X, calculado 0x%02X\n", PLACA_ID, chk, expected);
			continue;
		}

		switch (act) {
		case ACT_ON:
			fade_stop();
			set_color(r, g, b);
			led_on();
			printk("[PLACA %d] [OK] LIGAR  RGB=(%u,%u,%u)\n", PLACA_ID, r, g, b);
			break;
		case ACT_OFF:
			fade_stop();
			led_off();
			printk("[PLACA %d] [OK] DESLIGAR\n", PLACA_ID);
			break;
		case ACT_FADE:
			fade_stop();
			set_color(r, g, b);
			led_fade();
			printk("[PLACA %d] [OK] FADE   RGB=(%u,%u,%u)\n", PLACA_ID, r, g, b);
			break;
		default:
			printk("[PLACA %d] [ERRO] ACAO desconhecida: 0x%02X\n", PLACA_ID, act);
			break;
		}
	}
}
