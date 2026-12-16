# FPGA Learning & Projects

个人 FPGA 学习与工程代码仓库，记录基于 Vivado / Verilog 的实验、通用模块和笔记。

- **开发工具**：AMD / Xilinx Vivado 2023.2
- **常用器件**：`xc7a100tfgg484-2`

## 目录结构

```text
FPGA/
├── README.md        # 仓库总览与项目索引
├── .gitignore       # 自动过滤 Vivado 编译缓存与大体积生成文件
├── common/          # 可复用通用 Verilog 模块（时钟复位、按键消抖、UART、FIFO 等）
├── docs/            # 学习笔记、板卡引脚表与参考资料
└── projects/        # 按编号分区的独立 Vivado 工程
```

## 项目列表

| 编号 | 目录 | 说明 |
| :--- | :--- | :--- |
| 01 | `projects/01_led_blink` | LED 闪烁实验（`led_blink.xpr`，含 `clk_wiz_0` 时钟 IP） |

## 日常使用约定

1. **新建 Vivado 工程**：创建路径直接选择 `D:\FPGA\projects\`，按 `02_xxx`、`03_xxx` 顺序命名。
2. **Git 同步**：`.gitignore` 已自动排除 `.runs/`、`.cache/`、`.sim/`、`.gen/`、`.dcp`、`.bit` 等大体积编译产物，只跟踪源码（`.v` / `.sv`）、约束（`.xdc`）、IP 配置（`.xci`）、工程文件（`.xpr`）和文档。
3. **跨机恢复**：在其他电脑克隆后，用 Vivado 打开 `.xpr` 并重新生成 IP Output Products 即可继续综合与实现。
