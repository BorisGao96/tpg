# FUNC-0xd296a0 — `freq_limit_info_repo.(*repo).GetRandomRejectLibrary`（随机拒答库查询：缓存→远端 API→回填缓存）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetRandomRejectLibrary(c gin-core.Context, param freq_limit_info_entity.GetRandomRejectLibraryParam) (freq_limit_info_entity.GetRandomRejectLibraryResponse, error, int)`（DWARF 原型 9 参含双份返回槽；Golang signature [from_rtti_method]；Golang method in type {@0x00fdf9c0 *freq_limit_info_repo.repo}） |
| 源位 | /go/src/app/internal/web/repository/api_repo/freq_limit_info_repo/repo_result.go:93 |
| 指令数 | 581（entry 0xd296a0，排他端 0xd2a39c，body 3324B=0xCFC；asm 头部标签 body_end(excl)=0xd2a39b 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3328（=0xD00，pclntab 槽位口径 entry..next entry 0xd2a3a0，含对齐填充 4B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED 直呼入边。DW 属性"Golang method in type *freq_limit_info_repo.repo"表明方法属方法集；调用方经接口 itab 间接分发（推断，不下结论） |
| 出边 | 直呼 60 条全 DETERMINED，与 FUNC-0xd289a0 目标集合逐一相同（见下清单）；间接调用 5 类：cache.Get（iface+0x48 槽，0xd29795）、err.Error（itab+0x18 槽，0xd29c7d/0xd29caa）、cancel（函数值，0xd29dfb/0xd2a131/0xd2a251）、cache.Set（iface+0x78 槽，0xd2a202） |
| 直呼目标清单 | newobject(0x412380)×9 @0xd29718/0xd298e7/0xd299ca/0xd29ac0/0xd29ae0/0xd29d60/0xd29f50/0xd29ff5/0xd2a096；convT(0x40fac0)@0xd29734；json.Marshal(0x521c60)@0xd29743；concatstring2(0x459480)×4 @0xd2976e/0xd29806/0xd2a1a0；stringtoslicebyte(0x4599c0)@0xd297a4；json.Unmarshal(0x51b400)×2 @0xd297b8/0xd29f1a；getDomain(0xd288c0)@0xd297ed；getTimeout(0xd287a0)@0xd29824；context.WithTimeout(0x53ea60)@0xd2983a；httplib.NewBeegoRequestWithCtx(0xd08240)@0xd29866；convTslice(0x40fdc0)@0xd29885；(*BeegoHTTPRequest).Body(0xd08580)@0xd298a0；textproto.CanonicalMIMEHeaderKey(0x741300)×2 @0xd298cb/0xd299ae；mapassign_faststr(0x417e60)×2 @0xd29925/0xd29a26；gcWriteBarrier1/2(0x473ca0/0x473cc0)×11；intid.AisgApiKeyString(0xd1abe0)@0xd29977；growslice(0x4556e0)@0xd29ba1；typedslicecopy(0x418c60)@0xd29bf5；(*BeegoHTTPRequest).Bytes(0xd0a560)@0xd29c52；strings.Index(0x515200)@0xd29c8b；convTstring(0x40fd20)×4；log.Error(0xd1bea0)×3 @0xd29d45/0xd29fd6/0xd2a075；errors.callers(0xa58220)×2 @0xd29d4a/0xd2a082；log.NewLogger(0xd1b960)@0xd29e6d；slicebytetostring(0x459800)×3；zap.(*SugaredLogger).Info(0xad4940)@0xd29ef4；convT64(0x40fca0)@0xd2a025；morestack_noctxt.abi0(0x471de0)@0xd2a383 |

## 与 FUNC-0xd289a0 的同构性（逐指令核对）
本函数与 FUNC-0xd289a0（GetFreqInfo）为字节级同构对：两条 581 指令流按序逐条比对（操作码字节列 diff），差异仅以下 4 类，指令条数与控制流完全一致——
1. 入参槽位：GetRandomRejectLibraryParam 体积大 16B（rtype 0x1056060 size=96 vs GetFreqInfoParam 0x1041ea0 size=64），调用方帧引用槽整体 +0x20（如 self/c/param 溢出槽 [RSP+0x208/0x210/0x218] vs [RSP+0x1e8/0x1f0/0x1f8]）；
2. 字面量：缓存键前缀 'random_reject_library_'（0x11065c8/0x16）、scene 'random_reject_library'（0x11051b8/0x15）、API 路径 '/llmsec/reject-library/getRandomRejectLibrary'（0x1125707/0x2d）、Module 'random_reject_library'、4 条日志 msg（0x1af4810/20/30/40）、包装 msg 'unmarshal random reject library response err'（0x1124584/0x2c）（全部 ELF 直读核对）；
3. 返回码：0x27cd（=10189，Bytes 错误路径，@0xd29de2）、0x27ce（=10190，Unmarshal/StatusCode!=0 路径，@0xd2a118）；
4. 少量相邻指令调度重排（4 处成对交换，字节 diff 行 271/345/494/541 邻域），不影响语义。
语义伪源码、坐标结构、缓存 TTL、错误包装方式与 FUNC-0xd289a0 报告逐一对应，以下仅列本函数自身坐标与差异事实（不复制同构结论当新证据）。

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读，E5）
```go
// repo_result.go:93
func (r *repo) GetRandomRejectLibrary(c Context, param GetRandomRejectLibraryParam) (GetRandomRejectLibraryResponse, error, int) {
    response := new(GetRandomRejectLibraryResponse)   // 0xd29711 LEA RAX,[0x100f2e0]（E5 name=freq_limit_info_entity.GetRandomRejectLibraryResponse size=48）→ 0xd29718 newobject
    paramJson, _ := json.Marshal(param)               // 0xd2972d/0xd2973c LEA 0x1056060（GetRandomRejectLibraryParam size=96，E5）→ 0xd29734 convT → 0xd29743 Marshal
    key := "random_reject_library_" + string(paramJson) // 0xd29762 LEA RBX,[0x11065c8]（E5 直读）+ECX=0x16 → 0xd2976e concatstring2
    if v, _ := r.cache.Get(key); v != "" {            // 0xd29795 CALL RDX（iface+0x48 槽，间接）
        if json.Unmarshal([]byte(v), response) == nil { // 0xd297a9 LEA RDI,[0xf15060]（ptr 类型，E5 直读 name=*freq_limit_info_entity.GetRandomRejectLibraryResponse）→ 0xd297b8 CALL Unmarshal
            return *response, nil, 0                  // 0xd2a2a2 邻域返回区拷贝（同构 GFI 0xd295a2 路径），err=nil，r2=0
        }
    }
    api := r.getDomain(c, "random_reject_library") + "/llmsec/reject-library/getRandomRejectLibrary"
                                                      // 0xd297e1 LEA RDI,[0x11051b8] scene → 0xd297ed CALL getDomain；0xd297f5 LEA RDI,[0x1125707] path 0x2d → 0xd29806 concatstring2
    timeout := getTimeout("random_reject_library")    // 0xd29818 LEA RAX,[0x11051b8] → 0xd29824 CALL getTimeout(0xd287a0)
    ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xd2983a CALL WithTimeout；cancel 槽 [RSP+0x190]；标志 [RSP+0x37]=1
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")   // 0xd29859 LEA RSI,[0x10e9ef7] → 0xd29866 CALL
    req.Body(paramJson)                               // 0xd29885 convTslice → 0xd298a0 CALL Body
    req.Header["Content-Type"] = []string{"application/json"}   // 0xd298c4 LEA 'Content-Type' → 0xd298cb Canonical → 0xd29925 mapassign
    req.Header["X-Aisg-Api-Key"] = []string{intid.AisgApiKeyString(c)}   // 0xd29977 CALL AisgApiKeyString；0xd299a2 LEA 'x-aisg-api-key' → 0xd299ae Canonical → 0xd29a26 mapassign
    req.SetTransport(net/http.DefaultTransport)       // 同构 GFI（全局 0x22426d0/8，E1）
    req.Retries = 1                                   // 同构 GFI
    req.AddFilter(httplib_filter.PrometheusBuilder{Api: api, Module: "random_reject_library"}.FilterChain)
                                                      // closure 0xfd9fe0 + builder 0xff3100；Module len=0x15 @0xd29b15（MOV [RAX+0x18],0x15）；growslice 0xd29ba1；typedslicecopy 0xd29bf5
    res, err := req.Bytes()                           // 0xd29c52 CALL Bytes
    if err != nil {                                   // 同构 GFI：'context canceled' 0xd29c7f-0xd29c93；strings.Index 0xd29c8b
        if strings.Index(err.Error(), "context canceled") < 0 {
            log.Error(c, "get random reject library api err interface ", err.Error())   // msg=0x1af4810（E5 直读 44B）；err.Error 0xd29c7d/0xd29caa；log.Error 0xd29d45
        }
        stack := errors.callers()                     // 0xd29d4a
        e := &errors.fundamental{msg: "unmarshal random reject library response err", stack: stack}   // 0xd29d57-0xd29d6d（msg 0x1124584/0x2c，E5 直读 44B）
        cancel()                                      // 0xd29dfb CALL RAX
        return *response, e, 10189                    // 0xd29de2 MOV [RSP+0x38],0x27cd
    }
    log.Info(c, "request random reject library res ", string(res))   // NewLogger 0xd29e6d；msg=0x1af4820（E5 直读 34B）；zap.Info 0xd29ef4
    if err := json.Unmarshal(res, response); err != nil {   // 0xd29f0b LEA RDI,[0xf15060] → 0xd29f1a CALL Unmarshal
        log.Error(c, "unmarshal random reject library response err res interface :", string(res))   // msg=0x1af4830（E5 直读 60B）；log.Error 0xd29fd6
    } else if response.StatusCode == 0 {
        r.cache.Set(key, string(res), 60000*time.Second)   // key 重组 0xd2a183-0xd2a1a0（0x11065c8/0x16）；TTL 0xd2a1f8 MOV R8,0xdf8475800（=6e10ns=60000s）；0xd2a202 CALL RDX（iface+0x78 槽）
        cancel()                                      // 0xd2a251 CALL R8
        return *response, nil, 0
    } else {
        log.Error(c, "random reject library response not zero interface ", response.StatusCode)   // msg=0x1af4840（E5 直读 50B）；convT64 0xd2a025；log.Error 0xd2a075
    }
    stack := errors.callers()                         // 0xd2a082
    e := &errors.fundamental{msg: "unmarshal random reject library response err", stack: stack}   // 0xd2a08f-0xd2a0a3（同 msg 0x1124584/0x2c）
    cancel()                                          // 0xd2a131 CALL RAX
    return *response, e, 10190                        // 0xd2a118 MOV [RSP+0x38],0x27ce
}
```
- 返回码语义：0=成功；10189（0x27cd）=远端 Bytes 错误；10190（0x27ce）=Unmarshal 失败或 StatusCode!=0。缓存 TTL 与 FUNC-0xd289a0 相同：固定 0xdf8475800=6e10 ns（60000s）。
- 缓存命中且 Unmarshal 成功的返回路径未调用 cancel()（同构 GFI 的行为观察，坐标：本函数成功返回块位于 0xd2a2a2 邻域至 0xd2a373，块内无 cancel 间接调用——与 GFI 0xd295a2-0xd29620 逐指令对应）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| response/param 类型 | 0xd29711 LEA 0x100f2e0；0xd2972d/0xd2973c LEA 0x1056060（E5 name/size 直读） |
| cache.Get 间接调用 | 0xd29795 CALL RDX |
| URL 组装 | 0xd297f5 LEA 0x1125707/0x2d → 0xd29806 concatstring2 |
| 超时链 | 0xd29824 CALL getTimeout → 0xd2983a CALL WithTimeout |
| 头部注入 | Content-Type 0xd298c4-0xd29925；X-Aisg-Api-Key 0xd29977+0xd299ae+0xd29a26 |
| Filter/Transport/Retries | 0xd29b15 Module len 0x15；growslice 0xd29ba1；typedslicecopy 0xd29bf5 |
| 错误/成功路径 | Bytes 0xd29c52；api err log 0xd29d45（msg 0x1af4810）；wrap 0xd29d65-0xd29d6d+cancel 0xd29dfb+r2 0x27cd @0xd29de2；zap.Info 0xd29ef4（msg 0x1af4820）；Unmarshal 0xd29f1a；unmarshal log 0xd29fd6（msg 0x1af4830）；Set 0xd2a1f8-0xd2a202（TTL 0xdf8475800）；cancel 0xd2a251；status log 0xd2a075（msg 0x1af4840）；wrap2 0xd2a09b-0xd2a118+r2 0x27ce+cancel 0xd2a131 |
| 栈扩容 | 0xd296a0-0xd296ac 前导；0xd2a374-0xd2a397 慢路径 |

## 并发面（Go 专项）
- 与 FUNC-0xd289a0 同构结论一致（本函数 581 指令逐查复核）：无锁/原子/goroutine/channel/defer/panic 构造；共享状态仅 r.cache（Get/Set 间接调用）；cancel 三路径调用、缓存命中成功路径未调用（0xd2a251 邻域为唯一 Set 后 cancel 点）。

## 未决问题
1. r.cache 接口类型/实现（同 GFI，方法槽 0x48/0x78）。
2. 返回码 10189/10190 与 GFI 的 10187/10188 的编号分配规则待 service 层报告对照。
3. 入边 0 条：同 GFI，接口分发落点归调用图间接边任务。

## 证据分级
E1 symtab/DWARF（DefaultTransport、方法归属）；E2 asm/伪代码逐坐标 + 与 FUNC-0xd289a0 的逐指令字节 diff 核对；E3 DB 调用边（60 条 DETERMINED 全列出）；E5 ELF 数据直读（全部字面量、rtype 名称、8 个字符串头、TTL 常量）。
