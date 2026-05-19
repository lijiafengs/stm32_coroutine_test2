# stm32_coroutine_test2

STM32 裸机协程示例工程，当前只保留两个 APP：

| 工程 | 芯片 | 说明 |
| --- | --- | --- |
| `SW/Projects/STM32F1_APP` | STM32F103xE | F1 裸机应用 |
| `SW/Projects/STM32F4_APP` | STM32F407ZE | F4 裸机应用 |

两者共用 `SW/Core` 中的应用软件代码；芯片相关入口、HAL 配置、启动文件和链接脚本放在各自 APP 目录。

## 目录

```text
Doc/                  文档
SW/Core/              应用软件代码
SW/EmbeddedBSPs/      STM32 HAL/CMSIS
SW/Projects/          F1/F4 APP 工程
```

## 编译

```powershell
$project = "SW/Projects/STM32F4_APP"   # 或 SW/Projects/STM32F1_APP

cmake -S $project -B "$project/build" -G Ninja `
  -DCMAKE_TOOLCHAIN_FILE="$project/toolchain.cmake" `
  -DARM_GCC_BIN="C:/SysGCC/arm-eabi/bin"

cmake --build "$project/build" --target firmware --parallel
```

产物在 `<Project>/build/`：`firmware.elf`、`firmware.hex`、`firmware.bin`、`firmware.map`。

## 文档

- [工程总览](Doc/project_brief_zh.md)
- [构建配置](Doc/build_config_zh.md)
- [VS Code 编译调试](Doc/vscode_build_debug_zh.md)
- [代码风格](Doc/coding_style_zh.md)
- [App 偏移地址](Doc/flash_download_start_0x0800c000_zh.md)
