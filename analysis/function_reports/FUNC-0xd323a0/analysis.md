# FUNC-0xd323a0 — `chat_service/entity.normalizeSecurityAction`（动作串归一助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func normalizeSecurityAction(action string) string`（DWARF 原型：void ...(string action, string ~r0)；包内小写未导出） |
| 源位 | /go/src/app/internal/web/service/chat_service/entity/param.go:268 |
| 指令数 | 17（entry 0xd323a0，排他端 0xd323de，body 62B=0x3E；asm 头部标签 body_end(excl)=0xd323dd 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=64（=0x40，pclntab 槽位口径 entry..next entry 0xd323e0，含对齐填充 2B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：selectSecurityAction @0xd32339（本包） |
| 出边 | 直呼 3 条：strings.TrimSpace(0x514780)@0xd323b3 / strings.ToUpper(0x512c80)@0xd323b8 / runtime.morestack_noctxt.abi0(0x471de0)@0xd323cd；间接 0 条 |

## 语义（伪源码重建；E2）
```go
// param.go:268
func normalizeSecurityAction(action string) string {
    return strings.ToUpper(strings.TrimSpace(action))
    // 0xd323ae 入参 action{RAX,RBX} 溢出 [RSP+0x20]（0xd323ae）→ 0xd323b3 CALL TrimSpace(0x514780)
    // 0xd323b8 CALL ToUpper(0x512c80)（串接上一返回值 RAX/RBX）→ 0xd323c2 RET
}
```
- 语义：TrimSpace 去首尾空白后 ToUpper 全大写；无其他变换、无错误路径、无分支（除 morestack 前导）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| TrimSpace | 0xd323b3 `CALL 0x514780` |
| ToUpper | 0xd323b8 `CALL 0x512c80` |
| 栈扩容 | 0xd323a0-0xd323a4 前导（CMP RSP,[R14+0x10] 形式）；0xd323c3-0xd323dc 慢路径 |

## 并发面（Go 专项）
- 无。两库函数调用，无状态（17 指令逐查）。

## 未决问题
- 无未决项（函数语义完全闭合）。

## 证据分级
E1 symtab（TrimSpace/ToUpper 目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 入边 3 出边）。
