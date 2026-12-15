package logger

import (
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"strings"
	"testing"
	"time"

	"go.uber.org/zap"
	"go.uber.org/zap/zapcore"
	lumberjack "gopkg.in/natefinch/lumberjack.v2"
)

// swapStd — os.Stdout/Stderr 重定向到临时文件（锁在构造期捕获——须在
// NewJSONLogger 之前换入）。返回断言用文件句柄。
func swapStd(t *testing.T) (*os.File, *os.File) {
	t.Helper()
	out, err := os.CreateTemp(t.TempDir(), "stdout")
	if err != nil {
		t.Fatal(err)
	}
	errf, err := os.CreateTemp(t.TempDir(), "stderr")
	if err != nil {
		t.Fatal(err)
	}
	oldOut, oldErr := os.Stdout, os.Stderr
	os.Stdout, os.Stderr = out, errf
	t.Cleanup(func() {
		os.Stdout, os.Stderr = oldOut, oldErr
		out.Close()
		errf.Close()
	})
	return out, errf
}

// NewJSONLogger 正向（0xade660）：恒 (log, nil)；EncoderConfig 键序行为面
// （msg/level/time）+ 输出分流（stdout=[level,Error)/stderr=[Error,∞)，
// func2/func3 形态）。
func TestNewJSONLoggerSplitsStreams(t *testing.T) {
	out, errf := swapStd(t)
	log, err := NewJSONLogger(WithInfoLevel())
	if err != nil || log == nil {
		t.Fatalf("NewJSONLogger = (%v, %v)", log, err)
	}
	log.Info("hello")
	log.Error("boom")
	out.Sync()
	errf.Sync()
	b, _ := os.ReadFile(out.Name())
	s := string(b)
	if !strings.Contains(s, `"msg":"hello"`) || !strings.Contains(s, `"level":"info"`) {
		t.Fatalf("stdout missing info face: %s", s)
	}
	if strings.Contains(s, "boom") {
		t.Fatal("stdout must not carry Error+ (func2 l<Error)")
	}
	if !regexp.MustCompile(`"time":"\d{4}-\d{2}-\d{2}T`).MatchString(s) {
		t.Fatalf("time key/RFC3339 layout missing: %s", s)
	}
	e, _ := os.ReadFile(errf.Name())
	es := string(e)
	if !strings.Contains(es, `"msg":"boom"`) || !strings.Contains(es, `"level":"error"`) {
		t.Fatalf("stderr missing error face: %s", es)
	}
	if strings.Contains(es, `"msg":"hello"`) {
		t.Fatal("stderr must not carry Info (func3 l>=Error)")
	}
}

// WithDisableConsole → NopCore：stdout/stderr 零输出（0xade973 zerobase+
// nopCore itab 形态）。
func TestWithDisableConsole(t *testing.T) {
	out, errf := swapStd(t)
	log, err := NewJSONLogger(WithInfoLevel(), WithDisableConsole())
	if err != nil {
		t.Fatal(err)
	}
	log.Info("x")
	log.Error("y")
	out.Sync()
	errf.Sync()
	if b, _ := os.ReadFile(out.Name()); len(b) != 0 {
		t.Fatalf("stdout must be empty under disableConsole, got %s", b)
	}
	if b, _ := os.ReadFile(errf.Name()); len(b) != 0 {
		t.Fatalf("stderr must be empty under disableConsole, got %s", b)
	}
}

// WithFileRotationPConfig 正向：目录自建（MkdirAll 0o766 常量行为面）+
// rotation 核落盘（func4 l>=level 全量）+ stdout 并行保留（tee 形态）。
func TestWithFileRotationPConfig(t *testing.T) {
	out, _ := swapStd(t)
	dir := t.TempDir()
	file := filepath.Join(dir, "logs", "app.log") // logs/ 不存在——MkdirAll 面钉扎
	log, err := NewJSONLogger(WithInfoLevel(), WithFileRotationPConfig(lumberjack.Logger{
		Filename: file,
	}))
	if err != nil {
		t.Fatal(err)
	}
	if _, err := os.Stat(filepath.Dir(file)); err != nil {
		t.Fatalf("MkdirAll face: %v", err)
	}
	log.Warn("rotated")
	time.Sleep(50 * time.Millisecond)
	b, err := os.ReadFile(file)
	if err != nil || !strings.Contains(string(b), `"msg":"rotated"`) {
		t.Fatalf("rotation file missing entry: %v %s", err, b)
	}
	out.Sync()
	ob, _ := os.ReadFile(out.Name())
	if !strings.Contains(string(ob), `"msg":"rotated"`) {
		t.Fatal("stdout must still carry Warn (tee shape)")
	}
}

// WithSentry 错误路（func5 factory→sentry.NewClient err→Fprintln "error"，
// core 不变不 panic）。
func TestNewSentryBadDSNErrorPath(t *testing.T) {
	out, _ := swapStd(t)
	log, err := NewJSONLogger(WithInfoLevel(), WithSentry("not-a-valid-dsn", zapcore.ErrorLevel))
	if err != nil || log == nil {
		t.Fatalf("bad DSN must not fail construction: %v", err)
	}
	out.Sync()
	b, _ := os.ReadFile(out.Name())
	if !strings.Contains(string(b), "error") {
		t.Fatalf("sentry error branch must print to stdout: %s", b)
	}
}

// ReplaceGlobals 门（options+0x31 disableGlobalLogger）：未禁用→全局替换
// 生效（zap.S() 指针位移）；禁用→保持。全局态测试置文件尾（源序执行）。
func TestReplaceGlobalsGate(t *testing.T) {
	old := zap.S()
	log, _ := NewJSONLogger(WithInfoLevel(), WithDisableGlobalLogger())
	if zap.S() != old {
		t.Fatal("disableGlobalLogger must keep global logger")
	}
	_ = log
	log2, _ := NewJSONLogger(WithInfoLevel())
	if zap.S() == old {
		t.Fatal("ReplaceGlobals must swap global logger")
	}
	_ = log2
}

// S/Info 转发面（内联 zap.S 形态；全局态测试置尾）。
func TestPackageForwarders(t *testing.T) {
	if S() != zap.S() {
		t.Fatal("S must alias zap.S()")
	}
	Info("fwd-info") // 全局 logger 已被上一测试替换——仅验不 panic
}

// Fatal 退出行为真实验证（外审整改：波4 仅验"不 panic"未覆盖 zap Fatal
// 退出语义——os.Exit(1) 无法在进程内 recover，子进程重放钉扎）。
func TestFatalExitsProcess(t *testing.T) {
	if os.Getenv("M040_FATAL_REPLAY") == "1" {
		Fatal("fatal-exit-probe") // zap Fatal 语义：日志后 os.Exit(1)
		return
	}
	cmd := exec.Command(os.Args[0], "-test.run", "^TestFatalExitsProcess$")
	cmd.Env = append(os.Environ(), "M040_FATAL_REPLAY=1")
	err := cmd.Run()
	exitErr, ok := err.(*exec.ExitError)
	if !ok {
		t.Fatalf("Fatal replay must exit nonzero via os.Exit, got %v", err)
	}
	if code := exitErr.ExitCode(); code != 1 {
		t.Fatalf("Fatal exit code = %d, want 1 (zap Fatal semantics)", code)
	}
}

// GENERATED type:.eq.sentryOption（0xadf700）再生锚：值相等（dsn memequal+
// level 字节）+ map 键往返。
func TestEqSentryOption(t *testing.T) {
	base := sentryOption{dsn: "https://k@h/1", level: zapcore.WarnLevel}
	if base != (sentryOption{dsn: "https://k@h/1", level: zapcore.WarnLevel}) {
		t.Fatal("equal-content sentryOption must be ==")
	}
	if base == (sentryOption{dsn: "other", level: zapcore.WarnLevel}) {
		t.Fatal("dsn mutation must break equality")
	}
	if base == (sentryOption{dsn: "https://k@h/1", level: zapcore.ErrorLevel}) {
		t.Fatal("level mutation must break equality")
	}
	m := map[sentryOption]int{base: 1}
	if m[sentryOption{dsn: "https://k@h/1", level: zapcore.WarnLevel}] != 1 {
		t.Fatal("map key must hit")
	}
	if m[sentryOption{dsn: "x", level: 0}] != 0 {
		t.Fatal("mutated key must miss")
	}
}

// GENERATED type:.eq.[2]zapcore.Core（0xada720）再生锚：数组值相等（双 iface
// 逐槽）+ map 键往返。
func TestEqTwoCoreArray(t *testing.T) {
	c1 := zapcore.NewNopCore()
	buf := &strings.Builder{}
	c2 := zapcore.NewCore(zapcore.NewJSONEncoder(zapcore.EncoderConfig{}),
		zapcore.AddSync(buf), zapcore.DebugLevel)
	arr := [2]zapcore.Core{c1, c2}
	if arr != arr {
		t.Fatal("array must equal itself")
	}
	m := map[[2]zapcore.Core]int{arr: 1}
	if m[[2]zapcore.Core{c1, c2}] != 1 {
		t.Fatal("equal-content map key must hit")
	}
	if m[[2]zapcore.Core{c2, c1}] != 0 {
		t.Fatal("order-swapped key must miss")
	}
	if arr == [2]zapcore.Core{c1, c1} {
		t.Fatal("slot mutation must break equality")
	}
}
