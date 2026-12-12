# 系统架构

> 本文件描述稳定边界；改变边界时必须新增 ADR 并更新本文件。

# 1. 系统概述

ZERO 机械臂由机械本体、嵌入式控制、运动学仿真和强化学习训练四个主要部分组成：

```text
结构模型 / BOM
      ↓
STM32 固件 ── CAN ── 步进电机与限位开关
      ↑   ↑
  串口命令  MQTT / 网络
      ↑
手柄 / 上位机

URDF / Simulink ── 运动学与控制器验证
      ↓
MuJoCo + TD3 ── 强化学习训练与评估
```

# 2. 仓库边界

| 路径 | 职责 | 是否参与固件构建 |
| --- | --- | --- |
| `1. Model/` | SolidWorks、STEP、3MF、STL 和安装资料 | 否 |
| `2. Software/robot/` | STM32CubeIDE 固件工程 | 是 |
| `3. Simulink/` | URDF、MATLAB/Simulink 运动学与控制仿真 | 否 |
| `4. Other/` | 图片和辅助资料 | 否 |
| `5. Deep_LR/` | MuJoCo 环境、TD3 训练与模型 | 否 |
| `.ai/` | AI 上下文、任务、规则和 Prompt | 否 |
| `artifacts/` | Artifact Registry 与追溯 | 否 |
| `docs/` | 长期架构、决策与项目知识 | 否 |
| `scripts/` / `tools/` | 治理、构建入口和辅助工具 | 否 |
| `tests/` | 单元测试与 HIL 测试组织入口 | 视测试目标而定 |

# 3. 固件工程边界

固件根目录为 `2. Software/robot`。现有结构由 STM32CubeMX / CubeIDE 生成和维护：

| 目录 | 当前职责 |
| --- | --- |
| `Core/Inc` / `Core/Src` | 应用入口、板级初始化、机器人控制、运动学、命令、CAN、UART、MQTT 与 FreeRTOS |
| `Core/Startup` | STM32F407 启动文件 |
| `Drivers/CMSIS` | CMSIS 头文件与器件定义 |
| `Drivers/STM32F4xx_HAL_Driver` | STM32F4 HAL 驱动 |
| `Middlewares/Third_Party/FreeRTOS` | FreeRTOS 内核、CMSIS-RTOS v2 与 ARM_CM4F port |
| `robot.ioc` | CubeMX 外设与引脚配置源 |
| `STM32F407VETX_FLASH.ld` / `_RAM.ld` | GNU 链接脚本 |
| `.cproject` / `.project` / `.settings` | STM32CubeIDE 工程配置 |

核心应用文件的稳定职责：

- `robot.c`：机械臂主要控制逻辑
- `robot_kinematics.c`：运动学逆解
- `robot_cmd.c`：串口与网络命令分发
- `Emm_V5.c`：ZDT 电机 CAN 协议
- `esp8266_mqtt.c`：ESP8266 / MQTT 通信
- `freertos.c`：RTOS 初始化与任务入口
- `can.c` / `usart.c` / `gpio.c` / `dma.c`：片上外设初始化

# 4. 依赖规则

1. 固件源代码以开发者的人工实现为准；Codex 不创建或修改固件源码。
2. STM32CubeMX 生成的初始化代码和应用逻辑应保持可辨识边界；重新生成前必须 Review 可能被覆盖的区域。
3. 上层业务不应绕过现有通信抽象直接拼装底层协议帧。
4. 中断服务程序应保持短小，将耗时处理交给任务或缓冲机制。
5. 电机运动、复位和限位处理必须定义超时、失败和急停路径；具体实现由开发者完成。
6. 模型、仿真和训练代码可以独立演进，但接口变化应同步更新本文或对应设计文档。

# 5. 关键数据与命令流

```text
串口 / 手柄 / MQTT
        ↓
robot_cmd.c 命令解析
        ↓
robot.c 运动与状态逻辑
        ↓
robot_kinematics.c 逆运动学
        ↓
Emm_V5.c CAN 命令
        ↓
ZDT 步进电机
```

限位开关输入用于回零、硬复位和状态判断。现有 README 明确指出上电复位方向存在不确定性，后续设计必须解决该问题。

# 6. 上下文与验证边界

- Codex 开始任务前从 `AGENTS.md` 指定的顺序恢复上下文。
- 固件正式构建优先使用 STM32CubeIDE 或开发者确认的 GNU Arm Embedded 工具链。
- 未经用户明确要求，不运行烧录、电机动作或可能导致机械臂运动的命令。
- 仿真和训练可以在不连接硬件的情况下运行，但必须保护已有模型与日志。
- 重大架构变化记录在 `docs/decisions/`。

# 7. 相关决策

- `docs/decisions/0001-adopt-ai-engineering-governance.md`：采用继承的 AI 工程治理骨架。
- `docs/decisions/0002-preserve-domain-layout-and-firmware-path.md`：保留现有业务目录与固件工程位置。