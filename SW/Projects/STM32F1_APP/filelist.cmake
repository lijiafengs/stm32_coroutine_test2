get_filename_component(FIRMWARE_ROOT ${CMAKE_CURRENT_LIST_DIR}/../../.. ABSOLUTE)
get_filename_component(FIRMWARE_SW ${CMAKE_CURRENT_LIST_DIR}/../.. ABSOLUTE)
get_filename_component(FIRMWARE_APP_MAIN ${CMAKE_CURRENT_LIST_DIR}/main ABSOLUTE)
get_filename_component(FIRMWARE_CORE ${CMAKE_CURRENT_LIST_DIR}/../../Core ABSOLUTE)
get_filename_component(FIRMWARE_BSP ${CMAKE_CURRENT_LIST_DIR}/../../EmbeddedBSPs/STM32F1xx ABSOLUTE)

set(LINKER_SCRIPT ${CMAKE_CURRENT_LIST_DIR}/linker/STM32F103xE_FLASH.ld)

set(FIRMWARE_SOURCES
    ${FIRMWARE_BSP}/CMSIS/Device/ST/STM32F1xx/Source/Templates/system_stm32f1xx.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_cortex.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_flash.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_flash_ex.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_gpio.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_gpio_ex.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_pwr.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_rcc.c
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Src/stm32f1xx_hal_rcc_ex.c
    ${FIRMWARE_BSP}/CMSIS/Device/ST/STM32F1xx/Source/Templates/gcc/startup_stm32f103xe.s
    ${FIRMWARE_CORE}/diagnostics.cpp
    ${FIRMWARE_CORE}/frame.cpp
    ${FIRMWARE_CORE}/scheduler.cpp
    ${FIRMWARE_CORE}/task.cpp
    ${FIRMWARE_CORE}/motor.cpp
    ${FIRMWARE_CORE}/commands.cpp
    ${FIRMWARE_APP_MAIN}/hal_hooks.cpp
    ${FIRMWARE_APP_MAIN}/main.cpp
)

set(FIRMWARE_INCLUDE_DIRS
    ${FIRMWARE_APP_MAIN}
    ${FIRMWARE_SW}
    ${FIRMWARE_CORE}
    ${FIRMWARE_BSP}/CMSIS/Core/Include
    ${FIRMWARE_BSP}/CMSIS/Include
    ${FIRMWARE_BSP}/CMSIS/Device/ST/STM32F1xx/Include
    ${FIRMWARE_BSP}/STM32F1xx_HAL_Driver/Inc
)

set(FIRMWARE_DEFINES
    STM32F103xE
    USE_HAL_DRIVER
    HSE_VALUE=8000000
)

function(configure_firmware_dependencies target_name)
    # Core-only build has no external firmware dependencies.
endfunction()
