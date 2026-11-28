// analysis.md — P06-B12 组 D 语义分析（人工分析，非工具输出）
# getWebSearchResult（搜索结果聚合）
（`app/internal/router/middleware.(*middleware).getWebSearchResult`，源位 middle_process_web_search.go:275；entry 0xe96440，指令数 236，body 排他端 0xe968ca，body 1162B；master 槽位口径见 metadata，两口径并存）

## 身份/边界
签名 (m, c, query string, searchKeywords []string, rstLen int) string（DWARF 原型）；caller updateParamByWebSearch @0xe94096（rel32 ✓）；下游 m.searchApi 接口 fun[0]（[m+0x88]=itab/[m+0x90]=data，方法 itab+0x18）→ ([]search_result_entity.SearchResultRst, error, int)。

## 语义（伪源码 E2/E5）
```go
func (m *middleware) getWebSearchResult(c core.Context, query string, keywords []string, rstLen int) string {
    result, err, _ := m.searchApi.<Search>(c, query, keywords, rstLen)   // 接口槽0；SearchResultRst{Title?,Content?,...}
    joinRst, resultUrl := []string{}, []string{}
    for _, r := range result {                                           // growslice×2 追加
        joinRst = append(joinRst, <r 片段>)
        resultUrl = append(resultUrl, <r.Url>)
    }
    res := ""
    for i := range joinRst {                                             // rune 级长度截断循环
        if cur >= rstLen && i > 0 { break }                              // local_f8 计数，panicSliceAcap 守卫
        idx := strconv.FormatInt(i, 10)
        entry := "[" + idx + "] " + joinRst[i]                            // concatstring4 + "[" "]"(0x1aedc68/0x1aedc18)
        res += fmt.Sprintf("%q\n", <entry>) + "\n"                      // Sprintf 5B 格式 "\"%s\"\n"
    }
    return res
}
```
（rune 截断：stringtoslicerune→[]rune→slicerunetostring，累计 rune 数对 rstLen。）

## 证据
E2 236 指令全坐标；E3 DB：caller 0xe93500×1，接口调用 indirect×1（slot0 自证 [itab+0x18]）；searchApi 字段名 DWARF（Ghidra self->searchApi）。置信 A（searchApi 接口类型名→E1 跟进）。
