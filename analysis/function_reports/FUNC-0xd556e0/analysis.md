# FUNC-0xd556e0 — `app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResultTokenize360`（360 通道分词计数）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResultTokenize360(c gin-core.Context, modelType string, text json.RawMessage) (int, error, int)`（DWARF 原型第四参 encoding/json.RawMessage（24B slice）；tokenType DW 布局 RDI/RSI 两 piece；Golang info @0x21cb4a0 附近包内） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result.go:103（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 555（entry 0xd556e0，排他端 0xd56389，body 3241B=0xCA9；asm 头部标签 body_end(excl)=0xd56388 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3264（=0xCC0，pclntab 槽位口径 entry..next entry 0xd563a0，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条静态入边（导出方法，经 repo 接口动态调用） |
| 出边 | 直呼 22 类（全部经 symtab 解析）：intid.IsPrivateBool(0xd1a0a0) @0xd55776 / runtime.slicebytetostring(0x459800) @0xd557e7/0xd560e4/0xd562c3 / runtime.countrunes(0x468f20) @0xd562c8 / log.NewLogger(0xd1b960) @0xd55798 / runtime.convTstring(0x40fd20) @0xd557ec（装箱序：0xd557e7 slicebytetostring→0xd557ec convTstring）/ zap.(*SugaredLogger).Info(0xad4940) @0xd55820 / 本包 getDomain(0xd549a0) @0xd55845 / runtime.concatstring2(0x459480) @0xd55860 / runtime.memequal(0x407780) @0xd558a0 / duffzero 入口 0x47433d（48B）@0xd558ea / admManageApi.GetModelConfig（间接 CALL RDX，itab+0x20）@0xd55920 / duffcopy 入口 0x474628 @0xd5594a/0xd5596d / runtime.convT(0x40fac0) @0xd55a20 / encoding/json.Marshal(0x521c60) @0xd55a2f / errors.Wrap(0xa57240) @0xd55b12 / 本包 getTimeout(0xd549c0) @0xd55b87 / context.WithTimeout(0x53ea60) @0xd55ba0 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd55bd2 / net_textproto.CanonicalMIMEHeaderKey(0x741300) @0xd55c00 / runtime.newobject(0x412380) @0xd55c20/0xd56063/0xd55f36/0xd560b0/0xd56154 / runtime.mapassign_faststr(0x417e60) @0xd55c60 / runtime.convTslice(0x40fdc0) @0xd55cba / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd55cd1 / runtime.growslice(0x4556e0) @0xd55e06 / runtime.typedslicecopy(0x418c60) @0xd55e60 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd55ec2 / strings.Index(0x515200) @0xd55ef5 / log.Error(0xd1bea0) @0xd55af1/0xd55fb8/0xd56139 / json.Unmarshal(0x51b400) @0xd56092 / errors.callers(0xa58220) @0xd56140 / runtime.convT64(0x40fca0) @0xd5620d / runtime.morestack_noctxt.abi0(0x471de0) @0xd56357；间接 5 条：CALL RCX/RDX err.Error @0xd55a54/0xd55ee7/0xd55f1d，CALL RDX GetModelConfig @0xd55920，CALL RDX gin Context.Set（c.itab+0x170）@0xd56242，CALL RSI/RAX/RCX cancel @0xd56019/0xd561d6/0xd56280 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:103
func (r *repo) GetResultTokenize360(c Context, modelType string, text json.RawMessage) (int, error, int) {
    if intid.IsPrivateBool(c) {                    // 入口寄存器 RAX=r→[0x560]，RBX/RCX=c→[0x568]/[0x570]，RDI/RSI=modelType→[0x578]/[0x580]，R8/R9/R10=text{ptr,len,cap}→[0x588]/[0x590]/[0x598]
                                                   // 0xd55776 CALL IsPrivateBool；0xd55780 TEST AL；0xd55782 JNZ 0xd562ab
        s := string(text)                          // 0xd562ab LEA RAX,[RSP+0x1c0]（32B 栈 tmpBuf local_398）；0xd562c3 CALL slicebytetostring
        return utf8.RuneCountInString(s), nil, 0   // 0xd562c8 CALL countrunes(0x468f20) → RAX；私有环境短路：以 rune 数本地估算 token（0xd562cd 存 [0x178]）
    }
    logger := log.NewLogger(c)                     // 0xd55798 CALL 0xd1b960 → [0x260]
    logger.Info("get so model tokenize 360 params:", string(text))     // gostr 头 0x1af4980→33B；0xd557e7 slicebytetostring；0xd557ec convTstring；0xd55820 zap Info
    domain := getDomain(c, modelType)              // 0xd55845 CALL 0xd549a0（恒空串）
    api := domain + "/360_tokens"                  // 0xd5584d-0xd55860（"/360_tokens" @0x10f937d,11B）；api{[0x210],[0x1a8]}
    var tokenType string
    if len(modelType) >= 3 && modelType[:3] == "gpt" {                 // 0xd55880 CMP RSI,3；0xd55892 LEA RBX,[0x10e9943]；0xd558a0 CALL memequal；0xd558c0 TEST CL
        tokenType = modelType                      // 0xd558c4 MOV RDX,[0x578]
    } else {
        modelConfig, err, _ := r.admManageApi.GetModelConfig(c, modelType)     // 0xd558ea duffzero(0x47433d)；0xd558f3-0xd55902 itab+0x20；0xd55920 CALL RDX；duffcopy 0x474628 ×2 @0xd5594a/0xd5596d（结果区 [0x408]→[0x2c8]）
        tokenType = modelConfig.<field@304>        // 0xd55989 RCX=[0x400]（len）；0xd55996 RDX=[0x3f8]（ptr @+0x130=304）
        if err != nil || tokenType == "" { tokenType = "qwen" }        // 0xd5597b/0xd559a2 LEA RDX,[0x10eaa1b]("qwen")
    }
    param := SoModelTokenize360Params{Text: text, TokenType: tokenType}    // 0xd559b1-0xd55a04 组栈结构 [0x2a0..0x2c8]：Text{ptr,len,cap}=[0x2a0]/[0x2a8]/[0x2b0]，TokenType=[0x2b8]/[0x2c0]
                                                   // 0xd55a0c LEA RAX,[0xff3a60]（E5 size=40 kind=Struct＝RawMessage24+string16）；0xd55a20 CALL convT；0xd55a2f CALL json.Marshal
    paramJson, mErr := json.Marshal(param)
    if mErr != nil {                               // 0xd55a34 TEST RDI；JZ 0xd55b63
        log.Error(c, "post so model tokenize 360 marshal param err", mErr.Error())     // gostr 头 0x1af4990；0xd55af1 log.Error
        return 0, errors.Wrap(mErr, "post so model tokenize 360 marshal param err"), 10150     // 0xd55b06 LEA RCX,[0x11245b0]（44B）；0xd55b12 errors.Wrap；返回码 0x27a6=10150（cancel 未创建）
    }
    timeout := getTimeout("so_model_tokenize_360") // 0xd55b7b LEA RAX,[0x11051e2]（21B）；0xd55b87 CALL 0xd549c0
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd55b8c-0xd55ba0；cancel→[0x548]，旗标 [0x16f]=1
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")            // 0xd55bd2 CALL 0xd08240
    req.Header["Content-Type"] = ["application/json"]                  // 0xd55bf1-0xd55c9f
    req.Body(paramJson)                            // 0xd55cba convTslice；0xd55cd1 CALL Body
    req.Setting.Retries = 1                        // 0xd55cd7 `[RAX+0x78]=1`
    req.Setting.Transport = http.DefaultTransport  // 0xd55cdf/0xd55ce6 读 0x22426d0/d8；0xd55ced/0xd55d12 写 +0x58/+0x60
    req2.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "so_model_tokenize_360"}.FilterChain)    // 0xd55d22/0xd55d40 newobject；F=0xd257c0；Module{0x11051e2,21}；0xd55e06 growslice；0xd55e60 typedslicecopy
    res, err := req2.Bytes()                       // 0xd55ec2 CALL Bytes
    if err != nil {                                // 0xd55ec7 TEST RDI；JZ 0xd56044
        if strings.Index(err.Error(), "context canceled") < 0 {        // 0xd55ef5 CALL strings.Index；0xd55f03 JGE 跳过
            log.Error(c, "post so model tokenize 360 api err", err.Error())    // gostr 头 0x1af49a0→34B；0xd55fb8 log.Error
        }
        cancel()                                   // 0xd56019 间接 CALL（旗标清 0 @0xd56006）
        return 0, errors.Wrap(err, "post so model tokenize 360 api err"), 10151        // 0xd55fcd LEA RCX,[0x1117378]（34B）；0xd55fd9 errors.Wrap；返回码 0x27a7=10151
    }
    response := new(SoModelTokenize360Response)    // 0xd5605c LEA RAX,[0xff3b00]（E5 size=16 kind=Struct）；0xd56063 newobject→[0x268]
    err = json.Unmarshal(res, response)            // 0xd56080 LEA RDI,[0xf1e0e0]（指针类型）；0xd56092 CALL json.Unmarshal
    if err != nil {                                // 0xd560a0 TEST RAX；JNZ err 支
        log.Error(c, "unmarshal so model tokenize 360 response err res:", string(res))     // gostr 头 0x1af49b0→49B；0xd560e4 slicebytetostring；0xd56139 log.Error
        cancel()                                   // 0xd561d6 CALL（旗标清 0 @0xd561c3）
        return 0, errors.New("unmarshal so model tokenize 360 response err"), 10152    // 0xd56140 callers；0xd56154 fundamental(0x1005b80)；msg{0x11245dc,44B}；itab 0x1af6520；返回码 0x27a8=10152
    }
    c.Set("prompt_org_tokens", response.InputTokenNumOrg)              // 0xd56209 MOV RAX,[RCX+0x8]（InputTokenNumOrg @+0x8）；0xd5620d CALL convT64；0xd5621a c.itab+0x170=Set；0xd56221 LEA RBX,[0x10ffbe8]（键 17B，E5 直读 "prompt_org_tokens"）；0xd56228 LEA RDI,[0xf3a640]（int rtype）；0xd56242 CALL RDX
    cancel()                                       // 0xd56280 CALL（旗标清 0 @0xd5626c）
    return response.InputTokenNum, nil, 0          // 0xd5624c MOV RCX,[RCX+0x0]（InputTokenNum @+0x0）→ 第一返回值；其余零
}
```
- 返回值语义：三返回值 {int tokenNum, error, int 状态码}。私有环境短路→**本地 rune 计数**（utf8.RuneCountInString(string(text))）作 token 估算 + {nil,0}；Marshal 失败→Wrap + **10150**（0x27a6）；请求失败→Wrap + **10151**（0x27a7，context canceled 静默）；Unmarshal 失败→fundamental + **10152**（0x27a8）；成功→{response.InputTokenNum（+0x0），nil, 0}，并把 response.InputTokenNumOrg（+0x8，int64）以 gin Context 键 `"prompt_org_tokens"` 暴露给下游。
- 与 GetResult（FUNC-0xd54ae0）逐分支同构，四处差异：①入参第三项为 RawMessage（param Text 字段 24B）；②私有短路行为（rune 计数 vs 零）；③成功路径多一步 c.Set("prompt_org_tokens", …)；④端点/场景/日志前缀 360 变体（"/360_tokens"、scene 21B、返回结构 16B 双 int64）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 私有短路 rune 计数 | 0xd562ab `LEA RAX,[RSP+0x1c0]`；0xd562c3 CALL 0x459800；0xd562c8 CALL 0x468f20（countrunes）；0xd562cd 存 [0x178] |
| gpt 前缀判定 | 0xd55880 `CMP RSI,0x3`；0xd558a0 CALL 0x407780；0xd558c0 `TEST CL,CL` |
| GetModelConfig 间接调用 | 0xd558f3-0xd55902 itab+0x20；0xd55920 `CALL RDX`；duffcopy @0xd5594a/0xd5596d |
| qwen 缺省 | 0xd5597b/0xd559a2 `LEA RDX,[0x10eaa1b]` |
| Param 组装+Marshal | 0xd55a0c `LEA RAX,[0xff3a60]`；0xd55a20 CALL convT；0xd55a2f CALL Marshal；0xd55b33 `[RSP+0x170]=0x27a6` |
| Retries/Transport | 0xd55cd7 `[RAX+0x78]=1`；0xd55cdf/0xd55ce6 读 0x22426d0/d8；0xd55ced/0xd55d12 写 +0x58/+0x60 |
| c.Set("prompt_org_tokens") | 0xd5620d CALL convT64；0xd5621a+0xd56232 itab+0x170 与接收者；0xd56221 `LEA RBX,[0x10ffbe8]`（17B）；0xd56228 `LEA RDI,[0xf3a640]`（int rtype，E5）；0xd56242 `CALL RDX` |
| InputTokenNum/Org 提取 | 0xd56209 `[RCX+0x8]`（Org）；0xd5624c `[RCX]`（Num） |
| 三类返回码 | 10150 @0xd55b33；10151 @0xd55ffa；10152 @0xd561b7 |
| 栈扩容检查 | 0xd556e0-0xd556ec 前导；0xd5632f-0xd56384 慢路径 |

## 并发面（Go 专项）
- 无共享状态：全部请求级局部。无锁/原子/sync、无 goroutine/channel/defer/panic（555 指令逐查）。cancel 在 Marshal-err 之外 4 条路径显式调用；私有短路路径不创建 ctx 无需 cancel。

## 未决问题
1. SoModelTokenize360Params{Text RawMessage, TokenType string}（E5 size=40）与 SoModelTokenize360Response{InputTokenNum int64@+0, InputTokenNumOrg int64@+8}（E5 size=16）字段 json tag 归 so_model_tokenize_entity 实体报告（asm 偏移已定位）。
2. InputTokenNum（上游口径）与 InputTokenNumOrg（入文原始口径）的换算关系属上游服务契约，静态不可判；本函数仅透传两值。

## 证据分级
E1 symtab/段表；E2 asm/伪代码逐坐标；E3 DB 调用边（0 入边）；E5 ELF 数据直读（0xff3a60/0xff3b00/0xf1e0e0/0xf3a640 类型结构验证；"/360_tokens"/"qwen"/场景串/3 条错误消息/gostr 头 0x1af4980-b0/键 "prompt_org_tokens" @0x10ffbe8）。
**§12 凭据自查**：导出件字符串枚举无凭据值命中；本函数不设置任何鉴权头（Authorization 仅为 vector FUNC-0xd56780 的站点）。
