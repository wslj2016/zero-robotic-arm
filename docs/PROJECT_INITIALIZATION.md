# zero-robotic-arm 工程初始化记录

> 任务实例：`TSK-0001`。本文件记录初始化事实，不替代当前状态与交接。

# 1. 目标

按 `SBF320_Dust_Monitor` 的工程管理状态初始化当前机械臂仓库，加入 Agent 入口与治理文件，同时保留已有结构、固件、仿真和训练内容。

# 2. 采用的参考基线

```text
Reference: E:\VMWare_Share\CodexWorkspace\SBF320_Dust_Monitor
Target:    E:\VMWare_Share\CodexWorkspace\zero-robotic-arm
Branch:    develop
Remote:    https://github.com/wslj2016/zero-robotic-arm.git
```

本机共享目录实际解析为：

```text
\\vmware-host\Shared Folders\VMWare_Share\CodexWorkspace
```

# 3. 同步范围

从参考项目同步并保留的能力：

- `AGENTS.md` Agent 入口与 Human-Implemented Firmware Rule
- `.ai/` 上下文、状态、任务、Artifact、编码、Prompt 与 profile 规则
- `AI_REVIEW_RULES.md`、`AI_QUALITY_GATE.md`
- `scripts/` 上下文更新、健康检查、治理检查和构建入口
- `tools/encoding_check.ps1`
- `docs/decisions/`、`spec/`、`tests/`、`artifacts/`
- `.github/workflows/ci.yml` 与 `.vscode/settings.json`
- `.editorconfig`、`.gitattributes` 和项目 `.gitignore`

明确未同步：

- SBF320 的 `.ai/tasks/TSK-0001` ~ `TSK-0059` 历史任务
- SBF320 的客户需求、报价、传感器设计、状态与架构结论
- SBF320 的源码、第三方代码、构建产物和历史设计图片
- 其他与机械臂无关的业务内容

# 4. 本项目适配

- 项目名称：`zero-robotic-arm`
- language profile：`c-cpp-embedded`
- 固件工程：`2. Software/robot`
- MCU：STM32F407VET6
- RTOS：FreeRTOS
- 工具链：STM32CubeIDE + GNU Arm Embedded
- 现有业务目录：`1. Model`、`2. Software`、`3. Simulink`、`4. Other`、`5. Deep_LR`

现有工程目录不迁移、不重命名，来源路径在 `config/project.yaml` 中登记。

# 5. 保留的业务文件

- 原 `README.md` 内容保留，仅追加 AI 工程入口说明
- `README.en.md`、`LICENSE`、`BOM.xlsx`
- 所有模型、固件、Simulink、图片和强化学习文件
- 用户工作区已有的 `BOM.xlsx` 修改保持原样

# 6. 验证记录

| 检查 | 命令 | 结果 |
| --- | --- | --- |
| 文件结构 | 目录与关键文件清单 | PASS |
| 治理检查 | `scripts/governance-check.ps1` | 6 PASS / 0 FAIL |
| 健康检查 | `scripts/ai-health-check.ps1` | 0 FAIL；固件构建/测试证据待后续 |
| 编码检查 | `tools/encoding_check.ps1 -Path .` | 67 PASS / 0 FAIL（治理文件范围） |
| 固件构建 | `scripts/build.ps1 -Target Build` | 已进入 STM32CubeIDE 真实交叉编译；共享盘首次构建超时 |
| Git | `git status --short` | 用户已有 `BOM.xlsx` 修改保留，未纳入本次管理提交 |

# 7. 下一步
1. 审核 `AGENTS.md` 与 `docs/architecture.md` 是否符合当前开发方式。
2. 确定 STM32CubeIDE headless build 或 GNU Arm 命令行构建入口。
3. 建立首个 Approved Spec，描述要改进的具体机械臂功能。
4. 建立主机侧单元测试与 HIL 验证边界。
5. 在不执行烧录或电机动作的前提下完成首次基线构建验证。