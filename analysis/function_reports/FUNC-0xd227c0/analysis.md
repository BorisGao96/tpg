# FUNC-0xd227c0 — `app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelConfig`（模型配置拉取 + 本地双缓存 + 模型匹配）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetModelConfig(c gin_core.Context, modelType string) (adm_manage_api_entity.ModelConfigData, error, int)`（DWARF 原型：void (*repo).GetModelConfig(repo *r, gin-core.Context c, string modelType, ModelConfigData ~r0, error ~r1, int ~r2)；rtti：func (*repo) GetModelConfig(core.Context, string) (adm_manage_api_entity.ModelConfigData, error, int)） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:399（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 899（entry 0xd227c0，排他端 0xd23b58，body 5016B=0x1398；asm 头部标签 body_end(excl)=0xd23b57 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=5024（=0x13A0，pclntab 槽位口径 entry..next entry 0xd23b60，含对齐填充 8B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——Repo 接口（itab）调用形态（组内大方法同口径） |
| 出边 | 直呼 29 类 103 条（全经 symtab 解析，主要条目）：duffzero 入口 0x47433d（320B）@0xd2282a、@0xd2286e / newobject(0x412380) @0xd2284f（ModelConfigResponse 64B，E5）/ ContextModelConfig(0xd22720) @0xd22887 / intid.AisgApiKeyString(0xd1abe0) @0xd228c0、@0xd22968、@0xd22c79、@0xd23078、@0xd23143、@0xd23320、@0xd2346e / sync.(*Map).Load(0x47d220) @0xd228eb（ModelConfigFallback @0x2265c20）、@0xd22993（Timestamp @0x2265c40）、@0xd230a3、@0xd2334b / stringtoslicebyte(0x4599c0) @0xd2291a、@0xd230d2、@0xd23380 / GetCnf(0xd17160) @0xd229f8 + duffzero 0x4742f8@0xd229ef + duffcopy 0x474580@0xd22a12/0xd22a35 / mapaccess2_faststr(0x417a80) @0xd22a67 / time.Now(0x4d8300) @0xd22a86、@0xd23158 / getDomain(0xd1e5a0) @0xd22b20 / concatstring2(0x459480) @0xd22b39 / getTimeout(0xd1dd20) @0xd22b5a / context.WithTimeout(0x53ea60) @0xd22b70 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd22ba2 / CanonicalMIMEHeaderKey(0x741300) @0xd22bcd、@0xd22cb3 / newobject([1]string 0xf4d800) @0xd22be9、@0xd22ccf / mapassign_faststr(0x417e60) @0xd22c27、@0xd22d2d / growslice(0x4556e0) @0xd22ea3 + typedslicecopy(0x418c60) @0xd22efa / Bytes(0xd0a560) @0xd22f5a / strings.Index(0x515200) @0xd22fa6 / json.Unmarshal(0x51b400) @0xd2324e、@0xd233a4 / slicebytetostring(0x459800) @0xd232b4、@0xd23520、@0xd23492 / log.Error(0xd1bea0) @0xd23063、@0xd23309、@0xd23575、@0xd23802、@0xd23a16 / convT64(0x40fca0) @0xd231d7 / sync.(*Map).Store(0x47d3e0) @0xd23200（Timestamp）、@0xd234b8（Fallback）/ errors.callers(0xa58220) @0xd2357a、@0xd23a20 / memequal(0x407780) @0xd236c5、@0xd23965 / morestack(0x471de0) @0xd23b26；间接 5 条：CALL RCX @0xd22f98/0xd22fc8（err.Error()）、CALL R8 @0xd2345b（Context itab fun[12]=(*context).Set）、CALL RAX @0xd2363d/0xd23751/0xd238dd（cancel Funcval，标志字节 [RSP+0x207]） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:399
func (r *repo) GetModelConfig(c gin_core.Context, modelType string) (adm_manage_api_entity.ModelConfigData, error, int) {
    // 返回槽 ModelConfigData 320B（duffzero 0x47433d 实测 320B @0xd2282a，E5）
    rsp := new(adm_manage_api_entity.ModelConfigResponse)          // 0xd2284f CALL newobject（0x10426e0，E5：size=64 name="*…ModelConfigResponse"）
    local := ModelConfigResponse{}; duffzero(local, 320B)          // 0xd2286e（0x47433d，320B）
    if ck := ContextModelConfig(c); ck != nil {                    // 0xd22887 CALL ContextModelConfig（c.Get("model_config") 上下文缓存）
        for _, val := range ck.Data {                              // ck.Data []ModelConfigData 遍历（伪代码 do-loop）
            if val.Model == modelType {                            // len 比较 + 0xd236c5/0xd23965 CALL memequal(0x407780)
                return val, nil, 0                                 // duffcopy 320B（0x474628）val → 返回槽（0xd2370d/0xd239ad 两形态）
            }
        }
        log.Error(c, "model config current model info empty")      // 0xd23a16 log.Error 1 参（hdr @0x1af4230→{0x111b9bf,37}="model config current model info empty"，E5）
        return 零值包, errors.New-with-stack("model config current model info empty"), 0x27c0
                                                                   // fundamental（伪代码 msg 0x25=37）；errno 0x27c0=10176
    }
    key := intid.AisgApiKeyString(c)                               // 0xd228c0
    var res []byte
    if v, ok := config.ModelConfigFallback.Load(key); ok && v 是 string { res = []byte(v.(string)) }
                                                                   // 0xd228eb Load（0x2265c20，E1 nm）；0xd2291a stringtoslicebyte
    var cacheTimestamp int64
    if v, ok := config.ModelConfigFallbackTimestamp.Load(key); ok { cacheTimestamp = v.(int64) }
                                                                   // 0xd22993 Load（0x2265c40）
    cfg, err := config.GetCnf()                                    // 0xd229ef-0xd22a35（512B 副本序列，与 getTimeout 同构，E5）
    expire := 10
    if err == nil { if v, ok := cfg.<field@192>["modelconfig_local_expire_second"]; ok { expire = v } }
                                                                   // 0xd22a67 mapaccess2（键 0x1112a33/0x1f=31，ELF 直读="modelconfig_local_expire_second"，E5）；缺省 10（0xd22a86 前 CMOVNZ 链）
    if expire < time.Now().Unix()-cacheTimestamp || res == nil {   // 0xd22a86 time.Now；比较分支
        api := getDomain() + "/llmsec/model/getModelConfig"        // 0xd22b20/0xd22b39（0x110e857/0x1c=28，ELF 直读="/llmsec/model/getModelConfig"，E5）
        timeout := getTimeout("adm_model_config")                  // 0xd22b5a（0x10fe828/0x10=16="adm_model_config"，E5）
        ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd22b70；cancel 标志字节 [RSP+0x207]
        req := httplib.NewBeegoRequestWithCtx(ctx, api, "GET")     // 0xd22ba2（"GET" 0x10e9364/3）
        req.req.Header[Canonical("Content-Type")] = []string{"application/json"}   // 0xd22bcd+0xd22c27
        req.req.Header[Canonical("x-aisg-api-key")] = []string{intid.AisgApiKeyString(c)}  // 0xd22c79/0xd22cb3+0xd22d2d
        req.setting.Transport = http.DefaultTransport              // 0xd22da0 `[RCX+0x58]`
        req.setting.Retries = 1                                    // 伪代码 setting.Retries=1（[RCX+0x60] 为 Transport data 字）
        req.setting.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "adm_model_config"}.FilterChain)
                                                                   // 0xd22dc7/0xd22de5 闭包 0xfd9fe0{F=0xd257c0,R=pb 0xff3100}；0xd22ea3+0xd22efa
        res, err = req.Bytes()                                     // 0xd22f5a
        if err != nil {
            if strings.Index(err.Error(), "context canceled") < 0 {
                log.Error(c, "get adm model config api err", err.Error())   // 0xd22f98/0xd22fa6/0xd22fc8；hdr @0x1af4240→{0x110e83b,28}（E5）；0xd23063 log.Error 2 参
            }
            if v, ok := config.ModelConfigFallback.Load(key); ok && v 是 string { res = []byte(v.(string)) }   // 0xd230a3/0xd230d2
            config.ModelConfigFallbackTimestamp.Store(key, time.Now().Unix())
                                                                   // 0xd23143 AisgApiKeyString（键重取）；0xd23158 time.Now；0xd231d7 convT64；0xd23200 Store
        }
    }
    err2 := json.Unmarshal(res, rsp)                               // 0xd2324e（iface{*ModelConfigResponse 0xf164a0, rsp}，E5）
    if err2 != nil { log.Error(c, "unmarshal adm model config response err res:", string(res)) }
                                                                   // 0xd232b4/0xd23309（hdr @0x1af4260→{0x11244d4,44}，E5）
    if v, ok := config.ModelConfigFallback.Load(key); ok && v 是 string {
        res = []byte(v.(string)); err2 = json.Unmarshal(res, rsp)  // 0xd2334b/0xd23380/0xd233a4（兜底重解析）
    }
    if err2 == nil {                                               // 成功链
        c.Set("model_config", rsp)                                 // 0xd2345b CALL R8（fun[12]=(*context).Set）：键 0x10fa341/0xc="model_config"（与 ContextModelConfig 同键，E5）
        config.ModelConfigFallback.Store(key, string(res))         // 0xd23492/0xd234b8（0x2265c20）
        for _, val := range rsp.Data {                             // rsp.Data []ModelConfigData
            if val.Model == modelType { return val, nil, 0 }       // memequal @0xd236c5；duffcopy 320B @0xd2368a/0xd2370d
        }
        log.Error(c, "model config current model info empty : ", string(res))
                                                                   // 0xd237b2 区域 [2]any（hdr @0x1af4270→{0x111fdb7,40}="model config current model info empty : "，E5）；0xd23802 log.Error
        return 零值包, errors.New-with-stack("model config current model info empty"), 0x27c0
                                                                   // 0xd23520 区域 + 0xd23807/0xd23a20 callers + fundamental（msg 37B）；errno 0x27c0=10176
    }
    log.Error(c, "unmarshal adm model config response err res:", string(res))   // 0xd23575（同 hdr @0x1af4260）
    return 零值包, errors.New-with-stack("unmarshal adm model config response err"), 0x27c0
                                                                   // 0xd2357a/0xd2358e callers+fundamental（msg 0x111e968/0x27=39="unmarshal adm model config response err"，E5；itab 0x1af6520）
                                                                   // 出口 duffcopy 320B @0xd2388a/0xd2392a/0xd23a8e + cancel CALL @0xd238dd
}
```
- 双缓存：`config.ModelConfigFallback`（@0x2265c20，apiKey→JSON）+ `config.ModelConfigFallbackTimestamp`（@0x2265c40，apiKey→Unix 秒）；过期键 `modelconfig_local_expire_second`（缺省 10s）。命中顺序：gin context（ContextModelConfig，键 "model_config"）→ sync.Map → 上游 GET `/llmsec/model/getModelConfig`。
- 模型匹配：响应 Data 为 []ModelConfigData，遍历以 `val.Model == modelType`（len+memequal，0xd236c5/0xd23965）选型；未命中 → "model config current model info empty[: ]" 两形态错误（带/不带冒号后缀的日志头 37B/40B），errno 0x27c0=10176；unmarshal 终败 → "unmarshal adm model config response err"，errno 0x27c0=10176（同码）。
- ModelConfigData 320B（E5：返回槽 duffzero/duffcopy 320B 实测；字段 Model/InnerModel string、Stop []string 等，伪代码 auVar 展开）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 320B 返回槽（E5 实测） | duffzero 0x47433d @0xd2282a/0xd2286e；duffcopy 0x474628 @0xd235ea/0xd2368a/0xd2370d/0xd2388a/0xd2392a/0xd239ad/0xd23a8e（入口 0x474628 实测 320B） |
| rsp 堆分配（64B，E5） | 0xd2284f（0x10426e0 rtype 直读 size=64 name="*…ModelConfigResponse"） |
| 上下文缓存 | 0xd22887 CALL ContextModelConfig；命中遍历+匹配（memequal 0xd236c5/0xd23965，比较对象=modelType 入参） |
| sync.Map 双缓存（E1） | @0x2265c20/@0x2265c40（nm=config.ModelConfigFallback/Timestamp）；Load @0xd228eb/0xd22993/0xd230a3/0xd2334b；Store @0xd23200/0xd234b8 |
| 过期键（E5 直读） | 0xd22a67（0x1112a33/31="modelconfig_local_expire_second"）；缺省 10 |
| URL/场景（E5 直读） | 0xd22b39（0x110e857/28="/llmsec/model/getModelConfig"）；0xd22b5a（0x10fe828/16="adm_model_config"） |
| c.Set 键（E5） | 0xd2345b CALL R8：0x10fa341/12="model_config" + 类型 0xf164a0 |
| 错误文案（E5 直读） | hdr @0x1af4230(37B)/0x1af4240(28B)/0x1af4250(55B)/0x1af4260(44B)/0x1af4270(40B)；fundamental msg 0x111e968/39；itab 0x1af6520 |
| errno | 0x27c0=10176（empty 与 unmarshal 两路径同码；伪代码 0x27c0 两处） |
| DefaultTransport | 0xd22da0 `[RCX+0x58]`（writeBarrier） |
| cancel 手工展开 | 出口 CALL RAX @0xd2363d/0xd23751/0xd238dd + 标志字节 [RSP+0x207] |

## 并发面（Go 专项）
- sync.Map 双缓存 Load/Store（并发安全，E2）；c.Set/ContextModelConfig 经 gin RWMutex 族锁（间接）；cfg.<field@192> mapaccess 读局部副本无共享。无 goroutine/channel/mutex 直接构造；cancel 标志字节手工展开覆盖 3+ 出口（无 defer 结构）。AisgApiKeyString 在错误路径被重复调用（0xd23143/0xd23320/0xd2346e）以重取缓存键——重复调用为逐次执行，无共享。

## 未决问题
1. ModelConfigData 320B 字段级 DIE 布局（Model/InnerModel/Stop…）归 P08；本报告按伪代码视图登记。
2. "model config current model info empty" 带冒号（40B）与不带冒号（37B）两日志头的使用条件（上下文缓存命中 vs 上游成功路径）已按坐标分配，但为何两文案并存（疑似源码两处字符串字面量）无源码佐证。
3. 上游 `/llmsec/model/getModelConfig` 协议 schema 无仓库内证据。

## 证据分级
E1 symtab/段表；E2 asm/伪代码逐坐标；E3 DB 调用边（0 DETERMINED——接口调用形态）；E5 ELF 数据直读（类型 0x10426e0/0xf164a0/0xf8c440/0xf4d800/0xfd9fe0/0xff3100、字符串 8 条、duff 320B/512B 实测、sync.Map 符号名、DefaultTransport 全局）。
