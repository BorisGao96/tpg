# FUNC-0xe18fe0 — `getErrorEventDataFromErrCode`

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getErrorEventDataFromErrCode(errCode int) []byte` |
| 源位 | service_completions.go:3301 |
| 指令数 | 30（entry 0xe18fe0，body_end(excl) 0xe19065，body 133B；槽位 160B） |
| 调用方 | DB 13 直呼 38 调用点：doProcessQuestionNotStreamForEvaluate ×10、doProcessQuestionNotStreamForEval ×8、processModelGenerateNotStream ×6、CompletionsEvaluate/Eval.func1、streamInit ×2、processMainNotStream ×2 等——错误 reply_rst 统一出参 |

## 语义（伪源码 E2）
```go
func getErrorEventDataFromErrCode(errCode int) []byte {
    rst := entity.ReplyResponse{
        Code: errCode,
        Msg:  codeText[errCode],        // app/internal/web/code 包级 map[int]string（mapaccess1_fast64）
    }
    b, _ := json.Marshal(rst)           // convT(ReplyResponse)+Marshal
    return b
}
```
- mapaccess 缺键时 codeText[errCode] 返回零值 ""（mapaccess1 语义）——未知错误码产出 `{"Code":N,"Msg":""}` 形态。

## 证据分级
直接证据：asm 30 条、map_int_string 类型 + codeText 全局符号、Marshal 边。推断：ReplyResponse 字段名 Code/Msg（Ghidra 字段符号，3 qword 结构 = {Code int, Msg string}）。

## 未决问题
codeText 表内容属 app/internal/web/code 包（MOD 表已列），不在本组。
