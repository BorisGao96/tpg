# FUNC-0xd4bd80 — `app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).InterventionAnswer`（干预回答查询）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) InterventionAnswer(c core.Context, word string) (InterventionAnswerResult, error, int)`（DWARF 原型：(*repo).InterventionAnswer(repo *r, gin_core.Context c, string word, InterventionAnswerResult ~r0, InterventionAnswerResult ~r0, error ~r1, error ~r1, int ~r2)；RTTI：`func (*repo) InterventionAnswer(core.Context, string) (sensitive_word_repo.InterventionAnswerResult, error, int)`，方法属 *sensitive_word_repo.repo @0x1058d00。导出方法） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:494（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 608（entry 0xd4bd80，排他端 0xd4cb25，body 3493B=0xda5；asm 头部标签 body_end(excl)=0xd4cb24 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=3520（=0xdc0，pclntab 槽位口径 entry..next entry 0xd4cb40，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——导出方法跨包经 repo 接口 itab 动态派发，静态边集无收录（同批导出方法同形态，非缺失） |
| 出边 | 直呼 20 个去重目标：intid.IsPrivateBool(0xd1a0a0) @0xd4be0b / runtime.newobject(0x412380) @0xd4be17 区 / duffzero 入口 0x474334（336B）@0xd4be55 / runtime.fastrand(0x45a600) @0xd4be6e / runtime.mapassign_faststr(0x417e60)、growslice(0x4556e0)、gcWriteBarrier1(0x473ca0)、gcWriteBarrier2(0x473cc0) 多处 / intid.RequestIdString(0xd17720) @0xd4bf53 / getUniSensitiveDomain(0xd47760) @0xd4c045 / runtime.concatstring2(0x459480) @0xd4c067 / runtime.convTstring(0x40fd20) @0xd4c06c / fmt.Sprintf(0x5001c0) @0xd4c0a4 / getTimeout(0xd47520) @0xd4c0c2 / context.WithTimeout(0x53ea60) @0xd4c0d8 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd4c104 / net/url.Values.Encode(0x58e200) @0xd4c119 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd4c137 / net/textproto.CanonicalMIMEHeaderKey(0x741300) ×3 @0xd4c162、@0xd4c228、@0xd4c309 / intid.AisgApiKeyString(0xd1abe0) @0xd4c2d2 / runtime.typedslicecopy(0x418c60) @0xd4c50e / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd4c568 / log.Error(0xd1bea0) ×2 @0xd4c664、@0xd4c845 / encoding/json.Unmarshal(0x51b400) @0xd4c749 / log.NewLogger(0xd1b960) @0xd4c920 / zap.(*SugaredLogger).Info(0xad4940) @0xd4c9da / runtime.morestack_noctxt.abi0(0x471de0) @0xd4cb00；**间接 4 条**：err.Error itab ×2 与 cancel 函数值 ×2（共用块形态，同 UniSensitive；逐坐标见证据表）。morestack 回环 0xd4cb20→入口 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5；§12：K1 以 DAT 符号呈现无内联，无需脱敏）
```go
// repo_result.go:494
func (r *repo) InterventionAnswer(c core.Context, word string) (InterventionAnswerResult, error, int) {
    intid.IsPrivateBool(c)                         // 0xd4be0b CALL：伪代码主流程未见使用返回值（Ghidra 多处 unreachable 块告警），如实登记
    result := new(InterventionAnswerResult)        // newobject（类型 0x10451a0，56B 结构，E5）
    qs := make(url.Values)                         // 0xd4be55 duffzero 336B=url.Values 单桶 bmap（E5）；0xd4be6e fastrand
    qs["query"] = [word]                           // key 5B "query"
    qs["trace_id"] = [intid.RequestIdString(c)]    // 0xd4bf53 CALL 0xd17720；key 8B "trace_id"
    addr := fmt.Sprintf("%s",                      // 0xd4c0a4 CALL 0x5001c0
        getUniSensitiveDomain(c, "intervention_answer_result") +   // 0xd4c045 CALL 0xd47760；scene 0x110bfb3 len0x1a=26（E5 直读）
        "/v1/private/intervention/answer")         // 0xd4c067 区 concatstring2；路径 0x111311a len0x1f=31（E5 直读）
    timeout := getTimeout("uni_sensitive_result")  // 0xd4c0c2 CALL 0xd47520——注意：复用 uni_sensitive_result 场景超时（非 intervention 专场景，事实登记）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd4c0d8 CALL 0x53ea60
    req := httplib.NewBeegoRequestWithCtx(ctx, addr, "POST")            // 0xd4c104 CALL 0xd08240
    req.Body(qs.Encode())                          // 0xd4c119 CALL 0x58e200；0xd4c137 CALL 0xd08580
    req.Header["Key-Val"] = [<K1>]                 // 0xd4c162 区 Canonical("key-val"@0x10f46a6)；
                                                   // 0xd4bebe 区 [1]string 类型 0xf4d800 + 值 0x112c303（§12：53B 凭据形体，与 Check 同一常量，DAT 引用无内联）
    req.Header["Content-Type"] = ["application/x-www-form-urlencoded"]   // 0xd4c228 区；值 0x11150c5 len0x21
    req.Header["X-Aisg-Api-Key"] = [intid.AisgApiKeyString(c)]           // 0xd4c2d2 CALL 0xd1abe0；0xd4c309 区 Canonical(0x10fbe09)
    req.SetTransport(http.DefaultTransport)
    req.AddFilter(PrometheusBuilder{Api: "/v1/private/intervention/answer",   // 31B 内联（Ghidra）
                                    Module: "intervention_answer"})       // 0xd4c414 区 Module=0x1102d1c len0x13=19（E5 直读）
    res, err := req.Bytes()                        // 0xd4c568 CALL 0xd0a560
    if err != nil {                                // err.Error itab 间接
        log.Error(c, "get intervention answer api err", err.Error(), word)   // 0xd4c664 CALL 0xd1bea0（gostr 消息）
        cancel()
        return *result, err, 10166                 // errCode 立即数 0x27b6=10166
    }
    if err := json.Unmarshal(res, result); err != nil {   // 0xd4c749 CALL 0x51b400
        log.Error(c, "unmarshal intervention answer re…", err.Error(), word)   // 0xd4c845（gostr 消息）
        cancel()
        return *result, err, 10167                 // errCode 立即数 0x27b7=10167
    }
    log.NewLogger(c).Info("intervention answer log info", word, string(res))   // 0xd4c920/0xd4c9da
    cancel()
    return *result, nil, 0                         // 成功：InterventionAnswerResult 值返回（Code/ErrMsg/Input/Result.Answer 字段装配）
}
```
- 返回值语义：干预回答服务（/v1/private/intervention/answer）的 InterventionAnswerResult（56B：Code/ErrMsg/Input/Result.Answer）整值返回；errCode：HTTP 错误 10166（0x27b6）、Unmarshal 错误 10167（0x27b7）、成功 0。无 Suggest/Action 二次判定（结果透传）。
- 与 Check 的同构点（本函数内事实）：同一 Key-Val 头常量 0x112c303（§12 形体登记，DAT 引用）；表单仅 query+trace_id；过滤器 Module="intervention_answer"。
- 值得登记的差异：超时场景复用 "uni_sensitive_result"（0x110436c）而非 intervention 专名；IsPrivateBool 返回值在伪代码主流程不可见（unreachable 块告警多处，Ghidra 删块），调用事实保留。
- DWARF 未解析局部名：result（*InterventionAnswerResult）、qs、cancel、interventionApiVar、addr、ctx、res、err。
- 帧大小 0x2d0 级。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| IsPrivateBool（返回值不可见） | 0xd4be0b CALL 0xd1a0a0 |
| result 与表单 map | newobject 0x10451a0（56B InterventionAnswerResult，E5）；0xd4be55 duffzero 336B（E5） |
| 表单两键 | "query"=word、"trace_id"=RequestIdString(0xd4bf53) |
| addr 拼接 | 0xd4c045 getUniSensitiveDomain（scene 0x110bfb3 26B，E5）；路径 0x111311a 31B（E5）；0xd4c0a4 Sprintf |
| 超时与请求 | 0xd4c0c2 getTimeout（scene 0x110436c="uni_sensitive_result"，复用事实）；0xd4c0d8 WithTimeout；0xd4c104 NewBeegoRequestWithCtx |
| 三头 | Key-Val：Canonical(0x10f46a6)+值 0x112c303（§12）；Content-Type：0x11150c5；X-Aisg-Api-Key：0xd4c2d2 AisgApiKeyString |
| 过滤器 | Api="/v1/private/intervention/answer"（31B）；Module=0x1102d1c len0x13（E5 "intervention_answer"） |
| 错误/成功路径 | 0xd4c568 Bytes；log.Error 0xd4c664；errCode 0x27b6；Unmarshal 0xd4c749；log.Error 0xd4c845；errCode 0x27b7；zap 0xd4c9da；成功 0 |
| 栈扩容检查 | 0xd4bd80-0xd4bd8c 前导；0xd4cb00 CALL 0x471de0 + 0xd4cb20 JMP 回入口 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/原子构造（608 指令逐查）；cancel 显式三路覆盖全部返回路径；HTTP 同步阻塞。

## 未决问题
1. InterventionAnswerResult（56B，rtype 0x10451a0）字段级布局归 R04（与 type:.eq 函数报告互引）；比较单元已由该 GENERATED 函数佐证（Code/ErrMsg/Input/Result.Answer）。
2. "get intervention answer api err"/"unmarshal intervention answer re…"/"intervention answer log info" 三条消息 rodata 坐标未逐一直读（Ghidra gostr 符号，E2）。
3. IsPrivateBool 返回值在本函数的实际用途（Ghidra unreachable 删块）需 R02/动态复核。
4. 超时场景复用 uni_sensitive_result 是否为源码意图不可判定，事实登记。

## 证据分级
E1 symtab/段表（20 个去重直呼目标）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 静态入边——接口派发形态）；E5 ELF 数据直读（场景 0x110bfb3 26B/路径 0x111311a 31B/Module 0x1102d1c 19B、K1 形体 0x112c303 坐标核实、InterventionAnswerResult 56B、duffzero 336B 实测、errCode 立即数 0x27b6/0x27b7）。
