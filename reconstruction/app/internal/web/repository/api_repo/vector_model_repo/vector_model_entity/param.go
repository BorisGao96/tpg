// Reconstruction of app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity —
// P07-B41 增量追加面（param.go 新文件；既有 types.go 零字节改动——已交付包加文件不加字节
// 纪律）。VectorModelParam — 审校请求体（P07-B41 实施轮独立取证）：
//
//   - goresym Types VA 0x10775a0 域内类型（E5 size=96 kind=Struct）七字段全量直证，
//     json tag 同源；字段偏移与 FUNC-0xd56780 装配序逐槽吻合：AppName@+0（gostr_zhinao
//     0x1b06420 duffcopy 16B @0xd56aea）/Query@+0x10/+0x18/TopK@+0x20（asm 零写入=零值）/
//     TopScore@+0x28（topScore mapaccess1 @0xd56b32）/EmbeddingModel@+0x30/+0x38
//     （modelMap mapaccess1 @0xd56b63）/BusinessId@+0x40/+0x48（IsSafeBool 门
//     "api_global_intervene" 20B @0x11043a8 @0xd56bb5）/Caller@+0x50/+0x58（ApiKeyString
//     截前 6 字符 @0xd56ac0 CMP RBX,0x6）。
//
// §12 注记：本文件不含凭据/内网地址。
package vector_model_entity

// VectorModelParam — 向量模型审校请求体（96B/7 字段，见文件头注逐槽坐标）。
type VectorModelParam struct {
	AppName        string  `json:"app_name"`
	Query          string  `json:"query"`
	TopK           int     `json:"top_k"`
	TopScore       float64 `json:"top_score"`
	EmbeddingModel string  `json:"embedding_model"`
	BusinessId     string  `json:"business_id"`
	Caller         string  `json:"caller"`
}
