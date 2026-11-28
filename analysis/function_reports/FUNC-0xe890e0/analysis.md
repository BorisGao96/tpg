// analysis.md — P06-B12 组 C 语义分析（人工分析，非工具输出）
# FUNC-0xe890e0 — `middleware.(*middleware).updateParamByBrowser.func2`（go trampoline）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func2()`（闭包：X0=*func1 闭包，X1=idx int，X2=url string；goroutine 入口） |
| 源位 | middle_process_browser.go:117（DWARF） |
| 指令数 | 25（entry 0xe890e0，body_end(excl) 0xe8912d，body 77B；master 槽位 96B，两口径并存） |
| 调用方 | updateParamByBrowser 的 runtime.newproc（S4 扇出，funcval 间接）；下游 func1 0xe89140（间接 `(*X0->F)(X1,X2)`） |

## 语义
`go func(idx int, url string){ func1(idx, url) }(i, v)` 的编译产物：func2 为 newproc 的 funcval（capture=X0=func1 闭包、X1=idx、X2=url），体内经 panic argp 修正后 `(*X0->F)(X1, X2)` 跳 func1（0xe890e0 CALL 间接 1 条=自证点）。

## 未决问题
无（trampoline 语义完全确定，A）。

## 证据分级
E2 asm/伪代码逐坐标；E3 newproc 扇出边（CALL_COMPUTED 候选）。
