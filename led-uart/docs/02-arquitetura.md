

### Algumas notas

- como o Zephyr não tem driver de PWM para a FRDM-KL25Z, usarei a biblioteca de PWM disponibilizada no Notion ao invés do 
- eu estava pensando em fazer uma arquitetura [ PARSER SERIAL ] <-> [ LED ]. Mas eu preferi não optar por essa arquitetura pois não faria sentido (na hora de fazer o K_MSGQ_DEFINE) que a lib LED dependesse da PARSER SERIAL ou vice-versa. Por isso eu introduzi a COMANDOS: para desacoplar o PARSER SERIAL e a LED. 