// Reconstruction of app/internal/web/repository/api_repo/datasets_repo/datasets_entity —
// WSR 检索落盘外层信封二型（P07-B44 W12 波2b 增量面，新文件追加，既有文件零字节改动）。
//
// 消费点：FUNC-0xe92200 getRetrievalResult（middle_process_retrieval.go）——
// json.Marshal(SearchResponseOuter) 结果经 c.Set("datasets", …) 落请求上下文；
// SearchResponseRecordsOuter 为 Records 元素（[]Outer growslice 0xe9269e 段直证）。
//
// 型证据：
//   - 字段名/序/类型/偏移 = DWARF 直证（structType 0x171120/88B、0x1a966c/24B；
//     DatasetId@0/DocumentId@16/Content@32/Answer@48/Score@64(f64)/Name@72；
//     Outer.Records@0 []RecordsOuter）；
//   - type:.eq FUNC-0xd25e80（SearchResponseRecordsOuter）佐证类型面存在；
//   - json tag 命名 C（推断）：反射名表存在同名同名 tag 条目（dataset_id/document_id/
//     content/answer/score/name 全员在表）+ 包内 types.go snake_case 全员惯例；
//     结构体 json tag 原字节未逐字段直读（runtime structType name 表未解析），登记留痕。
//
// §12 注记：本文件不含凭据/内网地址。
package datasets_entity

// SearchResponseRecordsOuter — 检索记录落盘外层（DWARF 0x171120/88B；FUNC-0xe92200 append 元素）。
type SearchResponseRecordsOuter struct {
	DatasetId  string  `json:"dataset_id"`  // +0x00
	DocumentId string  `json:"document_id"` // +0x10
	Content    string  `json:"content"`     // +0x20
	Answer     string  `json:"answer"`      // +0x30
	Score      float64 `json:"score"`       // +0x40
	Name       string  `json:"name"`        // +0x48
}

// SearchResponseOuter — 检索落盘信封（DWARF 0x1a966c/24B；FUNC-0xe92200 Marshal 载体）。
type SearchResponseOuter struct {
	Records []SearchResponseRecordsOuter `json:"records"` // +0x00
}
