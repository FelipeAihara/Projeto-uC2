# Aula 10: Comunicação UART (echo bot e API assíncrona)

| | |
|---|---|
| **Branch** | **`echo-bot-and-async-api`: é nela que o trabalho continua** (criada em 06/12/2026 a partir da `led-uart`). A `led-uart` (30/11) ficou parada no passo 1, commit `3a0a2d4`. |
| **Drive** | Pasta "Aula 10", dentro de "MicroControladores 2" (07/12). Tem o documento "Relatório - Aula 10 - Comunicação UART", no formato do da Aula 6, e a pasta "Evidências - comunicação UART", com 18 arquivos: as saídas das fases, os resumos, a conferência dos fios e os três diagramas. Links omitidos, porque o repositório é público; procure pelo nome. |
| **Enunciado** | https://github.com/vthayashi/PSI-Microcontroladores2-Aula10, copiado no `README.md`, que é também o relatório |
| **Grupo** | Bernardo Machado, Felipe Aihara e Francisco Astória: a atividade foi feita pelo grupo, e cada integrante fez uma parte de um projeto maior (informado pelo usuário em 07/12). A bancada usa duas FRDM-KL25Z (A e B) que conversam pela UART1 (PTE0/PTE1). O PC conduz os testes pela COM de cada placa (UART0 via DAPLink, 115200 bps). Até 06/12, o PC fazia o papel da outra placa. |
| **Situação** | 07/12: plano com duas placas aprovado, passos 0 a 4 feitos. O CT0 passou com o reset pelo pyocd, o enlace UART1 com a ponte nos cinco casos, o echo bot na placa B nos nove casos, e o async API (com a API assíncrona emulada) nos oito casos, inclusive o CT7 com as duas placas. **Passo 5 também feito: as conclusões estão na seção 5 do README, aprovadas pelo usuário em 07/12.** A bancada ficou com a ponte na A e o async na B. |

## PRÓXIMO PASSO: comece por aqui

O plano está cumprido. Pendências, todas registradas nas limitações da seção 5 do README:

1. ~~CT0c com as placas trocadas~~ **Feito em 07/12:** o CT0 inteiro passou (tentativa 5, `docs/evidence/ct0/placas_trocadas/`).
2. **Vídeo dos LEDs (opcional):** rodar o CT9 do echo bot enquanto o usuário filma a placa B. É preciso gravar o echo bot na B antes.
3. ~~Entrega~~ **Feito em 07/12:** a pasta "Aula 10" no Drive tem o relatório e as evidências. A atividade está finalizada. Se a folha de entrega (Drive > Aula 4) precisar citar a Aula 10, basta o link do repositório, com a branch `echo-bot-and-async-api`.

## Passo 4: async API (feito em 07/12)

Seção 4 do README. As placas ficaram na montagem cruzada, com a ponte na A.

1. **Testes antes do código (feito em 07/12):** `testes/test_async_api.py`.
   - **CT1 a CT6 e CT8**, com a B no async e a A na ponte, usam uma gravação só, de quatro ciclos, feita no `setUpClass`. O PC injeta `Hello` com o RX ligado e com ele desligado, 40 bytes, e `A` + 50 ms + `B`.
   - **CT8** lê o pino do LED verde da B pelo pyocd.
   - **CT7**, com as duas placas no async, roda com `PLACA_A=async`. A B é resetada 2,5 s depois da A, para os ciclos não coincidirem.
   - **Nesta bancada, o log da B sai pelo console dela e os pacotes pelo fio**, então eles não se misturam.
   - As funções de leitura do log foram conferidas com linhas sintéticas no formato do Zephyr: hexdump de 16 bytes por linha, minúsculo, com `|`.
   - Casos na seção 4 do README.
2. **Fase vermelha (feito em 07/12):** com o esqueleto do async na B e a ponte na A, conferidos na flash, o CT1 ao CT6 e o CT8 falharam sem log de ciclo, e o CT7 ficou como *skipped*.
3. **Implementação (feito em 07/12):**
   - **`lib/uart_assincrona`:** prefixo `uart_assinc_`, com os tipos `struct uart_event` do próprio Zephyr, que existem sem `CONFIG_UART_ASYNC_API`. A interrupção de RX fica sempre ligada e descarta os bytes com o RX desligado. O timeout é um `k_timer`, com ticks de 100 µs, e só atende uma UART.
   - **`src/async_api.c`:** o exemplo com o prefixo trocado. A fila foi criada com `K_FIFO_DEFINE`, porque no exemplo ela fica sem iniciar, e o verde pisca no `UART_TX_DONE`.
   - **`async_api.conf`:** `CONFIG_LOG_BACKEND_SHOW_COLOR=n`.
4. **Fase verde com a ponte na A (feito em 07/12):** passou na tentativa 3.
   - **Tentativa 1:** o teste misturava o log de antes do reset, o CT5 tinha o buffer ocupado pelo `Hello`, e o log saía com até 1 s de atraso (`CONFIG_LOG_PROCESS_TRIGGER_THRESHOLD=1` resolveu).
   - **Tentativa 2:** o log do ciclo 0 sai durante o reset pelo pyocd. O CT3 passou a medir a partir do ciclo 1.
   - **CT7 (feito em 07/12):** a fase vermelha usou `PLACA_A=async` com a ponte ainda na A, e nenhum envio pôde ser conferido. Na fase verde, com o async nas duas placas, 9 envios foram conferidos nos dois sentidos. Depois, a ponte voltou para a A, conferida na flash.
   - **Diagrama D2:** `docs/sequence-diagrams/async_api.d2` (e `.svg`), na seção 4.5. **Passo 4 feito.**

**Placa A trocada em 07/12, depois do passo 3.** A nova tem a série `0200000027944E450026301565600027D841000097969900` (COM11). Ela veio com o firmware de outro projeto (`[PLACA 1] Pronta (destino = placa 2)`, Zephyr 4.5.0-660), apagado com a autorização do usuário, e recebeu a ponte. Revalidação: os fios cruzados estão ligados nos dois sentidos, e os nove casos do echo bot passaram de novo (`docs/evidence/echo_bot/revalidacao_placa_a_nova/`). A A antiga, `…0028…`, é a placa do servo_tracker.

Para gravar a A, use `west flash -d <build> --probe 0200000027944e450026301565600027d841000097969900`. Para gravar a B, use `west flash -d <build> --probe 0200000025354e450049400e47d6000c2611000097969900`. Para um build de fonte temporária, acrescente `--no-rebuild`. Confira o que está em cada placa comparando a flash com o `zephyr.bin` pelo pyocd.

## Passo 3: echo bot na placa B, com a ponte na A (feito em 07/12)

Seção 3 do README. As placas ficaram na montagem cruzada.

1. **Testes antes do código (feito em 07/12):** `testes/test_echo_bot.py` foi adaptado à bancada. O PC fala pela COM da A, que roda a ponte conferida no `setUpClass`, reseta a B e ouve o console dela. Entraram o CT8 (o console da B não mostra `Echo:` nem a saudação) e o CT9, que lê os pinos dos LEDs da B no `GPIOB_PDOR` pelo pyocd: o verde acende pelo menos 3 vezes com 3 ecos, e o vermelho fica apagado até uma linha truncada e aceso depois. O vídeo fica como complemento. Casos e comportamento esperado na seção 3 do README. Decisões dos LEDs: o verde pisca 100 ms por eco, e o vermelho fica aceso até o reset.
2. **Fase vermelha (feito em 07/12):** com o esqueleto do echo bot na B e a ponte na A, conferidos na flash, os nove casos falharam por falta de saudação. A B deu boot com o esqueleto.
3. **Implementação (feito em 07/12, `0eb719d`):** `src/echo_bot.c` sobre o alias `uart-enlace` e `lib/led_status`, que entra no `CMakeLists.txt` para o echo bot e o async API. O exemplo oficial guarda o `\n` de um `\r\n` como primeiro caractere da linha seguinte; o nosso ignora o Enter com a linha vazia.
4. **Fase verde (feito em 07/12):** os nove casos passaram. CT1 em 3,7 ms; CT6 com 27 ecoadas e 13 perdidas; CT9 com 3 piscos do verde e o vermelho aceso depois da linha longa. Evidências em `docs/evidence/echo_bot/`. Diagrama D2 em `docs/sequence-diagrams/echo_bot.d2` (e `.svg`), na seção 3.5. **Passo 3 feito.**
5. Pendência do passo 2: o CT0c (reset seletivo) não foi repetido com a placa B nova.

## Passo 2: enlace UART1 e ponte (feito em 07/12)

Seção 2.4 do README.

1. ~~Casar A e B com as etiquetas do usuário.~~ **Feito em 07/12:** o usuário tirou o USB da placa marcada A, e a série que sumiu foi a `…0028…`, a A do código. Etiquetas e código batem.
2. Material: 4 fios jumper, 3 para ligar A e B e 1 para o loopback.
3. **Testes antes do código (feito em 07/12):** `testes/test_enlace.py`, com o CT-E1 (loopback), o CT-E2 (A → B), o CT-E3 (B → A), o CT-E4 (rajada de 2048 bytes) e o CT-E5 (rajadas nos dois sentidos ao mesmo tempo). A montagem dos fios é declarada em `MONTAGEM` (`loopback` ou `cruzada`); os casos da outra montagem ficam *skipped*. Casos na seção 2.4 do README. **No passo 2, as duas placas rodam a ponte**, para o PC injetar numa ponta e conferir na outra.
4. Esqueleto da ponte (só avisa `ponte: pronta`), com a UART1 no overlay, a escolha `ETAPA_*` do Kconfig renomeada para `FIRMWARE_*`, o `ponte.conf` e um preset. **Feito em 07/12:** os três firmwares compilam, todos com a UART1 no devicetree, e o esqueleto está gravado nas duas placas.
5. Jumper de loopback na placa A (PTE0 com PTE1), sem fios até a B. **CT-E1 vermelho feito em 07/12:** a A avisou `ponte: pronta` e nenhum byte voltou. A ponte está implementada (`86dffcc`) e gravada na A. **Verde, tentativa 1: falhou pela montagem.** O pyocd mostrou que os bytes saem pela UART1 e nada chega ao RX, e o teste elétrico mostrou o PTE0 sem ligação com o PTE1. Teste elétrico: ligar o bit SBK do `UART1_C2` (0x4006B003) põe o TX em 0, e os níveis dos pinos se leem no `GPIOE_PDIR` (0x400FF110), com o pyocd em attach. O script fica na pasta temporária da sessão (`teste_jumper.py`) e anexa a `docs/evidence/enlace/diagnostico_jumper.txt`. **Verde, tentativa 2: passou** (28 bytes em 4 ms), depois de o usuário refazer o jumper. No meio do caminho, o usuário chegou a ligar o PTE0 de uma placa no PTE1 da outra, achando que era o loopback: o teste elétrico nas duas placas (SBK em cada uma, lendo os quatro pinos) mostrou a ligação real.
6. Tirar o jumper e ligar os fios cruzados (PTE0 de uma placa no PTE1 da outra, e GND com GND). O usuário conhece os pinos pelo nome PTxx, não pelo número do conector J. **Feito em 07/12, com um erro meu no caminho:**
   - **Medição errada.** O teste elétrico (o TX de uma placa em 0 pelo bit SBK, lendo os quatro pinos) acusou o fio B.PTE0 → A.PTE1 sem ligação. O erro era do método: **o pyocd guarda as escritas numa fila e só as executa na próxima leitura da mesma sonda**. Eu escrevia na B e lia a A antes, então o efeito aparecia um passo atrasado, sempre como "A.PTE1=0" na linha "restaurado". Por causa disso, o usuário refez o fio, trocou a placa B e inverteu os fios, nada disso necessário. O teste de pull com o PTE0 da B como GPIO sofreu do mesmo erro. **Ao medir uma placa depois de escrever na outra, leia de volta na placa escrita antes**, para a fila andar. Os loopbacks e o sentido A → B mediram certo, porque a leitura era na mesma placa da escrita.
   - **Placa B trocada.** A nova B tem a série `0200000025354E450049400E47D6000C2611000097969900` (COM10). A antiga (`…0005…`) não tinha defeito.
   - **Rodada acidental.** O `west flash` recompila a pasta de build antes de gravar. O esqueleto compilado de um `src/ponte.c` temporário (o do commit `a9262de`, em `build_ponte_esqueleto/`) foi recompilado com a ponte, e a B recebeu a ponte. Os quatro casos passaram, mas a rodada não valeu como fase vermelha. **Para gravar um build de fonte temporária, use `west flash --no-rebuild`, e confira a flash comparando com o `zephyr.bin` pelo pyocd.**
   - **Fase vermelha:** com o esqueleto de verdade na B, conferido na flash, o CT-E2 ao CT-E5 falharam, com nada atravessando a B.
   - **Fase verde:** com a ponte nas duas placas, conferida na flash, o CT-E2 ao CT-E5 passaram. Linhas em 22 e 45 ms, rajada de 2048 bytes em 192 ms, rajadas nos dois sentidos em 329 ms, sem perda.
   - O CT0 não foi repetido com a B nova. O setUp do enlace reseta a B pelo pyocd e espera o boot dela a cada caso, mas o CT0c (reset seletivo) não foi refeito com ela.
7. **Feito em 07/12:** resultados na seção 2.4 do README e diagrama D2 em `docs/sequence-diagrams/enlace_ponte.d2`, gerado em `.svg`.

Antes de commitar uma saída com falha, encurtar os caminhos locais dos tracebacks.

## Passo 1: CT0 com duas placas (feito em 07/12)

- Placas no USB pelo conector **"SDA"**, sem fios entre elas, identificadas pelo `LinkServer probes` e pelo `python -m serial.tools.list_ports -v`:
  - **A:** série `0200000026284E450028900666A40029CCA1000097969900`, sonda #1, COM8. É a placa do servo_tracker, que rodava em modo calibração. A gravação do esqueleto apagou esse firmware; para voltar, basta regravá-lo pelo projeto servo_tracker.
  - **B:** série `0200000026284E450005900666A4001CCCA1000097969900`, sonda #2, COM9. Tinha um echo bot antigo (`[A] echo_bot pronto`, sem banner), talvez de um colega. Também foi apagado.
- `LinkServer probe <série> dapinfo` escolhe a sonda pela série (código 0). Uma série inexistente dá "No probes matched" (código −1), então um erro de série falha alto em vez de agir na placa errada.
- Testes: `e5f89e1`. `testes/uart_teste.py` acha cada placa pela série e reseta só ela, e `testes/test_infra.py` tem o CT0a, o CT0b e o CT0c.
- **Tentativa 3 (vermelho, `838607a`):** o reset pelo LinkServer (`probe <série> wiretimedreset 50`) roda sem erro e **não reinicia a placa** com este DAPLink. A placa A, com o servo_tracker imprimindo a cada 0,25 s, continuou imprimindo. Evidência em `docs/evidence/ct0/tentativa3_linkserver/`.
- **Reset pelo pyocd (`e19cca3`):** `python -m pyocd reset -u <série> -t kl25z -m hw`, que reiniciou as duas placas num diagnóstico fora da suíte.
- **Gravação:** o modo automático do Claude Code bloqueou o `west flash` até o usuário dizer "pode gravar". `west flash -d build --probe <série>` gravou cada placa pela sonda certa. **Não usar `--dev-id`:** o runner do LinkServer o ignora e grava sempre a primeira placa.
- **Tentativa 4 (verde):** CT0a, CT0b e CT0c passaram. O boot de cada placa mostrou o banner e `echo_bot: esqueleto, ainda sem eco`. O boot acontece enquanto o pyocd ainda roda (cerca de 1 s), então o banner já está na porta quando o comando termina. Evidência em `docs/evidence/ct0/`.

## O que o enunciado pede

- **Etapa 1: echo bot.** Baseado no exemplo oficial `samples/drivers/uart/echo_bot` (UART por interrupção). A placa ecoa cada linha recebida.
- **Etapa 2: async API.** Baseado em `samples/drivers/uart/async_api`. A cada 5 s, envia de 1 a 4 pacotes e alterna o RX entre ligado e desligado.
- **Por etapa:** descrição, casos de teste em TDD, implementação, evidências em `docs/evidence/<etapa>/` e diagrama de sequência D2 em `docs/sequence-diagrams/`.
- **No fim:** conclusões.

## Decisões tomadas com o usuário (30/11)

1. **A Etapa 2 usa uma API assíncrona emulada.** Os drivers de UART da KL25Z no Zephyr 4.2 (`uart_mcux_lpsci` e `uart_mcux`) só declaram `SERIAL_SUPPORT_INTERRUPT`. O `CONFIG_UART_ASYNC_API` exige `SERIAL_SUPPORT_ASYNC`, então o exemplo oficial não compila. A camada `UART_ASYNC_TO_INT_DRIVEN_API` faz o contrário, e só o driver da Nordic a usa. Solução: `lib/uart_assincrona`, com a mesma API e os mesmos eventos (`uart_tx`, `uart_rx_enable`, `uart_rx_buf_rsp`, `UART_TX_DONE`, `UART_RX_RDY`, `UART_RX_BUF_REQUEST`) sobre a UART por interrupção. Vale confirmar com o professor.
2. **O LED do nome da branch:** o verde (PTB19) pisca a cada dado entregue, e o vermelho (PTB18) acende quando um dado se perde (linha truncada ou fila cheia). A lib planejada é `lib/led_status`.
3. **Diagramas D2:** a ferramenta foi instalada em 07/12 com `winget install --id Terrastruct.D2`, na versão 0.10.1. É um MSI de usuário, sem administrador, e o Smart App Control não a bloqueou. Ela fica no PATH do usuário (`d2 arquivo.d2 arquivo.svg`). Use a sintaxe nova: `shape: sequence-diagram` e grupos de mensagens com `shape: edge-group`; a antiga, `sequence_diagram`, dá aviso de que vai sair no D2 1.0.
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
- **Três firmwares no Kconfig:** `ponte` (placa A: repassa bytes entre o PC e o fio; é o terminal do echo bot e o instrumento dos testes), `echo_bot` (placa B) e `async_api` (placa B, e também a A no teste final). Desde o passo 2, a escolha se chama `FIRMWARE_*`, e não mais `ETAPA_*`, porque a ponte não é uma etapa. No passo 2, as duas placas rodam a ponte.
- **Gravar e resetar uma placa específica:** para gravar, `west flash -d <build> --probe <serial>`; o runner do LinkServer ignora o `--dev-id` do west. Para resetar, `python -m pyocd reset -u <serial> -t kl25z -m hw`. O `LinkServer probe <serial> wiretimedreset 50` roda sem erro, mas não reinicia a placa com o DAPLink (CT0, tentativa 3).
- Os casos CT1 a CT7 do echo bot continuam os mesmos. Muda só a bancada: o PC fala pela COM da placa A e reseta a placa B.

## Método (TDD), escrito também no README, seção 2.1

Um commit por fase: testes antes, fase vermelha (`tdd_vermelho.txt`), implementação, fase verde (`tdd_verde.txt` e `ctN_output.txt`) e diagrama D2. O histórico do git prova a ordem.

## Plano (um commit com push por fase)

| # | Passo | Situação |
|---|---|---|
| 0 | Replanejamento com duas placas: README (seções 1, 2 e 2.3) e este arquivo | **Feito em 07/12** |
| 1 | CT0 com duas placas: achar, resetar e ler o boot de cada placa (CT0a, CT0b e CT0c) | **Feito em 07/12** (passou na tentativa 4, com o reset pelo pyocd) |
| 2 | Enlace UART1 e ponte: CT-E1 (loopback), CT-E2 (A → B), CT-E3 (B → A), CT-E4 (rajada de 2 KB) e CT-E5 (rajadas nos dois sentidos) | **Feito em 07/12** (os cinco casos passaram; diagrama D2 feito) |
| 3 | Etapa 1: echo bot na placa B, com a ponte na A (CT1 a CT9) | **Feito em 07/12** (os nove casos passaram; diagrama D2 feito) |
| 4 | Etapa 2: async API, primeiro na placa B com a ponte na A, depois nas duas placas (CT1 a CT8) | **Feito em 07/12** (passou na tentativa 3; CT7 nas duas placas; diagrama D2 feito) |
| 5 | Conclusões | **Feito em 07/12** (seção 5 do README, aprovada pelo usuário) |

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
- **UART1:** provada no hardware pelo CT-E1 (loopback na placa A, 07/12).
- **Relógio dos testes:** usar `time.perf_counter()`. No Python 3.12 para Windows, o `time.monotonic()` só anda de 15,6 em 15,6 ms; ele foi trocado em `78a74b9`, depois de o CT-E1 medir "0 ms".
- **Reset:** só o do pyocd funciona com o DAPLink (CT0, tentativas 3 e 4). O pyocd segura a sonda por cerca de 1 s; se um caso precisar medir o tempo de boot, contar do início do comando, não do fim.
- **Fiação:** TX com TX faz as duas saídas brigarem. Seguir a tabela da seção 2.3 do README e ligar o GND.
- **COMs mudam de número com duas placas:** os testes acham as placas pelo número de série.

## Arquivos da branch

- `src/echo_bot.c`, `src/async_api.c`, `src/ponte.c`: esqueletos por enquanto. O da ponte só avisa `ponte: pronta`.
- `CMakeLists.txt`: compila o arquivo de `src/` do firmware escolhido no Kconfig.
- `Kconfig`: a escolha do firmware, com `FIRMWARE_ECHO_BOT` (padrão), `FIRMWARE_ASYNC_API` ou `FIRMWARE_PONTE`. Até 07/12, se chamava `ETAPA_*`.
- `prj.conf`: o que vale para os três firmwares (`SERIAL`, `UART_INTERRUPT_DRIVEN`, `GPIO`).
- `async_api.conf`: liga a etapa 2 e acrescenta `LOG`, `NET_BUF` e `TEST_RANDOM_GENERATOR`.
- `ponte.conf`: liga a ponte da bancada.
- `boards/frdm_kl25z.overlay`: a UART1 (PTE0/PTE1, com pull-up) e o alias `uart-enlace`, em todos os firmwares. **Um overlay novo só entra num build do zero** (`west build -p always`): o build incremental não reconfigura o CMake e segue sem ele, sem avisar. Aconteceu em 07/12 com `build/` e `build_async_api/`.
- `CMakePresets.json` e `.vscode/`: o projeto da extensão MCUXpresso, com as configurações de build `build` (etapa 1, em `build/`), `async_api` (etapa 2, em `build_async_api/`) e `ponte` (em `build_ponte/`). O `mcux_include.json` tem caminhos deste computador e fica fora do git. A extensão o recria no primeiro build.
- `testes/`: `uart_teste.py`, `test_infra.py`, `test_enlace.py` e `test_echo_bot.py`.
- `docs/evidence/echo_bot/`, `docs/evidence/async_api/`, `docs/sequence-diagrams/` (com `.gitkeep`).
- `docs/contexto-claude/`: este contexto, trazido do computador anterior. O `platformio.ini` da Aula 7 está guardado em `harness/platformio_aula7_semaforo.ini`.
