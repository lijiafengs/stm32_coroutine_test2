# 代码风格

适用范围：`SW/Core` 和 `SW/Projects/*/main`。`SW/EmbeddedBSPs` 保持 ST 原始风格，不做批量格式化。

## 规则

- 缩进 4 个空格，不使用 tab。
- 花括号使用 Allman 风格。
- 类型名、函数名使用 PascalCase。
- 成员变量使用 `m_` 前缀。
- 全局变量使用 `g_` 前缀。
- 枚举值使用 `e` 前缀，例如 `eOk`。
- `main`、HAL 回调、中断入口和标准接口名保持原命名。

## 注释

公共头文件、模块入口、复杂状态机和硬件假设需要注释。简单 getter/setter 和显而易见的赋值不写机械注释。

## C/C++ 边界

- C++ 调用 C 头文件时使用 `extern "C"`。
- C 接口提供给 C++ 调用时，在 C++ 侧声明 `extern "C"`。
- 中断入口和 HAL hook 保持 C 链接名，例如 `extern "C" void SysTick_Handler(void)`。

## 依赖边界

应用逻辑优先放在 `SW/Core`。芯片差异放在对应 APP 的 `main/`、`linker/` 和 `filelist.cmake`。后续引入第三方库时，不批量改源码格式，只在工程清单中显式接入需要的文件。
