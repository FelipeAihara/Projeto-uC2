# PSI-Microcontroladores2-Aula10
Atividade: Comunicação UART

# Projeto UART – Atividade em Duplas (Echo Bot + Async API)

## 1. Informações Gerais

* Grupo:

  * Bernardo Machado
  * Felipe Aihara
  * Francisco Astória

  A atividade foi feita pelo grupo, e cada integrante fez uma parte de um projeto maior.

* Bancada: duas FRDM-KL25Z, A e B, conversam entre si pela UART1, ligadas por fios. O PC conduz os testes pela porta serial USB de cada placa (UART0, via DAPLink, 115200 bps): envia as entradas, lê o console das duas e confere as saídas. Até 06/12, o plano era o PC fazer o papel da outra placa (seção 2.3).

* Objetivo: implementar, testar e documentar aplicações de comunicação UART baseadas nos exemplos oficiais “echo_bot” e “async_api”, utilizando desenvolvimento orientado a testes, diagramas de sequência D2 e registro de evidências.

* Plataforma: FRDM-KL25Z (MKL25Z128VLK4, Cortex-M0+), Zephyr 4.5 compilado pelo west (até 06/12, Zephyr 4.2 compilado pelo PlatformIO). Um firmware por placa, escolhido no Kconfig:
  * `west build -b frdm_kl25z` compila a etapa 1 em `build/`;
  * `west build -b frdm_kl25z -d build_async_api --extra-conf async_api.conf` compila a etapa 2 em `build_async_api/`;
  * `west build -b frdm_kl25z -d build_ponte --extra-conf ponte.conf` compila a ponte da bancada (seção 2.4) em `build_ponte/`.

  Para gravar uma placa, `west flash -d <pasta do build> --probe <número de série>`.

* **Limitação da placa que muda a Etapa 2:** os drivers de UART da KL25Z no Zephyr (conferido no 4.2 e no 4.5) só oferecem a API por interrupção. A API assíncrona (`CONFIG_UART_ASYNC_API`) exige `SERIAL_SUPPORT_ASYNC`, que nenhum deles declara, e o exemplo oficial não compila nesta placa. A Etapa 2 usa uma camada própria, `lib/uart_assincrona`, que oferece a mesma API sobre a UART por interrupção (seção 4).

* LEDs da placa como evidência visual: o verde pisca a cada dado entregue (linha ecoada ou pacote enviado), e o vermelho acende quando um dado se perde (linha truncada ou fila cheia).

---

# 2. Estrutura Esperada do Repositório

```
README.md
CMakeLists.txt          # build pelo west
Kconfig                 # escolha do firmware: echo_bot (padrão), async_api ou ponte
prj.conf                # configuração comum aos firmwares
async_api.conf          # liga o firmware da etapa 2
ponte.conf              # liga o firmware da ponte
boards/
  frdm_kl25z.overlay    # UART1 (PTE0/PTE1): o enlace entre as placas
src/
  echo_bot.c            # etapa 1 (placa B)
  async_api.c           # etapa 2 (placas A e B)
  ponte.c               # bancada: liga o PC ao enlace pela placa A
lib/
  uart_assincrona/      # etapa 2: API assíncrona emulada sobre a UART por interrupção
  led_status/           # LEDs de evidência (verde: entregue; vermelho: perdido)
testes/
  uart_teste.py         # bancada: acha as placas, reseta, envia, espera, registra
  test_infra.py         # CT0
  test_enlace.py        # enlace UART1 e ponte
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

**Como os testes rodam:** o PC conduz os testes pela porta serial USB das placas. O módulo `testes/uart_teste.py` acha cada placa, abre a porta serial dela, reseta a placa pela sonda dela (o reset de hardware do pyocd, seção 2.2), envia as entradas, espera as respostas e grava a conversa com o tempo de cada trecho. Os testes rodam com o Python do MCUXpresso, que já traz o pyserial e o pyocd. Para rodar, com o firmware da etapa gravado e o Serial Monitor fechado:

```
python -m unittest discover -s testes -p "test_echo_bot.py" -v
```

O módulo acha a porta de cada placa pelo número de série do DAPLink, e não pelo número da COM, que muda de um computador para outro. O padrão são as placas A e B desta bancada. Para outras placas, use as variáveis de ambiente `SERIE_PLACA_A` e `SERIE_PLACA_B`; o comando `LinkServer probes` mostra os números de série.

## 2.2 CT0 – Infraestrutura de teste

Antes dos casos de cada etapa, o CT0 (`testes/test_infra.py`) confere que o PC consegue **achar cada placa, resetá-la e ler o boot dela** (CT0a e CT0b), e que **o reset de uma placa não reinicia a outra** (CT0c). Todos os outros casos dependem disso para começar de um estado conhecido. As tentativas 1 e 2 foram no computador anterior, com uma placa só.

| Tentativa | Como o PC reseta a placa | Resultado | Evidência |
|---|---|---|---|
| 1 | "Break" na serial, que muitos DAPLink tratam como reset | **Falhou.** Nenhum banner em 3 s. O teste levou 33 s em vez de ~4 s, e logo depois a placa sumiu do USB. | [ct0_tentativa_break.txt](docs/evidence/ct0_tentativa_break.txt) |
| 2 | Pino de reset da placa, acionado pelo próprio probe: `LinkServer probe '#1' wiretimedreset 50` | **Falhou (06/12).** O comando roda (código 0, "Reset pin state: 01"), mas nenhum banner chega em 3 s. Ainda não se sabe se o reset não acontece ou se o esqueleto não dá boot: ele nunca foi visto imprimindo. | [ct0_tentativa_pino.txt](docs/evidence/ct0_tentativa_pino.txt) |
| 3 | Pino de reset de cada placa, pela sonda dela, escolhida pelo número de série: `LinkServer probe <série> wiretimedreset 50`. Computador novo, duas placas, antes de gravar o esqueleto. | **Falhou (07/12): o reset não acontece.** A placa A ainda tinha o firmware de outro projeto, que imprime uma linha a cada 0,25 s, e as linhas continuaram durante e depois do reset, sem banner e sem pausa. A placa B ficou muda; o firmware dela imprime uma linha quando reinicia, então ela também não reiniciou. O CT0c ficou inconclusivo. | [tentativa3_linkserver/](docs/evidence/ct0/tentativa3_linkserver/) |
| 4 | Reset de hardware de cada placa pelo pyocd, pela sonda dela, escolhida pelo número de série: `pyocd reset -u <série> -t kl25z -m hw`. Esqueleto gravado nas duas placas. | **Passou (07/12).** Cada placa imprimiu o banner do Zephyr e a linha do esqueleto (`echo_bot: esqueleto, ainda sem eco`), o que prova que o firmware certo está em cada uma. O reset de uma placa não reiniciou a outra, nos dois sentidos. O boot acontece enquanto o pyocd ainda roda: o banner já está na porta quando o comando termina, cerca de 1 s depois de começar. | [execucao.txt](docs/evidence/ct0/execucao.txt), [reset_placa_a.txt](docs/evidence/ct0/reset_placa_a.txt), [reset_placa_b.txt](docs/evidence/ct0/reset_placa_b.txt) |
| 5 | O mesmo reset do pyocd, com as duas placas trocadas no passo 2 (seção 2.4) e os firmwares finais (ponte na A, async API na B). | **Passou (07/12).** Cada placa deu o banner depois do próprio reset, e a outra não reiniciou, nos dois sentidos. | [placas_trocadas/](docs/evidence/ct0/placas_trocadas/) |

**O que a tentativa 3 mostra:** o comando de reset do LinkServer roda sem erro, mas não reinicia a placa com o DAPLink da FRDM-KL25Z. Na tentativa 2, não dava para saber se o reset falhava ou se o esqueleto não dava boot, porque o esqueleto imprime uma vez só, no boot. Na tentativa 3, um firmware que imprime sem parar continuou imprimindo: o reset não aconteceu. Fora da suíte de testes, o reset de hardware do pyocd (`pyocd reset -m hw`), pela mesma sonda, reiniciou as duas placas. A tentativa 4 repetiu o CT0 com o reset do pyocd e com o esqueleto gravado nas duas placas, e passou. Desde então, os testes resetam as placas pelo pyocd.

## 2.3 Bancada: duas placas conversando

Desde 07/12, a atividade usa duas FRDM-KL25Z de verdade, A e B, no lugar do PC fazendo o papel da outra placa. As placas conversam pela UART1, ligadas por três fios. A UART0 de cada placa continua sendo a porta serial USB do DAPLink: é por ela que o PC lê o console de cada placa e conduz os testes.

```
PC ──USB── [UART0] Placa A [UART1] ══ 3 fios ══ [UART1] Placa B [UART0] ──USB── PC
```

| Placa A | | Placa B |
|---|---|---|
| J2-18 (PTE0, TX da UART1) | → | J2-20 (PTE1, RX da UART1) |
| J2-20 (PTE1, RX da UART1) | ← | J2-18 (PTE0, TX da UART1) |
| J2-14 (GND) | — | J2-14 (GND) |

Os pinos seguem o esquemático da placa. Um dos documentos da NXP troca o J2-18 e o J2-20, então vale conferir na serigrafia antes de ligar.

**Por que a UART1:** a UART0 é a única UART que o Zephyr 4.5 declara para a KL25Z, e os pinos dela (PTA1 e PTA2) já estão ligados ao DAPLink. A UART1 não existe no devicetree da KL25Z: o projeto a declara num overlay (seção 2.4).

**Três firmwares**, escolhidos no Kconfig:

| Firmware | Placa | Papel |
|---|---|---|
| `ponte` | A | Repassa os bytes entre o PC (UART0) e o fio (UART1). É o terminal do echo bot e o instrumento dos testes: deixa o PC injetar e observar o que passa no fio. |
| `echo_bot` | B | Etapa 1 (seção 3). |
| `async_api` | B, e também A no teste final | Etapa 2 (seção 4). |

Com a ponte, os bytes viajam de verdade de uma placa à outra, e o PC continua controlando as entradas e medindo os tempos. Os casos do echo bot (`testes/test_echo_bot.py`) continuam os mesmos: muda só o caminho pelo qual o PC fala com a placa B.

**Ordem de execução.** Cada passo segue o ciclo da seção 2.1 e entra neste relatório:

1. CT0 com duas placas: o PC acha cada placa pelo número de série, reseta cada uma e lê o boot dela (seção 2.2).
2. Enlace UART1 e ponte: loopback numa placa, de A para B, de B para A e uma rajada (seção 2.4).
3. Etapa 1: o echo bot na placa B, conversando com a placa A (seção 3).
4. Etapa 2: o async API, primeiro na placa B com a ponte na A, e por fim nas duas placas (seção 4).
5. Conclusões (seção 5).

## 2.4 Enlace UART1 e ponte

**Comportamento esperado:** com o firmware da ponte (`src/ponte.c`) gravado, a placa repassa byte a byte, sem alterar nada, o que chega do PC pela UART0 para o fio (UART1), e o que chega pelo fio para o PC. Assim o PC injeta bytes no enlace pela porta de uma placa e os lê na porta da outra. No boot, antes de começar a repassar, a ponte avisa `ponte: pronta`. Neste passo, as duas placas rodam a ponte; no passo 3, a placa B passa ao echo bot.

**Montagens.** A variável de ambiente `MONTAGEM` declara como os fios estão. Os casos da outra montagem aparecem como *skipped*, ou seja, não passam.

| Montagem | Fios | Casos |
|---|---|---|
| `loopback` | Um jumper do J2-18 ao J2-20 na placa A, que liga o TX da UART1 ao RX da mesma placa. A placa B fica sem fios. | CT-E1 |
| `cruzada` | Os três fios da seção 2.3. | CT-E2 a CT-E5 |

O CT-E1 prova a UART1 numa placa só (clock, baud rate, pinos e interrupção), antes de envolver a outra placa.

**Casos de teste** (`testes/test_enlace.py`). Antes de cada caso, o PC reseta as placas da montagem, espera o `ponte: pronta` de cada uma e descarta o ruído que o reset de uma placa deixa no fio.

| Caso | Entrada | Saída esperada | Critério de aceitação |
|---|---|---|---|
| CT-E1 | `CT-E1: loopback na placa A\r\n` na porta da A | Os mesmos bytes, de volta na porta da A | Iguais, em até 0,5 s |
| CT-E2 | `CT-E2: da placa A para a B\r\n` na porta da A | A mesma linha na porta da B, e nada na porta da A | Iguais, em até 0,5 s, sem bytes a mais |
| CT-E3 | `CT-E3: da placa B para a A\r\n` na porta da B | A mesma linha na porta da A, e nada na porta da B | Iguais, em até 0,5 s, sem bytes a mais |
| CT-E4 | Rajada de 2048 bytes na porta da A, com cada valor de byte (0 a 255) oito vezes | Os 2048 bytes, na mesma ordem, na porta da B | Iguais, em até 3 s |
| CT-E5 | Uma rajada de 2048 bytes em cada porta, ao mesmo tempo | Cada rajada inteira na porta da outra placa | Iguais, em até 3 s |

O CT-E4 e o CT-E5 medem também a bancada: os bytes passam pelo DAPLink das duas placas. Se faltar um byte, o defeito pode estar no DAPLink, e não na ponte; o CT-E1 e os casos curtos ajudam a separar as duas coisas.

Para rodar, com a ponte gravada e os fios na montagem declarada:

```
$env:MONTAGEM = "loopback"   # ou "cruzada"
python -m unittest discover -s testes -p "test_enlace.py" -v
```

**Resultados:**

| Montagem | Fase | Firmware | Resultado | Evidência |
|---|---|---|---|---|
| `loopback` | Vermelha (07/12) | Esqueleto da ponte na placa A | **CT-E1 falhou, como esperado.** A placa A reiniciou e avisou `ponte: pronta`, mas nenhum dos 28 bytes voltou em 0,5 s: o esqueleto não repassa nada. | [tdd_vermelho_loopback.txt](docs/evidence/enlace/tdd_vermelho_loopback.txt) |
| `loopback` | Verde, tentativa 1 (07/12) | Ponte na placa A | **CT-E1 falhou, por causa da montagem e não do código.** Lidos na memória da placa pelo pyocd, sem pará-la: a ponte recebeu os 28 bytes do PC e os transmitiu pela UART1, mas a UART1 não recebeu nada. Com o TX forçado em 0 (bit SBK), o PTE0 foi a 0 e o PTE1 ficou em 1: o jumper não ligava os dois pinos. | [tdd_verde_loopback_tentativa1.txt](docs/evidence/enlace/tdd_verde_loopback_tentativa1.txt), [ct_e1_loopback_verde_tentativa1.txt](docs/evidence/enlace/ct_e1_loopback_verde_tentativa1.txt), [diagnostico_jumper.txt](docs/evidence/enlace/diagnostico_jumper.txt) |
| `loopback` | Verde, tentativa 2 (07/12) | Ponte na placa A | **CT-E1 passou.** Com o jumper refeito, o teste elétrico mostrou o PTE1 indo a 0 junto com o PTE0. Os 28 bytes voltaram iguais em 4 ms, o que bate com cerca de 2,4 ms no fio mais a latência do USB. É a primeira prova da UART1 no hardware: clock, baud rate, pinos e interrupção. Os tempos usam o `time.perf_counter()`; numa primeira rodada, com o `time.monotonic()`, que no Windows só anda de 15,6 em 15,6 ms, o tempo saiu como 0 ms. | [tdd_verde_loopback.txt](docs/evidence/enlace/tdd_verde_loopback.txt), [ct_e1_loopback.txt](docs/evidence/enlace/ct_e1_loopback.txt), [diagnostico_jumper.txt](docs/evidence/enlace/diagnostico_jumper.txt) |
| `cruzada` | Rodada acidental (07/12) | Ponte nas duas placas, sem querer | **Os quatro casos passaram, mas a rodada não vale como fase vermelha.** O `west flash` recompila a pasta de build antes de gravar, e o esqueleto, compilado de um `src/ponte.c` temporário, foi recompilado com a ponte de verdade. A flash da placa B, comparada com os dois binários, mostrou a ponte. Daí em diante, o esqueleto é gravado com `west flash --no-rebuild`. | [cruzada_rodada_acidental/](docs/evidence/enlace/cruzada_rodada_acidental/) |
| `cruzada` | Vermelha (07/12) | Ponte na A, esqueleto na B (conferidos na flash) | **CT-E2 a CT-E5 falharam, como esperado.** As duas placas avisaram `ponte: pronta`, mas nenhum byte atravessou a placa B: 0 de 28 nas linhas e 0 de 2048 nas rajadas. | [tdd_vermelho_cruzada.txt](docs/evidence/enlace/tdd_vermelho_cruzada.txt) |
| `cruzada` | Verde (07/12) | Ponte nas duas placas (conferida na flash) | **CT-E2 a CT-E5 passaram.** Linhas de 28 bytes: iguais, da A para a B em 22 ms e da B para a A em 45 ms, sem nenhum byte a mais na placa que enviou. Rajada de 2048 bytes da A para a B: iguais e na ordem, em 192 ms; só o fio leva cerca de 178 ms. Rajadas nos dois sentidos ao mesmo tempo: as duas iguais, em 329 ms. A diferença para o CT-E4 provavelmente vem de o PC escrever numa porta e depois na outra; não foi medida. Nenhum byte se perdeu, nem no DAPLink nem na ponte. | [tdd_verde_cruzada.txt](docs/evidence/enlace/tdd_verde_cruzada.txt), [ct_e2_a_para_b.txt](docs/evidence/enlace/ct_e2_a_para_b.txt), [ct_e3_b_para_a.txt](docs/evidence/enlace/ct_e3_b_para_a.txt), [ct_e4_rajada.txt](docs/evidence/enlace/ct_e4_rajada.txt), [ct_e5_dois_sentidos.txt](docs/evidence/enlace/ct_e5_dois_sentidos.txt) |

**Conferência da fiação.** Antes de cada montagem, o PC confere os fios eletricamente. Ele põe em 0 o TX de uma placa (bit SBK da UART1, escrito pelo pyocd) e lê o nível dos pinos das duas placas no `GPIOE_PDIR`. Na montagem cruzada, as primeiras medições acusaram o fio da B para a A sem ligação. Por causa disso, a fiação foi refeita, a placa B foi trocada e os fios foram invertidos. O erro era do método: o pyocd só executa uma escrita na leitura seguinte da mesma placa, e o pino da A era lido antes de o TX da B chegar a 0. Com cada escrita lida de volta antes da medição, os dois sentidos apareceram ligados ([diagnostico_fios_cruzados.txt](docs/evidence/enlace/diagnostico_fios_cruzados.txt)).

**Diagrama de sequência** do que foi implementado ([código D2](docs/sequence-diagrams/enlace_ponte.d2)):

![Enlace UART1 e ponte: CT-E2 a CT-E5](docs/sequence-diagrams/enlace_ponte.svg)

---

# 3. Etapa 1 – Echo Bot (UART Polling/Interrupt)

## 3.1 Descrição do Funcionamento

Referência: o exemplo oficial `samples/drivers/uart/echo_bot` do Zephyr 4.5 ([documentação](https://docs.zephyrproject.org/latest/samples/drivers/uart/echo_bot/README.html)).

**O exemplo oficial:**
- Recebe os caracteres pela UART por interrupção e os junta numa linha.
- Quando chega um Enter (`\r` ou `\n`), põe a linha numa fila de mensagens (`k_msgq`), que guarda até 10 linhas de 31 caracteres.
- A thread principal tira cada linha da fila e responde `Echo: <linha>`.
- Na partida, mostra duas linhas de saudação: `Hello! I'm your echo bot.` e `Tell me something and press enter:`.
- Linhas vazias não têm resposta. O que passa de 31 caracteres e as linhas que chegam com a fila cheia são descartados em silêncio.

**Nesta bancada** (seção 2.3), o echo bot roda na placa B e conversa pela UART1, o fio, e não pelo console. O PC fala com ele pela porta da placa A, que roda a ponte (seção 2.4). Os bytes vão do PC à A, atravessam o fio até a B, e o eco faz o caminho de volta. O console da B (UART0) fica só com o boot.

**O que muda em relação ao exemplo,** para a perda de dados aparecer na evidência:
- Uma linha com mais de 31 caracteres ecoa os 31 primeiros e avisa `Aviso: linha truncada, N caracteres descartados`.
- Uma linha que chega com a fila cheia se perde, e o eco seguinte vem com `Aviso: N linhas perdidas`.
- LEDs da placa B: o verde pisca 100 ms a cada eco, e o vermelho acende quando uma linha é truncada ou perdida e fica aceso até o reset.

## 3.2 Casos de Teste Planejados (TDD)

Os casos estão em `testes/test_echo_bot.py`. Antes de cada caso, o PC reseta a placa B pela sonda dela e espera a saudação na porta da placa A. A conversa das duas placas fica em `docs/evidence/echo_bot/`.

| Caso | Entrada (pela porta da A) | Saída esperada (na porta da A) | Critério de aceitação |
|---|---|---|---|
| CT1 – Eco básico | `Hello World!\r` | `Echo: Hello World!` | Em até 100 ms, medidos no PC, com a ida e a volta pelo fio |
| CT2 – Linha vazia | `\r`, `\n` e `\r\n` sozinhos | Nada | Nenhum byte em 500 ms |
| CT3 – Linha longa | 50 caracteres e `\r` | O eco dos 31 primeiros e `Aviso: linha truncada, 19 caracteres descartados` | Eco exato e aviso com o número certo |
| CT4 – Terminadores | `abc\r`, `def\n` e `ghi\r\n` | Três ecos: `abc`, `def` e `ghi` | Nenhum eco vazio, nenhum a mais |
| CT5 – Rajada | 15 linhas de uma vez | Os 15 ecos, na ordem | Sem nenhum aviso de perda |
| CT6 – Sobrecarga | 40 linhas de uma vez | Ecos na ordem e avisos `Aviso: N linhas perdidas` | Nenhum eco corrompido, e ecoadas + perdidas = 40 |
| CT7 – Saudação | Reset da placa B | As duas linhas de saudação | Em até 2 s, contados do início do comando de reset |
| CT8 – Pelo fio | `pelo fio\r` | `Echo: pelo fio` na porta da A | O console da B não mostra `Echo:` nem a saudação: tudo passa pela UART1 |
| CT9 – LEDs | Três linhas, com 0,3 s entre elas, e depois uma linha de 50 caracteres | Os ecos e o aviso de truncagem | Lidos nos pinos da placa B pelo pyocd: o verde acende pelo menos 3 vezes antes da linha longa, o vermelho fica apagado até ela e aceso depois |

Os avisos (CT3 e CT6) e os LEDs (CT9) não existem no exemplo oficial. O CT9 lê o nível dos pinos dos LEDs (PTB19, verde, e PTB18, vermelho), e não a luz em si; um vídeo da placa complementa a evidência.

Para rodar, com a ponte gravada na placa A, o echo bot na B e os fios na montagem cruzada:

```
python -m unittest discover -s testes -p "test_echo_bot.py" -v
```

## 3.3 Implementação

* Arquivos:
  * `src/echo_bot.c`: o exemplo oficial, com as diferenças da seção 3.1.
  * `lib/led_status/`: os LEDs de evidência. O verde é apagado por um trabalho atrasado (`k_work_delayable`) 100 ms depois do último eco; o vermelho fica aceso até o reset.
  * `CMakeLists.txt`: a biblioteca entra nos firmwares do echo bot e do async API.
* Justificativa das alterações:
  * **UART1 em vez do console:** é o fio até a placa A (seção 2.3). O console da B fica só com o boot, o que o CT8 confere.
  * **Avisos de perda (CT3 e CT6):** a fila passa a levar, junto com o texto, quantos caracteres passaram dos 31. Quando a fila está cheia, a interrupção conta a linha perdida num contador atômico, e a thread principal avisa o total depois do eco seguinte. Com a fila cheia, sempre há um eco seguinte, porque ainda há linhas esperando.
  * **Enter com a linha vazia é ignorado (CT4):** no exemplo, o `\n` de um `\r\n` entra como primeiro caractere da linha seguinte.
  * As respostas continuam saindo por `uart_poll_out`, como no exemplo: a thread principal espera cada caractere sair, enquanto a interrupção segue recebendo. Um eco como `Echo: linha 00\r\n` (16 caracteres) leva cerca de 1,4 ms no fio, e a linha que o provoca (`linha 00\r`, 9 caracteres) chega em 0,8 ms. A fila de 10 linhas absorve uma rajada curta (CT5, 15 linhas), mas não uma longa (CT6, 40 linhas).

## 3.4 Evidências de Funcionamento

As evidências ficam em `docs/evidence/echo_bot/`: a saída de cada fase (`tdd_vermelho.txt` e `tdd_verde.txt`) e a conversa de cada caso com as duas placas (`ctN_output.txt`).

| Fase | Firmware | Resultado | Evidência |
|---|---|---|---|
| Vermelha (07/12) | Esqueleto do echo bot na placa B e ponte na A, conferidos na flash | **Os nove casos falharam, como esperado.** A ponte da A avisou `ponte: pronta`, e a B deu boot (o console dela mostrou `echo_bot: esqueleto, ainda sem eco`), mas nenhuma saudação chegou pela ponte. | [tdd_vermelho.txt](docs/evidence/echo_bot/tdd_vermelho.txt) |
| Verde (07/12) | Echo bot na placa B e ponte na A, conferidos na flash | **Os nove casos passaram.** CT1: eco em 3,7 ms, ida e volta pelo fio. CT3: 31 caracteres ecoados e o aviso dos 19 descartados. CT5: 15 de 15, na ordem. CT6: 27 ecoadas e 13 perdidas, avisadas em cinco avisos (1, 4, 3, 4 e 1), somando 40. CT7: saudação 1,12 s depois do início do reset, dos quais cerca de 1 s é o pyocd. CT8: o console da B só mostrou o boot. CT9: o verde acendeu 3 vezes, 100 ms cada, e o vermelho acendeu 6 ms depois de a linha longa sair do PC e ficou aceso. | [tdd_verde.txt](docs/evidence/echo_bot/tdd_verde.txt), [ct1](docs/evidence/echo_bot/ct1_output.txt), [ct2](docs/evidence/echo_bot/ct2_output.txt), [ct3](docs/evidence/echo_bot/ct3_output.txt), [ct4](docs/evidence/echo_bot/ct4_output.txt), [ct5](docs/evidence/echo_bot/ct5_output.txt), [ct6](docs/evidence/echo_bot/ct6_output.txt), [ct7](docs/evidence/echo_bot/ct7_output.txt), [ct8](docs/evidence/echo_bot/ct8_output.txt), [ct9](docs/evidence/echo_bot/ct9_output.txt), [ct9_leds](docs/evidence/echo_bot/ct9_leds.txt) |
| Revalidação (07/12) | Placa A trocada por outra, com a ponte gravada; echo bot na B; conferidos na flash | **Os nove casos passaram de novo.** Antes, o teste elétrico mostrou os dois fios cruzados ligados ([diagnostico_fios_cruzados.txt](docs/evidence/enlace/diagnostico_fios_cruzados.txt)). CT1: eco em 4,1 ms. CT6: 27 ecoadas e 13 perdidas. CT7: saudação em 1,22 s. CT9: 3 piscos do verde e o vermelho aceso depois da linha longa. | [revalidacao_placa_a_nova/](docs/evidence/echo_bot/revalidacao_placa_a_nova/) |

Trechos da fase verde, como chegaram à porta da placa A:

```
PC -> A:  Hello World!\r
A -> PC:  Echo: Hello World!                                  (3,7 ms depois)

PC -> A:  ABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWX\r   (50 caracteres)
A -> PC:  Echo: ABCDEFGHIJKLMNOPQRSTUVWXYZABCDE
A -> PC:  Aviso: linha truncada, 19 caracteres descartados
```

E os pinos dos LEDs da placa B no CT9, lidos pelo pyocd:

```
[   1.547 s] verde=aceso   vermelho=apagado     eco de "pisca 0"
[   1.649 s] verde=apagado vermelho=apagado
[   1.859 s] verde=aceso   vermelho=apagado     eco de "pisca 1"
[   2.163 s] verde=aceso   vermelho=apagado     eco de "pisca 2"
[   2.485 s] verde=apagado vermelho=aceso       a linha de 50 caracteres saiu do PC em 2,479 s
[   2.489 s] verde=aceso   vermelho=aceso       eco da linha truncada
```

## 3.5 Diagramas de Sequência D2

Diagrama do que foi implementado ([código D2](docs/sequence-diagrams/echo_bot.d2)), com a sintaxe de https://d2lang.com/tour/sequence-diagrams/. Ele mostra a saudação depois do reset, o caminho de uma linha pela ponte da A, pela interrupção, pela fila e pela thread principal da B (CT1), a truncagem (CT3) e a fila cheia (CT6), com os LEDs.

![Echo bot na placa B, pela ponte da placa A](docs/sequence-diagrams/echo_bot.svg)

---

# 4. Etapa 2 – Async API (Transmissão/Recepção Assíncrona)

## 4.1 Descrição do Funcionamento

Referência: o exemplo oficial `samples/drivers/uart/async_api` do Zephyr 4.5 ([documentação](https://docs.zephyrproject.org/latest/samples/drivers/uart/async_api/README.html)).

**O exemplo oficial** usa a API assíncrona da UART: o programa entrega um buffer, e o driver avisa por eventos, num callback, quando terminou.
- **TX:** a cada 5 s, sorteia de 1 a 4 pacotes e envia cada um com `uart_tx`: `Loop N: Packet: i\r\n`. Se a UART ainda está ocupada com o anterior (`-EBUSY`), o pacote vai para uma fila (`k_fifo`) e sai no evento `UART_TX_DONE` do anterior. Os pacotes ficam em `net_buf`, de um pool de 4.
- **Alternância do RX:** a cada ciclo, o RX alterna. Num ciclo é ligado (`uart_rx_enable`, com dois buffers de 32 bytes e timeout de 100 µs); no seguinte, desligado (`uart_rx_disable`).
- **RX:** com o RX ligado, cada `UART_RX_RDY` mostra os bytes recebidos num hexdump do log (`RX_RDY`). O evento vem quando o buffer enche ou quando a linha fica parada além do timeout. Quando um buffer começa a ser usado, o driver pede o próximo (`UART_RX_BUF_REQUEST`), e os dois buffers se alternam.
- **Log:** mostra `Loop N: Sending K packets` e `RX is now enabled` ou `disabled`.

**A KL25Z não tem a API assíncrona** (seção 1). A `lib/uart_assincrona` a emula sobre a UART por interrupção, com as mesmas estruturas e os mesmos eventos do Zephyr (`struct uart_event`, `UART_TX_DONE`, `UART_RX_RDY`, `UART_RX_BUF_REQUEST`, `UART_RX_BUF_RELEASED` e `UART_RX_DISABLED`). As funções têm o prefixo `uart_assinc_` no lugar de `uart_`, porque as do Zephyr existem e respondem "não suportado". O `src/async_api.c` é o exemplo com esse prefixo.

**Nesta bancada**, o async API roda na placa B e usa a UART1, o fio. Os pacotes chegam ao PC pela ponte da placa A, e o log sai pelo console da B (UART0). Assim os pacotes e o log não se misturam, ao contrário do exemplo, que usa uma porta só. No CT7, as duas placas rodam o async API e trocam pacotes pelo fio. O LED verde da placa B pisca a cada pacote enviado (`UART_TX_DONE`).

## 4.2 Casos de Teste Planejados (TDD)

Os casos estão em `testes/test_async_api.py`. Os casos CT1 a CT6 e o CT8 usam uma gravação só, de cinco ciclos de 5 s. O PC reseta a placa B, ouve as duas portas e manda bytes pela porta da A nos momentos certos. Cada caso confere uma parte da gravação, que fica em `docs/evidence/async_api/`.

| Caso | Montagem | O que o PC faz | Esperado | Critério de aceitação |
|---|---|---|---|---|
| CT1 – Pacotes a cada ciclo | B no async, A na ponte | Ouve a porta da A e o console da B | Em cada ciclo, os K pacotes anunciados no log (`Sending K packets`, de 1 a 4) chegam pela porta da A | Todos, de `Packet: 0` a `Packet: K-1`, na ordem e sem pacote a mais, inclusive os que esperaram na fila do `-EBUSY` |
| CT2 – Recepção | idem | Manda `Hello` num ciclo com o RX ligado e num com ele desligado | Com o RX ligado, um `RX_RDY` com `48 65 6c 6c 6f`; com ele desligado, nada | Bytes exatos, e nenhum `RX_RDY` no ciclo desligado |
| CT3 – Período de 5 s | idem | Mede o tempo de chegada dos `Sending` a partir do ciclo 1; o log do ciclo 0 sai enquanto o pyocd ainda reseta a placa | 5 s | Cada intervalo entre 4,95 e 5,05 s (1%). O resumo registra também os intervalos pelo carimbo do log da placa |
| CT4 – Alternância do RX | idem | Lê os `RX is now ...` | Ligado, desligado, ligado, desligado | Alterna a cada ciclo, começando ligado |
| CT5 – Troca de buffer | idem | Manda 40 bytes de uma vez, logo depois de o RX ligar, com o buffer vazio | Dois `RX_RDY`: 32 bytes (buffer cheio) e 8 (timeout) | Tamanhos 32 e 8, com os 40 bytes na ordem |
| CT6 – Timeout | idem | Manda `A`, espera 50 ms e manda `B`, com o RX ligado | Dois `RX_RDY` separados: `41` e `42` | Dois eventos, de um byte cada |
| CT7 – As duas placas | A e B no async | Reseta a A, e a B 2,5 s depois; ouve os dois consoles por três ciclos | Os pacotes de uma placa aparecem nos `RX_RDY` da outra quando o RX dela estava ligado no envio | Todos os pacotes enviados com o RX da outra ligado aparecem, e nenhum enviado com ele desligado |
| CT8 – LED verde | B no async, A na ponte | Lê o pino do verde da B (PTB19) pelo pyocd durante a gravação | O verde acende a cada ciclo, com os pacotes | Aceso a menos de 300 ms de cada `Sending`, e apagado no meio do ciclo. O log sai depois dos pacotes, pela thread de log, por isso a janela vale antes e depois |

O CT7 precisa do async API gravado também na placa A, e roda com `PLACA_A=async`. Os outros casos rodam com a ponte na A, o padrão.

```
python -m unittest discover -s testes -p "test_async_api.py" -v
$env:PLACA_A = "async"; python -m unittest discover -s testes -p "test_async_api.py" -v
```

## 4.3 Implementação

* Arquivos:
  * `lib/uart_assincrona/`: a emulação da API assíncrona.
  * `src/async_api.c`: o exemplo oficial, com o prefixo `uart_assinc_` e as mudanças abaixo.
  * `CMakeLists.txt` e `async_api.conf`: a biblioteca entra no firmware da etapa 2, e o log sai sem cores.
* Motivos/Justificativas:
  * **Recepção na emulação:** a interrupção de recepção da UART fica sempre ligada. Com o RX "desligado", o byte é descartado. Com ele ligado, o byte vai para o buffer atual, e um `k_timer` é reiniciado com o timeout.
    * Se o timer vence, os bytes ainda não entregues saem num `UART_RX_RDY`.
    * Se o buffer enche, os bytes saem num `UART_RX_RDY`, o buffer é liberado (`UART_RX_BUF_RELEASED`) e o próximo entra no lugar, com um novo `UART_RX_BUF_REQUEST`.
    * Sem próximo buffer, o RX para (`UART_RX_DISABLED`).
  * **Transmissão na emulação:** a interrupção põe um byte por vez na UART. No fim do buffer, ela desliga a interrupção de TX e avisa `UART_TX_DONE`. O callback pode começar o próximo envio ali mesmo, como faz o exemplo com a fila do `-EBUSY`.
  * **Uma trava (`k_spinlock`)** protege o estado contra a interrupção quando a thread principal liga ou desliga o RX ou começa um envio. Os callbacks são chamados fora da trava, porque podem chamar a biblioteca de novo.
  * **`K_FIFO_DEFINE`:** no exemplo, a fila do `-EBUSY` fica sem iniciar.
  * **Log sem cores** (`CONFIG_LOG_BACKEND_SHOW_COLOR=n`): o PC lê o log como texto puro.
  * **LED verde no `UART_TX_DONE`**, com a mesma `lib/led_status` da etapa 1.
  * **Números aleatórios:** o gerador é o de teste (`TEST_RANDOM_GENERATOR`), como no exemplo. O build avisa que ele não é seguro, o que não importa para sortear de 1 a 4 pacotes.

## 4.4 Evidências de Funcionamento

As evidências ficam em `docs/evidence/async_api/`. São a saída de cada fase (`tdd_vermelho.txt` e `tdd_verde.txt`), a gravação das duas portas (`gravacao_ponte.txt` e `gravacao_duas_placas.txt`) e o resumo do que cada caso mediu (`resumo_ponte.txt` e `resumo_duas_placas.txt`).

| Fase | Firmware | Resultado | Evidência |
|---|---|---|---|
| Vermelha (07/12) | Esqueleto do async API na placa B e ponte na A, conferidos na flash | **CT1 a CT6 e CT8 falharam, como esperado.** A B deu boot (o console mostrou `async_api: esqueleto, ainda sem transmissao`), mas não houve log de ciclo nem pacote. O CT7 ficou como *skipped*, porque precisa do async também na A. | [tdd_vermelho.txt](docs/evidence/async_api/tdd_vermelho.txt) |
| Verde, tentativa 1 (07/12) | Async API na placa B e ponte na A, conferidos na flash | **CT1 passou; CT2 a CT6 e CT8 falharam, por três causas.** (1) O PC registrou o log da execução anterior da B, de antes do reset, e o teste misturou os dois boots: dois "RX ligado" seguidos e um intervalo de 1,467 s. (2) O CT5 deu RX_RDY de 27 e 13 bytes porque o `Hello` do CT2 já ocupava 5 bytes do buffer. A emulação fez o certo; o teste é que precisava do buffer vazio. (3) A thread de log do Zephyr só acorda a cada 1 s ou a cada 10 mensagens, e o `RX_RDY` chegou ao PC depois da janela de 0,9 s. As causas 1 e 2 são do teste; a 3, da configuração do firmware. | [verde_tentativa1/](docs/evidence/async_api/verde_tentativa1/) |
| Verde, tentativa 2 (07/12) | Idem, com a thread de log acordando a cada mensagem (`CONFIG_LOG_PROCESS_TRIGGER_THRESHOLD=1`) | **CT1, CT2, CT4, CT5, CT6 e CT8 passaram; o CT3 falhou por erro do teste.** Um intervalo deu 4,612 s: o log do ciclo 0 sai enquanto o pyocd ainda reseta a placa, e só é lido depois, 0,39 s atrasado. Os outros intervalos deram 5,00 s no PC, e o carimbo do log da placa marcou 0,000, 5,001, 10,001 e 15,001 s. O CT3 passa a medir a partir do ciclo 1, com cinco ciclos na gravação. | [verde_tentativa2/](docs/evidence/async_api/verde_tentativa2/) |
| Verde, tentativa 3 (07/12) | Async API na B e ponte na A, conferidos na flash | **CT1 a CT6 e CT8 passaram.** CT1: os pacotes dos cinco ciclos (3, 3, 1, 1 e 2), na ordem. Nos ciclos de 3, o segundo e o terceiro pacotes só podem sair pela fila do `-EBUSY`, porque o envio do primeiro ainda está em andamento quando o laço tenta enviá-los. CT2: `Hello` virou `RX_RDY 48 65 6c 6c 6f` com o RX ligado, e nada com ele desligado. CT3: 5,018, 5,000 e 4,997 s no PC; 5,000 a 5,001 s pelo carimbo da placa. CT4: ligado, desligado, ligado, desligado, ligado. CT5: `RX_RDY` de 32 e de 8 bytes. CT6: dois `RX_RDY`, `41` e `42`. CT8: o verde acendeu no envio e estava apagado no meio dos ciclos 1 a 4. | [tdd_verde.txt](docs/evidence/async_api/tdd_verde.txt), [gravacao_ponte.txt](docs/evidence/async_api/gravacao_ponte.txt), [resumo_ponte.txt](docs/evidence/async_api/resumo_ponte.txt), [ct8_leds.txt](docs/evidence/async_api/ct8_leds.txt) |
| CT7, vermelha (07/12) | Ponte ainda na A, async na B, com `PLACA_A=async` | **Falhou, como esperado.** A A só repassou ao PC os pacotes da B, sem log de async, e nenhum envio pôde ser conferido. | [tdd_vermelho_ct7.txt](docs/evidence/async_api/tdd_vermelho_ct7.txt) |
| CT7, verde (07/12) | Async API nas duas placas, conferido na flash | **Passou.** Foram 9 envios conferidos. Da A para a B, os ciclos 1 e 3 chegaram inteiros (1 e 3 pacotes) com o RX da B ligado, e os ciclos 2 e 4 não chegaram com ele desligado. Da B para a A, os ciclos 0, 2 e 4 chegaram inteiros (3, 2 e 2 pacotes), e os ciclos 1 e 3 não chegaram. A B começou 2,5 s depois da A, para os ciclos não coincidirem. | [tdd_verde_ct7.txt](docs/evidence/async_api/tdd_verde_ct7.txt), [gravacao_duas_placas.txt](docs/evidence/async_api/gravacao_duas_placas.txt), [resumo_duas_placas.txt](docs/evidence/async_api/resumo_duas_placas.txt) |

## 4.5 Diagramas de Sequência D2

Diagrama do que foi implementado ([código D2](docs/sequence-diagrams/async_api.d2)), com a sintaxe de https://d2lang.com/tour/sequence-diagrams/. Ele mostra:
- um ciclo com o RX ligado: o envio, a fila do `-EBUSY`, o `UART_TX_DONE` com o LED verde e o pedido do próximo buffer;
- o CT5, com o buffer cheio, a troca de buffer e o timeout;
- o ciclo seguinte, com o RX desligado e o `Hello` descartado.

![Async API na placa B, sobre a API assíncrona emulada](docs/sequence-diagrams/async_api.svg)

---

# 5. Conclusões do Grupo

* **O que deu certo:**
  * **A bancada de duas placas com a ponte.** Com a ponte na placa A, o PC consegue injetar bytes e observar os dois lados do fio. Assim todos os casos viraram testes automáticos, com a conversa gravada como evidência: 5 do enlace, 9 do echo bot e 8 do async API.
  * **Testes antes do código.** As fases vermelhas mostraram que os testes pegam a falta de cada função. Os testes também acharam um defeito do exemplo oficial do echo bot: num `\r\n`, o `\n` entrava na linha seguinte (CT4).
  * **A API assíncrona emulada.** A KL25Z não tem a API assíncrona no Zephyr. A `lib/uart_assincrona` entrega os mesmos eventos e estruturas, e o exemplo oficial rodou quase sem mudanças, inclusive com as duas placas trocando pacotes (CT7).
  * **LEDs conferidos no pino.** O PC leu o pino de cada LED pela sonda, sem parar a placa (CT9 e CT8 da etapa 2), em vez de depender só de um vídeo.

* **O que foi mais desafiador:**
  * **A infraestrutura deu mais trabalho do que o firmware.** Vários problemas falhavam sem nenhuma mensagem de erro:
    * o reset pelo LinkServer roda sem erro, mas não reinicia a placa; só um firmware que imprime sem parar provou isso (seção 2.2);
    * o `west flash` recompila antes de gravar;
    * um overlay novo só entra num build do zero;
    * o relógio do Python no Windows anda de 15,6 em 15,6 ms;
    * o log do Zephyr sai com até 1 s de atraso.
  * **Separar erro do teste de erro do firmware.** No async API, das três causas de falha da primeira fase verde, duas eram do teste. Uma delas foi esperar um buffer vazio depois de ele já ter recebido 5 bytes: a biblioteca respondeu 27 + 13, que é o certo.
  * **A fiação.** Um jumper fora do lugar foi achado forçando o TX em 0 e lendo os pinos. Depois, a própria ferramenta de medição errou: as escritas pela sonda saíam atrasadas, e um fio bom pareceu solto, o que levou a refazer a fiação e trocar placas sem necessidade. A lição foi testar também o instrumento de medida.

* **Limitações e pendências:**
  * A emulação não usa DMA: cada byte passa por uma interrupção. Ela atende uma UART só, e o timeout tem a resolução do tick, de 100 a 200 µs.
  * O LED foi conferido no pino, não na luz; não há vídeo.
