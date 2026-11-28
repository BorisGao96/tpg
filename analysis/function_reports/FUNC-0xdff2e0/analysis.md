// analysis.md — P06-B13 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xdff2e0 — `chat_service.(*service).preReportUse`（服务端计费预报告核心）

## 身份
| 项 | 值 |
|---|---|
| 签名（asm 实证） | `func (s *service) preReportUse(c core.Context, preReportDone *sync.Map) (httpCode int, errCode int, text string)`——R9-in= *sync.Map（Swap 接收者 [RSP+0x158]），入参 (s, c.tab, c.data, m) |
| 源位 | service_completions.go:953 |
| 指令数 | 519（entry 0xdff2e0，排他端 0xdffe53=末条 0xdffe4e `JMP` 5B，body 2931B；master 槽位 2944B=含 13B 填充，两口径并存） |
| 调用方 | DB 直接入边 2：doProcessQuestionStream @0xe04b40、doProcessQuestionNotStream @0xe10af6 |
| 出边 | 62 直呼+2 间接（1 间接 @0xdff506=admManageApi.fun[4]） |

## 语义（伪源码重建；asm 逐坐标 E2/E3/E5）
```go
func (s *service) preReportUse(c core.Context, preReportDone *sync.Map) (int, int, string) {
    apiKey    := intid.ApiKeyString(c)                    // 0xdff323
    useTokens := intid.PromptTokensInt(c)                 // 0xdff348
    n         := intid.CompletionsParamNInt(c)            // 0xdff365
    user      := intid.ParamUserString(c)                 // 0xdff382
    maxTokens := intid.CompletionsDefaultMaxTokens(c)     // 0xdff3a7
    model     := intid.RequestModelString(c)              // 0xdff3c4
    reqId     := intid.RequestIdString(c)                 // 0xdff3e9
    param := adm_manage_api_entity.PreReportUseParam{     // 144B duffzero@0xdff42a
        KeyVal: apiKey, Model: model, UseTokensReq: useTokens,
        UseTokensRep: n * maxTokens,                      // IMUL @0xdff3fe
        ReqId: reqId, UserId: user,                       // 其余 Images/ImgW/ImgH/Action/Quality/OrgId = 0
    }
    errno, pid, errMarker, code := s.admManageApi.PreReportUse(param, c) // fun[4]@0xdff4ce, CALL RDX@0xdff506
    if errMarker == 0 {                                    // TEST RSI,RSI JZ → errno 分派 @0xdff740
        switch errno {
        case 30104: log.Error(c,"pre report apikey not enough ",errno); done.Swap("1-0",true); return 401,1004,codeText[1004]
        case 30103: log.Error(c,"pre report apikey day limit ",errno);  done.Swap("1-0",true); return 401,1006,codeText[1006]
        case 30102: log.Error(c,"pre report apikey expire ",errno);  done.Swap("1-0",true); return 401,1008,codeText[1008]
        case 30101: log.Error(c,"pre report apikey not exist ",errno);  done.Swap("1-0",true); return 401,1007,codeText[1007]
        case 0:     c.Set("adm_pre_report_use_pid", int(pid)); done.Swap("1-1",true); return 200,0,""
        default:    log.Error(c,"pre report error unknown ",errno); done.Swap("1-1",true); return 200,0,""   // 不阻断
        }
    }
    // err!=nil：模型特判
    if strings.HasPrefix(model,"360GPT") || strings.Contains(model,"360gpt") {
        /* marshal param → log.NewLogger(c).With("request_param",json).Info("PreReportUse fallback") */
        done.Swap("1-1",true); return 200,0,""             // 360 家族失败放行
    }
    done.Swap("1-0",true); return 500, code, codeText[code]
}
```

## errno→(http,code) 映射表（含 B11 互证）
| errno | 文案(0x1af1a60..aa0) | Swap 键 | 返回 | B11 中间件侧 |
|---|---|---|---|---|
| 30104 | pre report apikey not enough | 1-0 | (401, 1004, codeText[1004]) | 30104→401/1004 ✓ |
| 30103 | pre report apikey day limit | 1-0 | (401, 1006, codeText[1006]) | 30103→401/1006 ✓ |
| 30102 | pre report apikey expire | 1-0 | (401, 1008, codeText[1008]) | B11 未枚举（仅 30104/30103 两分支） |
| 30101 | pre report apikey not exist | 1-0 | (401, 1007, codeText[1007]) | 同上 |
| 0 | — | 1-1 | (200, 0, "")+Set(pid) | Set 同键同 itab 槽 |
| 其他≠0 | pre report error unknown | 1-1 | (200, 0, "")+fallback 日志 | — |
| err!=nil | — | 1-0（360 绕过则 1-1） | (500, code, codeText[code]) | B11 err→中止 500 ✓ |

## PreReportUseParam 字段表（E1 全解码：structType 0x109dd20，144B/12 字段，typelink 绝对 VA 名）
| 偏移 | 字段 | 类型 | 本函数填充 |
|---|---|---|---|
| +0x00 | KeyVal | string | ApiKeyString(c) |
| +0x10 | Model | string | RequestModelString(c) |
| +0x20 | UseTokensReq | int | PromptTokensInt(c) |
| +0x28 | UseTokensRep | int | N × CompletionsDefaultMaxTokens（IMUL@0xdff3fe） |
| +0x30/+0x38/+0x40 | Images/ImgW/ImgH | int | 0（未填） |
| +0x48 | ReqId | string | RequestIdString(c) |
| +0x58 | UserId | string | ParamUserString(c) |
| +0x68/+0x78 | Action/Quality | string | 0（未填） |
| +0x88 | OrgId | int | 0（未填） |

B11（FUNC-0xe7c5a0）中间件侧同型仅填 KeyVal/Model/UseTokensReq，其余=0——两侧填充策略互补，字段布局逐偏移一致（互证 A）。

## 日志/数据上报目标
- 每错误分支：`log.Error(c, [文案, errno])`（2 元 []interface{} 32B newobject 模式）。
- 成功/fallback/绕过路径：`log.NewLogger(c)`（0xd1b960）→ `.With("request_param"(0x1af3e60), json.Marshal(param))`（convTslice 2 字段）→ `.Info("PreReportUse fallback"(0x1af3e70))`（1 字段）。
- 状态标记：`sync.Map.Swap("1-1"/"1-0", true)`（静态 bool @0x2212ac8；调用方传入的 Map，函数内 7 处 Swap：成功/未知-errno/fallback=1-1，4 错误 errno+err=1-0）。
- codeText：mapaccess1_fast64(map 0x2262398, 0xf8f2c0)——与 B11 同一 map 头地址（互证 A）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 参数填充 | 0xdff323-0xdff4b3；IMUL@0xdff3fe |
| 接口调用 | itab+0x38 fun[4]@0xdff4ce；duffcopy@0xdff4ea；CALL RDX@0xdff506；TEST RSI@0xdff508 |
| errno 分派 | CMP 0x7598/0x7597/0x7595/0x7596 @0xdff740-0xdff772；TEST RAX@0xdff780 |
| 各分支 | 30104@0xdffd41；30103@0xdffc61；30101@0xdffb81；30102@0xdffa9e；0→Set@0xdffa25-0xdffa5d；未知@0xdff780 区 |
| Set(pid) | convT64@0xdffa28；fun[43]@0xdffa5d（[c.tab+0x170]）；键 22B@0xf3a4c0 |
| Swap | 0x47dde0 调用点 7 处（0xdff6ba/0xdff6f9/0xdffa84/0xdffb4a/0xdffc2a/0xdffd0a/0xdffdea），键 0x1af3e80/0x1af3e90 |
| codeText | 0x2262398（0xdff6fe/0xdff9f3/0xdffb4f/0xdffc2f/0xdffd0f/0xdffdef） |

## 未决问题
1. admManageApi 接口方法 PreReportUse 的寄存器返回映射（err 判定=RSI 第 5 槽、错误码=R9 第 7 槽、pid=RDI 第 4 槽）与中间件侧（B11 读内存 ret.Errno）形态不同——接口类型定义属 P07。
2. "1-1"/"1-0" 键的业务命名（done/failed）为推断，键串本身为 asm 实证；调用方 processMainStream/NotStream 的 Map 生命周期留 B13-C/A 组对接批次。

## 证据分级
E1 结构 0x109dd20 全解码+rodata 全量串提取；E2 asm 519 指令全读；E3 DB 边 1:1；E5 与 B11（itab 槽位/codeText 地址/Set 键/errno 映射）+ART-P06-094（fun[43]=Set）四方互证。
