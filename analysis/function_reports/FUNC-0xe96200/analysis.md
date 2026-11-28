// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# updateParamByWebSearch.func1（open-coded defer 占位清理）
（`app/internal/router/middleware.(*middleware).updateParamByWebSearch.func1`，源位 middle_process_web_search.go:100；entry 0xe96200，指令数 121，body 排他端 0xe96430，body 560B；master 槽位口径见 metadata，两口径并存）

## 身份/边界
funcval{0xe96200, param} 栈分配 [RSP+0x1d0/0x320]，deferBits [RSP+0x4f]；每个返回点内联执行（CALL [funcval] 例 0xe93695）；源位 :100。

## 语义（伪源码 E2/E5）
```go
defer func() {
    if len(param.Messages) > 0 && param.Messages[0].Role == "system" &&
       param.Messages[0].Content type == string {
        param.Messages[0].Content = strings.Replace(content, "{{#context#}}", "", -1)   // convTstring 回写
    }
    if n := len(param.Messages); n > 0 && param.Messages[n-1].Role == "user" &&
       Content type == string {
        param.Messages[n-1].Content = strings.Replace(content, "{{#context#}}", "", -1)
    }
}
```

## 语义要点
- 任何退出路径（成功注入/任何早退）保证 "{{#context#}}" 不残留在首 system/末 user 消息；成功路 Replace 为空操作（占位已被 searchRst 替换）。
- Content 为 []interface{}（多模态段）时不处理（仅 string 分支，eface type 判定 0x778cdb8+string itab）。

## 证据
E2 121 指令全坐标（panicIndex 边界守卫两处）；E3 DB 直呼边 caller=0xe93500 ✓（open-coded defer 记边）。置信 A。
