# FUNC-0xd1e720 — `app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetKeyInfo`（adm 密钥信息拉取 + 本地双缓存）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetKeyInfo(c gin_core.Context, apiKey string) (adm_manage_api_entity.KeyInfoResponse, error, int)`（DWARF 原型：void (*repo).GetKeyInfo(repo *r, gin-core.Context c, string apiKey, KeyInfoResponse ~r0, error ~r1, int ~r2)；rtti 方法签名 func (*repo) GetKeyInfo(core.Context, string) (adm_manage_api_entity.KeyInfoResponse, error, int)；方法表 *adm_manage_api_repo.repo @0x104b440） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:143（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 780（entry 0xd1e720，排他端 0xd1f812，body 4338B=0x10F2；asm 头部标签 body_end(excl)=0xd1f811 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=4352（=0x1100，pclntab 槽位口径 entry..next entry 0xd1f820，含对齐填充 14B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：本包 ReportAgentBehavior @0xd24c11。零直呼入边为经 Repo 接口（itab）调用的方法形态——与组内其余 (*repo) 大方法一致（逐函数事实，见组内各函数入边行） |
| 出边 | 直呼 27 类 88 条（全经 symtab 解析）：intid.AisgApiKeyString(0xd1abe0) @0xd1e7ae/0xd1ec19/0xd1ef8a/0xd1f086/0xd1f3ba/0xd1f6a6 / newobject(0x412380) @0xd1e7ca（KeyInfoResponse 136B，E5）/ ContextKeyInfo(0xd1e680) @0xd1e7e7 / duffcopy 入口 0x4746d0（128B）@0xd1e82a / sync.(*Map).Load(0x47d220) @0xd1e88d（config.KeyInfoFallback @0x2265be0）、@0xd1e933（Timestamp @0x2265c00）、@0xd1f0b1、@0xd1f3e5 / stringtoslicebyte(0x4599c0) @0xd1e8c0、@0xd1f0e0、@0xd1f41a / GetCnf(0xd17160) @0xd1e998 + duffzero 0x4742f8@0xd1e98f + duffcopy 0x474580@0xd1e9b2/0xd1e9d5 / mapaccess2_faststr(0x417a80) @0xd1ea07 / time.Now(0x4d8300) @0xd1ea26、@0xd1f141 / getDomain(0xd1e5a0) @0xd1eac0 / concatstring2(0x459480) @0xd1ead9 / getTimeout(0xd1dd20) @0xd1eafa / context.WithTimeout(0x53ea60) @0xd1eb10（parent=backgroundCtx itab 0x1b007b0 + zerobase）/ httplib.NewBeegoRequestWithCtx(0xd08240) @0xd1eb42 / textproto.CanonicalMIMEHeaderKey(0x741300) @0xd1eb6d、@0xd1ec53 / mapassign_faststr(0x417e60) @0xd1ebc7（MIMEHeader 0x1038960）、@0xd1eccd / growslice(0x4556e0) @0xd1ee41 + typedslicecopy(0x418c60) @0xd1ee98（FilterChains 追加）/ httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd1eef8 / strings.Index(0x515200) @0xd1ef46 / convTstring(0x40fd20) @0xd1efd8、@0xd1f020 / log.Error(0xd1bea0) @0xd1f071（3 参）/ convT64(0x40fca0) @0xd1f1c5 / sync.(*Map).Store(0x47d3e0) @0xd1f1ea（Timestamp）、@0xd1f6f0（Fallback）/ json.Unmarshal(0x51b400) @0xd1f238、@0xd1f440 / errors.callers(0xa58220) @0xd1f560 + newobject(fundamental 0x1005b80) @0xd1f574；间接 4 条：CALL RCX/RDX @0xd1ef38/0xd1ef68（err.Error()，itab+0x18）、CALL RAX @0xd1f63d/0xd1f76a（cancel Funcval）+ CALL R8 @0xd1f693（Context itab fun[12]=(*context).Set） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:143
func (r *repo) GetKeyInfo(c gin_core.Context, apiKey string) (adm_manage_api_entity.KeyInfoResponse, error, int) {
    rsp := new(adm_manage_api_entity.KeyInfoResponse)   // 0xd1e7ca CALL newobject（类型 0x1042620，E5：size=136 name="*…KeyInfoResponse"）；0xd1e78a duffzero(0x474382=128B) 清返回值 Message 段
    key := intid.AisgApiKeyString(c)                    // 0xd1e7ae CALL 0xd1abe0（c 从 [RSP+0x860/0x868] 入参溢出槽回载）
    if ck := ContextKeyInfo(c); ck != nil && ck.Errno == 0 {
                                                        // 0xd1e7e7 CALL ContextKeyInfo；0xd1e7e3 TEST RAX…（伪代码：paVar3 != nil && Errno==0）
        return *ck, nil, 0                              // 0xd1e82a duffcopy 128B（0x4746d0）ck 内容 → 返回槽；伪代码 return CONCAT144(…,0,0)：err=nil, code=0（上下文缓存命中直返）
    }
    var res []byte                                      // 本地 res/cacheTimestamp 初零（0xd1e8xx 段）
    if v, ok := config.KeyInfoFallback.Load(key); ok && v 是 string {
                                                        // 0xd1e88d CALL sync.(*Map).Load（0x2265be0，E1 nm=app/internal/pkg/config.KeyInfoFallback）
                                                        // 0xd1e8b5 类型字校验 ==&string 类型（0xf3a4c0，hash 0x778cdb8 分支）
        res = []byte(v.(string))                        // 0xd1e8c0 CALL stringtoslicebyte
    }
    var cacheTimestamp int64                            // 0xd1e933 Load(config.KeyInfoFallbackTimestamp @0x2265c00)；int64 类型校验（0xf3a700）
    cfg, err := config.GetCnf()                         // 0xd1e98f/0xd1e998/0xd1e9b2/0xd1e9d5（与 getTimeout 同构 512B 副本序列，E5）
    expire := 10                                        // 0xd1ea26 前 `MOV ESI,0xa` 缺省 10
    if err == nil {                                     // 0xd1e9ec TEST RAX,RAX（伪代码 if extraout_RAX==0）
        if v, ok := cfg.<field@192>["keyinfo_local_expire_second"]; ok {
                                                        // 0xd1ea07 mapaccess2_faststr（0xf8c440 map[string]int，键 0x110d047/0x1b=27，ELF 直读="keyinfo_local_expire_second"，E5）
            expire = v                                  // CMOVNZ（0xd1ea26 前 TEST RSI/CMOVNZ 链）
        }
    }
    if expire < time.Now().Unix()-cacheTimestamp || res == nil {
                                                        // 0xd1ea26 CALL time.Now（Unix() 内联：wall>>30+0xdd7b17f80−0xe7791f700 常量链，0xd1f1c5 同构）
                                                        // 0xd1ea83 比较分支；res==nil 检查（伪代码 local_540==0）
        api := getDomain() + "/llmsec/model/getModelKeyInfo"
                                                        // 0xd1eac0 CALL getDomain；0xd1ead9 CALL concatstring2（后缀 0x110fe29/0x1d=29，ELF 直读="/llmsec/model/getModelKeyInfo"，E5）
        timeout := getTimeout("adm_key_info")           // 0xd1eafa CALL getTimeout（场景 0x10fa3d1/0xc=12，ELF 直读="adm_key_info"，E5）
        ctx, cancel := context.WithTimeout(context.Background(), timeout)
                                                        // 0xd1eb10 CALL WithTimeout（parent tab=0x1b007b0 backgroundCtx，data=zerobase 0x2298dc0，E1/E5）
                                                        // 0xd1eb14 后 cancel 存 [RSP+0x7b8]，need-cancel 标志字节置 1（0xd1f63d/0xd1f76a 出口 `AND R8D,0xfffffffe; MOV byte [RSP+0x207],R8B` 手工展开，无 defer 关键字结构）
        req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET")
                                                        // 0xd1eb42 CALL 0xd08240（method 0x10e9364/3="GET"，E5 直读）
        req.req.Header[Canonical("Content-Type")] = []string{"application/json"}
                                                        // 0xd1eb6d Canonical（键 0x10f9b9d/0xc）；0xd1eb89 newobject([1]string 0xf4d800，E5)
                                                        // 0xd1ebc7 mapassign_faststr（textproto.MIMEHeader 0x1038960，E5）；值 "application/json"（0x10fc277/0x10=16，E5 直读）
        req.req.Header[Canonical("x-aisg-api-key")] = []string{intid.AisgApiKeyString(c)}
                                                        // 0xd1ec19 AisgApiKeyString；0xd1ec53 Canonical（0x10fbe09/0xe="x-aisg-api-key"，E5）；0xd1eccd mapassign
        req.setting.Transport = http.DefaultTransport   // 0xd1ed0c-0xd1ed32（writeBarrier [RBX+0x58]=itab）
        req.setting.Retries = 1                         // 0xd1ed62 前 `MOV [RBX+0x78],0x1`（伪代码 setting.Retries=1）
        pb := new(httplib_filter.PrometheusBuilder); pb.Api = api; pb.Module = "adm_key_info"
                                                        // 0xd1ed62/0xd1ed80 newobject：闭包 0xfd9fe0{F=0xd257c0 FilterChain-fm, R=pb 0xff3100(32B)}（E5 类型直读）
                                                        // Module 0x10fa3d1/12="adm_key_info"（与 timeout 场景同串，单函数内复用）
        req.setting.FilterChains = append(req.setting.FilterChains, pb.FilterChain)
                                                        // 0xd1ee41 growslice（FilterChain 0xf84820）+ 0xd1ee98 typedslicecopy
        res, err = req.Bytes()                          // 0xd1eef8 CALL Bytes(0xd0a560)
        if err != nil {
            if strings.Index(err.Error(), "context canceled") < 0 {
                                                        // 0xd1ef38 CALL RCX（err.Error()，[itab+0x18]）；0xd1ef46 CALL strings.Index（子串 0x10fde88/0x10="context canceled"，E5）
                log.Error(c, "get adm key info api err interface ", err.Error(), key)
                                                        // 0xd1f071 CALL log.Error(0xd1bea0)，3 参 [3]any（0xf4f480 newobject 0xd1ef9x）：
                                                        // hdr @0x1af4120→{0x1118807,35}（ELF 直读="get adm key info api err interface "，E5）
            }
            if v, ok := config.KeyInfoFallback.Load(key); ok && v 是 string {
                res = []byte(v.(string))                // 0xd1f0b1 Load；0xd1f0e0 stringtoslicebyte（错误时回落本地缓存）
            }
            cacheTimestamp = time.Now().Unix()          // 0xd1f141 CALL time.Now
            config.KeyInfoFallbackTimestamp.Store(key, cacheTimestamp)
                                                        // 0xd1f1c5 convT64(RCX=−0xe7791f700+val)（Unix 秒装箱 int64 0xf3a700）；0xd1f1ea CALL Store(0x47d3e0→0x2265c40)
        }
    }
    err2 := json.Unmarshal(res, rsp)                    // 0xd1f238 CALL Unmarshal（iface{*KeyInfoResponse 0xf163a0, rsp}，E5）
    if err2 != nil { log.Error(c, "unmarshal adm key info response err res:", string(res)) }
                                                        // 0xd1f2a4 slicebytetostring+convTstring；0xd1f2f9 log.Error 2 参（hdr @0x1af4150→{0x111fd67,40}="unmarshal adm key info response err res:"，E5）
    else if rsp.Errno != 0 { log.Error(c, "adm key info response not zero interface ", rsp.Errno) }
                                                        // 0xd1f345 convT64(Errno)；0xd1f395 log.Error（hdr @0x1af4140→{0x11210ad,41}，E5）
    if v, ok := config.KeyInfoFallback.Load(key); ok && v 是 string {
        res = []byte(v.(string)); err2 = json.Unmarshal(res, rsp)
                                                        // 0xd1f3e5 Load → 0xd1f41a stringtoslicebyte → 0xd1f440 CALL Unmarshal（覆盖 rsp，伪代码 v_00）
    }
    if err2 == nil {                                    // 伪代码 LAB_00d1f4ad：peVar9==nil
        c.Set("key_info", rsp)                          // 0xd1f693 CALL R8（fun[12]=(*context).Set）：键 0x10f5b1f/8="key_info"（与 ContextKeyInfo 同键，E5）
                                                        // 值 eface{tab=0xf163a0, data=rsp}——即 ContextKeyInfo 断言读取的对象
        config.KeyInfoFallback.Store(key, string(res))  // 0xd1f6ca stringtoslicebytestring→slicebytetostring(0x459800)；0xd1f6f0 CALL Store(0x2265be0)
        return *rsp, nil, 0                             // 0xd1f5ea duffcopy 128B rsp 内容→返回槽；err=0/nil（寄存器清零）
    }
    log.Error(c, "unmarshal adm key info response err res:", string(res))
                                                        // 0xd1f559 log.Error 2 参（同 hdr @0x1af4150）
    err2 = errors.New-with-stack("unmarshal adm key info response err")
                                                        // 0xd1f560 CALL errors.callers(0xa58220) + 0xd1f574 newobject(fundamental 0x1005b80)
                                                        // msg {0x111882a,0x23=35}（ELF 直读="unmarshal adm key info response err"，E5）；itab 0x1af6520
    return *rsp, err2, 0x27c5                           // 0xd1f5ea duffcopy；错误码 10181（0x27c5）；0xd1f76a CALL RAX=cancel 后返回
}
```
- 双缓存结构：`config.KeyInfoFallback`（sync.Map @0x2265be0，apiKey→JSON 串）与 `config.KeyInfoFallbackTimestamp`（@0x2265c00，apiKey→Unix 秒 int64）；过期秒数取 ext 配置 `keyinfo_local_expire_second`（缺省 10s）。命中顺序：gin context（ContextKeyInfo）→ 本地 sync.Map 缓存（未过期）→ 上游 HTTP（GET `/llmsec/model/getModelKeyInfo`）。成功后回写 context（c.Set "key_info"）与本地缓存。
- 上游请求特征：GET、headers `Content-Type: application/json` + `x-aisg-api-key: <AisgApiKeyString(c)>`、`setting.Transport=http.DefaultTransport`、`setting.Retries=1`、PrometheusBuilder FilterChain（Api=完整 URL，Module="adm_key_info"）。
- 错误路径：Bytes 错误时静默回落本地缓存（"context canceled" 子串过滤不落日志，0xd1ef46+JGE 分支）；最终 Unmarshal 失败返回 `pkg/errors.fundamental`（带 callers() 栈）+ 业务码 0x27c5=10181，响应值仍拷贝 rsp（部分解析结果）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| rsp 堆分配（136B，E5） | 0xd1e7ca CALL 0x412380（类型 0x1042620 rtype 直读 size=136 name="*…KeyInfoResponse"） |
| 上下文缓存命中直返 | 0xd1e7e7 CALL ContextKeyInfo；0xd1e82a duffcopy 128B（入口 0x4746d0 实测 128B，E5） |
| sync.Map 双缓存 | 0xd1e88d/@0x2265be0、0xd1e933/@0x2265c00、0xd1f1ea Store、0xd1f6f0 Store；E1 nm 符号名 |
| 过期键（E5 直读） | 0xd1ea07 mapaccess（0x110d047/27="keyinfo_local_expire_second"）；缺省 10（0xd1ea26 前 `MOV ESI,0xa`） |
| URL 后缀（E5 直读） | 0xd1ead9 concatstring2（0x110fe29/29="/llmsec/model/getModelKeyInfo"） |
| timeout 场景（E5 直读） | 0xd1eafa（0x10fa3d1/12="adm_key_info"） |
| headers（E5 直读） | 0xd1eb6d（0x10f9b9d/12="Content-Type"）、0xd1eb89+0xd1ebc7（值 0x10fc277/16="application/json"）、0xd1ec53（0x10fbe09/14="x-aisg-api-key"）、0xd1eccd |
| setting 两字段 | 0xd1ed32 `[RBX+0x58]`（Transport itab，writeBarrier）；0xd1ed62 前 `[RBX+0x78]=1`（Retries） |
| Prometheus 闭包 | 0xd1ed62（0xfd9fe0{F,R}）F=0xd257c0 FilterChain-fm（nm）；0xd1ed80（pb 0xff3100 32B）；append 0xd1ee41+0xd1ee98 |
| "context canceled" 过滤 | 0xd1ef38 CALL RCX；0xd1ef46 CALL strings.Index（0x10fde88/16，E5）；`JGE 0xd1f076` 跳过日志 |
| Unix 秒内联常量 | 0xd1f1c5 `MOV RCX,-0xe7791f700`（=62135596800，year1→1970）；time.Now @0xd1ea26/0xd1f141 |
| Unmarshal iface 类型（E5） | 0xd1f238/0xd1f440 `LEA RDI,[0xf163a0]` |
| c.Set("key_info")（E5） | 0xd1f693 CALL R8：键 0x10f5b1f/8、值类型 0xf163a0 |
| 错误包装（E5） | 0xd1f560 callers + 0xd1f574 fundamental；msg 0x111882a/35="unmarshal adm key info response err"；itab 0x1af6520 |
| 业务码 | 成功 0（0xd1f661 后寄存器清零）；失败 0x27c5=10181 |
| 手工 cancel（无 defer 结构） | 出口 0xd1f63d/0xd1f76a `CALL RAX`（Funcval）+ 标志字节 [RSP+0x207] 清位 |

## 并发面（Go 专项）
- sync.Map 为主同步原语：KeyInfoFallback/KeyInfoFallbackTimestamp 均 Load/Store（并发安全，E2）；无裸 map 并发读写（cfg.<field@192> 的 mapaccess 读的是 GetCnf 新分配局部副本，getTimeout 同理）。
- 无 goroutine/channel/mutex 直接构造；无 defer 关键字结构——WithTimeout 的 cancel 以标志字节+多出口手工 CALL 展开（0xd1f63d/0xd1f76a，E2），正确覆盖各返回路径。
- c.Set("key_info") 写 gin context（内部 gin.(*Context).Set 走 RWMutex 写锁，与 ContextKeyInfo 读侧 lock xadd 同族，间接证据）；ContextKeyInfo 命中后返回的 *KeyInfoResponse 同时被本函数拷入返回值与写回缓存——对象共享给后续请求读（经 context），类型不可变使用未见写回（无该指针写指令），无观察到竞态写。

## 未决问题
1. `intid.AisgApiKeyString`（0xd1abe0）的取值语义（从 context 何处取 key）属 intid 包分析范围。
2. KeyInfoResponse 136B 结构（Message/Errno/Data{OrgId,RateLimit,ModelMapping,SafeReplyMode,SafeReplyEnabled,HistorySafety,EnableAddLocationPostfix,BasicAuthorizations}/AuditMsg）字段级布局沿伪代码视图登记，DIE 级还原未做（可归 P08）。
3. 上游 `/llmsec/model/getModelKeyInfo` 协议无仓库内 schema 证据，仅从 JSON 解码目标类型反推。

## 证据分级
E1 symtab/段表（全部直呼目标 + config.*Fallback 符号名）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED 入边）；E5 ELF 数据直读（类型描述符 0x1042620/0xf163a0/0xf4d800/0xf4f480/0x1038960/0xf84820/0xfd9fe0/0xff3100/0xf8c440/0xf3a700、字符串 8 条、duff 128B/512B 实测、backgroundCtx itab、zerobase）。
