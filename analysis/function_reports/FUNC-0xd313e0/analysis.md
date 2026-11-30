# FUNC-0xd313e0 — `sse.(*Stream).run`（泵 goroutine 启动器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (str *Stream) run()`（DWARF 原型：void run(Stream * str)；RTTI 方法表 @*sse.Stream） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:50 |
| 指令数 | 29（entry 0xd313e0，排他端 0xd31452，body 114B；asm 头部 body_end(excl) 0xd31451=含端口径；pclntab 槽位 128B 含填充） |
| 入边 | 1：(*Server).CreateStream @0xd30920（DB CALL_DIRECT） |
| 出边 | 4 条全 CALL_DIRECT：runtime.newobject @0xd313fa、runtime.gcWriteBarrier1 @0xd31424、runtime.newproc @0xd31435、runtime.morestack_noctxt @0xd31446 |

## 语义（伪源码重建；funcval 链 ELF 直读自证，E5）
```go
func (str *Stream) run() {
    go func() { /* FUNC-0xd317a0：事件泵主循环 */ }()
    // 编译器两级包装：
    // 0xd313f3 newobject(struct{F uintptr; X0 funcval; X1 *Stream} 类型 @0x1002480, size 24)
    // 0xd313ff [obj+0x00]=0xd31460（F=run.func2 蹦床）
    // 0xd31409 [obj+0x08]=0x19bfcc8（X0=静态 funcval，ELF 直读内容=0xd317a0=run.func1）
    // 0xd31431 [obj+0x10]=str（X1=接收者）
    // 0xd31435 newproc(obj) → 新 goroutine 从 run.func2 进入
}
```

## 协议语义
Stream 生命周期的心跳起点：Server.CreateStream 装配完 Stream 后调用本方法，把事件泵闭包（run.func1，stream.go:51）挂上新 goroutine。泵闭包无捕获变量（static funcval），接收者 str 经包装对象的 X1 槽传递。此后 Stream 的 register/deregister/event/quit 四 channel 即活跃（见 FUNC-0xd317a0）。

## Go 专项（goroutine/闭包蹦床）
- **两级启动结构**（E2 直证）：`go` 语句编译为 newproc(蹦床对象)；蹦床 run.func2（DWARF 名 run.func2，源位同 :51，编译器生成包装）先按需调整 `g._panic.argp`（0xd31475/0xd3149d-0xd3149f，跨 go 边界的 recover 支持惯例，目的为编译器实现推断 B 级），再以 RDX=X0 funcval、RAX=X1=str 间接调用真正的泵闭包 run.func1（0xd31477-0xd31485 `CALL RBX`）。
- 对 run.func1 的唯一直呼链：run.func2（CALL_INDIRECT，DB 边）；run.func1 本身 CALL_DIRECT 入边=0，与其"仅经 funcval 进入"的形态一致。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 包装对象类型（size 24, kind=25 Struct） | 0xd313f3 `LEA RAX,[0x1002480]` → 0xd313fa CALL newobject（ELF rtype 直读） |
| F 槽=run.func2 | 0xd313ff `LEA RCX,[0xd31460]`；0xd31406 存储 |
| X0 槽=静态 funcval→run.func1 | 0xd31409 `LEA RCX,[0x19bfcc8]`；0x19bfcc8 内容=0xd317a0（.rodata 直读） |
| X1 槽=接收者 | 0xd31431 `[RAX+0x10]=str` |
| goroutine 启动 | 0xd31435 CALL newproc |

## 并发面
本函数是 MOD-038 服务端并发模型的**分叉点**：CreateStream（HTTP handler goroutine）在此把控制权移交给每 Stream 一条的泵 goroutine；移交后 Stream 的可变状态（subscribers 切片、Eventlog、subscriberCount 之外的字段）归泵单线程所有。无锁操作，无 P10 候选。

## 未决项
1. run.func2 内 `g._panic.argp` 调整的精确编译器动因（go 包装对 recover 的支持）为推断（B 级）；蹦床的控制流与调用目标为直接证据（A 级）。
