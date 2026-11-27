// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe7c5a0 — `middleware.(*middleware).checkParamForModerations`（Moderations 端点参数校验核心·审核链）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForModerations(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:3229（DWARF；B10 FUNC-0xe7c1c0 报告钉扎同址） |
| 指令数 | 586（entry 0xe7c5a0，end_excl 0xe7d185=末条指令 0xe7d180 `JMP` 5B，body 3045B；master pclntab 槽位 3072B=含 27B 填充，两口径并存） |
| 调用方 | FUNC-0xe7c1c0（ParamValidateForModerations.func1·defer 打点变体，B10）@0xe7c26a CALL（DB 唯一直接入边）；出边 50 直呼+11 间接 |
| 参数实体 | moderations_service.ModerationsParam（型 0x1068320，104B/6 字段） |

## 语义（伪源码重建；asm/伪代码/DB 三方一致 E5）
```go
func (m *middleware) checkParamForModerations(c core.Context) (int, int, string) {
    /* 骨架段：ReadAll @0xe7c62e→回填#1→ShouldBindJSON（型 0x1068320 @0xe7c78a）
       →绑定失败：log.Error @0xe7c8c7→return 400/1001/36B（EAX@0xe7c8cc/EBX@0xe7c8d1/LEA 0x11199dc@0xe7c8d6）
       →回填#2 @0xe7c90c-0xe7ca0e */
    if reply.Model == "" {                                    // 0xe7ca20 CMP [reply.Model+8](len),0 JNZ 过
        reply.Model = "360gpt-turbo-riskdetection"             // 0xe7ca27 len=0x1a(26)；0xe7ca48 LEA 0x110b161（写屏障 gcWriteBarrier1 @0xe7ca40）——**与 B7 限流核心 FUNC-0xe53860 同串同址默认**
    }
    apiKey := intid.ApiKeyString(c)                            // 0xd1ab20 @0xe7ca62（KeyVal 暂存）
    admKeyInfo, err, errCode := m.admManageApi.GetKeyInfo(apiKey, c)   // itab fun[0] @0xe7caa3/0xe7caab
    if err != nil {                                            // **与图片/Audio 核心相反：中止**
        return 500, errCode, codeText[errCode]                 // mapaccess1_fast64(codeText@0x2262398) @0xe7cb72；EAX=0x1f4(500)@0xe7cb7e；errCode=GetKeyInfo 第三返回
    }
    /* 模型授权循环（admKeyInfo.Data.RateLimit[].Model，memequal @0xe7cbc5）；
       失败：log.Error(c,"check param model not allow:"(0x1af1a30@0xe7cc97), Model) @0xe7cd07
       →return 400/1001/32B（0x11139c5@0xe7cd16；EAX@0xe7cd0c/EBX@0xe7cd11） */
    /* 端点专属 Range 检查（内联，无助手下沉）： */
    if len(reply.Input) == 0 || len(reply.Input) > 1 {         // 0xe7cd2b 区（伪代码 (local_1f8==0)||(1<local_1f8)）
        failed; reason = "input元素数应>0，<=1"                  // RBX=0x1109d29；len 0x19(25B)
    } else {
        elem := reply.Input[0]
        if elem == "" || utf8.RuneCountInString(elem) > 1000 {  // 空元素判 @0xe7cd 区；countrunes 0x468f20 @0xe7d0c0；CMP RAX,0x3e8(1000) @0xe7d0c5
            failed; reason = "input中每个字符串长度应>0，<=1000"  // 0xe7d0f6：RBX=0x1122e7d；len 0x2b(43B)
        }
    }
    if reply.SecurityLevel != nil && *SecurityLevel ∉ {0,1,2} {  // 伪代码 iVar7==0||1||2 过；CMP RCX,0x2 @0xe7d126
        failed; reason = "security_level取值应>=0,<=2"           // 0xe7d141：RBX=0x1110e57；len 0x1e(30B)
    }
    if failed {
        log.Error(c, "check param range not allow:"(0x1af1ab0@0xe7cd61), reason)   // **2 元素**（带 reason，与图片核心 1 元素不同）
        return 400, 1001, reason                              // EAX@0xe7cdd6/EBX@0xe7cddb
    }
    useTokensReq := intid.PromptTokensInt(c)                   // 0xd1a520 @0xe7ce09→PreReportUse.UseTokensReq @param+0x20（[RSP+0x318]）
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model(可能已默认), UseTokensReq: useTokensReq}
    // 填充 @0xe7ce33-0xe7ce7a（[RSP+0x2f8]=KeyVal、[0x308]=Model、[0x318]=UseTokensReq；ReqId/UserId/Action/Quality/OrgId/UseTokensRep=0——无 RequestIdString 调用）
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4]（[itab+0x38]）@0xe7ce82/0xe7ce8a（duffcopy @0xe7ceaa）
    if err != nil {                                            // **中止（与 Audio 相反）**
        log.Error(c, "moderations preReport error:"(0x1af1b20@0xe7cfe0), err.Error())   // 2 元素
        return 500, code, codeText[code]                       // EAX=0x1f4(500)@0xe7d078；mapaccess codeText[code]
    }
    if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // CMP@0xe7ced1；EAX=0x191@0xe7cf8d EBX=0x3ec@0xe7cf92
    if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // mapaccess @0xe7cf00；EAX=0x191@0xe7cf0c EBX=0x3ee@0xe7cf11
    c.Set("adm_pre_report_use_pid"(22B@0x1105cac LEA@0xe7cf36), int(Pid))      // fun[43]
    return 200, 0, ""                                          // @0xe7cf59
}
```
- morestack 存根 @0xe7d167 区。
- **全族唯一**：无 safety_checker 检查（ModerationsParam 无该字段——schema 一致性自证）。

## E1 请求 schema（型 0x1068320，104B/6 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | *string | `json:"model"`（无 required/enums——默认回填在核心） |
| +0x10 | Input | *[]string | `json:"input" binding:"required"` |
| +0x28 | User | *string | `json:"user"` |
| +0x38 | Scene | *string | `json:"scene"` |
| +0x48 | SecurityLevel | *int | `json:"security_level"` |
| +0x50 | SafetyScope | *[]int | `json:"safety_response_scope"` |
（B7 FUNC-0xe53860 6 字段偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required: input | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| Model | 无枚举（*string 可选） | 空串→默认 "360gpt-turbo-riskdetection"（26B@0x110b161）；∈key.Data.RateLimit[].Model | 默认 @0xe7ca20-0xe7ca4f；循环 memequal @0xe7cbc5 | (400,1001,0x11139c5 32B) |
| GetKeyInfo | — | err→**中止** (500, errCode, codeText[errCode]) | err 判 @0xe7cb 区；返回 @0xe7cb72-0xe7cb7e | (500, errCode, codeText[errCode]) |
| Input | `binding:"required"` | 元素数 ∈[1,1]（>0 且 ≤1） | @0xe7cd2b 区 | (400,1001,0x1109d29 25B "input元素数应>0，<=1") |
| Input[0] | — | 非空且 rune 数 ≤1000 | countrunes @0xe7d0c0；CMP 0x3e8 @0xe7d0c5 | (400,1001,0x1122e7d 43B "input中每个字符串长度应>0，<=1000") |
| SecurityLevel | 无 tag 枚举 | 非 nil 时 ∈{0,1,2} | CMP 0x2 @0xe7d126 | (400,1001,0x1110e57 30B "security_level取值应>=0,<=2") |
| PreReportUse | — | UseTokensReq=PromptTokensInt(c)；err→log("moderations preReport error:")+**中止** (500, code, codeText[code])；Errno 30104→(401,1004)；30103→(401,1006)；Set pid | @0xe7ce09-0xe7cf59 | (500, code, codeText[code]) 或 (401,1004/1006,codeText[·]) |
| User/Scene/SafetyScope | — | 无运行时检查 | — | — |

## 与 B7 限流层契约对照（任务要点）
B7 FUNC-0xe53480（FreqLimitForModerations.func1，129 指令 defer 打点变体）/FUNC-0xe53760（func1.1 LatencyLog 延时闭包）与本函数（ParamValidate 层核心）的数值关系：
1. **模型默认同源**：限流核心 FUNC-0xe53860 与本函数共用 "360gpt-turbo-riskdetection"（26B@0x110b161 同址同串）——两层各自独立回填，默认值常量池共享（A）。
2. **限流默认与校验值域无耦合**：限流层默认白名单双值 100/120000（次数/token 分钟限，B7 FUNC-0xe53860 报告 0xe53f1d `MOV EAX,0x64`/0xe53f22 `MOV ECX,0x1d4c0`）与本函数校验常量（元素数 1、rune 1000、SecurityLevel 2）无共享/推导关系——分属限流计数与内容校验两维度（asm 常量池零交叉，A）。
3. **fail 语义相反**：限流层 GetKeyInfo 错误不中止（B7 契约）；本函数 GetKeyInfo 错误**中止 500**。两层对上游依赖的容错策略不对称（asm 实读，A）。
4. **defer 打点衔接**（B10 FUNC-0xe7c1c0 报告钉扎）：调用方 func1 以 open-coded defer 运行 func1.1（FUNC-0xe7c4a0）LatencyLog{Api:"ParamValidate", Module:"moderations_api"}——双出口（错误/放行）均打点，与本函数返回三元组对接；本函数内部无 LatencyLog/QpsCountLog 成功路径调用（QpsCountLog 仅 GetKeyInfo-err 不适用——本函数 GetKeyInfo-err 即中止，其 QpsCountLog{…,Method:"err"} 出现在**限流层** FUNC-0xe53860，两层各自计错）。

## 与 AudioSpeech 核心对照
见 FUNC-0xe7a7c0 报告对照表（GetKeyInfo/PreReportUse fail 语义相反、Range 内联 vs 下沉、ReqId 有无、模型默认有无——四处结构差异）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | log @0xe7c8c7；返回 @0xe7c8cc-0xe7c8d6 |
| 模型默认 | len 判 @0xe7ca20；len=0x1a @0xe7ca27；LEA 0x110b161 @0xe7ca48；写屏障 @0xe7ca40 |
| GetKeyInfo | ApiKey @0xe7ca62；itab @0xe7caa3/0xe7caab；err 中止返回 @0xe7cb72-0xe7cb7e |
| 模型授权失败 | 静态串 @0xe7cc97；log @0xe7cd07；返回 @0xe7cd0c-0xe7cd16 |
| Input 元素数 | @0xe7cd2b 区；reason LEA @0xe7cc69 |
| Input[0] rune | countrunes @0xe7d0c0；CMP 1000 @0xe7d0c5；reason LEA @0xe7d0f6 |
| SecurityLevel | CMP 0x2 @0xe7d126；reason LEA @0xe7d141 |
| Range 失败 | 2 元素 log（静态 0x1af1ab0@0xe7cd61）；返回 @0xe7cdd6-0xe7cddb |
| PreReportUse | PromptTokensInt @0xe7ce09；填充 @0xe7ce33-0xe7ce7a；fun[4] @0xe7ce8a；err 中止 @0xe7cfe0/0xe7d078；errno @0xe7ced1/0xe7cee0；Set pid @0xe7cf36 |
| 成功返回 | @0xe7cf59 |
| morestack | @0xe7d167 |

## 未决问题（置信声明）
1. codeText[errCode]/[1004]/[1006] 文案留 MOD-012；GetKeyInfo errCode 值域未在本函数内枚举（动态来自上游）。
2. SecurityLevel 语义（0/1/2→审核档位映射）=上层业务语义，本批只证值域分支（asm 实读 A）。
3. Input 元素数上限 1（<=1）与 OpenAI moderations 多段输入习惯不同——上游是否截断/合并留 P10 行为对照。

## 证据分级
E1 类型（0x1068320/0xf16560 解码）；E2 asm 586 指令+伪代码；E3 DB 边（50 直呼 1:1；入边 1 @0xe7c26a B10 报告互证）；E5 四方一致+与 B7 FUNC-0xe53860 默认串/限流常量对照+与 FUNC-0xe7a7c0 结构对照。
