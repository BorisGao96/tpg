// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func2.1（共享 panic-recover 日志 defer，7 实例归一化）

## 身份
| 项 | 值 |
|---|---|
| 源位 | middle_process_web_search_and_retrieval.go:74 |
| 指令数 | 53（entry 0xea0f60，body 排他端 0xea1065=末条 `JMP` 2B，body 261B；master 槽位 288B，两口径并存） |
| 归属父函数 | doProcessWebSearchAndRetrieval.func2（0xe9dfa0，源行 74） |

## 归一化结论（7 实例一次定论）
0xea0e40/0xea0f60/0xea1080/0xea11a0/0xea12c0/0xea13e0/0xea1500 七实例**指令流逐字节同构**：字节级 diff 仅 10 字节且全部落在 5 条 CALL + 1 条 LEA RIP-relative + 尾 JMP 的 rel32 立即数内（pc 位移）；7 实例直接调用目标序列完全一致
`gorecover(0x43d300) → zap.S(0xad1580) → debug.Stack(0xab4100) → slicebytetostring(0x459800) → convTstring(0x40fd20) → zap.(*SugaredLogger).log(0xad58c0) → morestack_noctxt(0x471de0)`。
共享静态串箱 0x1af1c60 → **"panic recover. err:"**（19B）。全部 7×7=49 条 CALL rel32 自证通过。

## 伪源码（E2/E5）
```go
defer func() {                       // 53 指令模板
    if r := recover(); r != nil {    // gorecover(RAX=&deferframe) TEST RAX,JZ 出口 @+0x2a
        logger := zap.S()            // 0xad1580
        stack := debug.Stack()       // 0xab4100
        zap.S().log(2, "",           // EBX=2 → zapcore.ErrorLevel；template={0,0}
            []any{"panic recover. err:", r, string(stack)}, nil)  // 3 fmtArgs @0xad58c0
    }
}()
```

## 语义
父函数 goroutine/闭包体的兜底 recover：panic 不外泄（goroutine panic 会杀进程），改记一条 Error 级 zap 日志（固定前缀 + recovered 值 + 完整栈）。无状态、无捕获写入。

## 与 func1.2（0xe99460）的区分
GetSkillCategoryWithRagModeration.func1.2（21 指令）不是本模板：它是 deferred `wg.Done()` 的编译器包装（panic.argp 修正 + sync.(*WaitGroup).Done），无 recover。

## 未决/证据
- 接口槽位：无接口调用；E2 asm 全坐标。置信 A。
