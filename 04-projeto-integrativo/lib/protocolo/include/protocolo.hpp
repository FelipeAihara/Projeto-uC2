#pragma once
#include <stdint.h>
#include <stddef.h>

/* ---------------- Configuracao ---------------- */
#define NUM_PLACAS      3

/* PLACA_ID vem do build: west build ... -- -DPLACA_ID=N (ver CMakeLists.txt) */
#ifndef PLACA_ID
#error "PLACA_ID nao definido: compile com  west build ... -- -DPLACA_ID=N"
#endif
#if (PLACA_ID < 1) || (PLACA_ID > NUM_PLACAS)
#error "PLACA_ID precisa estar entre 1 e NUM_PLACAS"
#endif

/* Pacote: ID | R | G | B | ACAO | CHECK */
#define PKT_LEN     6

#define ACT_ON      0x01
#define ACT_OFF     0x02
#define ACT_FADE    0x03

inline uint8_t calc_xor(const uint8_t *d, size_t n)
{
	uint8_t x = 0;

	for (size_t i = 0; i < n; i++) {
		x ^= d[i];
	}
	return x;
}
