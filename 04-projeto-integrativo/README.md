# Projeto Integrativo

## Controle de LEDs pela UART com 3 placas (+ controle PWM)

- **Descrição:** projeto final da disciplina de Microcontroladores 2. Comunicação UART de 3 placas no barramento, controlando os LEDs com intensidades variáveis.
- **Pré-condição:** placa com o código contido na pasta "src/". Cada placa deverá ser buildada com a flag de seu ID 
- **Etapas:**
    0. Resetar as 3 placas
    1. Apertar o botão da placa 1 duas vezes, esperando um pouco entre cliques
    2. Apertar o botão da placa 2 duas vezes, esperando um pouco entre cliques
    3. Apertar o botão da placa 3 duas vezes, esperando um pouco entre cliques
    4. Apertar o botão da placa 1 duas vezes, esperando um pouco entre cliques
    5. Apertar o botão da placa 2 duas vezes, esperando um pouco entre cliques
    6. Apertar o botão da placa 3 duas vezes, esperando um pouco entre cliques
    7. Apertar o botão da placa 1 duas vezes, esperando um pouco entre cliques
    8. Apertar o botão da placa 2 duas vezes, esperando um pouco entre cliques
    9. Apertar o botão da placa 3 duas vezes, esperando um pouco entre cliques
- **Resultado esperado:** 
    - A ideia é que cada placa consiga fazer todas as placas realizarem a ação "FADE", testando cada cor (verde, vermelho e azul)
    1. LED verde da placa 2 começa o ciclo de "desaparecer (fade)". Depois desliga.
    2. LED verde da placa 3 começa o ciclo de "desaparecer (fade)". Depois desliga.
    3. LED verde da placa 1 começa o ciclo de "desaparecer (fade)". Depois desliga.
    4. LED vermelho da placa 3 começa o ciclo de "desaparecer (fade)". Depois desliga.
    5. LED vermelho da placa 1 começa o ciclo de "desaparecer (fade)". Depois desliga.
    6. LED vermelho da placa 2 começa o ciclo de "desaparecer (fade)". Depois desliga.
    7. LED azul da placa 1 começa o ciclo de "desaparecer (fade)". Depois desliga.
    8. LED azul da placa 2 começa o ciclo de "desaparecer (fade)". Depois desliga.
    9. LED azul da placa 3 começa o ciclo de "desaparecer (fade)". Depois desliga.
- **Resultado:** aprovado. O teste ocorreu como esperado. Evidência em [vídeo do projeto final](./captura.mp4).