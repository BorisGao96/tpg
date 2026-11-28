# FUNC-0xe16060 — `(*service).getModelRedirect`（服务侧模型重定向）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*service) getModelRedirect(c core.Context, model string) (string, error, int)` |
| 源位 | service_completions.go:2930 |
| 指令数 | 153（entry 0xe16060，body_end(excl) 0xe16365，body 773B；槽位 800B） |
| 调用方 | DB 6 直呼：getModelParam ×2、CompletionsEvaluate.func1、CompletionsEval.func1、processSensitiveInput、doProcessQuestionNotStreamForEvaluate、doProcessQuestionNotStreamForEval（MOD-033 包内） |

## 语义（伪源码 E2）
```go
func (s *service) getModelRedirect(c core.Context, model string) (string, error, int) {
    auth := c.Header().Get("Authorization")                    // fun 槽：Header（Context fun 表；Get=textproto.MIMEHeader.Get）
    if strings.HasPrefix(auth, "Bearer ") { auth = auth[7:] }  // memequal 7B+panicSliceB
    keyInfo, err, errCode := s.admManageApi.GetKeyInfo(c, auth)  // admManageApi itab（Ghidra 方法名 GetKeyInfo；与 MOD-011 fun[0]=GetKeyInfo 同名方法族）
    if err != nil { return model, err, errCode }                // 原模型透传错误
    if keyInfo.<映射 map[string]string> != nil {
        for k, v := range keyInfo.映射 {
            if len(k) == len(model) && k == model { model = v; break }   // memequal 精确匹配
        }
    }
    return model, nil, 0
}
```

## 同名撞车区分（B12-B middleware 版）
| | 本函数（service，0xe16060） | middleware.(*middleware).getModelRedirect（MOD-011） |
|---|---|---|
| 地址 | 0xe16060 | middleware 包（p05 行表 335247 行实例；B12-B 批次报告） |
| 接收者 | *chat_service.service | *middleware.middleware |
| 错误处理 | GetKeyInfo err→返回原 model+err+errCode（透传继续） | middleware 侧（见 B12-B 报告口径） |
| 调用方 | MOD-033 getModelParam/Evaluate 族 | 中间件链 ModelRedirect 槽位 |
身份铁律：binary_id+entry_address 唯一（AGENTS §4.2）；两函数不同地址不同接收者，互不引用。

## 证据分级
直接证据：asm 153 条、"Authorization"(13)/"Bearer "(7) 常量、map 迭代+len+memequal 匹配序。推断：KeyInfo 映射字段名（KeyInfoResponse.Data 内 map[string]string，Ghidra 字段符号未落盘 offset 表）。

## 未决问题
无阻塞。
