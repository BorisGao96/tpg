// analysis.md — P06-B11 组 B 语义分析（人工分析，非工具输出）
# FUNC-0xe7bae0 — `middleware.checkParamRangeForImagesSimpleDraw`（SimpleDraw 端点字段范围校验助手）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF 原型) | `func checkParamRangeForImagesSimpleDraw(applyType string, initText *string, initImage *string, srcS3 *string) (bool, string)`——包级函数；**applyType 为值串**（ptr/len 两栈槽，与 SR/Infer 的 *string 不同——ImagesSimpleDrawParam.ApplyType 为值 string@0x28，B9 解码互证）；实参栈上展开传入 |
| 源位 | middle_param_validate.go:3126（DWARF） |
| 指令数 | 137（entry 0xe7bae0，end_excl 0xe7bd7a=末条指令 0xe7bd75 `JMP` 5B，body 666B；master pclntab 槽位 672B=含 6B 填充，两口径并存） |
| 调用方 | `(*middleware).checkParamForImagesSimpleDraw`（FUNC-0xe79700，**本批 B 组**）唯一直接调用 @0xe79f33（DB CALL_DIRECT/DIRECT 1 条；asm e8 a81b00 rel32 自证 0xe79f38+0x1ba8=0xe7bae0 ✓） |
| 返回语义 | AL=true=越界/非法；RBX:RCX=reason 串（SimpleDraw 核心失败块 @0xe7a32e 存 RBX/RCX→(400,1001,reason)） |

## 语义（伪源码重建；asm 逐坐标 + DB 边一致 E5）
```go
func checkParamRangeForImagesSimpleDraw(applyType string, initText *string, initImage *string, srcS3 *string) (bool, string) {
    m := map[string]bool{"image": true, "text": true}      // 0xe7bafd-0xe7bb8a；键 "image"(5B@0x10eee77)/"text"(4B@0x10ea55f)
    if _, ok := m[applyType]; !ok {                         // 0xe7bba9（键=值串直接查）
        return true, "非法参数apply_type"                    // 0xe7bd56：EAX=1；RBX=0x1105d30；ECX=0x16(22B)
    }
    if applyType == "text" {                                // 0xe7bbb6 len==4 + 0xe7bbca dword==0x74786574("text")
        if initText == nil || len(*initText) == 0 || utf8.RuneCountInString(*initText) > 50 {
            // 0xe7bbd2 解引用；0xe7bbe0 TEST len==0→CL=1 败；0xe7bbef countrunes(0x468f20)；0xe7bbf4 CMP RAX,0x32(50) SETG CL
            return true, "init_text中每个字符串长度应>0，<=50"  // 0xe7bbff：EAX=1；RBX=0x1125248；ECX=0x2d(45B)
        }
    }
    if applyType == "image" {                               // 0xe7bc19 len==5 + dword==0x67616d69("imag")+byte[4]=='e'
        if initImage != nil && len(*initImage) == 0 {       // 0xe7bc3a CMP [RDX+8],0 JNZ 过——仅非空指针查长度
            return true, "init_image中每个字符串长度应>0"      // 0xe7bc49：EAX=1；RBX=0x111e28d；ECX=0x27(39B)
        }
    }
    if srcS3 != nil {                                       // 0xe7bc63 CMP 栈槽+0x78
        m := map[string]bool{"aimember": true, "zhitu": true}
        if _, ok := m[*srcS3]; !ok {                         // 0xe7bd24
            return true, "非法参数src_s3"                    // 0xe7bd3c：EAX=1；RBX=0x1100a59；ECX=0x12(18B)
        }
    }
    return false, ""                                        // 0xe7bd2d XOR EAX/EBX/ECX
}
```
- apply_type 分支为互斥二选一（text 走 init_text 检查、image 走 init_image 检查，其余值已被首段白名单拒绝）。
- init_text 检查点：nil/空串/rune 数>50 三态同败（CL 置 1 汇合 @0xe7bbfb）。
- init_image 仅查「非空指针且长度为 0」→败；nil 指针通过（可选字段语义，与 binding 无 required 一致）。
- morestack 存根 @0xe7bd70。

## 字段校验矩阵（失败 httpCode/errCode 由调用方核心统一 400/1001）
| # | 字段 | 规则 | 坐标 | 失败 (bool, reason VA+len) |
|---|---|---|---|---|
| 1 | apply_type string | ∈{"image","text"}（必查——值串无 nil 态） | 键@0x10eee77/@0x10ea55f；access@0xe7bba9 | (true, 0x1105d30 22B) |
| 2 | init_text *string | apply_type=="text" 时：非 nil、非空、rune 数 ≤50 | 比较 @0xe7bbb6-0xe7bbca；countrunes @0xe7bbef；上界 50 @0xe7bbf4 | (true, 0x1125248 45B) |
| 3 | init_image *string | apply_type=="image" 时：若非 nil 则长度 >0（nil 通过） | len 比较 @0xe7bc42 | (true, 0x111e28d 39B) |
| 4 | src_s3 *string | 非空时 ∈{"aimember","zhitu"} | access@0xe7bd24 | (true, 0x1100a59 18B) |

## 与 binding tag 层互证（E1）
ImagesSimpleDrawParam（型 0x1090a40，本批 E1 解码）：ApplyType string `binding:"required" enums:"image,文本"`——**tag 枚举第二值为「文本」而运行时白名单为 "text"**（两处不一致为 asm 实读事实；「文本」值在运行时会被本助手拒绝——按 asm 判定落档，不改写）。InitText *string `minLength:"1" maxLength:"50"` 与运行时 [1,50] rune 上界一致（A）；InitImage *string `json:"init_image"`（无 required）与 nil-通过语义一致（A）；SrcS3 `enums:"aimember,zhitu"` 一致（A）。

## 与 A 组 RangeForEvaluate/RangeForImages 同构性
同模式族（见 SR 助手节）；本助手独有 apply_type 值串键查+条件子检查结构。A 组对比留待（不阻塞）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| apply_type 白名单 | 键 @0x10eee77/@0x10ea55f；assign @0xe7bb65/@0xe7bb85；access @0xe7bba9；miss JZ 0xe7bd56 @0xe7bbae |
| text 分支 | len==4 @0xe7bbb6；dword "text" @0xe7bbca；initText nil/空 @0xe7bbd2-0xe7bbea；countrunes @0xe7bbef；>50 @0xe7bbf4 |
| image 分支 | len==5 @0xe7bc19；"imag"+'e' @0xe7bc2c/@0xe7bc34；init_image len==0 @0xe7bc42 |
| src_s3 白名单 | assign @0xe7bce1/@0xe7bd01；access @0xe7bd24；miss JZ 0xe7bd3c @0xe7bd29 |
| 成功/失败返回 | 成功 @0xe7bd2d；失败 @0xe7bd56/@0xe7bc19块0xe7bbff/@0xe7bc49/@0xe7bd3c |
| morestack | @0xe7bd70 |

## 未决问题（置信声明）
1. tag 枚举 "文本" vs 运行时 "text" 的不一致已按 asm 如实落档（置信 A）；上游是否有旧客户端用「文本」值→行为差异留 P08/P10 行为对照。
2. 四实参与 ImagesSimpleDrawParam 字段对应（ApplyType@0x28 值串/InitText@0x20/InitImage@0x10/SrcS3@0x48）与 B9 解码偏移一致（A——调用方 duffcopy 展开序与结构体序一致推定，B）。

## 证据分级
E2 asm 逐坐标（137 指令全读）；E3 DB 边（出 12 直呼 1:1；入 1 条 0xe79700@0xe79f33 本批互证）；E5 asm+DB+E1 类型元数据三方一致。
