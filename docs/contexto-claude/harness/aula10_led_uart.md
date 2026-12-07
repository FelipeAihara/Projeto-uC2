# Aula 10: Comunicação UART (echo bot e API assíncrona)

| | |
|---|---|
| **Branch** | **`echo-bot-and-async-api`: é nela que o trabalho continua** (criada em 06/12/2026 a partir da `led-uart`). A `led-uart` (30/11) ficou parada no passo 1, commit `3a0a2d4`. |
| **Drive** | Ainda não existe pasta para esta aula |
| **Enunciado** | https://github.com/vthayashi/PSI-Microcontroladores2-Aula10, copiado no `README.md`, que é também o relatório |
| **Dupla** | Nenhuma: atividade individual. A "outra placa" é o PC, que conversa com a FRDM-KL25Z pela COM8 (UART0 via DAPLink, 115200 bps). |
| **Situação** | Passo 1 feito. Testes do CT0 e do echo bot commitados (`7fe1b7a`). **CT0 pendente:** a placa sumiu do USB depois da tentativa com o break e não reapareceu, nem depois de reconectada. Em 07/12 o projeto passou para outro computador e para o west (ver "Mudança para o west"). Próximo passo abaixo. |

## PRÓXIMO PASSO: comece por aqui

1. **Fazer a placa aparecer no USB.** O cabo deve estar no conector **"SDA"**, não no "KL25Z". Confira o LED verde de energia e troque cabo e porta. Se nada aparecer, segure o reset ao conectar: a placa deve virar um drive `BOOTLOADER` ou `MAINTENANCE`, e aí dá para regravar o firmware do DAPLink. **Neste computador, em 07/12, a placa aparece como COM8 e gravou o blinky pelo `west flash`.**
2. **Rodar o CT0** (`python -m unittest discover -s testes -p "test_infra.py" -v`) com o reset pelo pino. Se passar, atualizar a tabela da seção 2.2 do README (tentativa 2) e commitar com a evidência `docs/evidence/ct0_infraestrutura.txt`.
3. **Fase vermelha do echo bot:** gravar o esqueleto (`west build -b frdm_kl25z` e `west flash`), rodar `test_echo_bot.py` (todos devem falhar), salvar a saída em `docs/evidence/echo_bot/tdd_vermelho.txt`, escrever as seções 3.1 e 3.2 do README e commitar.
4. Seguir o plano (passos 4 a 9).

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

## Método (TDD), escrito também no README, seção 2.1

Um commit por fase: testes antes, fase vermelha (`tdd_vermelho.txt`), implementação, fase verde (`tdd_verde.txt` e `ctN_output.txt`) e diagrama D2. O histórico do git prova a ordem.

## Plano (um commit com push por passo)

| # | Passo | Situação |
|---|---|---|
| 1 | Preparação: branch, infraestrutura, README com o enunciado e o cabeçalho, pastas, esqueletos de `src/echo_bot.c` e `src/async_api.c`, ambientes `echo_bot` e `async_api` | **Feito: commit `3a0a2d4`, no GitHub.** Build com o gcc 9.2.1: Flash 16,9%, RAM 36,9%. |
| 2 | Infraestrutura de teste: `testes/uart_teste.py` e CT0 (reset e leitura do boot) | **CT0 falhou com o break:** ele não reseta esta placa. O teste levou 33 s, e logo depois a placa sumiu do USB, então o break pode ter derrubado o DAPLink. O reset passou a usar o pino de reset, com `LinkServer probe '#1' wiretimedreset 50`. Falta rodar o CT0 de novo, com a placa reconectada. Não commitado. |
| 3 | Echo bot: testes antes do código, rodados contra o esqueleto (vermelho) | `testes/test_echo_bot.py` (CT1 a CT7) commitado em `7fe1b7a`, antes de qualquer código. Falta a rodada vermelha. |
| 4 | Echo bot: implementação (verde) | — |
| 5 | Echo bot: diagrama D2 | — |
| 6 | Async: testes antes do código (vermelho) | — |
| 7 | Async: `lib/uart_assincrona` e porte do exemplo (verde) | — |
| 8 | Async: diagrama D2 | — |
| 9 | Conclusões | — |

### Casos de teste do echo bot (já em `testes/test_echo_bot.py`)

| Caso | Entrada | Esperado |
|---|---|---|
| CT1 | `Hello World!\r` | `Echo: Hello World!` em até 100 ms |
| CT2 | `\r`, `\n`, `\r\n` sozinhos | Nada em 500 ms |
| CT3 | 50 caracteres | Eco dos 31 primeiros, mais `Aviso: linha truncada, 19 caracteres descartados` |
| CT4 | `abc\r`, `def\n`, `ghi\r\n` | Exatamente três ecos |
| CT5 | 15 linhas de uma vez | 15 ecos, em ordem, sem aviso |
| CT6 | 40 linhas de uma vez | Ecos em ordem, nenhum corrompido, `Aviso: N linhas perdidas`, com ecoadas + perdidas = 40 |
| CT7 | Reset | Saudação em até 2 s |

Os avisos (CT3 e CT6) não existem no exemplo oficial, que descarta em silêncio. Foram acrescentados para a perda aparecer na evidência e no LED vermelho.

### Casos planejados para o async

1. A cada 5 s, de 1 a 4 pacotes `Loop N: Packet: i`, em ordem e sem perda, inclusive os que entram na fila por `-EBUSY`.
2. Com o RX ligado, `Hello` gera `RX_RDY 48 65 6C 6C 6F`; com ele desligado, nada.
3. Intervalo de 5,000 s, com erro de até 1%.
4. O RX alterna a cada ciclo.
5. 40 bytes geram dois `RX_RDY` (32 + 8) com troca de buffer.
6. Bytes separados por pausas maiores que o timeout geram `RX_RDY` separados.

## Problemas encontrados

- **30/11: o Smart App Control bloqueia o `collect2.exe` do gcc 8.2.1.** O build falhava na ligação com `CreateProcess: No such file or directory`. A solução é o gcc 9.2.1, que já estava instalado. Detalhes no [índice](00_indice.md). Isso afeta também a branch da Aula 7.

## Riscos a acompanhar

- **Mesma porta:** na etapa 2, os logs do Zephyr saem na mesma UART0 dos pacotes, e os testes precisam ignorá-los. Desde 07/12, a etapa 1 é compilada sem log.
- **Capacidade do DAPLink:** a interface USB da placa pode perder bytes em rajadas do PC para a placa (CT5 e CT6). É preciso separar falha do DAPLink de falha do firmware.
- **LED:** o PC não vê o LED, então a evidência do LED é visual (vídeo ou foto).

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
