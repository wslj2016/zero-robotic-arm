# Project

- 项目名称: zero-robotic-arm
- 当前版本: 0.1.0

# Environment

- 开发环境: c-cpp-embedded
- 工具链: STM32CubeIDE + GNU Arm Embedded

# Git Status

- Branch: develop
- Commit: 03994b7
- Last Update: 2026-12-27 11:04:43

# Current Milestone

Phase 0 工程治理初始化已完成。本地以 `zero-robotic-arm_github` 为唯一管理路径，`zero-robotic-arm` 仅作参考；Agent 入口、上下文、任务生命周期、Artifact Registry、Review/Quality Gate、编码检查、Spec、ADR 和检查脚本已建立；现有机械臂源码保持原位置，未修改。

# Completed Tasks

- 已参考 `SBF320_Dust_Monitor` 同步通用工程管理骨架。; - 已建立 `AGENTS.md` 与 Human-Implemented Firmware Rule。; - 已建立项目元数据、上下文、架构、术语、开发环境和工程质量状态。; - 已建立 ADR-0001、ADR-0002、Spec-0001 Draft 和 Artifact Registry。; - 治理检查实际结果：6 PASS / 0 FAIL。

# Current Tasks

无。

# Blocked Issues

- 固件 headless 构建已成功进入真实编译，但在 VMware 共享盘上首次编译超时，用户要求优先同步，本次未继续等待到链接完成。; - 主机侧自动化测试框架尚未建立。; - 未经明确授权，不执行固件烧录或电机动作。

# Recent Changes

| 2026-12-12 | Codex | TSK-0001 工程治理初始化 | AGENTS、.ai、config、docs、spec、artifacts、scripts、tools、tests | ADR-0001、ADR-0002、Spec-0001 | 已完成管理骨架；治理 6 PASS，治理文本编码 67 PASS；固件源码未修改 | || | 2026-12-27 | Codex | TSK-0002 AI 规则与 agent 同步 | .ai/profiles、.ai/skills | - | 补齐 3 个语言 profile 与估算 skill（含 agent 定义）；health-check 0 FAIL，governance 6 PASS |

# Important Decisions

0001 | 采用 AI 工程治理骨架 | Accepted | 2026-12-12 |; 0002 | 保留现有领域目录与固件工程路径 | Accepted | 2026-12-12 |

# Files Changed Recently

 M .ai/handoff.md;  M .ai/status.md;  M .ai/task-log.md; ?? .ai/profiles/csharp-tool.md; ?? .ai/profiles/labview-ate.md; ?? .ai/profiles/python-automation.md; ?? .ai/skills/; ?? .ai/tasks/TSK-0002.md

# Next Actions

1. 后续只管理 `zero-robotic-arm_github` 这一个本地路径。; 2. 在独立任务中完成一次无烧录的完整固件构建验证。; 3. 建立主机侧单元测试入口，再逐步补充 HIL。; 4. 将下一个具体机械臂改进转为 Approved Spec。

# AI Instructions

- Read AGENTS.md first, then this snapshot and .ai/status.md.
- Keep long-term design details in docs/, not here.
- Refresh this file with scripts/ai-context-update.ps1 at session end.
- Follow .ai/prompts/_checklist.md when closing a session.