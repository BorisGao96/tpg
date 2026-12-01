# FUNC-0xd1cca0 — `app/internal/web/service/audio_service/entity.init`（audioTypeMap 包级初始化）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func init()`（DWARF 原型：void entity.init(void)；Golang source param.go:13；无参无返回） |
| 源位 | /go/src/app/internal/web/service/audio_service/entity/param.go:13（DWARF decl 与伪代码头一致，无双口径分歧） |
| 类别 | PROJECT_BUSINESS（包级 init，手写初始化逻辑） |
| 指令数 | 32（entry 0xd1cca0，排他端 0xd1cd2b，body 139B；asm 头部 body_end(excl)=0xd1cd2a 为导出器 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=160（pclntab 槽位口径 entry..next entry 0xd1cd40，含对齐填充 21B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图入边=0（init 由 runtime inittask 链经数据引用进入，无调用边；非缺口） |
| 出边 | 直呼 4 条全 DETERMINED：runtime.makemap_small(0x412de0) @0xd1ccae / runtime.mapassign_faststr(0x417e60) @0xd1ccce / runtime.gcWriteBarrier3(0x473ce0) @0xd1ccee / runtime.morestack_noctxt.abi0(0x471de0) @0xd1cd21；间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// param.go:13
var audioTypeMap = map[string]string{}   // 包级全局，符号槽 [0x22623a0]

func init() {
    m := make(map[string]string)                                   // 0xd1ccae CALL makemap_small
    key := "/v1/audio/speech"                                      // 0xd1ccbb LEA RCX,[0x10fe788]；0xd1ccc2 MOV EDI,0x10（16B，E5 直读逐字核对）
    m[key] = "speech"                                              // 0xd1ccc7 LEA RAX,[0xf8c260]（map[string]string 类型描述符，E5 直读 Kind=0x35 name=map[string]string）
                                                                   // 0xd1ccce CALL mapassign_faststr → 值槽 RAX
                                                                   // 0xd1ccd3 MOV qword [RAX+8],0x6（值 len=6）；0xd1cd0a LEA RDX,[0x10f2938]；0xd1cd11 MOV [RAX],RDX（值 ptr，"speech" 6B，E5 直读）
    audioTypeMap = m                                               // 0xd1cd14 MOV qword [0x22623a0],RCX（全局槽写入；0xd1ccdb CMP [0x22995e0],0 写屏障门 → 0xd1ccee CALL gcWriteBarrier3）
}
```
- 语义：包初始化把 `audioTypeMap` 置为单键映射 `"/v1/audio/speech" → "speech"`（音频端点→音频类型名），供 entity 包其余函数按端点查类型（本函数不消费，仅生产）。
- map 键/值均为 string；类型描述符 0xf8c260（size=8，Kind=0x35=21|directIface，name=map[string]string，E5 ELF 直读）。
- 写屏障路径：0xd1ccdb 检查 gcphase 标志 0x22995e0，非零走 0xd1cceb-0xd1cd06 gcWriteBarrier3（三字缓冲经 R11）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| map 构造 | 0xd1ccae CALL 0x412de0（makemap_small） |
| 键常量 | 0xd1ccbb `LEA RCX,[0x10fe788]` + 0xd1ccc2 `MOV EDI,0x10`（"/v1/audio/speech" 16B，E5） |
| map 类型 | 0xd1ccc7 `LEA RAX,[0xf8c260]`（E5 直读 name=map[string]string） |
| 赋值 | 0xd1ccce CALL 0x417e60（mapassign_faststr） |
| 值常量 | 0xd1ccd3 `MOV qword [RAX+8],0x6`；0xd1cd0a `LEA RDX,[0x10f2938]`；0xd1cd11 `MOV [RAX],RDX`（"speech" 6B，E5） |
| 全局落槽 | 0xd1cd14 `MOV qword [0x22623a0],RCX`；写屏障 0xd1ccdb/0xd1cceb |
| 栈扩容 | 0xd1cca0-0xd1cca6 前导；0xd1cd21-0xd1cd26 慢路径 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁。init 由 runtime 单线程启动序列调用，无共享竞态；写屏障仅 GC 染色，非同步原语。

## 未决问题
1. audioTypeMap 的消费方（entity 包其余函数按 key 取值处）不在本函数范围，属 MOD-032 模块内后续补全（本报告不跨函数概括）。

## 证据分级
E1 symtab/段表（调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（出边 4 条 DETERMINED、入边 0 为 init 引用形态）；E5 ELF 数据直读（键/值字符串字节、map[string]string 类型描述符 0xf8c260）。
