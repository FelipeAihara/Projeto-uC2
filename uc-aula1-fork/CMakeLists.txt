# SPDX-License-Identifier: Apache-2.0
#
# Aula 10 – Comunicação UART na FRDM-KL25Z.
#
# Um firmware por placa, escolhido no Kconfig (arquivo Kconfig desta pasta).
# O echo bot (etapa 1) é o padrão; um .conf extra troca o firmware:
#   etapa 1 (echo bot):   west build -b frdm_kl25z
#   etapa 2 (async API):  west build -b frdm_kl25z -d build_async_api --extra-conf async_api.conf
#   ponte da bancada:     west build -b frdm_kl25z -d build_ponte --extra-conf ponte.conf
# No MCUXpresso, são as configurações de build "build", "async_api" e "ponte"
# (CMakePresets.json). A UART1, que liga as placas, vem de
# boards/frdm_kl25z.overlay, que o Zephyr aplica sozinho.

cmake_minimum_required(VERSION 3.28.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(uc2)

target_sources_ifdef(CONFIG_FIRMWARE_ECHO_BOT  app PRIVATE src/echo_bot.c)
target_sources_ifdef(CONFIG_FIRMWARE_ASYNC_API app PRIVATE src/async_api.c)
target_sources_ifdef(CONFIG_FIRMWARE_PONTE     app PRIVATE src/ponte.c)

# O west só compila o que estiver listado aqui: diferente do PlatformIO, ele
# não pega a pasta lib/ sozinho. Cada biblioteca entra com o .c dela e a pasta
# dos headers.

# LEDs de evidência (verde: dado entregue; vermelho: dado perdido)
if(CONFIG_FIRMWARE_ECHO_BOT OR CONFIG_FIRMWARE_ASYNC_API)
  target_sources(app PRIVATE lib/led_status/led_status.c)
  target_include_directories(app PRIVATE lib/led_status)
endif()

# API assíncrona da UART emulada sobre a UART por interrupção (etapa 2)
if(CONFIG_FIRMWARE_ASYNC_API)
  target_sources(app PRIVATE lib/uart_assincrona/uart_assincrona.c)
  target_include_directories(app PRIVATE lib/uart_assincrona)
endif()
