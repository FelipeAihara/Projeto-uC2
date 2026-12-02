### controlador

- **Descrição**: faz a intermediação entre o módulo do LED e o módulo da serial
- Input: recebe a mensagem completa (6 bytes, validada)
- Output: liga o LED de acordo com a mensagem
- API: 

### led

- **Descrição**: abstração para controlar o LED sem ter que ficar mexendo em registradores
- API: 
    - led.write() # liga o LED com intensidade variável, sendo 0 desligado e 255 a intensidade máxima

### serial

- **Descrição**: recebe os bytes crus do console e os converte em mensagens válidas
- Input: 
- Output:
- API:

### Algumas notas

- como o Zephyr não tem driver de PWM para a FRDM-KL25Z, usarei a biblioteca de PWM disponibilizada no Notion ao invés do 
- eu estava pensando em fazer uma arquitetura [ SERIAL ] <-> [ LED ]. Mas eu preferi não optar por essa arquitetura pois não faria sentido (na hora de fazer o K_MSGQ_DEFINE) que a lib LED dependesse da PARSER SERIAL ou vice-versa. Por isso eu introduzi o módulo CONTROLADOR: para desacoplar o módulo SERIAL do LED. 