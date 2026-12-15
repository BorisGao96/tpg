// MOD-040 波1（S-20261215-003）asm-first 重建；DWARF decl 行：NewHook@25 /
// WithSignals@33（decl_file 空——独立编译体在册，文件名未回收，如实披露）/
// Close@41（shutdown.go）。Hook 接口 = itab *hook→Hook 0x1afb4f0
// fun[0]=Close(0xea9660)/fun[1]=WithSignals(0xea9580) 字典序双槽。
// hook.done = chan os.Signal（makechan 0xf3e980 size1 缓冲）。
package shutdown

import (
	"os"
	"os/signal"
	"syscall"
)

// Hook — 接口面（Close 变参 func()；WithSignals 变参 syscall.Signal 回链）。
type Hook interface {
	Close(callbacks ...func())
	WithSignals(signals ...syscall.Signal) Hook
}

type hook struct {
	done chan os.Signal
}

// NewHook — 0xea9480 逐段：makechan(size=1) → newobject(hook) → 栈数组
// [2,15]=SIGINT/SIGTERM 循环逐个 signal.Notify（两次独立调用非单次变参）。
func NewHook() Hook {
	h := &hook{done: make(chan os.Signal, 1)}
	for _, sig := range []syscall.Signal{syscall.SIGINT, syscall.SIGTERM} {
		signal.Notify(h.done, sig)
	}
	return h
}

// WithSignals — 0xea9580：变参切片循环逐个 Notify；回链同一 *hook。
func (h *hook) WithSignals(signals ...syscall.Signal) Hook {
	for _, sig := range signals {
		signal.Notify(h.done, sig)
	}
	return h
}

// Close — 0xea9660：chanrecv1（收值弃置=等首个信号）→ signal.Stop →
// 回调循环 funcval 间呼。
func (h *hook) Close(callbacks ...func()) {
	<-h.done
	signal.Stop(h.done)
	for _, cb := range callbacks {
		cb()
	}
}
