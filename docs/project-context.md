# Project Context

> 本文件记录长期稳定事实；一次性任务状态见 `.ai/status.md` 和 `.ai/handoff.md`。

| 字段 | 内容 |
| --- | --- |
| 项目名称 | `zero-robotic-arm`（零一造物 ZERO 机械臂） |
| 项目类型 | 桌面级开源机械臂：结构、嵌入式控制、仿真与强化学习 |
| 版本 | 0.1.0（以 `config/project.yaml` 为准） |
| 当前阶段 | 工程治理初始化完成，原有机械臂实现已存在 |

# Project Goal

- 打造高性价比、可学习、可复现的桌面级机械臂。
- 串联结构设计、运动学、PID、通信、仿真、深度强化学习与大模型接入等机器人技术。
- 当前可确认的成功标准来自已有功能和 README 描述；更正式的验收指标仍待形成 Approved Spec。

# Background

该仓库是零一造物 ZERO 机械臂的开源工程，包含 SolidWorks / STEP 结构模型、STM32 固件、MATLAB/Simulink 运动学仿真、BOM，以及基于 MuJoCo 和 Stable-Baselines3 的 TD3 训练环境。

# Scope

## 已包含

- 机械臂本体、减速器、夹具、限位开关等结构模型与安装资料
- STM32F407 + STM32CubeMX/CubeIDE 固件工程
- FreeRTOS 任务、CAN 步进电机控制、串口命令和 MQTT 通信代码
- PID 控制和运动学逆解实现
- URDF / Simulink 运动学与控制仿真
- MuJoCo 环境、TD3 训练代码和本地模型
- 物料清单 `BOM.xlsx`

## 当前不包含或未确认

- 正式产品级精度、寿命、安全与合规验收指标
- 完整自动化单元测试框架
- 可重复的一键固件构建与 CI 烧录证据
- 云端服务、模型训练数据和部署基础设施的明确边界

# Technology Stack

| 层次 | 技术 |
| --- | --- |
| MCU / RTOS | STM32F407VET6、FreeRTOS |
| 固件开发 | STM32CubeMX、STM32CubeIDE、GNU Arm Embedded |
| 电机与通信 | ZDT 步进电机、CAN、UART、ESP8266 MQTT |
| 结构 | SolidWorks 2022、STEP、3MF、STL |
| 仿真 | MATLAB R2023a、Simulink、URDF |
| 强化学习 | Python、MuJoCo、Stable-Baselines3、TD3 |
| 工程协作 | Codex Agent、PowerShell 治理脚本、Git |

# Existing Functional Capabilities

根据仓库 README，当前已列出的能力包括：

- 机械臂结构设计
- 机器人运动学逆解
- PID 控制
- 串口控制
- 手柄控制
- 数据收集及强化学习

规划或尚未完成的能力包括：

- WEB 可视化平台
- 语音识别
- 语音合成
- 大模型接入

# Important Constraints

- 固件源代码必须由开发者本人编写和修改，见 `AGENTS.md`。
- 现有 STM32CubeIDE 工程是唯一固件源码基线，初始治理阶段不迁移或重写源码。
- 结构、仿真和训练文件体积较大，构建/生成缓存应与持久模型、代码和文档分开处理。
- 硬件控制逻辑的修改必须说明安全边界、失败模式和验证方法。

# Known Engineering Gaps

- 行星减速器存在旷量，负载场景下会晃动。
- 上电复位运动方向依赖限位开关，当前复位过程存在不确定性。
- 电路板与电路裸露。
- 部分 3D 打印连接件在负载下刚性不足。
- 固件工程尚未接入统一的可复现构建与主机侧测试流程。

# External Dependencies

| 依赖 | 用途 | 版本或约束 |
| --- | --- | --- |
| STM32CubeIDE | 固件构建、调试、下载 | 以本机安装版本为准 |
| STM32CubeMX | `.ioc` 外设配置 | 以当前工程文件为准 |
| GNU Arm Embedded | 交叉编译 | 需与本机 CubeIDE 工具链匹配 |
| MATLAB / Simulink | 运动学与控制仿真 | README 记录为 R2023a |
| Python / MuJoCo / Stable-Baselines3 | 强化学习 | 待建立 `requirements` 或环境锁文件 |
| Git / GitHub | 版本控制与远端协作 | `origin/develop` |

# Source of Truth

- 构建与环境元数据：`config/project.yaml`
- 当前状态：`.ai/status.md`
- 架构边界：`docs/architecture.md`
- 决策：`docs/decisions/`
- Artifact 追溯：`artifacts/INDEX.md`
- 固件工程：`2. Software/robot`