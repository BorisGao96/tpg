// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# GetSkillCategoryWithRagModeration.func1.2（deferred wg.Done 包装）
（`app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1.2`，源位 middle_process_web_search.go:508；entry 0xe99460，指令数 21，body 排他端 0xe994a3，body 67B）

## 身份/边界
源位 :508；21 指令（本组最小）；caller：func1 的 open-coded defer 跳转（非 CALL 入边亦无 funcval——纯 defer 目标）。

## 语义（asm 全文 21 指令）
```go
// 编译器生成的 deferred func 字面量包装：
func() {
    if gp._panic != nil && gp._panic.argp == &frame { gp._panic.argp = &callerFrame }   // 0xe9947? 两分支
    wg.Done()   // sync.(*WaitGroup).Done，wg 取自 RDX+8（funcval 槽1）
}
```
非 recover 日志模板（与 7×288B 实例不同族）；无业务逻辑。

## 证据
E2 21 指令全坐标；E3 DB caller 0xe99300×1 ✓；置信 A。
