# Estimation Methods

本文件是 `software-project-estimation` 的方法参考。只在需要选择或执行具体估算方法时阅读对应小节。

## 1. 方法选择

| 当前掌握的信息 | 首选方法 | 交叉核对 |
| --- | --- | --- |
| 已有工作包级功能分解 | WBS + Bottom-up | Three-point、Risk-adjusted |
| 有可比的历史项目 | Analogy | 调整因子、LOC |
| 只有功能清单或模糊描述 | Complexity | Analogy、Three-point |
| 已有代码基础 / 复用件 | LOC 校准 | Complexity、Bottom-up |
| 高不确定或强外部依赖项 | Three-point | Risk-adjusted |

规则：关键结论至少用两种方法交叉核对；两种方法结果差异超过 30% 时，必须记录差异原因，不得直接取中间值了事。

## 2. WBS-based Estimation

结构：`Project → Phase → Work Package → Task`。

要求：

- 每级有唯一编号：`WBS-1`、`WBS-1.2`、`WBS-1.2.3`。
- 叶子任务可独立估算；单项工作量建议不超过约 5 人日，否则继续分解。
- 覆盖完整生命周期活动：需求、设计、编码、Review、测试、Debug、文档、Release、集成（按项目实际裁剪）。
- 明确写出 Out of Scope，避免范围理解不一致。
- 自检三项：无重叠（不重复计数）、无遗漏（100% 规则）、每项都能指向来源。

## 3. Bottom-up Estimation

结构：`Task → Effort → Sum`。

- 单位统一（MM 或人时），并显式声明 `1 MM` 的定义（例如按项目约定：工作日 × 每日工时）。
- 汇总时区分 Engineering 与 Project Management。
- 与 WBS 一一对应，特别检查测试、集成、文档、返工是否被重复或遗漏。
- 输出 **Base Effort**：不含风险与 contingency。

## 4. Analogy-based Estimation

结构：`Historical Project → Similar Function → Historical Effort → Adjustment`。

调整因子逐项显式给出并写明理由，默认值 1.0：

需求稳定性、平台与工具链熟悉度、团队经验、集成复杂度、验证要求（认证/安全/行业标准）、复用程度、客户协作强度、外部依赖数量。

计算：`Effort = Σ (Historical Effort × Π Factors)`

要求：

- 历史项目要给出标识与年份；跨团队、跨工具链的历史数据必须额外校准并说明。
- 不可比的部分（如完全不同的验证等级）必须单独列出，不得靠一个总系数掩盖。

## 5. Complexity-based Estimation

分级：`Simple / Medium / Complex`，或按项目自定义分级。

- 每级必须先定义判定标准（接口数量、状态机复杂度、算法难度、硬件交互、异常分支数、验证要求等），避免模糊描述。
- 每级的单位工作量必须由本项目或同类项目历史校准；不得照搬通用经验数字对外使用。
- 记录每项分级理由，便于复核与重估。

## 6. LOC-based Estimation

分类：`New LOC / Modified LOC / Reused LOC`。

折算：`Effort ≈ (New + Modified × k_m + Reused × k_r) / Productivity`

其中 `k_m`、`k_r`、`Productivity` 必须来自本项目或同类项目的历史数据。

必须声明：

- LOC 只是估算依据之一，**不能直接等价于人月**。
- 代码生成、模板化、库复用的比例要单独说明。
- 没有历史生产率数据时，LOC 只能用于量级对照，不能用于出结论或报价。

## 7. Three-point Estimation

输入：`O`（Optimistic）、`M`（Most Likely）、`P`（Pessimistic）。

```text
期望值  E = (O + 4M + P) / 6
标准差  σ = (P − O) / 6
区间    E ± σ（约 68%）或 E ± 2σ（约 95%），引用时必须说明采用哪种口径
```

- 适用范围：任务级或工作包级。汇总时先分别计算各工作包，再相加；不得先平均再汇总。
- Confidence：`σ / E` 小且数据基础强 → High；O/M/P 靠经验猜测 → 直接降级。
- `O` 与 `P` 必须是有依据的边界情况，不是随意设定的 ± 系数。

## 8. Risk-adjusted Estimation

分四层，必须分别披露：

| 层 | 内容 | 说明 |
| --- | --- | --- |
| Base Effort | 确定范围内的工作量 | 来自 Bottom-up 或类比校准 |
| Risk | 逐条风险：概率 × 影响 | 与 RSK-#### 对应 |
| Contingency | 按成熟度与不确定性设定 | 必须写取值理由 |
| Management Reserve | 如需要，单独列出 | 由 Owner 决定；不得自动进入对外报价 |

Contingency 参考范围（需结合项目判断，不是固定规则）：Level 2 约 15–25%，Level 4 约 5–10%。

禁止：把 contingency 平摊进 Base Effort 后不再披露。

## 9. 估算成熟度 Level 0–5

| Level | 名称 | 可用输入 | 可用方法 | 典型区间 | Confidence 上限 | 典型用途 |
| --- | --- | --- | --- | --- | --- | --- |
| L0 | Rough Estimate | 名称、模糊描述 | Analogy、经验判断 | 宽（≥ ±50%） | Low | 是否继续投入的初筛 |
| L1 | Material-based | 客户资料、规格草稿、功能清单 | Complexity、Analogy | 约 ±40% | Low–Medium | 报价前置判断 |
| L2 | WBS Estimate | 功能分解、阶段划分 | WBS + Bottom-up | 约 ±25% | Medium | 初步报价 |
| L3 | Requirement-based | 已评审需求与验收标准 | Bottom-up + Three-point | 约 ±15–20% | Medium–High | 正式报价 |
| L4 | Design-based | 架构、接口、数据设计 | Bottom-up + LOC 校准 | 约 ±10–15% | High | 合同基线、变更评估 |
| L5 | Implementation-based | 已有代码、复用件、工具链 | 增量估算 + Actual 校准 | 约 ±10% | High | 变更、增量、维护 |

规则：

- 成熟度由资料状态决定，不能人为宣称更高级别。
- 随资料完善，估算应逐级收敛；跨级使用必须写明原因与风险。
- 若处于低级别却必须给出正式报价：显式列出缺口、给出升级路径（需要哪些资料、何时可得），并保持相应 Confidence。

## 10. 生产率校准与 Estimate → Actual

- 阶段或项目结束时记录：`Estimated / Actual / Variance / Reason`。
- 校准公式（按工作类型分别计算）：`Productivity_next = Productivity_used × (Estimated ÷ Actual)`。
- 只使用同项目或同类项目数据；不同团队、工具链、客户、验证等级需要单独系数。
- 差异原因分类：需求变更、集成复杂度、工具链/环境、人员经验、验证要求、估算方法误差、外部不可控因素。
- 未经验证的校准系数不得用于对外报价。

## 11. 单位与取整

- 工作量：人月（MM）或人时（h）；`1 MM` 的定义必须显式声明且全文一致。
- 对外数字取整到 0.1 MM 或 0.5 人日；不得给出精确到 0.01 的表面精度。
- 不混用单位；如换算，必须写明换算系数。

## 12. 常见陷阱

- 只给单一数字、不给区间。
- 把 contingency 藏进 Base Effort。
- 把「最好情况」当作 Most Likely。
- 把 LOC 直接换算成人月。
- 只算编码，漏掉需求澄清、评审、集成、验证、文档、Release 与返工。
- 忽略环境搭建、工具链、License、硬件准备等非编码工作量。
- 把客户尚未确认的信息当成 Confirmed。
- 把不同成熟度方法得到的结果直接相加。
- 用单个历史项目不加校准地类推。
- 用单一系数（如「编码工作量 × 单价」）代替完整报价依据。
