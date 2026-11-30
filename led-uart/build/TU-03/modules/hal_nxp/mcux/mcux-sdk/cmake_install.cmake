# Install script for directory: /home/fyaih/engenharia/projetos/zephyrproject/zephyr/modules/hal_nxp/mcux/mcux-sdk

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/usr/local")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "TRUE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/home/fyaih/zephyr-sdk-1.0.1/gnu/arm-zephyr-eabi/bin/arm-zephyr-eabi-objdump")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/components/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/usb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/osa/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/wifi_bt_module/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/conn_fwloader/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/lists/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/rpmsg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/modules/hal_nxp/mcux/mcux-sdk/imu_adapter/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/acmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/acmp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/adc12/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/adc16/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/adc_12b1msps_sar/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/adc_5hc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/adc_5v12b_ll18_015/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/adc_etc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/aes/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/afe/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/aipstz/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/anactrl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/aoi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/aon_lpadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/asmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/asrc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/audmix/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/bbnsm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/bctu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/bee/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/biss/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/caam/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/camera_csr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/capt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/casper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cau3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ccm32k/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cdog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ce/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ci_pi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cic_irb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cmp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cmt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cmu_fc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cmu_fm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cns_acomp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cns_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cns_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/common/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cop/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/csi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ctimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dac12/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dac14/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dac32/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dac_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dcdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dcdc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dcic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dcif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dcif_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dcp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dma3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dmamux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dmic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dpr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dpu_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dpu_irqsteer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dryice/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_adc16/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_aoi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_cadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_cmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_cop/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_crc16/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_dma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_dmamux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_edma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_edma3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_eqdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_evtg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_ewm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_flash_fmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_flexcan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_freqme/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_inputmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_lpi2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_lpspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_mau/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_mbc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_mcm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_mscan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_opamp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_opamp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_pdb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_pit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_pmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_port/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_pwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_qdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_qtmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_rgpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_sim/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_wrap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_xbara/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dsc_xbarb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/dual_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/easrc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ecat/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ecspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/edma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/edma4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/edma_rev2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/edma_unified/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/eeprom/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/eim/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ela_csec/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/elcdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/elemu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/emc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/emios/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/enc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/endat2p2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/endat3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/enet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/enet_qos/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/epdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/epit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/eqdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/erm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/esai/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/espi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/evtg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ewm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flash_c40/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flash_ftmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flash_k4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flash_k4_iap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flashiap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexbus/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexcan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexcomm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexpwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexram/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexspi_flr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/fmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/fmeas/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/fract_pll/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ftm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gdet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gint/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/glikey/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gpc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gpc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gpc_2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gpio_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/gpt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/hashcrypt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/hiperface/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/hsadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/hscmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/i3c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/iap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/iap1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/iap3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/iee/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/iee_apc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ieer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/igf/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/igpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ii2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/imu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/inputmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/intc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/intm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/intmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/iped/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ipwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/irq/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/irqsteer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/irqsteer_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/irtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/isi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/itrc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/itrc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/iuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/jn_cmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/jn_flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/jn_iocon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/jn_pwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/jn_rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/jpegdec/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/kbi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/key_manager/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/kpp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lcdic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lcdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lcdifv2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lcdifv3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lcu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ldb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ldb_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ldb_combo_phy/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lin/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/llwu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lmem/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpacmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_acomp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_dma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_enet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_freqme/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_gpio_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_i2c_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_iocon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_iocon_lite/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_iopctl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_lcdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_minispi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_miniusart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_rit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_rtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_rtc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_spi_ssp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_vspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpc_vusart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpcmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpflexcomm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpi2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpsci/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lptmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ltc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mailbox/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mau/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mc_rgm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mcan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mcm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mcx_cmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mcx_enet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mcx_spc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mcx_vbat/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mecc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_csi2rx/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_csi2rx_dwc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_csi2rx_dwc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_csi2rx_rambus/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_dsi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_dsi2_dwc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_dsi_imx/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_dsi_split/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mipi_dsi_split_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mmau/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mmdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mmdvsq/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mrt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mscan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mscm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/msgintr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/msmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mu1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/mx25/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/netc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/nfc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/npx/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ocotp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/opamp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/opamp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/opamp_fast/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ostimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/otfad/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/otp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pdb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pdcon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pdm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/phd/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pint/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pls_pmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/plu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pmc0/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pngdec/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/port/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/powercon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/powerquad/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/prg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/prince/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/puf/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/puf_v3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pwt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pwt_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pxp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_acmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_bod/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_fsp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_inputmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_iocon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_rtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_syscon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qn_wdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qsci/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qtmr_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/qtmr_2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/queued_spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rcm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rdc_sema42/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/reformatter/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rgpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rng_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rnga/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rt2k_pmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rtc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rtc_analog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rtc_jdp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rtd_cmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/rtwdog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/s3mu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sai/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sar_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sctimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sdadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sdhc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sdramc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sdu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sema4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sema42/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/semc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sfa/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sha/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sim/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sinc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/slcd/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/slcd_split/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/smartcard/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/smartdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/smc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/smm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/smscm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/snvs_hp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/snvs_lp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/software_i2s/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/spc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/spdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/spdif_xcvr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/spi_filter/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/spifi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/spm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sramc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sramc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sramctl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/src/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/ssarc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/stm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/swm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/swt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/syscon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sysctl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sysctr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/sysmpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/syspm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tdet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tempmon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tempsense/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tempsensor/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tempsensor_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tenbaset_phy/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tmu_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tmu_2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tmu_3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tpm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/trdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/trdc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/trgmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/trgsync/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/trng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tsc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tsens/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tspc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tstmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/uart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/usdhc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/utick/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/vbat/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/virt_wrapper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/vref/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/vref_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/waketimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wdog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wdog01/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wdog32/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wdog8/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wkpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wkt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wuu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/wwdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xbar/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xbar_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xbara/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xbarb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xbic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xecc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xrdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xrdc2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/xspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/armv7-m7/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/armv8-a/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/cache64/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/llc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/lmem/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/lpcac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/lpcac_n4a_mcxn/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/lplmem/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/cache/xcache/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexcomm/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexcomm/i2s/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexcomm/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexcomm/usart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/a-format/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/biss/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/camera/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/endat2p2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/i2s/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/mculcd/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/qspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/t-format/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexio/uart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/flexspi/flexspi_dma3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpflexcomm/lpi2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpflexcomm/lpspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/lpflexcomm/lpuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/crc_wrapper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/gpadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/gpdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/gpt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/lpuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/pn_wrapper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/wdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tsi/tsi_v2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tsi/tsi_v4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tsi/tsi_v5/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/tsi/tsi_v6/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/hostif/pnev7642fama/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-03/drivers/pn76/hostif/pnev76fama/cmake_install.cmake")
endif()

