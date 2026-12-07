# Contexto para continuar em outra máquina

Gerado em 06/12/2026 para levar o trabalho de Microcontroladores 2 a outra máquina. Junto com esta branch, `echo-bot-and-async-api`, vem o que normalmente fica fora do git: o contexto do Claude Code (a pasta `!harness` e a memória), um script de captura e um trabalho nunca commitado (o stash).

**Atualização de 07/12/2026:** no computador novo, o repositório fica em `c:\LOQ\Software\MicroControladores\uc2`, e esta pasta, em `docs/contexto-claude/`. A Aula 10 passou a compilar com o west (Zephyr 4.5), num projeto da extensão MCUXpresso. O que os passos 4 a 6 dizem sobre o PlatformIO agora vale só para as branches das outras aulas.

## O que tem aqui

| Caminho | O que é | Para onde vai na outra máquina |
|---|---|---|
| `harness/` | Cópia da pasta `!harness`: um arquivo por aula, com branch, decisões, estado e próximos passos, mais o índice. **Os links e IDs do Drive foram omitidos**, porque o repositório é público e o Drive está compartilhado por link. Procure as pastas pelo nome no Drive "MicroControladores 2". | `!harness/` na raiz do repositório |
| `memoria/` | A memória do Claude Code para este projeto: regras de trabalho e ponteiros para a `!harness` | `~/.claude/projects/<pasta>/memory/` (passo 3) |
| `ferramentas/captura_serial.py` | Grava a serial com o tempo de cada linha (Aulas 5 e 7) | Onde preferir |
| `stash_threads_preempcao.patch` | Demonstração de preempção com dois LEDs e prioridades diferentes, feita na branch `threads` e nunca commitada | Aplicar na branch `threads` (passo 7) |

## Como restaurar

1. **Clonar e trocar de branch:**
   ```
   git clone https://github.com/bmchad/uc-aula1-fork
   cd uc-aula1-fork
   git switch echo-bot-and-async-api
   ```
   As outras aulas estão nas outras branches do GitHub: `baremetal`, `threads`, `race-condition`, `acelerometro-serial`, `solution-race-condition` e `semaforo-pedestres-veiculo`.

2. **Contexto da `!harness`:** copie `docs/contexto-claude/harness/` para `!harness/` na raiz. A `!harness` fica fora do git de propósito: atualize a cópia local, e não esta pasta, quando o trabalho avançar.

3. **Memória do Claude Code:**
   - abra o Claude Code uma vez na pasta do projeto, para a pasta dele ser criada;
   - copie `docs/contexto-claude/memoria/*` para `~/.claude/projects/<pasta>/memory/`;
   - `<pasta>` é o caminho do projeto com tudo o que não é letra nem número trocado por `-`. Neste computador é `c--LOQ-Software-MicroControladores-uc2`, que vem de `c:\LOQ\Software\MicroControladores\uc2`.

4. **`platformio.ini`:** copie `platformioini.example` para `platformio.ini`. Se os pacotes do PlatformIO ficarem numa pasta própria, acrescente `core_dir = <pasta>` na seção `[platformio]`. O `.ini` fica fora do git e não muda ao trocar de branch: ao mudar de aula, refaça a partir do `platformioini.example` daquela branch.

5. **Programas:**
   - **PlatformIO.** O Zephyr 4.2 e o gcc 9.2.1 vêm sozinhos, pelo `platform_packages` do `.ini`.
   - **LinkServer da NXP** (instalado em `C:/NXP`). Ele grava as placas (`upload_protocol = custom`) e reseta a placa nos testes da Aula 10. Sem ele, dá para gravar com `upload_protocol = mbed`, mas os testes ficam sem reset.
   - **Python 3 com pyserial:** `pip install pyserial`.
   - **D2,** para os diagramas da Aula 10: `winget install terrastruct.d2`.

6. **Windows com Smart App Control:** esse recurso bloqueia o `g++` e o `collect2` do gcc 8.2.1. Por isso há o `device_guard_fix.py` e a troca para o gcc 9.2.1. Em outra máquina, sem esse bloqueio, nada disso atrapalha.

7. **Stash, se quiser recuperar:**
   ```
   git switch threads
   git apply docs/contexto-claude/stash_threads_preempcao.patch
   ```
   O arquivo do patch só existe nesta branch. Copie-o para fora antes de trocar de branch.

8. **Placas:** os testes acham cada placa pelo número de série do DAPLink, não pela COM, que muda de número. O padrão são as placas A e B desta bancada, em `testes/uart_teste.py`. Para outras placas, defina `SERIE_PLACA_A` e `SERIE_PLACA_B`, por exemplo `$env:SERIE_PLACA_A = "0200..."` no PowerShell. O `LinkServer probes` mostra os números de série.

## Como retomar com o Claude Code

Abra o Claude Code na pasta do projeto, já com os passos 2 e 3 feitos, e peça:

> Leia `!harness/00_indice.md` e `!harness/aula10_led_uart.md` e continue a Aula 10 a partir do "PRÓXIMO PASSO".

A memória restaurada já aponta para esses arquivos e traz as regras de trabalho:
- commit e push a cada alteração;
- desenvolvimento orientado a testes na Aula 10, com cada fase num commit.

## Onde cada aula parou

| Aula | Branch | Situação |
|---|---|---|
| 1 a 6 | Ver o índice | Concluídas. A Aula 5 tem os testes T2 e T3 pendentes. |
| 7: semáforos | `semaforo-pedestres-veiculo` | Etapa 1 testada. Na etapa 2, o mestre não recebe o PARADO da escrava (suspeita: jumpers com mau contato). **Essa branch ainda usa o gcc 8.2.1 no `platformioini.example`**: troque para o 9.2.1 se o build falhar ao ligar. |
| 10: UART | `echo-bot-and-async-api` | Preparação feita, testes do echo bot escritos antes do código. **CT0 pendente:** a placa sumiu do USB depois de um teste de reset por break. |

## O que não veio, e por quê

- **O transcript da sessão:** tem dados pessoais, e uma sessão não pode ser carregada em outra máquina. A `!harness` e a memória existem justamente para substituí-lo.
- **A branch local `backup/baremetal-antes-rebase`:** backup de antes de um rebase. A `baremetal` publicada já tem a versão final.
- **A branch local `acelerometro`:** aponta para o mesmo commit da `race-condition`, que já está no GitHub.
- **A pasta "Código Gerar Gráfico e Ler Serial":** são os scripts do professor da Aula 5, que já foi concluída. Ficam com ele.
- **O `platformio.ini` local:** tem caminhos do computador anterior. O `platformioini.example` basta.
