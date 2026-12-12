# config

存放项目元数据、工具链、环境与参数模板：

- `project.yaml`：项目元数据唯一来源，供 scripts 与 CI 读取。
- `toolchain/`：后续存放 STM32CubeIDE、GNU Arm Embedded 和 Python 环境说明。
- `env/`：后续存放环境变量模板，不上传敏感值。

当前固件工程路径由 `project.yaml` 的 `firmware_path` 记录，实际工程位于 `2. Software/robot`。