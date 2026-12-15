package env

import (
	"os"
	"os/exec"
	"strings"
	"testing"
)

// init.0 正向（子进程隔离重放：QIHOO_IDC 注入后跑输出 Active()）。
// 变换链 = ToLower(TrimSpace(Getenv))；"dev" 命中落 dev 静态面（与
// newobject 面值等价——指针身份不可观测，如实披露）。
func TestInitFaceSubprocess(t *testing.T) {
	if os.Getenv("M040_ENV_REPLAY") != "1" {
		return
	}
	os.Stdout.WriteString("M040ENV:" + Active() + "\n")
}

func runReplay(t *testing.T, envVal string) string {
	t.Helper()
	cmd := exec.Command(os.Args[0], "-test.run", "^TestInitFaceSubprocess$")
	cmd.Env = append(os.Environ(), "M040_ENV_REPLAY=1", "QIHOO_IDC="+envVal)
	out, err := cmd.Output()
	if err != nil {
		t.Fatalf("replay: %v", err)
	}
	for _, line := range strings.Split(string(out), "\n") {
		if strings.HasPrefix(line, "M040ENV:") {
			return strings.TrimPrefix(line, "M040ENV:")
		}
	}
	t.Fatalf("replay output missing marker: %q", string(out))
	return ""
}

func TestInitQIHOOIDCTransform(t *testing.T) {
	for _, c := range []struct{ in, want string }{
		{"dev", "dev"},
		{"  DEV  ", "dev"},
		{"Prod", "prod"},
		{"", ""},
		{"test-1", "test-1"},
	} {
		if got := runReplay(t, c.in); got != c.want {
			t.Fatalf("QIHOO_IDC=%q: Active() = %q want %q", c.in, got, c.want)
		}
	}
}

// 方法面直测：构造 environment 值等价断言（IsDev/IsPro/Value 0xade380../
// 0xade3c0 形态）。
func TestEnvironmentMethods(t *testing.T) {
	d := &environment{value: "dev"}
	p := &environment{value: "prod"}
	if !d.IsDev() || d.IsPro() {
		t.Fatal("dev face wrong")
	}
	if p.IsDev() || !p.IsPro() {
		t.Fatal("prod face wrong")
	}
	if d.Value() != "dev" || p.Value() != "prod" {
		t.Fatal("Value face wrong")
	}
}

// 接口装配面：init 后 active 非nil（实现 Environment itab 面）且值 =
// init 时 QIHOO_IDC（本测试进程未注入 → 空串面）。
func TestActiveInterfaceFace(t *testing.T) {
	if active == nil {
		t.Fatal("init must have assigned active")
	}
	want := strings.ToLower(strings.TrimSpace(os.Getenv("QIHOO_IDC")))
	if active.Value() != want {
		t.Fatalf("active.Value() = %q want %q (init-time QIHOO_IDC)", active.Value(), want)
	}
}

// 包级访问器 + 桩注入面契约（frozen app 测试面依赖）。
func TestPackageAccessorsAndOverrides(t *testing.T) {
	if Active() != Value() {
		t.Fatal("Active must alias Value absent override")
	}
	if IsTest() != IsDev() {
		t.Fatal("IsTest must alias IsDev absent override")
	}
	oldA, oldT := ActiveOverride, IsTestOverride
	t.Cleanup(func() { ActiveOverride, IsTestOverride = oldA, oldT })
	ActiveOverride = "idc-x"
	IsTestOverride = true
	if Active() != "idc-x" {
		t.Fatalf("ActiveOverride ineffective: %q", Active())
	}
	if !IsTest() {
		t.Fatal("IsTestOverride ineffective")
	}
}
