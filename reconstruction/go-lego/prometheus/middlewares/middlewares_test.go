package middlewares

import "testing"

// inArray 正向表（0xcf9fe0：len 预比 + memequal）。
func TestInArray(t *testing.T) {
	arr := []string{"/metrics", "/healthz", "/v1/chat/completions"}
	for _, c := range []struct {
		in   string
		want bool
	}{
		{"/metrics", true},
		{"/healthz", true},
		{"/v1/chat/completions", true},
		{"/missing", false},
		{"/metric", false},
		{"", false},
	} {
		if got := inArray(c.in, arr); got != c.want {
			t.Fatalf("inArray(%q) = %v want %v", c.in, got, c.want)
		}
	}
	if inArray("x", nil) {
		t.Fatal("nil array must be false")
	}
	if !inArray("", []string{""}) {
		t.Fatal("empty needle in array must hit")
	}
}

// 导出包装消费面（受控命名披露见源文件）。
func TestInArrayExportedWrapper(t *testing.T) {
	if !InArray("/a", []string{"/a", "/b"}) {
		t.Fatal("InArray wrapper must delegate")
	}
	if InArray("/c", []string{"/a", "/b"}) {
		t.Fatal("InArray wrapper negative")
	}
}
