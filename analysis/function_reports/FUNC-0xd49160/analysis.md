# FUNC-0xd49160 — `app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveImageForm`（通用敏感词表单构造·图片）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func buildUniSensitiveImageForm(app string, location string, content string, abilityStage map[string]UniSensitiveAbilityStage, passthrough string) (url.Values, error)`（DWARF 原型：void ...(string app, string location, string content, map[string]...UniSensitiveAbilityStage abilityStage, string passthrough, net/url.Values ~r0, error ~r1)。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:333（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 372（entry 0xd49160，排他端 0xd497e6，body 1670B=0x686；asm 头部标签 body_end(excl)=0xd497e5 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=1696（=0x6a0，pclntab 槽位口径 entry..next entry 0xd49800，含对齐填充 26B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED（1 个调用方，本包）：(*repo).UniSensitiveImage @0xd4af50（包外无入边——小写未导出） |
| 出边 | 直呼 5 个去重目标：encoding/json.Marshal(0x521c60) @0xd491c4 / runtime.makemap_small(0x412de0) @0xd491e0 / runtime.mapassign_faststr(0x417e60) ×7（0xd49204/0xd492cc/0xd4939a/0xd49480/0xd49620/0xd496e0/0xd49740 区段）+ runtime.growslice(0x4556e0) ×7 + runtime.slicebytetostring(0x459800) @0xd49454 + runtime.gcWriteBarrier2(0x473cc0) ×7 + runtime.morestack_noctxt.abi0(0x471de0) @0xd497af；间接 0 条。morestack 回环 0xd497e1→入口。与 buildUniSensitiveForm 同构（差异见语义段） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5；主体与 buildUniSensitiveForm 同构，仅记差异与坐标）
```go
// repo_result.go:333
func buildUniSensitiveImageForm(app string, location string, content string,
        abilityStage map[string]UniSensitiveAbilityStage, passthrough string) (url.Values, error) {
    abilityStageJSON, err := json.Marshal(abilityStage)  // 0xd491c4 CALL json.Marshal(0x521c60)
                                                         // eface 类型字=0xf939a0（map[string]UniSensitiveAbilityStage，E5 直读）
                                                         // 差异①：map 指针直接作类型字，无 convTslice（对照函数用 convTslice 装箱 []string）
    if err != nil {
        return nil, err                                  // Marshal 失败短路 {nil,err}
    }
    qs := make(url.Values)                               // 0xd491e0 CALL makemap_small
    qs["app"] = [app]                                    // key 3B @0x10e9940（同构）
    qs["location"] = [location]                          // key 8B @0x10f545f
    qs["content"] = [content]                            // key 7B @0x10f42e0
    qs["ability_stage"] = [string(abilityStageJSON)]     // 差异②：键名 ability_stage 13B @0x10fb792；0xd49454 CALL slicebytetostring(0x459800)
    qs["l3_labels"] = ["true"]                           // key 9B @0x10f73ee；值 "true" 4B @0x10e9edb
    qs["hit_words"] = ["true"]                           // key 9B @0x10f73f7；与上文同构
    if passthrough != "" {
        qs["passthrough"] = [passthrough]                // key 11B @0x10f9724；非空才追加
    }
    return qs, nil
}
```
- 返回值语义：构造 uni-sensitive 服务图片检查表单——与文本版同构，差异仅两点：①序列化对象为 `map[string]UniSensitiveAbilityStage`（能力阶段映射，非 []string），且 eface 类型字直接用 map 类型描述符 0xf939a0（无 convT 装箱调用）；②表单键名为 `ability_stage`（对照 `ability_list`）。
- DWARF 未解析局部名：qs、abilityStageJSON（[]uint8）、err。
- 帧大小与指令数与文本版几乎一致（1670B/372 条 vs 1670B/373 条——差 1 条即 convTslice 有无），同构成对登记，不设跨函数家族概括。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Marshal + 类型字 | 0xd491c4 CALL 0x521c60；eface 类型字 0xf939a0（@0xd491ba LEA，E5：map[string]UniSensitiveAbilityStage） |
| 建表单 map | 0xd491e0 CALL 0x412de0 |
| 七键写入 | app@0xd491f1/location@0xd492c0/content@0xd4938e/ability_stage@0xd49463(0x10fb792，值经 0xd49454 slicebytetostring)/l3_labels@0xd4952d/hit_words@0xd495e3/passthrough@0xd496a8；每键 mapassign+growslice+写屏障同构成组 |
| 栈扩容检查 | 0xd49160-0xd4916c 前导；0xd497af CALL 0x471de0 + 0xd497e1 JMP 回入口 |

## 并发面（Go 专项）
- 无。无锁/原子/sync、goroutine/channel/defer/panic 构造（372 指令逐查）；qs 为本函数新建 map。

## 未决问题
1. UniSensitiveAbilityStage 结构字段与服务端 ability_stage 契约归 R04 类型映射/接口文档域。

## 证据分级
E1 symtab/段表（5 个去重直呼目标）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED）；E5 ELF 数据直读（七键字面量、ability_stage 键 0x10fb792 13B、map[string]UniSensitiveAbilityStage 类型 0xf939a0、"true" 0x10e9edb）。
