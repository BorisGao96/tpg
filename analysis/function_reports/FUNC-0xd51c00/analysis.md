# FUNC-0xd51c00 — `so_model_repo.(*repo).GetResult.ClientRequestHeader.func4`（sse Header 注入选项闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func(*sse.Client)`（DWARF 原型：GetResult.ClientRequestHeader.func4(app/pkg/r3labs/sse.Client * c)） |
| 源位 | **/go/src/app/pkg/r3labs/sse/client.go:37（decl_file）**——decl_file 与归属包分叉（同 FUNC-0xd54800/FUNC-0xd51c80 判定，推断 B；身份按 binary_id+entry 归 so_model_repo） |
| 指令数 | 33（entry 0xd51c00，排他端 0xd51c7f，body 127B=0x7F；asm 头部标签 0xd51c7e 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=128（=0x80，pclntab 槽位口径 entry..next entry 0xd51c80，含对齐填充 1B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：堆上捕获闭包，由 FUNC-0xd4f680 GetResult @0xd4fefc opts[2] 装配（本地 funcval 槽 local_808 存 0xd51c00，捕获 {key.ptr@+8, key.len@+0x10, val.ptr@+0x18, val.len@+0x20}），经 sse.NewClient 选项循环间接调用（MOD-038 CALL RSI @0xd2d0d7）——如实声明 |
| 出边 | 直呼 3 条：0xd51c33→0x417e60 runtime.mapassign_faststr / 0xd51c51→0x473cc0 runtime.gcWriteBarrier2 / 0xd51c73→0x471d40 runtime.morestack.abi0；无间接 CALL |

## 语义（伪源码重建；asm+伪代码一致，E2）
```go
func(c *sse.Client) {                       // c 在 RAX，捕获上下文在 DX
    c.Headers["Content-Type"] = "application/json"
                                            // key={[DX+8],[DX+0x10]}；value={[DX+0x18],[DX+0x20]}
                                            // 0xd51c0e/0xd51c12 key；0xd51c1f MOV RBX,[RAX+0x40]=c.Headers；0xd51c2c LEA RAX,[0xf8c260]
                                            // 0xd51c33 CALL mapassign_faststr；0xd51c3d [RAX+8]=val.len；0xd51c65 [RAX]=val.ptr（写屏障 0xd51c51）
}
```
- 本实例捕获（父装配点 FUNC-0xd4f680）：key="Content-Type"（12B @0x10f9b9d）、val="application/json"（16B @0x10fe188）——注入 JSON 请求头。
- **与 FUNC-0xd51c80（func3）逐指令同构**（相同 body、不同捕获、不同 funcval 槽）；单函数内同构说明如上。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Headers map 读取 | 0xd51c1f MOV RBX,[RAX+0x40]；0xd51c2c LEA RAX,[0xf8c260] |
| mapassign | 0xd51c33 CALL 0x417e60；值写 0xd51c3d/0xd51c65 |
| 父装配实参 | "Content-Type" @0x10f9b9d(12B) / "application/json" @0x10fe188(16B)（ELF 直读） |

## 并发面（Go 专项）
同 FUNC-0xd51c80：构造期单线程写 Headers，运行期只读，创建序 happens-before；无静态竞争，不作 P10。

## 未决问题
无。

## 证据分级
E1 symtab；E2 asm/伪代码逐坐标；E3 DB 出边 3 条 DETERMINED；E5 ELF 直读（两字符串、map 类型）+ 父装配坐标互证。
