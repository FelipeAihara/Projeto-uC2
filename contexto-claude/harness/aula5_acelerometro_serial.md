# Aula 5: Acelerômetro MMA8451Q e envio pela serial

| | |
|---|---|
| **Branch** | `acelerometro-serial`: firmware no commit `c0717b7` (16/11/2026); relatório no README e figuras em `docs/acelerometro/` no commit `7243c90` (17/11/2026) |
| **Drive** | [Pasta "Aula 5"]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) |
| **Relatório (Google Doc)** | [Relatório de testes - Acelerômetro MMA8451Q e serial]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) |
| **Evidências** | [placa reta]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) · [placa inclinada]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) · [movimento caótico]([link do Drive omitido: o repositório é público; procure a pasta pelo nome]) |
| **Situação** | T0, T1 e T4 a T7 aprovados; T2 parcial; T3 pendente |

A pasta "Aula 5" também tem fotos e vídeo enviados pelo usuário: `20261117_112037.jpg`, `20261117_112356.jpg` e `20261117_120840.mp4`.

## Enunciado

- Não há enunciado escrito. O professor forneceu dois scripts, que ficam em "Código Gerar Gráfico e Ler Serial/", fora do git:
  - `leitor_serial.py`: lê 9 campos por linha a 115200 bps e grava `dados_cinematicos.csv`.
  - `gerar_graficos.py`: plota aceleração, velocidade e posição, com 50 ms por amostra.
- **Interpretação:** ler o acelerômetro, integrar a aceleração duas vezes e enviar `ax,ay,az,vx,vy,vz,px,py,pz` a cada 50 ms.

## Solução

- **`src/main.c`:**
  - Lê o sensor pelo driver `fxos8700` do Zephyr, que também atende o MMA8451Q.
  - Calibra por 2 s com a placa parada e subtrai essa média, o que remove a gravidade. A macro `REMOVER_GRAVIDADE` desliga isso.
  - Integra pelo método de Euler, com Δt = 0,05 s e agendamento absoluto.
  - Imprime os números com 3 casas usando inteiros, porque o `printk` não formata ponto flutuante.
- **`zephyr/prj.conf`:** `CONFIG_I2C`, `CONFIG_SENSOR`, `CONFIG_FXOS8700` e `CONFIG_FXOS8700_MODE_ACCEL`.
- **`leitor_serial.py`:** `PORTA_SERIAL` trocada de COM6 para COM15. Essa é a única alteração nos scripts do professor.

## Resultados principais

- **T1, placa reta e parada:**
  - Saída a 20,00 Hz.
  - Ruído de ~0,006 m/s² e resíduo ≤ 0,0025 m/s².
  - A posição deriva ~5 m em 66 s, o que bate com ½·e·t².
- **T5, inclinada sem recalibrar:**
  - O módulo da gravidade reconstruído dá 9,801 m/s² (−0,06%), o que confirma a escala do sensor.
  - A inclinação medida é de 30,3°.
- **T6, inclinada e recalibrada:** a deriva fica 5 vezes maior que no T1, provavelmente porque a placa se acomodou ~0,1° no apoio.
- **T7, movimento caótico:**
  - Picos de 2,4 g, sem saturação.
  - A velocidade e a posição perdem o sentido físico (540 m/s e 30 km).

## Descobertas que corrigiram premissas

- **Faixa do sensor:** a faixa padrão do driver é **±8 g** (0,976 mg/LSB ≈ 0,0096 m/s²), não ±2 g.
- **Taxa do sensor:** o driver inicializa o sensor a **6,25 Hz**, então cada leitura se repete ~3 vezes no CSV de 20 Hz.
  - Correção proposta, não aplicada: `sensor_attr_set(acel, SENSOR_CHAN_ALL, SENSOR_ATTR_SAMPLING_FREQUENCY, &taxa)` com 50 Hz ou mais.
- **Defeito no `leitor_serial.py`:** ele grava como cabeçalho a primeira linha com 9 campos que recebe. Se a placa já estiver transmitindo, um dado antigo vira cabeçalho, e o cabeçalho verdadeiro entra como dado.

## Pendências

- **T2:** verificar cada eixo e o seu sinal com `REMOVER_GRAVIDADE 0` e a placa em 6 orientações.
- **T3:** deslocar a placa 20 cm em X, guiada por uma régua.
- **Opcional:** configurar o sensor para 50 Hz ou mais e repetir o T7; corrigir o cabeçalho do leitor; incluir os scripts do professor no repositório.
