// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetSkillCategoryWithRagModeration.func1（LLM 分类 goroutine）
（`app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1`，源位 middle_process_web_search.go:502；entry 0xe99300，指令数 59，body 排他端 0xe9944a，body 330B）

## 身份/边界
funcval{0xe99300, wg, category, m, c, param}（newproc，主函数 0xe98f80 内）；源位 :502；下游 GetSkillCategoryResult 0xe97cc0（rel32 ✓）、func1.2 defer（直呼 0xea11a0 为其 recover 模板? —— 注意：func1 的 DB 直呼边是 0xea11a0 func1.1（共享 recover 模板实例4），而 func1.2（0xe99460，wg.Done 包装）为其 open-coded defer 的延迟目标；两闭包并存）。

## 语义（伪源码 E2/E5）
```go
func() {
    defer func() { if r := recover(); r != nil { zap.S().Error("panic recover. err:", r, string(debug.Stack())) } }()  // func1.1 0xea11a0
    *category = m.GetSkillCategoryResult(c, *param)      // funcval 偏移 X4=param 指针
    // open-coded defer func1.2: wg.Done()（panic.argp 修正包装，21 指令）
}
```

## 证据
E2 59 指令全坐标；E3 DB caller 无直呼（funcval），callee 0xe97cc0×1 + 0xea11a0×1；置信 A。
