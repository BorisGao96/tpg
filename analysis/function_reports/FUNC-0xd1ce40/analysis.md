# FUNC-0xd1ce40 — `...adm_manage_api_entity.KeyInfoData.BehaviorAuditEnabled`（审计授权清单查询，值接收者）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (d KeyInfoData) BehaviorAuditEnabled() bool`（DWARF 原型 + RTTI：func (KeyInfoData) BehaviorAuditEnabled() bool；receiver d 按值 96B） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity/result.go:28（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS（手写方法，值接收者） |
| 指令数 | 48（entry 0xd1ce40，排他端 0xd1ceff，body 191B；pclntab 槽位 192B，含对齐填充 1B） |
| 入边 | DB CALL_DIRECT 入边=0（导出方法经 itab/方法值间接分发；指针接收者包装 FUNC-0xd1cfc0 内联本体后亦无直呼边）——接口分发形态，非缺口 |
| 出边 | 3 条 DETERMINED：runtime.duffcopy_004746ec @0xd1ce71（96B）、runtime.memequal @0xd1ced0、runtime.morestack_noctxt @0xd1cef5 |

## 结构事实（E5，_type 0x1090ba0 字段表 ELF 直读）
`adm_manage_api_entity.KeyInfoData`（96B）：OrgId string@0、RateLimit []KeyInfoRateLimit@16、ModelMapping map[string]string@40、SafeReplyMode string@48、SafeReplyEnabled bool@64、HistorySafety bool@65、EnableAddLocationPostfix bool@66、BasicAuthorizations []string@72。本方法消费 `BasicAuthorizations []string`（偏移 72）。

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// result.go:28
func (d KeyInfoData) BehaviorAuditEnabled() bool {
    _ = d                                   // 0xd1ce5a LEA RDI,[RSP+0x30]；0xd1ce71 CALL duffcopy_004746ec（E5：入口 0x4746ec 逐块解码 6×16B=恰 96B 接收者副本）
    if d.BasicAuthorizations == nil {       // 0xd1ce7a MOV RDX,[RSP+0x78]（副本基 [RSP+0x30]+偏移 0x48=72=BasicAuthorizations.ptr）；0xd1ce80 TEST；0xd1ce83 JZ
        return true                         // 0xd1ce96 MOV EAX,1（nil → 恒启用）
    }
    n := len(d.BasicAuthorizations)         // 0xd1ce85 MOV RSI,[RSP+0x80]（+0x50=80=len）
    for i, s := range d.BasicAuthorizations {   // 0xd1ceab CMP RAX,RSI；0xd1cea4 ADD RDX,0x10（元素步长 16B=string 头）
        if len(s) == 14 && s == "behavior_audit" {  // 0xd1ceb0 CMP qword [RDX+8],0xe；0xd1cec4 LEA RBX,[0x10fc293]；0xd1cecb MOV ECX,0xe；0xd1ced0 CALL memequal（"behavior_audit" 14B，E5 直读）
            return true                      // 0xd1ceea MOV EAX,1
        }
    }
    return false                             // 0xd1cef1 XOR EAX,EAX
}
```
- 返回语义：`BasicAuthorizations` 为**审计授权白名单**——切片为 nil（未配置）时默认启用行为审计；非 nil 时仅当清单含 "behavior_audit" 才启用，否则禁用。注意反向形态：**清单非 nil 且不含该串 → false**（P07 重建须保留 nil-default-allow 语义）。
- 值接收者：96B 结构副本进栈（duffcopy E5 实测 96B），修改副本不影响调用方。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 96B 接收者副本 | 0xd1ce5a `LEA RDI,[RSP+0x30]`；0xd1ce71 CALL 0x4746ec（duffcopy 入口逐块 6×16B=96B，E5） |
| BasicAuthorizations 读取 | 0xd1ce7a `MOV RDX,[RSP+0x78]`（0x78−0x30=0x48=72）；0xd1ce85 `MOV RSI,[RSP+0x80]` |
| nil→true 分支 | 0xd1ce80 `TEST RDX,RDX`；0xd1ce83 `JZ 0xd1ce96`；0xd1ce96 `MOV EAX,0x1` |
| 白名单匹配 | 0xd1ceb0 `CMP qword [RDX+8],0xe`；0xd1cec4 `LEA RBX,[0x10fc293]`（"behavior_audit"，E5）；0xd1ced0 CALL 0x407780 |
| 循环/出口 | 0xd1ceab `CMP RAX,RSI`；0xd1ceea true；0xd1cef1 false |
| 栈扩容 | 0xd1ce40-0xd1ce49 前导；0xd1cef5-0xd1cefa 慢路径 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/defer/panic（48 指令逐查）。接收者为调用方传入副本，BasicAuthorizations 底层数组为共享只读读——无写，无竞态。

## 未决问题
1. BasicAuthorizations 的生产/消费链（谁写入、谁调用本方法）属模块内后续函数（本报告不跨函数概括）。

## 证据分级
E1 DWARF（result.go:28、方法表 0x1090ba0）；E2 asm/伪代码逐坐标；E3 DB 出边；E5 ELF 直读（"behavior_audit" 字节、duffcopy 96B 实测、KeyInfoData 字段表）。
