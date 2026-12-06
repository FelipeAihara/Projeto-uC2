# Aula 6: Solução da race condition

| | |
|---|---|
| **Branch** | `solution-race-condition`, commit `71eb713` (17/11/2026), criada a partir de `race-condition` (Aula 4) |
| **Drive** | [Pasta "Aula 6"]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) |
| **Relatório (Google Doc)** | [Relatório - Aula 6 - Solução da race condition]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) |
| **Evidências** | [Pasta "Evidências - solução da race condition"]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]): saída do programa, captura bruta, logs de build e gravação, e cópia do `main.c` |
| **Situação** | Concluída. Todos os testes aprovados na placa. |

## Enunciado

- Resolver a race condition da Aula 4 com um semáforo ou um mutex.
- Escrever o relatório no README e no Drive.

## Solução

- **`src/main.c`:** a seção crítica (ler, `k_yield()`, escrever) fica entre `entra_secao_critica()` e `sai_secao_critica()`.
- **Três modos, um depois do outro, 3 rodadas cada:** sem proteção, com `k_mutex` e com `k_sem` binário (`K_SEM_DEFINE(sem_vagas, 1, 1)`).
- **Execução de cada rodada:** as threads são criadas com `k_thread_create` e esperadas com `k_thread_join`. O tempo é medido com `k_cycle_get_32()`.
- **README:** o relatório da Aula 6. O prompt da Aula 4 continua só na branch `race-condition`.

## Resultados (placa, 17/11/2026)

| Modo | Vagas no fim | Tempo médio por rodada |
|---|---|---|
| Sem proteção | −1000 nas 3 rodadas (ERRO) | 73,8 ms |
| `k_mutex` | 0 nas 3 rodadas (OK) | 107,2 ms (+45%) |
| `k_sem` binário | 0 nas 3 rodadas (OK) | 104,8 ms (+42%) |

## Conclusões

- **O erro é determinístico:** sempre −1000, e todas as entradas se perdem. Num sistema real, sem o `k_yield()` forçado, o erro seria intermitente.
- **O custo está inflado:** os +45% vêm do `k_yield()` dentro da seção crítica.
- **Para exclusão mútua, o recomendado é o `k_mutex`.** Ele tem dono e herança de prioridade.
- **O `k_sem` serve melhor para sinalização,** inclusive a partir de uma interrupção. Usado como trava, a falta de dono é um risco: um `give` a mais deixaria duas threads entrarem na seção crítica.

## Observações

- **Link do código no Doc:** aponta para a cópia `main.c.txt` no Drive, porque a branch ainda não estava no GitHub quando o Doc foi criado. Agora ela já está, e o link pode ser trocado.
- **Captura bruta:** as primeiras 586 linhas são do firmware anterior (o do acelerômetro).
- **Build:** a primeira tentativa falhou na geração do Kconfig. A segunda passou sem alterações.
