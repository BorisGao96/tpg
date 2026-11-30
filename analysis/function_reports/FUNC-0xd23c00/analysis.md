# FUNC-0xd23c00 — `app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelRoute`（模型路由拉取 + 本地双缓存）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetModelRoute(c gin_core.Context) (map[string]map[string]string, error, int)`（DWARF 原型：void (*repo).GetModelRoute(repo *r, gin-core.Context c, map[string]map[string]string ~r0, error ~r1, int ~r2)；rtti：func (*repo) GetModelRoute(core.Context) (map[string]map[string]string, error, int)） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:519（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 699（entry 0xd23c00，排他端 0xd24b39，body 3897B=0xF39；asm 头部标签 body_end(excl)=0xd24b38 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3904（=0xF40，pclntab 槽位口径 entry..next entry 0xd24b40，含对齐填充 7B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——Repo 接口（itab）调用形态（组内大方法同口径） |
| 出边 | 直呼 27 类 79 条（全经 symtab 解析，主要条目）：newobject(0x412380) @0xd23c67（ModelRouteResponse，E5）/ ContextModelRoute(0xd23b60) @0xd23c84 / intid.AisgApiKeyString(0xd1abe0) @0xd23ca2、@0xd23d4d、@0xd24079、@0xd24478、@0xd24543、@0xd2472e、@0xd249e3 / sync.(*Map).Load(0x47d220) @0xd23ccd（ModelRouteFallback @0x2265c60）、@0xd23d78（Timestamp @0x2265c80）、@0xd244a3、@0xd24759 / stringtoslicebyte(0x4599c0) @0xd23d00、@0xd244d2、@0xd24791 / GetCnf(0xd17160) @0xd23de0 + duffzero 0x4742f8@0xd23dd3 + duffcopy 0x474580@0xd23e0a/0xd23e2d / mapaccess2_faststr(0x417a80) @0xd23e60 / time.Now(0x4d8300) @0xd23e80、@0xd24558 / getDomain(0xd1e5a0) @0xd23f20 / concatstring2(0x459480) @0xd23f39 / getTimeout(0xd1dd20) @0xd23f5a / context.WithTimeout(0x53ea60) @0xd23f70 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd23fa2 / CanonicalMIMEHeaderKey(0x741300) @0xd23fcd、@0xd240b3 / newobject([1]string 0xf4d800) @0xd23fe9、@0xd240cf / mapassign_faststr(0x417e60) @0xd24027、@0xd2412d / [RCX+0x58] Transport writeBarrier @0xd241a0 / newobject 闭包 0xfd9fe0 @0xd241c7 + PrometheusBuilder 0xff3100 @0xd241e5 / growslice(0x4556e0) @0xd242a3 + typedslicecopy(0x418c60) @0xd242fa / Bytes(0xd0a560) @0xd2435a / strings.Index(0x515200) @0xd243a6 / json.Unmarshal(0x51b400) @0xd2464e、@0xd247b5 / slicebytetostring(0x459800) @0xd246c4、@0xd24874、@0xd24a07 / log.Error(0xd1bea0) @0xd24463、@0xd24719、@0xd248c9 / convT64(0x40fca0) @0xd245d7 / sync.(*Map).Store(0x47d3e0) @0xd24600（Timestamp）、@0xd24a2d（Fallback）/ errors.callers(0xa58220) @0xd248ce / morestack(0x471de0) @0xd24b20；间接 4 条：CALL RCX @0xd24398/0xd243c8（err.Error()）、CALL R8 @0xd249d0（Context itab fun[12]=(*context).Set）、CALL RAX @0xd24973/0xd24a7d（cancel Funcval，标志字节 [RSP+0x207]） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:519
func (r *repo) GetModelRoute(c gin_core.Context) (map[string]map[string]string, error, int) {
    rsp := new(adm_manage_api_entity.ModelRouteResponse)           // 0xd23c67 CALL newobject（0x10427a0，E5 直读 name="*…ModelRouteResponse"）
    if ck := ContextModelRoute(c); ck != nil {                     // 0xd23c84 CALL（c.Get("model_route") 上下文缓存）
        return ck 命中值, nil, 0                                   // 0xd23ca2 TEST RAX;JNZ 0xd24aa8（上下文命中直返，map 指针经寄存器返回）
    }
    key := intid.AisgApiKeyString(c)                               // 0xd23ca2
    var res []byte
    if v, ok := config.ModelRouteFallback.Load(key); ok && v 是 string { res = []byte(v.(string)) }
                                                                   // 0xd23ccd Load（0x2265c60，E1 nm=config.ModelRouteFallback）；0xd23d00 stringtoslicebyte
    var cacheTimestamp int64
    if v, ok := config.ModelRouteFallbackTimestamp.Load(key); ok { cacheTimestamp = v.(int64) }   // 0xd23d78 Load（0x2265c80）
    cfg, err := config.GetCnf()                                    // 0xd23dd3-0xd23e2d（512B 副本序列，E5）
    expire := 10
    if err == nil { if v, ok := cfg.<field@192>["modelroute_local_expire_second"]; ok { expire = v } }
                                                                   // 0xd23e60 mapaccess2（键 0x1111541/0x1e=30，ELF 直读="modelroute_local_expire_second"，E5）；缺省 10（0xd23e80 CMOVNZ）
    if expire < time.Now().Unix()-cacheTimestamp || res == nil {   // 0xd23e80 time.Now
        api := getDomain() + "/llmsec/model/getModelRoute"         // 0xd23f20/0xd23f39（0x110d07d/0x1b=27，ELF 直读="/llmsec/model/getModelRoute"，E5）
        timeout := getTimeout("adm_model_route")                   // 0xd23f5a（0x10fd383/0xf=15="adm_model_route"，E5）
        ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd23f70；标志字节 [RSP+0x207]
        req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET")     // 0xd23fa2（"GET"）
        req.req.Header[Canonical("Content-Type")] = []string{"application/json"}   // 0xd23fcd+0xd24027
        req.req.Header[Canonical("x-aisg-api-key")] = []string{intid.AisgApiKeyString(c)}   // 0xd24079/0xd240b3+0xd2412d
        req.setting.Transport = http.DefaultTransport              // 0xd241a0 `[RCX+0x58]`（writeBarrier；+0x60 为 Transport data 字）
        req.setting.Retries = 1                                    // 伪代码 setting.Retries=1
        req.setting.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "adm_model_route"}.FilterChain)
                                                                   // 0xd241c7/0xd241e5 闭包{F=0xd257c0,R=pb}；0xd242a3+0xd242fa
        res, err = req.Bytes()                                     // 0xd2435a
        if err != nil {
            if strings.Index(err.Error(), "context canceled") < 0 {
                log.Error(c, "get adm model route api err", err.Error())   // 0xd24398/0xd243a6/0xd243c8；hdr @0x1af4280→{0x110d062,27}（E5）；0xd24463 log.Error 2 参
            }
            if v, ok := config.ModelRouteFallback.Load(key); ok && v 是 string { res = []byte(v.(string)) }   // 0xd244a3/0xd244d2
            config.ModelRouteFallbackTimestamp.Store(key, time.Now().Unix())   // 0xd24543/0xd24558/0xd245d7 convT64/0xd24600 Store
        }
    }
    err2 := json.Unmarshal(res, rsp)                               // 0xd2464e（iface{*ModelRouteResponse 0xf164e0, rsp}，E5）
    if err2 != nil {                                               // 0xd24690 TEST RDX,RDX; JNZ 0xd24810
        log.Error(c, "unmarshal adm model route response err res interface :", err2.Error(), string(res))
                                                                   // 0xd246c4/0xd24719（hdr @0x1af4290→{0x112cd12,54}，E5）
    }
    if v, ok := config.ModelRouteFallback.Load(key); ok && v 是 string {
        res = []byte(v.(string)); err2 = json.Unmarshal(res, rsp)  // 0xd24759/0xd24791/0xd247b5（兜底重解析）
    }
    if err2 == nil {                                               // 0xd24840 TEST RAX;JZ 0xd2499e
        c.Set("model_route", rsp)                                  // 0xd249d0 CALL R8（fun[12]）：键 0x10f92e3/0xb="model_route"（与 ContextModelRoute 同键，E5）
        config.ModelRouteFallback.Store(key, string(res))          // 0xd24a07/0xd24a2d（0x2265c60）
        return rsp 命中值（map[string]map[string]string）, nil, 0  // 0xd24a7d cancel 后成功返回
    }
    log.Error(c, "unmarshal adm model route response err res:", string(res))
                                                                   // 0xd24874/0xd248c9（hdr @0x1af42a0→{0x112358b,43}，E5）
    return 空 map?, errors.New-with-stack("unmarshal adm model route response err"), 0x27c1
                                                                   // 0xd248ce callers + fundamental（msg 0x111d252/0x26=38，ELF 直读="unmarshal adm model route response err"，E5；itab 0x1af6520）
                                                                   // 伪代码 local_5b0=0x27c1=10177；出口 0xd24973 cancel
}
```
- 双缓存：`config.ModelRouteFallback`（@0x2265c60，apiKey→JSON）+ Timestamp（@0x2265c80）；过期键 `modelroute_local_expire_second`（缺省 10s）。命中顺序：gin context（"model_route"）→ sync.Map → 上游 GET `/llmsec/model/getModelRoute`。返回值为 map[string]map[string]string（DWARF ~r0 类型）。
- 双日志头形态与 GetKeyInfo/GetModelConfig 同款（"err res interface :" 54B 用于首败、"err res:" 43B 用于终败——单组内同构事实）；响应无 not-zero/empty 检查（与本组其余大方法不同，逐函数事实：字符串表中无 model route 对应 not-zero/empty 文案，E5）。
- 上游请求特征：GET、Content-Type + x-aisg-api-key 头、Transport=DefaultTransport、Retries=1（伪代码）、PrometheusBuilder（Api=URL，Module="adm_model_route"）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| rsp 堆分配（E5） | 0xd23c67 CALL newobject（0x10427a0 rtype 直读 name="*…ModelRouteResponse"） |
| 上下文缓存命中 | 0xd23c84 CALL ContextModelRoute；0xd23ca2 `TEST RAX,RAX`；`JNZ 0xd24aa8` |
| sync.Map 双缓存（E1） | @0x2265c60/@0x2265c80（nm=config.ModelRouteFallback/Timestamp）；Load @0xd23ccd/0xd23d78/0xd244a3/0xd24759；Store @0xd24600/0xd24a2d |
| 过期键（E5 直读） | 0xd23e60（0x1111541/30="modelroute_local_expire_second"）；缺省 10 |
| URL/场景（E5 直读） | 0xd23f39（0x110d07d/27="/llmsec/model/getModelRoute"）；0xd23f5a（0x10fd383/15="adm_model_route"） |
| c.Set 键（E5） | 0xd249d0 CALL R8：0x10f92e3/11="model_route" + 类型 0xf164e0 |
| 双日志头（E5 直读） | @0x1af4290（54B "err res interface :" 首败）/@0x1af42a0（43B "err res:" 终败）；api err 头 @0x1af4280（27B） |
| fundamental（E5） | 0xd248ce callers + msg 0x111d252/38="unmarshal adm model route response err"；itab 0x1af6520；errno 0x27c1=10177（伪代码） |
| Unmarshal iface（E5） | 0xd2464e/0xd247b5 `LEA RDI,[0xf164e0]` |
| cancel 手工展开 | 出口 CALL RAX @0xd24973/0xd24a7d + 标志字节 [RSP+0x207] |

## 并发面（Go 专项）
- sync.Map 双缓存 Load/Store（并发安全，E2）；c.Set/ContextModelRoute 经 gin RWMutex 族锁（间接）；GetCnf 副本局部无共享。无 goroutine/channel/mutex 直接构造；cancel 标志字节手工展开覆盖 2 出口（无 defer 结构）。

## 未决问题
1. ModelRouteResponse 内部字段到 map[string]map[string]string 的展开路径（成功返回装配段）伪代码视图登记，DIE 级布局归 P08。
2. 上游 `/llmsec/model/getModelRoute` 协议 schema 与 route 映射语义无仓库内证据。

## 证据分级
E1 symtab/段表；E2 asm/伪代码逐坐标；E3 DB 调用边（0 DETERMINED——接口调用形态）；E5 ELF 数据直读（类型 0x10427a0/0xf164e0/0xf8c440、字符串 6 条、duff 512B 实测、sync.Map 符号名、DefaultTransport）。
