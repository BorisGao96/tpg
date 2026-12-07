// P07-B32 交付轮测试面（docs.go 重建件语义测试，同包白盒）。
// 依据 P06-B14 冻结报告 FUNC-0x962940 + B32 ELF 直读增量（Spec 静态字面量 @0x22542c0 十字段
// 解码，含报告未列的 RightDelim="}}"；Description 402B 逐字核对）。
//
// 运行性披露：本包依赖 github.com/swaggo/swag v1.16.3（DEP-057，公开模块，B32 API-shape 亲读
// 核对通过）及其传递图（KyleBanks/depth、go-openapi/spec、golang.org/x/tools 等公开模块）——
// 依赖齐备，可真实测试运行（B31「依赖齐备包真实测试运行」先例口径）。测试不含凭据/内网地址
// （§12）；GetSwagger 为上游 v1.16.3 注册表取回器（swagger.go 直读）。
package docs

import (
	"testing"

	"github.com/swaggo/swag"
)

// TestInitRegistersSwaggerInfo：init 注册语义（FUNC-0x962940 asm 0x96294e-0x962964）——
// InstanceName()=="swagger"（Spec+104 字段直读，getter 内联形态）且 swag 注册表取回同一实例
// （GetSwagger 返回 docs.init 注册的同一 *swag.Spec 指针）。
func TestInitRegistersSwaggerInfo(t *testing.T) {
	if SwaggerInfo.InstanceName() != "swagger" {
		t.Fatalf("InstanceName() = %q, want %q", SwaggerInfo.InstanceName(), "swagger")
	}
	got := swag.GetSwagger(SwaggerInfo.InstanceName()) // 上游 v1.16.3 GetSwagger：RLock 读注册表
	if got == nil {
		t.Fatal(`swag.GetSwagger("swagger") = nil, want the instance docs.init registered`)
	}
	if got != swag.Swagger(SwaggerInfo) {
		t.Fatal("registered instance != SwaggerInfo pointer")
	}
}

// TestSpecLiteralFields：静态字面量 @0x22542c0 逐字段 ELF 直读转录核对（字符串字节级+长度）。
func TestSpecLiteralFields(t *testing.T) {
	cases := [...]struct {
		name string
		got  string
		want string
	}{
		{"Version", SwaggerInfo.Version, "1.0"},
		{"Host", SwaggerInfo.Host, "api.360.cn"},
		{"BasePath", SwaggerInfo.BasePath, "/v1"},
		{"Title", SwaggerInfo.Title, "API 接口文档"},
		{"InfoInstanceName", SwaggerInfo.InfoInstanceName, "swagger"},
		{"LeftDelim", SwaggerInfo.LeftDelim, "{{"},
		{"RightDelim", SwaggerInfo.RightDelim, "}}"},
	}
	for _, c := range cases {
		if c.got != c.want {
			t.Errorf("%s = %q, want %q（ELF 字面量直读）", c.name, c.got, c.want)
		}
	}
	if len(SwaggerInfo.Schemes) != 0 || cap(SwaggerInfo.Schemes) != 0 {
		t.Errorf("Schemes len/cap = %d/%d, want 0/0", len(SwaggerInfo.Schemes), cap(SwaggerInfo.Schemes))
	}
	if len(SwaggerInfo.Description) != 402 {
		t.Errorf("Description len = %d, want 402（ELF 0x113f042 直读）", len(SwaggerInfo.Description))
	}
}
