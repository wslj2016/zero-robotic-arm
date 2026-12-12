# Profile: C/C++ 嵌入式

## 适用场景

STM32 固件、RTOS 任务、CAN/UART 通信、电机控制、机器人运动学和 HIL 测试。

## 当前目录映射

- `2. Software/robot/Core/Src`：应用逻辑、外设初始化、RTOS、CAN、UART、MQTT 与运动学实现
- `2. Software/robot/Core/Inc`：对应公共头文件与配置
- `2. Software/robot/Drivers`：HAL 与 CMSIS
- `2. Software/robot/Middlewares/Third_Party/FreeRTOS`：FreeRTOS 内核
- `2. Software/robot/robot.ioc`：CubeMX 配置源
- `2. Software/robot/*.ld`：GNU 链接脚本
- `tests/unit`：主机侧逻辑测试
- `tests/hil`：硬件在环测试

现有 STM32CubeIDE 工程由 ADR-0002 保留为唯一固件基线。未来若引入 `bsp/`、`hal/`、`middleware/`、`app/` 分层，必须先更新 `docs/architecture.md` 并新增 ADR；不得由 Codex 自行创建固件文件。

## 构建与测试

- 主要工具链：STM32CubeIDE + GNU Arm Embedded
- 构建：优先使用 CubeIDE headless 构建或开发者确认的 `make` / `cmake` 入口
- 测试：主机侧单元测试优先，HIL 单独标记
- 烧录与电机动作必须获得明确授权

## 专项约定

- 业务代码禁止无理由直接操作寄存器。
- 中断服务程序保持短小，明确数据所有权和并发边界。
- 电机命令、限位输入、回零流程和通信超时必须显式建模。
- `robot.ioc` 重新生成前必须 Review 手写代码区域。
- 新错误码、状态和全局资源必须在架构文档登记。