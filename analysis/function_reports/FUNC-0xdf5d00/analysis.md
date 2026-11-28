# FUNC-0xdf5d00 — `(*service).reportToolCallMessages`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) reportToolCallMessages(c core.Context, messages []Message)`（DWARF 原型 3 参；Ghidra 栈布局：messages.array@in_RDI? 实参 RDI=len/RSI=ptr 交错，以 asm 寄存器序为准） |
| 源位 | service_completions.go:236 |
| 指令数 | 205（entry 0xdf5d00，body_end(excl) 0xdf613f，body 1087B；槽位 1088B） |
| 调用方 | Completions @0xdf57fa（唯一 DB 入边） |

## 语义（伪源码 E2）
```go
func (s *service) reportToolCallMessages(c core.Context, messages []Message) {
    lastToolIdx := -1
    for i := len(messages) - 1; i >= 0; i-- {
        if messages[i].Role == "tool" { lastToolIdx = i; break }     // len4+"tool" 直比
    }
    if lastToolIdx < 1 { return }                                     // 需存在 tool 前一条消息
    postTool := new(entity.BehaviorSecurityItemTraceStruct)
    postTool.Payload = messages[lastToolIdx-1 : lastToolIdx+1 : len(messages)]  // len=2，cap 至尾部
    if !util.ContextIsNil(c) {
        c.Set("behavior_post_tool", postTool)                         // 键@0x1100a35(18)；值=*TraceStruct（类型 0xf160e0）
    }
    abilityList := defaultBehaviorAuditAbility                        // 包级缺省 []string
    if intid.IsPrivateBool(c) {
        if cfg, err := config.GetCnf(); err == nil {
            if list := cfg.<BehaviorAuditAbility 列表字段>; len(list) != 0 { abilityList = list } else { abilityList = defaultBehaviorAuditAbility }
        }
    }
    go s.reportToolCallMessages.func1(c, payload, abilityList, postTool)   // runtime.newproc @0xdf60cb
}
```
- 切片三元 `messages[lastToolIdx-1 : lastToolIdx+1 : len(messages)]` 由 panicSliceAcap/panicSliceB 守卫（0xdf60e8/0xdf60f3）+Payload{len:2,cap:N} 直证（E2）。
- 行为审计链：Completions → 本函数（同步装配+上下文登记）→ func1（goroutine 内远程上报）。

## 证据分级
直接证据：asm 205 条、DB 18 出边、常量 "behavior_post_tool"/"tool"。推断：cfg 字段名（GetCnf 后取的 []string，Ghidra 字段符号未落盘 offset 表）。

## 未决问题
defaultBehaviorAuditAbility 的字面值（rodata []string，未逐一解码；P07 可补）。
