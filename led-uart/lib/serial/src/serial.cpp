#include "serial.hpp"

void uart_init() {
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

void serial_cb(const struct device *dev, void *user_data) {
    uart_irq_update(uart_dev);

    if (uart_irq_rx_ready(uart_dev) <= 0) {
        return;
    }

    while (uart_fifo_read(uart_dev, &byte_buf, 1) == 1) k_msgq_put(&uart_msgq, &byte_buf, K_NO_WAIT);
}

void processa_uart(void *arg1, void *arg2, void *arg3) {
    char byte_buf_local;
    int ret;
    static uint8_t protocolo_buf[4];
    Status estado_atual = BYTE_0;
    
    uart_init();

    printk("Começando thread processa_uart");

    while (1) {
        switch(estado_atual) {
            case BYTE_0:
                ret = k_msgq_get(&uart_msgq, &byte_buf_local, K_FOREVER);
                if (ret == 0) {
                    if (byte_buf_local != MY_ID) {
                        printk("ID inválido");
                        break;
                    }
                    estado_atual = BYTE_1;
                }
                break;
            case BYTE_1:
                ret = k_msgq_get(&uart_msgq, &byte_buf_local, K_MSEC(20));
                if (ret == 0) {
                    protocolo_buf[0] = byte_buf_local;
                    estado_atual = BYTE_2;
                } else if (ret == -EAGAIN) {
                    estado_atual = BYTE_0;
                    printk("ERRO (timetout ou mensagem menor que a esperada)");
                }
                break;
            case BYTE_2:
                ret = k_msgq_get(&uart_msgq, &byte_buf_local, K_MSEC(20));
                if (ret == 0) {
                    protocolo_buf[1] = byte_buf_local;
                    estado_atual = BYTE_3;
                } else if (ret == -EAGAIN) {
                    estado_atual = BYTE_0;
                    printk("ERRO (timetout ou mensagem menor que a esperada)");
                }
                break;
            case BYTE_3:
                ret = k_msgq_get(&uart_msgq, &byte_buf_local, K_MSEC(20));
                if (ret == 0) {
                    protocolo_buf[2] = byte_buf_local;
                    estado_atual = BYTE_4;
                } else if (ret == -EAGAIN) {
                    estado_atual = BYTE_0;
                    printk("ERRO (timetout ou mensagem menor que a esperada)");
                }
                break;
            case BYTE_4:
                ret = k_msgq_get(&uart_msgq, &byte_buf_local, K_MSEC(20));
                if (ret == 0) {
                    protocolo_buf[3] = byte_buf_local;
                    estado_atual = BYTE_5;
                } else if (ret == -EAGAIN) {
                    estado_atual = BYTE_0;
                    printk("ERRO (timetout ou mensagem menor que a esperada)");
                }
                break;
            case BYTE_5:
                ret = k_msgq_get(&uart_msgq, &byte_buf_local, K_MSEC(20));
                if (ret == 0) {
                    uint8_t checksum = checksum_xor(protocolo_buf, UART_MSG_SIZE);
                    if (checksum == byte_buf_local) {
                        k_msgq_put(&protocolo_msgq, &protocolo_buf, K_NO_WAIT);
                        estado_atual = BYTE_0
                        break;
                    } else {
                        printk("CHECK incorreto")
                    }
                } else if (ret == -EAGAIN) {
                    estado_atual = BYTE_0;
                    printk("ERRO (timetout ou mensagem menor que a esperada)");
                }
                break;
        }
    }
}

K_THREAD_DEFINE(thread_processa_uart, STACK_SIZE, processa_uart,
                NULL, NULL, NULL,
                PRIORITY, 0, 0);