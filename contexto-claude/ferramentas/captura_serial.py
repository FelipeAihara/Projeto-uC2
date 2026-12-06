"""Captura a serial por N segundos e grava cada linha com o tempo do PC.

Usado nas Aulas 5 e 7 para registrar evidências. Na Aula 10, os testes usam
testes/uart_teste.py, que faz isso e mais.

Uso: python captura_serial.py PORTA SEGUNDOS ARQUIVO_SAIDA
Exemplo: python captura_serial.py COM15 60 captura.log

Dica: para pegar o boot, rode a captura em segundo plano e regrave a placa
(a gravação reseta a placa).
"""
import sys
import time

import serial

porta, segundos, saida = sys.argv[1], float(sys.argv[2]), sys.argv[3]

with serial.Serial(porta, 115200, timeout=0.2) as conexao, \
        open(saida, "w", encoding="utf-8") as arq:
    inicio = time.monotonic()
    while time.monotonic() - inicio < segundos:
        linha = conexao.readline()
        if linha:
            t = time.monotonic() - inicio
            arq.write(f"{t:.3f}\t{linha.decode('utf-8', errors='replace').rstrip()}\n")
            arq.flush()
