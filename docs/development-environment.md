# 开发环境

# 已确认

| 类别 | 环境 |
| --- | --- |
| 主机 | Windows，仓库位于 VMware 共享目录 |
| 固件平台 | STM32F407VET6 |
| 固件配置 | STM32CubeMX + `robot.ioc` |
| 固件构建 / 调试 | STM32CubeIDE |
| 交叉编译 | GNU Arm Embedded |
| 编辑与协作 | VS Code / Codex |
| 仿真 | MATLAB R2023a + Simulink |
| 强化学习 | Python + MuJoCo + Stable-Baselines3 |

# 建议验证命令

```powershell
# 上下文与治理
powershell -ExecutionPolicy Bypass -File scripts/ai-health-check.ps1
powershell -ExecutionPolicy Bypass -File scripts/governance-check.ps1
powershell -ExecutionPolicy Bypass -File tools/encoding_check.ps1 -Path .

# 固件工程存在性
Test-Path '.project'
Test-Path '2. Software/robot/robot.ioc'
Test-Path '2. Software/robot/STM32F407VETX_FLASH.ld'

# Python / 训练环境（待建立锁文件）
python --version
python -c "import mujoco, stable_baselines3; print(mujoco.__version__, stable_baselines3.__version__)"
```

# 待补充

- STM32CubeIDE 与 GNU Arm Embedded 的确切版本
- 可复现的 CubeIDE headless build 命令
- Python 虚拟环境、依赖锁文件和 GPU / CPU 训练配置
- MATLAB / Simulink 工具箱版本清单
- ST-LINK 驱动、烧录和调试连接说明