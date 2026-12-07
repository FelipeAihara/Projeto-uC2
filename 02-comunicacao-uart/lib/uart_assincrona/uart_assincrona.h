#ifndef UART_ASSINCRONA_H
#define UART_ASSINCRONA_H

/*
 * API assíncrona da UART emulada sobre a UART por interrupção (seção 4 do
 * README).
 *
 * Os drivers de UART da KL25Z no Zephyr 4.5 só oferecem a API por
 * interrupção: uart_tx(), uart_rx_enable() e as outras funções assíncronas
 * respondem -ENOTSUP. Esta biblioteca oferece as mesmas funções, com o
 * prefixo uart_assinc_, e entrega os mesmos eventos do Zephyr
 * (struct uart_event): UART_TX_DONE, UART_RX_RDY, UART_RX_BUF_REQUEST,
 * UART_RX_BUF_RELEASED e UART_RX_DISABLED. Ela não gera UART_TX_ABORTED nem
 * UART_RX_STOPPED: sem controle de fluxo, o TX não fica preso, e um erro de
 * recepção não para o RX.
 *
 * Diferenças em relação a um driver assíncrono de verdade, que usa DMA:
 * - cada byte passa por uma interrupção (a UART da KL25Z não tem FIFO);
 * - o timeout de recepção é um k_timer, com a resolução do tick do kernel
 *   (100 µs nesta placa): ele vence entre 1 e 2 ticks depois do último byte;
 * - atende uma UART só, a do primeiro uart_assinc_callback_set();
 * - com o RX desligado, os bytes que chegam são descartados na interrupção.
 *
 * Os eventos são entregues no contexto da interrupção da UART ou do timer,
 * como num driver de verdade. UART_RX_BUF_REQUEST também sai de dentro de
 * uart_assinc_rx_enable(), no contexto de quem a chamou.
 */

#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>

/* Registra o callback dos eventos e liga a interrupção de recepção. */
int uart_assinc_callback_set(const struct device *dev, uart_callback_t callback,
			     void *user_data);

/* Envia o buffer e avisa UART_TX_DONE no fim. -EBUSY se um envio está em
 * andamento. O timeout é ignorado: sem controle de fluxo, o TX não fica preso.
 */
int uart_assinc_tx(const struct device *dev, const uint8_t *buf, size_t len, int32_t timeout);

/* Liga o RX no buffer dado e pede o próximo (UART_RX_BUF_REQUEST). O timeout,
 * em µs, é a pausa depois da qual os bytes recebidos saem num UART_RX_RDY;
 * SYS_FOREVER_US desliga o timeout.
 */
int uart_assinc_rx_enable(const struct device *dev, uint8_t *buf, size_t len, int32_t timeout);

/* Entrega o próximo buffer, em resposta a UART_RX_BUF_REQUEST. */
int uart_assinc_rx_buf_rsp(const struct device *dev, uint8_t *buf, size_t len);

/* Desliga o RX: entrega o que já chegou, libera os buffers e avisa
 * UART_RX_DISABLED.
 */
int uart_assinc_rx_disable(const struct device *dev);

#endif /* UART_ASSINCRONA_H */
