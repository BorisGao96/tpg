# FUNC-0xd31740 — `sse.(*Stream).addSubscriber.func1`（OnSubscribe 回调蹦床）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 编译器生成包装，`func1(void)`（DWARF 原型：void addSubscriber.func1(void)；closure） |
| 源位 | /go/src/app/pkg/r3labs/sse/stream.go:123（go 语句行，编译器生成代码继承源位置） |
| 指令数 | 25（entry 0xd31740，排他端 0xd3178d，body 77B；asm 头部 body_end(excl) 0xd3178c=含端口径；pclntab 槽位 96B 含填充） |
| 入边 | 0 条 CALL_DIRECT——由 runtime.newproc 以 funcval 进入（FUNC-0xd31560 @0xd316f1，F 槽=0xd31740） |
| 出边 | 2：**CALL_INDIRECT @0xd3176d**（经 X0 funcval 调 OnSubscribe 回调）+ runtime.morestack @0xd31775 |

## 语义（伪源码重建；E2）
```go
// func1(context=RDX=包装对象{F; X0=OnSubscribe funcval; X1=ID string; X2=sub})：
R12 = g._panic                        // 0xd3174e
if R12 != nil && R12.argp == &frame { // 0xd3177c-0xd31785（R13=&RSP+0x28）
    R12.argp = RSP                     // 0xd31787 —— panic 帧指针跨 go 边界重定位
}
RSI = context.X0                      // 0xd31757 [RDX+0x8]（OnSubscribe funcval）
RAX = context.X1.ptr                  // 0xd3175b [RDX+0x10]（ID string ptr）
RBX = context.X1.len                  // 0xd3175f [RDX+0x18]（ID len）
RCX = context.X2                      // 0xd31763 [RDX+0x20]（sub）
RDI = *RSI；RDX = RSI                 // 0xd31767/0xd3176a
CALL RDI                              // 0xd3176d —— OnSubscribe(ID string, sub *Subscriber)（Go ABI：RAX/RBX=string，RCX=*Subscriber，RDX=funcval 上下文）
```

## Go 专项
`go str.OnSubscribe(str.ID, sub)` 的编译器两级包装之一（与 run.func2/addSubscriber 场景同构，另见 FUNC-0xd31e20）：newproc 需要无参 funcval，编译器以 {F; X0; X1(2字); X2} 包装桥接函数值调用参数；argp 调整为跨 go 边界 recover 支持惯例（动因推断 B 级）。被调方 OnSubscribe 为业务注入函数值，本蹦床不感知其身份（接口分发的间接性在此固化）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| panic 帧检查/重定位 | 0xd3174e `MOV R12,[R14+0x20]`；0xd31781 `CMP qword [R12],R13`；0xd31787 `MOV qword [R12],RSP` |
| 参数装配 | 0xd31757/0xd3175b/0xd3175f/0xd31763 |
| 间接调用 | 0xd3176d `CALL RDI`（DB CALL_INDIRECT） |

## 并发面
运行于 newproc 新 goroutine；包装对象独占分配，回调体由业务方定义（二进制内不可见其副作用）。无 P10 候选。

## 未决项
无。
