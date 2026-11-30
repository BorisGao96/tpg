# FUNC-0xd2b680 — `app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1.2`（func1 的 wg.Done 包装）

## 身份
| 项 | 值 |
|---|---|
| 签名 | GetGpuUsage.func1 的 defer 方法值包装：`func()`（sync.(*WaitGroup).Done 的方法值闭包：funcval 布局 {代码指针, 捕获的 wg 指针}，被 func1 经 defer 槽 funcval 间接调用；Golang stacktrace: func ...(*repo).GetGpuUsage.func1.2() ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:102（DWARF decl_file 在 DWARF 数据库中为 null（decl 缺失），pcfile 侧为 repo_result.go:102 且与组表一致——按 B18 双口径纪律如实注记：此为 DWARF 单侧缺失，非分歧；metadata dwarf_source 沿组表值） |
| 指令数 | 21（entry 0xd2b680，排他端 0xd2b6c3=组表 end_excl，body 67B=0x43；asm 末条 JMP@0xd2b6c1 长 2B 实算收口于 0xd2b6c3；asm 头部标签 body_end(excl)=0xd2b6c2 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=96（=0x60，pclntab 槽位口径 entry..next entry 0xd2b6e0（func1.1），含对齐填充 29B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED；candidate 图 4 条（FUNC-0xd2ab80 func1 的 defer 槽 funcval 间接 CALL：@0xd2adba、0xd2b340、0xd2b447、0xd2b64d）——四出口的 wg.Done 执行点，间接边如实声明 |
| 出边 | 直呼 2 条：sync.(*WaitGroup).Done 0x480660 @0xd2b6a0（nm 符号）/ runtime.morestack 0x471d40 @0xd2b6ab（deferfunc 栈切换形态 prologue，非 noctxt）。间接 0 条 |

## 语义（伪源码重建；反汇编+反编译双证一致，E2）
```go
// repo_result.go:102（func1 中 defer wg.Done() 的方法值包装）
func() {
    wg := <funcval 捕获变量>              // 0xd2b697 MOV RAX,[RDX+8]——RDX=funcval 指针（defer 调用约定），捕获变量 wg 在 funcval+8
    wg.Done()                             // 0xd2b6a0 CALL sync.(*WaitGroup).Done（RAX=接收者）
    return                                // 0xd2b6a5-0xd2b6aa ADD RSP/POP RBP/RET
}
```
- prologue 特殊形态：0xd2b68e MOV R12,[R14+0x20]（g.m.curg 栈边界）+ 0xd2b6b2-0xd2b6c1 边界调整段——runtime 为 defer 方法值生成的标准包装（含栈增长检查），0x471d40 为 runtime.morestack（非 noctxt 变体，nm 实证）。
- 作用：func1 结束（无论成功/失败路径）时保证 WaitGroup 计数归零，使 GetGpuUsage 的 wg.Wait 放行。与 FUNC-0xd2a540 的 wg.Add(1) 配对。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 捕获变量解包 | 0xd2b697 MOV RAX,[RDX+8]（funcval+8=wg 指针） |
| Done 调用 | 0xd2b6a0 CALL 0x480660（nm: sync.(*WaitGroup).Done） |
| 栈边界包装 | 0xd2b68e-0xd2b6c1（[R14+0x20] 检查 + 0x471d40 morestack） |

## 并发面（Go 专项）
- 本函数即并发同步原语执行点：sync.(*WaitGroup).Done 调用（内部原子操作）；作为 defer 在 func1 的每个出口执行；无其他并发面。

## 未决问题
1.（非阻塞）DWARF decl_file 缺失（dwarf_function_sources.json 中 decl_file=null、CU 正确）：以 pcfile 口径 repo_result.go:102 登记，DWARF 侧无第二口径可比（单侧缺失注记，非分歧）。

## 证据分级
E1 nm symtab（sync.(*WaitGroup).Done/morestack）；E2 asm/伪代码逐坐标；E3 DB 调用图（0 DETERMINED + 4 条 candidate funcval 间接边，如实声明）。
