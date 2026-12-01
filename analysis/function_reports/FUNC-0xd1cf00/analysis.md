# FUNC-0xd1cf00 — `...adm_manage_api_entity.KeyInfoData.ContentAuditEnabled`（审计授权清单查询，值接收者）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (d KeyInfoData) ContentAuditEnabled() bool`（DWARF 原型 + RTTI：func (KeyInfoData) ContentAuditEnabled() bool） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity/result.go:32（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS（手写方法，值接收者） |
| 指令数 | 48（entry 0xd1cf00，排他端 0xd1cfbf，body 191B；asm 头部标签 body_end(excl)=0xd1cfbe 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 192B（function_master.function_size 口径），含对齐填充 1B） |
| 入边 | DB CALL_DIRECT 入边=0（导出方法经 itab/方法值间接分发；指针接收者包装 FUNC-0xd1d100 内联本体后亦无直呼边）——接口分发形态，非缺口 |
| 出边 | 3 条 DETERMINED：runtime.duffcopy_004746ec @0xd1cf31（96B）、runtime.memequal @0xd1cf90、runtime.morestack_noctxt @0xd1cfb5 |

## 结构事实（E5，同 FUNC-0xd1ce40 的 KeyInfoData 字段表）
本方法消费 `BasicAuthorizations []string`（偏移 72），匹配串为 "content_audit"（13B @0x10fb3c3，E5 直读）。

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// result.go:32
func (d KeyInfoData) ContentAuditEnabled() bool {
    _ = d                                   // 0xd1cf1a LEA RDI,[RSP+0x30]；0xd1cf31 CALL duffcopy_004746ec（96B 副本，E5）
    if d.BasicAuthorizations == nil {       // 0xd1cf3a MOV RDX,[RSP+0x78]；0xd1cf40 TEST；0xd1cf43 JZ
        return true                         // 0xd1cf56 MOV EAX,1
    }
    n := len(d.BasicAuthorizations)         // 0xd1cf45 MOV RSI,[RSP+0x80]
    for i, s := range d.BasicAuthorizations {   // 0xd1cf6b CMP RAX,RSI；0xd1cf64 ADD RDX,0x10
        if len(s) == 13 && s == "content_audit" {   // 0xd1cf70 CMP qword [RDX+8],0xd；0xd1cf84 LEA RBX,[0x10fb3c3]；0xd1cf8b MOV ECX,0xd；0xd1cf90 CALL memequal
            return true                      // 0xd1cfaa MOV EAX,1
        }
    }
    return false                             // 0xd1cfb1 XOR EAX,EAX
}
```
- 与 FUNC-0xd1ce40 同构（同一方法模板，仅匹配串 14B→13B 与源行 28→32 不同），逐指令独立核对：结构事实 nil-default-allow 白名单语义一致（非 nil 且不含 "content_audit" → false）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 96B 接收者副本 | 0xd1cf1a `LEA RDI,[RSP+0x30]`；0xd1cf31 CALL 0x4746ec |
| BasicAuthorizations 读取 | 0xd1cf3a `MOV RDX,[RSP+0x78]`；0xd1cf45 `MOV RSI,[RSP+0x80]` |
| nil→true 分支 | 0xd1cf40 `TEST`；0xd1cf43 `JZ`；0xd1cf56 `MOV EAX,0x1` |
| 白名单匹配 | 0xd1cf70 `CMP qword [RDX+8],0xd`；0xd1cf84 `LEA RBX,[0x10fb3c3]`（"content_audit"，E5）；0xd1cf90 CALL 0x407780 |
| 循环/出口 | 0xd1cf6b `CMP RAX,RSI`；0xd1cfaa true；0xd1cfb1 false |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/defer/panic；只读遍历副本，无竞态。

## 未决问题
1. 同 FUNC-0xd1ce40（BasicAuthorizations 生产/消费链模块内后续）。

## 证据分级
E1 DWARF（result.go:32）；E2 asm/伪代码逐坐标；E3 DB 出边；E5 ELF 直读（"content_audit" 字节、duffcopy 96B、KeyInfoData 字段表）。
