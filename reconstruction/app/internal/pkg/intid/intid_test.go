// Behavior tests for the intid key-reader family (B22 batch-1, 3/88).
// 语义依据（P06-B15 五件套 + GitHub 外审整改 P07-B22-R4）：
//
//	analysis/function_reports/FUNC-0xd17720, FUNC-0xd1afa0, FUNC-0xd1b120/analysis.md
//
// 断言语义（E5，asm 证据）：string 单值断言失配 → runtime.panicdottypeE（0x40f940，
// 抛 runtime.Error，不返回）——本测试以 recover 非 nil 断言该行为，并进一步
// 断言 panic 值为 runtime.Error 且消息前缀 interface conversion（v2，外审
// P07-B22-R5 第 2 条：排除意外 panic 假阳性）；
// !exist ‖ eface==nil → 空串（TEST CL/TEST RAX JZ）；string 正常 → 原值返回。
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
