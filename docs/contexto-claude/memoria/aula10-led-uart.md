---
name: aula10-led-uart
description: "Aula 10 (UART, branch led-uart) em andamento; o usuário exige TDD, com cada etapa compondo o relatório no README"
metadata:
  node_type: memory
  type: project
  originSessionId: b3b1e8b9-b415-4ddc-bf54-adbea96ae8ba
  modified: 2026-11-30T13:15:56.983Z
---

A Aula 10 (comunicação UART: echo bot e async API) está em andamento na branch `led-uart`, desde 30/11/2026. Foi feita pelo grupo Bernardo Machado, Felipe Aihara e Francisco Astória, e cada integrante fez uma parte de um projeto maior. Desde 07/12, a bancada tem duas FRDM-KL25Z conversando pela UART1 (antes, o PC fazia o papel da outra placa). O usuário insistiu que o desenvolvimento seja orientado a testes, com cada etapa compondo o relatório no README: testes escritos antes, commit da fase vermelha, implementação, commit da fase verde com evidências, diagrama D2.

**Why:** pedido explícito do usuário ("é muito importante que o desenvolvimento seja orientado a testes, com cada etapa compondo o relatório"). O professor avalia testes e evidências.

**How to apply:** antes de continuar, leia `!harness/aula10_led_uart.md`, que traz o plano, as decisões e o estado. Mantenha a ordem testes → vermelho → implementação → verde, um commit por fase. O `!harness` deve ser atualizado a cada passo, não só no fim. Veja também [[commit-push-cada-alteracao]].
