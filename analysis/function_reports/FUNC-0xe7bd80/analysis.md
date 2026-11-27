// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe7bd80 — `middleware.checkParamRangeForAudioSpeech`（AudioSpeech 端点字段范围校验助手）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func checkParamRangeForAudioSpeech(input string, gender string, voice *int, sampleRate *int, volume *float64, speed *float64, responseFormat *string) (bool, string)`——包级函数；input/gender 为值串（ptr/len 两栈槽），五个可选字段为指针；实参栈上展开传入（帧内栈槽 +0x38/+0x40/+0x48/+0x50/+0x58/+0x60/+0x70） |
| 源位 | middle_param_validate.go:3160（DWARF） |
| 指令数 | 196（entry 0xe7bd80，end_excl 0xe7c13a=末条指令 0xe7c135 `JMP` 5B，body 954B；master pclntab 槽位 960B=含 6B 填充，两口径并存） |
| 调用方 | `(*middleware).checkParamForAudioSpeech`（FUNC-0xe7a7c0，**本批 B 组**）唯一直接调用 @0xe7afd7（DB CALL_DIRECT/DIRECT 1 条；asm e8 a4ab00 rel32 自证 0xe7afdc+0xaba4=0xe7bd80 ✓） |
| 返回语义 | AL=true=越界/非法（AudioSpeech 核心 @0xe7afdc `TEST AL,AL`+`JNZ 0xe7b3b9`）；RBX:RCX=reason 串 |

## 语义（伪源码重建；asm 逐坐标 + DB 边一致 E5）
```go
func checkParamRangeForAudioSpeech(input string, gender string, voice *int, sampleRate *int, volume *float64, speed *float64, responseFormat *string) (bool, string) {
    if input == "" || utf8.RuneCountInString(input) > 10000 {   // 0xe7bd9d TEST len==0→败；0xe7bdb2 countrunes(0x468f20)；0xe7bdb7 CMP RAX,0x2710(10000) JLE 过
        return true, "input中每个字符串长度应>0，<=10000"          // 0xe7bdbf：EAX=1；RBX=0x1123efc；ECX=0x2c(44B)
    }
    m := map[string]bool{"female": true, "male": true}      // 0xe7bdd9-0xe7be66；键 "female"(6B@0x10f2530)/"male"(4B@0x10ea56b)
    if _, ok := m[gender]; !ok {                             // 0xe7be85 mapaccess2（键=值串）
        return true, "非法参数gender"                          // 0xe7c116：EAX=1；RBX=0x1100a6b；ECX=0x12(18B)
    }
    if voice != nil && (*voice < 0 || *voice > 282) {         // 0xe7be92 TEST nil；0xe7be9f CMP qword [RDX],0x11a(282) JBE 过——**无符号单比较**（(u64)v≤282 ≡ v≥0∧v≤282；v<0 按无符号为巨数→拒）
        return true, "voice参数应>=0且<=282"                   // 0xe7bea8：EAX=1；RBX=0x1109cf7；ECX=0x19(25B)
    }
    if sampleRate != nil && (*sampleRate < 0 || *sampleRate > 24000) {  // 0xe7becf CMP qword [RDX],0x5dc0(24000) JBE 过——**无符号单比较**（同上）
        return true, "sample_rate参数应>=0且<=24000"           // 0xe7bed8：EAX=1；RBX=0x1115461；ECX=0x21(33B)
    }
    if volume != nil {                                       // 0xe7bef2 TEST nil
        v := *volume                                         // 0xe7beff MOVSD
        if v < 0 || v > 3.0 {                                // 0xe7bf06 UCOMISD 0>v JA 败；0xe7bf14 UCOMISD v<=3.0(0x1af0f28) JBE 过
            return true, "volume参数应>=0且<=3.0"              // 0xe7bf1a：EAX=1；RBX=0x110b265；ECX=0x1a(26B)
        }
    }
    if speed != nil {                                        // 0xe7bf3f TEST nil（0.0/3.0 寄存器自 volume 分支两路汇入复用 @0xe7bf34/@0xe7bf37）
        s := *speed
        if s < 0 || s > 3.0 {                                // 0xe7bf50/@0xe7bf56
            return true, "speed参数应>=0且<=3.0"               // 0xe7bf5c：EAX=1；RBX=0x1109d10；ECX=0x19(25B)
        }
    }
    if responseFormat != nil {                               // 0xe7bf76 CMP nil
        m := map[string]bool{"base64": true, "mp3": true, "opus": true, "aac": true, "flac": true, "wav": true, "pcm": true}
        // 键："base64"(6B@0x10f2476)/"mp3"(3B@0x10e9955)/"opus"(4B@0x10ea56f)/"aac"(3B@0x10e9958)/"flac"(4B@0x10ea573)/"wav"(3B@0x10e995b)/"pcm"(3B@0x10e995e)
        if _, ok := m[*responseFormat]; !ok {                // 0xe7c0e4
            return true, "非法参数response_format，仅支持base64, mp3, opus, aac, flac, wav, pcm"  // 0xe7c0fc：EAX=1；RBX=0x11367bb；ECX=0x4d(77B)
        }
    }
    return false, ""                                         // 0xe7c0ed XOR EAX/EBX/ECX
}
```
- voice/sample_rate 值域 [0,282]/[0,24000] 运行时强制=JBE **无符号单比较**（`(u64)v≤界` ≡ `v≥0∧v≤界`，编译器将下/上界合并为一比较；负值按无符号为巨数→拒），与违例文案「>=0且<=…」及 binding tag minimum/maximum 完全一致；nil 指针跳过（required-nil 归 binding 层/调用方）。【复审 P1 勘误：v1 误读「仅上界、负值放行」】
- volume/speed 为双端比较（JA/JBE）。
- morestack 存根 @0xe7c130。

## 字段校验矩阵（失败 httpCode/errCode 由调用方核心统一 400/1001）
| # | 字段 | 规则 | 坐标 | 失败 (bool, reason VA+len) |
|---|---|---|---|---|
| 1 | input string | 非空且 rune 数 ≤10000 | len@0xe7bd9d；countrunes@0xe7bdb2；上界@0xe7bdb7 | (true, 0x1123efc 44B) |
| 2 | gender string | ∈{"female","male"}（必查） | 键@0x10f2530/@0x10ea56b；access@0xe7be85 | (true, 0x1100a6b 18B) |
| 3 | voice *int | 非空时 ∈[0,282]（无符号单比较） | 界 282@0xe7be9f | (true, 0x1109cf7 25B) |
| 4 | sample_rate *int | 非空时 ∈[0,24000]（无符号单比较） | 界 24000@0xe7becf | (true, 0x1115461 33B) |
| 5 | volume *float64 | 非空时 ∈[0,3.0] | 0/3.0 常量（寄存器+0x1af0f28）；@0xe7bf06/@0xe7bf14 | (true, 0x110b265 26B) |
| 6 | speed *float64 | 非空时 ∈[0,3.0] | @0xe7bf50/@0xe7bf56 | (true, 0x1109d10 25B) |
| 7 | response_format *string | 非空时 ∈{base64,mp3,opus,aac,flac,wav,pcm} | 七键 assign @0xe7c001-0xe7c0c1；access @0xe7c0e4 | (true, 0x11367bb 77B) |

## 与 binding tag 层互证（E1，AudioSpeechParam 型 0x1088f80 本批解码）
| 字段 | tag | 运行时 | 判定 |
|---|---|---|---|
| Input string | `binding:"required" minLength:"1" maxLength:"10000"` | 非空+≤10000 rune | 一致（A） |
| Gender string | `binding:"required" enums:"female,male"` | {"female","male"} | 一致（A） |
| Voice *int | `binding:"required" minimum:"0" maximum:"282"` | ∈[0,282]（无符号单比较） | 值域一致：minimum:0/maximum:282 均运行时强制（编译器合并实现）；required-nil 归 binding 层（助手 nil 跳过）（A） |
| SampleRate *int | `minimum:"0" maximum:"24000"`（无 required） | ∈[0,24000]（无符号单比较） | 值域一致：minimum/maximum 均运行时强制（A） |
| Volume *float64 | `minimum:"0" maximum:"3.0"` | [0,3.0] 双端 | 一致（A） |
| Speed *float64 | `minimum:"0" maximum:"3.0"` | [0,3.0] 双端 | 一致（A） |
| ResponseFormat *string | `enums:"base64,mp3,opus,aac,flac,wav,pcm"` | 七值白名单 | 一致（A） |

## 与 B7 限流层（FUNC-0xe53320 对/FUNC-0xe57aa0 func1）契约关系
B7 func1（381 指令型）在闭包内自带 AudioSpeechParam 绑定与 samples 计数（限流维度），本助手属 ParamValidate 层的字段值域校验——两层互不侵入（B10 FUNC-0xe7a580 已证分工）。数值关系：本批校验值域（input≤10000 rune、voice≤282、sample_rate≤24000、volume/speed≤3.0）与 B5/B7 限流默认（audio 双默认 100/120000 QPS/TPM 型）无耦合——限流计数按 samples 条数、校验按字符数/枚举，两套常量各自独立（asm 双方常量无交叉引用，A）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| input 检查 | len @0xe7bd9d；countrunes 0x468f20 @0xe7bdb2；界 0x2710 @0xe7bdb7 |
| gender 白名单 | assign @0xe7be41/@0xe7be61；access @0xe7be85；miss JZ 0xe7c116 @0xe7be8a |
| voice/sample_rate | @0xe7be92-0xe7be9f / @0xe7bec2-0xe7becf |
| volume/speed | @0xe7bef2-0xe7bf18 / @0xe7bf3f-0xe7bf5a（0.0/3.0 常量 0x1af0f28 两路汇入 @0xe7bf34/@0xe7bf37） |
| response_format | 七键 @0xe7bff5-0xe7c0c1；access @0xe7c0e4；miss JZ 0xe7c0fc @0xe7c0e9 |
| 成功/失败返回 | 成功 @0xe7c0ed；失败 @0xe7bdbf/@0xe7c116/@0xe7bea8/@0xe7bed8/@0xe7bf1a/@0xe7bf5c/@0xe7c0fc |
| morestack | @0xe7c130 |

## 未决问题（置信声明）
1. 【复审 P1 勘误，v2 已修正】voice/sample_rate 值域 [0,282]/[0,24000] 完整强制=JBE 无符号比较实读（v1 误读「负值放行」已撤销）；nil 指针跳过语义不变（required-nil 归 binding 层）——无遗留 P10 对照项。
2. 七实参栈槽与 AudioSpeechParam 字段序（Input/Gender/Voice/SampleRate/Volume/Speed/ResponseFormat）与 B9 解码一致（A）；调用方展开偏移核对在本批 FUNC-0xe7a7c0 报告内完成（0xe7afc7-0xe7afd7 区 duffcopy 源 [RSP+0x188]）。

## 证据分级
E2 asm 逐坐标（196 指令全读）；E3 DB 边（出 17 直呼 1:1；入 1 条 0xe7a7c0@0xe7afd7 本批互证）；E5 asm+DB+E1 类型元数据三方一致+与 B7 func1 族分工对照（B10 报告沿革）。
