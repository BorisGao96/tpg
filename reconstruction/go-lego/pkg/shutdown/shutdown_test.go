package shutdown

import (
	"os"
	"syscall"
	"testing"
	"time"
)

// NewHook 正向：接口装配 + 默认信号（SIGINT/SIGTERM 栈数组 [2,15] 循环
// Notify 形态）——Close 在未收到信号前阻塞、收到后回调。
func TestNewHookCloseOnSignal(t *testing.T) {
	h := NewHook()
	if h == nil {
		t.Fatal("NewHook must return Hook")
	}
	fired := make(chan struct{})
	var order []int
	done := make(chan struct{})
	go func() {
		h.Close(func() { order = append(order, 1); close(fired) },
			func() { order = append(order, 2); close(done) })
	}()
	select {
	case <-fired:
		t.Fatal("Close must block before signal")
	case <-time.After(50 * time.Millisecond):
	}
	if err := syscall.Kill(os.Getpid(), syscall.SIGINT); err != nil {
		t.Fatalf("kill self: %v", err)
	}
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("Close callbacks did not run after SIGINT")
	}
	if len(order) != 2 || order[0] != 1 || order[1] != 2 {
		t.Fatalf("callback order = %v, want [1 2]", order)
	}
}

// WithSignals 正向：追加 SIGTERM 触发路径（SIGINT 已被 NewHook 注册，
// 换用 WithSignals 单独注册 SIGTERM 的 hook 仍带默认 SIGINT——补发
// SIGTERM 验证追加注册生效）。
func TestWithSignalsAddsRegistration(t *testing.T) {
	h := NewHook().WithSignals(syscall.SIGTERM)
	done := make(chan struct{})
	go func() {
		h.Close(func() { close(done) })
	}()
	time.Sleep(50 * time.Millisecond)
	if err := syscall.Kill(os.Getpid(), syscall.SIGTERM); err != nil {
		t.Fatalf("kill self: %v", err)
	}
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("WithSignals(SIGNAL) registration ineffective")
	}
}

// WithSignals 回链：返回同一 Hook（链式面）。
func TestWithSignalsReturnsSameHook(t *testing.T) {
	h := NewHook()
	h2 := h.WithSignals(syscall.SIGHUP)
	if h != h2 {
		t.Fatal("WithSignals must return the same Hook interface value")
	}
}
