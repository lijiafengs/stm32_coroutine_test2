# VS Code 编译调试

用 VS Code 打开具体 APP 目录：

```text
SW/Projects/STM32F1_APP
SW/Projects/STM32F4_APP
```

## 环境

需要安装 VS Code、CMake、Ninja、GNU Arm Embedded Toolchain、SEGGER J-Link，以及 VS Code 扩展 CMake Tools 和 Eclipse CDT GDB Debug Adapter。

## 本机配置

按电脑实际路径调整：

```text
.vscode/settings.json
.vscode/cmake-tools-kits.json
.vscode/jlink_config.ps1
```

重点检查：

- `stm32.gccPath`
- `stm32.jlinkGdbServer`
- `ARM_GCC_BIN`
- `CMAKE_MAKE_PROGRAM`
- J-Link `Device`

常用设备名：F1 为 `STM32F103ZE`，F4 为 `STM32F407ZE`。

## 操作

- 首次打开工程：`F1 -> CMake: Select a Kit`，选择 `GNU Arm GCC`。
- 编译：`Ctrl+Shift+B` 或 `Tasks: Run Task -> Build Firmware (CMake + GCC)`。
- 下载：`Tasks: Run Task -> Download Firmware (J-Link)`。
- 调试：Run and Debug 中选择 `J-Link Debug (CDT GDB)` 后按 `F5`。
- 停止残留 GDB Server：`Tasks: Run Task -> Stop J-Link GDB Server`。

## 常见问题

- 找不到 `arm-none-eabi-gcc`：检查 `stm32.gccPath` 和 `ARM_GCC_BIN`。
- 找不到 Ninja：检查 `CMAKE_MAKE_PROGRAM` 或把 Ninja 加入 `PATH`。
- J-Link 找不到芯片：检查 `.vscode/jlink_config.ps1` 的 `Device`、`Interface`、`Speed`。
- 端口 2331 被占用：先停止残留 J-Link GDB Server。
- 调试器 arch 参数错误：继续使用当前 Eclipse CDT GDB Debug Adapter 配置，不切回 Microsoft `cppdbg`。
