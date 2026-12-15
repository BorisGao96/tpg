package browser

import (
	"errors"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"testing"
	"time"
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

// TestOpenLinuxFoundPath — 隔离化整改（外审点名：初版测试经 PATH 直发两次
// 真实 xdg-open，宿主机外部副作用）。改造后 Open 走全真实路径（commands
// 命中→exec.Command→Start）但被执行物 = t.TempDir() 内测试造物脚本（argv
// 记录后 exit 0），宿主程序零执行；参数接线断言 = 造物捕获 argv == [url]。
// 实现面零改动（未加注入缝——生产面保持波1交付字节）。
func TestOpenLinuxFoundPath(t *testing.T) {
	dir := t.TempDir()
	argsFile := filepath.Join(dir, "args")
	script := "#!/bin/sh\nfor a in \"$@\"; do printf '%s\\n' \"$a\" >> '" + argsFile + "'; done\nexit 0\n"
	if err := os.WriteFile(filepath.Join(dir, "xdg-open"), []byte(script), 0o755); err != nil {
		t.Fatalf("fake executable: %v", err)
	}
	t.Setenv("PATH", dir)
	if err := Open("https://example.invalid/page"); err != nil {
		t.Fatalf("Open = %v, want nil (fake xdg-open on PATH)", err)
	}
	// Start 返回后子进程异步执行——有界等待造物落盘（等效果非时序断言，
	// 上限 10s 远大于脚本执行延迟）。
	deadline := time.Now().Add(10 * time.Second)
	var raw []byte
	for {
		raw, _ = os.ReadFile(argsFile)
		if strings.TrimSpace(string(raw)) == "https://example.invalid/page" {
			break
		}
		if time.Now().After(deadline) {
			t.Fatalf("fake xdg-open did not capture argv in time; captured %q", string(raw))
		}
		time.Sleep(10 * time.Millisecond)
	}
	// 平台错误分支负向：GOOS=linux 下 commands 恒命中（键与 GOOS 同常量折叠
	// 0x10eef3a），"don't know how" 分支不可达。
	if _, ok := commands["linux"]; !ok {
		t.Fatal("precondition: linux key must exist")
	}
}

// TestOpenStartErrPassthrough — Start err 直通面（asm 0xc3adda 无中间检查）：
// PATH 无命中时 LookPath 失败经 Start 直通返回，错误身份 = *exec.Error
// 且 Name=="xdg-open"（命令串来自 commands[GOOS] 的行为面钉扎）。
func TestOpenStartErrPassthrough(t *testing.T) {
	t.Setenv("PATH", t.TempDir()) // 无 xdg-open 的空 PATH
	err := Open("https://example.invalid/page")
	var ee *exec.Error
	if !errors.As(err, &ee) || ee.Name != "xdg-open" {
		t.Fatalf("Open = %v, want *exec.Error with Name=xdg-open", err)
	}
}
