# 项目目录结构

- config/：项目 manifest、配置和环境模板
- original/：原始资产本地只读存放；默认不提交二进制
- analysis/elf/：ELF、Go BuildInfo、sections、symbols、PCLN、DWARF
- analysis/functions/：全量函数索引、映射和进度导出
- analysis/dependencies/：第三方版本识别，不保存第三方源码
- analysis/disassembly/：统一数据库与关键函数导出
- analysis/function_reports/：重要函数分析报告
- analysis/modules/：模块、调用图和数据流
- reconstruction/：独立 Go 源码重建工程；目录结构由证据决定
- validation/：compile、unit、integration、dynamic、behavior
- automation/：scripts、parsers、exporters、validators
- tracking/csv/：进度与映射 CSV
- tracking/session/：会话 checkpoint
- reports/：最终报告

空目录以 .gitkeep 保留。不要预设未经证据确认的业务包名。
