# AI Engineering Release Quality Gate

## 1. Purpose

本文件属于 Quality Gate Layer，定义 Release 判断标准与 Evidence Mapping。它承载 `G-001` ~ `G-006`，不承载编码规范、Review 流程或会话关闭步骤。

```text
AGENTS.md
↓
.ai/conventions.md
↓
AI_REVIEW_RULES.md
↓
AI_QUALITY_GATE.md
```

## 2. Gate Definition

Release 必须满足所有适用的 `G-xxx`。每个 Gate 包含 Rule ID、判断条件、Evidence 和 Validation 方式。

## 3. G-001 Build/Test Evidence

- Rule ID：`G-001`
- 判断条件：固件构建与测试报告存在且状态有效；未配置时必须有 EXC 登记
- Evidence：`build/last-build.json`、`build/last-test.json`
- Validation：`scripts/build.ps1` 生成报告，`scripts/ai-health-check.ps1` 读取状态

## 4. G-002 AI Health Check

- Rule ID：`G-002`
- 判断条件：exit code 为 0，failure 数量为 0
- Evidence：`scripts/ai-health-check.ps1` 输出
- Validation：warning 必须登记 Exception 或在当前任务中记录待处理原因

## 5. G-003 Documentation Integrity

- Rule ID：`G-003`
- 判断条件：治理索引、ADR、文档和引用完整有效
- Evidence：`.ai/governance-index.md`、`docs/decisions/README.md`、引用解析结果
- Validation：治理脚本扫描后无 P0/P1 引用断裂

## 6. G-004 Context Recoverability

- Rule ID：`G-004`
- 判断条件：context snapshot、status、handoff 可恢复当前现场
- Evidence：`.ai/context-snapshot.md`、`.ai/status.md`、`.ai/handoff.md`
- Validation：必需字段完整，状态内容与真实文件一致

## 7. G-005 Tooling and CI Evidence

- Rule ID：`G-005`
- 判断条件：scripts、build 入口和 CI workflow 可执行并产生证据
- Evidence：`scripts/`、`.github/workflows/ci.yml`、命令输出
- Validation：治理、健康和编码脚本可运行；固件构建入口可定位

## 8. G-006 Exception Handling

- Rule ID：`G-006`
- 判断条件：所有 Warning 必须登记 Exception，每个 Exception 包含 ID、Reason、Impact、Owner、Remove Condition
- Evidence：本文件 Exception 表
- Validation：health-check 输出的 Warning 能找到对应例外或任务记录
- Owner 固定为 `AI_QUALITY_GATE.md`

### Template Exceptions (Project-Specific)

| Exception ID | 内容 | Reason | Impact | Owner | Remove Condition |
| --- | --- | --- | --- | --- | --- |
| EXC-001 | 固件完整构建尚未完成 | CubeIDE 已进入真实交叉编译，但共享盘首次构建在本次时限内超时 | 暂无完整链接与产物证据 | `AI_QUALITY_GATE.md` | 在本地构建目录或更长超时下完成无烧录构建 |
| EXC-002 | 自动化测试目标未建立 | 当前仓库没有统一的主机侧测试入口和测试框架 | 无法自动生成功能测试证据 | `AI_QUALITY_GATE.md` | `scripts/build.ps1 -Target Test` 可执行测试并生成 passed/failed 报告 |
| EXC-003 | 测试证据缺失 | 自动测试目标尚未建立 | 当前只有治理与编码证据 | `AI_QUALITY_GATE.md` | EXC-002 关闭并生成有效测试报告 |

## 9. References

- `AGENTS.md`
- `.ai/conventions.md`
- `AI_REVIEW_RULES.md`
- `.ai/governance-index.md`
- `.ai/prompts/_checklist.md`