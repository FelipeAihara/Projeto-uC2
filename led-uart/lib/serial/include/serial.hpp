#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/uart.h>

#define UART_DEVICE_NODE DT_CHOSEN(zephyr_shell_uart)

#define MY_ID 0
#define UART_MSG_SIZE 1
#define PROTOCOLO_MSG_SIZE 4
#define STACK_SIZE 1024
#define PRIORITY 6

K_MSGQ_DEFINE(uart_msgq, UART_MSG_SIZE, 40, 1);
K_MSGQ_DEFINE(protocolo_msgq, PROTOCOLO_MSG_SIZE, 10, 1);

static const struct device *const uart_dev = DEVICE_DT_GET(UART_DEVICE_NODE);

/* receive buffer used in UART ISR callback */
static char byte_buf;

typedef enum {
    BYTE_0;
    BYTE_1;
    BYTE_2;
    BYTE_3;
    BYTE_4;
    BYTE_5;
} Status;




