// MOD-040 波3（S-20261215-005）asm-first 重建；quc/entity 包无编译函数
// （261 清单唯一成员 = GENERATED type:.eq.UserInfo 0xadf760——类型面即包面）。
// UserInfo = ELF structType 0x10b0240 直读（0x100 十七字段自然序 + 17 个 json
// tag 逐串亲读：qid/userName/nickName/loginEmail/mobile/type/imageId/src/
// loginTime/modifyTime/refreshCount/lm/unSafeLogin/loginField/keepAlive/ver/
// imageUrl）+ goresym Types 0x10b0240 双源逐字段零偏差。包名 entity =
// goresym Str 前缀（quc/entity 目录 + entity.UserInfo 落名）。
package entity

// UserInfo — ELF structType 0x10b0240 直读（UnsafeLogin/Keepalive = int，
// desc typ kind=2 size=0x8 亲读；其余十五串）。
type UserInfo struct {
	Qid          string `json:"qid"`
	Username     string `json:"userName"`
	Nickname     string `json:"nickName"`
	LoginEmail   string `json:"loginEmail"`
	Mobile       string `json:"mobile"`
	Type         string `json:"type"`
	ImageId      string `json:"imageId"`
	Src          string `json:"src"`
	LoginTime    string `json:"loginTime"`
	ModifyTime   string `json:"modifyTime"`
	RefreshCount string `json:"refreshCount"`
	Lm           string `json:"lm"`
	UnsafeLogin  int    `json:"unSafeLogin"`
	LoginField   string `json:"loginField"`
	Keepalive    int    `json:"keepAlive"`
	Ver          string `json:"ver"`
	ImageUrl     string `json:"imageUrl"`
}
