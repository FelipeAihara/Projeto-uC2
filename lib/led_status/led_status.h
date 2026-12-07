#ifndef LED_STATUS_H
#define LED_STATUS_H

/*
 * LEDs de evidência da placa (seção 1 do README):
 *
 * - verde (led0, PTB19): pisca LED_STATUS_PISCA_MS a cada dado entregue;
 * - vermelho (led2, PTB18): acende quando um dado se perde e fica aceso até
 *   o reset, para a perda não passar despercebida.
 *
 * led_status_entregue() e led_status_perda() podem ser chamadas de uma
 * interrupção.
 */

#define LED_STATUS_PISCA_MS 100

/* Configura os dois LEDs apagados. Retorna 0, ou um erro negativo. */
int led_status_iniciar(void);

/* Pisca o verde. */
void led_status_entregue(void);

/* Acende o vermelho, que fica aceso até o reset. */
void led_status_perda(void);

#endif /* LED_STATUS_H */
