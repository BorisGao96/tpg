# FUNC-0xd56640 — `app/internal/web/repository/api_repo/vector_model_repo.getDomain`（vector 域名常量助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain() string`（DWARF 原型：void ...getDomain(string ~r0)＝无入参一返回值；Golang stacktrace 签名 func ...getDomain() ???；Golang info @0x21cac08。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/vector_model_repo/repo_result.go:33（组表 DWARF decl 口径；伪代码头 Golang source 标注 :34，二者相差 1 行＝函数声明行与函数体行两种 DWARF 记法，无实质分歧，已声明） |
| 指令数 | 3（entry 0xd56640，排他端 0xd56645，body 5B；asm 头部标签 body_end(excl)=0xd56644 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xd56660，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（同一调用方两个调用点，包内）：(*repo).GetResult @0xd56e83 与 @0xd56f08（0xd56780）；包外零入边（小写未导出） |
| 出边 | 0 条（XOR EAX,EAX / XOR EBX,EBX / RET，无任何调用、无栈扩容检查） |

## 语义（伪源码重建；反汇编+反编译一致，E2）
```go
// repo_result.go:33
func getDomain() string {
    return ""                                   // 0xd56640 XOR EAX,EAX（ptr=nil）；0xd56642 XOR EBX,EBX（len=0）；0xd56644 RET
}
```
- 返回值语义：恒返回空字符串（string 零值 {nil,0}），即 vector model 审校 API 域名取空。调用方 (*repo).GetResult 在两处调用本函数：第一处拼 `/v1/intervene/moderations`（0x110a9f4，25B，0xd56e8b/0xd56e92）后写入 apiMap["360GPT_S2_V9"]（0xd56ecd mapassign），第二处再拼同一路径作为 mapaccess2 未命中时的兜底 rawurl（0xd56f10/0xd56f17→0xd56f21 concatstring2→0xd56f3b mapaccess2 CMOVNZ 选择）。
- 与 pot_api_repo.getDomain（FUNC-0xd41760，带配置查表）同名不同形：本包域名恒空、实际上游地址由 GetResult 内静态 apiMap（beta 环境 URL，形状记录见 FUNC-0xd56780 §12 段）提供。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 返回空串 | 0xd56640 `XOR EAX,EAX`；0xd56642 `XOR EBX,EBX`；0xd56644 `RET` |
| 无栈扩容检查 | 3 条指令内无 LEA R12/CMP R12,[R14+0x10] 前导（3 指令逐查） |
| 调用点 1（apiMap 默认值） | 0xd56780：0xd56e83 CALL 0xd56640；0xd56e8b `LEA RDI,[0x110a9f4]`；0xd56e92 `MOV ESI,0x19`；0xd56ea0 CALL 0x459480（concatstring2） |
| 调用点 2（兜底 rawurl） | 0xd56f08 CALL 0xd56640；0xd56f10 `LEA RDI,[0x110a9f4]`；0xd56f17 `MOV ESI,0x19`；0xd56f21 CALL 0x459480 |

## 并发面（Go 专项）
- 无。3 条指令纯寄存器清零+返回，无任何内存写、无调用、无同步原语。

## 未决问题
- 无。语义完全确定（常量函数）。

## 证据分级
E1 symtab（函数名与调用方名）；E2 asm/伪代码逐坐标（全部 3 条指令）。§12 凭据自查：本函数导出件无线索命中（3 条指令，无数据引用）。
