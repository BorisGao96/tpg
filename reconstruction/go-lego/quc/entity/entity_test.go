package entity

import (
	"encoding/json"
	"testing"
)

// GENERATED type:.eq.quc/entity.UserInfo（0xadf760）再生锚：值相等（15 串
// memequal + 2 int 直比）+ map 键往返 + 17 字段逐项扰动不等。
func TestEqUserInfo(t *testing.T) {
	full := UserInfo{
		Qid: "q1", Username: "u1", Nickname: "n1", LoginEmail: "e1", Mobile: "m1",
		Type: "t1", ImageId: "i1", Src: "s1", LoginTime: "lt", ModifyTime: "mt",
		RefreshCount: "rc", Lm: "lm", UnsafeLogin: 1, LoginField: "lf",
		Keepalive: 2, Ver: "v1", ImageUrl: "iu",
	}
	if full != func() UserInfo {
		c := full
		return c
	}() {
		t.Fatal("copy must be equal")
	}
	mutations := []func(*UserInfo){
		func(v *UserInfo) { v.Qid = "x" },
		func(v *UserInfo) { v.Username = "x" },
		func(v *UserInfo) { v.Nickname = "x" },
		func(v *UserInfo) { v.LoginEmail = "x" },
		func(v *UserInfo) { v.Mobile = "x" },
		func(v *UserInfo) { v.Type = "x" },
		func(v *UserInfo) { v.ImageId = "x" },
		func(v *UserInfo) { v.Src = "x" },
		func(v *UserInfo) { v.LoginTime = "x" },
		func(v *UserInfo) { v.ModifyTime = "x" },
		func(v *UserInfo) { v.RefreshCount = "x" },
		func(v *UserInfo) { v.Lm = "x" },
		func(v *UserInfo) { v.UnsafeLogin = 9 },
		func(v *UserInfo) { v.LoginField = "x" },
		func(v *UserInfo) { v.Keepalive = 9 },
		func(v *UserInfo) { v.Ver = "x" },
		func(v *UserInfo) { v.ImageUrl = "x" },
	}
	for i, mut := range mutations {
		c := full
		mut(&c)
		if full == c {
			t.Fatalf("mutation %d must break equality", i)
		}
	}
	m := map[UserInfo]int{full: 1}
	if m[full] != 1 {
		t.Fatal("map key must hit")
	}
}

// json tag 面（ELF 17 tag 逐串亲读的行为面，camelCase 键序钉扎）。
func TestUserInfoJSONTags(t *testing.T) {
	b, err := json.Marshal(UserInfo{Qid: "q1", Username: "u1", UnsafeLogin: 1})
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	want := `{"qid":"q1","userName":"u1","nickName":"","loginEmail":"","mobile":"","type":"","imageId":"","src":"","loginTime":"","modifyTime":"","refreshCount":"","lm":"","unSafeLogin":1,"loginField":"","keepAlive":0,"ver":"","imageUrl":""}`
	if string(b) != want {
		t.Fatalf("UserInfo JSON mismatch:\n got %s\nwant %s", b, want)
	}
}
