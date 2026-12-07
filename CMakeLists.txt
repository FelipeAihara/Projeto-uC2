# SPDX-License-Identifier: Apache-2.0
#
# Aula 10 – Comunicação UART na FRDM-KL25Z.
#
# Um firmware por etapa da atividade, escolhido no Kconfig (arquivo Kconfig
# desta pasta). A etapa 1 é o padrão; o async_api.conf liga a etapa 2:
#   etapa 1 (echo bot):   west build -b frdm_kl25z
#   etapa 2 (async API):  west build -b frdm_kl25z -d build_async_api --extra-conf async_api.conf
# No MCUXpresso, são as configurações de build "build" e "async_api"
# (CMakePresets.json).

cmake_minimum_required(VERSION 3.28.0)
find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(uc2)

target_sources_ifdef(CONFIG_ETAPA_ECHO_BOT  app PRIVATE src/echo_bot.c)
target_sources_ifdef(CONFIG_ETAPA_ASYNC_API app PRIVATE src/async_api.c)

# O west só compila o que estiver listado aqui: diferente do PlatformIO, ele
# não pega a pasta lib/ sozinho. Quando lib/led_status e lib/uart_assincrona
# existirem, acrescente os .c delas com target_sources e as pastas com
# target_include_directories(app PRIVATE ...).
