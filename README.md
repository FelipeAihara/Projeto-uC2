# PSI-Microcontroladores2-Aula10
Atividade: Comunicação UART

# Projeto UART – Atividade em Duplas (Echo Bot + Async API)

## 1. Informações Gerais

* Dupla:

  * Integrante 1: Bernardo Machado
  * Integrante 2: — (atividade feita individualmente). A "outra placa" é simulada pelo PC: um script Python conversa com a FRDM-KL25Z pela porta serial USB da própria placa (UART0, via DAPLink, 115200 bps), envia as entradas e confere as saídas.

* Objetivo: implementar, testar e documentar aplicações de comunicação UART baseadas nos exemplos oficiais “echo_bot” e “async_api”, utilizando desenvolvimento orientado a testes, diagramas de sequência D2 e registro de evidências.

* Plataforma: FRDM-KL25Z (MKL25Z128VLK4, Cortex-M0+), Zephyr 4.5 compilado pelo west (até 06/12, Zephyr 4.2 compilado pelo PlatformIO). Um firmware por etapa, escolhido no Kconfig: `west build -b frdm_kl25z` compila a etapa 1 em `build/`, e `west build -b frdm_kl25z -d build_async_api --extra-conf async_api.conf` compila a etapa 2 em `build_async_api/`. Para gravar, `west flash -d <pasta do build>`.

* **Limitação da placa que muda a Etapa 2:** os drivers de UART da KL25Z no Zephyr (conferido no 4.2 e no 4.5) só oferecem a API por interrupção. A API assíncrona (`CONFIG_UART_ASYNC_API`) exige `SERIAL_SUPPORT_ASYNC`, que nenhum deles declara, e o exemplo oficial não compila nesta placa. A Etapa 2 usa uma camada própria, `lib/uart_assincrona`, que oferece a mesma API sobre a UART por interrupção (seção 4).

* LEDs da placa como evidência visual: o verde pisca a cada dado entregue (linha ecoada ou pacote enviado), e o vermelho acende quando um dado se perde (linha truncada ou fila cheia).

---

# 2. Estrutura Esperada do Repositório

```
README.md
src/
  echo_bot.c            # etapa 1
  async_api.c           # etapa 2
lib/
  uart_assincrona/      # etapa 2: API assíncrona emulada sobre a UART por interrupção
  led_status/           # LEDs de evidência (verde: entregue; vermelho: perdido)
testes/
  uart_teste.py         # o PC no papel da outra placa: envia, espera, registra
  test_infra.py         # CT0
  test_echo_bot.py      # casos da etapa 1
  test_async_api.py     # casos da etapa 2

docs/
  evidence/
  sequence-diagrams/

```

## 2.1 Método: desenvolvimento orientado a testes

Cada etapa segue o ciclo abaixo, e **cada fase é um commit separado**. Assim, o histórico do git mostra que os testes vieram antes do código.

1. **Comportamento esperado:** descrito no README (seções 3.1 e 4.1).
2. **Casos de teste:** escritos no README (3.2 e 4.2) e em Python (`testes/test_*.py`) **antes** da implementação.
3. **Fase vermelha:** os testes rodam contra o esqueleto do firmware e falham. A saída fica em `docs/evidence/<etapa>/tdd_vermelho.txt`.
4. **Implementação:** só o necessário para os testes passarem (3.3 e 4.3).
5. **Fase verde:** os mesmos testes passam. A saída fica em `tdd_verde.txt`, e a conversa de cada caso com a placa, em `ctN_output.txt` (3.4 e 4.4).
6. **Diagrama de sequência D2** do que foi implementado (3.5 e 4.5).

**Como os testes rodam:** o PC faz o papel da outra placa. O módulo `testes/uart_teste.py` abre a porta serial da placa, reseta a placa, envia as entradas, espera as respostas e grava a conversa com o tempo de cada trecho. Para rodar, com o firmware da etapa gravado e o Serial Monitor fechado:

```
python -m unittest discover -s testes -p "test_echo_bot.py" -v
```

A porta padrão é a COM15. Para outra porta, use a variável de ambiente `PORTA_PLACA`.

## 2.2 CT0 – Infraestrutura de teste

Antes dos casos de cada etapa, o CT0 (`testes/test_infra.py`) confere que o PC consegue **resetar a placa e ler o boot**. Todos os outros casos dependem disso para começar de um estado conhecido.

| Tentativa | Como o PC reseta a placa | Resultado | Evidência |
|---|---|---|---|
| 1 | "Break" na serial, que muitos DAPLink tratam como reset | **Falhou.** Nenhum banner em 3 s. O teste levou 33 s em vez de ~4 s, e logo depois a placa sumiu do USB. | [ct0_tentativa_break.txt](docs/evidence/ct0_tentativa_break.txt) |
| 2 | Pino de reset da placa, acionado pelo próprio probe: `LinkServer probe '#1' wiretimedreset 50` | **Falhou (06/12).** O comando roda (código 0, "Reset pin state: 01"), mas nenhum banner chega em 3 s. Ainda não se sabe se o reset não acontece ou se o esqueleto não dá boot: ele nunca foi visto imprimindo. | [ct0_tentativa_pino.txt](docs/evidence/ct0_tentativa_pino.txt) |

O reset pelo pino não depende do firmware, mas exige o LinkServer instalado no PC que roda os testes.

**Diagnóstico em andamento:** desde 06/12, o Smart App Control do Windows bloqueia a gravação pelo LinkServer (`crt_emu_cm_redlink.exe`). Gravando pelo drive DAPLINK, a placa sai do USB logo depois do reset automático, como já tinha acontecido na tentativa 1. O próximo passo é um esqueleto que imprima um sinal de vida a cada segundo, para provar que o firmware roda sem depender de pegar o boot.

---

# 3. Etapa 1 – Echo Bot (UART Polling/Interrupt)

## 3.1 Descrição do Funcionamento

Descrever aqui de forma textual o comportamento esperado baseado no exemplo oficial.
Link usado como referência:
[https://docs.zephyrproject.org/latest/samples/drivers/uart/echo_bot/README.html](https://docs.zephyrproject.org/latest/samples/drivers/uart/echo_bot/README.html)

## 3.2 Casos de Teste Planejados (TDD)

### CT1 – Eco básico

* Entrada:
* Saída esperada:
* Critério de Aceitação:

### CT2 – Linha vazia

### CT3 – Linha longa

(Adicionar mais casos se necessário.)

## 3.3 Implementação

* Arquivo(s) modificados:
* Justificativa das alterações:

## 3.4 Evidências de Funcionamento

Salvar evidências em `docs/evidence/echo_bot/`.

Exemplo de referência no README:

```
[Link para o log CT1](docs/evidence/echo_bot/ct1_output.txt)
```

Adicionar aqui pequenos trechos ilustrativos:

```
Hello! I'm your echo bot. Tell me something and press enter:
Echo: Hello World!
```

## 3.5 Diagramas de Sequência D2

Vide material de apoio: https://d2lang.com/tour/sequence-diagrams/

Adicionar arquivos (diagrama completo e o código-base para geração do diagrama) em `docs/sequence-diagrams/`.

---

# 4. Etapa 2 – Async API (Transmissão/Recepção Assíncrona)

## 4.1 Descrição do Funcionamento

Descrever o comportamento esperado de forma textual, especialmente com a alternância TX/RX.
Link usado como referência:
[https://docs.zephyrproject.org/latest/samples/drivers/uart/async_api/README.html](https://docs.zephyrproject.org/latest/samples/drivers/uart/async_api/README.html)

## 4.2 Casos de Teste Planejados (TDD)

### CT1 – Transmissão de pacotes a cada 5s

### CT2 – Recepção

### CT3 – Verificação de timing dos 5s

(Adicionar mais casos se necessário.)

## 4.3 Implementação

* Arquivos modificados:
* Motivos/Justificativas:

## 4.4 Evidências de Funcionamento

Salvar em `docs/evidence/async_api/`.

Exemplo:

```
Loop 0:
Sending 3 packets (packet size: 5)
Packet: 0
Packet: 1
Packet: 2
```

Ou:

```
RX is now enabled
UART callback: RX_RDY
Data (HEX): 48 65 6C 6C 6F
Data (ASCII): Hello
```

## 4.5 Diagramas de Sequência D2

Vide material de referência: https://d2lang.com/tour/sequence-diagrams/

Adicionar arquivos (diagrama completo e o código-base para geração do diagrama) em `docs/sequence-diagrams/`.

---

# 5. Conclusões da Dupla

* O que deu certo:
* O que foi mais desafiador:
