# AI Engineering Conventions

## 1. Purpose

本文件属于 Convention Layer，承载工程约定、开发规范、Definition of Done 条件与 AI Execution Rules 细则。

规则来源关系：

```text
AGENTS.md
    ↓
conventions.md
    ↓
AI_REVIEW_RULES.md
    ↓
AI_QUALITY_GATE.md
```

规则归属：`META-001`、`DOD-001`、`EXE-001` 的本体细则由本文件承载；Review、Quality Gate 与 Session Closing 由各自 Owner 文件承载。

## 2. META-001 元数据维护流程

- `config/project.yaml` 是项目元数据唯一来源。
- `AGENTS.md` 与 `.ai/status.md` 不复制版本和 profile 作为独立来源。
- 禁止直接手工修改生成文件，例如 `.ai/context-snapshot.md`、`build/last-build.json`、`build/last-test.json`。
- 修改元数据后执行 `scripts/ai-context-update.ps1` 刷新快照。

## 3. 目录与模块约定

- 保留仓库已有的业务目录：`1. Model`、`2. Software`、`3. Simulink`、`4. Other`、`5. Deep_LR`。
- 固件工程唯一基线为 `2. Software/robot`，路径同时登记在 `config/project.yaml`。
- `tests/` 组织主机侧测试和 HIL 测试，不复制固件源码。
- `docs/` 只放长期知识；一次性任务状态归 `.ai/`。
- `artifacts/` 是 Artifact Registry 与 Traceability 入口，规则唯一来源为 `.ai/artifact-management.md`。
- 新模块或跨目录边界必须先登记到 `docs/architecture.md`。
- 模型、仿真和训练产物应与代码、长期状态分离，避免把生成缓存作为设计边界。

## 4. Firmware Rule

Firmware 源代码必须由开发者本人创建和修改，详细硬约束见 `AGENTS.md` 的 Human-Implemented Firmware Rule。Codex 不创建、生成或修改 `.c`、`.h`、`.cpp`、`.hpp`、`.s`、`.S` 及开发者维护的链接脚本内容。

## 5. 命名规范

- C/C++ 文件使用 `snake_case`，类型使用 `PascalCase`，函数使用小写 `snake_case`。
- Python 文件和变量使用 `snake_case`。
- 新任务使用 `TSK-####`，任务记录位于 `.ai/tasks/`。
- Artifact 使用 `<TYPE>-####`，规则见 `.ai/artifact-management.md`。
- 设计文档采用 `NNN_<topic>.md` 或当前目录既有命名，同一批新增文档保持顺序一致。

## 6. 错误处理与安全

- 所有对外接口必须有明确失败语义。
- 硬件操作必须区分驱动错误、通信错误和业务状态错误。
- 电机运动、回零、限位和网络命令必须有超时、失败和停止路径。
- 未经用户明确授权，不运行烧录、电机动作或可能导致机械位移的命令。

## 7. 测试规范

- 每个新功能至少有一个可验证测试或明确的人工验收步骤。
- 硬件相关逻辑优先提供可替换接口或模拟模式。
- 构建/测试结果写入 `build/last-build.json`、`build/last-test.json`。
- HIL 测试必须标记硬件前置条件和安全恢复步骤。

## 8. DOD-001 Definition of Done

任务完成必须同时满足：

- Spec 验收标准通过，或明确记录例外。
- 测试满足本文件测试规范。
- 模块边界变化时 `docs/architecture.md` 已更新。
- 重大设计有对应 ADR。
- `.ai/status.md`、`.ai/task-log.md`、`.ai/handoff.md` 和当前 Task Instance Record 已同步。
- 适用 Quality Gate 证据满足，或 Exception 已登记。

## 9. 提交规范

- 单次提交只做一件事。
- 提交信息：`<type>(<scope>): <summary>`，type 使用 feat/fix/docs/test/refactor/chore。
- 不提交临时日志、Office 锁文件、Simulink 缓存或无来源的构建产物。

## 10. EXE-001 AI Execution Rules

1. 所有命令执行必须获得真实返回结果。
2. 禁止根据计划或预期结果声称完成。
3. 修改文件后必须输出修改列表。
4. 测试完成必须提供测试结果。
5. 发布判断必须基于实际检查结果。