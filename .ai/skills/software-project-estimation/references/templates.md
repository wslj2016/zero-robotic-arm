# Estimation Output Templates

本文件提供 `software-project-estimation` 的输出模板。按任务需要选用，不必全部填写。

## 1. 估算摘要

```text
估算对象:      <范围一句话>
成熟度:        Level <0-5>（理由: <资料状态>）
方法:          <WBS / Bottom-up / Analogy / Complexity / LOC / Three-point>
Base Effort:   <数值> MM（＝ <构成说明>）
风险准备金:    <数值> MM（理由: <…>）
期望值:        <数值> MM
区间:          <Low> – <High> MM（口径: <±σ 或 ±2σ 或类比区间>）
置信度:        High / Medium / Low（理由: <…>）
主要假设:      ASM-####, ASM-####
主要风险:      RSK-####, RSK-####
待确认事项:    OQ-####, OQ-####
状态:          Draft（未经人工确认，不得对外）
```

## 2. WBS 表

| WBS ID | Phase | 工作包 | 交付物 | 来源 | 数据状态 | Base Effort | 单位 | Confidence |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| WBS-1.1 | <阶段> | <工作包> | <交付物> | <REQ/SPEC/假设> | Confirmed / Assumption | <数值> | MM | Medium |

## 3. Bottom-up 汇总表

| 工作包 | Engineering | Project Management | 小计 | 说明 |
| --- | --- | --- | --- | --- |
| WBS-1.1 | <数值> | <数值> | <数值> | <备注> |
| **合计** | | | **<Base Effort>** | 不含 risk / contingency |

## 4. 三点估算表

| 工作包 | O | M | P | E = (O+4M+P)/6 | σ = (P−O)/6 | 区间 | Confidence | 依据 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| WBS-1.1 | <数值> | <数值> | <数值> | <计算值> | <计算值> | E ± σ | Medium | <依据> |

## 5. 假设登记表

| ASM ID | 假设内容 | 影响工作包 | 状态 | 若不成立的影响 | 需谁确认 | 需何时确认 |
| --- | --- | --- | --- | --- | --- | --- |
| ASM-0001 | <内容> | WBS-1.1 | Assumption | <影响> | <人/角色> | <阶段/日期> |

## 6. 风险登记表

| RSK ID | 风险描述 | 概率 | 影响 | 应对方式 | 准备金 | 责任人 |
| --- | --- | --- | --- | --- | --- | --- |
| RSK-0001 | <描述> | H/M/L | <工作量或范围影响> | 规避/缓解/接受/转移 | <数值> MM | <人/角色> |

## 7. Open Questions 登记表

| OQ ID | Question | 影响 WBS | Impact | Priority | Required By |
| --- | --- | --- | --- | --- | --- |
| OQ-0001 | <需要确认的问题> | WBS-1.1 | <对估算的影响，含量级> | High/Medium/Low | <阶段/日期> |

编写要求：

- 每个 `TBD` / `Unknown` 至少对应一条 Open Question。
- Impact 必须写「对估算的影响」（例如 ±0.5 MM 或区间扩大），不能只写「有影响」。

## 8. 报价依据表（成本分类）

| CST ID | 类别 | 计算依据 | 金额 | 说明 |
| --- | --- | --- | --- | --- |
| CST-0001 | Engineering（需求/设计/编码/评审/测试/文档/Release） | <工作量 × 费率> | <金额> | <来源> |
| CST-0002 | Project Management（PM/会议/客户沟通/需求澄清/进度与质量） | <工作量 × 费率> | <金额> | <来源> |
| CST-0003 | Hardware / Software License / Equipment / Travel / External | <单价 × 数量> | <金额> | <来源> |
| CST-0004 | Risk / Contingency | <来自风险准备金> | <金额> | 单独披露 |

禁止输出「编码工作量 × 人月单价 = 最终报价」这类单因子报价。

## 9. 版本变更记录

| 版本 | 日期 | 变更内容 | 原因 | 影响（±MM / ±金额） | 触发条件 |
| --- | --- | --- | --- | --- | --- |
| EST-0001 v0.1 | <日期> | 初版 | 初次估算 | - | - |
| EST-0001 v0.2 | <日期> | <变更> | <需求变更/假设失效> | <影响> | <条件> |

## 10. Estimate → Actual 差异记录

| VAR ID | Estimated | Actual | Variance | 原因分类 | 原因说明 | 校准动作 |
| --- | --- | --- | --- | --- | --- | --- |
| VAR-0001 | 1.0 MM | 1.4 MM | +0.4 MM（+40%） | 集成复杂度 | <说明> | 更新集成类工作包生产率系数 |

## 11. 结构示例（仅示意格式，不是真实估算）

```text
Phase: <阶段>
  Work Package: <工作包>
    Task: <任务> → 依据: <Spec/REQ 引用或 Assumption>
      Bottom-up: 0.3 + 0.2 + 0.2 = 0.7 MM
      Confidence: Medium（需求已给出，协议实现细节未确认）
  Work Package 小计: 0.7 MM
  Risk: RSK-0002（协议存在未确认扩展）→ 准备金 0.1 MM
  Expected: 0.8 MM ；区间: 0.7 – 1.0 MM
  Open Question: OQ-0003（协议版本与扩展范围何时确认？）
```

## 12. 交付检查清单

输出前逐条确认：

- [ ] 范围与排除项已写明。
- [ ] 成熟度 Level 与理由已写明。
- [ ] 使用的估算方法与交叉核对结果已写明。
- [ ] Base Effort / Risk / Contingency 分列。
- [ ] 区间与 Confidence 已给出（口径明确）。
- [ ] 每个数字可回溯到 Evidence Chain。
- [ ] 假设、风险、Open Questions 三类登记齐全。
- [ ] Engineering / Project Management / Commercial Cost 已分类。
- [ ] 结论标记为 Draft，且已列出需人工确认的决定项（报价、利润率、人数、工期承诺）。
