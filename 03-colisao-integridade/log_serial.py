#!/usr/bin/env python3
"""
Le varias portas seriais ao mesmo tempo e grava tudo num unico log,
com o horario (em milissegundos) e a porta de cada linha.

Uso:
    python3 log_serial.py <arquivo_de_log> <porta1> <porta2> ...

Exemplo:
    python3 log_serial.py results/log.txt /dev/ttyACM0 /dev/ttyACM1

Ctrl+C para parar. O log e acrescentado ao final do arquivo (nao apaga o que ja existe).
Feche o Serial Monitor do VS Code antes: so um programa usa a porta por vez.
"""
import datetime
import os
import sys
import threading
import time

import serial

BAUD = 115200


def ler_porta(porta, arquivo, trava):
    nome = os.path.basename(porta)  # /dev/ttyACM0 -> ttyACM0
    with serial.Serial(porta, BAUD, timeout=1) as ser:
        while True:
            linha = ser.readline()  # espera ate chegar um '\n' (ou 1 s)
            if not linha:
                continue
            texto = linha.decode(errors="replace").rstrip()
            hora = datetime.datetime.now().strftime("%H:%M:%S.%f")[:-3]
            saida = f"{hora} {nome}: {texto}"
            with trava:  # uma linha inteira por vez, sem misturar as portas
                print(saida, flush=True)
                arquivo.write(saida + "\n")
                arquivo.flush()


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        sys.exit(1)

    caminho_log, portas = sys.argv[1], sys.argv[2:]
    trava = threading.Lock()

    with open(caminho_log, "a", encoding="utf-8") as arquivo:
        for porta in portas:
            threading.Thread(target=ler_porta, args=(porta, arquivo, trava),
                             daemon=True).start()
        print(f"Ouvindo {', '.join(portas)} -> {caminho_log}  (Ctrl+C para parar)")
        try:
            while True:
                time.sleep(1)
        except KeyboardInterrupt:
            print(f"\nLog salvo em {caminho_log}")


if __name__ == "__main__":
    main()
