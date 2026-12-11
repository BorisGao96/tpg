// Reconstruction of app/internal/web/repository/api_repo/location_info_repo/location_info_entity
// （P07-B41 实施轮：类型面 2 类型，goresym Types 全量直证——字段序/json tag 同源；B36/B37
// 实体先例，独立文件落档）。
//
// §12 注记：本文件不含凭据/内网地址。
package location_info_entity

// LocationInfoData — 归属地数据（goresym Types：Country/City/Province 三 string，tag 同源直证）。
type LocationInfoData struct {
	Country  string `json:"country"`
	City     string `json:"city"`
	Province string `json:"province"`
}

// LocationResultResponse — IP 归属地响应（goresym Types：Errno/Ip/Data；GetResult 消费面
// Data.Province+Data.City 拼接，FUNC-0xe43a00 @0xe4406e concatstring2）。
type LocationResultResponse struct {
	Errno int              `json:"errno"`
	Ip    string           `json:"ip"`
	Data  LocationInfoData `json:"data"`
}
