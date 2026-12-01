# FUNC-0xd42520 — `app/internal/web/repository/api_repo/push_to_pingce_repo.getDomain`（pingce 域名常量助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain(c gin-core.Context) string`（DWARF 原型：void ...getDomain(Context c, string ~r0)；Golang info @0x21c9238。包内小写未导出助手） |
| 源位 | /go/src/app/internal/web/repository/api_repo/push_to_pingce_repo/repo_result.go:23（组表 DWARF decl 口径；伪代码头 Golang source 标注 :24，二者相差 1 行＝函数声明行与函数体行两种 DWARF 记法，无实质分歧，已声明） |
| 指令数 | 3（entry 0xd42520，排他端 0xd42525，body 5B；asm 头部标签 body_end(excl)=0xd42524 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xd42540，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条全 DETERMINED（1 个调用方，包内）：(*repo).PushToPingCe @0xd42700（0xd42660）；包外零入边（小写未导出） |
| 出边 | 0 条（XOR EAX,EAX / XOR EBX,EBX / RET，无任何调用、无栈扩容检查） |

## 语义（伪源码重建；反汇编+反编译一致，E2）
```go
// repo_result.go:23
func getDomain(c Context) string {
    return ""                                   // 0xd42520 XOR EAX,EAX（ptr=nil）；0xd42522 XOR EBX,EBX（len=0）；0xd42524 RET
}
```
- 返回值语义：恒返回空字符串（string 零值 {nil,0}），即 pingce 上行 API 域名取空、由调用方拼接相对路径 `/v1/openapi-pingce/third-pingce-data-add`（0x1120267，PushToPingCe 0xd42708/0xd4270f 处 LEA+MOV ESI,0x28）直连。
- 入参 `c`（Context 接口 {tab,data} 于 RBX/RCX）整体被忽略：伪代码仅 `c_spill` 声明、函数体为 ZEXT816(0)；3 条指令无寄存器读入。
- 与 pot_api_repo.getDomain（FUNC-0xd41760，75 指令带配置查表）同名不同形：本包无域名配置面，纯常量。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 返回空串 | 0xd42520 `XOR EAX,EAX`；0xd42522 `XOR EBX,EBX`；0xd42524 `RET` |
| 无栈扩容检查 | 3 条指令内无 LEA R12/CMP R12,[R14+0x10] 前导（3 指令逐查） |
| 调用方拼接相对路径 | 调用方 0xd42660：0xd42705 `MOV RCX,RBX`；0xd42708 `LEA RDI,[0x1120267]`；0xd4270f `MOV ESI,0x28`；0xd42719 CALL 0x459480（concatstring2） |

## 并发面（Go 专项）
- 无。3 条指令纯寄存器清零+返回，无任何内存写、无调用、无同步原语。

## 未决问题
- 无。语义完全确定（常量函数）。

## 证据分级
E1 symtab（函数名与调用方名）；E2 asm/伪代码逐坐标（全部 3 条指令）。§12 凭据自查：本函数导出件无线索命中（3 条指令，无数据引用）。
