# FUNC-0xd51c80 — `so_model_repo.(*repo).GetResult.ClientRequestHeader.func3`（sse Header 注入选项闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(*sse.Client)`（DWARF 原型：GetResult.ClientRequestHeader.func3(app/pkg/r3labs/sse.Client * c)；closure 形参 RAX=receiver，捕获经 RDX 上下文） |
| 源位 | **/go/src/app/pkg/r3labs/sse/client.go:37（decl_file）**——decl_file 与归属包分叉（同 FUNC-0xd54800 判定：内联工厂闭包改名，推断 B；身份按 binary_id+entry 归 so_model_repo） |
| 指令数 | 33（entry 0xd51c80，排他端 0xd51cff，body 127B=0x7F；asm 头部标签 0xd51cfe 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=128（=0x80，pclntab 槽位口径 entry..next entry 0xd51d00，含对齐填充 1B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：堆上捕获闭包（funcval+上下文由 FUNC-0xd4f680 GetResult @0xd4ff3c opts[1] 装配：本地 funcval 槽 local_830 存 0xd51c80，捕获 {key.ptr@+8, key.len@+0x10, val.ptr@+0x18, val.len@+0x20}），经 sse.NewClient 选项循环 funcval 间接调用（MOD-038 CALL RSI @0xd2d0d7）——如实声明 |
| 出边 | 直呼 3 条：0xd51cb3→0x417e60 runtime.mapassign_faststr / 0xd51cd1→0x473cc0 runtime.gcWriteBarrier2 / 0xd51cf3→0x471d40 runtime.morestack.abi0；无间接 CALL |

## 语义（伪源码重建；asm+伪代码一致，E2）
```go
func(c *sse.Client) {                       // c 在 RAX，捕获上下文在 DX
    c.Headers["sid"] = requestId            // key={ [DX+8], [DX+0x10] }；value={ [DX+0x18], [DX+0x20] }
                                            // 0xd51c8e/0xd51c92 RCX/RDI=key{ptr,len}；0xd51c9f MOV RBX,[RAX+0x40]=c.Headers（map[string]string，MOD-038 布局 @0x40）
                                            // 0xd51cac LEA RAX,[0xf8c260]（map 类型描述符）；0xd51cb3 CALL mapassign_faststr
                                            // 0xd51cb8/0xd51ce5 值写 [RAX+8]=val.len / [RAX]=val.ptr（指针字带写屏障 0xd51cd1）
}
```
- 本实例捕获：父函数装配点 key="sid"（3B @0x10e9ef7 邻域，实际 GetResult @0xd4fe1c LEA "sid" 3B）+ val=intid.RequestIdString(c) 返回值（FUNC-0xd4f680 0xd4fe24 调用后装配）——即注入 HTTP 头 `sid: <请求ID>`。
- map 类型 0xf8c260=map[string]string（kind/size 直读），对应 sse.Client.Headers。
- **与 FUNC-0xd51c00（ClientRequestHeader.func4）逐指令同构**（相同 body，不同 ID/不同捕获：func4 注入 "Content-Type"）；单函数内同构说明如上，不设跨函数家族概括。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Headers map 读取 | 0xd51c9f MOV RBX,[RAX+0x40]；0xd51cac LEA RAX,[0xf8c260] |
| mapassign | 0xd51cb3 CALL 0x417e60；值写 0xd51cbd/+0xd51ce5 |
| 捕获布局 | 0xd51c8e/0xd51c92/0xd51ca3/0xd51c96 [DX+8/0x10/0x18/0x20] |
| 写屏障 | 0xd51cc8 CMP [0x22995e0],0；0xd51cd1 CALL 0x473cc0 |

## 并发面（Go 专项）
无 goroutine/锁/channel；Headers map 写发生于 NewClient 构造期（单线程），后续 HTTP 执行只读——构造写/运行读有创建序 happens-before；静态无竞争，不作 P10。

## 未决问题
无（"sid" 值的语义=请求链路追踪头，属 P08 API 映射观察项）。

## 证据分级
E1 symtab（mapassign_faststr）；E2 asm/伪代码逐坐标；E3 DB 出边 3 条 DETERMINED；E5 ELF 直读（map 类型 0xf8c260 kind/size）+ 父函数装配坐标（FUNC-0xd4f680）互证。
