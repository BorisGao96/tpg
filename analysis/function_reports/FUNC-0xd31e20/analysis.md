# FUNC-0xd31e20 — `sse.(*Stream).run.func1.1`（OnUnsubscribe 回调蹦床）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 编译器生成包装，`func1.1(void)`（DWARF 原型：void run.func1.1(void)；Golang signature 标注 closure/method 形态） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:69（run.func1 内 go 语句行，编译器生成代码继承源位置） |
| 指令数 | 25（entry 0xd31e20，排他端 0xd31e6d，body 77B；asm 头部 body_end(excl) 0xd31e6c=含端口径；pclntab 槽位 96B 含填充） |
| 入边 | 0 条 CALL_DIRECT——由 runtime.newproc 以 funcval 进入（FUNC-0xd317a0 @0xd31d60，F 槽=0xd31e20 @0xd31ce5） |
| 出边 | 2：**CALL_INDIRECT @0xd31e4d**（经 X0 funcval 调 OnUnsubscribe 回调）+ runtime.morestack @0xd31e55 |

## 语义（伪源码重建；E2）
```go
// func1.1(context=RDX=包装对象{F; X0=OnUnsubscribe funcval; X1=ID string; X2=sub})：
R12 = g._panic                         // 0xd31e2e
if R12 != nil && R12.argp == &frame {  // 0xd31e5c-0xd31e65（R13=&RSP+0x28）
    R12.argp = RSP                      // 0xd31e67 —— panic 帧指针跨 go 边界重定位
}
RSI = context.X0                       // 0xd31e37 [RDX+0x8]（Stream.OnUnsubscribe funcval，DWARF 字段 @128）
RAX = context.X1.ptr                   // 0xd31e3b [RDX+0x10]
RBX = context.X1.len                   // 0xd31e3f [RDX+0x18]
RCX = context.X2                       // 0xd31e43 [RDX+0x20]
RDI = *RSI；RDX = RSI                  // 0xd31e47/0xd31e4a
CALL RDI                               // 0xd31e4d —— OnUnsubscribe(ID string, sub *Subscriber)
```

## Go 专项
与 FUNC-0xd31740（addSubscriber.func1）逐指令同构的 `go str.OnUnsubscribe(str.ID, subscriber)` 编译器蹦床（包装对象在 run.func1 @0xd31ce0 构造，newproc @0xd31d60）。argp 调整动因为编译器实现推断（B 级）。DWARF 中 Stream 的回调字段名为 **OnUnsubscribe**（@0x80，func(string, *Subscriber) <0x1735b4>）——语义上是"退订回调"。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| panic 帧检查/重定位 | 0xd31e2e/0xd31e61 `CMP qword [R12],R13`；0xd31e67 `MOV qword [R12],RSP` |
| 参数装配 | 0xd31e37/0xd31e3b/0xd31e3f/0xd31e43 |
| 间接调用 | 0xd31e4d `CALL RDI`（DB CALL_INDIRECT） |

## 并发面
运行于 newproc 新 goroutine；包装对象独占分配（run.func1 每次 deregister 处理时新分配），回调副作用由业务方定义。无 P10 候选。

## 未决项
无。
