// MOD-040 波4（S-20261215-005 之后，S-20261215-006）asm-first 重建；DWARF
// decl 行：logger.go WithFileRotationPConfig@119/func1@125、NewJSONLogger@160
// （func1@181/func2@191/func3@196/func4@222）、options.go Fields.func7@63/
// ErrorOutput.func6@76/AddCaller.WithCaller.func8@99、factory.go
// NewSentryClientFromDSN.func5@8。类型面 = ELF structType 直读 + goresym
// Types 双源：options 0x1072800（0x50 七字段：level zapcore.Level@0/fields
// map[string]string@8/file io.Writer@0x10/timeLayout string@0x20/
// disableConsole bool@0x30/disableGlobalLogger bool@0x31/sentryOption@0x38
// 0x18={dsn string@0, level @0x10}——字段名/tag 逐项亲读）。EncoderConfig =
// 静态模板 0x1b0c9e8 复制+三 funcval 亲读（EncodeLevel=LowercaseLevelEncoder
// 0xa9e100/EncodeDuration=MillisDurationEncoder 0xa9f280/EncodeCaller=
// ShortCallerEncoder 0xa9f5e0）+EncodeTime=func1 闭包（timeLayout 缺省
// RFC3339="2006-01-02T15:04:05Z07:00" 0x1109b80 25B 亲读）；键序 msg/level/
// time/logger/caller/stacktrace 逐串亲读（0x10e935e/0x10eb0f1/0x10e9f6f/
// 0x10eff8c/0x10eff92/0x10f7a34）。受控命名披露见文件内各处与简报。
package logger

import (
	"fmt"
	"io"
	"os"
	"path/filepath"
	"time"

	"github.com/TheZeroSlave/zapsentry"
	"github.com/getsentry/sentry-go"
	"go.uber.org/zap"
	"go.uber.org/zap/zapcore"
	lumberjack "gopkg.in/natefinch/lumberjack.v2"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
)

// S — 全局 SugaredLogger 访问器（二进制中全量内联 zap.S()，无独立符号；
// 消费面锚点=app log.go logger.S ×22，受控命名沿已冻结 app 面）。
func S() *zap.SugaredLogger { return zap.S() }

// Info — 包级转发（同上内联形态；B42 消费面形态维持）。
func Info(args ...any) { zap.S().Info(args...) }

// Fatal — 包级转发（zap Fatal 语义=日志后退出进程）。
func Fatal(args ...any) { zap.S().Fatal(args...) }

// Option — 功能式选项（options 指针实参；0xade660 opts 循环 rax=&options
// 逐个调用直证）。
type Option func(*options)

// sentryOption — ELF 字段面（dsn string@0/level@0x10；eq.sentryOption
// 0xadf700：cmp len@8+byte@0x10+memequal@0 对）。
type sentryOption struct {
	dsn   string
	level zapcore.Level
}

// options — ELF structType 0x1072800 直读（0x50 七字段自然序）。
type options struct {
	level               zapcore.Level
	fields              map[string]string
	file                io.Writer
	timeLayout          string
	disableConsole      bool
	disableGlobalLogger bool
	sentryOption        sentryOption
}

// WithInfoLevel — logger.go:56（app 消费锚 0x19c0990 funcval；首字节清零=
// InfoLevel 认证注记）。
func WithInfoLevel() Option {
	return func(o *options) { o.level = zapcore.InfoLevel }
}

// WithDisableConsole — logger.go:139（options+0x30 字节）。
func WithDisableConsole() Option {
	return func(o *options) { o.disableConsole = true }
}

// WithDisableGlobalLogger — logger.go:145（options+0x31 字节）。
func WithDisableGlobalLogger() Option {
	return func(o *options) { o.disableGlobalLogger = true }
}

// WithFileRotationPConfig — 0xade500：lumberjack.Logger 96B 堆拷贝 →
// filepath.Dir(Filename)+os.MkdirAll(0x1f6=0o766 常量亲读) err→panic
// （iface→eface 形态）→ func1 闭包（Option：o.file = io.Writer(&拷贝)，
// itab *lumberjack.Logger→io.Writer 亲读）。
func WithFileRotationPConfig(cfg lumberjack.Logger) Option {
	l := cfg
	if err := os.MkdirAll(filepath.Dir(l.Filename), os.FileMode(0o766)); err != nil {
		panic(err)
	}
	return func(o *options) { o.file = &l }
}

// WithSentry — 受控命名（sentryOption 装配选项：二进制无独立符号可回收——
// 内联族；NewJSONLogger sentry 分支（dsn 非空→zapsentry 核）消费面直证，
// 如实披露）。
func WithSentry(dsn string, level zapcore.Level) Option {
	return func(o *options) { o.sentryOption = sentryOption{dsn: dsn, level: level} }
}

// WithField — 受控命名（内联族：main.main.func5 0xeaa560 捕获 key="domain"
// 0x10eff62/6 + domain 值双字；落位 options.fields map，NewJSONLogger fields
// 循环消费面直证）。
func WithField(key, value string) Option {
	return func(o *options) { o.fields[key] = value }
}

// WithTimeLayout — 受控命名（内联族：main.main.func6 0xeaa500 捕获
// "2006-01-02 15:04:05" 0x1101b39/19；落位 options.timeLayout，encoder 缺省
// RFC3339 闸消费面直证）。
func WithTimeLayout(layout string) Option {
	return func(o *options) { o.timeLayout = layout }
}

// NewSentryClientFromDSN — factory.go:8（zapsentry factory.go 同形：闭包=
// sentry.NewClient(ClientOptions{Dsn: DSN})）。
func NewSentryClientFromDSN(DSN string) zapsentry.SentryClientFactory {
	return func() (*sentry.Client, error) {
		return sentry.NewClient(sentry.ClientOptions{
			Dsn: DSN,
		})
	}
}

// Fields — options.go（func7 0xadf4a0：zap.Fields optionFunc=core.With(fields)
// 形态；zap.String Type=15 StringType 亲读）。签名受控命名（app 不消费，
// 内联链名回收；zap.Option 为 zap 内部接口——外部经 zap.Fields 构造）。
func Fields(key, value string) zap.Option {
	return zap.Fields(zap.String(key, value))
}

// ErrorOutput — options.go:76（func6 0xadf520：errorOutput 字段落位形态；
// 原始经 zap.ErrorOutput 内联展开）。
func ErrorOutput(w zapcore.WriteSyncer) zap.Option {
	return zap.ErrorOutput(w)
}

// AddCaller — options.go:99（内联链 AddCaller→WithCaller→func8；func8=
// zap.WithCaller(true) 内联展开，log.addCaller 字节直写）。
func AddCaller() zap.Option { return zap.AddCaller() }

// WithCaller — 同上（zap.WithCaller 内联等价交付）。
func WithCaller(enabled bool) zap.Option { return zap.WithCaller(enabled) }

// NewJSONLogger — 0xade660 全序装配：opts 逐个应用 → JSON EncoderConfig
// （键序 msg/level/time/logger/caller/stacktrace+Lowercase/Millis/ShortCaller
// +func1 时间布局闭包）→ 双核（stdout=[level,Error)/stderr=[max(level,Error),∞)
// func2/func3 亲读；zapcore.Lock 包装）→ disableConsole→NopCore → rotation
// 追加核（func4=[level,∞)；file.(WriteSyncer) 断言否则 AddSync——writerWrapper
// 形态）→ sentry 追加核（dsn 非空：idc=env.Active() 标签表+NewCore err→
// Fprintln(os.Stdout,"error",err) 5B 串亲读+core 不变）→ zap.New(core,
// AddCaller,ErrorOutput(stderr)) → fields map 逐项 WithOptions（func7）→
// disableGlobalLogger 未置 → ReplaceGlobals（返回值丢弃）→ 恒 (log, nil)。
func NewJSONLogger(opts ...Option) (*zap.Logger, error) {
	o := &options{fields: map[string]string{}}
	for _, opt := range opts {
		opt(o)
	}
	layout := o.timeLayout
	if layout == "" {
		layout = "2006-01-02T15:04:05Z07:00" // = time.RFC3339（0x1109b80 25B 亲读）
	}
	enc := zapcore.NewJSONEncoder(zapcore.EncoderConfig{
		MessageKey:    "msg",
		LevelKey:      "level",
		TimeKey:       "time",
		NameKey:       "logger",
		CallerKey:     "caller",
		StacktraceKey: "stacktrace",
		LineEnding:    "\n",
		EncodeLevel:   zapcore.LowercaseLevelEncoder,
		EncodeTime: func(t time.Time, enc zapcore.PrimitiveArrayEncoder) {
			enc.AppendString(t.Format(layout))
		},
		EncodeDuration: zapcore.MillisDurationEncoder,
		EncodeCaller:   zapcore.ShortCallerEncoder,
	})
	var core zapcore.Core
	if o.disableConsole {
		core = zapcore.NewNopCore()
	} else {
		// zap.LevelEnablerFunc 包装（asm go:itab zap.LevelEnablerFunc→LevelEnabler 亲读）
		core = zapcore.NewTee(
			zapcore.NewCore(enc, zapcore.Lock(os.Stdout), zap.LevelEnablerFunc(func(l zapcore.Level) bool {
				return l >= o.level && l < zapcore.ErrorLevel // func2 0xadf640
			})),
			zapcore.NewCore(enc, zapcore.Lock(os.Stderr), zap.LevelEnablerFunc(func(l zapcore.Level) bool {
				return l >= o.level && l >= zapcore.ErrorLevel // func3 0xadf620
			})),
		)
	}
	if o.file != nil {
		var ws zapcore.WriteSyncer
		if w, ok := o.file.(zapcore.WriteSyncer); ok {
			ws = w
		} else {
			ws = zapcore.AddSync(o.file)
		}
		core = zapcore.NewTee(core, zapcore.NewCore(enc, ws, zap.LevelEnablerFunc(func(l zapcore.Level) bool {
			return l >= o.level // func4 0xadf600
		})))
	}
	if o.sentryOption.dsn != "" {
		idcTags := map[string]string{"idc": env.Active()}
		sentryCore, err := zapsentry.NewCore(zapsentry.Configuration{
			Tags:  idcTags,
			Level: o.sentryOption.level,
		}, NewSentryClientFromDSN(o.sentryOption.dsn))
		if err != nil {
			fmt.Fprintln(os.Stdout, "error", err)
		} else {
			core = zapcore.NewTee(core, sentryCore)
		}
	}
	log := zap.New(core, AddCaller(), ErrorOutput(zapcore.Lock(os.Stderr)))
	for k, v := range o.fields {
		log = log.WithOptions(Fields(k, v))
	}
	if !o.disableGlobalLogger {
		zap.ReplaceGlobals(log)
	}
	return log, nil
}
