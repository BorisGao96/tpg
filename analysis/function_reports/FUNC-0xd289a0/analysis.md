# FUNC-0xd289a0 — `freq_limit_info_repo.(*repo).GetFreqInfo`（频控信息查询：缓存→远端 API→回填缓存）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetFreqInfo(c gin-core.Context, param freq_limit_info_entity.GetFreqInfoParam) (freq_limit_info_entity.GetFreqInfoResponse, error, int)`（DWARF 原型 9 参含双份返回槽；Golang signature [from_rtti_method] 与 DWARF 一致；Golang method in type {@0x00fdf9c0 *freq_limit_info_repo.repo}） |
| 源位 | /go/src/app/internal/web/repository/api_repo/freq_limit_info_repo/repo_result.go:47 |
| 指令数 | 581（entry 0xd289a0，排他端 0xd2969c，body 3324B=0xCFC；asm 头部标签 body_end(excl)=0xd2969b 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3328（=0xD00，pclntab 槽位口径 entry..next entry 0xd296a0，含对齐填充 4B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED 直呼入边。DW 属性"Golang method in type *freq_limit_info_repo.repo"表明该方法属方法集；调用方经接口 itab 间接分发（推断，本报告不下结论；P06 调用图仅记录直呼边） |
| 出边 | 直呼 60 条全 DETERMINED（见下）；另有 5 类间接调用（坐标见语义段）：cache.Get（iface+0x48 槽，0xd28a95）、err.Error（itab+0x18 槽，0xd28f7d/0xd28faa）、cancel（函数值，0xd290fb/0xd29431/0xd29551）、cache.Set（iface+0x78 槽，0xd29502）。间接目标运行时确定，不在 DETERMINED 图内 |
| 直呼目标清单 | newobject(0x412380)×9 @0xd28a18/0xd28be7/0xd28cca/0xd28dc0/0xd28de0/0xd29060/0xd29250/0xd292f5/0xd29396；convT(0x40fac0)@0xd28a34；json.Marshal(0x521c60)@0xd28a43；concatstring2(0x459480)×4 @0xd28a6e/0xd28b06/0xd294a0；stringtoslicebyte(0x4599c0)@0xd28aa4；json.Unmarshal(0x51b400)×2 @0xd28ab8/0xd2921a；getDomain(0xd288c0)@0xd28aed；getTimeout(0xd287a0)@0xd28b24；context.WithTimeout(0x53ea60)@0xd28b3a；httplib.NewBeegoRequestWithCtx(0xd08240)@0xd28b66；convTslice(0x40fdc0)@0xd28b85；(*BeegoHTTPRequest).Body(0xd08580)@0xd28ba0；textproto.CanonicalMIMEHeaderKey(0x741300)×2 @0xd28bcb/0xd28cae；mapassign_faststr(0x417e60)×2 @0xd28c25/0xd28d26；gcWriteBarrier1/2(0x473ca0/0x473cc0)×11；intid.AisgApiKeyString(0xd1abe0)@0xd28c77；growslice(0x4556e0)@0xd28ea1；typedslicecopy(0x418c60)@0xd28ef5；(*BeegoHTTPRequest).Bytes(0xd0a560)@0xd28f52；strings.Index(0x515200)@0xd28f8b；convTstring(0x40fd20)×4；log.Error(0xd1bea0)×3 @0xd29045/0xd292d6/0xd29375；errors.callers(0xa58220)×2 @0xd2904a/0xd29382；log.NewLogger(0xd1b960)@0xd2916d；slicebytetostring(0x459800)×3；zap.(*SugaredLogger).Info(0xad4940)@0xd291f4；convT64(0x40fca0)@0xd29325；morestack_noctxt.abi0(0x471de0)@0xd29683 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读，E5）
```go
// repo_result.go:47
func (r *repo) GetFreqInfo(c Context, param GetFreqInfoParam) (GetFreqInfoResponse, error, int) {
    response := new(GetFreqInfoResponse)           // 0xd28a11 LEA RAX,[0x1041f60]（rtype 直读 name=freq_limit_info_entity.GetFreqInfoResponse size=48，E5）→ 0xd28a18 newobject
    paramJson, _ := json.Marshal(param)            // 0xd28a2d LEA RAX,[0x1041ea0]（GetFreqInfoParam size=64，E5）→ 0xd28a34 convT 装箱 → 0xd28a43 Marshal
    key := "freq_limit_info_" + string(paramJson)  // 0xd28a62 LEA RBX,[0x10fe878]（ELF 直读 'freq_limit_info_'）+ 0xd28a69 ECX=0x10 → 0xd28a6e concatstring2
    if v, _ := r.cache.Get(key); v != "" {         // 0xd28a73-0xd28a95：RDX=[r->[0]](itab)+0x48 方法槽 CALL RDX（间接，0xd28a95）——cache 接口 Get
        if json.Unmarshal([]byte(v), response) == nil {  // 0xd28aa4 stringtoslicebyte → 0xd28ab8 Unmarshal（0xf14fe0=*GetFreqInfoResponse，E5）
            return *response, nil, 0               // 0xd295a2 起返回区拷贝（48B MOVUPS×3 @0xd295aa-0xd295c5），err=nil，r2=0
        }                                          // Unmarshal 失败则继续走远端（落入 miss 分支 0xd28ac9）
    }
    api := r.getDomain(c, "freq_limit_info") + "/llmsec/frequency/info"
                                                   // 0xd28ae1 LEA RDI,[0x10fd40a] scene（ELF 直读 'freq_limit_info'）→ 0xd28aed CALL getDomain(0xd288c0)
                                                   // 0xd28af5 LEA RDI,[0x11065b2] path 0x16（ELF 直读 '/llmsec/frequency/info'）→ 0xd28b06 concatstring2 → [RSP+0xc0]/[RSP+0x70]
    timeout := getTimeout("freq_limit_info")       // 0xd28b18/0xd28b1f（同字面量）→ 0xd28b24 CALL getTimeout(0xd287a0)
    ctx, cancel := context.WithTimeout(context.Background(), timeout)
                                                   // 0xd28b29 LEA RBX,[0x2298dc0]（backgroundCtx itab）+0xd28b33 LEA RAX,[0x1b007b0]（&runtime.zerobase）→ 0xd28b3a CALL WithTimeout
                                                   // cancel 指针存 [RSP+0x190]，活跃标志 [RSP+0x37]=1 @0xd28b47
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")
                                                   // 0xd28b59 LEA RSI,[0x10e9ef7] "POST"（E5 直读）R8D=4 → 0xd28b66 CALL NewBeegoRequestWithCtx → req=[RSP+0x120]
    req.Body(paramJson)                            // 0xd28b85 convTslice → 0xd28ba0 CALL (*BeegoHTTPRequest).Body(0xd08580)
    req.Header["Content-Type"] = []string{"application/json"}
                                                   // 0xd28bad-0xd28bb5 取 req.req(=req+0x10)+0x38=Header；0xd28bc4 LEA RAX,[0x10f9b9d]（'Content-Type' 0xc）→ 0xd28bcb CanonicalMIMEHeaderKey
                                                   // 0xd28be0 LEA RAX,[0xf4d800]（[1]string，E5）→0xd28be7 newobject；元素 'application/json'（0x10fe188/0x10）
                                                   // 0xd28c1e LEA RAX,[0x1038960]（MIMEHeader map 类型，E5 name=textproto.MIMEHeader）→ 0xd28c25 mapassign_faststr；len=cap=1 @0xd28c2a/0xd28c32
    req.Header["X-Aisg-Api-Key"] = []string{intid.AisgApiKeyString(c)}
                                                   // 0xd28c67-0xd28c77 CALL intid.AisgApiKeyString(0xd1abe0)（c=[RSP+0x1f0/0x1f8]）→ key 字符串
                                                   // 0xd28ca2 LEA RAX,[0x10fbe09]（'x-aisg-api-key' 0xe）→ 0xd28cae CanonicalMIMEHeaderKey → 0xd28d26 mapassign_faststr
    req.SetTransport(net/http.DefaultTransport)    // 0xd28d68/0xd28d6f 读全局 0x22426d0/0x22426d8（symtab net/http.DefaultTransport，E1）→ setting+0x58/0x60
    req.Retries = 1                                // 0xd28da0 MOV [setting+0x78],1（setting=RBX=[RSP+0xb8]，0xd28d76）
    req.AddFilter(httplib_filter.PrometheusBuilder{Api: api, Module: "freq_limit_info"}.FilterChain)
                                                   // 0xd28db4 LEA RAX,[0xfd9fe0]（closure struct {F uintptr; R *PrometheusBuilder}，E5 name 直读）→ 0xd28dc0 newobject；F=0xd257c0（方法值）@0xd28dcd
                                                   // 0xd28dd7 LEA RAX,[0xff3100]（httplib_filter.PrometheusBuilder，E5）→ 0xd28de0 newobject；Api=api @0xd28de5-0xd28e12；Module="freq_limit_info"（0x10fd40a/0xf）@0xd28e15-0xd28e24
                                                   // 0xd28e64-0xd28f4b append 到 setting.FilterChains（+0x88/0x90/0x98）：growslice(0xf84820 FilterChain func type)@0xd28ea1 + typedslicecopy@0xd28ef5 + 写屏障回写
    res, err := req.Bytes()                        // 0xd28f52 CALL (*BeegoHTTPRequest).Bytes(0xd0a560) → res{RAX,RBX,RCX} err{RDI,RSI}
    if err != nil {                                // 0xd28f60 TEST RDI,RDI；JZ 0xd2914b（成功）
        if strings.Index(err.Error(), "context canceled") < 0 {
                                                   // 0xd28f7d CALL RCX（err.Error 间接）；0xd28f7f LEA RCX,[0x10fde88]（'context canceled' 0x10，E5）→ 0xd28f8b strings.Index；0xd28f90 JGE 跳过日志
            log.Error(c, "get freq limit info api err interface ", err.Error())
                                                   // 第二次 err.Error @0xd28faa；0xd28fbc newobject [2]interface{}（0xf4c320，E5）参数对（msg=0x1af47d0 字符串头，ELF 直读 'get freq limit info api err interface '）+ convTstring(errStr)
                                                   // 0xd29045 CALL log.Error(0xd1bea0)
        }
        stack := errors.callers()                  // 0xd2904a CALL errors.callers(0xa58220)
        e := &errors.fundamental{msg: "unmarshal freq limit info response err", stack: stack}
                                                   // 0xd29057 LEA RAX,[0x1005b80]（errors.fundamental，E5）→ 0xd29060 newobject；msg len=0x26 ptr=0x111d2c4 @0xd29065/0xd2906d（ELF 直读 'unmarshal freq limit info response err'——Bytes 错误路径与 Unmarshal 错误路径共用同一 msg 常量）
        cancel()                                   // 0xd290f0-0xd290fb CALL RAX（间接）
        return *response, e, 10187                 // 0xd290e2 MOV [RSP+0x38],0x27cb（=10187）；返回区 48B 拷贝 @0xd290a8-0xd290c3；err itab=0x1af6520 @0xd290cb；RET 0xd2914a
    }
    log.Info(c, "request freq limit info res ", string(res))
                                                   // 0xd2916d CALL log.NewLogger(0xd1b960)；msg=0x1af47e0（ELF 直读 'request freq limit info res '）+ slicebytetostring@0xd291b9+convTstring@0xd291c0 → 0xd291f4 CALL zap.(*SugaredLogger).Info(0xad4940)
    if err := json.Unmarshal(res, response); err != nil {
                                                   // 0xd2920b LEA RDI,[0xf14fe0] → 0xd2921a CALL Unmarshal
        log.Error(c, "unmarshal freq limit info response err res interface :", string(res))
                                                   // msg=0x1af47f0（ELF 直读 54B 'unmarshal freq limit info response err res interface :'）→ 0xd292d6 CALL log.Error
    } else if response.StatusCode == 0 {
        r.cache.Set(key, string(res), 60*time.Second)   // 【R5V 勘误（S-20261211-002）】初稿 60000*time.Second 系换算错误
                                                   // key 重组 0xd2948f-0xd294a0（concatstring2）；string(res) 0xd294c4 slicebytetostring
                                                   // 0xd294c9-0xd294d8 R8=[r->[0]](itab)+0x78 方法槽；0xd294f8 MOV R8,0xdf8475800（=60,000,000,000ns=60s 固定 TTL，非 getTimeout 结果；【R5V 勘误（S-20261211-002）】初稿「=60000s≈16h40m」为十进制换算错误——6e10ns=60s，同族 REPORT-FACE-Hex/Decimal 缺陷）
                                                   // 0xd29502 CALL RDX（cache.Set 间接）
        cancel()                                   // 0xd29546-0xd29551 CALL R8（间接）
        return *response, nil, 0                   // 0xd2950c-0xd29527 返回区拷贝；0xd29538 r2=0；RET 0xd295a1
    } else {
        log.Error(c, "freq limit info response not zero interface ", response.StatusCode)
                                                   // msg=0x1af4800（ELF 直读 44B 'freq limit info response not zero interface '）；convT64(StatusCode)@0xd29325 → 0xd29375 CALL log.Error
    }
    stack := errors.callers()                      // 0xd29382 CALL errors.callers
    e := &errors.fundamental{msg: "unmarshal freq limit info response err", stack: stack}
                                                   // 0xd2938f/0xd29396/0xd2939b/0xd293a3（同一 msg 常量 0x111d2c4/0x26）
    cancel()                                       // 0xd29426-0xd29431 CALL RAX
    return *response, e, 10188                     // 0xd29418 MOV [RSP+0x38],0x27cc（=10188）；RET 0xd29480
}
```
- 返回码语义：0=成功（含缓存命中 Unmarshal 成功、远端成功且 StatusCode==0）；10187（0x27cb）=远端请求 Bytes 错误；10188（0x27cc）=响应 Unmarshal 失败或远端 StatusCode!=0。error 一律 errors.fundamental 包装（msg='unmarshal freq limit info response err'，两失败路径共用）。
- 缓存接口（r->偏移 0x0 的 iface 字段 itab/data）：Get(key)→(string)（len 判空 @0xd28a97）、Set(key, val string, ttl time.Duration)；方法槽 itab+0x48/+0x78。TTL=固定 6e10 ns（60s；R5V 勘误同上），与 getTimeout 超时无关。
- 行为观察（事实记录，非缺陷定性）：缓存命中且 Unmarshal 成功的返回路径（0xd295a2-0xd29620）未调用 cancel()，其余路径均调用；由此产生的 ctx 泄漏窗口由 WithTimeout 自身超时兜底。
- 请求参数结构 GetFreqInfoParam 经调用方帧传入（[RSP+0x1a8] 取址装箱，0xd28a25），本轮不展开字段布局（类型侧归 entity 模块报告）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| response/param 类型 | 0xd28a11 LEA 0x1041f60（E5 name=freq_limit_info_entity.GetFreqInfoResponse size=48）；0xd28a2d LEA 0x1041ea0（GetFreqInfoParam size=64） |
| cache.Get 间接调用 | 0xd28a82 `MOV RDX,[itab+0x48]` → 0xd28a95 `CALL RDX`；len 判空 0xd28a97 |
| URL 组装 | 0xd28af5 LEA 0x11065b2/0x16 → 0xd28b06 concatstring2（E5 直读 '/llmsec/frequency/info'） |
| 超时链 | 0xd28b24 CALL getTimeout(0xd287a0) → 0xd28b3a CALL WithTimeout(0x53ea60)；cancel 槽 0xd28b3f |
| 头部注入 | Content-Type: 0xd28bc4+0xd28bcb+0xd28c25；X-Aisg-Api-Key: 0xd28c77(AisgApiKeyString)+0xd28cae+0xd28d26 |
| Transport/Retries/Filter | 0xd28d68-0xd28d9b（DefaultTransport 0x22426d0/8）；0xd28da0 Retries=1；0xd28db4-0xd28f4b Prometheus filter（closure 0xfd9fe0、builder 0xff3100、Module='freq_limit_info'@0xd28e1d） |
| Bytes 错误路径 | 0xd28f60 分支；'context canceled' 0xd28f7f-0xd28f93；log.Error 0xd29045；包装 0xd29057-0xd2909c；cancel 0xd290fb；r2=10187 0xd290e2 |
| 成功路径 | NewLogger 0xd2916d；zap.Info 0xd291f4；Unmarshal 0xd2921a；Set(60000s) 0xd294f8-0xd29502；cancel 0xd29551；r2=0 0xd29538 |
| 失败路径 2/3 | Unmarshal err log 0xd292d6（msg 0x1af47f0）；StatusCode!=0 log 0xd29375（msg 0x1af4800）；公共包装 0xd29382-0xd29418（msg 0x111d2c4/0x26）；cancel 0xd29431；r2=10188 0xd29418 |
| 栈扩容 | 0xd289a0-0xd289ac 前导；0xd29674-0xd29697 慢路径 |

## 并发面（Go 专项）
- 无锁/无原子/无 goroutine/无 channel/无 defer/panic 构造（581 指令逐查，仅 morestack 与 GC 写屏障）。
- 共享状态：r.cache（iface，Get/Set 调用）；调用时序上 Set 在 Get 之后同帧完成，无本函数内并发；cache 实现的线程安全性属实现侧（不在本函数范围）。
- cancel 为 context.CancelFunc 函数值（间接调用）；三条路径调用、一条路径（缓存命中成功）未调用（见上观察）。

## 未决问题
1. r.cache 字段的接口类型/具体实现（go-cache 系？）待 repo 结构体 DWARF 布局报告（方法槽 0x48/0x78 已记录）。
2. errors.fundamental msg 常量在 Bytes 错误路径复用 Unmarshal 文案（'unmarshal freq limit info response err'）是否为源码原意，待 P07 源码重建时人工比对。
3. 入边 0 条：确认调用方（service 层）经接口调用的 itab 落点，归 P05/P06 调用图间接边任务。

## 证据分级
E1 symtab/DWARF（DefaultTransport 全局、方法归属、参数原型）；E2 asm/伪代码逐坐标；E3 DB 调用边（60 条 DETERMINED 直呼全列出）；E5 ELF 数据直读（全部字面量、4 个 rtype 名称、字符串头 0x1af47d0-e、TTL 常量 0xdf8475800=6e10）。
