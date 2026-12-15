// MOD-040 波1（S-20261215-003）asm-first 重建；DWARF decl 行：init@9 /
// Open@15（browser.go）。commands = map[string]string ELF 全局 0x22624c8，
// 三键值对 0x10f40ef/0x10ef381、0x10f27e2/0x10ea5db、0x10eef3a/0x10f5cb7
// 逐串亲读（init 插入序 windows→darwin→linux）。Open 0xc3ad60：键查用
// runtime.GOOS 常量（GOOS=linux 编译期折叠为 0x10eef3a "linux"——与错误
// 分支 %s 实参同串同址互证）；平台错误分支为 GOOS=linux 死分支（报错串
// "don't know how to open things on %s platform" 44B 亲读）。形态沿
// github.com/pkg/browser 变体（windows 键值 start，非 cmd /c start）。
package browser

import (
	"fmt"
	"os/exec"
	"runtime"
)

var commands = map[string]string{
	"windows": "start",
	"darwin":  "open",
	"linux":   "xdg-open",
}

// Open — 命中路径 exec.Command(cmd,url).Start() 的 err 直通返回（asm 无
// 中间检查）；未命中（GOOS=linux 恒不达）返回平台错误。
func Open(url string) error {
	cmd, ok := commands[runtime.GOOS]
	if !ok {
		return fmt.Errorf("don't know how to open things on %s platform", runtime.GOOS)
	}
	return exec.Command(cmd, url).Start()
}
