# Sincronismo por botão: arquitetura

Duas placas FRDM-KL25Z conversam por um **único fio** (barramento UART). Cada placa tem um botão. Quando o botão de uma placa é apertado, ela manda uma mensagem para a outra, que acende ou apaga o seu LED:

- botão da **Placa 1** → **Placa 2** acende/apaga o LED **verde**;
- botão da **Placa 2** → **Placa 1** acende/apaga o LED **vermelho**.

O código é o da atividade `01-led-uart` com três coisas a mais: uma segunda UART, o botão e a função que transmite.

## Fiação

```
              PLACA 1                                PLACA 2

 PTE0 / TX (D14) ──[1 kΩ]──┐              ┌──[1 kΩ]── PTE0 / TX (D14)
                           │              │
 PTE1 / RX (D15) ──────────●──────────────●────────── PTE1 / RX (D15)
                         BARRAMENTO (um fio só)

 GND ─────────────────────────────────────────────── GND

 PTA16 ──[botão]── GND                    PTA16 ──[botão]── GND
```

| Ligação | Para que serve |
|---|---|
| TX → resistor de 1 kΩ → barramento | É por onde a placa fala. O resistor protege os pinos se as duas falarem ao mesmo tempo. |
| RX → barramento | É por onde a placa escuta. |
| GND com GND | As duas placas precisam da mesma referência de 0 V. |
| PTA16 → botão → GND | Apertar o botão leva o pino a 0 V. |

Cada placa continua ligada ao PC pelo USB (porta SDA). É por ali que aparecem as mensagens de log (`printk`).

### Por que o TX é "desligado" quando a placa só escuta

Se o TX das duas placas ficasse sempre ligado, a placa parada ficaria forçando o fio para 1 enquanto a outra tenta mandar 0. Por causa dos resistores, o fio ficaria no meio do caminho (uns 1,6 V), e ninguém entenderia nada.

Por isso cada placa só liga o seu TX enquanto está transmitindo. No resto do tempo, o TX fica desligado e não interfere no fio. Quando ninguém transmite, um resistor interno do pino RX (pull-up) mantém o fio em 1, que é o "silêncio" da UART.

## Os dois estados

```
        ┌──────────── OUVINDO ◀───────────────┐
        │   (TX desligado, só escutando)      │
 botão ─┤                                     │
        ▼                                     │
   TRANSMITINDO                               │
   1. liga o TX                               │
   2. envia a mensagem (6 bytes)              │
   3. espera o último bit sair                │
   4. desliga o TX ───────────────────────────┘
```

As duas placas começam em **OUVINDO**.

## A mensagem

É o mesmo pacote de 6 bytes da atividade `01-led-uart`:

    ID | R | G | B | ACAO | CHECK

- **ID**: para qual placa é a mensagem.
- **R, G, B**: qual cor acender.
- **ACAO**: `03` = TOGGLE (se está apagado acende, se está aceso apaga).
- **CHECK**: XOR dos 5 primeiros bytes, para saber se a mensagem chegou certa.

| Quem aperta | Mensagem enviada | Significado |
|---|---|---|
| Placa 1 | `02 00 FF 00 03 FE` | "Placa 2, inverta o verde" |
| Placa 2 | `01 FF 00 00 03 FD` | "Placa 1, inverta o vermelho" |

Como usamos TOGGLE, a placa que aperta o botão não precisa saber se o LED da outra está aceso ou apagado.

## O código (`src/main.c`)

O **mesmo código** vai para as duas placas. A única diferença é a linha:

```c
#define PLACA_ID 1   /* 1 ou 2 */
```

A partir dela, o código calcula para quem mandar (`DESTINO_ID`) e qual cor pedir.

### Partes que vieram do `01-led-uart`

| Parte | O que faz |
|---|---|
| `uart_isr` | A cada byte que chega pelo barramento, guarda o byte numa fila. |
| `main` (loop) | Tira os bytes da fila e junta 6 para formar um pacote. Se o pacote vier pela metade (mais de 20 ms sem chegar byte), joga fora e recomeça. |
| `process_packet` | Confere se o pacote é para esta placa e se o CHECK bate. Se estiver tudo certo, liga, desliga ou inverte o LED. |
| `led_apply`, `set_color` | Acendem e apagam o LED. |

A diferença é que agora a UART usada é a **UART1** (barramento), e não a UART0 (PC). O pisca foi retirado porque não é usado aqui.

### Partes novas

| Parte | O que faz |
|---|---|
| `botao_isr` | Roda quando o botão é apertado. Ignora toques muito próximos (menos de 200 ms), porque o botão "repica". Depois pede para o Zephyr rodar `transmitir()`. |
| `transmitir` | É o estado **TRANSMITINDO**: monta a mensagem, liga o TX, envia, espera terminar, desliga o TX e volta para **OUVINDO**. |
| `tx_pino` | Liga ou desliga o pino TX do barramento. |

A interrupção do botão não transmite direto porque uma interrupção tem que ser rápida. Ela só "agenda" a transmissão, a mesma ideia da UART no `01-led-uart`, em que a interrupção só guarda o byte e o `main` processa.

### O eco

O RX da placa está no mesmo fio que o TX dela. Então a placa que transmite também recebe a própria mensagem. Essa mensagem tem o ID da outra placa, então `process_packet` simplesmente a ignora.

## Outros arquivos

| Arquivo | O que tem |
|---|---|
| `app.overlay` | Habilita a UART1, que o Zephyr não habilita sozinho nesta placa, e liga o pull-up do RX (PTE1). |
| `prj.conf` | Liga UART com interrupção, GPIO e `printk`, como no `01-led-uart`. |
| `CMakeLists.txt` | Diz ao Zephyr qual arquivo compilar. |

## Como compilar e gravar

Na pasta do Zephyr (`zephyrproject`), com o ambiente virtual ativado:

**Placa 1:**

    west build -p always -b frdm_kl25z <caminho>/01-sincronismo -d build-placa1

**Placa 2** (mesmo código, com `PLACA_ID=2`):

    west build -p always -b frdm_kl25z <caminho>/01-sincronismo -d build-placa2 -- -DEXTRA_CFLAGS=-DPLACA_ID=2

Depois, grave cada `zephyr.bin` (`build-placa1/zephyr/` e `build-placa2/zephyr/`) na placa certa, do mesmo jeito que no `01-led-uart`. Em vez de usar a opção `-DEXTRA_CFLAGS`, também dá para trocar o `#define PLACA_ID` no `main.c` antes de compilar a segunda placa.

## O que aparece no log

Placa 1, ao apertar o botão:

    [PLACA 1] [ESTADO] TRANSMITINDO
    [PLACA 1] [TX] 02 00 FF 00 03 FE
    [PLACA 1] [ESTADO] OUVINDO

Placa 2, ao receber:

    [PLACA 2] [OK] TOGGLE -> aceso

## O que fica para os próximos experimentos

- **Detectar colisão**: comparar o eco com o que foi enviado.
- **Escutar antes de falar**: só transmitir se o barramento estiver livre.
