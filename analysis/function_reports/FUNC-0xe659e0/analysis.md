// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamRangeForEvaluate
// function_id: FUNC-0xe659e0
# FUNC-0xe659e0 — `middleware.checkParamRangeForEvaluate`（Evaluate 参数范围助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func checkParamRangeForEvaluate(p chat_service.CompletionsEvaluateParam) (越界 bool, reason string)` —— 包级函数；形参 = CompletionsEvaluateParam（0xd0=208B，20 字段）按值展开，槽位=字段偏移逐一对齐（model@+0x00↔[RSP+0x138]、temperature@+0x50↔[RSP+0x188]、top_p@+0x58↔[RSP+0x190]、max_tokens@+0x78↔[RSP+0x1b0]、presence@+0x80↔[RSP+0x1b8]、frequency@+0x88↔[RSP+0x1c0]、repetition_penalty@+0xa0↔[RSP+0x1d8]、top_k@+0xa8↔[RSP+0x1e0]、beam@+0xb0↔[RSP+0x1e8]、num_beams@+0xb8↔[RSP+0x1f0]，10 项互证） |
| 源位 | middle_param_validate.go:826（DWARF=pclntab 一致） |
| 指令数 | 273（entry 0xe659e0，body_end(excl) 0xe65e95，body 1205B；master pclntab 槽位 1216B 含对齐填充；asm 头部 body_end 0xe65e94 含端误导值弃采） |
| 调用方 | checkParamForEvaluate（FUNC-0xe63400 @0xe63b93 CALL，唯一入边；调用前 duffcopy 0x47468a 将整参展到栈参区） |
| 返回约定 | `(EAX=bool, RBX,RCX=reason)`；与 RangeForImages 同约定 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func checkParamRangeForEvaluate(p CompletionsEvaluateParam) (bool, string) {
    if p.Model == "gpt" {                                     // 3B@0x10e9943；len==3+memequal @0xe659fd
        limit := map[string]int{                              // 栈上 hmap 0x100B；mapassign_faststr ×4 @0xe65c81-0xe65cf2
            "gpt-3.5-turbo-16k": 16384, "gpt-3.5-turbo": 4096,
            "gpt-4": 8192, "gpt-4-32k": 32768,
        }[p.Model]                                            // mapaccess1_faststr @0xe65d15（键=实参 model 串）
        if p.MaxTokens != nil && (*p.MaxTokens <= 0 || *p.MaxTokens > limit) {  // @0xe65d1a-0xe65d35
            return true, "max_tokens参数应>0，<=" + strconv.FormatInt(limit, 10)  // concatstring2 @0xe65d59，26B 前缀@0x110b1af
        }
        if p.Temperature != nil && (*p.Temperature < 0 || *p.Temperature > 2.0) { // @0xe65d72 常量 [0x1af0f20]=2.0
            return true, "temperature参数应>=0，<=2"           // 29B@0x110f63b
        }
        if p.TopP != nil && (*p.TopP <= 0 || *p.TopP > 1.0) {  // @0xe65dbf 常量 [0x1af0e78]=1.0
            return true, "top_p参数应>0，<=1"                 // 22B@0x1105cd8
        }
        if p.FrequencyPenalty != nil && (*p.FP < -2.0 || *p.FP > 2.0) { // @0xe65dfe 常量 [0x1af0f50]=-2.0
            return true, "frequency_penalty参数应>=-2，<=2"    // 36B@0x1119a00
        }
        if p.PresencePenalty != nil && (*p.PP < -2.0 || *p.PP > 2.0) { // @0xe65e45
            return true, "presence_penalty参数应>=-2，<=2"     // 35B@0x1118177
        }
        return false, ""
    }
    if p.Model == "360GPT" || strings.Index(p.Model, "360gpt") >= 0 {  // 6B@0x10f2506 memequal @0xe65a4c；strings.Index @0xe65a78
        if p.MaxTokens != nil && (*p.MaxTokens < 1 || *p.MaxTokens > 2048) {  // @0xe65a8b DEC/CMP 0x7ff
            return true, "max_tokens参数应>0，<=2048"          // 30B@0x1110dfd
        }
        if p.Temperature != nil && (*p.Temperature < 0 || *p.Temperature > 1.0) { // @0xe65ac3
            return true, "temperature参数应>=0，<=1"           // 29B@0x110f658
        }
        if p.TopP != nil && (*p.TopP < 0 || *p.TopP > 1.0) {   // @0xe65b10
            return true, "top_p参数应>=0，<=1"                 // 23B@0x11072a4
        }
        if p.TopK != nil && !(*p.TopK >= 0 && *p.TopK <= 1024) { // @0xe65b54 CMP qword[RDX],0x400 + JBE @0xe65b5b：无符号区间检（编译器合并下上界），负值按无符号为巨数→JBE 不跳→拒收；实际强制 [0,1024]
            return true, "top_k参数应>=0，<=1024"              // 26B@0x110b1c9
        }
        if p.RepetitionPenalty != nil && (*p.RP < 1.0 || *p.RP > 2.0) { // @0xe65b77 [1.0, 2.0]
            return true, "repetition_penalty参数应>=1，<=2"    // 36B@0x1119a24
        }
        if p.Beam != nil && (*p.Beam < 1 || *p.Beam > 5) {     // @0xe65bb7 DEC/CMP4
            return true, "beam参数应>=1，<=5"                  // 22B@0x1105cee
        }
        if p.NumBeams != nil && (*p.NB < 1 || *p.NB > 5) {     // @0xe65beb
            return true, "num_beams参数应>=1，<=5"             // 27B@0x110c7d7
        }
        return false, ""
    }
    return false, ""                                          // 未知模型→全部跳过直通 @0xe65e7c
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 模型三分派 | "gpt" 3B memequal @0xe65a0c-0xe65a27→动态分支 0xe65c26；"360GPT" 6B @0xe65a40 + Index("360gpt") @0xe65a78→0xe65a8b；其余→0xe65e7c 直通 |
| gpt 动态 max_tokens 表 | 栈 hmap duffzero 0x474362(256B) @0xe65c4b + fastrand @0xe65c60；键值对 @0xe65c69-0xe65cf2；mapaccess1_faststr @0xe65d15 |
| gpt 分支范围 | max_tokens (0,limit] @0xe65d2d-0xe65d35；temp [0,2.0] @0xe65d8a-0xe65d98；top_p (0,1.0] @0xe65dd0-0xe65de2；freq/presence [-2.0,2.0] @0xe65e0b-0xe65e60 |
| 360 分支范围 | 0xe65a8b-0xe65c25（七项，见伪源码） |
| float 常量 | [0x1af0e78]=1.0、[0x1af0f20]=2.0、[0x1af0f50]=-2.0 |
| 通过出口 | 0xe65e7c 三寄存器清零（三分支共用） |

## 与 chat 侧 checkParamRange（FUNC-0xe64ce0，B3/B4）分工对照
| | chat checkParamRange | 本函数（Evaluate） |
|---|---|---|
| 返回 | (param*, 越界 bool, reason, err, errCode) 五元组+默认回填 | (bool, string) 二元组 |
| 模型分派 | 仅 360GPT→范围检；其余直通 | gpt→动态表+软限；360GPT→固定范围；其余直通 |
| gpt 动态表 | 无 | 有（4 键 max_tokens 上限） |
| 依赖 adm API | GetModelConfig（SuperParamsDataDetail 默认表） | 无（内置字面量表） |
| function 存在性 | checkFunctionParamExist @0xe65733 | 无 |

## 跨批依赖（显式记录）
- 唯一调用方 checkParamForEvaluate=FUNC-0xe63400（本批）。
- B10 变体信封呼应：Evaluate 核心→闭包 FUNC-0xe5f3e0 200+failed 契约的源头即本函数的 reason 串（违规时经核心原样透传）。

## 未决问题（置信声明）
1. gpt 分支表键 = `p.Model` 精确匹配（mapaccess faststr；非前缀匹配），故实际仅四个完整 gpt 型号命中——model 形参在上游已被核心强制为 "360GPT_S2_V9"（见 FUNC-0xe63400 报告），本函数 gpt 分支在当前 Evaluate 调用链中不可达（置信 A，asm 推断；保留 P10 动态互证）。

## 证据分级
E1 字段表（CompletionsEvaluateParam 20 字段 json tag）；E2 asm 逐坐标；E3 DB 调用边；E5 三方一致 + 与 B3 chat 侧同构对照。
