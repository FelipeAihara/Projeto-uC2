---
name: aula7-proximo-passo
description: "Aula 7 (semáforo em duas placas): o mestre não recebe o PARADO da escrava; próximo passo e contexto em !harness"
metadata:
  node_type: memory
  type: project
  originSessionId: b3b1e8b9-b415-4ddc-bf54-adbea96ae8ba
  modified: 2026-11-18T18:49:51.630Z
---

Em 18/11/2026 a etapa 2 da Aula 7 (branch `semaforo-pedestres-veiculo`, commit `24663b1`) ficou travada: o mestre (COM15) repete "carros aguardando a escrava parar", ou seja, não recebe o PARADO da escrava (COM16). Suspeita principal: jumpers velhos da universidade com mau contato, GND comum ou escrava sem energia (estava na bateria). Há também 4 correções de código propostas e esperando o OK do usuário, e o plano de testes da dupla (um teste por commit).

**Why:** o usuário pediu para deixar isso como próximo passo para uma sessão nova.

**How to apply:** ao retomar a Aula 7, leia primeiro `!harness/aula7_semaforo_pedestres_veiculos.md`, seção "PRÓXIMO PASSO". Ela traz o diagnóstico, como isolar o defeito com multímetro ou troca de jumpers, as correções propostas e as decisões em aberto. Confira o estado atual das placas antes de confiar nesta nota. Veja também [[commit-push-cada-alteracao]].
