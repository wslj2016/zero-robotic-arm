# ADR-0002: 保留现有领域目录与固件工程路径

- 状态：Accepted
- 日期：2026-12-12
- 关联任务：TSK-0001

## Context

当前仓库已包含可用的模型、STM32CubeIDE 固件、Simulink 和强化学习工程，且文件依赖原有相对路径。参考模板使用 `src/01.firmware`，但直接迁移会改变 CubeIDE、资源引用和开发者习惯。

## Decision

- 保留 `1. Model`、`2. Software`、`3. Simulink`、`4. Other`、`5. Deep_LR` 的现有目录。
- 固件唯一源码基线保持为 `2. Software/robot`。
- 新治理目录独立位于顶层 `.ai/`、`artifacts/`、`docs/`、`spec/`、`scripts/`、`tests/` 和 `tools/`。
- 固件工程路径登记到 `config/project.yaml`。
- 未来若迁移到四层源码目录，必须单独评审并新增 ADR，不得在治理初始化中顺带迁移。

## Consequences

- 保留现有 IDE 和工具链可用性，减少初始化风险。
- 工程脚本需要认识带空格的固件路径。
- 资产路径与参考模板不同，但治理规则与任务语义保持一致。