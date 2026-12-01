# FUNC-0xd54ae0 — `app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResult`（so_model 分词计数）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResult(c gin-core.Context, modelType string, input string) (int, error, int)`（DWARF 原型叠影；tokenType 局部变量 DW 布局 RDI/RSI 两 piece=string 形；param SoModelTokenizeParams 32B；Golang info @0x21cb038 附近包内） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result.go:50（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 522（entry 0xd54ae0，排他端 0xd556df，body 3071B=0xBFF；asm 头部标签 body_end(excl)=0xd556de 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=3072（=0xC00，pclntab 槽位口径 entry..next entry 0xd556e0，含对齐填充 1B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条静态入边（导出方法，经 repo 接口动态调用） |
| 出边 | 直呼 22 类（全部经 symtab 解析）：intid.IsPrivateBool(0xd1a0a0) @0xd54b6e / log.NewLogger(0xd1b960) @0xd54b8b / runtime.convTstring(0x40fd20) @0xd54bd8/0xd54e61/0xd55328 / zap.(*SugaredLogger).Info(0xad4940) @0xd54c0c / 本包 getDomain(0xd549a0) @0xd54c31 / runtime.concatstring2(0x459480) @0xd54c4a / runtime.memequal(0x407780) @0xd54c85 / duffzero 入口 0x47433d（48B）@0xd54cca / admManageApi 接口方法 GetModelConfig（间接 CALL RDX，itab+0x20）@0xd54d00 / duffcopy 入口 0x474628 @0xd54d2a/0xd54d4d / runtime.convT(0x40fac0) @0xd54de2 / encoding/json.Marshal(0x521c60) @0xd54df1 / errors.Wrap(0xa57240) @0xd54ed2 / 本包 getTimeout(0xd549c0) @0xd54f47 / context.WithTimeout(0x53ea60) @0xd54f60 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd54f92 / net_textproto.CanonicalMIMEHeaderKey(0x741300) @0xd54fc0 / runtime.newobject(0x412380) @0xd54fe0/0xd55423/0xd552f6/0xd55470/0xd55514 / runtime.mapassign_faststr(0x417e60) @0xd55020 / runtime.convTslice(0x40fdc0) @0xd5507a / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd55091 / runtime.growslice(0x4556e0) @0xd551c6 / runtime.typedslicecopy(0x418c60) @0xd55220 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd55282 / strings.Index(0x515200) @0xd552b5 / log.Error(0xd1bea0) @0xd54eb1/0xd55378/0xd554f9 / json.Unmarshal(0x51b400) @0xd55452 / runtime.slicebytetostring(0x459800) @0xd554a4 / errors.callers(0xa58220) @0xd55500 / runtime.mapiternext 无 / runtime.morestack_noctxt.abi0(0x471de0) @0xd556b2；间接 4 条：CALL RCX/RDX err.Error @0xd54e16/0xd552a7/0xd552dd，CALL RDX GetModelConfig @0xd54d00，CALL RSI/RAX cancel @0xd553d9/0xd55596/0xd555fd |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:50
func (r *repo) GetResult(c Context, modelType string, input string) (int, error, int) {
    if intid.IsPrivateBool(c) {                    // 入口寄存器 RAX=r→[0x538]，RBX/RCX=c→[0x540]/[0x548]，RDI/RSI=modelType→[0x550]/[0x558]，R8/R9=input→[0x560]/[0x568]
                                                   // 0xd54b68-0xd54b6e CALL IsPrivateBool；0xd54b73 TEST AL；0xd54b75 JNZ 0xd55628
        return 0, nil, 0                           // 私有环境短路：0xd55628-0xd55660 三返回值全零（不请求上游）
    }
    logger := log.NewLogger(c)                     // 0xd54b8b CALL 0xd1b960 → [0x240]
    logger.Info("get so model tokenize params:", input)    // gostr 头 0x1af4940→29B；0xd54bd8 convTstring(input)；0xd54c0c zap Info
    domain := getDomain(c, modelType)              // 0xd54c31 CALL 0xd549a0（恒空串）
    api := domain + "/tokenize"                    // 0xd54c39-0xd54c4a（"/tokenize" @0x10f7085,9B）；api{[0x1f0],[0x1a8]}
    var tokenType string
    if len(modelType) >= 3 && modelType[:3] == "gpt" {                 // 0xd54c5f CMP RSI,3；0xd54c71 LEA RBX,[0x10e9943]("gpt")；0xd54c85 CALL memequal；0xd54ca4 TEST CL
        tokenType = modelType                      // 0xd54ca8 MOV RDX,[0x550]（modelType.ptr 直取）
    } else {
        modelConfig, err, _ := r.admManageApi.GetModelConfig(c, modelType)     // 0xd54cb5 duffzero(0x47433d) 清结果区 [0x3e0]；0xd54cd3 RDX=[0x538]（r）；0xd54cdb R8=[RDX]（admManageApi.tab）；0xd54cde RAX=[RDX+8]（data）；0xd54ce2 RDX=[R8+0x20]（GetModelConfig 方法）；0xd54d00 CALL RDX（多字返回栈区 [RSP]→duffcopy 0x474628 ×2 至 [0x3e0]→[0x2a0]）
        tokenType = modelConfig.<field@304>        // 0xd54d56 TEST RAX（err）；0xd54d69 RCX=[0x3d8]（字段 len @+0x138）；0xd54d76 RDX=[0x3d0]（ptr @+0x130=304）
        if err != nil || tokenType == "" { tokenType = "qwen" }        // 出错或字段空：0xd54d5b/0xd54d82 LEA RDX,[0x10eaa1b]("qwen",4B, E5 直读)
    }
    param := SoModelTokenizeParams{Input: input, TokenType: tokenType} // 0xd54d91-0xd54dcb 组栈结构 [0x260..0x280]（Input{[0x560],[0x568]}→[0x260]/[0x268]，TokenType{RDX,RSI}→[0x270]/[0x278]）
                                                   // 0xd54dd3 LEA RAX,[0xff3ba0]（类型，E5 size=32 kind=Struct＝双 string）；0xd54de2 CALL convT；0xd54df1 CALL json.Marshal
    paramJson, mErr := json.Marshal(param)         // mErr{RDI,RSI}
    if mErr != nil {                               // 0xd54df6 TEST RDI；JZ 0xd54f23
        log.Error(c, "post so model tokenize marshal param err", mErr.Error())     // gostr 头 0x1af4950；0xd54eb1 CALL log.Error
        return 0, errors.Wrap(mErr, "post so model tokenize marshal param err"), 10187     // 0xd54ec6 LEA RCX,[0x111fe2f]（40B msg）；0xd54ed2 CALL errors.Wrap；返回码 [0x170]=0x27a6=10150（此时 cancel 未创建，直接返回）
    }
    timeout := getTimeout("so_model_tokenize")     // 0xd54f3b LEA RAX,[0x10ffcb4]（17B）；0xd54f47 CALL 0xd549c0
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd54f4c-0xd54f60；cancel→[0x520]，旗标 [0x16f]=1
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")            // 0xd54f92 CALL 0xd08240
    req.Header["Content-Type"] = ["application/json"]                  // 0xd54fb0-0xd5505f（同 pot 形；0xf4d800/0x10fe188/0x1038960）
    req.Body(paramJson)                            // 0xd5507a convTslice；0xd55091 CALL Body（[]byte 0xf293e0）
    req.Setting.Retries = 1                        // 0xd55097 `[RAX+0x78]=1`
    req.Setting.Transport = http.DefaultTransport  // 0xd5509f/0xd550a6 MOV RDX/RSI,[0x22426d0/0x22426d8]（DefaultTransport iface{itab,data}，E5 itab 首字 0xfa3720）；0xd550ad [RAX+0x58]=itab；0xd550d2 [RAX+0x60]=data（含写屏障）
    req2.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "so_model_tokenize"}.FilterChain)    // 0xd550e9/0xd55107 newobject(0xfd9fe0/0xff3100)；F=0xd257c0；Module{0x10ffcb4,17}；0xd551c6 growslice；0xd55220 typedslicecopy
    res, err := req2.Bytes()                       // 0xd55282 CALL Bytes；res{[0x1c8],[0x180],[0x188]} err{[0x1a0],[0x1e0]}
    if err != nil {                                // 0xd55287 TEST RDI；JZ 0xd55404
        if strings.Index(err.Error(), "context canceled") < 0 {        // 0xd552b5 CALL strings.Index（0x10fde88）；0xd552c3 JGE 跳过
            log.Error(c, "post so model tokenize api err", err.Error())    // gostr 头 0x1af4960→30B；0xd55378 CALL log.Error
        }
        cancel()                                   // 0xd553d9 间接 CALL（旗标清 0 @0xd553c6）
        return 0, errors.Wrap(err, "post so model tokenize api err"), 10151            // 0xd5538d LEA RCX,[0x11115b9]（30B）；0xd55399 errors.Wrap；返回码 0x27a7=10151
    }
    response := new(SoModelTokenizeResponse)       // 0xd5541c LEA RAX,[0x1015ee0]（E5 size=48 kind=Struct）；0xd55423 newobject→[0x248]
    err = json.Unmarshal(res, response)            // 0xd55440 LEA RDI,[0xf1e160]（指针类型，E5 kind=22）；0xd55452 CALL json.Unmarshal
    if err != nil {                                // 0xd55460 TEST RAX；JNZ 为 err
        log.Error(c, "unmarshal so model tokenize response err res:", string(res))     // gostr 头 0x1af4970→45B；0xd554a4 slicebytetostring；0xd554f9 log.Error
        cancel()                                   // 0xd55596 CALL（0xd55583 旗标清 0）
        return 0, errors.New("unmarshal so model tokenize response err"), 10152        // 0xd55500 callers；0xd55514 fundamental(0x1005b80)；msg{0x111fe57,40B}；itab 0x1af6520；返回码 0x27a8=10152
    }
    cancel()                                       // 0xd555fd CALL（0xd555ea 旗标清 0）
    return response.TokenNum, nil, 0               // 0xd555c1 MOV RAX,[0x248]；0xd555c9 MOV RAX,[RAX+0x28]（TokenNum @+0x28）→ 第一返回值；其余零
}
```
- 返回值语义：三返回值 {int tokenNum, error, int 状态码}。私有环境短路→{0,nil,0}；Marshal 失败→Wrap + **10150**（0x27a6）；请求失败→Wrap("…api err") + **10151**（0x27a7，含 "context canceled" 时静默）；Unmarshal 失败→fundamental + **10152**（0x27a8）；成功→{response.TokenNum（结构偏移 +0x28）, nil, 0}。
- tokenType 决策树：modelType 以 "gpt" 开头→透传 modelType；否则经本 repo 聚合的 admManageApi 接口调 GetModelConfig(c, modelType)（B19 MOD-013 面）取其偏移 304 的 tokenType 字段；接口调用出错**或**字段为空→缺省 `"qwen"`（0x10eaa1b，E5 直读 4B）。
- 与 pot.GetResult（FUNC-0xd41a00）差异：私有判断方向相反（此处私有**短路返回**，pot 私有才查表）；本函数设 Retries=1 且显式覆盖 Transport=http.DefaultTransport（0xd5509f-d0，pot/vector 无此二设置——vector 有 Retries 无 Transport 覆盖，pot 两者皆无）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 私有短路 | 0xd54b6e CALL 0xd1a0a0；0xd54b75 `JNZ 0xd55628`；0xd55628-0xd55660 零返回 |
| gpt 前缀判定 | 0xd54c5f `CMP RSI,0x3`；0xd54c79 `LEA RBX,[0x10e9943]`；0xd54c85 CALL 0x407780；0xd54ca4 `TEST CL,CL` |
| GetModelConfig 间接调用 | 0xd54cd3-0xd54ce2 itab+0x20 取方法；0xd54d00 `CALL RDX`；duffcopy 0x474628 @0xd54d2a/0xd54d4d |
| qwen 缺省 | 0xd54d56 TEST；0xd54d69 字段 len 检查；0xd54d5b/0xd54d82 `LEA RDX,[0x10eaa1b]`（"qwen"） |
| Param 组装+Marshal | 0xd54dd3 `LEA RAX,[0xff3ba0]`；0xd54de2 CALL convT；0xd54df1 CALL Marshal；0xd54ef3 `[RSP+0x170]=0x27a6` |
| Retries/Transport | 0xd55097 `[RAX+0x78]=1`；0xd5509f/0xd550a6 读 0x22426d0/d8；0xd550ad/0xd550d2 写 +0x58/+0x60 |
| 请求错误分支 | 0xd55287 TEST；0xd552b5 strings.Index；0xd553ba `[RSP+0x170]=0x27a7`；0xd553d9 cancel |
| TokenNum 提取 | 0xd555c9 `MOV RAX,[RAX+0x28]`；0xd555cd 存 [0x178] |
| 三类返回码 | 10150 @0xd54ef3；10151 @0xd553ba；10152 @0xd55577 |
| 栈扩容检查 | 0xd54ae0-0xd54aec 前导；0xd5568f-0xd556da 慢路径 |

## 并发面（Go 专项）
- 无共享状态：全部请求级局部。无锁/原子/sync、无 goroutine/channel/defer/panic（522 指令逐查）。Retries=1 重试由 beego Bytes() 内部处理（同步）。cancel 在 Marshal-err 之外的 4 条路径显式调用（Marshal-err 路径 cancel 尚未创建，旗标未置，无泄漏）。

## 未决问题
1. SoModelTokenizeParams 字段名（E5 size=32=双 string；DW 名 Input/TokenType 布局已按 asm 溢出槽定位）与 SoModelTokenizeResponse.TokenNum（+0x28）字段 json tag 归 so_model_tokenize_entity 实体报告。
2. ModelConfigData 偏移 304 的 tokenType 字段名归 B19 adm_manage_api_entity 实体面（本报告按偏移+DWARF 局部名 tokenType 引用）。
3. 私有环境短路返回 0 的业务含义（不计费不请求 vs 计数另行）属调用方契约，静态不可判。

## 证据分级
E1 symtab/段表；E2 asm/伪代码逐坐标；E3 DB 调用边（0 入边）；E5 ELF 数据直读（0xff3ba0/0x1015ee0/0xf1e160 类型结构验证；"/tokenize"/"gpt"/"qwen"/场景串/3 条 Wrap msg/fundamental msg；gostr 头 0x1af4940-70；DefaultTransport iface 0x22426d0/d8）。
**§12 凭据自查**：导出件字符串枚举无凭据值命中（无 Bearer/JWT/apikey 形体、无 ≥24 高熵串）；本函数不设置任何鉴权头（对照 vector FUNC-0xd56780）。
