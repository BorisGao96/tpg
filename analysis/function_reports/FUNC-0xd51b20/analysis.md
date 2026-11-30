# FUNC-0xd51b20 — `so_model_repo.(*repo).GetResult.func1.2`（sync.Once 信号发送闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func()`（DWARF 原型：GetResult.func1.2()；closure，捕获经 DX 上下文，无显式参数） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:233（DWARF decl_line 233 与 pcfile 一致；GetResult.func1 闭包体内部的函数字面量） |
| 指令数 | 13（entry 0xd51b20，排他端 0xd51b49，body 41B=0x29；asm 头部标签 0xd51b48 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=64（=0x40，pclntab 槽位口径 entry..next entry 0xd51b60，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：调用链为 func1（FUNC-0xd50ba0）构造 {fn=0xd51b20, replySig} 闭包 → sync.(*Once).doSlow（0xd5086a/0xd51a0c CALL 0x47f080）→ doSlow 内 fn 间接调用——间接链不在 DETERMINED 图内，如实声明 |
| 出边 | 直呼 2 条：0xd51b37→0x40a4e0 runtime.chansend1 / 0xd51b42→0x471d40 runtime.morestack.abi0；无间接 CALL |

## 语义（伪源码重建；asm+伪代码+父函数装配三方一致，E5）
```go
// repo_result.go:233
func() {                                // 捕获 {fn@DX+0, replySig chan struct{} @DX+8}
    replySig <- struct{}{}              // 0xd51b2e MOV RAX,[RDX+8]（replySig hchan）；0xd51b32 LEA RBX,[RSP+0x10]（零尺寸值 elem=调用区槽位）
                                        // 0xd51b37 CALL runtime.chansend1(c=RAX, elem=RBX)
}
```
- 消费点（父函数 FUNC-0xd50ba0 两处）：①choices 为空守卫路径 0xd50862-0xd5086a once.Do(func1.2)（局部 funcval 槽 local_1f0={0xd51b20, replySig}）；②事件发送完成路径 0xd51a04-0xd51a0c once.Do(func1.2)——`once.Do(func(){ replySig <- struct{}{} })` 语义：流结束信号恰好发送一次。
- chansend1 的 elem 指向零尺寸值（struct{}{}），Go ABI 下传任意栈地址（此处为调用区 [RSP+0x10]，13 指令内无写入=零尺寸值特征）。
- 无 open-coded defer 的 panic 帧簿记头（对比 FUNC-0xd54080 有 [R14+0x20] 检查）——本闭包非 defer 注册，经 Once.doSlow 同步调用，双证一致。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 通道捕获 | 0xd51b2e MOV RAX,[RDX+8] |
| chansend1 | 0xd51b32 LEA RBX,[RSP+0x10]；0xd51b37 CALL 0x40a4e0 |
| 父构造/调用 | FUNC-0xd50ba0 @0xd50862-0xd5086a、@0xd51a04-0xd51a0c（doSlow 0x47f080） |

## 并发面（Go 专项）
**channel 发送为语义主体**：replySig <- struct{}{}（chan struct{}，阻塞发送）。sync.Once 保证仅一次发送；发送方=请求 goroutine（func1 回调链），接收方=GetResult 父函数/上游消费方（channel 交接所有权，无共享内存竞争）。chansend 阻塞面：若接收方不再接收则本调用挂起——受 replySig 缓冲容量与消费方行为决定，属 P10 动态验证观察项（静态无竞争嫌疑）。

## 未决问题
1. replySig 的缓冲容量与消费方（GetResult 调用方 service 层）接收形态不在本组范围（接口分发侧），P10 验证挂起语义时需补查。

## 证据分级
E1 symtab（chansend1/doSlow）；E2 asm 逐坐标；E3 DB 出边 2 条 DETERMINED；E5 父函数装配坐标（FUNC-0xd50ba0 两处 once.Do + {fn,replySig} 布局）三方互证。
