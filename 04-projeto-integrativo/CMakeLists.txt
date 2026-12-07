cmake_minimum_required(VERSION 3.20.0)

# ID da placa (1, 2 ou 3): west build ... -- -DPLACA_ID=N
if(NOT DEFINED PLACA_ID)
    message(FATAL_ERROR "Informe o ID da placa: west build -b frdm_kl25z ... -- -DPLACA_ID=1 (ou 2, 3)")
endif()

find_package(Zephyr REQUIRED HINTS $ENV{ZEPHYR_BASE})
project(04-projeto-integrativo)

target_compile_definitions(app PRIVATE PLACA_ID=${PLACA_ID})

target_sources(app PRIVATE
    src/main.cpp
    lib/pwm_z42/src/pwm_z42.c
    lib/led/src/led.cpp
    lib/button/src/button.cpp
    lib/controlador/src/controlador.cpp
    lib/uart/src/uart.cpp
)

target_include_directories(app PRIVATE
    lib/pwm_z42/include
    lib/led/include
    lib/protocolo/include
    lib/button/include
    lib/controlador/include
    lib/uart/include
)