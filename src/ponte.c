/*
 * Ponte da bancada (seção 2.4 do README): liga o PC (UART0, a porta serial
 * USB do DAPLink) ao enlace entre as placas (UART1, PTE0/PTE1).
 *
 * Esqueleto: os testes do enlace (testes/test_enlace.py) foram escritos antes
 * da implementação e devem falhar contra este arquivo (fase vermelha do TDD).
 * Ele só avisa que está pronto; ainda não repassa nada.
 */

#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

int main(void)
{
	printk("ponte: pronta\n");
	return 0;
}
