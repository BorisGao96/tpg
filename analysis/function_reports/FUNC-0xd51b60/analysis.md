# FUNC-0xd51b60 — `so_model_repo.(*repo).GetResult.func1.1`（sync.Once 空守卫信号闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（DWARF 原型：GetResult.func1.1()；closure，捕获经 DX 上下文） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:196（DWARF decl_line 196 与 pcfile 一致） |
| 指令数 | 13（entry 0xd51b60，排他端 0xd51b89，body 41B=0x29；asm 头部标签 0xd51b88 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=64（=0x40，pclntab 槽位口径 entry..next entry 0xd51ba0，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：func1（FUNC-0xd50ba0）空 choices 守卫路径构造 {fn=0xd51b60, replySig} @0xd5068a-0xd5086a 区（局部 funcval 槽 local_1e0）→ sync.(*Once).doSlow @0xd5086a 间接调用——如实声明 |
| 出边 | 直呼 2 条：0xd51b77→0x40a4e0 runtime.chansend1 / 0xd51b82→0x471d40 runtime.morestack.abi0；无间接 CALL |

## 语义（伪源码重建；asm+父装配一致，E5）
```go
// repo_result.go:196
func() {
    replySig <- struct{}{}              // 0xd51b6e MOV RAX,[RDX+8]；0xd51b72 LEA RBX,[RSP+0x10]；0xd51b77 CALL chansend1
}
```
- **与 FUNC-0xd51b20（func1.2）逐指令同构**（相同 body：13 指令，仅 entry/捕获槽不同）；单函数内同构说明如上。
- 语义分工（由父函数调用点区分，非本函数内证据）：func1.1 用于「流式响应 choices 为空」守卫路径（repo_result.go:196 附近），func1.2 用于正常流结束路径（:233 附近）；两者共享同一 sync.Once → 全流程信号恰发一次。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 通道捕获 | 0xd51b6e MOV RAX,[RDX+8] |
| chansend1 | 0xd51b72 LEA RBX,[RSP+0x10]；0xd51b77 CALL 0x40a4e0 |
| 父调用点 | FUNC-0xd50ba0 @0xd5086a once.doSlow（守卫路径） |

## 并发面（Go 专项）
同 FUNC-0xd51b20：channel 阻塞发送 + Once 单次保证；发送方=func1 回调链 goroutine，接收方=上游（channel 交接所有权）；静态无竞争；挂起语义留 P10。

## 未决问题
同 FUNC-0xd51b20 未决 1。

## 证据分级
E1 symtab；E2 asm 逐坐标；E3 DB 出边 2 条 DETERMINED；E5 父函数装配坐标互证 + 与 func1.2 逐指令比对（同构）。
