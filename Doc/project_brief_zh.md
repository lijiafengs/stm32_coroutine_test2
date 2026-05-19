# 工程总览

`stm32_coroutine_test2` 是 STM32F1/F4 双平台裸机协程示例。核心目标是验证同一套 `SW/Core` 应用代码能在两个芯片工程中独立编译、链接和运行。

## 代码边界

| 路径 | 职责 |
| --- | --- |
| `SW/Core` | 协程调度、Task 帧池、协议帧、命令处理、诊断计数、模拟电机 |
| `SW/Projects/STM32F1_APP/main` | F1 入口、HAL 配置、SysTick hook |
| `SW/Projects/STM32F4_APP/main` | F4 入口、HAL 配置、SysTick hook |
| `SW/EmbeddedBSPs` | STM32 HAL/CMSIS |

`SW/Core` 保持无外部应用库依赖。后续新增逻辑优先放在 `SW/Core`；芯片差异只放在对应 APP 工程内。

## Core 文件

```text
app_config.hpp
commands.*
diagnostics.*
frame.*
motor.*
scheduler.*
task.*
```

## 新增 APP 检查点

1. 复制接近的 APP 工程。
2. 替换芯片宏、启动文件、链接脚本和 HAL 配置。
3. 更新 `filelist.cmake` 的源文件、include 路径和宏定义。
4. 调整 `.vscode/jlink_config.ps1` 的 J-Link 设备名。
5. 执行 CMake 构建并确认生成 `elf/hex/bin`。
