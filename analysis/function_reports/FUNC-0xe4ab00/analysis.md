// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkApikeyLimitForAudioSpeech
// function_id: FUNC-0xe4ab00
# FUNC-0xe4ab00 — `middleware.(*middleware).checkApikeyLimitForAudioSpeech`（语音合成限流核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForAudioSpeech(c core.Context, model string, input string) (httpCode int, errCode int, reason string)`（DWARF 原型） |
| 源位 | middle_freq_limit.go:562（DWARF） |
| 指令数 | 692（entry 0xe4ab00，body_end(excl) 0xe4bb3b，body 4155B；master pclntab 槽位 4160B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | FUNC-0xe57aa0 @0xe580c6 |

## 语义（伪源码重建；反编译可用，三方一致 E5；与 B3 ForEvaluate/v1 图片同族但有三点独有差异）
```go
func (m *middleware) checkApikeyLimitForAudioSpeech(c core.Context, model, input string) (int, int, string) {
    apiKey := intid.ApiKeyString(c)
    promptTokens := runtime.countrunes(input)                       // 输入文本 rune 数（0xe4ac?? countrunes）
    c.Set("prompt_tokens", promptTokens)                            // slot43 @+0x170（0xe4ab9f）
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)   // itab fun[0]@+0x18（0xe4abfb 装载）
    rpm, tpm := 1000, 12000000                                      // 默认双阈值（错误/无匹配均落此）
    if err == nil {
        for _, am := range keyInfo.模型白名单 {                      // 白名单扫描 0xe4ba10-0xe4bad7：步长 0x20
            if am.Name == model { rpm, tpm = am.RPM, am.TPM; break }   // （0xe4ba48 ADD RDX,0x20；memequal 0x407780@0xe4ba94）
        }                                                           // 出口 JMP 0xe4aee6（0xe4bad7/0xe4bae6）
    } else {
        prometheus.QpsCountLog(prometheus.Wrapper)                  // ★ GetKeyInfo 错误不中止：打点
        b, _ := json.Marshal(keyInfo)                                // Marshal(KeyInfoResponse 型 0x1af1990)
        log.NewLogger(c).log("admManageApi_GetKeyInfo_response", "model", model, "err", err…, "errCode", errCode)
        rpm, tpm = 1000, 12000000                                    // 0xe4aedc EAX=0x3e8/0xe4aee1 ECX=0xb71b00
    }                                                               // →落入 0xe4aee6 主路径（与 Moderations 的中止策略对照）
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)
    now := 时间取整（time.Now wall 符号分支+0xdd7b17f80；unix=now-0x5e4dfc14c2e60000 取整）
    statusKey := model + "_" + admQid + "_status"                    // concatstring4（"_status" 7B@0x10f3cd5）
    v, _ := m.cache.Get(statusKey)                                   // fun[6]@+0x48（0xe4b000）
    adjRpm, adjTpm := rpm, tpm
    if len(v) != 0 {                                                // ★ 空串守卫：0xe4b003 TEST RBX,RBX+0xe4b006 JNZ 0xe4b02c
        parts := strings.Split(v, "_")                               // 0xe4b042 genSplit（panicIndex JBE 0xe4ba3e）
        rpm0, tpm0, ts0 = ParseInt(parts[0/1/2])                     // 0xe4b074/0xe4b0ad/0xe4b0ec
        elapsed := (now - ts0) + 0xa1b203eb3d1a0000                  // 浮点折算（÷1e9 float 形态）
        adjRpm = min(rpm, rpm0 + rpm·elapsed); adjTpm = min(tpm, tpm0 + tpm·elapsed)
    } else {
        rpm0, tpm0, ts0 = 0, 0, 0                                    // 0xe4b008-0xe4b027：寄存器清零+取预存配置
        adjRpm, adjTpm = rpm, tpm                                    // RSI=[RSP+0xe0]/R9=[RSP+0xc8]→JMP 0xe4b1bb 汇合
    }                                                               // （miss 跳过解析与折算——B5-R3 同族控制流）
    // 汇合后 min 收尾：0xe4b1ad CMOVG RSI,RDI（adjRpm）/0xe4b1b1-b7 CMP R9,RDX+CMOVG R9,RDX（adjTpm）
    if adjRpm > 0 {                                                 // 0xe4b1eb TEST RSI,RSI+0xe4b1ee JLE 0xe4b6c7（≤0→次数路径）
        if promptTokens <= adjTpm {                                  // 0xe4b1f4 RDX=[RSP+0xd0]+0xe4b200 CMP RDX,R9
                                                                     // +0xe4b203 JLE 0xe4b564（≤→放行块）
            status 回写：FormatInt(adjRpm-1)/FormatInt(adjTpm-promptTokens)/FormatInt(ts)（concatstring5 三段）
            m.cache.Set(statusKey, newStatus, 60000000000)           // TTL 0xdf8475800 @0xe4b693（60s）
            return 200, 0, ""
        }
        if adjRpm > 0 {                                              // 0xe4b209 TEST RSI+0xe4b20c JLE 0xe4b6c7（内层复检）
            prometheus.QpsCountLog(1.0, "TokenLimit"+intid.ApiKeyNameString(c))   // 前缀 10B@0x10f7c64
            logger := log.NewLogger(c)
            imgType := images_service.GetImageType(c)                // ★ 音频核心复用 images_service（复用痕迹如实记录）
            logger.log(imgType, fmt.Sprintf(" audio hit minute token limit reqCountLeft:%d,…(7 参)", …))   // 133B 格式串
            return 429, 1005, "api-key请求token数超出分钟限制"        // 39B@0x111e218
        }
    }
    prometheus.QpsCountLog(1.0, "ReqLimit"+intid.ApiKeyNameString(c))   // 前缀 8B@0x10f5667
    logger := log.NewLogger(c); imgType := images_service.GetImageType(c)
    logger.log(imgType, fmt.Sprintf(…))
    return 429, 1005, "api-key请求次数超出分钟限制"                  // 37B@0x111b260
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| token 判据 | countrunes(input)（伪代码+convT64 装箱）→ c.Set("prompt_tokens")（0xe4ab9f，slot43） |
| GetKeyInfo 错误策略 | 错误块 0xe4ae5c-0xe4aedc（Marshal+zap log@0xad58c0+默认 0xe4aedc/0xe4aee1）落入 0xe4aee6——不中止 |
| 白名单 | 0xe4ba48 `ADD RDX,0x20`；0xe4ba94 memequal（0x407780）；出口 0xe4bad7/0xe4bae6 |
| 空串守卫 | 0xe4b003 `TEST RBX,RBX`+0xe4b006 `JNZ 0xe4b02c`；miss 0xe4b008-0xe4b027 清零取配置→`JMP 0xe4b1bb` |
| 判定链 | 0xe4b1eb/JLE 0xe4b6c7（次数）；0xe4b200 `CMP RDX,R9`+JLE 0xe4b564（放行）；0xe4b20c（内层复检） |
| 超限文案 | token 39B@0x111e218；次数 37B@0x111b260；TTL 0xdf8475800@0xe4b693 |
| 打点前缀 | "TokenLimit" 10B@0x10f7c64；"ReqLimit" 8B@0x10f5667（+ApiKeyNameString） |

## 未决问题（置信声明）
1. GetKeyInfo 错误不中止策略为 asm 实证（错误块尾直落主路径、无 500 返回——全函数仅 3 个返回点：200/429/429，置信 A）。
2. GetImageType 复用痕迹（音频核心引用 images_service，伪代码+符号互证，置信 A；业务意图未追认）。
3. 白名单条目布局 {name string, rpm int, tpm int} 步长 0x20（与 B3 e46ea0 同构；字段命名由扫描/取值用法互证，置信 B）。

## 证据分级
E1 类型/接口（slot43/43、白名单布局）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
