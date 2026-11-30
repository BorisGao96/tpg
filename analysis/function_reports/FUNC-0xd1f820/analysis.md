# FUNC-0xd1f820 — `app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).PreReportUse`（用量预上报）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) PreReportUse(c gin_core.Context, params adm_manage_api_entity.PreReportUseParam) (adm_manage_api_entity.PreReportUseResponse, error, int)`（DWARF 原型：void (*repo).PreReportUse(repo *r, gin-core.Context c, PreReportUseParam params, PreReportUseResponse ~r0, error ~r1, int ~r2)；rtti：func (*repo) PreReportUse(core.Context, adm_manage_api_entity.PreReportUseParam) (PreReportUseResponse, error, int)） |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:240（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 523（entry 0xd1f820，排他端 0xd203c5，body 2981B=0xBA5；asm 头部标签 body_end(excl)=0xd203c4 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3008（=0xBC0，pclntab 槽位口径 entry..next entry 0xd203e0，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——方法经 Repo 接口（itab）调用，冻结图只含 rel32 直呼边（组内其余 (*repo) 大方法同为 0，逐函数事实非家族概括） |
| 出边 | 直呼 26 类 59 条（全经 symtab 解析）：newobject(0x412380) @0xd1f887（PreReportUseResponse 32B，E5）/ intid.IsPrivateBool(0xd1a0a0) @0xd1f8ac / getDomain(0xd1e5a0) @0xd1f8b9 / concatstring2(0x459480) @0xd1f8d2 / convT(0x40fac0) @0xd1f8f3 / json.Marshal(0x521c60) @0xd1f902 / newobject([3]any 0xf4f480) @0xd1f93a / convTstring(0x40fd20) @0xd1f969 / log.Error(0xd1bea0) @0xd1fa00 / errors.Wrap(0xa57240) @0xd1fa20 / getTimeout(0xd1dd20) @0xd1fad0 / context.WithTimeout(0x53ea60) @0xd1fae6 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd1fb12 / convTslice(0x40fdc0) @0xd1fb31 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd1fb48 / textproto.CanonicalMIMEHeaderKey(0x741300) @0xd1fb73、@0xd1fc2f / newobject([1]string 0xf4d800) @0xd1fb8c、@0xd1fc48 / mapassign_faststr(0x417e60) @0xd1fbc7、@0xd1fc83（MIMEHeader 0x1038960）/ growslice(0x4556e0) @0xd1fde6 + typedslicecopy(0x418c60) @0xd1fe34 / Bytes(0xd0a560) @0xd1fe8e / strings.Index(0x515200) @0xd1fec0 / json.Unmarshal(0x51b400) @0xd20095 / newobject([2]any 0xf4c320) @0xd200b0、@0xd2014e / slicebytetostring(0x459800) @0xd200e0 / log.Error @0xd20135 / errors.callers(0xa58220) @0xd2013a + newobject(fundamental 0x1005b80) @0xd2014e / morestack(0x471de0) @0xd203a1；间接 5 条：CALL RCX @0xd1f924/0xd1feb0（err.Error()，[itab+0x18]）、CALL RDX @0xd1fee0（err.Error()）、CALL RSI @0xd2003c、CALL RAX @0xd201f3/0xd2028c（cancel Funcval——标志位 [RSP+0x37] 手工展开，无 defer 结构） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:240
func (r *repo) PreReportUse(c gin_core.Context, params adm_manage_api_entity.PreReportUseParam) (adm_manage_api_entity.PreReportUseResponse, error, int) {
    rsp := new(adm_manage_api_entity.PreReportUseResponse)  // 0xd1f887 CALL newobject（类型 0x100f760，E5：size=32 name="*…PreReportUseResponse"）
    if intid.IsPrivateBool(c) {                              // 0xd1f8ac CALL 0xd1a0a0；0xd1f8b3 TEST AL; JNZ 0xd202cc
        return *rsp, nil, 0                                  // 0xd202cc 起：拷 rsp 4 字到返回寄存器、err/errno 清零（XOR ESI/R8/R9），私有渠道不上报（errno 0）
    }
    api := getDomain() + "/manage_api/pre_report_use"        // 0xd1f8b9 getDomain；0xd1f8d2 concatstring2（0x110ba1d/0x1a=26，ELF 直读="/manage_api/pre_report_use"，E5）
    body, err := json.Marshal(params)                        // 0xd1f8f3 convT（*PreReportUseParam 0x109dd20，144B，E5）装箱 eface → 0xd1f902 CALL json.Marshal(0x521c60)
    if err != nil {
        log.Error(c, "adm pre report param marshal err", err.Error(), <3rd 参>)
                                                             // 0xd1f924 CALL RCX（err.Error()）；0xd1f969 convTstring；hdr @0x1af4160→{0x11140a5,32}="adm pre report param marshal err"（E5）
                                                             // 0xd1fa00 log.Error 3 参
        return *rsp, errors.Wrap(err, "adm pre report param marshal err"), 0x27c7
                                                             // 0xd1fa20 errors.Wrap（msg 0x11140a5/32 与日志头同串，单函数内复用，E5）
                                                             // 0xd2003c 出口：errno [RSP+0x38]=0x27c7=10183 → CALL RSI=cancel → 返回
    }
    timeout := getTimeout("adm_pre_report_use")              // 0xd1fad0 CALL getTimeout（场景 0x1101053/0x12=18，ELF 直读="adm_pre_report_use"，E5）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)
                                                             // 0xd1fae6 CALL WithTimeout（parent 0x1b007b0+zerobase 0x2298dc0）；cancel 存 [RSP+0x140]，标志字节 [RSP+0x37]
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")  // 0xd1fb12 CALL（method 0x10e9ef7/4="POST"，E5 直读）
    req.Body(paramsJson)                                     // 0xd1fb31 convTslice 装箱 []byte → 0xd1fb48 CALL Body(0xd08580)（内部类型校验 []byte 0xf293e0）
    req.req.Header[Canonical("token")] = []string{"<已脱敏，静态字面量 28B @0x110e803>"}   // 值 ELF 直读已核对，按 AGENTS §12 脱敏
                                                             // 0xd1fb73 Canonical（0x10ef2d2/5="token"，E5）；0xd1fb8c newobject([1]string)；值 {0x110e803,0x1c=28}
                                                             // ELF 直读 28B 已核对（硬编码令牌，值按 AGENTS §12 脱敏，E5）；0xd1fbc7 mapassign
    req.req.Header[Canonical("Content-Type")] = []string{"application/json"}
                                                             // 0xd1fc2f Canonical（0x10f9b9d/0xc）；0xd1fc48+0xd1fc83（值与 GetKeyInfo 同串 0x10fc277/16，E5）
    req.setting.Transport = http.DefaultTransport            // 0xd1fce9 writeBarrier `[RBX+0x58]`
    req.setting.Retries = 1                                  // 伪代码 setting.Retries=1（与 ReportUse 同款 [X+0x78]=1 形态）
    req.setting.FilterChains = append(…, PrometheusBuilder{Api: api, Module: <module 串>}.FilterChain)
                                                             // 0xd1fd10/0xd1fd2e 闭包 0xfd9fe0{F=0xd257c0, R=0xff3100}；0xd1fde6 growslice + 0xd1fe34 typedslicecopy
    res, err = req.Bytes()                                   // 0xd1fe8e CALL Bytes
    if err != nil {
        if strings.Index(err.Error(), "context canceled") >= 0 { … } // 0xd1feb0 CALL RCX；0xd1fec0 CALL strings.Index（0x10fde88/0x10="context canceled"，E5）
        log.Error(c, "adm pre report api err", err.Error(), <3rd 参>) // 0xd1fee0 CALL RDX（err.Error()）；hdr @0x1af4170→{0x1106518,22}（E5）；0xd1ffb9 log.Error 3 参
        return *rsp, errors.Wrap(err, "adm pre report api err"), 0x27c7
                                                             // 0xd1ffd7 errors.Wrap（msg 0x1106518/22，E5）；同 0xd2003c 出口 errno 10183
    }
    err2 := json.Unmarshal(res, rsp)                         // 0xd20095 CALL Unmarshal（iface{*PreReportUseResponse 0xf165a0, rsp}，E5）
    if err2 != nil {
        log.Error(c, "unmarshal pre use response err res:", string(res))
                                                             // 0xd200e0 slicebytetostring；0xd20135 log.Error 2 参（hdr @0x1af4180→{0x111884d,35}，E5）
        return *rsp, errors.New-with-stack("unmarshal pre use response err"), 0x27c5
                                                             // 0xd2013a callers + 0xd2014e fundamental（msg 0x1111523/0x1e=30，ELF 直读="unmarshal pre use response err"，E5；itab 0x1af6520）
                                                             // 0xd201f3 出口 errno 0x27c5=10181 → CALL RAX=cancel
    }
    return *rsp, nil, 0                                      // 0xd2028c 出口 errno [RSP+0x38]=0 → CALL RAX=cancel → 返回
}
```
- 业务门卫：`intid.IsPrivateBool(c)` 为真时不上报（返回零值 rsp、nil、0）——0xd202cc 出口仅回载 rsp 4 字并清零 err/errno（E2）。
- 请求特征：POST `/manage_api/pre_report_use`，硬编码 header `token: <已脱敏>`（静态字面量 28B @0x110e803，E5 直读已核对；本函数与 ReportUse 复用同一令牌串）+ `Content-Type: application/json`；Transport=DefaultTransport、Retries=1、PrometheusBuilder FilterChain。
- 返回寄存器 ABI：响应结构 32B=4 字（RAX/RBX/RCX/RDI），error 2 字 + int errno 随后（0xd20303-0xd20345 出口逐字回载，E2）——errno 三值：0 成功 / 0x27c7=10183 包装错误（marshal/api）/ 0x27c5=10181 unmarshal 失败。
- 与组内 ReportUse（FUNC-0xd203e0）骨架同构（marshal→POST→Bytes→unmarshal 四段+三出口 errno 体系），差异为 URL/param/响应类型与 errno 值（单组内事实，逐函数登记见各文件）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| rsp 堆分配（32B，E5） | 0xd1f887 CALL newobject（0x100f760 rtype 直读 size=32 name="*…PreReportUseResponse"） |
| 私有渠道门卫 | 0xd1f8ac CALL 0xd1a0a0；0xd1f8b3 `JNZ 0xd202cc`；0xd202cc-0xd20345 零值返回块 |
| URL 后缀（E5 直读） | 0xd1f8d2 concatstring2（0x110ba1d/26="/manage_api/pre_report_use"） |
| param 类型（E5） | 0xd1f8f3 convT（0x109dd20 size=144 name="*…PreReportUseParam"）→ 0xd1f902 json.Marshal |
| 硬编码 token（E5 直读） | 0xd1fb8c+值 {0x110e803,28}="<已脱敏，值 ELF 直读已核对 §12>"；Canonical 键 0x10ef2d2/5="token" |
| cancel 手工展开 | [RSP+0x140] 存 @0xd1faeb；三出口 CALL RSI/RAX @0xd2003c/0xd201f3/0xd2028c + 标志字节 [RSP+0x37]（无 defer 结构） |
| errno 体系 | 0x27c7=10183（0xd2003c）、0x27c5=10181（0xd201f3）、0（0xd2028c/0xd2030c） |
| Wrap/fundamental（E5） | 0xd1fa20/0xd1ffd7 errors.Wrap（0xa57240）；0xd2013a callers + fundamental（0x1111523/30）；itab 0x1af6520 |
| Unmarshal iface（E5） | 0xd20095 `LEA RDI,[0xf165a0]`（*PreReportUseResponse） |

## 并发面（Go 专项）
- 无共享可变状态：rsp 为本次调用堆分配；cancel 以标志字节+出口手工 CALL 展开（无 defer 结构，E2）；无 goroutine/channel/mutex/sync 调用（523 指令逐查）。无裸 map 并发访问。硬编码 token 属敏感常量（记安全观察，非并发面）。

## 未决问题
1. IsPrivateBool 判定依据（context 何字段）属 intid 包范围。
2. errors.Wrap 第三处日志（0xd1fa00/0xd1ffb9）的第 3 参具体内容（伪代码为 string(err)/key 类 spill，寄存器链未完全静态确认）——HYPOTHESIS 级，不影响主语义。
3. 上游 `/manage_api/pre_report_use` 协议 schema 无仓库内证据。

## 证据分级
E1 symtab；E2 asm/伪代码逐坐标；E3 DB 调用边（0 DETERMINED——接口调用形态，已注明口径）；E5 ELF 数据直读（类型 0x100f760/0x109dd20/0xf165a0/0xf4d800/0xf4c320/0xf4f480/0xfd9fe0/0xff3100、字符串 6 条、硬编码 token、fundamental msg、itab 0x1af6520）。
