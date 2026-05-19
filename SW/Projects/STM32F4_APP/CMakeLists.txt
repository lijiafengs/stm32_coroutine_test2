cmake_minimum_required(VERSION 3.20)

if(DEFINED CMAKE_TOOLCHAIN_FILE)
    set(CMAKE_TOOLCHAIN_FILE ${CMAKE_TOOLCHAIN_FILE} CACHE FILEPATH "CMake toolchain file")
endif()

project(STM32F4App LANGUAGES C CXX ASM)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Debug CACHE STRING "Build type" FORCE)
endif()

set(FIRMWARE_TARGET firmware)

set(CPU_FLAGS
    -mcpu=cortex-m4
    -mthumb
    -mfpu=fpv4-sp-d16
    -mfloat-abi=softfp
)

include(${CMAKE_CURRENT_SOURCE_DIR}/filelist.cmake)

add_executable(${FIRMWARE_TARGET} ${FIRMWARE_SOURCES})

target_include_directories(${FIRMWARE_TARGET} PRIVATE ${FIRMWARE_INCLUDE_DIRS})

target_compile_definitions(${FIRMWARE_TARGET} PRIVATE ${FIRMWARE_DEFINES})

configure_firmware_dependencies(${FIRMWARE_TARGET})

target_compile_options(${FIRMWARE_TARGET} PRIVATE
    ${CPU_FLAGS}
    -g3
    -Og
    -ffunction-sections
    -fdata-sections
    -Wall
    -Wextra
    -Wno-unused-parameter
    $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-rtti>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-use-cxa-atexit>
    $<$<COMPILE_LANGUAGE:ASM>:-x>
    $<$<COMPILE_LANGUAGE:ASM>:assembler-with-cpp>
)

target_link_options(${FIRMWARE_TARGET} PRIVATE
    ${CPU_FLAGS}
    -T${LINKER_SCRIPT}
    -Wl,-Map=$<TARGET_FILE_DIR:${FIRMWARE_TARGET}>/${FIRMWARE_TARGET}.map
    -Wl,--gc-sections
    -Wl,--print-memory-usage
    --specs=nano.specs
    --specs=nosys.specs
)

set_target_properties(${FIRMWARE_TARGET} PROPERTIES
    C_STANDARD 11
    C_STANDARD_REQUIRED YES
    C_EXTENSIONS YES
    CXX_STANDARD 20
    CXX_STANDARD_REQUIRED YES
    CXX_EXTENSIONS YES
    LINK_DEPENDS ${LINKER_SCRIPT}
    RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}
    SUFFIX .elf
)

foreach(config DEBUG RELEASE RELWITHDEBINFO MINSIZEREL)
    set_target_properties(${FIRMWARE_TARGET} PROPERTIES
        RUNTIME_OUTPUT_DIRECTORY_${config} ${CMAKE_BINARY_DIR}
    )
endforeach()

if(NOT CMAKE_OBJCOPY)
    message(FATAL_ERROR "CMAKE_OBJCOPY is not set by the toolchain file")
endif()

if(NOT CMAKE_SIZE)
    message(FATAL_ERROR "CMAKE_SIZE is not set by the toolchain file")
endif()

add_custom_command(TARGET ${FIRMWARE_TARGET} POST_BUILD
    COMMAND ${CMAKE_OBJCOPY} -O ihex
        $<TARGET_FILE:${FIRMWARE_TARGET}>
        $<TARGET_FILE_DIR:${FIRMWARE_TARGET}>/${FIRMWARE_TARGET}.hex
    COMMAND ${CMAKE_OBJCOPY} -O binary
        $<TARGET_FILE:${FIRMWARE_TARGET}>
        $<TARGET_FILE_DIR:${FIRMWARE_TARGET}>/${FIRMWARE_TARGET}.bin
    COMMAND ${CMAKE_SIZE} $<TARGET_FILE:${FIRMWARE_TARGET}>
    COMMENT "Generating HEX/BIN images and printing firmware size"
)
