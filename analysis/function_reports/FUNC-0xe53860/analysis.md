// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkApikeyLimitForModerations
// function_id: FUNC-0xe53860
# FUNC-0xe53860 — `middleware.(*middleware).checkApikeyLimitForModerations`（内容审核限流核心：自含绑定）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForModerations(c core.Context) (httpCode int, errCode int, reason string)`（func1 仅传 c——绑定在核心内部完成，与 audio 双串形态对照） |
| 源位 | middle_freq_limit.go:1192（DWARF） |
| 指令数 | 596（entry 0xe53860，body_end(excl) 0xe544c6，body 3174B；master pclntab 槽位 3200B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FUNC-0xe53480 @0xe5352a |

## 语义（伪源码重建；反编译可用，三方一致 E5；=audio 核心骨架+自含 body/bind+三处策略差异）
```go
func (m *middleware) checkApikeyLimitForModerations(c core.Context) (int, int, string) {
    req := c.Request(); var bodyBytes []byte
    if req.Body != nil { bodyBytes, _ = io.ReadAll(io.Reader(req.Body)) }        // 核心**自含** body 保回填
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))             // WriterTo 双分支同构
    reply := &moderations_service.ModerationsParam{}                              // newobject；6 字段已解码
    if err := c.ShouldBindJSON(reply); err != nil {                                // slot50 @+0x1a8（0xe53a66；型 0xf15fe0 @0xe53a6d）
        log.Error(c, err.Error(), c.Mid())
        return 400, 1001, "请检查参数类型和必传参数"                                 // 24B@0x11199dc
    }
    req = c.Request(); req.Body = nopCloser(bytes.NewBuffer(bodyBytes))             // 二次回填
    if reply.Model == "" { reply.Model = "360gpt-turbo-riskdetection" }           // 默认 26B@0x110b161
    c.Set("model", reply.Model)                                                     // 0xe53d2d（"model" 5B@0x10eeec2）
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, intid.ApiKeyString(c))
    if err != nil {                                                                 // ★ 与 audio 对照：中止
        return 500, errCode, codeText[errCode]                                      // mapaccess1_fast64（0x2262398）
    }
    rpm, tpm := 100, 120000                                                         // 白名单无匹配默认：0xe53f1d EAX=0x64/0xe53f22 ECX=0x1d4c0
    for _, am := range keyInfo.模型白名单 { if am.Name == reply.Model { rpm, tpm = am.RPM, am.TPM; break } }   // memequal 0x407780@0xe53ee0
    promptTokens := runtime.countrunes(strings.Join(reply.Input, ""))               // Input []string 拼接后 rune 数
    c.Set("prompt_tokens", promptTokens)                                            // slot43
    now := 时间取整（同族）；statusKey := reply.Model + "_" + admQid + "_status"      // concatstring4
    v, _ := m.cache.Get(statusKey)
    adjRpm, adjTpm := rpm, tpm
    if len(v) != 0 {                                                                // ★ 空串守卫：0xe54116 TEST RBX+0xe54119 JNZ 0xe54130
        parts := strings.Split(v, "_")                                               // 0xe54146（panicIndex 0xe54493/0xe54486/0xe54479）
        rpm0, tpm0, ts0 = ParseInt(parts[0/1/2])                                     // 0xe54178/0xe541b1/0xe541ec
        elapsed := now - ts0                                                         // 0xe541f9 SUB
        adjRpm = min(rpm, rpm0 + rpm·elapsed/1e9); adjTpm = min(tpm, tpm0 + tpm·elapsed/1e9)   // 浮点折算 0xe5420c-0xe54296
    } else {                                                                        // miss：0xe5411b-0xe5412b 取预存配置→JMP 0xe542b2
        adjRpm, adjTpm = rpm, tpm                                                     // （跳过解析与折算——B5-R3 同族控制流）
    }                                                                                // min 收尾 CMOVG 0xe542a4-0xe542ae
    if adjRpm > 0 {                                                                 // 0xe542b2 TEST RCX+0xe542b5 JLE 0xe5445a（次数）
        if promptTokens <= adjTpm {                                                  // 0xe542c3 CMP RDX,RSI+0xe542c6 JLE 0xe542f0（放行）
            status 回写：FormatInt(adjRpm-1)/FormatInt(adjTpm-promptTokens)/FormatInt(ts)（concatstring5）
            m.cache.Set(statusKey, newStatus, 60000000000)                            // TTL 0xdf8475800 @0xe54426（fun[12]@+0x78）
            return 200, 0, ""
        }
        if adjRpm > 0 { return 429, 1005, "api-key请求token数超出分钟限制" }        // 0xe542c8 内层复检；token 超限**直接返回**
    }                                                                                // （39B@0x111e218 @0xe542d1——无日志/打点，与 audio 对照）
    return 429, 1005, "api-key请求次数超出分钟限制"                                  // 0xe5445a（37B@0x111b260）
}
```
- ModerationsParam（struct@0x1068320 运行时解码 6 字段）：Model(@0x0 *string)/Input(@0x10 *[]string)/
  User(@0x28 *string)/Scene(@0x38 *string)/SecurityLevel(@0x48 *int)/SafetyScope(@0x50 *[]int)。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定 | 0xe53a66 `[c.itab+0x1a8]`（slot50）；型 0xf15fe0 @0xe53a6d |
| Model 默认+Set | "360gpt-turbo-riskdetection" 26B@0x110b161；0xe53d2d Set（"model" 5B@0x10eeec2） |
| GetKeyInfo 中止 | err→(500, errCode, codeText[errCode])（伪代码+mapaccess1_fast64）——与 audio 不中止对照 |
| 白名单默认 | 0xe53f1d `MOV EAX,0x64`/0xe53f22 `MOV ECX,0x1d4c0`；memequal 0x407780@0xe53ee0 |
| 空串守卫 | 0xe54116 `TEST RBX,RBX`+0xe54119 `JNZ 0xe54130`；miss 0xe5411b-0xe5412b→`JMP 0xe542b2` |
| 判定链 | 0xe542b2/JLE 0xe5445a（次数）；0xe542c3 `CMP RDX,RSI`+JLE 0xe542f0（放行）；0xe542c8 内层；token 超限直返 0xe542d1 |
| 放行回写 | 0xe542f8 FormatInt(adjRpm-1)；TTL 0xdf8475800 @0xe54426；返回 0xe54445 |

## 未决问题（置信声明）
1. GetKeyInfo 中止 vs audio 不中止：两核心策略并存（各自 asm 实证，置信 A）。
2. token 超限直返无日志（0xe542d1-0xe542ef 无 QpsCountLog/NewLogger——与 audio 的打点+Sprintf 对照；asm 缺省核对，置信 A）。
3. 白名单条目布局同 audio（{name,rpm,tpm}；置信 B 同 audio 未决 3）。

## 证据分级
E1 类型（ModerationsParam 6 字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
