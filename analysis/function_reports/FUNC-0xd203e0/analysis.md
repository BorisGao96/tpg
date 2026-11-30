# FUNC-0xd203e0 — `app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).ReportUse`（用量正式上报）

## 身份
| 项 | 值 |
|---|---|
| 签名 | 参数/返回按实测推断（本函数反编译失败，asm 头无 DWARF 原型块）：`func (r *repo) ReportUse(c gin_core.Context, params adm_manage_api_entity.ReportUseParam) (adm_manage_api_entity.ReportUseResponse, error, int)` —— 依据：c iface 入参溢出 [RSP+0x198/0x1a0]（0xd203xx 前导）；params 以 *ReportUseParam 类型描述符装箱（0xd204ba convT，0x1068520，56B，E5）；返回槽 32B 响应 + error + int errno（0x27c9/0x27ca/0）。**HYPOTHESIS 级标注**：params 传值/传指与完整形参表未经 DWARF 证实 |
| 源位 | /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:277（DWARF decl 行；伪代码头无 Golang source 行——反编译失败文件只含 DECOMPILE FAILED 注记） |
| 指令数 | 512（entry 0xd203e0，排他端 0xd20f25，body 2885B=0xB45；asm 头部标签 body_end(excl)=0xd20f24 实为含端值（导出器 getMaxAddress），排他端=标签+1） |
| 槽位口径 | function_master.function_size=2912（=0xB60，pclntab 槽位口径 entry..next entry 0xd20f40，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——Repo 接口（itab）调用形态（组内大方法同口径，逐函数事实） |
| 出边 | 直呼 26 类 59 条（全经 symtab 解析）：newobject(0x412380) @0xd2044a（ReportUseResponse 32B，E5）/ intid.IsPrivateBool(0xd1a0a0) @0xd2046f / getDomain(0xd1e5a0) @0xd20480 / concatstring2(0x459480) @0xd20499 / convT(0x40fac0) @0xd204ba / json.Marshal(0x521c60) @0xd204c9 / log.Error(0xd1bea0) @0xd205c4 / errors.Wrap(0xa57240) @0xd205e2 / getTimeout(0xd1dd20) @0xd20680 / context.WithTimeout(0x53ea60) @0xd20696 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd206c2 / convTslice(0x40fdc0) @0xd206e1 / Body(0xd08580) @0xd206f8 / CanonicalMIMEHeaderKey(0x741300) @0xd20723、@0xd207e8 / newobject([1]string 0xf4d800) @0xd20740、@0xd20801 / mapassign_faststr(0x417e60) @0xd20780、@0xd20840 / [X+0x78]=1（Retries，0xd208d5）/ newobject 闭包 0xfd9fe0 @0xd208d5 + PrometheusBuilder 0xff3100 @0xd208f3 / growslice(0x4556e0) @0xd209ab + typedslicecopy(0x418c60) @0xd209f9 / Bytes(0xd0a560) @0xd20a53 / strings.Index(0x515200) @0xd20a8b / json.Unmarshal(0x51b400) @0xd20c4b / slicebytetostring(0x459800) @0xd20c8e / log.Error @0xd20ce3 / errors.callers(0xa58220) @0xd20ce8 + newobject(fundamental 0x1005b80) @0xd20d00 / morestack @0xd20f0a；间接 5 条：CALL RCX @0xd204eb/0xd20a7d（err.Error()）、CALL RDX @0xd20aaa（err.Error()）、CALL RSI @0xd20bfa、CALL RAX @0xd20d9b/0xd20e20（cancel Funcval，标志字节 [RSP+0x37]） |

## 语义（反汇编单证重建；**反编译不可用**——Ghidra DECOMPILE FAILED "Cannot specify logical size for multiple piece join"，pseudocode_ghidra.c 仅含失败注记；本函数语义以 disassembly.asm 逐坐标 + ELF 直读 + 与同组 PreReportUse 的逐段机器码比对为据，标注口径见证据分级）
```go
// repo_result.go:277（伪源码仅由反汇编单证支撑，无反编译第二证——按 AGENTS 纪律不标 E5/E2 双证，主链坐标逐条列出）
func (r *repo) ReportUse(c gin_core.Context, params …) (ReportUseResponse, error, int) {
    rsp := new(adm_manage_api_entity.ReportUseResponse)      // 0xd2044a CALL newobject（0x100f9a0，E5：size=32 name="*…ReportUseResponse"）；0xd20457 `MOV [RAX+0x8],0x0` 字段清零
    if intid.IsPrivateBool(c) { return *rsp, nil, 0 }        // 0xd2046f CALL；0xd20474 TEST AL；0xd20476 JNZ 0xd20e58（零值出口，与 PreReportUse 0xd202cc 块逐指令同构）
    api := getDomain() + "/manage_api/report_use"            // 0xd20480 getDomain；0xd20499 concatstring2（0x110652e/0x16=22，ELF 直读="/manage_api/report_use"，E5）
    body, err := json.Marshal(params)                        // 0xd204ba convT（0x1068520=*ReportUseParam 56B，E5）→ 0xd204c9 CALL json.Marshal
    if err != nil {
        log.Error(c, "adm report param marshal err", err.Error(), …)
                                                                 // 0xd204eb CALL RCX；hdr @0x1af4190→{0x110e81f,28}（E5）；0xd205c4 log.Error 3 参
        return *rsp, errors.Wrap(err, "adm report param marshal err"), 0x27c9
                                                                 // 0xd205e2 errors.Wrap（msg 0x110e81f/28 同串复用，E5）；出口 0xd20bfa errno [RSP+0x38]=0x27c9=10185 → cancel
    }
    timeout := getTimeout("adm_report_use")                     // 0xd20680（场景 0x10fc285/0xe=14，ELF 直读="adm_report_use"，E5）
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd20696（0x1b007b0 + zerobase）；cancel→[RSP+0x140]，标志 [RSP+0x37]
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")     // 0xd206c2（method 0x10e9ef7/4="POST"，E5）
    req.Body(body)                                              // 0xd206e1 convTslice → 0xd206f8 CALL Body
    req.req.Header[Canonical("token")] = []string{"<已脱敏，28B 静态字面量 @0x110e803>"}
                                                                 // 0xd20723 Canonical（0x10ef2d2/5="token"）；0xd20740 newobject+0xd2074d len=0x1c+0xd20755 ptr 0x110e803
                                                                 // ELF 直读 28B="<已脱敏，28B 静态字面量 @0x110e803>"（与 PreReportUse 同串，E5）；0xd20780 mapassign
    req.req.Header[Canonical("Content-Type")] = []string{"application/json"}
                                                                 // 0xd207e8（0x10f9b9d/0xc）；0xd20801+0xd20840（值 0x10fc277/16="application/json"，E5）
    req.setting.Transport = http.DefaultTransport               // 0xd208a5 writeBarrier `[RBX+0x58]`
    req.setting.Retries = 1                                     // 0xd208d5 前 `MOV [RBX+0x78],0x1`
    req.setting.FilterChains = append(…, PrometheusBuilder{Api: api, Module: …}.FilterChain)
                                                                 // 0xd208d5/0xd208f3 闭包+pb；0xd209ab growslice + 0xd209f9 typedslicecopy
    res, err = req.Bytes()                                      // 0xd20a53 CALL Bytes
    if err != nil {
        …strings.Index(err.Error(), "context canceled")…        // 0xd20a7d CALL RCX；0xd20a8b CALL Index（0x10fde88/0x10，E5）；0xd20aaa CALL RDX
        log.Error(c, "adm report api err", err.Error(), …)      // hdr @0x1af41a0→{0x1101065,18}（E5）；0xd20b83 log.Error 3 参
        return *rsp, errors.Wrap(err, "adm report api err"), 0x27c9
                                                                 // 0xd20ba1 errors.Wrap（msg 0x1101065/18，E5）
    }
    err2 := json.Unmarshal(res, rsp)                            // 0xd20c4b CALL Unmarshal（iface{*ReportUseResponse 0xf16820, rsp}，E5）
    if err2 != nil {
        log.Error(c, "unmarshal report use response err res:", string(res))
                                                                 // 0xd20c8e slicebytetostring；0xd20ce3 log.Error 2 参（hdr @0x1af41b0→{0x111d206,38}，E5）
        return *rsp, errors.New-with-stack("unmarshal report use response err"), 0x27ca
                                                                 // 0xd20ce8 callers + 0xd20d00 fundamental（msg 0x1115d67/0x21=33，ELF 直读="unmarshal report use response err"，E5；itab 0x1af6520）
                                                                 // 出口 0xd20d9b errno 0x27ca=10186 → cancel
    }
    return *rsp, nil, 0                                         // 出口 0xd20e20 errno=0 → cancel → 返回
}
```
- 业务门卫与返回体系与 PreReportUse（FUNC-0xd1f820）逐段同构（单组内事实）：IsPrivateBool 真值零值返回、硬编码 token 同串、POST、三出口 errno（0x27c9=10185 包装错误 / 0x27ca=10186 unmarshal 失败 / 0 成功）。差异：URL 后缀 `/manage_api/report_use`、param 类型 ReportUseParam（56B，E5）、响应类型 ReportUseResponse、timeout 场景 "adm_report_use"、错误串文案。
- **证据口径声明**：本文件主链每条坐标均为 disassembly.asm 直读 + ELF 直读（E5 级字符串/类型），但反编译不可用，无伪代码第二证；伪源码形状（函数级语句编排）系按机器码语义重写，其中与 PreReportUse 的「同构」判断仅用于解释骨架，未替代坐标证据。判定状态相应记 PARTIAL_VERIFIED（函数级编排）/ VERIFIED（逐坐标机器码事实）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| rsp 堆分配（32B，E5） | 0xd2044a CALL newobject（0x100f9a0 rtype 直读 size=32 name="*…ReportUseResponse"） |
| 私有渠道门卫 | 0xd2046f CALL 0xd1a0a0；0xd20476 `JNZ 0xd20e58` |
| URL（E5 直读） | 0xd20499 concatstring2（0x110652e/22="/manage_api/report_use"） |
| param 装箱（E5） | 0xd204ba convT（0x1068520 size=56 name="*…ReportUseParam"）；0xd204c9 json.Marshal |
| 硬编码 token（E5） | 0xd2074d `MOV [RAX+0x8],0x1c` + 0xd20755 `LEA RCX,[0x110e803]`（28B="<已脱敏，28B 静态字面量 @0x110e803>"，与 PreReportUse 同串） |
| Retries=1 | 0xd208d5 前 `MOV [RBX+0x78],0x1` |
| errno 体系 | 0x27c9=10185（0xd20bfa）、0x27ca=10186（0xd20d9b）、0（0xd20e20） |
| fundamental msg（E5） | 0xd20d05 `MOV [RAX+0x8],0x21` + 0xd20d0d `LEA RDX,[0x1115d67]`（33B="unmarshal report use response err"）；itab 0x1af6520 @0xd20d6b |
| Unmarshal iface（E5） | 0xd20c4b `LEA RDI,[0xf16820]`（*ReportUseResponse） |
| cancel 手工展开 | [RSP+0x140] @0xd206xx；出口 CALL RSI/RAX @0xd20bfa/0xd20d9b/0xd20e20 + 标志字节 [RSP+0x37] |

## 并发面（Go 专项）
- 与 PreReportUse 同口径：无共享可变状态、无 goroutine/channel/mutex/sync 调用（512 指令逐查）、cancel 标志字节手工展开无 defer 结构。无裸 map 并发访问。硬编码 token 记安全观察。

## 未决问题
1. **反编译失败（Ghidra DECOMPILE FAILED: Cannot specify logical size for multiple piece join）**：建议 P10/P11 复核时对 0xd204ba convT 形参（params 传值口径）与 0xd205c4/0xd20b83 日志第 3 参内容补 DWARF 或动态验证；本报告已按 asm 单证标注 PARTIAL_VERIFIED。
2. ReportUseParam（56B）字段布局未还原（DIE 级，可归 P08）。
3. 上游 `/manage_api/report_use` 协议 schema 无仓库内证据。

## 证据分级
E1 symtab（直呼目标名）；E2 asm 逐坐标（反编译不可用，单证）；E3 DB 调用边（0 DETERMINED——接口调用形态）；E5 ELF 数据直读（类型 0x100f9a0/0x1068520/0xf16820、字符串 6 条、硬编码 token、fundamental msg 0x1115d67、itab 0x1af6520）。**未用伪代码第二证——函数级伪源码编排记 PARTIAL_VERIFIED。**
