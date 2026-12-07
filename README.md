# Projeto-uC2

- Link do repositório: https://github.com/FelipeAihara/Projeto-uC2

Atividades da disciplina de Microcontroladores 2, todas na FRDM-KL25Z com Zephyr: controle de LEDs pela UART, comunicação UART, barramento compartilhado entre placas (sincronismo, detecção de colisão e verificação de integridade) e projeto final (controle de LEDs por PWM).

## Integrantes:

  * Bernardo Machado - NUSP: 17881360
  * Felipe Aihara - NUSP: 17889351
  * Francisco Astória - NUSP: 17864318

## Pastas

| Pasta | O que tem |
|---|---|
| [01-led-uart](01-led-uart/) | A placa recebe pacotes de 6 bytes do PC pela UART e liga, desliga, inverte ou pisca o LED RGB. O script `test_uart.py` envia os pacotes. |
| [02-comunicacao-uart](02-comunicacao-uart/) | Atividade em grupo: *echo bot* e *async API* pela UART1 entre duas placas, com testes (TDD) e diagramas D2. Foi trazida do repositório do grupo junto com o histórico de commits. |
| [03-colisao-integridade](03-colisao-integridade/) | Duas placas num único fio UART: sincronismo por botão, detecção de colisão e verificação de integridade com XOR. |
| [04-projeto-integrativo](04-projeto-integrativo/) | Projeto final: 3 placas no mesmo barramento, controlando os LEDs umas das outras com PWM. Integra todas as atividades. Detalhes abaixo. |

## 04 - Projeto integrativo

Três placas compartilham o mesmo fio da UART1. O botão de cada placa envia um pacote pelo barramento, e a placa de destino controla o LED RGB por PWM: liga, desliga ou faz *fade*, um ciclo contínuo que acende aos poucos, apaga e recomeça.

### Funcionamento

- **Barramento:** cada placa só liga o pino TX enquanto transmite e, antes de transmitir, espera o fio ficar livre. No resto do tempo, ela só ouve.
- **Pacote:** `ID | R | G | B | ACAO | CHECK`
  - `ID` é a placa de destino;
  - `R`, `G` e `B` vão de 0 a 255;
  - `ACAO` é `0x01` para ligar, `0x02` para desligar e `0x03` para fade;
  - `CHECK` é o XOR dos 5 primeiros bytes.
- **Botão:** os cliques vão em pares. O 1º clique manda FADE e o 2º manda DESLIGAR. A cada par, o destino e a cor mudam:
  1. a próxima placa, em verde;
  2. a placa seguinte, em vermelho;
  3. a própria placa, em azul (ela recebe o pacote pelo eco no barramento).

### Arquivos

| Arquivo | Função |
|---|---|
| `src/main.cpp` | Inicializa tudo e trata os pacotes recebidos. |
| `lib/uart` | Barramento: monta os pacotes na interrupção, verifica se o fio está livre, liga e desliga o TX e define a sequência de envio. |
| `lib/button` | Botão com interrupção e *debounce*. |
| `lib/controlador` | Valida o pacote (ID e XOR) e executa ligar, desligar ou fade. |
| `lib/led`, `lib/pwm_z42` | Classe `LED` sobre o PWM do TPM. |
| `lib/protocolo` | Formato do pacote, códigos das ações e `PLACA_ID`. |
| `app.overlay` | Habilita a UART1 no Zephyr. |
| `README.md`, `captura.mp4` | Caso de teste e vídeo de evidência (teste aprovado). |

### Ligações

| Sinal | Pino |
|---|---|
| UART1 TX | PTE0, com resistor de 1 kΩ, no fio comum |
| UART1 RX | PTE1, no fio comum |
| GND | comum às 3 placas |
| Botão | PTA16 → GND |
| LED vermelho | PTB18 |
| LED verde | PTB19 |
| LED azul | PTD1 |
| Console | UART0, pelo USB, a 115200 bps |

### Compilar e gravar

Cada placa precisa ser compilada com o seu ID, que vai de 1 a 3. Sem o ID, o build para com erro. Exemplo para a placa 1:

```bash
west build -p always -b frdm_kl25z -d build_1 04-projeto-integrativo -- -DPLACA_ID=1
west flash -d build_1
```
