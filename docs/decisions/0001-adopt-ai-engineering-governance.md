# ADR-0001: 采用 AI 工程治理骨架

- 状态：Accepted
- 日期：2026-12-12
- 关联任务：TSK-0001

## Context

用户要求参考 `SBF320_Dust_Monitor` 初始化当前机械臂仓库，加入个人 Agent 管理方式，以便后续持续开发。

## Decision

采用与参考项目同源的 Agent 入口、上下文加载顺序、任务生命周期、Artifact Registry、Review/Quality Gate、编码规则和检查脚本。

从参考项目复制通用治理能力，但不复制其客户需求、报价、传感器设计、源码、历史任务和业务状态。

## Consequences

- 新会话可以从 `AGENTS.md` 自动恢复工程上下文。
- 所有修改有任务记录和验证入口。
- 需要维护 `.ai/status.md`、`.ai/handoff.md`、`.ai/task-log.md` 和 Artifact 索引。
- 初始阶段固件构建与自动化测试存在已登记例外。