# FUNC-0xd31460 — `sse.(*Stream).run.func2`（goroutine 启动蹦床）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 编译器生成包装，`func2(void)`（DWARF 原型：void run.func2(void)；Golang signature 标注 closure） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:51（与 go 语句同行，编译器生成代码继承源位置） |
| 指令数 | 23（entry 0xd31460，排他端 0xd314a5，body 69B；asm 头部 body_end(excl) 0xd314a4=含端口径；pclntab 槽位 96B 含填充） |
| 入边 | 0 条 CALL_DIRECT——由 runtime.newproc 以 funcval 进入（FUNC-0xd313e0 @0xd31435，F 槽=0xd31460） |
| 出边 | 2：**CALL_INDIRECT @0xd31485**（经 X0 funcval 调 run.func1，目标=0x19bfcc8 槽内容 0xd317a0，ELF 直读）+ runtime.morestack @0xd3148d |

## 语义（伪源码重建；E2）
```go
// func2(context=RDX=包装对象{F, X0=funcval(run.func1), X1=str})：
R12 = g._panic                       // 0xd3146e MOV R12,[R14+0x20]
if R12 != nil && R12.argp == &frame { // 0xd31475 TEST；0xd31494-0xd3149d CMP [R12],R13（R13=&RSP+0x18）
    R12.argp = RSP                    // 0xd3149f `MOV [R12],RSP` —— panic 帧指针跨 go 边界重定位
}
RCX = context.X0                     // 0xd31477 MOV RCX,[RDX+0x8]
RBX = *RCX                           // 0xd3147b MOV RBX,[RCX] —— run.func1 代码指针
RAX = context.X1                     // 0xd3147e MOV RAX,[RDX+0x10] —— 接收者 str
RDX = RCX                            // 闭包上下文
CALL RBX                             // 0xd31485 —— 进入 FUNC-0xd317a0，永不返回（泵主循环）
```

## Go 专项（Go 协程/闭包/panic 帧调整）
- 本函数是 `go func(){…}()` 的编译器**蹦床**：newproc 需要无参 funcval，而泵闭包需要接收者，编译器以 {F; X0; X1} 包装对象桥接（对象构造见 FUNC-0xd313e0）。
- `g._panic.argp` 调整是 Go 对 go/defer 包装的固定惯例（使 panic(...).argp 指向正确的调用帧、支持跨包装 recover）；其编译器内部动因属推断（B），控制流本身 E2 直证。分支两侧（panic nil、argp 匹配与否）最终都汇入同一间接调用 0xd31477。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| panic 帧检查 | 0xd3146e `MOV R12,[R14+0x20]`（R14=g）；0xd31475 TEST；0xd31499 `CMP qword [R12],R13` |
| argp 重定位 | 0xd3149f `MOV qword [R12],RSP` |
| 间接调用 run.func1 | 0xd31477/0xd3147b/0xd3147e/0xd31485 `CALL RBX`（DB CALL_INDIRECT @0xd31485） |
| 栈增长检查 | 0xd31460 头部 `CMP R12,RSP+…`/0xd31464 JBE → 0xd3148d CALL morestack |

## 并发面
运行于 newproc 创建的新栈；自身无共享状态访问（包装对象为独占分配）。无 P10 候选。

## 未决项
无（argp 动因推断已在上文标注 B 级）。
