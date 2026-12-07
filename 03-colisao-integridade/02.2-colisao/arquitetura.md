# Colisão com timeout aleatório: arquitetura

## 1. Como o código funciona

- Usuário aperta o botão da placa 1
- botao_isr() é chamado. Se já está transmitindo ou se é apenas o debounce do botão, apenas retorna. Senão, coloca o tx_work na fila de trabalho (chama a função transmitir()).
- transmitir() é chamado. Ela:
    - dá um timeout aleatório de 1-10ms
    - chama a função barramento_livre() em loop
        - ela lê o bit RAF (receiver active flag) do registrador UART->S2. Retorna true se o barramento não estiver recebendo mensagem. Falso caso contrário.
        - se retornar false, dá um timeout de 20ms e tenta de novo
        - se retornar true, continua
    - monta o pacote (como PLACA_ID == 1, então r = 255 e g = 0)
    - liga o TX no barramento (ele fica desativado pois, senão, isso corromperia os dados da UART, já que metade da tensão cairia sobre o TX. Desligado, ele fica em alta impedância e, portanto, não há queda de tensão).
    - envia os 6 bytes
    - espera o último bit sair
    - solta o barramento (desativa o pino do TX)
    - chama a função teste_de_loopback(). Ela:
        - compara os bytes que chegaram com os que sairam. Se algum for diferente do outro, ela reporta um erro e printa os bytes que saíram com os bytes que chegaram
    - volta o estado para "OUVINDO"
- ao passo que a placa 1 envia os dados, interrupções UART são geradas. uart_isr() trata essas interrupções colocando os bytes que chegam na rx_q (se em modo "OUVINDO") ou na eco_q (se em modo "TRANSMITINDO").
- após o primeiro byte chegar, a main que estava esperando por mensagens na rx_q acorda e começa a montar o pacote. A partir daí, o timeout entre bytes é de 20ms.
- após tudo chegar, a main chama a função process_packet(). Ela:
    - checa se o ID é o mesmo que o da placa
    - checa se o CHECK está certo, chamando a função calc_xor()
    - vê qual caso é o da mensagem (ON, OF ou TOGGLE)
        - chama as funções set_color() e led_apply() 
    - set_color(uint8_t r, uint8_t g, uint8_t b):
        - seta a variável global cur_rgb (que é um vetor) de acordo com o pacote recebido
    - led_apply(bool on): 
        - faz um and com cur_rgb[i]

## 2. Fiação

PTE0 -> TX -> R (1k) -> RX 
PTE1 -> RX
PTA16 -> Botão