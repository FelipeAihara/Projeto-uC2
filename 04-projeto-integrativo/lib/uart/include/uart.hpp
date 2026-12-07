#pragma once
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>
#include "protocolo.hpp"

/* Pino TX da UART1 = PTE0. MUX 3 = TX da UART1, MUX 0 = pino desligado */
#define TX_PINO         0
#define TX_MUX_UART     3
#define TX_MUX_DESLIGA  0
#define BYTE_TIMEOUT_MS 20     /* tempo maximo entre bytes de um mesmo pacote */

/* ---------------- Estado ---------------- */
enum estado { OUVINDO, TRANSMITINDO };

/* Definidos em uart.cpp, usados por outros arquivos */
extern volatile enum estado estado;   /* botao */
extern struct k_work tx_work;         /* botao e main */
extern struct k_msgq packet_q;        /* controlador */

int uart_setup(void);
void transmitir(struct k_work *work);  /* main faz o k_work_init com ela */
