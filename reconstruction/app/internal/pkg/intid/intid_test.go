// Behavior tests for the intid key-reader family (B22 batch-1 3/88 + B23 batch-1 9/88, 12/88).
// 语义依据（P06-B15 五件套 + GitHub 外审整改 P07-B22-R4/R5）：
//
//	B22 首批：analysis/function_reports/FUNC-0xd17720, FUNC-0xd1afa0, FUNC-0xd1b120/analysis.md
//	B23 首批：FUNC-0xd1ab20, FUNC-0xd17960, FUNC-0xd1abe0, FUNC-0xd1ad60, FUNC-0xd17ec0,
//	FUNC-0xd17de0, FUNC-0xd1a220, FUNC-0xd17a20, FUNC-0xd17c60/analysis.md
//
// 断言语义（E5，asm 证据）：string/bool 单值断言失配 → runtime.panicdottypeE（0x40f940，
// 抛 runtime.Error，不返回）——本测试以 recover 非 nil 断言该行为，并进一步
// 断言 panic 值为 runtime.Error 且消息前缀 interface conversion（v2，外审
// P07-B22-R5 第 2 条：排除意外 panic 假阳性）；
// !exist ‖ eface==nil → 零值（string 空串 / bool false，TEST CL/TEST RAX JZ）；正常 → 原值返回。
// B23 分化覆盖：ApiKeyShortString len=min(len,16) 截断；ParamMessageOuterString 双键路由
// （IsFlagInnerBool 谓词真→"messages"／假或缺→"messages_outer"）；IsFlagInnerBool 缺省
// 路径返回 false（非"缺省 true"例外族，asm @0xd1a283/@0xd1a28b 证据）。
//
// §12 注记：本文件不含任何真实凭据/内网地址；mock 仅覆写 Get，其余接口方法
// 由嵌入接口承接（测试路径不触达）。
//
// 编译验证属 R07/P09（go.sum 未生成+DEP-082 内网模块，既有 BLOCK 口径）。
package intid

import (
	"runtime"
	"testing"

	"strings"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// mockContext 嵌入接口仅覆写 Get；ContextIsNil 对本类型走 reflect 链
// （Kind==Struct、无 "ctx" 指针字段 → false），不触达嵌入接口的任何方法。
type mockContext struct {
	gin_core.Context
	store map[string]any
	exist map[string]bool
}

func (m mockContext) Get(key string) (any, bool) {
	v, ok := m.store[key]
	return v, ok && m.exist[key]
}

func wantPanic(t *testing.T, name string, fn func()) {
	t.Helper()
	defer func() {
		r := recover()
		if r == nil {
			t.Fatalf("%s: expected a type-assertion panic (panicdottypeE), got none", name)
		}
		te, ok := r.(runtime.Error)
		if !ok {
			t.Fatalf("%s: expected a runtime.Error (panicdottypeE), got %T: %v", name, r, r)
		}
		if msg := te.Error(); !strings.HasPrefix(msg, "interface conversion") {
			t.Fatalf("%s: expected an interface-conversion panic, got %q", name, msg)
		}
	}()
	fn()
}

func TestRequestIdString(t *testing.T) {
	if got := RequestIdString(mockContext{store: map[string]any{"request_id": "req-1"},
		exist: map[string]bool{"request_id": true}}); got != "req-1" {
		t.Fatalf("RequestIdString(string) = %q, want %q", got, "req-1")
	}
	if got := RequestIdString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("RequestIdString(!exist) = %q, want empty", got)
	}
	if got := RequestIdString(mockContext{store: map[string]any{"request_id": nil},
		exist: map[string]bool{"request_id": true}}); got != "" {
		t.Fatalf("RequestIdString(nil) = %q, want empty", got)
	}
	wantPanic(t, "RequestIdString(int)", func() {
		_ = RequestIdString(mockContext{store: map[string]any{"request_id": 42},
			exist: map[string]bool{"request_id": true}})
	})
}

func TestApiKeyNameString(t *testing.T) {
	if got := ApiKeyNameString(mockContext{store: map[string]any{"api-key-name": "k1"},
		exist: map[string]bool{"api-key-name": true}}); got != "k1" {
		t.Fatalf("ApiKeyNameString(string) = %q, want %q", got, "k1")
	}
	if got := ApiKeyNameString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ApiKeyNameString(!exist) = %q, want empty", got)
	}
	if got := ApiKeyNameString(mockContext{store: map[string]any{"api-key-name": nil},
		exist: map[string]bool{"api-key-name": true}}); got != "" {
		t.Fatalf("ApiKeyNameString(nil) = %q, want empty", got)
	}
	wantPanic(t, "ApiKeyNameString(int)", func() {
		_ = ApiKeyNameString(mockContext{store: map[string]any{"api-key-name": 42},
			exist: map[string]bool{"api-key-name": true}})
	})
}

func TestModelString(t *testing.T) {
	if got := ModelString(mockContext{store: map[string]any{"model": "gpt-x"},
		exist: map[string]bool{"model": true}}); got != "gpt-x" {
		t.Fatalf("ModelString(string) = %q, want %q", got, "gpt-x")
	}
	if got := ModelString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ModelString(!exist) = %q, want empty", got)
	}
	if got := ModelString(mockContext{store: map[string]any{"model": nil},
		exist: map[string]bool{"model": true}}); got != "" {
		t.Fatalf("ModelString(nil) = %q, want empty", got)
	}
	wantPanic(t, "ModelString(int)", func() {
		_ = ModelString(mockContext{store: map[string]any{"model": 42},
			exist: map[string]bool{"model": true}})
	})
}

func TestApiKeyShortString(t *testing.T) {
	sixteen := "0123456789abcdef" // 恰 16 字符：原样返回
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": sixteen},
		exist: map[string]bool{"api-key": true}}); got != sixteen {
		t.Fatalf("ApiKeyShortString(16 chars) = %q, want unchanged", got)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": "0123456789abcdefghij"},
		exist: map[string]bool{"api-key": true}}); got != sixteen {
		t.Fatalf("ApiKeyShortString(20 chars) = %q, want the 16-char prefix %q", got, sixteen)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": "k1"},
		exist: map[string]bool{"api-key": true}}); got != "k1" {
		t.Fatalf("ApiKeyShortString(2 chars) = %q, want unchanged", got)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ApiKeyShortString(!exist) = %q, want empty", got)
	}
	if got := ApiKeyShortString(mockContext{store: map[string]any{"api-key": nil},
		exist: map[string]bool{"api-key": true}}); got != "" {
		t.Fatalf("ApiKeyShortString(nil) = %q, want empty", got)
	}
	wantPanic(t, "ApiKeyShortString(int)", func() {
		_ = ApiKeyShortString(mockContext{store: map[string]any{"api-key": 42},
			exist: map[string]bool{"api-key": true}})
	})
}

func TestParamMessageOuterString(t *testing.T) {
	// IsFlagInnerBool 真 → 读 "messages"
	if got := ParamMessageOuterString(mockContext{store: map[string]any{
		"is_flag_inner": true, "messages": "inner-msg"},
		exist: map[string]bool{"is_flag_inner": true, "messages": true}}); got != "inner-msg" {
		t.Fatalf("ParamMessageOuterString(flag=true) = %q, want %q", got, "inner-msg")
	}
	// IsFlagInnerBool 假 → 读 "messages_outer"
	if got := ParamMessageOuterString(mockContext{store: map[string]any{
		"is_flag_inner": false, "messages_outer": "outer-msg"},
		exist: map[string]bool{"is_flag_inner": true, "messages_outer": true}}); got != "outer-msg" {
		t.Fatalf("ParamMessageOuterString(flag=false) = %q, want %q", got, "outer-msg")
	}
	// 谓词缺键 → false → 读 "messages_outer"
	if got := ParamMessageOuterString(mockContext{store: map[string]any{
		"messages_outer": "outer-msg"},
		exist: map[string]bool{"messages_outer": true}}); got != "outer-msg" {
		t.Fatalf("ParamMessageOuterString(flag missing) = %q, want %q", got, "outer-msg")
	}
	// 两键均缺 → ""
	if got := ParamMessageOuterString(mockContext{store: map[string]any{},
		exist: map[string]bool{}}); got != "" {
		t.Fatalf("ParamMessageOuterString(no keys) = %q, want empty", got)
	}
	wantPanic(t, "ParamMessageOuterString(int)", func() {
		_ = ParamMessageOuterString(mockContext{store: map[string]any{
			"is_flag_inner": true, "messages": 42},
			exist: map[string]bool{"is_flag_inner": true, "messages": true}})
	})
}

func TestIsFlagInnerBool(t *testing.T) {
	// 缺省路径：!exist/nil → false（零值块 @0xd1a283；非"缺省 true"例外族）
	for name, mc := range map[string]mockContext{
		"missing": {store: map[string]any{}, exist: map[string]bool{}},
		"nil":     {store: map[string]any{"is_flag_inner": nil}, exist: map[string]bool{"is_flag_inner": true}},
	} {
		if got := IsFlagInnerBool(mc); got {
			t.Fatalf("IsFlagInnerBool(%s) = %v, want false", name, got)
		}
	}
	if got := IsFlagInnerBool(mockContext{store: map[string]any{"is_flag_inner": true},
		exist: map[string]bool{"is_flag_inner": true}}); got != true {
		t.Fatalf("IsFlagInnerBool(true) = %v, want true", got)
	}
	if got := IsFlagInnerBool(mockContext{store: map[string]any{"is_flag_inner": false},
		exist: map[string]bool{"is_flag_inner": true}}); got != false {
		t.Fatalf("IsFlagInnerBool(false) = %v, want false", got)
	}
	wantPanic(t, "IsFlagInnerBool(int)", func() {
		_ = IsFlagInnerBool(mockContext{store: map[string]any{"is_flag_inner": 1},
			exist: map[string]bool{"is_flag_inner": true}})
	})
}

func TestHomogeneousReaders(t *testing.T) {
	cases := []struct {
		name string
		key  string
		fn   func(gin_core.Context) string
	}{
		{"ApiKeyString", "api-key", ApiKeyString},
		{"RequestModelString", "request_model", RequestModelString},
		{"AisgApiKeyString", "aisg-api-key", AisgApiKeyString},
		{"ResponseDatasetsInfoString", "datasets", ResponseDatasetsInfoString},
		{"AppString", "app", AppString},
		{"LocationString", "location", LocationString},
	}
	for _, tc := range cases {
		if got := tc.fn(mockContext{store: map[string]any{tc.key: "v-" + tc.key},
			exist: map[string]bool{tc.key: true}}); got != "v-"+tc.key {
			t.Fatalf("%s(string) = %q, want %q", tc.name, got, "v-"+tc.key)
		}
		if got := tc.fn(mockContext{store: map[string]any{}, exist: map[string]bool{}}); got != "" {
			t.Fatalf("%s(!exist) = %q, want empty", tc.name, got)
		}
		if got := tc.fn(mockContext{store: map[string]any{tc.key: nil},
			exist: map[string]bool{tc.key: true}}); got != "" {
			t.Fatalf("%s(nil) = %q, want empty", tc.name, got)
		}
		wantPanic(t, tc.name+"(int)", func() {
			_ = tc.fn(mockContext{store: map[string]any{tc.key: 7},
				exist: map[string]bool{tc.key: true}})
		})
	}
}
