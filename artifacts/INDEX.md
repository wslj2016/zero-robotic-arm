# Artifact Registry and Traceability Matrix

- 规则来源：`.ai/artifact-management.md`
- 当前阶段：Phase 0 Engineering Governance Initialization
- 更新时间：2026-12-12
- 关联任务：TSK-0001

## Artifact Registry

| Artifact ID | Type | Origin | Path | Status | Parent | Child | Task | Evidence | Human Confirm |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| ADR-0001 | ADR | MIX | `docs/decisions/0001-adopt-ai-engineering-governance.md` | Accepted | - | TSK-0001 | TSK-0001 | 治理初始化决策 | 用户请求已确认 |
| ADR-0002 | ADR | MIX | `docs/decisions/0002-preserve-domain-layout-and-firmware-path.md` | Accepted | ADR-0001 | TSK-0001 | TSK-0001 | 现有路径与 IDE 兼容性 | 用户请求已确认 |

## Implementation References

现有源码不创建 Artifact ID，通过任务、Git commit 和路径追踪：

| 范围 | 路径 |
| --- | --- |
| STM32 firmware | `2. Software/robot` |
| Simulink / URDF | `3. Simulink` |
| Reinforcement learning | `5. Deep_LR` |
| Mechanical model | `1. Model` |

## Traceability

```text
用户初始化请求
      ↓
TSK-0001
      ↓
ADR-0001 / ADR-0002
      ↓
AGENTS.md + .ai/ + docs/ + scripts/
      ↓
Spec-0001（Draft）
```

## Rules

- `TSK-####` 是任务实例引用，不是 Artifact ID。
- 后续需求、设计、测试规格、证据和发布逐项登记。
- 原始输入与 AI 生成资料通过 Origin 字段区分。