# FUNC-0xd321c0 — `chat_service/entity.selectSecurityAction`（安全动作白名单匹配）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func selectSecurityAction(actions []string) string`（DWARF 原型：void ...([]string actions, string ~r0)；包内小写未导出） |
| 源位 | /go/src/app/internal/web/service/chat_service/entity/param.go:197 |
| 指令数 | 99（entry 0xd321c0，排他端 0xd3239d，body 477B=0x1DD；asm 头部标签 body_end(excl)=0xd3239c 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=480（=0x1E0，pclntab 槽位口径 entry..next entry 0xd323a0，含对齐填充 3B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：BuildSecurityTrace @0xd32069（本包） |
| 出边 | 直呼 4 条：duffzero 入口 0x47438b @0xd3220a / normalizeSecurityAction(0xd323a0)@0xd32339 / runtime.memequal(0x407780)@0xd32350 / runtime.morestack_noctxt.abi0(0x471de0)@0xd32384；间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// param.go:197
var candidates = [...]string{                 // 6 元素白名单，编译器常量折叠入栈帧 [RSP+0x48..0xa0]
    "REJECT",   // 0xd3221c LEA RCX,[0x10f298c] len 6   （E5：0x10f298c 直读 'REJECT'）
    "BLOCK",    // 0xd32231 LEA RCX,[0x10ef2d7] len 5   （E5 直读 'BLOCK'）
    "REVIEW",   // 0xd32246 LEA RCX,[0x10f2992] len 6   （E5 直读 'REVIEW'）
    "DATAMASK", // 0xd3225e LEA RCX,[0x10f5b6f] len 8   （E5 直读 'DATAMASK'）
    "OBSERVE",  // 0xd32276 LEA RCX,[0x10f4262] len 7   （E5 直读 'OBSERVE'）
    "PASS",     // 0xd32291 LEA RCX,[0x10ea9fb] len 4   （E5 直读 'PASS'）
}
func selectSecurityAction(actions []string) string {
    var candidate string                          // 0xd321ea-0xd3220a duffzero（入口 0x47438b，实测清零 37B 至 RET 0x4743b0，E5）
    for ci := 0; ci < 6; ci++ {                   // 外层候选循环：0xd322b3 CMP RDX,6；0xd322a9 RCX+=0x10 步进候选数组
        for ai := range actions {                 // 内层动作循环：0xd32320 CMP RBX,R9（len）；0xd322e9 RAX+=0x10
            n := normalizeSecurityAction(actions[ai])   // 0xd32339 CALL normalizeSecurityAction(0xd323a0)
            if n == candidates[ci] {              // 0xd32343 CMP RBX,RCX（len 相等）→ 0xd32350 CALL memequal(0x407780)
                return candidates[ci]             // 0xd32362-0xd3236c 返回候选串（RAX=ptr [RSP+0x30]，RBX=len [RSP+0x18]）
            }
        }
    }
    return ""                                     // 0xd322dc XOR EAX/XOR EBX；RET 0xd322e8（全部候选无一命中）
}
```
- 语义：按固定优先级顺序（REJECT > BLOCK > REVIEW > DATAMASK > OBSERVE > PASS）扫描 actions，对每个元素做 TrimSpace+ToUpper 归一（normalizeSecurityAction）后与候选逐一比较；任一 action 命中某候选即返回该候选串（原样大写形态）；六候选全不命中返回空串。优先级=候选数组顺序：先按候选序、后按 actions 序，首个命中者胜出。
- 候选数组由编译器折叠为栈上 [6]string 常量（0xd32213-0xd32298 逐元素写 [RSP+0x48+i*0x10]），非全局变量。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| duffzero 局部清零 | 0xd321ea `LEA RDI,[RSP+0x28]` → 0xd3220a CALL 0x47438b（duffzero 尾段入口，E5 逐指令实测 span 37B：0x47438b..0x4743b0 RET） |
| 6 候选写入 | 0xd32213/0xd3221c（REJECT）；0xd32228/0xd32231（BLOCK）；0xd3223d/0xd32246（REVIEW）；0xd32252/0xd3225e（DATAMASK）；0xd3226a/0xd32276（OBSERVE）；0xd32285/0xd32291（PASS）——[RSP+0x48..0xa0] 逐槽 |
| 外层循环 | 0xd322a0 `LEA RCX,[RSP+0x48]`；0xd322b3 `CMP RDX,6`；0xd322a9 `ADD RCX,0x10` |
| 内层循环+归一 | 0xd32320 `CMP RBX,R9`；0xd3232f 取元素；0xd32339 `CALL 0xd323a0` |
| 相等判定 | 0xd32343 `CMP RBX,RCX`（len）；0xd32350 `CALL 0x407780`（memequal）；0xd32355 `TEST AL` |
| 返回候选/空串 | 0xd32362-0xd32374（命中）；0xd322dc-0xd322e8（未命中 ""） |
| 栈扩容 | 0xd321c0-0xd321c9 前导；0xd32375-0xd32398 慢路径 |

## 并发面（Go 专项）
- 无。无锁/原子/goroutine/channel/defer/panic（99 指令逐查）；候选常量在栈帧内、无共享状态；normalizeSecurityAction 调用可能分配（ToUpper），无并发影响。

## 未决问题
1. 六候选大写动作与调用方（服务层/中间件）的动作枚举对应关系归 service 报告；本函数按坐标记录白名单事实。

## 证据分级
E1 DWARF（原型）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 入边 4 出边）；E5 ELF 数据直读（6 个候选字面量逐一读出、duffzero 入口 span 实测）。
