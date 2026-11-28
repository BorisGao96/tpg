// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionStream.func8（安全模型生成 worker goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:1651 |
| 指令数 | 63（entry 0xe05c20，排他端 0xe05d6a，body 330B；槽位 352B） |
| 派生点 | Stream 父核 0xe055d8（newproc，仅 RiskQuestionSafeModel 路） |
| 本闭包 CALL | 6 条直呼==DB 集合精确相等 |

## 角色与捕获
goroutine 体。捕获 9 字段：tmpErrSafeModel、tmpErrCodeSafeModel、self、c、dispatchMap、params、replySigSafe(chan struct{},1)、replyChanSafe(chan *sse.Event,4096)、replySigSafeError(chan struct{},1)。defer func8.1（panic-recover）。

## 执行序列
1. processModelGenerate(0xe034e0，A 组) @0xe05ce0（self/c/params/通道随寄存器传入）
2. 0xe05d2e chansend1——生成完成后向信号通道发送（parent selectgo 0xe05804 双 case 之一）
3. defer func8.1 收尾

## 被调族
A 组：processModelGenerate@0xe05ce0；runtime.chansend1@0xe05d2e；morestack。

## 语义
safe_model 分发路的模型生成 worker：与父核 selectgo{replySigSafe, replySigSafeError} 配对——成功信号或错误信号任一到达父核即出分支（成功→RiskQuestionSafeModel+processMain；错误→(*tmpErrCodeSafeModel,*tmpErrSafeModel) 信封直返）。

## 未决/证据
chansend1 目标通道（replySigSafe vs replySigSafeError）由父核 selectgo 槽位对偶推断（case0→错误信封读取 tmpErrSafeModel 槽），字节级最终裁决留 P07 重建期；processModelGenerate 签名 A 组定案。置信 A-（通道指认）/A（其余）。
