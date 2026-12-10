# FUNC-0xdf6140 — `reportToolCallMessages.func1`（上报 goroutine 体）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 闭包 `{F uintptr; X0 *service; X1 Context; X2 []Message; X3 []string; X4 *BehaviorSecurityItemTraceStruct}`（funcval 结构 asm 直证 @0xdf5fcb newobject 类型） |
| 源位 | service_completions.go:258 |
| 指令数 | 78（entry 0xdf6140，body_end(excl) 0xdf6295，body 341B；槽位 352B） |
| 调用方 | 无直接调用者——funcval 经 newproc 引用（reportToolCallMessages @0xdf60cb） |

## 语义（伪源码 E2）
```go
func.func1(c core.Context, payload []Message, abilityList []string, postTool *TraceStruct) {
    // c/payload/abilityList 为 goroutine 实参闭包捕获；postTool 为闭包捕获 X4（非 ReportAgentBehavior 实参），成功后异步回填
    defer func.func1.1()                                   // open-coded defer；出口直呼 func1.1 @0xdf6272（E2：Go open-coded defer 返回点内联调用形态）
    resp, err := s.admManageApi.ReportAgentBehavior(c, payload, "POST_TOOL", abilityList)   // 四实参；【W8 外审勘误（S-20261210-017）】初稿误作五实参——实参面 asm 直证：寄存器 (c,payload 三字,"POST_TOOL"@0x10f6ff5/9)+栈 3 字（abilityList）@0xdf61ab-0xdf61c9；postTool 回填不参与调用
    if err == nil && resp != nil {
        postTool.Action    = resp.Data.Action
        postTool.HitInfo   = resp.Data.Reason
        postTool.RiskType  = resp.Data.RiskType
        postTool.RiskLevel = int(resp.Data.RiskLevelCode)
    }
}
```
- 分派：`MOV RDX,[R11+0x78]`→admManageApi.tab、`[RDX+0x40]`→**fun[5]**（(0x40-0x18)/8=5，sensitive/adm itab 方法表；GoReSym 接口重建中 admManageApi.Repo 对应方法为 ReportAgentBehavior，E4）；阶段常量 "POST_TOOL"(9)@0x10f6ff5（E1）。
- func1.1（FUNC-0xe2ab60）作为 open-coded defer 在正常返回点被直呼：gorecover 返回 nil → 无副作用；panic 时由 unwinder 经 funcdata 调用并 recover 记日志。

## 证据分级
直接证据：asm 78 条、闭包字段 X0-X4 布局、"POST_TOOL" 常量、func1.1 直呼。推断（高置信）：ReportAgentBehavior 具名（itab 槽位 5 + GoReSym 接口方法序；未做槽位名全表落盘——admManageApi.Repo 接口全表不在 ART-P06-094 范围，该表仅 gin-core 两接口）。

## 未决问题
AgentBehaviorResponse.Data 字段名（Action/Reason/RiskType/RiskLevelCode）来自 Ghidra 字段符号（E2），offset 表未落盘；不阻塞。
