# tools

存放项目本地辅助工具：

- `encoding_check.ps1`：检查 UTF-8 without BOM、文件编码与 LF 换行。

默认只检查工程治理与新增文档，避免初始化时批量改写既有固件、URDF、第三方和强化学习文本。需要检查全部文本时显式使用：

```powershell
powershell -ExecutionPolicy Bypass -File tools/encoding_check.ps1 -Path . -IncludeLegacyPaths
```

后续可增加 CAN 报文工具、URDF 校验器、配置转换脚本和测试数据生成器。每个工具至少包含 README 或 `-Help` 说明。