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

## 2. Detecção de colisão

### 2.1 Colisão sem timeout aleatório

- **Diagrama de transição de estados:** [diagrama de sequência da colisão sem timeout aleatório](diagramas/colisao-1.svg)
- **Descrição:** aplica o conceito de "escutar antes de falar" (CSMA) e faz uma detecção de colisão comparando o que saiu (TX) com o que voltou (RX)
- **Pré-condição:** placa com o código contido na pasta 02.1-colisao-integridade
- **Etapas:**
    1. Rodar o script python (python3 log_serial.py [arquivo do log] /dev/ttyACM0 /dev/ttyACM1)
    1. Resetar as placas
    2. Apertar o botão (ao contrário do exercício anterior, o pino de ambas as placas devem estar no mesmo botão, para tentar forçar uma colisão)
- **Resultado esperado:** 
    1. Ambas as placas deveriam printar "colisão detectada!" e mostrar quais bytes elas receberam de loopback.
- **Resultado:** o teste foi aprovado. Como esperado, ocorreu uma colisão. Evidência está em [evidência da detecção de colisão](results/log-colisao.1.txt)

### 2.2 Colisão com timeout aleatório

- **Descrição:** aplica o conceito de "escutar antes de falar" (CSMA) com uma modificação: introduz um timeout aleatório 
- **Pré-condição:** placa com o código contido na pasta 02.1-colisao-integridade
- **Etapas:**
    1. Rodar o script python (python3 log_serial.py results/log-colisao.txt /dev/ttyACM0 /dev/ttyACM1)
    1. Resetar as placas
    2. Apertar o botão (ao contrário do exercício anterior, o pino de ambas as placas devem estar no mesmo botão, para tentar forçar uma colisão)
- **Resultado esperado:** 
    1. Os LEDs das placas deveriam acender. Além disso, nos logs, deveria mostrar que uma das placas tentou "adquirir" o barramento mas falhou e, consequentemente, tentou novamente depois do timeout.
- **Resultado:** o teste foi aprovado. Como esperado, ocorreu uma colisão. Evidência está em [evidência da detecção de colisão](results/log-colisao.2.txt) 

## 3. Verificação de integridade



