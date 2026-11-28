// analysis.md — P06-B13 组 C 语义分析（人工分析，非工具输出）
# doProcessQuestionForEvaluate.func1.1（共享 panic-recover 日志 defer，16 实例归一化）

## 身份
| 项 | 值 |
|---|---|
| 源位 | service_completions.go:653 |
| 指令数 | 53（entry 0xe2a800，body 261B；槽位 288B，两口径并存；排他端见 metadata.json） |
| 归属父函数 | doProcessQuestionForEvaluate.func1（0xdfbbe0，静态 funcval 0x19c09c8） |

## 归一化结论（16 实例一次定论）
0xe29960/0xe29a80/0xe29ba0/0xe29cc0/0xe29de0/0xe29f00/0xe2a020/0xe2a140/0xe2a260/0xe2a380/0xe2a4a0/0xe2a5c0/0xe2a6e0/0xe2a800/0xe2a920/0xe2aa40 十六实例（NotStream.func1.1/2.1/3.1、Stream.func1.1..func9.1、ForEval.func1.1、ForEvaluate.func1.1、CompletionsEval.func1.1、CompletionsEvaluate.func1.1）**指令流同构**：各 53 指令、body 261B（槽位 288B）；实例间字节差异 13 行且全部落在 PC 相对位移字段内（5 条 CALL rel32 + 2 条 LEA RIP-relative + 1 JBE + 1 JZ + 1 尾 JMP 的 rel32/rel8 立即数，JBE/JZ/LEA 位移量恒定仅地址随实例漂移）；16 实例直接调用目标序列完全一致：
`gorecover(0x43d300) → zap.S(0xad1580) → debug.Stack(0xab4100) → slicebytetostring(0x459800) → convTstring(0x40fd20) → zap.(*SugaredLogger).log(0xad58c0) → morestack_noctxt(0x471de0)`（7 直呼，均==DB）。
共享静态串箱 0x1af1c60 → string header {ptr=0x1101ff9,len=19} → **"panic recover. err:"**（本会话从 ELF .rodata 实读复验，E5）；类型箱 0xf3a4c0（string type）；EBX=2 → zapcore.ErrorLevel。全组 16×7=112 条 CALL rel32 自证通过。
与 P06-B12-D 的 7 实例（GetSkillCategoryWithRagModeration 等，middle_process_web_search.go:503 族）同族同模板：23 实例共享同一静态串箱与调用序列（B12-D EV 已钉扎同箱 0x1af1c60）。

## 伪源码（E2/E5）
```go
defer func() {                       // 53 指令模板（open-coded defer 语义）
    if r := recover(); r != nil {    // gorecover @+0x2a TEST RAX,JZ 出口
        logger := zap.S()            // 0xad1580
        stack := debug.Stack()       // 0xab4100
        zap.S().log(2, "",           // EBX=2 → ErrorLevel；template={0,0}
            []any{"panic recover. err:", r, string(stack)}, nil)  // 3 fmtArgs @0xad58c0
    }
}()
```

## 语义
父函数 goroutine/闭包体退出路径的兜底 recover：panic 不外泄（goroutine panic 会杀进程），改记一条 Error 级 zap 日志（固定前缀 + recovered 值 + 完整栈）。无状态、无捕获写入。


## 未决/证据
- 无接口调用；E2 asm 全坐标；置信 A。
