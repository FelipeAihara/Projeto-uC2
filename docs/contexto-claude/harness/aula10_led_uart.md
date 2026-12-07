# Aula 10: Comunicação UART (echo bot e API assíncrona)

| | |
|---|---|
| **Branch** | **`echo-bot-and-async-api`: é nela que o trabalho continua** (criada em 06/12/2026 a partir da `led-uart`). A `led-uart` (30/11) ficou parada no passo 1, commit `3a0a2d4`. |
| **Drive** | Ainda não existe pasta para esta aula |
| **Enunciado** | https://github.com/vthayashi/PSI-Microcontroladores2-Aula10, copiado no `README.md`, que é também o relatório |
| **Dupla** | Nenhuma: atividade individual, com duas FRDM-KL25Z (A e B) que conversam pela UART1 (PTE0/PTE1). O PC conduz os testes pela COM de cada placa (UART0 via DAPLink, 115200 bps). Até 06/12, o PC fazia o papel da outra placa. |
| **Situação** | 07/12: plano com duas placas aprovado e passo 0 feito. **Passo 1 em andamento:** as placas estão identificadas e os testes do CT0 (CT0a, CT0b e CT0c) estão escritos; falta gravar o esqueleto nas duas e rodar. Os testes do echo bot (CT1 a CT7, `7fe1b7a`) continuam valendo. O CT0 nunca passou: no computador anterior, nenhum banner chegou em 3 s. |

## PRÓXIMO PASSO: comece por aqui

**Passo 1 do plano: CT0 com duas placas** (plano completo em "Duas placas (07/12)").

Feito em 07/12:

- As duas placas estão no USB, pelo conector **"SDA"**, sem fios entre elas.
- Identificação pelo `LinkServer probes` e pelo `python -m serial.tools.list_ports -v`:
  - **A:** série `0200000026284E450028900666A40029CCA1000097969900`, sonda #1, COM8. É a placa do servo_tracker: rodava o firmware dele em modo calibração (motor travado, imprimindo `angulo = ...`).
  - **B:** série `0200000026284E450005900666A4001CCCA1000097969900`, sonda #2, COM9. Não imprimia nada.
  - A e B seguem a ordem das sondas. **Falta casar com as etiquetas que o usuário colou nas placas.** Só importa a partir do passo 2, porque a ponte e o loopback vão na A.
- `LinkServer probe <série> dapinfo` escolhe a sonda pela série (código 0). Uma série inexistente dá "No probes matched" (código −1), então um erro de série falha alto em vez de resetar a placa errada.
- Testes escritos: `testes/uart_teste.py` acha cada placa pela série e reseta só ela, e `testes/test_infra.py` tem o CT0a, o CT0b e o CT0c.

- **CT0 tentativa 3 (vermelho):** o reset pelo LinkServer (`probe <série> wiretimedreset 50`) roda sem erro e **não reinicia a placa** com este DAPLink. A placa A, com o servo_tracker imprimindo a cada 0,25 s, continuou imprimindo. Evidência em `docs/evidence/ct0/tentativa3_linkserver/`. Fora da suíte, `python -m pyocd reset -u <série> -t kl25z -m hw` reiniciou as duas placas. A A mostrou o banner e o cabeçalho do servo_tracker. A B imprimiu `[A] echo_bot pronto`, de um firmware antigo sem banner, talvez de um colega.

- O `uart_teste.py` reseta pelo pyocd (`-m hw`). Conferido uma vez na placa A: o banner veio logo depois do reset.

Falta:

1. **Gravar o esqueleto nas duas, com a autorização do usuário.** Em 07/12, o modo automático do Claude Code bloqueou o `west flash`. A gravação apaga o firmware do servo_tracker da placa A (para voltar, basta regravá-lo pelo projeto servo_tracker) e o echo_bot antigo da B. Comando: `west flash -d build --probe <série>`. **Não usar `--dev-id`:** o runner do LinkServer o ignora e grava sempre a primeira placa.
2. Rodar o CT0 (tentativa 4), salvar a evidência em `docs/evidence/ct0/`, acrescentar a tentativa 4 na seção 2.2 do README e commitar.

## O que o enunciado pede

- **Etapa 1: echo bot.** Baseado no exemplo oficial `samples/drivers/uart/echo_bot` (UART por interrupção). A placa ecoa cada linha recebida.
- **Etapa 2: async API.** Baseado em `samples/drivers/uart/async_api`. A cada 5 s, envia de 1 a 4 pacotes e alterna o RX entre ligado e desligado.
- **Por etapa:** descrição, casos de teste em TDD, implementação, evidências em `docs/evidence/<etapa>/` e diagrama de sequência D2 em `docs/sequence-diagrams/`.
- **No fim:** conclusões.

## Decisões tomadas com o usuário (30/11)

1. **A Etapa 2 usa uma API assíncrona emulada.** Os drivers de UART da KL25Z no Zephyr 4.2 (`uart_mcux_lpsci` e `uart_mcux`) só declaram `SERIAL_SUPPORT_INTERRUPT`. O `CONFIG_UART_ASYNC_API` exige `SERIAL_SUPPORT_ASYNC`, então o exemplo oficial não compila. A camada `UART_ASYNC_TO_INT_DRIVEN_API` faz o contrário, e só o driver da Nordic a usa. Solução: `lib/uart_assincrona`, com a mesma API e os mesmos eventos (`uart_tx`, `uart_rx_enable`, `uart_rx_buf_rsp`, `UART_TX_DONE`, `UART_RX_RDY`, `UART_RX_BUF_REQUEST`) sobre a UART por interrupção. Vale confirmar com o professor.
2. **O LED do nome da branch:** o verde (PTB19) pisca a cada dado entregue, e o vermelho (PTB18) acende quando um dado se perde (linha truncada ou fila cheia). A lib planejada é `lib/led_status`.
3. **Diagramas D2:** instalar a ferramenta com `winget install terrastruct.d2`. Ainda não instalada.
4. **Base da branch:** `main` (que só tem o LICENSE e o README) mais a infraestrutura de build.
5. **O usuário exige desenvolvimento orientado a testes, com cada etapa compondo o relatório.**

## Mudança para o west (07/12)

- O trabalho passou para outro computador, na pasta `uc2`. Ela é um projeto da extensão MCUXpresso e o próprio repositório. O build saiu do PlatformIO e foi para o west, com o Zephyr 4.5.0. No 4.5, os drivers de UART da KL25Z continuam só com a API por interrupção, então a decisão 1 se mantém.
- A etapa é escolhida no Kconfig (`Kconfig` na raiz): a 1 é o padrão, e o `async_api.conf` liga a 2. Agora cada etapa tem a própria configuração, e o log só fica ligado na etapa 2. Com isso, os logs não se misturam mais aos ecos da etapa 1.
- Saíram da branch os arquivos que só serviam ao PlatformIO: `platformioini.example`, a pasta `zephyr/` e os scripts `device_guard_fix.py`, `mcuxpresso_tools.py`, `zephyr_link_fix.py` e `zephyr_overlay_fix.py`. Eles continuam no histórico do git.
- O west só compila o que estiver listado no `CMakeLists.txt`, diferente do PlatformIO, que pegava a pasta `lib/` sozinho. Quando `lib/led_status` e `lib/uart_assincrona` forem criadas, acrescente-as ali.

## Duas placas (07/12)

O usuário passou a ter duas FRDM-KL25Z e pediu o exercício com as placas conversando entre si, ainda em TDD e com cada passo no relatório. Plano aprovado em 07/12, também na seção 2.3 do README:

- **Enlace:** UART1 em PTE0 (TX, J2-18) e PTE1 (RX, J2-20), com fios cruzados e GND comum (J2-14). Um documento da NXP troca o J2-18 e o J2-20; a NXP e o esquemático confirmam esta versão. A UART0 continua sendo o console de cada placa.
- **A UART1 não existe no devicetree da KL25Z no Zephyr 4.5.** Um teste de compilação isolado, fora do repositório, confirmou este overlay: `uart1: uart@4006b000`, `compatible = "nxp,kinetis-uart"`, `interrupts = <13 0>` com `interrupt-names = "status"`, `clocks = <&sim KINETIS_SIM_CLOCK(KINETIS_SIM_BUS_CLK, 0x1034, 11)>` e pinctrl `UART1_RX_PTE1` e `UART1_TX_PTE0`. **Sem o nome "status", o driver `uart_mcux` não liga a interrupção, e a recepção falha sem dar erro.** Falta provar no hardware (CT-E1).
- **Três firmwares no Kconfig:** `ponte` (placa A: repassa bytes entre o PC e o fio; é o terminal do echo bot e o instrumento dos testes), `echo_bot` (placa B) e `async_api` (placa B, e também a A no teste final). No passo 2, a escolha `ETAPA_*` passa a se chamar `FIRMWARE_*`, porque a ponte não é uma etapa.
- **Gravar e resetar uma placa específica:** para gravar, `west flash -d <build> --probe <serial>`; o runner do LinkServer ignora o `--dev-id` do west. Para resetar, `python -m pyocd reset -u <serial> -t kl25z -m hw`. O `LinkServer probe <serial> wiretimedreset 50` roda sem erro, mas não reinicia a placa com o DAPLink (CT0, tentativa 3).
- Os casos CT1 a CT7 do echo bot continuam os mesmos. Muda só a bancada: o PC fala pela COM da placa A e reseta a placa B.

## Método (TDD), escrito também no README, seção 2.1

Um commit por fase: testes antes, fase vermelha (`tdd_vermelho.txt`), implementação, fase verde (`tdd_verde.txt` e `ctN_output.txt`) e diagrama D2. O histórico do git prova a ordem.

## Plano (um commit com push por fase)

| # | Passo | Situação |
|---|---|---|
| 0 | Replanejamento com duas placas: README (seções 1, 2 e 2.3) e este arquivo | **Feito em 07/12** |
| 1 | CT0 com duas placas: achar, resetar e ler o boot de cada placa (CT0a, CT0b e CT0c) | Próximo |
| 2 | Enlace UART1 e ponte: CT-E1 (loopback), CT-E2 (A → B), CT-E3 (B → A) e CT-E4 (rajada de 2 KB) | — |
| 3 | Etapa 1: echo bot na placa B, com a ponte na A (CT1 a CT9) | CT1 a CT7 escritos em `7fe1b7a` |
| 4 | Etapa 2: async API, primeiro na placa B com a ponte na A, depois nas duas placas (CT1 a CT7) | — |
| 5 | Conclusões | — |

Cada passo com teste tem um commit por fase: testes, vermelho, implementação, verde e diagrama D2.

Antes das duas placas: a preparação está no commit `3a0a2d4`, e o CT0 falhou duas vezes no computador anterior (seção 2.2 do README).

### Casos de teste do echo bot (CT1 a CT7 já em `testes/test_echo_bot.py`)

| Caso | Entrada | Esperado |
|---|---|---|
| CT1 | `Hello World!\r` | `Echo: Hello World!` em até 100 ms |
| CT2 | `\r`, `\n`, `\r\n` sozinhos | Nada em 500 ms |
| CT3 | 50 caracteres | Eco dos 31 primeiros, mais `Aviso: linha truncada, 19 caracteres descartados` |
| CT4 | `abc\r`, `def\n`, `ghi\r\n` | Exatamente três ecos |
| CT5 | 15 linhas de uma vez | 15 ecos, em ordem, sem aviso |
| CT6 | 40 linhas de uma vez | Ecos em ordem, nenhum corrompido, `Aviso: N linhas perdidas`, com ecoadas + perdidas = 40 |
| CT7 | Reset | Saudação em até 2 s |
| CT8 | Qualquer linha | O eco sai pelo fio (UART1): o console da placa B não mostra `Echo:` |
| CT9 | Linhas ecoadas e uma linha perdida | O LED verde pisca a cada eco, e o vermelho acende na perda (verificação manual, com vídeo) |

Os avisos (CT3 e CT6) não existem no exemplo oficial, que descarta em silêncio. Foram acrescentados para a perda aparecer na evidência e no LED vermelho. Desde 07/12, o PC fala com a placa B pela ponte na placa A e reseta a placa B.

### Casos planejados para o async

Com a placa B no async e a A na ponte:

1. A cada 5 s, de 1 a 4 pacotes `Loop N: Packet: i`, em ordem e sem perda, inclusive os que entram na fila por `-EBUSY`.
2. Com o RX ligado, `Hello` gera `RX_RDY 48 65 6C 6C 6F`; com ele desligado, nada.
3. Intervalo de 5,000 s, com erro de até 1%.
4. O RX alterna a cada ciclo.
5. 40 bytes geram dois `RX_RDY` (32 + 8) com troca de buffer.
6. Bytes separados por pausas maiores que o timeout geram `RX_RDY` separados.
7. **As duas placas no async:** cada pacote de uma aparece na outra quando o RX dela estava ligado, e só nesse caso.

## Problemas encontrados

- **30/11: o Smart App Control bloqueia o `collect2.exe` do gcc 8.2.1.** O build falhava na ligação com `CreateProcess: No such file or directory`. A solução é o gcc 9.2.1, que já estava instalado. Detalhes no [índice](00_indice.md). Isso afeta também a branch da Aula 7.

## Riscos a acompanhar

- **Mesma porta:** na etapa 2, os logs do Zephyr saem na mesma UART0 dos pacotes, e os testes precisam ignorá-los. Desde 07/12, a etapa 1 é compilada sem log.
- **Capacidade do DAPLink:** a interface USB da placa pode perder bytes em rajadas do PC para a placa (CT5 e CT6). É preciso separar falha do DAPLink de falha do firmware: o CT-E4 mede a bancada antes.
- **LED:** o PC não vê o LED, então a evidência do LED é visual (vídeo ou foto).
- **UART1 sem prova no hardware:** o overlay só foi compilado. O CT-E1 (loopback) é a primeira prova; se falhar, investigar clock e baud rate antes de seguir.
- **CT0 nunca passou:** o reset pelo LinkServer não funciona com o DAPLink (tentativa 3). O do pyocd funcionou no diagnóstico; se falhar na suíte, usar a regravação como reset e registrar no relatório.
- **Fiação:** TX com TX faz as duas saídas brigarem. Seguir a tabela da seção 2.3 do README e ligar o GND.
- **COMs mudam de número com duas placas:** os testes acham as placas pelo número de série.

## Arquivos da branch

- `src/echo_bot.c`, `src/async_api.c`: esqueletos por enquanto.
- `CMakeLists.txt`: compila o arquivo de `src/` da etapa escolhida no Kconfig.
- `Kconfig`: a escolha da etapa, com `ETAPA_ECHO_BOT` (padrão) ou `ETAPA_ASYNC_API`.
- `prj.conf`: o que vale para as duas etapas (`SERIAL`, `UART_INTERRUPT_DRIVEN`, `GPIO`).
- `async_api.conf`: liga a etapa 2 e acrescenta `LOG`, `NET_BUF` e `TEST_RANDOM_GENERATOR`.
- `CMakePresets.json` e `.vscode/`: o projeto da extensão MCUXpresso, com as configurações de build `build` (etapa 1, em `build/`) e `async_api` (etapa 2, em `build_async_api/`). O `mcux_include.json` tem caminhos deste computador e fica fora do git. A extensão o recria no primeiro build.
- `testes/`: `uart_teste.py`, `test_infra.py` e `test_echo_bot.py`.
- `docs/evidence/echo_bot/`, `docs/evidence/async_api/`, `docs/sequence-diagrams/` (com `.gitkeep`).
- `docs/contexto-claude/`: este contexto, trazido do computador anterior. O `platformio.ini` da Aula 7 está guardado em `harness/platformio_aula7_semaforo.ini`.
