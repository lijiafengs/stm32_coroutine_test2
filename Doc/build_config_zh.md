# 构建配置

两个 APP 都使用 CMake + GNU Arm GCC，每个 APP 独立输出到自己的 `build/` 目录。

## 命令行

```powershell
$project = "SW/Projects/STM32F4_APP"   # 或 SW/Projects/STM32F1_APP

cmake -S $project -B "$project/build" -G Ninja `
  -DCMAKE_TOOLCHAIN_FILE="$project/toolchain.cmake" `
  -DARM_GCC_BIN="C:/SysGCC/arm-eabi/bin"

cmake --build "$project/build" --target firmware --parallel
```

Ninja 不在 `PATH` 中时追加：

```powershell
-DCMAKE_MAKE_PROGRAM="C:/path/to/ninja.exe"
```

## filelist.cmake

`filelist.cmake` 只维护工程差异：

- `LINKER_SCRIPT`
- `FIRMWARE_SOURCES`
- `FIRMWARE_INCLUDE_DIRS`
- `FIRMWARE_DEFINES`
- `configure_firmware_dependencies(target_name)`

当前是 Core-only 构建，`configure_firmware_dependencies()` 不接入外部库，源文件只从 `SW/Core` 和对应 `main/` 目录选择。

## 检查点

- 工具链路径指向本机 `arm-none-eabi-*` 所在 `bin` 目录。
- `CMAKE_TOOLCHAIN_FILE`、`LINKER_SCRIPT` 都指向当前 APP 内文件。
- 芯片宏正确：F1 为 `STM32F103xE`，F4 为 `STM32F407xx`。
- CPU flags 与芯片匹配：F1 为 Cortex-M3，F4 为 Cortex-M4F。
- `filelist.cmake` 只引用当前工程中实际存在的目录。
- 构建输出 `firmware.elf/.hex/.bin/.map`。
