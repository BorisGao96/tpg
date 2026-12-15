package browser

import (
	"os/exec"
	"testing"
)

// commands 表逐串钉扎（ELF 0x22624c8 三键值亲读；init 插入序 windows→
// darwin→linux，map 迭代序不定不断言）。
func TestCommandsTable(t *testing.T) {
	want := map[string]string{"windows": "start", "darwin": "open", "linux": "xdg-open"}
	if len(commands) != len(want) {
		t.Fatalf("commands size = %d want %d", len(commands), len(want))
	}
	for k, v := range want {
		if commands[k] != v {
			t.Fatalf("commands[%q] = %q want %q", k, commands[k], v)
		}
	}
}

// Open 正向（GOOS=linux 命中分支）：返回值 = exec.Command("xdg-open",url).
// Start() 的 err 直通——与本进程直发同命令的 Start 结果一致（不产生平台
// 错误分支；xdg-open 缺席时为 exec 错误，与直发形态一致）。
func TestOpenLinuxFoundPath(t *testing.T) {
	direct := exec.Command("xdg-open", "https://example.invalid/page").Start()
	got := Open("https://example.invalid/page")
	switch {
	case direct == nil && got != nil:
		t.Fatalf("Open err = %v, direct Start = nil", got)
	case direct != nil && got == nil:
		t.Fatalf("Open = nil, direct Start = %v", direct)
	}
	// 平台错误分支为 GOOS=linux 死分支：返回错误不得是 "don't know how"
	// 形态（负向）。
	if got != nil && got.Error() == "don't know how to open things on linux platform" {
		t.Fatal("found-path must not emit the platform error branch")
	}
}
