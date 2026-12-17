package main

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net"
	"net/http"
	"os"
	"os/exec"
	"strings"
	"testing"
	"time"

	"app/internal/pkg/cache"
	"app/internal/pkg/db"
	"app/internal/router"

	"go.uber.org/zap"
	"go.uber.org/zap/zapcore"
	"go.uber.org/zap/zaptest/observer"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/logger"
)

func newObsLogger() (*zap.Logger, *observer.ObservedLogs) {
	core, logs := observer.New(zapcore.InfoLevel)
	return zap.New(core), logs
}

type fakeDBRepo struct {
	calls  []string
	dbwErr error
	dbrErr error
}

func (f *fakeDBRepo) DbrClose() error {
	f.calls = append(f.calls, "dbr")
	return f.dbrErr
}

func (f *fakeDBRepo) DbwClose() error {
	f.calls = append(f.calls, "dbw")
	return f.dbwErr
}

var _ db.Repo = (*fakeDBRepo)(nil)

type fakeCacheRepo struct {
	cache.Repo
	calls []string
	err   error
}

func (f *fakeCacheRepo) Close() error {
	f.calls = append(f.calls, "close")
	return f.err
}

type probeSyncer struct {
	writes int
	syncs  int
}

func (p *probeSyncer) Write(b []byte) (int, error) { p.writes++; return len(b), nil }
func (p *probeSyncer) Sync() error                 { p.syncs++; return nil }

func dialUntilListening(t *testing.T, addr string) {
	t.Helper()
	deadline := time.Now().Add(5 * time.Second)
	for {
		c, err := net.DialTimeout("tcp", addr, 200*time.Millisecond)
		if err == nil {
			c.Close()
			return
		}
		if time.Now().After(deadline) {
			t.Fatalf("server never started listening on %s: %v", addr, err)
		}
		time.Sleep(50 * time.Millisecond)
	}
}

func TestMainAssemblyFace(t *testing.T) {
	var mux gin_core.Mux
	var _ http.Handler = mux

	if got := env.Value(); got != strings.ToLower(strings.TrimSpace(os.Getenv("QIHOO_IDC"))) {
		t.Fatalf("env.Value() = %q, want QIHOO_IDC-derived %q", got, os.Getenv("QIHOO_IDC"))
	}
	if got := fmt.Sprintf("%s[%s]", "tpg_common_service", "dev"); got != "tpg_common_service[dev]" {
		t.Fatalf("domain format face = %q, want tpg_common_service[dev]", got)
	}

	r, w, err := os.Pipe()
	if err != nil {
		t.Fatalf("pipe: %v", err)
	}
	old := os.Stdout
	os.Stdout = w
	log, err := logger.NewJSONLogger(
		logger.WithField("domain", "tpg_common_service[dev]"),
		logger.WithTimeLayout("2006-01-02 15:04:05"),
		logger.WithInfoLevel(),
	)
	os.Stdout = old
	if err != nil {
		t.Fatalf("NewJSONLogger: %v", err)
	}
	log.Info("probe")
	w.Close()
	data, err := io.ReadAll(r)
	r.Close()
	if err != nil {
		t.Fatalf("read captured stdout: %v", err)
	}
	line := strings.TrimSpace(string(data))
	var rec map[string]any
	if err := json.Unmarshal([]byte(line), &rec); err != nil {
		t.Fatalf("log line not json: %v (%q)", err, line)
	}
	if rec["domain"] != "tpg_common_service[dev]" {
		t.Fatalf("domain field = %v, want tpg_common_service[dev]", rec["domain"])
	}
	if rec["level"] != "info" {
		t.Fatalf("level = %v, want info", rec["level"])
	}
	ts, ok := rec["time"].(string)
	if !ok {
		t.Fatalf("time field missing in %q", line)
	}
	if _, err := time.Parse("2006-01-02 15:04:05", ts); err != nil {
		t.Fatalf("time %q not in 2006-01-02 15:04:05 layout: %v", ts, err)
	}
}

func TestFunc1ErrServerClosedSilence(t *testing.T) {
	log, logs := newObsLogger()
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatalf("listen: %v", err)
	}
	addr := ln.Addr().String()
	if err := ln.Close(); err != nil {
		t.Fatalf("close probe listener: %v", err)
	}
	srv := &http.Server{Addr: addr}
	done := make(chan struct{})
	go func() {
		func1(srv, log)
		close(done)
	}()
	dialUntilListening(t, addr)
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	if err := srv.Shutdown(ctx); err != nil {
		t.Fatalf("shutdown: %v", err)
	}
	select {
	case <-done:
	case <-time.After(5 * time.Second):
		t.Fatal("func1 did not return after Shutdown")
	}
	for _, e := range logs.All() {
		t.Fatalf("unexpected log entry on ErrServerClosed path: level=%v msg=%q", e.Level, e.Message)
	}
}

func TestFunc1StartupErrFatal(t *testing.T) {
	addr := os.Getenv("TPG_B53_FUNC1_FATAL_ADDR")
	if os.Getenv("TPG_B53_FUNC1_FATAL") == "1" {
		if addr == "" {
			panic("empty TPG_B53_FUNC1_FATAL_ADDR")
		}
		log, err := logger.NewJSONLogger(logger.WithInfoLevel())
		if err != nil {
			panic(err)
		}
		func1(&http.Server{Addr: addr}, log)
		return
	}
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatalf("reserve addr: %v", err)
	}
	defer ln.Close()
	cmd := exec.Command(os.Args[0], "-test.run=TestFunc1StartupErrFatal$", "-test.timeout=30s")
	cmd.Env = append(os.Environ(), "TPG_B53_FUNC1_FATAL=1", "TPG_B53_FUNC1_FATAL_ADDR="+ln.Addr().String())
	out, err := cmd.CombinedOutput()
	var exitErr *exec.ExitError
	if !errors.As(err, &exitErr) {
		t.Fatalf("child expected Fatal exit, got err=%v output=%s", err, out)
	}
	if code := exitErr.ExitCode(); code != 1 {
		t.Fatalf("child exit code = %d, want 1; output=%s", code, out)
	}
	if !strings.Contains(string(out), "http server startup err") {
		t.Fatalf("child output missing fatal message: %s", out)
	}
}

func TestFunc2ShutdownHook(t *testing.T) {
	log, logs := newObsLogger()
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatalf("listen: %v", err)
	}
	srv := &http.Server{Handler: http.NewServeMux()}
	go func() { _ = srv.Serve(ln) }()
	dialUntilListening(t, ln.Addr().String())
	func2(srv, log)
	entries := logs.All()
	if len(entries) != 1 {
		t.Fatalf("entries = %d, want 1: %+v", len(entries), entries)
	}
	if entries[0].Level != zapcore.InfoLevel || entries[0].Message != "server shutdown success" {
		t.Fatalf("entry level=%v msg=%q, want info 'server shutdown success'", entries[0].Level, entries[0].Message)
	}
	if err := ln.Close(); err != nil {
		t.Logf("listener already closed by Shutdown: %v", err)
	}
}

func TestFunc2ShutdownDeadline(t *testing.T) {
	log, logs := newObsLogger()
	block := make(chan struct{})
	entered := make(chan struct{})
	mux := http.NewServeMux()
	mux.HandleFunc("/hang", func(w http.ResponseWriter, r *http.Request) {
		close(entered)
		<-block
	})
	ln, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Fatalf("listen: %v", err)
	}
	srv := &http.Server{Handler: mux}
	go func() { _ = srv.Serve(ln) }()
	go func() {
		resp, err := http.Get("http://" + ln.Addr().String() + "/hang")
		if err == nil {
			io.Copy(io.Discard, resp.Body)
			resp.Body.Close()
		}
	}()
	select {
	case <-entered:
	case <-time.After(5 * time.Second):
		t.Fatal("handler never entered")
	}
	start := time.Now()
	func2(srv, log)
	elapsed := time.Since(start)
	close(block)
	if elapsed < 8*time.Second {
		t.Fatalf("func2 returned after %v, want >=8s (10s ceiling missing)", elapsed)
	}
	if elapsed > 20*time.Second {
		t.Fatalf("func2 returned after %v, want <=20s", elapsed)
	}
	entries := logs.All()
	if len(entries) != 1 {
		t.Fatalf("entries = %d, want 1: %+v", len(entries), entries)
	}
	if entries[0].Level != zapcore.ErrorLevel || entries[0].Message != "server shutdown err" {
		t.Fatalf("entry level=%v msg=%q, want error 'server shutdown err'", entries[0].Level, entries[0].Message)
	}
	if len(entries[0].Context) != 1 {
		t.Fatalf("error field count = %d, want 1", len(entries[0].Context))
	}
	if entries[0].Context[0].Key != "error" {
		t.Fatalf("field key = %q, want error", entries[0].Context[0].Key)
	}
	fe, ok := entries[0].Context[0].Interface.(error)
	if !ok || !errors.Is(fe, context.DeadlineExceeded) {
		t.Fatalf("field error = %v, want context.DeadlineExceeded", entries[0].Context[0].Interface)
	}
	if err := ln.Close(); err != nil {
		t.Logf("listener already closed by Shutdown: %v", err)
	}
}

func TestFunc3DbNilGuard(t *testing.T) {
	log, logs := newObsLogger()
	func3(&router.Server{}, log)
	if n := len(logs.All()); n != 0 {
		t.Fatalf("nil Db guard produced %d entries, want 0", n)
	}
}

func TestFunc3DbCloseOrderAndMessages(t *testing.T) {
	t.Run("success", func(t *testing.T) {
		log, logs := newObsLogger()
		fake := &fakeDBRepo{}
		func3(&router.Server{Db: fake}, log)
		if strings.Join(fake.calls, ",") != "dbw,dbr" {
			t.Fatalf("call order = %v, want [dbw dbr]", fake.calls)
		}
		entries := logs.All()
		if len(entries) != 2 {
			t.Fatalf("entries = %d, want 2: %+v", len(entries), entries)
		}
		for i, want := range []string{"dbw close success", "dbr close success"} {
			if entries[i].Level != zapcore.InfoLevel || entries[i].Message != want {
				t.Fatalf("entry[%d] level=%v msg=%q, want info %q", i, entries[i].Level, entries[i].Message, want)
			}
		}
	})
	t.Run("dbw err", func(t *testing.T) {
		log, logs := newObsLogger()
		dbwErr := errors.New("dbw broken")
		func3(&router.Server{Db: &fakeDBRepo{dbwErr: dbwErr}}, log)
		entries := logs.All()
		if len(entries) != 2 {
			t.Fatalf("entries = %d, want 2 (no short-circuit after dbw error): %+v", len(entries), entries)
		}
		if entries[0].Level != zapcore.ErrorLevel || entries[0].Message != "dbw close err" {
			t.Fatalf("entry[0] level=%v msg=%q, want error 'dbw close err'", entries[0].Level, entries[0].Message)
		}
		if len(entries[0].Context) != 1 || entries[0].Context[0].Key != "error" {
			t.Fatalf("entry[0] field = %+v, want key=error", entries[0].Context)
		}
		if got, _ := entries[0].Context[0].Interface.(error); got != dbwErr {
			t.Fatalf("entry[0] field error = %v, want dbw broken", got)
		}
		if entries[1].Level != zapcore.InfoLevel || entries[1].Message != "dbr close success" {
			t.Fatalf("entry[1] level=%v msg=%q, want info 'dbr close success'", entries[1].Level, entries[1].Message)
		}
	})
	t.Run("dbr err", func(t *testing.T) {
		log, logs := newObsLogger()
		dbrErr := errors.New("dbr broken")
		func3(&router.Server{Db: &fakeDBRepo{dbrErr: dbrErr}}, log)
		entries := logs.All()
		if len(entries) != 2 {
			t.Fatalf("entries = %d, want 2: %+v", len(entries), entries)
		}
		if entries[0].Level != zapcore.InfoLevel || entries[0].Message != "dbw close success" {
			t.Fatalf("entry[0] level=%v msg=%q, want info 'dbw close success'", entries[0].Level, entries[0].Message)
		}
		if entries[1].Level != zapcore.ErrorLevel || entries[1].Message != "dbr close err" {
			t.Fatalf("entry[1] level=%v msg=%q, want error 'dbr close err'", entries[1].Level, entries[1].Message)
		}
		if got, _ := entries[1].Context[0].Interface.(error); got != dbrErr {
			t.Fatalf("entry[1] field error = %v, want dbr broken", got)
		}
	})
}

func TestFunc4CacheNilGuard(t *testing.T) {
	log, logs := newObsLogger()
	func4(&router.Server{}, log)
	if n := len(logs.All()); n != 0 {
		t.Fatalf("nil Cache guard produced %d entries, want 0", n)
	}
}

func TestFunc4CacheCloseMessages(t *testing.T) {
	t.Run("success", func(t *testing.T) {
		log, logs := newObsLogger()
		fake := &fakeCacheRepo{}
		func4(&router.Server{Cache: fake}, log)
		if strings.Join(fake.calls, ",") != "close" {
			t.Fatalf("calls = %v, want [close]", fake.calls)
		}
		entries := logs.All()
		if len(entries) != 1 {
			t.Fatalf("entries = %d, want 1: %+v", len(entries), entries)
		}
		if entries[0].Level != zapcore.InfoLevel || entries[0].Message != "cache close success" {
			t.Fatalf("entry level=%v msg=%q, want info 'cache close success'", entries[0].Level, entries[0].Message)
		}
	})
	t.Run("err", func(t *testing.T) {
		log, logs := newObsLogger()
		cacheErr := errors.New("cache broken")
		func4(&router.Server{Cache: &fakeCacheRepo{err: cacheErr}}, log)
		entries := logs.All()
		if len(entries) != 1 {
			t.Fatalf("entries = %d, want 1: %+v", len(entries), entries)
		}
		if entries[0].Level != zapcore.ErrorLevel || entries[0].Message != "cache close err" {
			t.Fatalf("entry level=%v msg=%q, want error 'cache close err'", entries[0].Level, entries[0].Message)
		}
		if got, _ := entries[0].Context[0].Interface.(error); got != cacheErr {
			t.Fatalf("field error = %v, want cache broken", got)
		}
	})
}

func TestFunc9SyncDefer(t *testing.T) {
	probe := &probeSyncer{}
	core := zapcore.NewCore(
		zapcore.NewJSONEncoder(zapcore.EncoderConfig{MessageKey: "msg"}),
		probe,
		zapcore.InfoLevel,
	)
	func9(zap.New(core))
	if probe.syncs != 1 {
		t.Fatalf("syncs = %d, want 1", probe.syncs)
	}
}
