// Reconstruction of app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity
// （P07-B41 实施轮：类型面 1 类型，goresym Types 直证——PotApiParam 16B 单 string 字段
// struct（非 defined string type：kind=Struct E5 + goresym 双证），json tag messages）。
//
// §12 注记：本文件不含凭据/内网地址。
package pot_api_entity

// PotApiParam — pot 审校请求体（goresym Types：Messages string `json:"messages"`；
// GetResult 以 prams 入参装配后 Marshal——FUNC-0xd41a00 convTstring 0xd41a8e + 类型
// 0xfcfea0 E5 size=16 kind=Struct）。
type PotApiParam struct {
	Messages string `json:"messages"`
}
