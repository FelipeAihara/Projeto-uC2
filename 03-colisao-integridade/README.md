# Detecção de Colisão e Integridade

## 1. Sincronismo por botão

- **Diagrama de transição de estados:** [diagrama de sequência do sincronismo por botão](diagramas/sincronismo-botao.svg)
- **Descrição:** sincronismo das duas placas utilizando botões (um para cada placa). 
- **Pré-condição:** placa com o código contido na pasta 01-sincronismo
- **Etapas:**
    1. Resetar as placas
    2. Apertar o botão da placa 1 
    3. Apertar o botão da placa 2 
    4. Apertar o botão da placa 1 novamente
    5. Apertar o botão da placa 2 novamente
- **Resultado esperado:** 
    1. LED verde da placa 2 acende
    2. LED vermelho da placa 1 acende
    3. LED verde da placa 2 apaga
    4. LED vermelho da placa 1 apaga
- **Resultado:** o teste foi aprovado. Evidência está em [evidência do sincronismo por botão](results/01-sincronismo.mp4)