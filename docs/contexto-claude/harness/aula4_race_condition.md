# Aula 4: Race condition e prompt para IA

| | |
|---|---|
| **Branch** | `race-condition`, commit `7f903a0` (16/11/2026), criada a partir de `threads` |
| **Drive** | [Pasta "Aula 4"]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]). Tem só a folha de entrega ("MicroControladores2 (2).pdf"); não há relatório desta atividade no Drive. |
| **Situação** | Concluída. A solução está na Aula 6 ([aula6_solucao_race_condition.md](aula6_solucao_race_condition.md)). |

## Enunciado

- Criar a branch, escrever no README um **prompt para rodar numa IA** e colocar em `src` um código funcional que mostre a race condition causada pelo uso não sincronizado de um recurso compartilhado.
- Usar um exemplo real.

## Solução

- **`README.md`:** só o prompt para IA. Em 16/11 o usuário removeu o checklist da disciplina que estava no README.
- **`src/main.c`:** contador de vagas de um estacionamento.
  - Duas portarias (entrada +1, saída −1) são duas threads `K_THREAD_DEFINE` com a mesma prioridade (5), e cada uma processa 1000 carros.
  - A seção crítica é ler, depois `k_yield()`, depois escrever. O `k_yield()` força a troca de thread entre a leitura e a escrita.
  - A macro `USAR_MUTEX` (0 ou 1) liga a proteção com `k_mutex`.
  - A `main` espera as duas threads com um `k_sem` e imprime o resultado.

## Observações

- **O "resultado esperado" do prompt está errado.** Ele fala em valor variável, mas o resultado medido na Aula 6 é **sempre −1000**. Com o `k_yield()` e a mesma prioridade, o escalonamento é determinístico: cada portaria sobrescreve a outra, e vale a última escrita, que é a da saída.
- **Na primeira versão, o build não foi conferido pelo PlatformIO**, por causa de uma falha do toolchain naquele dia. Só o `main.c` foi compilado, com o GCC 14.2 do MCUXpresso. O código foi depois validado na placa pela Aula 6.
