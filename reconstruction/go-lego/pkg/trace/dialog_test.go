package trace

import (
	"sync"
	"testing"
	"time"
)

// AppendResponse 正向（0xa5ca40）：nil 早退 + 追加落 Responses。
func TestDialogAppendResponse(t *testing.T) {
	d := &Dialog{}
	d.AppendResponse(nil)
	if len(d.Responses) != 0 {
		t.Fatal("nil response must not append")
	}
	resp := &Response{HttpCode: 200, BusinessCode: 0}
	d.AppendResponse(resp)
	if len(d.Responses) != 1 || d.Responses[0] != resp {
		t.Fatal("AppendResponse must append")
	}
}

// nil 入参先于锁早退（持锁调用 nil 追加不死锁——与 Trace.Append* 同形态）。
func TestDialogAppendResponseNilBeforeLock(t *testing.T) {
	d := &Dialog{}
	d.mux.Lock()
	done := make(chan struct{}, 1)
	go func() { d.AppendResponse(nil); done <- struct{}{} }()
	select {
	case <-done:
	case <-time.After(2 * time.Second):
		t.Fatal("AppendResponse(nil) blocked on lock: nil-guard must precede Lock")
	}
	d.mux.Unlock()
}

// 并发面：8 goroutine 追加，-race 验证 mux；终态计数钉扎。
func TestDialogAppendResponseConcurrentRace(t *testing.T) {
	d := &Dialog{}
	var wg sync.WaitGroup
	const n = 100
	for g := 0; g < 8; g++ {
		wg.Add(1)
		go func(g int) {
			defer wg.Done()
			for i := 0; i < n; i++ {
				d.AppendResponse(&Response{HttpCode: g})
			}
		}(g)
	}
	wg.Wait()
	if len(d.Responses) != 8*n {
		t.Fatalf("Responses len = %d, want %d", len(d.Responses), 8*n)
	}
}
