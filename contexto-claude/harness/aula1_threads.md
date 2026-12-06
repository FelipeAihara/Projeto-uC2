# Aula 1: Atividade Threads (pisca LEDs com threads)

| | |
|---|---|
| **Branch** | `threads`, commit `243d8e6` (19/10/2026), criada a partir de `baremetal` |
| **Drive** | [Pasta "Aula 1"]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]), com o doc "MicroControladores2" e dois vídeos de 19/10. A [pasta "Aula 2"]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) tem cópias dos mesmos dois vídeos e do doc. |
| **Situação** | Código commitado. Há trabalho extra não commitado no stash (abaixo). |

Não está registrado qual dos dois vídeos é desta atividade e qual é da baremetal, nem se esta atividade conta como Aula 1 ou Aula 2.

## Enunciado (README da disciplina, branch `main`)

- Mesmo objetivo da baremetal (LEDs a 1 s e 0,5 s; desafio 1 s e 350 ms), agora com threads do Zephyr.
- Plano de testes e Pull Request avaliado pelo par.

## Solução (commit `243d8e6`)

- **Threads:** três threads com `K_THREAD_DEFINE`, uma por LED do RGB:

  | LED | Período | Prioridade |
  |---|---|---|
  | verde | 1000 ms | 1 |
  | azul | 350 ms | 2 |
  | vermelho | 500 ms | 3 |

- **Configuração dos LEDs:** cada thread configura o próprio LED antes do laço. Threads do `K_THREAD_DEFINE` com atraso 0 ficam prontas no boot, antes da `main`, então não dá para depender da `main` ter configurado os pinos.
- **A `main`:** só imprime em quais pinos estão os LEDs.

## Trabalho não commitado (`stash@{0}`)

- **O que é:** o stash "WIP threads main.c (antes de race-condition)" guarda uma demonstração de **preempção**.
  - Thread A: LED verde, prioridade 5, tarefa curta, dorme 1500 ms.
  - Thread B: LED vermelho, prioridade 7, tarefa longa com laço ocupado, dorme 1000 ms.
  - A thread de prioridade maior interrompe a de menor.
- **Atenção:** a `main` desse arquivo ainda está como `void main(void)`, e há um bloco comentado com o código antigo.
- **Para recuperar:** `git switch threads && git stash pop`.

## Pendências

- Decidir o destino do stash: commitar como uma demonstração separada ou descartar.
- Não verificado nesta sessão: se o plano de testes e o PR com a revisão do par foram feitos.
