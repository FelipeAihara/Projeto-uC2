/*
 * Copyright (c) 2022 Libre Solar Technologies GmbH
 *
 * SPDX-License-Identifier: Apache-2.0
 */

#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>

#include <string.h>

/* change this to any other UART peripheral if desired */
#define UART_DEVICE_NODE DT_CHOSEN(zephyr_shell_uart)

#define MSG_SIZE 1
#define STACK_SIZE 1024
#define PRIORITY 6

/* queue to store up to 40 messages (aligned to 1-byte boundary) */
K_MSGQ_DEFINE(uart_msgq, MSG_SIZE, 40, 1);

static const struct device *const uart_dev = DEVICE_DT_GET(UART_DEVICE_NODE);

/* receive buffer used in UART ISR callback */
static char byte_buf;

typedef enum {
    IDLE;
    BYTE0;
    BYTE1;
    BYTE2;
    BYTE3;
    BYTE4;
    BYTE5;
    BYTE6;
} Status;

/*
 * ISR só lê um byte e o coloca numa fila de mensagens (que será consumida por uma thread)
 */
void serial_cb(const struct device *dev, void *user_data)
{
    uart_irq_update(uart_dev);

    if (uart_irq_rx_ready(uart_dev) <= 0) {
        return;
    }

    while (uart_fifo_read(uart_dev, &byte_buf, 1) == 1) k_msgq_put(&uart_msgq, &byte_buf, K_NO_WAIT);
}

/*
 * Print a null-terminated string character by character to the UART interface
 */
void uart_init() 
{
    if (!device_is_ready(uart_dev)) {
        printk("UART device not found!");
        return 0;
    }

    /* configure interrupt and callback to receive data */
    int ret = uart_irq_callback_user_data_set(uart_dev, serial_cb, NULL);

    if (ret < 0) {
        if (ret == -ENOTSUP) {
            printk("Interrupt-driven UART API support not enabled\n");
        } else if (ret == -ENOSYS) {
            printk("UART device does not support interrupt-driven API\n");
        } else {
            printk("Error setting UART callback: %d\n", ret);
        }
        return 0;
    }
    uart_irq_rx_enable(uart_dev);
}

void print_uart(const char *buf)
{
    int msg_len = strlen(buf);

    for (int i = 0; i < msg_len; i++) {
        uart_poll_out(uart_dev, buf[i]);
    }
}

int main(void)
{
    char tx_buf[MSG_SIZE];

    uart_init();

    print_uart("Hello! I'm your echo bot.\r\n");
    print_uart("Tell me something and press enter:\r\n");

    /* indefinitely wait for input from the user */
    while (k_msgq_get(&uart_msgq, &tx_buf, K_FOREVER) == 0) {
        print_uart("Echo: ");
        print_uart(tx_buf);
        print_uart("\r\n");
    }
    return 0;
}

void processa_uart(void *arg1, void *arg2, void *arg3) {
    int ret;
    Status estado_atual = IDLE;

    while (1) {
        if (estado_atual == IDLE) 

        ret = k_msgq_get(&uart_msgq, &byte_buf, K_MSEC(20)); 
        if (ret == 0) {

        } else if (ret == -EAGAIN) {

        }

    }
}

K_THREAD_DEFINE(thread_processa_uart, STACK_SIZE, processa_uart,
                NULL, NULL, NULL,
                PRIORITY, 0, 0);