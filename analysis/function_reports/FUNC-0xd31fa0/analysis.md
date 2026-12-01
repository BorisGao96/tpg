# FUNC-0xd31fa0 — `chat_service/entity.BuildSecurityTrace`（安全审计轨迹构建）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func BuildSecurityTrace(content *ContentSecurityTraceStruct, behavior *BehaviorSecurityTraceStruct) *SecurityTraceStruct`（DWARF 原型：void ...(ContentSecurityTraceStruct * content, BehaviorSecurityTraceStruct * behavior, SecurityTraceStruct * ~r0)；Golang info @0x21c81a0 "Flags: []"；包内导出函数） |
| 源位 | /go/src/app/internal/web/service/chat_service/entity/param.go:182 |
| 指令数 | 143（entry 0xd31fa0，排他端 0xd321aa，body 522B=0x20A；asm 头部标签 body_end(excl)=0xd321a9 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=544（=0x220，pclntab 槽位口径 entry..next entry 0xd321c0，含对齐填充 22B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（跨包）：chat_service（FUNC-0xe19380）@0xe19fe0、router/middleware（FUNC-0xe592a0）@0xe59d8e |
| 出边 | 直呼 4 条：selectSecurityAction(0xd321c0)@0xd32069 / runtime.newobject(0x412380)@0xd3214f / runtime.gcWriteBarrier1(0x473ca0)@0xd3216d / runtime.morestack_noctxt.abi0(0x471de0)@0xd32196；间接 0 条 |

## 语义（伪源码重建；反汇编+反编译一致，E2）
```go
// param.go:182
func BuildSecurityTrace(content *ContentSecurityTraceStruct, behavior *BehaviorSecurityTraceStruct) *SecurityTraceStruct {
    sens := ""                                    // 0xd31fb2 TEST RAX,RAX（content）；JZ 清零
    if content != nil { sens = content.SensitiveSuggest }       // 0xd31fb7/0xd31fbb 取 content+0x20(ptr)/+0x28(len)
    pre := ""; post := ""
    if behavior != nil && behavior.PreTool != nil {             // 0xd31fcb MOV RDI,[RBX]（behavior+0x0=PreTool）；0xd31fce TEST
        pre = behavior.PreTool.Action             // 0xd31fd3/0xd31fd6 取 PreTool+0x0/+0x8（Action string）
    }
    if behavior != nil && behavior.PostTool != nil {            // 0xd3200c MOV R9,[RBX+0x8]（behavior+0x8=PostTool）；0xd32010 TEST
        post = behavior.PostTool.Action           // 0xd32015/0xd32018 取 PostTool+0x0/+0x8
    }
    finalAction := selectSecurityAction([]string{sens, pre, post})
                                                  // 0xd3202c-0xd32057 三元素 [3]string 数组写入 [RSP+0x48..0x70]（XMM15 清零后逐槽 MOV）
                                                  // 0xd3205c LEA RAX,[RSP+0x48]；EBX=RCX=3 → 0xd32069 CALL selectSecurityAction(0xd321c0)
    if finalAction == "" { return nil }           // 0xd3206e TEST RBX,RBX（len）；0xd32071 JZ → 0xd32102 XOR EAX; RET（返回 nil，0xd32109）
    lv1 := 0
    if content != nil { lv1 = content.RiskLevel }               // 0xd32085 MOV RCX,[content+0x30]
    lv2 := 0
    if behavior != nil && behavior.PreTool != nil { lv2 = behavior.PreTool.RiskLevel }   // 0xd320b0 MOV RSI,[PreTool+0x38]
    lv3 := 0
    if behavior != nil && behavior.PostTool != nil { lv3 = behavior.PostTool.RiskLevel } // 0xd320d3 MOV RDX,[PostTool+0x38]
    minLevel := 0
    for i := 0; i < 3; i++ {                      // 循环 0xd32110 CMP RCX,3 / 0xd32116 取 [RSP+RCX*8+0x28]
        lv := levels[i]
        if lv == 0 { continue }                   // 0xd32120 TEST RSI；0xd32123 JNZ；0 → 保持 min
        if minLevel == 0 || lv < minLevel { minLevel = lv }     // 0xd3212a TEST RDX；0xd3212d JZ 取值；0xd3212f CMP RDX,RSI；0xd32132 JG 保持；否则 min=lv
    }
    t := new(SecurityTraceStruct)                 // 0xd32148 LEA RAX,[0xfee7e0]（rtype，E5 直读 name=...entity.SecurityTraceStruct size=24）→ 0xd3214f CALL newobject
    t.FinalAction = finalAction                   // 0xd32154/0xd32159 写 +0x0(ptr)/+0x8(len)；写屏障 0xd3215d-0xd3217a
    t.FinalRiskLevel = minLevel                   // 0xd3217d/0xd32182 写 +0x10
    return t
}
```
- 语义：从内容安全结果（SensitiveSuggest）与行为安全结果（PreTool/PostTool 的 Action）拼 3 元素候选，经 selectSecurityAction 白名单匹配出 finalAction；无匹配（空串）返回 nil。命中则按三级 RiskLevel 取「非零最小值」为 FinalRiskLevel（全零→0），组装 SecurityTraceStruct{FinalAction string @0x0, FinalRiskLevel int @0x10} 返回。
- 结构体偏移实测（E2）：ContentSecurityTraceStruct.SensitiveSuggest @+0x20（string）、.RiskLevel @+0x30（int）；BehaviorSecurityTraceStruct.PreTool @+0x0、.PostTool @+0x8（*BehaviorSecurityItemTraceStruct）；BehaviorSecurityItemTraceStruct.Action @+0x0（string）、.RiskLevel @+0x38（int）；SecurityTraceStruct.FinalAction @+0x0、.FinalRiskLevel @+0x10。
- minLevel 循环语义与伪代码一致（0xd3210a-0xd32137 逐坐标）：0 值不参与，取非零最小；全 0 结果 0。
- 源局部变量名（Ghidra DWARF 解析）：`finalAction`、`minLevel`、`level`。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| content 空守卫与 SensitiveSuggest | 0xd31fb2 `TEST RAX,RAX`；0xd31fb7/0xd31fbb +0x20/+0x28 |
| PreTool/PostTool 取 Action | 0xd31fcb-0xd31fd6（PreTool）；0xd3200c-0xd3202c（PostTool） |
| [3]string 组装 | 0xd3202c-0xd3205c（XMM15 清零 + 6 次 MOV） |
| selectSecurityAction 调用 | 0xd32061 `MOV EBX,3`；0xd32069 `CALL 0xd321c0` |
| 空 finalAction 早退 | 0xd3206e-0xd32071；0xd32102 `XOR EAX,EAX`；RET 0xd32109 |
| 三级 RiskLevel 读取 | content+0x30 @0xd32085；PreTool+0x38 @0xd320b0；PostTool+0x38 @0xd320d3 |
| minLevel 循环 | 0xd3210a `INC RCX`；0xd32110 `CMP RCX,3`；0xd32116 取元素；0xd3212f `CMP RDX,RSI`；0xd32132 `JG` |
| SecurityTraceStruct 构造 | 0xd32148 LEA 0xfee7e0 → 0xd3214f newobject；+0x0/+0x8 @0xd32154-0xd3217a（写屏障）；+0x10 @0xd32182 |
| 栈扩容 | 0xd31fa0-0xd31fa8 前导；0xd3218c-0xd321a9 慢路径 |

## 并发面（Go 专项）
- 无。无锁/原子/goroutine/channel/defer/panic（143 指令逐查）；纯输入→输出变换，不触碰共享状态；返回新分配对象（newobject）。

## 未决问题
1. selectSecurityAction 白名单语义归 FUNC-0xd321c0 报告（本函数仅记录调用关系）。
2. SecurityTraceStruct 的 DWARF 字段名 FinalAction/FinalRiskLevel 来自 Ghidra 类型应用（E1），字段 json tag 等细节未展开（类型侧归 entity 模块类型报告）。

## 证据分级
E1 DWARF（原型、局部名、rtype 0xfee7e0 名称）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 条 DETERMINED 入边 + 4 条直呼出边）；E5 rtype 0xfee7e0 名称/尺寸直读。
