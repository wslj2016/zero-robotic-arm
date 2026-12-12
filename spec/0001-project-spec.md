# Spec-0001: ZERO 机械臂工程基线

- 状态：Draft
- 作者：待填写
- 日期：2026-12-12

## 背景

仓库已经包含结构模型、STM32 固件、Simulink 仿真和 TD3 强化学习代码。需要形成可评审的工程基线，明确当前能力、验证方式和后续开发的边界。

## 需求

- 保留现有模型、固件、仿真和训练代码的路径与可编辑性。
- AI 协作遵循 `AGENTS.md` 的上下文加载和 Human-Implemented Firmware Rule。
- 工程状态、任务、决策和 Artifact 可追溯。
- 固件构建、主机测试和 HIL 测试入口可逐步建立。

## 验收标准

- [ ] `scripts/governance-check.ps1` 无 P0/P1 失败。
- [ ] `scripts/ai-health-check.ps1` 无 FAIL。
- [ ] 工程管理文本文件满足 UTF-8 without BOM 与 LF。
- [ ] 固件工程可在 STM32CubeIDE 或明确记录的命令行工具链下构建。
- [ ] 后续功能 Spec 具有可验证验收标准。

## 范围

- 包含：工程治理、上下文、构建与测试入口、架构和任务追踪。
- 不包含：本次不修改固件源码，不执行烧录或电机动作，不重写已有算法。

## 依赖与风险

- 依赖：STM32CubeIDE / GNU Arm Embedded、Windows PowerShell、现有 Git 工作区。
- 风险：共享目录性能和 UNC 路径可能影响脚本与 IDE 行为。