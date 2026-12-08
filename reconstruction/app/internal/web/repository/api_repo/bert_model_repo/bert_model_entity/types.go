// Reconstruction of app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity
// — MOD-022 实体面（P07-B37 第四波依赖前置批，零函数）：openai_model_repo 37 业务函数中
// GetEmbeddingResult（FUNC-0xd3aea0）直接触及的嵌入请求/响应实体类型（4 类型），零占位
// 全字段重建。GetImagesGenerationsResult（FUNC-0xd3bba0）返回 json.RawMessage 原样透传，
// 不引用本包（引用面最小集口径——本批交付即全量，包内无其他类型）。
//
// 依据与口径（沿 B36 openai_model_entity 先例）：
//   - 字段表/JSON tag：goresym Types Reconstructed 全量直证（runtime 类型描述符记载，
//     非推断；analysis/disassembly/goresym_app_full.json，类型 VA 见各类型注释）。
//   - 尺寸/偏移独立复核：debug/dwarf 对 original/app（binary_id
//     sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd）DIE 树
//     全字段偏移/类型/尺寸提取（本批实施轮独立工具直读，非转抄报告）：
//     EmbeddingsBertParam 32B{Model@0/Input@16}、OpenaiEmbeddingsResponse 72B{Data@0/
//     Model@24/Object@40/Usage@56}、OpenaiEmbeddingsData 48B{Embedding@0/Index@24/
//     Object@32}、OpenaiEmbeddingsUsage 16B{PromptTokens@0/TotalTokens@8}——与
//     FUNC-0xd3aea0 报告 E 面表逐项一致（本类型面零勘误）；DWARF 不携带 JSON tag，
//     tag 集以 goresym runtime 描述符为准。
//   - 类型标签存疑处：无（goresym 记 int/[]float64/string/interface{} 与 DWARF 8B/24B/
//     16B/16B 布局全部吻合，无 B36 轮 RawMessage/float64 类勘误情形）。
//   - R4X 复核 P2 勘误（注记引用面，类型内容零缺陷）：初版四处 goresym VA 引用
//     （0xff2f80/0x104e2a0/0x1018be0 前身 0x101e8a0/0xff2fa0）系实施轮误记——goresym
//     Types 全表零命中（穷举三查）；正确 VA=0xff5900（Param）/0x1046a60（Response）/
//     0x1018be0（Data）/0xff59a0（Usage），复核轮 debug/dwarf+goresym 双源独立提取证实
//     并经 repo_result.go 自身 asm 注释（newobject 0x1046a60 @0xd3af39/convT 0xff5900
//     @0xd3afa7）互证，已随轮修正 types.go/types_test.go 各四处。
//   - 文件命名：受控重建命名（B36 types.go 同口径），若 P08/P09 给出原文件名则更名迁移，
//     仅动文件名不改语义。
//   - R-state：R06（类型面；唯一消费方 GetEmbeddingResult，见 ../repo_result.go 第五判）。
//
// §12 注记：本文件不含凭据/内网地址。
package bert_model_entity

// EmbeddingsBertParam — 嵌入请求参数（goresym VA 0xff5900/32B）。GetEmbeddingResult
// 请求体 Marshal 目标（json.Marshal(param) @0xd3afb6，FUNC-0xd3aea0 报告 E 面）；Input
// 为 eface（DWARF runtime.eface 16B 直读），JSON tag goresym 直证。
type EmbeddingsBertParam struct {
	Model string      `json:"model"` // +0x00
	Input interface{} `json:"input"` // +0x10
}

// OpenaiEmbeddingsResponse — 嵌入响应（goresym VA 0x1046a60/72B）。GetEmbeddingResult
// Unmarshal 目标与值返回类型（newobject @0xd3af39 → *response 解引用 72B 返回）；
// 四字段偏移 DWARF DIE 直读逐项吻合。
type OpenaiEmbeddingsResponse struct {
	Data   []OpenaiEmbeddingsData `json:"data"`   // +0x00（24B 切片头）
	Model  string                 `json:"model"`  // +0x18
	Object string                 `json:"object"` // +0x28
	Usage  OpenaiEmbeddingsUsage  `json:"usage"`  // +0x38（16B 内嵌值）
}

// OpenaiEmbeddingsData — 嵌入向量元素（goresym VA 0x1018be0/48B）。Response.Data 元素；
// Embedding 为 []float64（DWARF 24B 切片头直读，goresym 同——无 B36 轮 uint/float 勘误情形）。
type OpenaiEmbeddingsData struct {
	Embedding []float64 `json:"embedding"` // +0x00
	Index     int       `json:"index"`     // +0x18
	Object    string    `json:"object"`    // +0x20
}

// OpenaiEmbeddingsUsage — 嵌入用量（goresym VA 0xff59a0/16B）。Response.Usage 值字段
// （16B 内嵌，非指针——与 openai_model_entity 流式 Usage *OpenaiUsage 指针形态不同族，
// DWARF @0x38 直接内嵌 16B 直证）。
type OpenaiEmbeddingsUsage struct {
	PromptTokens int `json:"prompt_tokens"` // +0x00
	TotalTokens  int `json:"total_tokens"`  // +0x08
}
