#include "button.hpp"
#include "controlador.hpp"
#include "led.hpp"
#include "uart.hpp"
#include "protocolo.hpp"   /* PLACA_ID e NUM_PLACAS */

/* ---------------- main ---------------- */
int main(void)
{
	k_work_init(&tx_work, transmitir);

	k_work_init_delayable(&fade_work, fade_handler);

	if (uart_setup() != 0 || botao_setup() != 0) {
		return 0;
	}

	printk("[PLACA %d] Pronta (%d placas no barramento)\n", PLACA_ID, NUM_PLACAS);
	printk("[PLACA %d] [ESTADO] OUVINDO\n", PLACA_ID);

	while (1) {
		process_packet();
	}
	return 0;
}
