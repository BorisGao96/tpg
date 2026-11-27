// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkParamRangeForImages
// function_id: FUNC-0xe67060
# FUNC-0xe67060 — `middleware.checkParamRangeForImages`（Text2Img 参数范围助手）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func checkParamRangeForImages(p entity.ImagesText2ImgParam) (越界 bool, reason string)` —— 包级函数（非 method，无 receiver）；形参 = `ImagesText2ImgParam`（0xc8=200B，15 字段）按 Go regabi 展开传递：字段偏移 == 调用方栈参槽位逐一对齐（Model@+0x00↔[RSP+0x20]、Style@+0x10↔[RSP+0x30]、Prompt@+0x20↔[RSP+0x40]、Width@+0x50↔[RSP+0x70]、Strength@+0x90↔[RSP+0xb0]，10 项互证） |
| 源位 | middle_param_validate.go:1005（DWARF=pclntab 一致） |
| 指令数 | 177（entry 0xe67060，body_end(excl) 0xe6730b，body 683B；master pclntab 槽位 704B=entry..next entry 含对齐填充，两口径并存；asm 头部 body_end 标签 0xe6730a 为含端误导值，弃采） |
| 调用方 | checkParamForImages（FUNC-0xe66200 @0xe66a33 CALL；DB 唯一入边，CALL_DIRECT） |
| 返回约定 | `(EAX=bool, RBX,RCX=reason string)`：EAX=1+reason=违规；EAX=RBX=RCX=0=通过 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func checkParamRangeForImages(p ImagesText2ImgParam) (bool, string) {
    switch p.Style {                                   // 立即数枚举比较（非白名单 map）
    case "papercut":                                   // 8B 0x7475637265706170 @0xe67086
    case "realistic":                                  // 9B @0xe6709b
    case "cartoon":                                    // 7B @0xe670b6
    case "CG":                                         // 2B @0xe670d2
    case "realistic3":                                 // 10B @0xe670df
    default:
        return true, "style参数指定的风格不支持"          // 35B@0x111819a @0xe670fb
    }
    if runtime.countrunes(p.Prompt) > 1000 {           // CALL 0x468f20 @0xe67117；CMP 0x3e8 @0xe67120
        return true, "prompt参数最多1000个字符"          // 31B@0x111234c @0xe672ef
    }
    if runtime.countrunes(p.NegativePrompt) > 1000 {   // @0xe67136；字符数非字节数（中文按 1 计）
        return true, "negative_prompt参数最多1000个字符" // 40B@0x111f777 @0xe672d8
    }
    if p.Width != nil && (*p.Width < 8 || *p.Width > 2048) {      // @0xe6714c DEC/CMP 0x7f8 惯例
        return true, "width参数应>=8，<=2048"            // 26B@0x110b1fd
    }
    if p.Height != nil && (*p.Height < 8 || *p.Height > 2048) {   // @0xe67181
        return true, "height参数应>=8，<=2048"           // 27B@0x110c7f2
    }
    if p.Samples != nil && (*p.Samples < 1 || *p.Samples > 4) {   // @0xe671b2 DEC+CMP3
        return true, "samples参数应>=1，<=4"             // 25B@0x1109cac
    }
    if p.NumInferenceSteps != nil && (*p.Steps < 20 || *p.Steps > 50) { // @0xe671e2 ADD -0x14/CMP 0x1e
        return true, "num_inference_steps参数应>=20，<=50" // 39B@0x111e266
    }
    if p.Seed != nil && *p.Seed <= 0 {                 // @0xe67213 CMP qword[RDX],0 JG
        return true, "seed参数应>0"                     // 15B@0x10fce6a
    }
    if p.GuidanceScale != nil && (*p.GS < 7.5 || *p.GS > 15.0) {  // @0xe67242 常量 [0x1af0f38]=7.5、[0x1af0f40]=15.0
        return true, "guidance_scale参数应>=7.5，<=15"    // 35B@0x11181bd
    }
    if p.Strength != nil && (*p.Strength < 0.0 || *p.Strength > 1.0) { // @0xe67287 XORPS(0.0)/[0x1af0e78]=1.0
        return true, "strength参数应>=0，<=1"            // 26B@0x110b217
    }
    return false, ""                                   // @0xe672c7 三寄存器清零
}
```
- 检查顺序即上列；`nil 指针字段→跳过该项`（可选项缺省直通）。Style 必填缺失（""）不匹配任何枚举→违规。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Style 5 枚举立即数 | 0x7475637265706170@0xe67086；0x697473696c616572+0x63@0xe6709b；0x74726163/0x6f6f/0x6e@0xe670b6；0x4743@0xe670d2；0x697473696c616572+0x3363@0xe670df |
| countrunes ×2 | CALL 0x468f20 @0xe67117/@0xe67136；CMP RAX,0x3e8 @0xe67120/@0xe67140 |
| 指针字段范围惯例 | TEST/解引用/DEC(或 ADD 负)/CMP/无符号 JBE 链：0xe6714c-0xe67167、0xe67181-0xe67199、0xe671b2-0xe671c9、0xe671e2-0xe671fa、0xe67213-0xe67229 |
| float 常量 | [0x1af0f38]=7.5、[0x1af0f40]=15.0（UCOMISD 双向 @0xe6724f-0xe6726e）；[0x1af0e78]=1.0（XORPS 0.0 @0xe67294-0xe672ae） |
| 违规返回 | `MOV EAX,1 + LEA RBX,<str> + MOV ECX,<len>` ×10 处（上表坐标）；通过 0xe672c7-0xe672d2 |
| morestack | 0xe67301 CALL 0x471de0 + JMP 回头 |

## 与 E1 schema 互证（json tag → 核心强制）
| tag 声明 | 核心实测 | 结论 |
|---|---|---|
| Style `enums:"papercut,realistic,cartoon,CG,realistic3"` | 5 值立即数枚举 | **核心强制 ✓ 逐值一致** |
| Prompt `maxLength:"1000"` | countrunes ≤1000 | **核心强制 ✓**（swaggo 注解，validator 不执行；由核心落地） |
| negative_prompt（无 maxLength tag） | countrunes ≤1000 | **核心强制、tag 未声明**（反差项，P08 配置字典应记） |
| Width/Height `minimum:8 maximum:2048` | [8,2048] | ✓ |
| Samples `minimum:1 maximum:4` | [1,4] | ✓ |
| NumInferenceSteps `minimum:20 maximum:50` | [20,50] | ✓ |
| Seed（tag 无范围） | >0 | **核心强制、tag 未声明** |
| GuidanceScale `minimum:7.5 maximum:15` | [7.5,15.0] | ✓ |
| Strength `minimum:0 maximum:1` | [0.0,1.0] | ✓ |

## 骨架对比
单一顺序守卫链，无分支树；与 checkParamRangeForEvaluate（FUNC-0xe659e0）同为「范围助手」形态但本函数无模型分派（Evaluate 版有 gpt/360GPT 分支 + 动态 max_tokens 表；本版枚举+范围直查）。

## 跨批依赖（显式记录，AGENTS §8）
- 唯一调用方 checkParamForImages=FUNC-0xe66200（本批 A 组，0xe66a2a duffcopy 展参后 CALL 0xe66a33）。
- runtime.countrunes=0x468f20（GO_STDLIB）。

## 未决问题（置信声明）
1. 无（语义完整，三方一致）。

## 证据分级
E1 字段表（ImagesText2ImgParam 15 字段 json tag 解码）；E2 asm 逐坐标；E3 DB 调用边（唯一入边自证）；E5 三方一致 + tag 互证。
