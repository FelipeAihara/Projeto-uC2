#pragma once
#include <zephyr/kernel.h>
#include <zephyr/device.h>
#include <zephyr/drivers/gpio.h>

#define DEBOUNCE_MS     200    /* ignora toques no botao mais proximos que isso */

int botao_setup(void);
