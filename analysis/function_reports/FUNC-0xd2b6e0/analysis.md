# FUNC-0xd2b6e0 — `app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1.1`（func1 的 recover 守卫）

## 身份
| 项 | 值 |
|---|---|
| 签名 | GetGpuUsage.func1 的 defer 闭包：`func()`（无参无返回；以 funcval 0x19c0a98 被注册（FUNC-0xd2ab80 asm 头部 defer 槽引用），运行时由 func1 四出口直呼；Golang stacktrace: func ...(*repo).GetGpuUsage.func1.1() ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:97（DWARF decl 与 pclntab pcfile 双口径一致，行号均 97，无分歧） |
| 指令数 | 53（entry 0xd2b6e0，排他端 0xd2b7e5=组表 end_excl，body 261B=0x105；asm 末条 JMP@0xd2b7e0 长 5B 实算收口于 0xd2b7e5；asm 头部标签 body_end(excl)=0xd2b7e4 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd2b800（type:.eq），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 4 条全 DETERMINED，全部来自 func1 FUNC-0xd2ab80：@0xd2adc5（GetModelConfig 错误出口）、@0xd2b34a（Bytes 错误出口）、@0xd2b452（Unmarshal 错误出口）、@0xd2b657（成功出口）——func1 的 defer slot0 每出口执行 |
| 出边 | 直呼 7 条（全部 symtab 解析）：runtime.gorecover 0x43d300 @0xd2b702 / go.uber.org/zap.S 0xad1580 @0xd2b71a / runtime/debug.Stack 0xab4100 @0xd2b724 / runtime.slicebytetostring 0x459800 @0xd2b780 / runtime.convTstring 0x40fd20 @0xd2b785 / go.uber.org/zap.(*SugaredLogger).log 0xad58c0 @0xd2b7cb / morestack_noctxt.abi0 0x471de0 @0xd2b7d9。间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:97（func1 的 defer func(){...}()）
func() {
    if r := recover(); r != nil {                        // 0xd2b6fa LEA RAX,[RSP+0xa8]（gorecover 参数槽）+ 0xd2b702 CALL gorecover；0xd2b707 TEST RAX；0xd2b70a JZ 0xd2b7d0（无 panic 直接返回）
        logger := zap.S()                                // 0xd2b71a CALL zap.S → [RSP+0x58]
        stack := debug.Stack()                           // 0xd2b724 CALL debug.Stack → RAX/RBX/RCX（[]byte）
        logger.log(zap.ErrorLevel, "", []any{            // 0xd2b7cb CALL (*SugaredLogger).log（EBX=2=ErrorLevel，zap 电平编码；模板串 ECX/RDI=0）
            "panic recover. err:",                       // elem0：gostr@0x1af1c60（19B，ELF 直读 ptr 0x1101ff9）
            r,                                           // elem1：recover 返回值 iface 原样（[RSP+0x50]/[RSP+0x60] = gorecover 返回 tab/data @0xd2b710/0xd2b715）
            string(stack),                               // elem2：slicebytetostring @0xd2b780 + convTstring @0xd2b785
        }, 3)                                            // args=[RSP+0x68..]，len=cap=3（R8D/R9=3 @0xd2b7c2/0xd2b7c8）
    }
    return                                               // 0xd2b7d0 ADD RSP + RET
}
```
- 作用：吞掉 func1 goroutine 体内的任意 panic，以 zap 全局 SugaredLogger（zap.S()，非模块包装 log 包）按 Error 级别输出「panic recover. err: <值> <完整调用栈>」，防止 goroutine panic 崩溃进程。无 panic 时零开销返回（仅一次 gorecover 调用）。
- zap.(*SugaredLogger).log 的第二参 EBX=2：zap 电平编码 ErrorLevel=2（DebugLevel=-1、InfoLevel=0、WarnLevel=1），调用形态与 log 包包装（0xd1bea0）不同——本守卫直用 zap.S() 全局实例（观察事实，按 asm 目标符号如实登记）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| recover 检查 | 0xd2b6fa-0xd2b70a（gorecover + TEST RAX + JZ 出口） |
| recover 值保存 | 0xd2b710/0xd2b715（RAX/RBX → [RSP+0x50]/[RSP+0x60]） |
| zap.S + debug.Stack | 0xd2b71a / 0xd2b724 |
| [3]any 装配 | 0xd2b729-0xd2b799（elem0 gostr 0x1af1c60；elem1=recover 值；elem2=stack 字符串） |
| zap log 调用 | 0xd2b7af-0xd2b7cb（RAX=logger、EBX=2 ErrorLevel、RSI=&args、R8/R9=3/3） |
| 无 panic 快速出口 | 0xd2b70a JZ 0xd2b7d0 |

## 并发面（Go 专项）
- recover 只在 defer 上下文有效（本函数即 func1 的 defer 体）；无锁/goroutine/channel/共享态写。debug.Stack 采集当前 goroutine 栈，纯读。

## 未决问题
1.（非阻塞）elem1 直接透传 recover 值（任意类型 iface）；无类型格式化（非 fmt.Sprintf）——若 panic 值为非字符串类型，日志可读性依赖 zap 的 any 编码，二进制事实如此。

## 证据分级
E1 nm symtab（gorecover/zap.S/debug.Stack/slicebytetostring/convTstring/SugaredLogger.log）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（4 条 DETERMINED 入边含坐标）；E5 ELF 数据直读（gostr 0x1af1c60 "panic recover. err:" 19B）。
