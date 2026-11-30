# FUNC-0xd1b960 — `log.NewLogger`（请求级结构化 zap logger 构造）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func NewLogger(c gin-core.Context) *zap.SugaredLogger`（DWARF：app/internal/pkg/log.NewLogger(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c) → *go.uber.org/zap.SugaredLogger） |
| 源位 | /go/src/app/internal/pkg/log/log.go:16（DWARF） |
| 指令数 | 223（entry 0xd1b960，排他端 0xd1be8a，body 1322B；function_master.function_size=1344（=0x540，pclntab 槽位口径 entry..next entry，含对齐填充），两口径并存） |
| 入边 | DB 入边 195 条 / 91 个直接调用方（前 5：0xd1bea0 log.Error、0xd26100 datasets_repo.(*repo).Search、0xd289a0 freq_limit_info_repo.(*repo).GetFreqInfo、0xd296a0 freq_limit_info_repo.(*repo).GetRandomRejectLibrary、0xd2a540 gpu_usage_api_repo.(*repo).GetGpuUsage——全仓库/service 层取日志器热点） |
| 出边 | 26 条 / 14 个被调方，全 CALL_DIRECT：zap.S(0xad1580)、util.ContextIsNil(0xd174c0)、textproto.MIMEHeader.Get(0x73ebc0)、runtime.convTstring×7、os.hostname、intid.RequestIdString(0xd17720)/ModelString(0xd1b120)/ApiKeyNameString(0xd1afa0)、runtime.countrunes/stringtoslicerune/slicerunetostring/panicSliceAcap、zap.(*SugaredLogger).With×7、morestack_noctxt |

## 语义（伪源码重建；反汇编+反编译+ELF 字符串直读三方一致，E5）
```go
func NewLogger(c gin_core.Context) *zap.SugaredLogger {
    log := zap.S()                                                   // 0xd1b98b
    if c == nil { return log }                                       // itab==0 → 0xd1be55 返回
    if util.ContextIsNil(c) { return log }                           // 0xd1b9c0；AL!=0 → 0xd1be44
    realIp := c.Request().Header.Get("X-Real-IP")                    // 方法槽 itab+0x140 CALL @0xd1b9e4；结果对象+0x38=Header map @0xd1b9e6；"X-Real-IP"@0x10f6950 len9 → MIMEHeader.Get @0xd1b9f6
    if realIp == "" { realIp = c.ClientIP() }                        // 空回退：方法槽 itab+0x40 CALL @0xd1ba84
    log = log.With("ip", realIp)                                     // 键 gostr@0x1af3d90="ip"(2B)；With @0xd1ba69 / 回退支路 @0xd1baea
    hostname, _ := os.Hostname()                                     // 0xd1baf8
    log = log.With("hostname", hostname)                             // 键@0x1af3da0(8B)；With @0xd1bb61
    requestId := intid.RequestIdString(c)                            // 0xd1bb80
    log = log.With("request_id", requestId)                          // 键@0x1af3db0(10B)；With @0xd1bbe9
    if v, ok := c.Get("api-key"); ok {                               // 方法槽 itab+0x78 CALL @0xd1bc16，实参("api-key"@0x10f3ce3,7)，(iface,bool) 返回；CL=0 → 0xd1be33 直返
        if s, isStr := v.(string); isStr {                           // 类型字==string 描述符 0xf3a4c0 @0xd1bc2f；不等 → 0xd1be22 直返
            apiKey := s
            if len(apiKey) > 16 { apiKey = s[:16] }                  // 0xd1bc40 CMP 0x10 / 0xd1bc46 EDX=0x10（字节级截断）
            log = log.With("api-key", apiKey)                        // 键@0x1af3dc0="api-key"(7B)；With @0xd1bcae
        }
    }
    log = log.With("model", intid.ModelString(c))                    // 0xd1bccb；键@0x1af3dd0="model"(5B)；With @0xd1bd34
    name := intid.ApiKeyNameString(c)                                // 0xd1bd51
    apiKeyPart := name
    if utf8.RuneCountInString(name) >= 4 {                           // runtime.countrunes @0xd1bd63；CMP 4 @0xd1bd68
        apiKeyPart = string([]rune(name)[:4])                        // stringtoslicerune @0xd1bd8f → 切 [:4] → slicerunetostring @0xd1bdab；cap<4 → panicSliceAcap @0xd1be66
    }
    return log.With("api-key-name", apiKeyPart)                      // 键@0x1af3de0="api-key-name"(12B)；With @0xd1be14 → RET @0xd1be19
}
```
- 六个结构化键逐字 ELF .rodata 直读核对（E1）：`ip`(0x10e8e64,2)、`hostname`(0x10f55f7,8)、`request_id`(0x10f7ce6,10)、`api-key`(0x10f3ce3,7)、`model`(0x10eeec2,5)、`api-key-name`(0x10fa34d,12)；gostr 头（ptr,len）位于 0x1af3d90–0x1af3de0。
- `X-Real-IP` 请求头直读自 `Request()` 返回对象的 +0x38 字段（net/http.Request.Header 偏移形状），经 textproto.MIMEHeader.Get。
- `api-key` 取自上下文存储（c.Get 形态：`(interface{}, bool)` 返回 + string 类型断言），非 HTTP 头；值按字节截断到 16。
- `api-key-name` 按 rune 截取前 4 个字符（脱敏展示用途推断），rune 计数 <4 时原样返回。

## Go 专项（§4.2）
- **interface 动态调用**：3 个 itab 方法槽调用——itab+0x140（fun[35]）、+0x40（fun[5]）、+0x78（fun[12]）。方法名归属（Request()/ClientIP()/Get()）基于调用形态、返回形状与 http.Request.Header@0x38 结构吻合的推断（DWARF 未携带接口方法表，见未决 1）；「itab==nil → zap.S() 直返」的 nil-interface 分支与 util.ContextIsNil 双保险为直接证据。
- 无 goroutine/channel/defer/panic 常规使用；panicSliceAcap 仅 rune 切片越界保护路径（0xd1be5e）。

## 并发面
- 无共享可变状态读写；每次调用自 zap.S() 派生独立 SugaredLogger（zap.With 返回新实例）。可并发调用，无竞争嫌疑。
- 性能注记（非竞争）：每次调用执行 os.Hostname()（系统调用），91+ 调用方高频路径。

## 未决问题
1. gin-core.Context 三个 itab 方法槽（+0x140/+0x40/+0x78）的准确方法名：接口方法全名表未恢复（DWARF 该类型为 typedef→runtime.iface，无方法集）；归属为推断级（见上）。
2. `api-key` 的写入方（gin 上下文 set 侧中间件）不在本组，链路归属待 P07/P08 登记。
3. 键名 `api-key`/`api-key-name`（连字符）与 pseudocode 变量名 api_key/api_key_name 的差异为 Ghidra 符号命名习惯，以 .rodata 直读字节为准。

## 证据分级
E1 ELF .rodata 字符串/symbol 直读（6 键名、X-Real-IP、api-key）；E2 asm/伪代码逐坐标；E3 DB 调用边 195 入/26 出；E5 DWARF 签名 + net/http.Request 偏移形状 + ELF 直读交叉。
