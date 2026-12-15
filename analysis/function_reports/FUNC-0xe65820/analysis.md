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

## 裁决：toolChoiceStruct 值/指针形态（S-20261214-011 裁决轮翻值形）

未决问题 1 的"字段形状一致"笼统记法在 B44 收口波（S-20261214-010）被指不够：交付面 Function 为指针形，原始 .eq.ToolStruct·1（160B）比较 32B 值形嵌套。本轮按 ELF 类型元数据 + 真实使用点三源裁决（A 案）：

1. **类型元数据**：ELF structType desc 0xfe7300 直读 = `middleware.ToolStruct` 32B {Type string `json:"type"` @+0x0；Function `json:"function"` @+0x10，字段类型 0xfb60e0 kind=25（struct）= 匿名 `struct { Name string "json:\"name\"" }` 16B 值形嵌套}。字段类型 kind=25 而非 22（ptr），元数据层面即为值形。
2. **使用点**：checkFunctionParamExist 0xe6583a `LEA RAX,[0xfe7300]` + 0xe65841 `CALL runtime.newobject`——函数实例化的正是该 32B 值形 descriptor（类型等式语义核验，非"匹配结果相同"推定）。
3. **asm 指令级交叉证**：比较循环对 toolStu 侧 `[RDX+0x18]`（0xe65961 len）/`[RDX+0x10]`（0xe65978 ptr）直读嵌套 Name 串头，无 Function 指针解引用——值形布权记录；Tools 侧仍经 `R9=[RSP+0x70]` 指针解引用取 FunctionStruct.Name（openai_model_entity.ToolStruct 48B/5 字段/Function *FunctionStruct，与 0xfe7300 确为两个不同源类型，未决问题 1 的类型区分结论维持）。

**裁决落地（业主定夺后整改轮）**：交付面 middleware_handlers.go toolChoiceStruct.Function 翻值形（ART-P07-0225 v5），`toolStu.Function != nil` 守卫随形态消失；Tools 侧 `t.Function != nil` 守卫保持交付面原样（该守卫属 w50 冻结外审行为面；披露：原始 asm 对 t.Function 无 nil 检查直接解引用 0xe6595d，原始面 type=function 且 function 缺省的 Tools 元素会 panic——行为面差异随本轮披露不改，P10 行为对账时可复核）。w51 测试重锚（ART-P07-0275 v2）：TestTypeEqToolChoiceLayout 新增 Sizeof=32/Offsetof Function=0x10 钉扎；TestTypeEqToolChoiceFields 改值语义断言——两独立构造同内容值相等、嵌套 Name 改写即不等、零值（缺 function 键）与满值不等、map 键等值往返（原"同名异指针不等/共享指针改写仍等"指针语义用例作废）。防假绿双向实证：harness 内临时翻回指针形——Sizeof=24 vs 钉扎 32 FAIL，记录后按 sha256 字节一致恢复。ToolStruct·1 等式包装汇编分析成果（0xea2a20 160B 形状裁决）零改动；交付锚翻值形后编译器再生 eq 形状与原始一致（32B 值形，双串 len 直比+memequal），B44 收口波的指针形再生披露闭合。
