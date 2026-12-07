# Índice: Microcontroladores 2 (FRDM-KL25Z + Zephyr)

Contexto para retomar o trabalho deste repositório. Há um arquivo por projeto (aula), com a branch, a pasta do Drive, o estado e as pendências. Atualizado em 18/11/2026.

## Regras de trabalho

- **Commit e push a cada alteração (pedido do usuário em 18/11/2026, vale sempre):** depois de cada mudança em arquivos versionados, faça um commit com mensagem descritiva e o push para a branch atual, sem esperar novo pedido.
  - Um commit por mudança lógica. Nos testes do plano da dupla, um teste por commit.
  - Nunca commitar o que fica fora do git: esta pasta `!harness/`, o `platformio.ini`, a pasta de scripts do professor.
  - Nunca commitar diagnósticos temporários. Remova antes de commitar.
  - Confira antes que não vai e-mail nem caminho local no commit: o repositório é público.
  - Sem linhas de atribuição na mensagem.

## Links gerais

- **Repositório (público):** https://github.com/bmchad/uc-aula1-fork. É um fork do repositório da disciplina; `main` é o original.
- **Drive "MicroControladores 2":** [link do Drive omitido: o repositório é público; procure a pasta pelo nome] Está compartilhado por link, e é o link que o professor recebe na folha de entrega.
- **Folha de entrega:** PDF com nome, link do repositório e link do Drive, em Drive > Aula 4 > "MicroControladores2 (2).pdf".

## Projetos

| Aula | Projeto | Branch | Pasta do Drive | Situação | Arquivo |
|---|---|---|---|---|---|
| 1 | Pisca LED baremetal | `baremetal` | Aula 1 | Concluído | [aula1_baremetal.md](aula1_baremetal.md) |
| 1 | Pisca LED com threads | `threads` | Aula 1 / Aula 2 | Concluído; há trabalho não commitado no stash | [aula1_threads.md](aula1_threads.md) |
| 4 | Race condition e prompt para IA | `race-condition` | Aula 4 | Concluído | [aula4_race_condition.md](aula4_race_condition.md) |
| 5 | Acelerômetro e serial | `acelerometro-serial` | Aula 5 | Testes T0, T1 e T4 a T7 feitos; T2 parcial; T3 pendente | [aula5_acelerometro_serial.md](aula5_acelerometro_serial.md) |
| 6 | Solução da race condition | `solution-race-condition` | Aula 6 | Concluído | [aula6_solucao_race_condition.md](aula6_solucao_race_condition.md) |
| 7 | Semáforos de pedestres e veículos | `semaforo-pedestres-veiculo` | Ainda não existe | Etapa 1 testada. Etapa 2 montada, mas **o mestre não recebe o PARADO da escrava**. O próximo passo está no topo do arquivo da aula. | [aula7_semaforo_pedestres_veiculos.md](aula7_semaforo_pedestres_veiculos.md) |
| 10 | Comunicação UART (echo bot e API assíncrona emulada), com LEDs de evidência | `echo-bot-and-async-api` (antes `led-uart`) | Aula 10 | Em andamento, com duas placas conversando pela UART1 (plano de 07/12). O CT0, o enlace UART1 com a ponte, o echo bot (etapa 1) e o async API (etapa 2, com a API assíncrona emulada) **Concluído em 07/12:** todos os casos passaram, e as conclusões estão na seção 5 do README. O relatório e as evidências estão na pasta Aula 10 do Drive. Opcional: vídeo dos LEDs | [aula10_led_uart.md](aula10_led_uart.md) |

O Drive não tem pasta "Aula 3".

## Ambiente (vale para todos os projetos)

Atualizado em 07/12/2026, quando o trabalho passou para outro computador. As portas e os caminhos abaixo são os deste computador. Os registros antigos das aulas e as evidências citam a COM15 e a COM16 do computador anterior.

- **Placa:** FRDM-KL25Z (MKL25Z128VLK4, Cortex-M0+, 48 MHz).
  - LED RGB, ativo em nível baixo: verde PTB19 (`led0`), azul PTD1 (`led1`), vermelho PTB18 (`led2`). **Não há LED amarelo.**
  - Botões no devicetree: `sw0` (PTA16) e `sw1` (PTA17).
  - Acelerômetro MMA8451Q na I2C0, endereço 0x1D.
- **Aula 10, desde 07/12/2026: Zephyr 4.5.0 pelo west**, num projeto da extensão MCUXpresso for VS Code (pasta `uc2`, que é o próprio repositório).
  - **Workspace do west:** `~/zephyrproject`, fora do projeto. Por isso o `ZEPHYR_BASE` precisa apontar para `~/zephyrproject/zephyr`.
  - **west:** o Smart App Control bloqueia o `west.exe`. Use o Python do MCUXpresso: `~/.mcuxpressotools/.mcux-venv-3.12/Scripts/python.exe -m west`.
  - **Compiladores:** o west usa o Arm GNU 14.2 de `~/.mcuxpressotools`, configurado no `.west/config` do workspace. Os presets do MCUXpresso usam o Zephyr SDK 1.0.1, em `~/zephyr-sdk-1.0.1`.
  - **Build e gravação:** etapa 1, `west build -b frdm_kl25z`; etapa 2, `west build -b frdm_kl25z -d build_async_api --extra-conf async_api.conf`. Para gravar, `west flash -d <pasta do build>`.
- **Aulas 1 a 7 (outras branches): Zephyr 4.2.0 pelo PlatformIO** (`platform_packages = platformio/framework-zephyr@~3.40200.0`). **O PlatformIO não está instalado neste computador.** No anterior, ele ficava em `D:/DevTools/.platformio`.
  - **Ambientes por branch:** até a Aula 6, `frdm_kl25z`. Na Aula 7, `mestre`, `escrava` e `placa_unica`. Na Aula 10, até 06/12, `echo_bot` e `async_api`.
  - **Compilador:** arm-none-eabi-gcc 9.2.1 desde 30/11/2026. Antes era o 8.2.1, que agora tem o `collect2` bloqueado (ver "Estado do repositório").
  - **`platformio.ini`:** fica fora do git e não muda ao trocar de branch. Ao trocar, copie o `platformioini.example` da branch.
  - **Gravação:** `upload_protocol = custom`, com o `mcuxpresso_tools.py` chamando o LinkServer mais novo em `C:/NXP`. `pio run -e <ambiente> -t upload` grava e reseta a placa.
  - **`zephyr_link_fix.py`:** acrescenta `-mcpu=cortex-m0plus -mthumb` ao link. Sem isso, a libgcc em modo ARM faz a placa cair em HardFault no boot, na primeira divisão (configuração do clock).
- **LinkServer:** `C:\NXP\LinkServer_26.9.130`, fora do PATH. O `west flash` precisa dele no PATH. Para resetar uma placa, use o pyocd (`python -m pyocd reset -u <série> -t kl25z -m hw`): o `wiretimedreset` do LinkServer roda sem erro, mas não reinicia a placa com o DAPLink (Aula 10, CT0).
- **Serial:**
  - **Duas placas desde 07/12**, ambas com DAPLink (VID:PID 0D28:0204), a 115200 bps. Ache-as pelo número de série, porque a COM muda. A placa A tem a série `…26301565600027D8…` (COM11) e a B, `…49400E47D6…` (COM10). As duas foram trocadas em 07/12: a A anterior era a `…0028900666A4…`, do servo_tracker, e a B anterior, a `…0005900666A4…`. As séries completas estão em `testes/uart_teste.py`. As portas COM4 a COM7 são Bluetooth.
  - Na Aula 7, a segunda placa (escrava) tem o probe `0200000025154e45002e60044659004db521000097969900`. Com as duas no USB, a gravação pelo LinkServer não escolhe a placa: grave com uma placa só no USB. A porta da escrava neste computador ainda não é conhecida.
  - A placa `…0028900666A4…`, que foi a A até 07/12, é a do projeto `servo_tracker`, e o firmware dele foi apagado pela ponte: regrave-o pelo projeto antes de usá-la lá. **Só um programa por vez pode abrir cada porta.** Se der "Acesso negado", feche o monitor do outro projeto (por exemplo, o Serial Monitor do VS Code).
- **Truque de teste:** regravar a placa (`west flash`, ou `-t upload` no PlatformIO) a reseta sem tocar nela. É útil quando a placa precisa ficar parada, como na calibração.

## Estado do repositório

- **Branch `acelerometro`:** sobra vazia, que aponta para o mesmo commit de `race-condition`. Pode ser apagada.
- **Branch `backup/baremetal-antes-rebase`:** backup local de antes de um rebase da `baremetal`.
- **`stash@{0}` ("WIP threads main.c"):** uma demonstração de preempção com dois LEDs e prioridades diferentes, feita na branch `threads` e nunca commitada. Para recuperar: `git switch threads && git stash pop`.
- **Pasta "Código Gerar Gráfico e Ler Serial/":** os scripts do professor da Aula 5. Está fora do git, com a `PORTA_SERIAL` trocada para COM15.
- **Falhas intermitentes de build:** já apareceram "CreateProcess: No such file or directory" (16/11, provavelmente o Smart App Control), um Kconfig gerado corrompido (17/11) e arquivos de `.pio/build` travados por outro processo (18/11, `WinError 32`, provavelmente o IntelliSense do PlatformIO rodando o CMake ao mesmo tempo). Nos três casos, repetir o build resolveu.
- **Device Guard bloqueia o `arm-none-eabi-g++.exe` (18/11, não é passageiro):**
  - O build falha com "bloqueado pela política do Device Guard" (Error 4551) ao compilar o `__dummy.cpp` vazio que o PlatformIO sempre gera. O projeto não tem C++.
  - Solução: o `device_guard_fix.py` (`post:` em `extra_scripts`) troca o `CXX` pelo `arm-none-eabi-gcc` no ambiente principal e no clone que compila o `__dummy.cpp`.
  - Na branch `semaforo-pedestres-veiculo` o script já existe. Nas outras branches, só vai ser necessário num build do zero.
- **Desde 30/11/2026 o Smart App Control também bloqueia o `collect2.exe` do gcc 8.2.1:**
  - Sintoma: `arm-none-eabi-gcc: error: CreateProcess: No such file or directory` ao ligar o `firmware-pre0.elf`. Executado direto, o `collect2.exe` dá "Permission denied".
  - Solução: usar o compilador 9.2.1 (xPack, pacote `toolchain-gccarmnoneeabi@1.90201.191206`, já instalado). No `platformio.ini`, `platform_packages` inclui `platformio/toolchain-gccarmnoneeabi@~1.90201.0`. O 9.2.1 compila e liga normalmente.
  - Já aplicado na branch `led-uart`. **A `semaforo-pedestres-veiculo` (e qualquer outra branch) precisa da mesma troca para voltar a compilar.**
  - O `platformio.ini` da Aula 7 está guardado em `!harness/platformio_aula7_semaforo.ini` (ainda com o 8.2.1).
