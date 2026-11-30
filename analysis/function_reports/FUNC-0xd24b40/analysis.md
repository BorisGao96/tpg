# FUNC-0xd24b40 — `app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).ReportAgentBehavior`（智能体行为审计上报）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) ReportAgentBehavior(c gin_core.Context, payload []openai_model_entity.Message, reqType string, abilityList []string) (*adm_manage_api_entity.AgentBehaviorResponse, error)`（DWARF 原型完整列出 payload/reqType/abilityList 与 *AgentBehaviorResponse ~r0 + error ~r1；rtti：func (*repo) ReportAgentBehavior(core.Context, []openai_model_entity.Message, string, []string) (*adm_manage_api_entity.AgentBehaviorResponse, error)） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:611（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 540（entry 0xd24b40，排他端 0xd257b8，body 3192B=0xC78；asm 头部标签 body_end(excl)=0xd257b7 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3200（=0xC80，pclntab 槽位口径 entry..next entry 0xd257c0（=httplib_filter.(*PrometheusBuilder).FilterChain-fm 起始），含对齐填充 8B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——Repo 接口（itab）调用形态（组内大方法同口径） |
| 出边 | 直呼 24 类 59 条（全经 symtab 解析）：intid.AisgApiKeyString(0xd1abe0) @0xd24bca / duffzero 入口 0x474382（128B）@0xd24bea / GetKeyInfo(0xd1e720) @0xd24c11 / duffcopy 0x4746d0（128B）@0xd24c4a、@0xd24c8a / duffcopy 0x4746ec（96B）@0xd24cb2 / intid.AppString(0xd17a20) @0xd24cf9 / intid.RequestIdString(0xd17720) @0xd24d20 / duffcopy 0x4746de（112B）@0xd24d4a / convT(0x40fac0) @0xd24e12 / json.Marshal(0x521c60) @0xd24e21 / newobject([2]any 0xf4c320) @0xd24e60、@0xd253e9、@0xd25565 / convTstring(0x40fd20) @0xd24e92、@0xd25420 / log.Error(0xd1bea0) @0xd24ee2、@0xd25471、@0xd255e7 / getDomain(0xd1e5a0) @0xd24f44 / concatstring2(0x459480) @0xd24f60 / getTimeout(0xd1dd20) @0xd24f81 / context.WithTimeout(0x53ea60) @0xd24f97 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd24fc9 / CanonicalMIMEHeaderKey(0x741300) @0xd24ff4、@0xd250da / newobject([1]string 0xf4d800) @0xd25010、@0xd250f6 / mapassign_faststr(0x417e60) @0xd2504e、@0xd25154 / convTslice(0x40fdc0) @0xd251b2 / Body(0xd08580) @0xd251c9 / [RAX+0x58/0x60] Transport 双字写 @0xd251e9、@0xd25218 / newobject 闭包 0xfd9fe0 @0xd25218 + PrometheusBuilder 0xff3100 @0xd25236 / growslice(0x4556e0) @0xd252f4 + typedslicecopy(0x418c60) @0xd2534b / Bytes(0xd0a560) @0xd253ab / strings.Index(0x515200) @0xd253d0 区域（"context canceled" 过滤链，0xd253d0 CALL RCX 后）/ json.Unmarshal(0x51b400) @0xd25527 / memequal(0x407780) @0xd25704 / morestack(0x471de0) @0xd25786；间接 5 条：CALL RCX @0xd24e46/0xd253d0/0xd2554c（err.Error()，[itab+0x18]）、CALL R8 @0xd254b5/0xd2562b、CALL RAX @0xd2567b（cancel Funcval，标志字节 [RSP+0xb7]） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:611
func (r *repo) ReportAgentBehavior(c gin_core.Context, payload []openai_model_entity.Message, reqType string, abilityList []string) (*adm_manage_api_entity.AgentBehaviorResponse, error) {
    apiKeyStr := intid.AisgApiKeyString(c)                         // 0xd24bca
    keyInfoRsp, keyInfoErr, _ := r.GetKeyInfo(c, apiKeyStr)        // 0xd24bea duffzero 128B（结果槽）→ 0xd24c11 CALL GetKeyInfo → 0xd24c4a/0xd24c8a duffcopy 128B 拷回
    if keyInfoErr == nil {                                         // 0xd24c1x TEST RAX（伪代码 extraout_RAX==0）
        authorized := len(keyInfoRsp.Data.BasicAuthorizations) == 0
        for _, item := range keyInfoRsp.Data.BasicAuthorizations { // 伪代码 for uVar9 循环（0xd24cb2 duffcopy 96B 段为 Data 装配）
            if len(item) == 14 && item == "behavior_audit" {       // 0xd25704 CALL memequal（常量 0x10fc293/0xe，ELF 直读="behavior_audit"，E5）
                authorized = true; break
            }
        }
        if !authorized { return nil, nil }                         // LAB_00d256a0：伪代码 ZEXT824(0) 全零返回（未授权静默放弃）
    }
    app := intid.AppString(c); reqId := intid.RequestIdString(c)   // 0xd24cf9/0xd24d20
    req := agentBehaviorRequest{…静态模板 112B…}                   // 0xd24d4a duffcopy 112B（0x4746de）自 rodata 模板 DAT_01b07cd0 装配 + App/RequestId/payload/reqType/abilityList 字段补写
                                                                   // 类型 agentBehaviorRequest 112B（E5：0x1068420 size=112 name="*adm_manage_api_repo.agentBehaviorRequest"，包内未导出类型）
    body, err := json.Marshal(req)                                 // 0xd24e12 convT → 0xd24e21 CALL json.Marshal
    if err != nil {
        log.Error(c, "report agent behavior marshal err", err.Error())   // 0xd24e46 CALL RCX；hdr @0x1af42b0→{0x1115d88,33}（E5）；0xd24ee2 log.Error 2 参
        return nil, err                                            // 伪代码 auVar2<<0x40：响应 nil、原 err 透传（不包装）
    }
    api := getDomain() + "/llmsec/api/moderate/agent-behavior"     // 0xd24f44/0xd24f60（0x1118893/0x23=35，ELF 直读="/llmsec/api/moderate/agent-behavior"，E5）
    timeout := getTimeout("agent_behavior_report")                 // 0xd24f81（0x11050fb/0x15=21="agent_behavior_report"，E5）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd24f97；cancel→[RSP+0x3b0]，标志字节 [RSP+0xb7]
    req2 := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")       // 0xd24fc9（0x10e9ef7/4="POST"，E5）
    req2.req.Header[Canonical("Content-Type")] = []string{"application/json"}   // 0xd24ff4+0xd2504e
    req2.req.Header[Canonical("x-aisg-api-key")] = []string{intid.AisgApiKeyString(c)}   // 0xd250a0/0xd250da+0xd25154
    req2.Body(body)                                                // 0xd251b2 convTslice → 0xd251c9 CALL Body
    req2.setting.Transport = http.DefaultTransport                 // 0xd251e9/0xd25218：`MOV RSI,[0x22426d8]`（DefaultTransport.data）+ `[RAX+0x58]=itab,[RAX+0x60]=data` iface 双字写
    req2.setting.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "agent_behavior_report"}.FilterChain)
                                                                   // 0xd25218/0xd25236 闭包{F=0xd257c0,R=pb}；0xd252f4+0xd2534b
    respBytes, err := req2.Bytes()                                 // 0xd253ab
    if err != nil {
        …strings.Index(err.Error(), "context canceled")…           // 0xd253d0 CALL RCX + Index（0x10fde88/0x10，E5）
        log.Error(c, "report agent behavior api err", err.Error()) // hdr @0x1af42c0→{0x110fe46,29}（E5）；0xd25471 log.Error 2 参
        cancel(); return nil, err                                  // 0xd254b5 CALL R8=cancel；err 透传
    }
    data := new(adm_manage_api_entity.AgentBehaviorResponse)       // 0xd254f8 newobject（0x1042560，E5：size=208 name="*…AgentBehaviorResponse"）
    jsonErr := json.Unmarshal(respBytes, data)                     // 0xd25527 CALL Unmarshal（iface{*AgentBehaviorResponse 0xf162e0, data}，E5）
    if jsonErr == nil { cancel(); return data, nil }               // 0xd2567b CALL RAX=cancel；成功返回堆对象
    log.Error(c, "report agent behavior unmarshal err", jsonErr.Error())   // 0xd2554c CALL RCX；hdr @0x1af42d0→{0x1118870,35}（E5）；0xd255e7 log.Error 2 参
    cancel(); return nil, jsonErr                                  // 0xd2562b CALL R8=cancel
}
```
- 授权门卫：仅当 GetKeyInfo 成功（keyInfoErr==nil）时校验 `BasicAuthorizations` 含 "behavior_audit"（len==14 + memequal，0xd25704）；未授权返回 (nil, nil) 静默放弃；**GetKeyInfo 出错时跳过校验继续上报**（伪代码 if extraout_RAX==0 结构，E2）——门卫仅在成功路径生效，为逐函数实测行为非推断。
- 请求体：包内未导出类型 agentBehaviorRequest（112B，E5），以 rodata 静态模板 duffcopy 装配（0xd24d4a，DAT_01b07cd0）后补 App/RequestId/payload/reqType/abilityList 字段；POST `/llmsec/api/moderate/agent-behavior`；头 Content-Type + x-aisg-api-key；Transport=DefaultTransport（iface 双字写 0x58/0x60）；PrometheusBuilder（Module="agent_behavior_report"）。
- 错误策略：三处错误（marshal/api/unmarshal）均 log.Error 后**透传原 err 不包装**（无 errors.Wrap/callers/fundamental 调用——59 条直呼中无 0xa57240/0xa58220/0x1005b80，E2/E3）；成功返回堆响应指针。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| GetKeyInfo 调用 | 0xd24bea duffzero 128B（0x474382，E5 实测）→ 0xd24c11 CALL 0xd1e720 → 0xd24c4a/0xd24c8a duffcopy 128B |
| "behavior_audit" 门卫（E5） | 0xd25704 CALL memequal（常量 0x10fc293/14="behavior_audit"）；未授权全零返回（LAB 0xd256a0）；keyInfoErr!=null 跳过校验结构（伪代码 extraout_RAX==0） |
| 请求体静态模板（E5） | 0xd24d4a duffcopy 112B（0x4746de 实测）自 DAT_01b07cd0；类型 0x1068420 size=112 name="*adm_manage_api_repo.agentBehaviorRequest" |
| URL（E5 直读） | 0xd24f60 concatstring2（0x1118893/35="/llmsec/api/moderate/agent-behavior"） |
| timeout 场景（E5 直读） | 0xd24f81（0x11050fb/21="agent_behavior_report"） |
| Transport iface 双字写 | 0xd251e9 `MOV RSI,[0x22426d8]`（net/http.DefaultTransport.data，nm @0x22426d0）+ 0xd25218 `[RAX+0x58]/[RAX+0x60]` |
| 响应类型（E5） | 0xd254f8（0x1042560 size=208）；Unmarshal iface 类型 0xf162e0 |
| 错误透传（E3/E2） | 59 条直呼无 errors.Wrap(0xa57240)/errors.callers(0xa58220)/fundamental newobject(0x1005b80)；三处 log.Error 头 @0x1af42b0/0x1af42c0/0x1af42d0 |
| cancel 手工展开 | [RSP+0x3b0] 存 @0xd24fxx；标志字节 [RSP+0xb7]；出口 CALL R8/RAX @0xd254b5/0xd2562b/0xd2567b |

## 并发面（Go 专项）
- 无共享可变状态：响应对象为本次调用堆分配；keyInfoRsp 为 GetKeyInfo 值拷贝。无 goroutine/channel/mutex/sync 直接构造（540 指令逐查）；cancel 标志字节 [RSP+0xb7] 手工展开覆盖 3 出口（无 defer 结构）。经 GetKeyInfo 间接触发 sync.Map/c.Set 锁路径（属被调方并发面）。

## 未决问题
1. agentBehaviorRequest 112B 字段布局（静态模板 DAT_01b07cd0 内容逐字段对照）未展开（DIE 级，归 P08）。
2. GetKeyInfo 失败时跳过授权门卫继续上报——行为已实测（E2），是否有意设计需源码/需求侧确认。
3. 上游 `/llmsec/api/moderate/agent-behavior` 协议 schema 无仓库内证据。

## 证据分级
E1 symtab/段表；E2 asm/伪代码逐坐标；E3 DB 调用边（0 DETERMINED——接口调用形态；出边表逐条 symtab 解析）；E5 ELF 数据直读（类型 0x1068420/0x1042560/0xf162e0/0xf4d800/0xf4c320/0xfd9fe0/0xff3100、字符串 5 条、"behavior_audit" 常量、duff 128B/112B/96B 实测、DefaultTransport 全局、rodata 模板锚点）。
