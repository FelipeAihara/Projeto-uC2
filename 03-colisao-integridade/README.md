# Detecção de Colisão e Integridade

## 1. Sincronismo por botão (01-sincronismo/)

- **Arquitetura (como o código funciona):** [arquitetura.md](01-sincronismo/arquitetura.md)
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

### 2.1 Colisão sem timeout aleatório (02.1-colisao/)

- **Diagrama de transição de estados:** [diagrama de sequência da colisão sem timeout aleatório](diagramas/colisao-1.svg)
- **Descrição:** aplica o conceito de "escutar antes de falar" (CSMA) e faz uma detecção de colisão comparando o que saiu (TX) com o que voltou (RX)
- **Pré-condição:** placa com o código contido na pasta 02.1-colisao
- **Etapas:**
    1. Rodar o script python (python3 log_serial.py [arquivo do log] /dev/ttyACM0 /dev/ttyACM1)
    2. Resetar as placas
    3. Apertar o botão (ao contrário do exercício anterior, o pino de ambas as placas devem estar no mesmo botão, para tentar forçar uma colisão)
- **Resultado esperado:** 
    1. Ambas as placas deveriam printar "colisão detectada!" e mostrar quais bytes elas receberam de loopback.
- **Resultado:** o teste foi aprovado. Como esperado, ocorreu uma colisão. Evidência está em [evidência da detecção de colisão](results/log-colisao.1.txt)

### 2.2 Colisão com timeout aleatório (02.2-colisao/)

- **Arquitetura (como o código funciona):** [arquitetura.md](02.2-colisao/arquitetura.md)
- **Descrição:** aplica o conceito de "escutar antes de falar" (CSMA) com uma modificação: introduz um timeout aleatório antes de tentar adquirir o barramento (para evitar o problema de que as duas placas achem que o barramento está livre).
- **Pré-condição:** placa com o código contido na pasta 02.2-colisao
- **Etapas:**
    1. Rodar o script python (python3 log_serial.py results/log-colisao.txt /dev/ttyACM0 /dev/ttyACM1)
    2. Resetar as placas
    3. Apertar o botão
- **Resultado esperado:** 
    1. Os LEDs das placas deveriam acender. Além disso, nos logs, deveria mostrar que uma das placas tentou "adquirir" o barramento mas falhou e, consequentemente, tentou novamente depois do timeout.
- **Resultado:** o teste foi aprovado. Como esperado, os LEDs acenderam e ocorreu uma colisão. Evidências estão em [log](results/log-colisao.2.txt) e [vídeo](results/02.2-colisao.mp4).

## 3. Verificação de integridade (03-integridade/)

- **Arquitetura (como o código funciona):** [arquitetura.md](03-integridade/arquitetura.md)
- **Diagrama de transição de estados:** [diagrama de sequência da verificação de integridade](diagramas/integridade.svg)
- **Descrição:** testa todas as features anteriores (teste de regressão) e faz a verificação de integridade (por meio de um XOR simples). Para isso, antes de enviar o primeiro pacote, trocarei um bit da mensagem. O resto dos pacotes serão normais.
- **Pré-condição:** placa com o código contido na pasta 03-integridade
- **Etapas:**
    1. Rodar o script python (python3 log_serial.py [arquivo do log] /dev/ttyACM0 /dev/ttyACM1)
    2. Resetar as placas
    3. Apertar o botão da placa 1 (check incorreto)
    4. Apertar o botão da placa 2 (check incorreto)
    5. Apertar o botão da placa 1 (liga o LED da placa 2)
    6. Apertar o botão da placa 2 (liga o LED da placa 1)
    7. Apertar o botão da placa 1 (desliga o LED da placa 2)
    8. Apertar o botão da placa 2 (desiga o LED da placa 1)
- **Resultado esperado:** 
    1. Placa 2 deveria printar erro de check
    2. Placa 1 deveria printar erro de check
    3. LEDs deveriam ligar e desligar
- **Resultado:** o teste foi aprovado. Como esperado, os dois primeiros pacotes deram erro de check. Evidências estão em [log](results/log-integridade.txt) e [vídeo](results/03-integridade.mp4)

