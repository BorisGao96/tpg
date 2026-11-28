// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionStream.func3（模型回退 goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:1533 |
| 指令数 | 103（entry 0xe06160，排他端 0xe0638b，body 555B；槽位 576B） |
| 派生点 | Stream 父核 0xe05108（newproc） |
| 本闭包 CALL | 9 条直呼==DB 集合精确相等 |

## 角色与捕获
goroutine 体。捕获（Stream 10 字段 X0..X9：dispatchMap、captured-bool("1-1" Load ok)、tmpErrModel、tmpErrCodeModel、self、c、params、replySig(chan)、replyChan(chan)、errorInfo；NotStream 9 字段：无双通道）。defer funcN.1（panic-recover）。

## 执行序列
1. 10ms 轮询：time.Sleep(10ms) → Load("2-2")（向量未命中?）→ Load("3-3")（风险问题未命中?）
2. 三条件齐（captured-bool && 2-2 && 3-3）→ 退出轮询
3. processModelGenerate(0xe034e0，A 组) 调用（Stream.func3 @0xe062b4-0xe062e3：RAX=self/RBX=itab 0x1b13918/RCX=[RSP+0x1a8]=c.data/RDI=[RSP+0x1d0]/RSI=[RSP+0x198]/R8=[RSP+0x1a0]——replySig/replyChan 通道随寄存器传入，精确签名 A 组定案；NotStream.func3 @0xe11a53-0xe11a72：RDI=[RSP+0x1b8]=dispatchMap[X0] 已证）
4. 返回写回 *tmpErrModel/*tmpErrCodeModel；err!=nil → errorInfo 发布
5. defer funcN.1 收尾

## 被调族
A 组：processModelGenerate@0xe034e0（见 A 组）；sync.Map.Load×2；time.Sleep；gin Set 无；morestack。
## 未决/证据
"2-2"/"3-3" 键语义（向量未命中/风险问题未命中）由 D 组写者定案；replySig 通道信号驱动 Stream 父核 0xe053c7 selectnbrecv 分发（闭环：func3 发→父核收→ModelGenerate 路）。置信 A。
