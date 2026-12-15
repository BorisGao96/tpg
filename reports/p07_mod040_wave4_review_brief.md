# P07-B48 MOD-040 波4 交付 + metrics 测试隔离整改 外审提审简报（32a965b）

- 提审对象：`main@32a965b`（已推送远端，origin/main 同步）
- 基线：`55f3ef7`（P07-B47 波3 brief 提审面，外审已通过、无退回项）
- 提审日期：2026-12-15
- 会话：S-20261215-006（登记：REG 4197 行 / P02-002 v82 / 036 v162 / MT MOD-040 IN_PROGRESS / BT +P07-B48 / SH·CK·MF 同步）
- 本轮交付面文件（sha256，审查字节对账锚点）：

| 文件 | sha256 | 登记行 |
|---|---|---|
| reconstruction/go-lego/pkg/logger/logger.go | `fbcf38898424eadc487533ad3e241f2edf6186bfb05f0e382ba8c39cf8165dc6` | ART-P07-0305（新） |
| reconstruction/go-lego/pkg/logger/logger_test.go | `68e8f98f6bc9e402e4a09b98bae964a0a5545425970e3f1cf0adc5118d4d328f` | ART-P07-0306（新） |
| reconstruction/go-lego/prometheus/prometheus_test.go | `df692ed307a42044143c1c45e94d206016f81eaf2a7af550f8a629e081d82be4` | ART-P07-0302 v2（整改） |
| reconstruction/go-lego/go.mod | `fb95a13ffeb45ab1afe11b3a668c08fdd2ff6e364033ac3b9ed1fb1ef79a1348` | ART-P07-0295 v4 |
| reconstruction/go-lego/go.sum | `5c0e2fa668b73eb49aeea7edaf27df280271152f021a88152e127898e86ad8db` | ART-P07-0296 v4 |
| analysis/reconstruction/source_mapping/MOD-040.json | `ec5bae9345f1fcc0bd160036ad96ca14b5418c191d901210b09a81d53b51f137` | ART-P07-0294 v4 |

- 本轮零触碰面：已过外审全部实现面（app 源码零改动；go-lego 波1-3 源文件零改动——metrics 整改只动测试面）、issue_tracker（ISSUE-P07-010 保持 OPEN）、P06 报告面。

## 1. metrics 测试隔离整改记录（外审点名项闭合）

**外审点名**：波3 TestMetricsServerStartServes 启动的 metrics 服务（goroutine + listener）测试结束未关停——跨用例端口/资源泄漏（非生产缺陷）。

**整改**（ART-P07-0302 v2，生产面零改动）：
1. 测试主体移入**子进程**（`M040_METRICS_REPLAY=1` 环境门自重放，仓库既有 env/time_parse 子进程先例）：Init + MetricsServerStart + HTTP 断言全部在子进程内完成，**进程退出即回收 listener 与服务 goroutine**——父测试进程零残留，跨用例端口/资源泄漏闭合。生产面不可停机（NewJSONLogger/MetricsServerStart 无停机句柄返回 = 原始真实语义 0xcf9740/func1 全序亲读），故不采用"注入关闭句柄"方案（那会改生产面），子进程隔离为最小侵入等价方案。
2. **防假绿**：翻转 MetricsServerStart 摘除 `http.Handle` 注册 → 隔离化测试仍判负（`w4_flip_fail.log` 在案）——整改后检测力保持；交付面 sha 核对零改动。
3. **登记随实改**：ART-P07-0302 v2（sha/size 重钉+整改注记）；FP FUNC-0xcf9740 注记追加（append-only）；波3 行描述留痕不改写。

## 2. W4 取证链（pkg/logger 13 函数：11 业务 + 2 GENERATED）

### 2.1 双源结构核对

| 类型 | desc | 尺寸 | 字段面（ELF 亲读） |
|---|---|---|---|
| options | 0x1072800 | 0x50 | level zapcore.Level@0 + fields map[string]string@8 + file **io.Writer**@0x10 + timeLayout string@0x20 + disableConsole bool@0x30 + disableGlobalLogger bool@0x31 + sentryOption@0x38(0x18)——七字段名/类型逐项亲读 |
| sentryOption | 0xfe6860 | 0x18 | dsn string@0 + level@0x10（eq.sentryOption：cmp len@8 + byte@0x10 + memequal@0 对） |

EncoderConfig = 静态模板 0x1b0c9e8 亲读：**键序 MessageKey="msg"/LevelKey="level"/TimeKey="time"/NameKey="logger"/CallerKey="caller"/FunctionKey=""/StacktraceKey="stacktrace"/LineEnding="\n"** 逐串亲读 + EncodeLevel=**LowercaseLevelEncoder**（funcval 0xa9e100→pclntab 落名）/EncodeDuration=**MillisDurationEncoder**（0xa9f280）/EncodeCaller=**ShortCallerEncoder**（0xa9f5e0）+ EncodeTime=func1 闭包（timeLayout 缺省 "2006-01-02T15:04:05Z07:00"=RFC3339 25B 亲读）。

### 2.2 NewJSONLogger 全序装配（0xade660，3648B 逐段）

1. opts 循环（rax=&options 逐个调用直证）。
2. EncoderConfig（§2.1）→ zapcore.newJSONEncoder。
3. 双核分流：stdout 核 enabler func2 = `l>=level && l<Error`（cmp 方向+setl 亲读）/ stderr 核 enabler func3 = `l>=level && l>=Error`（setge）——**Info/Warn→stdout、Error+→stderr** 分流；zapcore.Lock 包装（lockedWriteSyncer itab 亲读）。
4. disableConsole → NopCore（zerobase+nopCore itab 亲读）。
5. rotation 追加核：options.file 断言 `.(zapcore.WriteSyncer)`（assertI2I2）否则 writerWrapper（=AddSync）→ func4 = `l>=level`（全量）→ 二次 NewTee。
6. sentry 追加核：options.sentryOption.dsn 非空 → 标签表 map{"idc": **env.active fun[2] 直呼**}（wave-1 env 包消费锚）+ zapsentry.NewCore(Configuration{Tags, Level=options.sentryOption.level}, NewSentryClientFromDSN(dsn)) → err → `fmt.Fprintln(os.Stdout, "error", err)`（5B 串亲读）core 不变；成功 → 三次 NewTee。
7. `zap.New(core, AddCaller(), ErrorOutput(stderr))` 两 optionFunc（func8/func6 内联展开闭包）。
8. fields map 逐项 `WithOptions(Fields(k, v))`（func7 = core.With 形态；zap.String Type=15 StringType 亲读）。
9. disableGlobalLogger 门 → zap.ReplaceGlobals（返回值丢弃）。
10. **恒 (log, nil)**——asm 无 error 返回路。

### 2.3 其余函数

- WithFileRotationPConfig（0xade500）：lumberjack.Logger **96B 按值 wbMove**（=已冻结 app 面"96B 按值传参"形态互证）→ filepath.Dir(Filename) + os.MkdirAll(**0x1f6=0o766** 常量亲读) err→gopanic → func1 Option 闭包（o.file = io.Writer(&堆拷贝)，itab *lumberjack.Logger→io.Writer 亲读）。
- NewSentryClientFromDSN.func5（factory.go:8）：zapsentry factory.go:7 **同形**（sentry.NewClient(ClientOptions{Dsn})）。
- Fields.func7 / ErrorOutput.func6 / AddCaller.WithCaller.func8 = **上游 zap 构造器内联展开闭包**（zap.WithCaller/Fields/ErrorOutput 经 pkg/logger 调用，zap 小函数内联 → 闭包在 pkg/logger 文本域再生，内联链名与原始一致）。

### 2.4 消费面（调用边）

已冻结 app log.go：WithInfoLevel（funcval 0x19c0990，logger.go:56）/ WithFileRotationPConfig（0xd1c298）/ WithDisableGlobalLogger（0x19c0988，:145）/ WithDisableConsole（0x19c0980，:139）/ NewJSONLogger（0xd1c2f4，err→panic）——全部真实面覆盖；logger.S ×22（内联 zap.S）。DWARF decl 行：logger.go 56/119/125/139/145/160/181/191/196/222、options.go 63/76/99、factory.go 8。

### 2.5 2 个 GENERATED .eq 再生折叠（同工具链指令级等同）

| .eq | 原始 | 再生 | 条数（到 retq） |
|---|---|---|---|
| eq.sentryOption 0xadf700 | 96B | 0x786e60（96B） | 20 |
| eq.[2]zapcore.Core 0xada720 | 160B | 0x7803c0（160B） | 38 |

测试锚：sentryOption 值相等+逐字段扰动+map 往返；[2]zapcore.Core 数组 map 键往返（槽序敏感）。

## 3. 防假绿实证

1. **stdout/stderr 级别面对调**（func2/func3 条件互换）→ TestNewJSONLoggerSplitsStreams + TestWithFileRotationPConfig FAIL。
2. **MetricsServerStart 摘 Handle** → 隔离化子进程测试 FAIL（整改面检测力保持）。
3. 交付面 sha 核对零改动（flip 副本独立）。

## 4. 门禁口径（真实执行，最终字节）

1. **go-lego 模块**（go1.21.5）：`go test ./...` **13 包全 ok**（新增 pkg/logger）；`go test -race -count=1 ./...` 13 包全 ok；gofmt 空；`go vet ./...` = **仅 logger.go 两处 lock-copy 警告**（lumberjack.Logger 96B 按值传参 = 原始源码同形——原始 0xade500 wbMove 96B 直证 + 已冻结 app 面互证；沿 R4x 轮"log.go lock-copy 既有基线"先例披露接受）。
2. **.eq 再生**：nm 2 符号在册 + 指令级等同（§2.5）。
3. **反假绿**：§3 三翻转。
4. **harness 合成模块消费面**（真实波1-4 包 + 未交付桩 gin-core + replace + Init-first 种子）：`go build ./...` rc=0；middleware plain 5.583s ok；`-race count=1/2/3/8` = 6.781s/12.607s/18.150s/46.839s 全 ok；internal 51 包 `-race -count=1` **32 ok / 19 no-test / 0 FAIL（r3）**；middleware scoped vet clean。
5. **§12**：改动面 5 文件 + MOD-040.json 零凭据面命中；go.sum **142 命中** = zap/sentry/lumberjack 依赖树 Go sumdb 公共校验和串——本轮起白名单升格为**逐命中校验**（每命中断言为某 `h1:`/`go.mod` 校验行内片段，否则 FATAL）后排除（理由同前波，落 ART-P07-0296 v4 desc）。
6. **登记一致性**：VAL-P06-003 PASS（4197 行 0 drift/0 missing/0 dup）+ self-test PASS + 终裸验证器 4197/4197。

## 5. 披露清单（全量）

1. **S/Info/Fatal = 全量内联无独立符号**（受控命名沿已冻结 app 面，内联 zap.S 形态直证）。
2. **WithSentry 选项名受控**（sentryOption 装配选项：二进制无独立符号，NewJSONLogger sentry 分支消费面直证）。
3. **Fields 签名受控**（`Fields(key, value string)`，per-entry WithOptions 形态亲读；内联链名 Fields.func7 回收）。
4. **6 个闭包 = 上游 zap 构造器内联展开形态**（zap.WithCaller/Fields/ErrorOutput 经 pkg/logger 调用——zap.Option/LevelEnabler 为 zap 内部接口，外部经 zap.* 构造器交付；zap.LevelEnablerFunc 包装 itab 亲读）。
5. **原始 zap Logger errorOutput@0x38 vs 上游 v1.24.0 @0x30 布局微差**（zap.New 自身 errorOutput 存储槽 0x38 直证）——原始 vendor zap 微调或版本微差，语义面（ErrorOutput optionFunc）一致，如实披露不影响交付。
6. **NewJSONLogger 恒 (log, nil)**——asm 无 error 返回路；已冻结 app 面 err→panic 分支为防御形态（原程序同形）。
7. **vet 两处 lock-copy 警告** = 原始 96B 按值传参形态直接结果（§4.1 披露接受）。
8. **原始 zap Logger errorOutput@0x38** 已在 §5.5 披露；EncoderConfig FunctionKey=""（空串亲读）。
9. **eq.sentryOption/[2]zapcore.Core 原始触发点未深挖**（typeOff 不可见，再生锚测试面代偿——前波同披露）。
10. **internal r1 一次 W46 频控负载抖动 fail**（同波1 先例：TestW46ImagesPairsTemplate 族 reject=200 断言、全包并行 -race 高负载；单包重放 green + r3 全量重跑 0 FAIL，如实披露）。
11. **Init-first 种子**（harness-only，W3 落档）继续覆盖 W4 消费面；**harness 合成模块 go.mod 为 harness-only 面**（不回写主仓）。

## 6. 复核焦点（请外审优先复核）

1. **metrics 隔离化方案**：子进程重放（进程退出即回收）vs 生产面注入关闭句柄——前者是否符合"测试隔离（非生产缺陷）"的整改边界。
2. **EncoderConfig 键序**：msg/level/time/logger/caller/stacktrace 全串亲读——与 zap.NewProductionEncoderConfig（ts/level/logger/caller/msg/stacktrace）的差异为原始本然（模板静态槽逐串亲读），请复核槽位映射推导（MessageKey@base+0 由 0x1b0c9e0 独立加载+0x1b0c9e8 起模板复制的拼合推导）。
3. **闭包链名归因**：func6/7/8 = 上游 zap 构造器内联展开（zap.Option/LevelEnabler 外部不可实现 → 必经 zap.* 构造器）论证是否闭环。
4. **vet lock-copy 披露接受度**：96B 按值传参为原始形态——是否要求改指针签名（将偏离二进制语义）。
5. **原始 zap errorOutput@0x38 布局微差**：是否要求进一步定位原始 vendor zap 差异（DEP-068 版本面 v1.24.0 维持）。
6. **ReplaceGlobals 门测试的全局态次序依赖**（测试置文件尾 + 源序执行）是否可接受。
7. **go.sum 白名单升格**（逐命中校验为校验行内片段）是否满足 §12 口径。

## 7. 登记对账

REG 4195→4197（+ART-P07-0305/0306）；ART-P07-0294 v4（Mapping 69 映射+整改注记）；ART-P07-0295/0296 v4（go.mod/go.sum logger 依赖树）；ART-P07-0302 v2（metrics 隔离整改）；P02-002 v81→v82（FP 13 行+1 整改注记随文件同步）；ART-P06-036 v161→v162（快照重生成 snapshot_gate 全字段校验）；FP 13 行 R00→R06；MT MOD-040 追注（69/261）；BT +P07-B48（13 函数 COMPLETED，dependency P07-B47）；SH +S-20261215-006；CK current_batch=P07-B48；MF 尾注追加。ISSUE-P07-010 保持 OPEN，零生产同步机制新增。
