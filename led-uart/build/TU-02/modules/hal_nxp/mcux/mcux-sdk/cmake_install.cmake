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
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/components/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/usb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/osa/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/wifi_bt_module/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/conn_fwloader/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/lists/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/rpmsg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/modules/hal_nxp/mcux/mcux-sdk/imu_adapter/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/acmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/acmp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/adc12/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/adc16/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/adc_12b1msps_sar/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/adc_5hc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/adc_5v12b_ll18_015/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/adc_etc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/aes/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/afe/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/aipstz/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/anactrl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/aoi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/aon_lpadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/asmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/asrc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/audmix/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/bbnsm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/bctu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/bee/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/biss/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/caam/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/camera_csr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/capt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/casper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cau3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ccm32k/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cdog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ce/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ci_pi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cic_irb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cmp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cmt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cmu_fc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cmu_fm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cns_acomp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cns_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cns_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/common/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cop/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/csi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ctimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dac12/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dac14/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dac32/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dac_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dcdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dcdc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dcic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dcif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dcif_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dcp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dma3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dmamux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dmic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dpr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dpu_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dpu_irqsteer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dryice/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_adc16/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_aoi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_cadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_cmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_cop/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_crc16/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_dma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_dmamux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_edma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_edma3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_eqdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_evtg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_ewm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_flash_fmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_flexcan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_freqme/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_inputmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_lpi2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_lpspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_mau/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_mbc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_mcm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_mscan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_opamp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_opamp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_pdb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_pit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_pmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_port/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_pwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_qdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_qtmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_rgpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_sim/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_wrap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_xbara/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dsc_xbarb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/dual_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/easrc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ecat/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ecspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/edma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/edma4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/edma_rev2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/edma_unified/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/eeprom/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/eim/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ela_csec/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/elcdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/elemu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/emc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/emios/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/enc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/endat2p2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/endat3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/enet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/enet_qos/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/epdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/epit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/eqdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/erm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/esai/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/espi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/evtg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ewm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flash_c40/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flash_ftmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flash_k4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flash_k4_iap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flashiap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexbus/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexcan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexcomm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexpwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexram/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexspi_flr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/fmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/fmeas/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/fract_pll/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ftm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gdet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gint/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/glikey/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gpc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gpc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gpc_2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gpio_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/gpt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/hashcrypt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/hiperface/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/hsadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/hscmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/i3c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/iap/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/iap1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/iap3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/iee/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/iee_apc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ieer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/igf/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/igpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ii2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/imu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/inputmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/intc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/intm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/intmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/iped/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ipwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/irq/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/irqsteer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/irqsteer_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/irtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/isi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/itrc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/itrc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/iuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/jn_cmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/jn_flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/jn_iocon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/jn_pwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/jn_rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/jpegdec/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/kbi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/key_manager/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/kpp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lcdic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lcdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lcdifv2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lcdifv3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lcu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ldb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ldb_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ldb_combo_phy/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lin/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/llwu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lmem/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpacmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_acomp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_dma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_enet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_freqme/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_gpio_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_i2c_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_iocon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_iocon_lite/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_iopctl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_lcdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_minispi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_miniusart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_rit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_rtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_rtc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_spi_ssp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_vspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpc_vusart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpcmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpflexcomm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpi2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpsci/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lptmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ltc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mailbox/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mau/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mc_rgm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mcan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mcm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mcx_cmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mcx_enet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mcx_spc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mcx_vbat/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mecc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_csi2rx/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_csi2rx_dwc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_csi2rx_dwc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_csi2rx_rambus/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_dsi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_dsi2_dwc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_dsi_imx/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_dsi_split/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mipi_dsi_split_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mmau/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mmdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mmdvsq/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mrt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mscan/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mscm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/msgintr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/msmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mu1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/mx25/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/netc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/nfc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/npx/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ocotp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/opamp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/opamp_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/opamp_fast/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ostimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/otfad/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/otp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pdb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pdcon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pdm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/phd/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pint/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pit/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pls_pmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/plu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pmc0/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pngdec/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/port/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/powercon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/powerquad/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/prg/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/prince/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/puf/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/puf_v3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pwm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pwt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pwt_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pxp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_acmp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_bod/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_dac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_flash/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_fsp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_gpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_inputmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_iocon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_rtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_syscon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qn_wdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qsci/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qtmr_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/qtmr_2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/queued_spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rcm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rdc_sema42/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/reformatter/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rgpio/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rng_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rnga/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rt2k_pmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rtc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rtc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rtc_analog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rtc_jdp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rtd_cmc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/rtwdog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/s3mu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sai/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sar_adc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sctimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sdadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sdhc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sdramc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sdu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sema4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sema42/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/semc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sfa/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sha/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sim/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sinc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/slcd/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/slcd_split/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/smartcard/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/smartdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/smc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/smm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/smscm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/snvs_hp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/snvs_lp/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/software_i2s/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/spc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/spdif/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/spdif_xcvr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/spi_filter/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/spifi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/spm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sramc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sramc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sramctl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/src/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/ssarc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/stm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/swm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/swt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/syscon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sysctl/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sysctr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/sysmpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/syspm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tdet/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tempmon/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tempsense/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tempsensor/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tempsensor_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tenbaset_phy/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tmu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tmu_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tmu_2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tmu_3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tpm/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/trdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/trdc_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/trgmux/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/trgsync/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/trng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tsc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tsens/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tspc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tstmr/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/uart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/usdhc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/utick/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/vbat/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/virt_wrapper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/vref/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/vref_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/waketimer/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wdog/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wdog01/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wdog32/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wdog8/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wkpu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wkt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wuu/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/wwdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xbar/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xbar_1/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xbara/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xbarb/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xbic/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xecc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xrdc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xrdc2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/xspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/armv7-m7/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/armv8-a/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/cache64/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/llc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/lmem/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/lpcac/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/lpcac_n4a_mcxn/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/lplmem/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/cache/xcache/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexcomm/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexcomm/i2s/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexcomm/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexcomm/usart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/a-format/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/biss/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/camera/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/endat2p2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/i2s/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/mculcd/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/qspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/t-format/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexio/uart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/flexspi/flexspi_dma3/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpflexcomm/lpi2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpflexcomm/lpspi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/lpflexcomm/lpuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/crc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/crc_wrapper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/gpadc/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/gpdma/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/gpt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/i2c/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/lpuart/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/pn_wrapper/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/rng/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/spi/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/wdt/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tsi/tsi_v2/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tsi/tsi_v4/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tsi/tsi_v5/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/tsi/tsi_v6/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/hostif/pnev7642fama/cmake_install.cmake")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/home/fyaih/engenharia/projetos/PSI-Microcontroladores2/aula8-led-uart/build/TU-02/drivers/pn76/hostif/pnev76fama/cmake_install.cmake")
endif()

