// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe72c40 — `middleware.(*middleware).checkParamForImagesExtractImageFeature`（ExtractImageFeature 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForImagesExtractImageFeature(c gin-core.Context) (int, int, string)`——返回 (httpCode, errCode, reason)；寄存器布局 RAX/RBX/RCX(ptr)+RDI(len)，与 B10 func1 调用侧溢出槽逐一吻合 |
| 源位 | middle_param_validate.go:2128（DWARF） |
| 指令数 | 427（entry 0xe72c40，end_excl 0xe73586=末条指令 0xe73581 `JMP` 5B，body 2374B；master pclntab 槽位 2400B=含 26B 填充，两口径并存） |
| 调用方 | FUNC-0xe69fc0（ParamValidateForImagesExtractImageFeature.func1，B9）@0xe69ff7 CALL（DB 唯一直接入边）；出边 42 直呼+8 间接（itab fun[37]/fun[39]/fun[50] 与 GetKeyInfo fun[0]，DB UNRESOLVED 符合接口分发口径） |
| 参数实体 | entity.ImagesExtractImageFeatureParam（型 0x10740c0，120B/7 字段，E1 解码见下） |

## 语义（伪源码重建；asm/伪代码/DB 三方一致 E5）
```go
func (m *middleware) checkParamForImagesExtractImageFeature(c core.Context) (int, int, string) {
    bodyBytes, _ := io.ReadAll(c.Request().Body)          // fun[37] Request (itab+0x140) @0xe72c75；Body nil 判 @0xe72c82；convI2I io.Reader @0xe72cc1；io.ReadAll @0xe72cce；err 寄存器未检测（E2 实读）
    c.Request().Body = io.NistCloser(bytes.NewReader(bodyBytes))  // 回填#1 @0xe72d0c-0xe72e26（bytes.Buffer newobject 0x100a7e0→assertI2I2 WriterTo 0xfa5fa0→convT nopCloserWriterTo 0x1009ee0/nopCloser 0xffca80→[req+0x40/0x48]）
    reply := new(entity.ImagesExtractImageFeatureParam)    // newobject 0x10740c0 @0xe72e31
    if err := c.ShouldBindJSON(reply); err != nil {        // fun[50] (itab+0x1a8) @0xe72e46 CALL @0xe72e62；TEST/JZ @0xe72e64
        log.Error(c, err.Error(), c.RequestID())            // err.Error() @0xe72e6d-74；fun[39] RequestID (itab+0xf0) @0xe72e86；2 元素 []any @0xe72eaf-0xe72f17；CALL log.Error 0xd1bea0 @0xe72f67
        return 400, 1001, "请检查参数类型和必传参数"          // @0xe72f6c：EAX=0x190；EBX=0x3e9；RCX=0x11199dc；EDI=0x24(36B)
    }
    c.Request().Body = io.NopCloser(bytes.NewReader(bodyBytes))  // 回填#2 @0xe72fac-0xe730b4（与回填#1 同码）
    apiKey := intid.ApiKeyString(c)                        // 0xd1ab20 @0xe730c8
    admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(apiKey, c)  // itab fun[0] ([m+0x18]→[itab+0x18]) @0xe730f3-0xe73120；栈返回 KeyInfoResponse(136B)+RAX=err.tab/RBX=err.data/RCX=errCode
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x38],0 @0xe731a4 JNZ 0xe731ca
            log.Error(c, "check param part param not allow:", "safety_checker")   // 静态串 0x1af1a10/0x1af1b00 @0xe731e0/@0xe731ef；CALL 0xd1bea0 @0xe73215
            return 400, 1001, "非法参数safety_checker"       // @0xe7321a：EBX=0x3e9；RCX=0x110b1e3；EDI=0x1a(26B)
        }
        found := false                                      // 模型授权白名单：admKeyInfo.Data.RateLimit[].Model（duffcopy 副本 [RSP+0x1d8]+0x28/0x30=Data.RateLimit）
        for _, e := range admKeyInfo.Data.RateLimit {       // 循环 @0xe73435-0xe734a6（步长 32B=KeyInfoRateLimit{Model string,Rpm,Tpm int}；len 比对 @0xe73440；memequal 0x407780 @0xe73460；命中 JL 0xe73419）
        }
        if !found {
            log.Error(c, "check param model not allow:", reply.Model)  // 静态串 0x1af1a30 @0xe734ca；convTstring(Model) @0xe734ea；CALL 0xd1bea0 @0xe7353a
            return 400, 1001, "model参数对应模型未授权"       // @0xe7353f：EBX=0x3e9；RCX=0x11139c5；EDI=0x20(32B)
        }
    } else {
        prometheus.Wrapper.QpsCountLog(QpsCountLogArg{Rate:1.0, Api:"admManageApi", Module:"GetKeyInfo", Method:"err"})
                                                            // Wrapper 全局 @0x22623b0；静态 Arg @0x1b01828；CALL 0xcf9940 @0xe73291
        b, _ := json.Marshal(admKeyInfo)                     // convT(0x1042620) @0xe732a5；Marshal 0x521c60 @0xe732b4
        logger := log.NewLogger(c)                           // 0xd1b960 @0xe732d9
        logger.Error("admManageApi GetKeyInfo response err ", string(b), " err", err.(类型).Message, " errCode", errCode)
                                                            // zap.SugaredLogger.log 0xad58c0 @0xe73414（lvl=2；静态键串 0x1af1960/0x1af1980/0x1af1990；err.Message nil-safe @0xe7337b-0xe7338e）
        return 200, 0, ""                                    // @0xe73419：EAX=0xc8；**GetKeyInfo 失败=跳过校验直接放行**（本批与 SamAutoMask 同型）
    }
    return 200, 0, ""                                        // 模型命中 @0xe73419（JL 汇合点）：EAX=0xc8 XOR EBX/ECX/RDI
}
```
- morestack 存根 @0xe7355e（保存 RAX/RBX/RCX→CALL 0x471de0→JMP 回入口）。
- **无端点专属字段检查、无 PreReportUse 计费**（本端点参数 7 字段无 OutputFormat/SrcS3/ClickFinish——asm LEA 键串零命中 + DB 出边无 0xd1de40/0xe7b*，A）。

## E1 请求 schema（型 0x10740c0，本批运行时元数据解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360CV_C0_V5" example:"360CV_C0_V5"` |
| +0x10 | ImgId | string | `json:"imgid" binding:"required" example:"test1"` |
| +0x20 | InitImage | string | `json:"init_image" binding:"required" example:"http://beijing.xstore.qihoo.net/chacha-log/inpaint…"` |
| +0x30 | ImageFormat | *string | `json:"image_format" enums:"url,base64" default:"url" example:"url"` |
| +0x38 | SafetyChecker | *bool | `json:"safety_checker" default:"true" example:"true"` |
| +0x40 | SafetyCheckScene | *string | `json:"safety_check_scene" enums:"1,2,3" example:"1"` |
| +0x48 | MMApiBaseParam | entity.MMApiBaseParam(48B) | {ApiUser `enums:"360_llq,360_kt,360_pic"`, Qid, Mid} |

（B9 FUNC-0xe514a0 的 7 字段偏移表与本解码逐字段一致——互证 A。）

## 字段校验矩阵（每核心；「tag 层」=E1 绑定标签，「运行时」=本函数实际分支）
| 字段 | tag 层 | 运行时规则 | 坐标 | 失败三元组 (httpCode, errCode, reason VA+len) |
|---|---|---|---|---|
| JSON 整体 | binding required 集合 | ShouldBindJSON 错误（类型/必传缺失） | @0xe72e46-0xe72f67 | (400, 1001, 0x11199dc 36B "请检查参数类型和必传参数") |
| SafetyChecker | `default:"true"`（tag 层默认） | **非 nil 即拒**（拒绝客户端显式传值） | CMP @0xe731a4 | (400, 1001, 0x110b1e3 26B "非法参数safety_checker") |
| Model | `binding:"required" enums:"360CV_C0_V5"` | ∈ admKeyInfo.Data.RateLimit[].Model（key 级授权） | 循环 @0xe73435；memequal @0xe73460 | (400, 1001, 0x11139c5 32B "model参数对应模型未授权") |
| GetKeyInfo | — | err≠nil → QpsCountLog+zap 后 **200 放行**（校验跳过） | err 判 @0xe73193 JNZ 0xe73239 | （放行 200/0/""@0xe73419） |
| ImageFormat/SafetyCheckScene/ImgId/InitImage/MMApiBaseParam | enums/default/example | **无运行时检查**（tag 层声明不落分支；asm LEA 键串零命中） | — | —（binding 库行为留 P10） |

## 与 B10 闭包层互证（E5）
调用契约 `(m,c)→(httpCode,errCode,reason)` 与 B10 FUNC-0xe69fc0 报告的溢出槽布局（RAX/RBX/RCX/RDI）逐寄存器吻合；唯一入边 0xe69fc0@0xe69ff7 与 DB DETERMINED 边一致。语义分层与 B10 结论互补：闭包只管信封，校验全在本函数。

## 骨架族对照（9 图片核心归一化口径）
9 个 checkParamForImages* 共享骨架（归一化口径：指令序列按「助记符+操作数形态」比对，CALL 目标按被调者身份归一，跳转按入口相对位移归一）：
`bodyReadAll→rewind1→ShouldBindJSON→(失败信封 400/1001/36B)→rewind2→ApiKeyString→GetKeyInfo→{err: QpsCountLog+Marshal+NewLogger+zap[→本函数 200 RET] | ok: safety_checker→model∈RateLimit}→端点专属检查→[PreReportUse]→200`。
本函数=骨架的**最小子集**（无端点专属检查、GetKeyInfo-err 直返 200、无 PreReportUse）；差异集详见表（跨函数对照详 B 组报告附录，其余 8 核心逐位引用本节口径）。与 B10 func1 109 指令轻量骨架无逐指令可比性（不同函数族），但信封常量（0x11199dc/0x110b1e3/0x11139c5/log 静态串）全族共享。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| body 读+回填 | fun[37] @0xe72c75；ReadAll @0xe72cce；回填#1 @0xe72d0c-0xe72e26；回填#2 @0xe72fac-0xe730b4 |
| 绑定 | newobject 0x10740c0 @0xe72e31；fun[50] @0xe72e46；CALL @0xe72e62 |
| 绑定失败 | Error() @0xe72e6d；RequestID fun[39] @0xe72e86；log.Error @0xe72f67；返回 @0xe72f6c-0xe72f7d |
| GetKeyInfo | ApiKeyString @0xe730c8；fun[0] 调用 @0xe73120；err 判 @0xe73193 |
| GetKeyInfo 失败路径 | QpsCountLog @0xe73291（静态 Arg @0x1b01828）；Marshal @0xe732b4；NewLogger @0xe732d9；zap @0xe73414；200 RET @0xe73419 |
| safety_checker | CMP @0xe731a4；log @0xe73215；返回 @0xe7321a-0xe7322b |
| 模型授权 | 循环 @0xe73435-0xe734a6；memequal @0xe73460；log @0xe7353a；返回 @0xe7353f-0xe73550 |
| morestack | @0xe7355e |

## 未决问题（置信声明）
1. binding 库对 required/enums/default tag 的实际执行行为=go-lego gin-core 内部（第三方，依赖策略不做源码级重建）；本函数只证运行时分支存在与否。
2. GetKeyInfo 失败=200 放行（含跳过模型授权）=asm 控制流实读（A）；业务意图（fail-open）留行为对照 P10。
3. 注册 URL（P08）。

## 证据分级
E1 类型元数据（0x10740c0/0x1042620 KeyInfoResponse/Data.RateLimit/0xf16560 PreReportUseParam 邻族解码）；E2 asm 427 指令全读+伪代码交叉；E3 DB 边（42 直呼 1:1 rel32 自证+8 间接 UNRESOLVED 口径内；入边 1）；E5 asm+伪代码+DB+类型元数据四方一致。
