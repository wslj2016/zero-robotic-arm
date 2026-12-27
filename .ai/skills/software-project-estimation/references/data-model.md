# Estimation Data Model

本文件定义 `software-project-estimation` 的轻量数据模型。只在需要落盘或复核估算记录时阅读。

## 1. 存储形态

- Markdown：人读、评审、评审意见（主格式）。
- YAML：结构化记录，便于机器读取与 diff。
- CSV：WBS 与成本横向比较（可选）。

禁止：SQLite、数据库、服务端组件。估算数据必须可 diff、可评审、可版本化，且不引入新的运维负担。

单一事实来源：同一数字只在其记录对象中定义一次；报告与报价单引用，不复制。

## 2. ID 命名空间

| 前缀 | 对象 | 示例 |
| --- | --- | --- |
| `EST-####` | Estimate 版本记录 | EST-0001 |
| `WBS-#` / `WBS-#.#` | 工作包 | WBS-3.2 |
| `ASM-####` | Assumption | ASM-0004 |
| `RSK-####` | Risk | RSK-0002 |
| `OQ-####` | Open Question | OQ-0007 |
| `RES-####` | Resource | RES-0001 |
| `SCH-####` | Schedule 里程碑 | SCH-0003 |
| `CST-####` | Cost 条目 | CST-0011 |
| `QUO-####` | Quotation 版本 | QUO-0002 |
| `ACT-####` | Actual 记录 | ACT-0001 |
| `VAR-####` | Variance 记录 | VAR-0001 |

外部引用沿用项目既有编号：`REQ-####`、`SPEC-####`、`DES-####`、`TST-####`、`EVID-####`、`REL-####`、`ADR-####`（Artifact 与决策）与 `TSK-####`（任务实例）。

说明：以上编号属于本 Skill 的记录命名，不进入 `.ai/governance-index.md`，不新增治理规则 ID，不新增 Artifact 类型。

## 3. 对象与字段

### Project

| 字段 | 说明 |
| --- | --- |
| Project ID / Name | 与 `config/project.yaml` 的 `name` 一致 |
| Estimation Level | 当前成熟度 Level 0–5 |
| Estimation Point | 估算时点（资料截止到哪一天/哪个版本） |
| Units | 工作量单位、货币单位 |
| Owner | 估算责任人（人，不是 AI） |
| Status | Draft / Reviewed / Confirmed |

### Scope

| 字段 | 说明 |
| --- | --- |
| In Scope | 包含的 Phase、交付物、站点/设备数量 |
| Out of Scope | 明确排除项 |
| Boundary Conditions | 生效前提（如「按现有规格，不含变更」） |
| Source | 范围依据（REQ/SPEC 编号或客户文件） |

### WBS

| 字段 | 说明 |
| --- | --- |
| WBS ID / Parent | 层级编号 |
| Name / Deliverable | 工作包名称与交付物 |
| Source | 来源引用（REQ/SPEC/DES/历史项目/假设） |
| Data Status | Confirmed / Assumption / TBD / Unknown |
| Base Effort / Unit | 该工作包基础工作量 |
| Discipline | 责任专业（Firmware / PC Software / Test / Documentation 等） |
| Confidence | High / Medium / Low |

### Estimate

| 字段 | 说明 |
| --- | --- |
| EST ID / Version | 估算记录与版本 |
| Scope Ref | 对应 Scope |
| WBS Refs | 覆盖的工作包 |
| Method(s) | 使用的方法组合 |
| Base Effort | 汇总基础工作量 |
| Expected / Range | 期望值与区间（Low–High） |
| Contingency | 风险准备金（单独列出） |
| Confidence | High / Medium / Low + 理由 |
| Basis | 计算说明（可复核的算式与系数） |
| Human Confirm | 待确认 / 已确认（人 + 日期） |
| Status | Draft / Reviewed / Confirmed / Superseded |

### Assumption

| 字段 | 说明 |
| --- | --- |
| ASM ID | 假设编号 |
| Statement | 假设内容 |
| Affects | 影响的工作包或估算 |
| Status | Confirmed / Assumption / TBD / Unknown |
| If Wrong | 假设不成立时的影响（工作量或范围） |
| Owner / Needed By | 谁确认、何时必须确认 |

### Risk

| 字段 | 说明 |
| --- | --- |
| RSK ID | 风险编号 |
| Description | 风险描述 |
| Probability / Impact | 概率与影响 |
| Response | 应对方式（规避/缓解/接受/转移） |
| Contingency | 对应准备金或工作量 |
| Owner | 责任人 |

### Resource

| 字段 | 说明 |
| --- | --- |
| RES ID | 资源条目 |
| Role / Skill | 角色与技能要求 |
| Count / Duration | 人数（FTE）与持续时间 |
| Source | 内部 / 客户提供 / 外协 |
| Assumption Ref | 依赖的假设 |

### Schedule

| 字段 | 说明 |
| --- | --- |
| SCH ID | 里程碑编号 |
| Milestone | 里程碑内容 |
| Dependency | 前置依赖 |
| Duration | 工期与日历口径（工作日 / 自然日） |
| Assumption Ref | 依赖的假设（如资料提供时间、客户评审周期） |

### Cost

| 字段 | 说明 |
| --- | --- |
| CST ID | 成本条目 |
| Category | Engineering / Project Management / Hardware / Software License / Equipment / Travel / External / Risk-Contingency |
| Basis | 计算依据（工作量 × 费率，或单价 × 数量） |
| Amount / Currency | 金额与币种 |
| Note | 说明与来源 |

### Quotation

| 字段 | 说明 |
| --- | --- |
| QUO ID / Version | 报价版本 |
| EST Version Ref | 引用的估算版本（必须明确） |
| Price Basis | 价格构成说明（引用 CST 条目） |
| Margin | **仅由人工确认**，AI 不得填写决策值 |
| Exclusions | 排除项与前提条件 |
| Validity | 有效期 |
| Status / Human Confirm | Draft → Confirmed（人 + 日期） |

### Actual / Variance

| 字段 | 说明 |
| --- | --- |
| ACT ID | 实际发生记录（人月、成本、日历工期） |
| Data Source | 实际数据来源（工时系统、结算、发票） |
| VAR ID / Estimated Ref / Actual Ref | 差异记录与引用 |
| Variance | 绝对差与百分比 |
| Reason Category | 需求变更 / 集成复杂度 / 工具链 / 人员 / 验证要求 / 方法误差 / 外部因素 |
| Calibration Action | 对后续估算的校准动作 |

## 4. 版本与服务规则

- `EST` 一经对外发布即不可修改；变更必须生成新版本并记录变更原因。
- `QUO` 必须引用确定的 `EST` 版本；引用模糊版本视为无效报价。
- 版本记录字段：版本号、日期、变更内容、原因、影响（±MM / ±金额）、触发条件（需求变更、假设失效）。
- 状态流转：`Draft → Reviewed → Confirmed → Superseded`。
- 未确认（Human Confirm = 待确认）的估算不得作为对外承诺依据。

## 5. 数据状态标注

- 每个关键字段应带数据状态：`Confirmed` / `Assumption` / `TBD` / `Unknown` / `Risk`。
- `Confirmed` 必须有可核对的出处；无出处的数字只能是 `Assumption`。
- `TBD` 与 `Unknown` 必须进入 Open Questions 清单。

## 6. YAML 结构示例

以下仅为结构示例，字段与数值不代表任何真实项目：

```yaml
estimate:
  id: EST-0001
  version: 0.1
  level: 2
  units: { effort: MM, currency: TBD }
  scope:
    in_scope: [ "<Phase 列表>" ]
    out_of_scope: [ "<明确排除项>" ]
    boundary: "<生效前提>"
  base_effort: 0.0
  expected: 0.0
  range: { low: 0.0, high: 0.0 }
  contingency: 0.0
  confidence: Low
  basis: "<可复核的算式与系数>"
  human_confirm: 待确认
wbs:
  - id: WBS-1.1
    name: "<工作包>"
    source: "<REQ/SPEC/假设引用>"
    data_status: Assumption
    base_effort: 0.0
assumptions:
  - id: ASM-0001
    statement: "<假设内容>"
    affects: [ WBS-1.1 ]
    if_wrong: "<影响>"
    needed_by: "<日期或阶段>"
open_questions:
  - id: OQ-0001
    question: "<需要客户/项目方确认的问题>"
    affected_wbs: [ WBS-1.1 ]
    impact: "<对估算的影响>"
    priority: High
    required_by: "<阶段或日期>"
```

## 7. 最小可用集合

时间或信息有限时，至少维护：Scope、WBS（含 Base Effort）、Estimate（含区间与 Confidence）、Assumption、Open Question、Cost 分类。

其余对象（Resource、Schedule、Actual、Variance 等）在需要时再启用：宁可少而真实，不要为了完整性制造虚假精度。
