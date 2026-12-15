package md5

import "testing"

// 已知向量（crypto/md5 标准测试向量同源）：Encrypt = 小写十六进制 MD5。
func TestEncryptKnownVectors(t *testing.T) {
	cases := map[string]string{
		"":     "d41d8cd98f00b204e9800998ecf8427e",
		"abc":  "900150983cd24fb0d6963f7d28e17f72",
		"test": "098f6bcd4621d373cade4e832627b4f6",
		"The quick brown fox jumps over the lazy dog": "9e107d9d372bb6826bd81d3542a419d6",
	}
	for in, want := range cases {
		var h Md5
		if got := h.Encrypt(in); got != want {
			t.Fatalf("Encrypt(%q) = %q want %q", in, got, want)
		}
	}
}

// 长度钉扎：32 位小写十六进制（makeslice len*2 + 双 nibble 循环形态）。
func TestEncryptOutputShape(t *testing.T) {
	var h Md5
	got := h.Encrypt("x")
	if len(got) != 32 {
		t.Fatalf("len = %d want 32", len(got))
	}
	for _, c := range got {
		if (c < '0' || c > '9') && (c < 'a' || c > 'f') {
			t.Fatalf("non-lowercase-hex char %q in %q", c, got)
		}
	}
}

// 非ASCII 输入（stringtoslicebyte 字节路径）。
func TestEncryptNonASCII(t *testing.T) {
	var h Md5
	if got, want := h.Encrypt("你好"), "7eca689f0d3389d9dea66ae112e5cfd7"; got != want {
		t.Fatalf("Encrypt(你好) = %q want %q", got, want)
	}
}
