# Aula 1: Atividade Baremetal (pisca LEDs)

| | |
|---|---|
| **Branch** | `baremetal`, último commit `7b77c5b` (19/10/2026). Backup local de antes de um rebase: `backup/baremetal-antes-rebase` (`97b64c3`). |
| **Drive** | [Pasta "Aula 1"]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]): doc "MicroControladores2" e os vídeos `20261019_115604.mp4` e `20261019_133225.mp4` |
| **Situação** | Código concluído |

Não está registrado qual dos dois vídeos é desta atividade e qual é da de threads.

## Enunciado (README da disciplina, branch `main`)

- Piscar um LED a cada 1 s e outro a cada 0,5 s.
- **Desafio:** 1 s e 350 ms.
- Fazer um plano de testes e abrir um Pull Request, que o par avalia, testa e aceita.

## Solução

- **`src/main.c`:** um único laço que acorda a cada 50 ms (o MDC entre 1000 e 350) e compara `k_uptime_get()` com o próximo instante de troca de cada LED. O verde troca a cada 1000 ms e o azul a cada 350 ms.
- **API:** usa `gpio_dt_spec` e `GPIO_DT_SPEC_GET`, a forma atual no Zephyr 4.2. O exemplo antigo usava `device_get_binding` e `DT_GPIO_LABEL`, que não compilam no 4.2.
- **Infraestrutura criada aqui e herdada pelas outras branches:**
  - `mcuxpresso_tools.py`: gravação pelo LinkServer.
  - `zephyr_link_fix.py`: correção do HardFault no boot, explicada no [índice](00_indice.md).
  - `platformioini.example`: modelo do `platformio.ini`, que saiu do git.

## Histórico

- O primeiro firmware gravava, mas a placa não rodava. A causa: o link sem `-mcpu=cortex-m0plus -mthumb` usava a libgcc em modo ARM, e a primeira divisão do boot (`__udivsi3`, na configuração do clock) caía em HardFault. Trocar o gcc não resolveria. O `zephyr_link_fix.py` corrige isso (commit `247335b`).

## Pendências

- Não verificado nesta sessão: se o plano de testes e o PR com a revisão do par foram feitos.
