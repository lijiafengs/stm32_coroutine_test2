# App 偏移地址

当前 F1/F4 APP 默认从 `0x08000000` 运行。后续接入 Bootloader/IAP，并要求 App 从 `0x0800C000` 启动时，需要同步以下配置。

## 示例分区

```text
0x08000000 - 0x0800BFFF  Bootloader / IAP，48K
0x0800C000 - 0x0807FFFF  Application，464K
```

按实际芯片 Flash 容量重新计算长度。

## 必改项

- 链接脚本：`FLASH ORIGIN` 改为 `0x0800C000`，`LENGTH` 扣除 Bootloader 占用空间。
- 向量表：启动后设置 `SCB->VTOR = 0x0800C000`，或通过 `USER_VECT_TAB_ADDRESS`、`VECT_TAB_OFFSET` 实现。
- `.bin` 下载：显式指定地址 `0x0800C000`。
- Bootloader 跳转：关闭中断和 SysTick，设置 MSP，跳转 App ResetHandler。
- 调试配置：加载地址与链接脚本保持一致。

这些地址不一致时，常见现象是下载成功但无法运行、进入中断后 HardFault、Bootloader 跳转失败。
