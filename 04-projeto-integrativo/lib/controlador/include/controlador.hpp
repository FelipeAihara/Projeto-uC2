#pragma once
#include <soc.h>
#include "protocolo.hpp"
#include "led.hpp"
#include "uart.hpp"

#define FADE_DURATION 10

/* Definidos em controlador.cpp, usados pelo main */
extern struct k_work_delayable fade_work;
void fade_handler(struct k_work *work);   /* main faz o k_work_init_delayable com ela */
void process_packet();
