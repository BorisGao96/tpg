// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe7a7c0 — `middleware.(*middleware).checkParamForAudioSpeech`（AudioSpeech 端点参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func (m *middleware) checkParamForAudioSpeech(c core.Context) (int, int, string)` |
| 源位 | middle_param_validate.go:2836（DWARF） |
| 指令数 | 622（entry 0xe7a7c0，end_excl 0xe7b599=末条指令 0xe7b594 `JMP` 5B，body 3545B；master pclntab 槽位 3552B=含 7B 填充，两口径并存） |
| 调用方 | FUNC-0xe7a580（ParamValidateForAudioSpeech.func1，B10）@0xe7a5b7 CALL（DB 唯一直接入边）；出边 62 直呼+10 间接 |
| 参数实体 | entity.AudioSpeechParam（型 0x1088f80，96B/9 字段） |
| 下沉助手 | **checkParamRangeForAudioSpeech（FUNC-0xe7bd80，本批）**@0xe7afd7 CALL |

## 语义（伪源码重建；asm/伪代码/DB 三方一致 E5）
```go
func (m *middleware) checkParamForAudioSpeech(c core.Context) (int, int, string) {
    /* 骨架段：ReadAll @0xe7a84e→回填#1→ShouldBindJSON（型 0x1088f80 @0xe7a9aa）
       →绑定失败：log.Error @0xe7aae7→return 400/1001/36B（EAX@0xe7aaec/EBX@0xe7aaf1/LEA 0x11199dc@0xe7aaf6）
       →回填#2→ApiKeyString @0xe7ac48（KeyVal 暂存 [RSP+0x150/0xf0] @0xe7ac4d/0xe7ac55）
       →GetKeyInfo itab fun[0] @0xe7ac9b/0xe7aca3 */
    if err == nil {
        if reply.SafetyChecker != nil {                     // CMP [reply+0x50],0（AudioSpeechParam 偏移）
            log.Error(c, …0x1af1a10@0xe7ad80 / 0x1af1b00@0xe7ad8f…)
            return 400, 1001, "非法参数safety_checker"       // EAX@0xe7adba/EBX@0xe7adbf/LEA 0x110b1e3@0xe7adc4
        }
        /* 模型授权循环（admKeyInfo.Data.RateLimit[].Model，memequal）；
           失败 log（0x1af1a30@0xe7b4d8）→return 400/1001/32B（0x11139c5@0xe7b557；EAX@0xe7b54d/EBX@0xe7b552） */
    } else { /* QpsCountLog @0xe7ae31（Arg 0x1b01828）→Marshal（convT 0x1042620 @0xe7ae36/0xe7ae4d + 0x521c60 @0xe7ae54）
               →NewLogger @0xe7ae79→zap @0xe7afb4（0x1af1990@0xe7af51）→**落穿**（与图片核心不同：继续 Range+PreReportUse） */ }
    /* 字段值域下沉 Range 助手：input/gender 值串 + voice/sample_rate/volume/speed/response_format 指针（duffcopy [RSP+0x188] 区展开 @0xe7afb9-0xe7afd3） */
    if failed, reason := checkParamRangeForAudioSpeech(reply.Input, reply.Gender, reply.Voice, reply.SampleRate, reply.Volume, reply.Speed, reply.ResponseFormat); failed {
        // CALL 0xe7bd80 @0xe7afd7；TEST AL,AL @0xe7afdc JNZ 0xe7b3b9
        log.Error(c, "check param range not allow:"(0x1af1ab0@0xe7b3f4))       // 1 元素 log.Error @0xe7b41a
        return 400, 1001, reason                             // EAX@0xe7b41f/EBX@0xe7b424；reason=助手 RBX/RCX
    }
    useTokensReq := intid.PromptTokensInt(c)                 // 0xd1a520 @0xe7aff8→[RSP+0xb8]（PreReportUse.UseTokensReq @param+0x20）
    reqId := intid.RequestIdString(c)                        // 0xd17720 @0xe7b015→PreReportUse.ReqId @param+0x48
    preReportParam := PreReportUseParam{KeyVal: apiKey, Model: reply.Model, UseTokensReq: PromptTokensInt 结果, ReqId: reqId}
    // 填充 @0xe7b039-0xe7b088（[RSP+0x3a0]=KeyVal、[0x3b0]=Model、[0x3c0]=UseTokensReq、[0x3e8]=ReqId；UseTokensRep/Images/ImgW/ImgH/UserId/Action/Quality/OrgId=0）
    preReportRet, err, code := m.admManageApi.PreReportUse(...)   // itab fun[4]（[itab+0x38]）@0xe7b0a0-0xe7b0e6（duffcopy 0x4746c2 @0xe7b0ca）
    if err != nil { /* QpsCountLog @0xe7b22d→Marshal(0x100f760 @0xe7b232/0xe7b249)+0x521c60 @0xe7b250→NewLogger @0xe7b275→zap @0xe7b3b4（0x1af1990@0xe7b351）→**继续** */ }
    else {
        if preReportRet.Errno == 30104 { return 401, 1004, codeText[1004] }   // CMP@0xe7b120 JZ；mapaccess 0x3ec @0xe7b1b6；EAX=0x191@0xe7b1c2 EBX=0x3ec@0xe7b1c7
        if preReportRet.Errno == 30103 { return 401, 1006, codeText[1006] }   // CMP@0xe7b129 JZ；mapaccess 0x3ee @0xe7b184；EAX=0x191@0xe7b190 EBX=0x3ee@0xe7b195
        c.Set("adm_pre_report_use_pid"(22B@0x1105cac LEA@0xe7b149), int(Pid))  // fun[43]
    }
    return 200, 0, ""                                        // @0xe7b3b9
}
```
- morestack 存根 @0xe7b55e 区。**GetKeyInfo-err 落穿语义与图片核心一致但更宽**：safety/model 检查被跳过，Range 检查与 PreReportUse 照常执行。
- **无 GetPreReportAction 调用**（DB 出边无 0xd1de40——audio 端点 Action 为空串计费）。

## E1 请求 schema（型 0x1088f80，96B/9 字段，本批解码）
| 偏移 | 字段 | 类型 | tag |
|---|---|---|---|
| +0x00 | Model | string | `json:"model" binding:"required" enums:"360tts-turbo"` |
| +0x10 | Input | string | `json:"input" binding:"required" minLength:"1" maxLength:"10000"`（值 string） |
| +0x20 | Gender | string | `json:"gender" binding:"required" enums:"female,male"`（值 string） |
| +0x30 | Voice | *int | `json:"voice" binding:"required" minimum:"0" maximum:"282"` |
| +0x38 | SampleRate | *int | `json:"sample_rate" minimum:"0" maximum:"24000"` |
| +0x40 | Volume | *float64 | `json:"volume" minimum:"0" maximum:"3.0"` |
| +0x48 | Speed | *float64 | `json:"speed" minimum:"0" maximum:"3.0"` |
| +0x50 | SafetyChecker | *bool | `json:"safety_checker" default:"true"` |
| +0x58 | ResponseFormat | *string | `json:"response_format" enums:"base64,mp3,opus,aac,flac,wav,pcm"` |
（B7 FUNC-0xe57aa0 9 字段偏移表逐字段一致——互证 A。）

## 字段校验矩阵
| 字段 | tag 层 | 运行时 | 坐标 | 失败三元组 |
|---|---|---|---|---|
| JSON 整体 | required | ShouldBindJSON | — | (400,1001,0x11199dc 36B) |
| SafetyChecker | default:"true" | 非 nil 即拒 | [reply+0x50] | (400,1001,0x110b1e3 26B) |
| Model | enums:"360tts-turbo" | ∈key.Data.RateLimit[].Model | 同族循环 | (400,1001,0x11139c5 32B) |
| Input/Gender/Voice/SampleRate/Volume/Speed/ResponseFormat | 见 E1 表 | 全部下沉 Range 助手 FUNC-0xe7bd80（值域详该报告矩阵） | CALL @0xe7afd7；TEST @0xe7afdc | (400,1001,助手 reason 七选一) |
| GetKeyInfo | — | err→QpsCountLog+zap 后**落穿继续**（Range+PreReportUse 照常） | @0xe7ae31-0xe7afb4 | （无返回） |
| PreReportUse | — | UseTokensReq=PromptTokensInt(c)、ReqId=RequestIdString(c)；Errno 30104→(401,1004)；30103→(401,1006)；Set pid；err→zap 继续 | @0xe7aff8-0xe7b3b9 | (401,1004/1006,codeText[·]) |

## 与 B7 限流层契约对照（任务要点）
B7 FUNC-0xe53320/0xe57aa0 对（FreqLimitForAudioSpeech wrapper/func1，381 指令 2091B 型）在闭包层自带 AudioSpeechParam 绑定与 samples 计数；限流默认 audio 对 100/120000（QPS 次数/分钟 token 型，FUNC-0xe53860 毗邻族与 B7 报告口径）。数值关系（本批核验）：
1. **两套常量无交叉引用**：限流层计数按 samples 条数（闭包内栈局部 &1 计额模式，B8/B9 口径），校验层按字符 rune 数与枚举（本函数+Range 助手）；12000000/120000（chat 族 TPM 默认）与 10000（input rune 上界）分属两层各自常量池，asm LEA 无共享（A）。
2. 分层顺序：请求期 FreqLimit 闭包（B7）先于 ParamValidate 闭包（B10 FUNC-0xe7a580→本函数）——中间件链 InitParam→…→FreqLimit→…→ParamValidate（P05 路由证据）。
3. GetKeyInfo 失败时本函数**仍执行 Range 检查与 PreReportUse**（落穿）——校验层在 key 信息缺失时不 fail-closed（与图片核心同向、与 Moderations 相反）。

## 与 Moderations 核心对照（跨端点）
| 维度 | 本函数（AudioSpeech） | FUNC-0xe7c5a0（Moderations） |
|---|---|---|
| GetKeyInfo err | 落穿继续（Range+PreReportUse） | **中止** (500, errCode, codeText[errCode]) |
| PreReportUse err | zap 打点后继续 | log.Error("moderations preReport error:")+**中止** (500, errCode, codeText[errCode]) |
| Range 检查 | 下沉助手（7 字段） | 内联（3 检查：Input 元素数/rune 长度/SecurityLevel） |
| ReqId | RequestIdString(c) | 无（空） |
| 模型默认 | 无 | Model 空串→"360gpt-turbo-riskdetection" |

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | log @0xe7aae7；返回 @0xe7aaec-0xe7aaf6 |
| GetKeyInfo | ApiKey @0xe7ac48（KeyVal 暂存 @0xe7ac4d）；itab @0xe7ac9b/0xe7aca3 |
| GetKeyInfo 失败 | QpsCountLog @0xe7ae31；Marshal @0xe7ae54；NewLogger @0xe7ae79；zap @0xe7afb4 |
| safety_checker | 静态串 @0xe7ad80/0xe7ad8f；返回 @0xe7adba-0xe7adc4 |
| Range 助手 | duffcopy @0xe7afb9-0xe7afd3；CALL @0xe7afd7；TEST @0xe7afdc；失败块 @0xe7b3b9-0xe7b424 |
| PreReportUse | PromptTokensInt @0xe7aff8→[0xb8]；RequestIdString @0xe7b015；填充 @0xe7b039-0xe7b088；fun[4] @0xe7b0a8；CALL @0xe7b0e6；errno @0xe7b120/0xe7b129；Set pid @0xe7b149 |
| PreReportUse 失败 | QpsCountLog @0xe7b22d；Marshal @0xe7b250；zap @0xe7b3b4 |
| 成功返回 | @0xe7b3b9 |
| morestack | @0xe7b55e 区 |

## 未决问题（置信声明）
1. PromptTokensInt 返回值语义（请求侧 prompt token 计数来源）=intid 包内部（跨模块依赖，留对应模块批次）；本批只证其流入 UseTokensReq。
2. codeText[1004]/[1006] 文案留 MOD-012。
3. Action/Quality/UserId/OrgId/UseTokensRep 均零填充=asm 存储集实读（A）。

## 证据分级
E1 类型（0x1088f80/0xf16560 PreReportUseParam 解码）；E2 asm 622 指令+伪代码；E3 DB 边（62 直呼 1:1，含助手边 0xe7afd7；入边 1 @0xe7a5b7）；E5 四方一致+与 B7 FUNC-0xe57aa0 schema 互证+与 Moderations 核心对照。
