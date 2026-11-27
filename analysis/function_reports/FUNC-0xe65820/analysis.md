// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::checkFunctionParamExist
// function_id: FUNC-0xe65820
# FUNC-0xe65820 — `middleware.checkFunctionParamExist`（tool_choice 函数存在性校验）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func checkFunctionParamExist(params chat_service.CompletionsParam) bool`（值传参——调用方 checkParamRange @0xe65733 传入） |
| 源位 | middle_param_validate.go:801（DWARF） |
| 指令数 | 98（entry 0xe65820，body_end(excl) 0xe659d0，body 432B；master pclntab 槽位 448B=entry..next entry 含对齐填充，两口径并存） |
| 调用方 | checkParamRange（FUNC-0xe64ce0 @0xe65733；P06-B4/B4-R1 已记录调用契约与 JZ 方向——本批为该调用目标落地） |

## 语义（伪源码重建；反编译可用，三方一致 E5；与 B4-R1 修正方向严格一致）
```go
func checkFunctionParamExist(params chat_service.CompletionsParam) bool {
    toolStu := &ToolStruct{}                        // newobject 0xe65841；middleware 本地 ToolStruct 型
    if tc, ok := params.ToolChoice.(map[string]any); ok {
        b, _ := json.Marshal(tc)                       // 0xe65889
        if json.Valid(b) {                             // 0xe658a0
            json.Unmarshal(b, toolStu)                 // 0xe658c4（ToolChoice map → ToolStruct{Type string; Function *{Name string;…}}）
            if toolStu.Type == "function" {            // len==8 + 常量 0x6e6f6974636e7566 @0xe65980 memequal
                for _, t := range params.Tools {
                    if t.Type == "function" && t.Function.Name == toolStu.Function.Name {
                        return true                     // 找到 → 校验通过
                    }
                }
                return false                            // 遍历尽未找到 → false（调用方据此进错误返回）
            }
        }
    }
    return true                                         // ToolChoice 非 function 型 map → 直通（0xe659xx 尾）
}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ToolStruct 分配 | 0xe65841 newobject（middleware.ToolStruct：Type string + Function *{Name…}，Ghidra DWARF 名） |
| Marshal/Valid/Unmarshal | 0xe65889 / 0xe658a0 / 0xe658c4 |
| function 常量 | 0xe65980 memequal；len==8 判 + 0x6e6f6974636e7566 |
| 遍历 | params.Tools 步进循环；t.Function.Name vs toolStu.Function.Name memequal → true |
| false 出口 | 遍历尽未命中 → false（B4-R1 修正：调用方 0xe6573a JZ 0xe6578a 即 false 进错误返回） |
| 直通出口 | ToolChoice 非 map[string]any 或 JSON 无效或 Type≠function → true（尾部） |

## 未决问题（置信声明）
1. middleware.ToolStruct（本地型）与 openai_model_entity.ToolStruct（params.Tools 元素型）为两个不同类型（Ghidra DWARF 名区分，置信 A）；字段形状一致（Type + Function.Name）。
2. json.Valid 先行校验失败同样直通 true（置信 A，伪代码短路链）。

## 证据分级
E1/E2/E3/E5 同批惯例。
