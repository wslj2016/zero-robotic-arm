---
name: software-project-estimation
description: 软件项目规模、工作量、成本、工期与报价依据的估算方法，覆盖 WBS 分解、bottom-up、类比、复杂度、LOC、三点估算、风险调整与 Estimate→Actual 校准。用于报价、工作量/人月、WBS、工期、成本、报价依据类请求；不用于需求分析、架构设计、编码实现、代码 Review、测试或发布。
metadata:
  short-description: 可追溯的软件估算与报价依据
---

# Software Project Estimation

## 目的

把不完整的项目信息转换为可复核的估算：区间、依据、以及还需要确认什么。

估算的产物不是「一个数字」，而是一条 Estimate Evidence Chain（见第 4 节）。任何估算结果都必须能回答：

- 为什么是这个数字？依据是什么？
- 用的是哪种估算方法？
- 哪些是事实（Confirmed）、哪些是假设（Assumption）、哪些是未知（Unknown）？
- 如果假设发生变化，结果会变化多少？
- 置信度有多高，为什么不是更高？

## 职责边界

本 Skill 负责：规模估算、工作量估算、WBS 分解、人月估算、资源估算、工期估算、成本估算、风险调整、不确定性分析、报价依据、报价版本管理、Estimate → Actual 闭环。

不负责（交回项目现有流程）：需求分析、软件架构设计、代码实现、代码 Review、单元测试、集成测试、Release。这些任务本身不触发本 Skill，除非其产出被用作估算输入。

本 Skill 永不自行决定：最终报价、利润率、最终人员数量、对外承诺工期。这些只能由人工确认。

## 何时使用

调用信号（任一即可）：报价 / 报价依据 / 工作量估算 / 人月 / 工时 / WBS / 工期 / 排期 / 成本 / 预算 / 资源需求 / Firmware 工作量 / PC software 工作量 / Estimate / Estimation / Quotation / Effort / Cost / Schedule。

不要调用：代码实现、代码 Review、Bug Fix、需求详细分析、架构设计、单元测试、集成测试、发布。若这类任务只是为估算提供输入，则只把其结果当作 Evidence，不改变本 Skill 的输出范围。

## 不可协商的规则

1. 事实、假设、未知必须分列；不得把 Assumption 写成 Confirmed。
2. 信息不足时降低 Confidence 并扩大区间；不得用精确数字掩盖信息缺失。
3. Base Effort、Risk、Contingency 必须分列；禁止把 buffer 藏进 Base Effort。
4. 每个数字必须能回溯到 Evidence Chain（来源、假设、方法、计算）。
5. 不得把 LOC 直接换算成人月；不得用「编码工作量 × 人月单价 = 最终报价」。
6. 每个估算输出必须附带 Open Questions 与待确认假设。
7. 必须区分 Engineering Effort、Project Management Effort、Commercial Cost 三类成本。
8. 任何对外报价在人工确认前都是 Draft，不得表述为承诺。

## 工作流程

1. **界定范围**：明确估算对象（哪些 Phase、哪些交付物、明确不包含什么）、估算时点，以及资料状态（哪些 Confirmed、哪些 Missing）。
2. **定成熟度**：按 `references/methods.md` 的 Level 0–5 判断当前资料能支撑到哪一级；成熟度决定可用方法、区间宽度与 Confidence 上限。
3. **选方法**：默认 WBS + bottom-up；信息不足时用 analogy 或 complexity 起算；有历史数据时用 LOC 或类比校准；对高不确定项用 three-point；最后统一做 risk-adjusted。方法细节见 `references/methods.md`。
4. **建 WBS 与映射**：Project → Phase → Work Package → Task 逐级拆分；每个 Work Package 必须能指向来源（规格、需求、设计、历史项目或明确假设）。
5. **算 Base Effort**：自下而上汇总为 Base Effort，标出关键路径与最大不确定项。
6. **算区间**：对不确定项做三点估算，给出 Expected、Range、Confidence。
7. **加风险**：单独列出 Risk 与 Contingency，说明取值理由，不得混入 Base Effort。
8. **分类成本**：工作量按 Engineering / Project Management 分类；其他按 Commercial Cost 分类（硬件、License、设备、差旅、外协、风险金）。
9. **出报告**：按 `references/templates.md` 输出估算摘要、WBS、假设、风险、Open Questions、报价依据；数据字段按 `references/data-model.md` 记录。
10. **请求确认**：列出需要人工决定的事项（报价、利润率、人数、工期承诺），确认前保持 Draft。

## Estimate Evidence Chain

每个估算条目至少记录以下链：

```text
Estimate     估算值 + 单位 + 区间
  ↑
WBS          Phase / Work Package / Task
  ↑
Function     功能或交付物
  ↑
Source       来源证据：REQ-#### / SPEC-#### / 规格章节 / 历史项目 / 明确假设
  ↑
Assumption   编号 ASM-####，含确认状态
  ↑
Method       WBS / Bottom-up / Analogy / Complexity / LOC / Three-point
  ↑
Calculation  可复核的算式与系数
  ↑
Confidence   High / Medium / Low + 理由
```

结构示例（仅为格式示例，不代表任何真实项目数据）：

```text
Firmware Communication
  → RS485 Communication
  → Protocol implementation
  → Source: specification section 3.2（待确认）
  → Assumption: 协议固定，无自定义扩展
  → Method: Bottom-up
  → Calculation: 0.3 + 0.2 + 0.2 = 0.7 MM
  → Confidence: Medium
```

## 不确定性与置信度

数据状态：`Confirmed` / `Assumption` / `TBD` / `Unknown` / `Risk`。

```text
Confirmed  有明确出处且已确认（规格、已评审需求、已签字决策）
Assumption 有依据但未确认；必须编号，且可被推翻
TBD        已知需要、但尚未提供的信息
Unknown    连「需要什么信息」都还不清楚的部分
Risk       已识别的不确定性，带概率与影响
```

置信度按「短板」原则判定（以最弱项为准）：

| Confidence | 数据基础 | 典型区间 |
| --- | --- | --- |
| High | 需求或设计基线已确认，方法一致，有可校准的历史数据 | 窄（约 ±10–20%） |
| Medium | 主要信息已给出但存在假设，有少量 TBD | 中（约 ±20–40%） |
| Low | 资料不足，依赖类比或经验，存在 Unknown | 宽（≥ ±40%），或只给量级 |

原则：信息不足时降低 Confidence，而不是人为制造精确数字。

## 与工程其他部分的关系

- 输入通常来自项目的 Artifact Registry：`REQ-####`、`SPEC-####`、`DES-####`；估算任务本身按 `TSK-####` 登记。
- 估算记录使用本 Skill 的本地编号（`EST-####`、`QUO-####`、`ACT-####` 等，见 `references/data-model.md`）。
- 本 Skill 不新增治理规则 ID、不修改 `.ai/governance-index.md`、不新增 Artifact 类型；如需改变工程结构或治理规则，先提出建议并由人工确认（必要时按项目 ADR 流程记录）。
- 不新建 `quotation/`、`estimation/`、`cost/`、`wbs/` 等顶层目录；输出位置沿用项目现有机制，并由项目 Owner 确认。
- 事实与引用遵循 `.ai/conventions.md`；结论遵循 EXE-001，必须基于真实资料与真实命令输出。

## 输出要求

每次估算至少交付：估算摘要（含区间与 Confidence）、WBS 表、假设清单、风险清单、Open Questions 清单、报价依据（成本分类）。模板见 `references/templates.md`。

## 参考资料

- `references/methods.md`：七类估算方法、成熟度 Level 0–5、生产率校准与常见陷阱。
- `references/data-model.md`：估算对象、字段、ID 与版本管理、Estimate → Actual。
- `references/templates.md`：输出模板、登记表模板与结构示例。
