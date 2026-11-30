# FUNC-0xd1c0c0 — `log.New`（按模块缓存的双检锁 JSON 文件日志构造）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func New(module string) *zap.Logger`（DWARF：app/internal/pkg/log.New(string module) → *go.uber.org/zap.Logger） |
| 源位 | /go/src/app/internal/pkg/log/log.go:84（DWARF） |
| 指令数 | 152（entry 0xd1c0c0，排他端 0xd1c3e7，body 807B；function_master.function_size=832（=0x340，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 3 条 / 3 个直接调用方：0xe19380 chat_service.(*service).getCompletionTraceLogData、0xe592a0 router/middleware.getCompletionTraceLogData、0xea0920 router/middleware.(*middleware).UpdateLog.func1（全部补全链路/日志中间件） |
| 出边 | 14 条 / 12 个被调方全 CALL_DIRECT：fmt.Sprintf(0x5001c0)、runtime.mapaccess2_faststr×2/mapassign_faststr/duffcopy_004746ec×2/gcWriteBarrier2/gopanic、sync.(*Mutex).lockSlow、zap.L(0xad1500)、logger.WithFileRotationPConfig(0xade500)、logger.NewJSONLogger(0xade660)、convTstring、morestack_noctxt |

## 包级全局（symtab E1）
| 符号 | 地址 | 形状 |
|---|---|---|
| `app/internal/pkg/log.mlog` | 0x2262390（B） | `map[string]*zap.Logger`（map 类型描述符 0xf938e0） |
| `app/internal/pkg/log.mmux` | 0x2299110（B） | `sync.Mutex`（CMPXCHG 锁字 @0xd1c19c） |
| `app/internal/pkg/log..inittask` | 0x21fb000（D） | 包 init 登记项（由 FUNC-0xd1c460 执行） |

## 语义（伪源码重建；反汇编+反编译+DWARF+ELF 直读四方一致，E5）
```go
func New(module string) *zap.Logger {
    filename := fmt.Sprintf("log/zhinao_common_service_%s.log", module)   // 格式串 0x1114025 len0x20（ELF 直读逐字）；CALL 0xd1c146
    if log, ok := mlog[filename]; ok { return log }                       // 【锁外】mapaccess2_faststr @0xd1c16f；命中 → 0xd1c393 直返
    if module == "" { return zap.L() }                                    // len==0 @0xd1c184 → zap.L @0xd1c380（不缓存）
    mmux.Lock()                                                           // LOCK CMPXCHG dword [0x2299110],1 @0xd1c19c；失败 → lockSlow @0xd1c1ae
    defer func() { mmux.Unlock() }()                                      // funcval{code=0xd1c400, ctx=&mmux} 构造 @0xd1c1bc-0xd1c1d2；deferBits [0x67]=1 @0xd1c1ea；出口统一 CALL @0xd1c22b/0xd1c36e
    if log, ok := mlog[filename]; ok { return log }                       // 【持锁】二查 @0xd1c20a；命中 → 解锁返回
    cfg := lumberjack.Logger{                                             // 模板 duffcopy 0x1b061d8 → [0xc8..0x128)（96B）@0xd1c254
        MaxSize: 128, MaxAge: 1, MaxBackups: 2, LocalTime: true,          // ELF 模板直读：+0x10=128、+0x18=1、+0x20=2、+0x28=1；字段名/偏移自 DWARF DIE 0x114c8e（96B：Filename@0/MaxSize@16/MaxAge@24/MaxBackups@32/LocalTime@40/Compress@41）
    }
    cfg.Filename = filename                                               // [0xc8]/[0xd0] 覆写 @0xd1c265/0xd1c272
    opt := logger.WithFileRotationPConfig(cfg)                            // 结构按值 96B 复制到栈参数区 @0xd1c28f；CALL 0xade500 @0xd1c298
    opts := []logger.Option{                                              // 切片 [0xa8..0xc8) len=4 @0xd1c2ec
        logger.WithInfoLevel(),                                           // 静态 funcval 0x19c0990 → 0xd1c4a0
        opt,                                                              // 上一行返回值
        logger.WithDisableGlobalLogger(),                                 // funcval 0x19c0988 → 0xd1c4c0
        logger.WithDisableConsole(),                                      // funcval 0x19c0980 → 0xd1c4e0
    }
    newLog, err := logger.NewJSONLogger(opts...)                          // CALL 0xade660 @0xd1c2f4
    if err != nil { panic(err) }                                          // RBX!=0 → 0xd1c3a4：err→any（itab._type+data）gopanic @0xd1c3b0
    mlog[filename] = newLog                                               // mapassign_faststr @0xd1c329 + gcWriteBarrier2 写屏障路径 @0xd1c342
    return newLog                                                         // 出口先跑 defer（func4 解锁）@0xd1c36e
}
```
- **lumberjack 旋转配置（ELF+DWARF 双证）**：日志文件 128MB 上限、MaxAge=1（天）、MaxBackups=2、LocalTime=true；文件名 `log/zhinao_common_service_<module>.log`。
- **注意**：本仓库 lumberjack.Logger 字段序 MaxAge@24 在 MaxBackups@32 之前，与上游 natefinch/lumberjack v2（MaxBackups 先于 MaxAge）不同 → 疑 vendor fork/变体（E4 观察项，版本判定归 dependencies 表）。
- Option 闭包语义（本组 3 个 THIRD_PARTY 函数）：Option 为 `func(*option)` func 类型；func1 置 `*opt` 首字节=0（等级=InfoLevel(0)，logger.go:57）、func2 置 opt+0x31=1（DisableGlobalLogger，logger.go:146）、func3 置 opt+0x30=1（DisableConsole，logger.go:140）。字段名自闭包名推断，偏移/字节为直接证据。

## Go 专项（§4.2）
- **defer**：`defer mmux.Unlock()` 以 open-coded defer 实现——deferBits 栈字节 [0x67]（0→1→0），funcval 于 [0x88..0x98)；func4 内含 g._panic.argp 修正（panic 期间 defer 执行的标准样板）。
- **interface**：err 经 itab._type+data 转 any 后 gopanic（0xd1c3a4-0xd1c3b0）。
- 双检锁模式：锁外首查 + 持锁二查 + 持锁写。

## 并发面（P10 候选）
- **嫌疑（沿 ISSUE-P06-050/051/052 形态）**：锁外首查 mapaccess2（0xd1c16f）与其他 goroutine 持锁 mapassign（0xd1c329）之间无同步——Go map 并发读写非安全，竞态窗口真实存在（调用方含请求路径 middleware.UpdateLog.func1/补全链路，多 goroutine 并发可达）。若触发，后果为 runtime fatal（concurrent map read and map write）或竞态脏读。建议登记 P10 静态竞争候选。
- mmux 正确保护"创建+写入"段；zap.L() 分支不与 map 交互，无竞争。
- 缓存键为格式化文件名（非 module 本名），重复 module 前缀不会误命中（Sprintf 结果唯一对应 module，推断级）。

## 未决问题
1. lumberjack vendor 变体的上游来源与字段序差异（MaxAge/MaxBackups 次序）待 dependencies 表版本核对（fork_status）。
2. `option` 结构（v.src...pkg/logger.option）字段全表（首字节=level？+0x30/0x31 布尔名）未从 DWARF 恢复，闭包字段名归属为推断级。
3. zap.L() 全局 logger 的初始化配置（根 zap 全局替换点）不在本组。

## 证据分级
E1 symtab（mlog/mmux/inittask）+ ELF 直读（格式串 32B、lumberjack 模板 96B、funcval 0x19c0980/88/90 内容）+ DWARF（lumberjack.Logger 96B 字段表）；E2 asm/伪代码逐坐标；E3 DB 调用边 3 入/14 出；E5 双检锁结构 × DWARF × ELF 直读交叉。
