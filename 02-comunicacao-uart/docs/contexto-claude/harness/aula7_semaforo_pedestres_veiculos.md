# Aula 7: Semáforos de pedestres e veículos

| | |
|---|---|
| **Branch** | `semaforo-pedestres-veiculo`, último commit `24663b1` (18/11/2026), já no GitHub |
| **Drive** | Ainda não existe pasta para esta aula |
| **Enunciado** | Repositório do professor: https://github.com/vthayashi/PSI-Microcontroladores2-Aula07 (copiado no início do `README.md`) |
| **Dupla** | Felipe. Repositório dele: https://github.com/FelipeAihara/PSI-Microcontroladores2-Aula07. O conteúdo está na branch `felipe` (PR #2); a `main` só tem o título. |
| **Situação** | Etapa 1 (uma placa) testada e relatada. Etapa 2 (mestre e escrava) montada, mas **as placas não se comunicam**: o mestre não recebe o PARADO da escrava. |

## PRÓXIMO PASSO: comece por aqui

### 1. Problema aberto: o mestre não recebe o PARADO da escrava

- **Sintoma:** o mestre (COM15, ambiente `mestre`, commit `24663b1`) imprime `carros aguardando a escrava parar` a cada 10 s, com a escrava ligada. Ou seja, ele lê PARADO = 0 lógico, com 3,3 V no D11.
- **Por que não é o código:** uma escrava energizada sempre publica PARADO = 1 (0 V no D12 dela) antes de esperar a vez, inclusive no boot e no modo noturno. Se o mestre não vê isso, o defeito está em um destes lugares:
  1. **Escrava sem energia.** Ela estava na bateria, e não foi confirmado se os LEDs dela acendiam.
  2. **GND comum entre as placas.**
  3. **Caminho do PARADO:** D12 (PTD3) da escrava → 1 kΩ → D11 (PTD2) do mestre. **O usuário suspeita dos jumpers velhos da universidade (mau contato).**
- **Já descartado pelo usuário:** fios trocados (D12 no D12) e NOTURNO no pino errado. O único erro de montagem encontrado foi um resistor de 1 kΩ indo para o GND em vez de ficar em série. Ele deixava o NOTURNO sempre ativo e fazia a escrava entrar no modo noturno. Já corrigido.
- **Como isolar o defeito:**
  - **Multímetro** entre o D11 do mestre e o GND, com as duas placas ligadas:
    - perto de 0 V: o PARADO chega, e o problema está no mestre;
    - perto de 3,3 V: o caminho está aberto. Meça o D12 da escrava, que deve dar perto de 0 V, e depois os dois lados do resistor.
  - **Trocar** os jumpers do PARADO e do GND.
  - **Escrava no USB** também (COM16), sem a bateria, capturando as duas portas juntas. Para captura as duas podem ficar no USB; para gravar, só uma.
  - **Opção:** firmware de teste de cabos em loopback numa placa (D12 no D11, D2 no D3), que alterna os sinais e conta os erros enquanto se mexe nos fios. Serve também de TU06.

### 2. Correções de código

1. **FEITA no commit `5890a32`, falta gravar e testar na placa: PARADO em curto com o GND.** Era o único caso que ainda abria as duas ruas juntas. O mestre lia "escrava parada" para sempre, dava a vez, a escrava abria, e ele cancelava depois de 3 s e reabria junto com ela. Agora, depois de cancelar, ele espera `ESPERA_CANCELADA_MS` = 5 s (o verde e o amarelo da escrava, mais margem).
   - **Teste com o mestre sozinho:** gravar o ambiente `mestre` e ligar o D11 do mestre ao **GND** por 1 kΩ. O vermelho deve durar 3 + 5 s, com o aviso "escrava nao pegou a vez: esperando o ciclo dela".
   - A escrava também deve ser regravada, só para as duas ficarem na mesma versão. A mudança só roda no mestre.

As outras três propostas ainda esperam o OK do usuário:
2. **Filtro no NOTURNO:** duas leituras iguais com 20 ms entre elas, para um ruído não pôr a escrava no noturno.
3. **Probe fixo por ambiente no upload** (opção `--probe` do LinkServer), para não gravar a placa errada com as duas no USB.
4. **Imprimir no boot o nível das entradas** VEZ, PARADO e NOTURNO, para um fio errado aparecer na hora.

### 3. Depois: testes do plano da dupla, um teste por commit

- **Origem:** o plano está no repositório do Felipe (branch `felipe`, `testes/plano-de-testes.md`), com TU01 a TU06, TIS01 a TIS09 e TV01. Só o TU01 tem o caso de teste preenchido. Os `main.c` dos testes estão vazios.
- **Do usuário (Machado):** TU03, TU04, TU06, TIS02, TIS04, TIS05, TIS08, TIS09 e TV01. Os outros são do Felipe. TU01, TU02 e TIS01 já têm evidência no relatório da etapa 1.
- **Plano proposto:**
  - **Commit 0 (infraestrutura):** pastas `testes/` iguais às do Felipe; monitor de LEDs que lê os 4 pinos a cada 5 ms e acusa violações (falta confirmar que ler o pino de saída funciona); um ambiente por teste; `modo_noturno_pedir()` para os testes; scripts de captura e análise versionados.
  - **Com uma placa:** TU03, TU04, TU06, TIS02, TIS04 e TIS05.
  - **Com as duas:** TIS08, TIS09 e TV01.
  - Cada commit traz o `main.c` do teste, o `README.md` do teste com a tabela preenchida e o resultado, as evidências e a atualização do relatório.
- **Decisões em aberto com o usuário:**
  - em qual repositório entregar (o fork dele ou o do Felipe);
  - a arquitetura da dupla. A do Felipe usa PEDIDO e CARROS_PARADO em PTE21 a 23 (porta E, sem interrupção), repete o CARROS_PARADO e não tem fio de noturno. A nossa é mestre e escrava, implementada e testada;
  - o escopo (só os 9 do usuário, o recomendado).
- **Para o TU06:** a falha do pull-down, descrita abaixo, é um bom resultado para registrar.

## Estado do código

| Commit | Conteúdo |
|---|---|
| `50f603f` | `device_guard_fix.py` (Device Guard bloqueia o g++) |
| `8ae444e` | Bibliotecas e etapa 1 |
| `cbe2cc6` | Um arquivo por placa: `src/mestre.c` e `src/escrava.c`, no lugar do jumper |
| `22d460a` | Relatório da etapa 1 no `README.md` e evidências em `docs/semaforo/` |
| `24663b1` | Sinais entre placas ativos em nível baixo, ambiente `placa_unica` e `zephyr_overlay_fix.py` |
| `5890a32` | O mestre espera 5 s depois de cancelar a vez (correção do PARADO em curto). Ainda não gravado nas placas. |

- **Arquitetura:** cada placa é um cruzamento completo, e as duas trabalham em fases opostas, como duas ruas. O mestre decide de quem é a vez. O projeto completo está no `src/README.md`.
  - Carros no LED RGB da placa: vermelho PTB18, verde PTB19, amarelo com os dois.
  - Pedestres em LEDs avulsos: vermelho no D6 (PTC8) e verde no D7 (PTC9), com 220 Ω.
- **Bibliotecas:**
  - `lib/enlace`: papel `ENLACE_UNICA`, `ENLACE_MESTRE` ou `ENLACE_ESCRAVA`;
  - `lib/modo_noturno`;
  - `lib/semaforo_pedestres`;
  - `lib/semaforo_veiculo`, que contém o handshake.
- **Ambientes do PlatformIO:**
  - `mestre`: etapa 2, e é o `default_envs`;
  - `escrava`;
  - `placa_unica`: etapa 1, com `-DUMA_PLACA=1`.
- **Gravado nas placas em 18/11:** o `mestre` (versão `24663b1`) na placa da COM15 e a `escrava` (versão `24663b1`) na placa da COM16, cujo probe é `0200000025154e45002e60044659004db521000097969900`.
- **Nada pendente de commit no repositório.** Esta pasta `!harness/` fica fora do git.

## Fiação da etapa 2

| Fio | De | Para | Sinal |
|---|---|---|---|
| 1 | GND | GND | Referência comum, o primeiro a ser ligado |
| 2 | D12 do mestre → 1 kΩ em série | D11 da escrava | VEZ |
| 3 | D12 da escrava → 1 kΩ em série | D11 do mestre | PARADO |
| 4 | D2 do mestre → 1 kΩ em série | D3 da escrava | NOTURNO |

- **Polaridade:** os sinais são **ativos em nível baixo**. O fio em 0 V é 1 lógico, e o fio solto lê 3,3 V pelo pull-up, que é o estado seguro.
- **Botões:** o noturno fica no D9, só no mestre. A travessia fica no D10, nas duas placas. Para apertar, encosta-se o fio no GND.
- **Alimentação da escrava:** o mais seguro é um power bank no USB. Nunca ligar a bateria no 3V3 ou no 5V. Com a escrava na bateria, só a serial do mestre fica registrada.

## Descobertas de 18/11

- **A KL25Z não tem pull-down interno no PTD2.** Pedindo pull-down, o PCR continua `0x107`, com o bit PS fixo em 1 (pull-up). O firmware de diagnóstico leu esse valor. Fio solto lia 1, e com o PARADO solto as duas ruas podiam abrir juntas. Por isso os sinais viraram ativos em nível baixo, com pull-up.
- **Efeito da nova polaridade:** com os fios ligados e uma placa desligada, o pino dela fica perto de 0 V, que é o sinal ativo. Com o mestre desligado, a escrava entra no modo noturno. Isso é aceitável.
- **O builder Zephyr do PlatformIO não refaz o devicetree quando só o `app.overlay` muda.** O `zephyr_overlay_fix.py` (`pre:`) resolve, e foi testado. Mesmo assim, confira sempre `.pio/build/<ambiente>/zephyr/zephyr.dts`.
- **Mudar o `platformio.ini` recompila o Zephyr inteiro:** cerca de 3 min por ambiente.
- **Com as duas placas no USB,** o LinkServer grava no primeiro probe. Grave com uma placa só no USB e confira a mensagem de boot ("MESTRE" ou "ESCRAVA").
- **"Acesso negado" na COM15** é um Serial Monitor aberto. Feche o monitor.
- **Etapa 1:** relatório no `README.md` e evidências em `docs/semaforo/`.
  - Tempos dentro de 0,2% do enunciado e nenhuma violação.
  - T5 inconclusivo: o fio no D9 deu 10 alternâncias, provavelmente repique.
  - T6 a T8 pendentes.
  - A regressão do `mestre.c` como placa única deu os mesmos tempos.

## Ferramentas

- **Captura serial:** `python captura_serial.py <porta> <segundos> <arquivo>` grava cada linha com o tempo do PC na frente, separado por TAB.
  - O script está na scratchpad da sessão de 18/11 e pode ter sido apagado. São 20 linhas com pyserial, fáceis de refazer.
  - Ele precisa ir para `testes/ferramentas/` no commit 0.
  - Para pegar o boot, abra a captura em segundo plano e regrave a placa: a gravação reseta a placa.
- **Análise:** `docs/semaforo/analisa_etapa1.py`, versionado. Ele espera que haja um modo noturno no log.

## Enunciado, resumido

- **Trabalho em dupla,** com commits individuais. A avaliação foca nos testes e nas evidências.
- **Pedestres:** verde por 4 s e vermelho por 4 s, com duas threads e um mutex.
- **Veículos:** verde por 3 s, amarelo por 1 s e vermelho por 4 s, com três threads, mutex e sincronismo com os pedestres.
- **Modo noturno:** o amarelo dos carros e o vermelho dos pedestres piscam, 1 s aceso e 1 s apagado.
- **Botão de travessia:** liga o verde dos pedestres e bloqueia os carros de forma segura.
- **Testes no modelo V:** unitário, de integração e de sistema.

## Lições das outras aulas que valem aqui

- **Aula 6:** `k_mutex` para exclusão mútua; `k_sem` para ordem e sinalização, inclusive a partir de interrupções. A interrupção não pode usar mutex.
- **Aula 5:** regravar reseta a placa sem tocar nela. A porta serial só abre num programa de cada vez.
