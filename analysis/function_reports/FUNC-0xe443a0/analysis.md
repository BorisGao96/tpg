# FUNC-0xe443a0 — `middleware.(*middleware).FreqLimit.func1`（chat 路径限流中间件闭包）

## 身份
| 项 | 值 |
|---|---|
| 签名(DWARF) | `func1(gin-core.Context c)`；闭包捕获 `m *middleware`（funcval X0；入口 `MOV RCX,[RDX+8]` @0xe443ca） |
| ABI | RAX=c.itab, RBX=c.data, RDX=funcval（与 B1 控制器闭包同约定） |
| 源位 | middle_freq_limit.go:29 |
| 指令数 | 166（entry 0xe443a0，body_end(excl) 0xe4473f，body 927B；master pclntab 槽位 928B=entry..next entry 含对齐填充，两口径并存） |

## 源码级语义重建（伪代码，坐标逐条）
```go
t0 := time.Now()                                            // 0xe443d6 time.Now(0x4d8300)
httpCode, errCode, reason := m.checkApikeyLimit()           // 0xe44408 → 0xe45320（B3，(int,int,string)）
ms := time.Since(t0).Milliseconds()                         // 0xe44424 Now + 0xe44440 Sub(0x4d7c40)；/1e6
c.Set("freq_limit_cost", ms)                                // itab fun[43]@+0x170 调用 @0xe4449b；
                                                            //   常量 @0x10fcdd4(15B)；convT64 装箱 int64
if httpCode == 200 { return }                               // 0xe444a2 CMP 0xc8 / 0xe444a8 JZ → 放行：
                                                            //   gin 外层 index 驱动链继续（无显式 Next）
h := c.ResponseWriter()                                     // itab fun[42]@+0x168 @0xe444c5
hdr := h.Header()                                           // 返回接口 itab fun[2]@+0x28 @0xe444ce
key := net_textproto.CanonicalMIMEHeaderKey("Content-Type") // 0xe444e5(0x741300)，常量 @0x10f9b9d(12B)
hdr[key] = []string{"application/json; charset=utf-8"}      // newobject *[1]string(0xf4d800) + mapassign_faststr
codeStr := strconv.FormatInt(int64(errCode), 10)            // 0xe44540(0x48d160)
msg := codeText[errCode] + ":" + reason                     // mapaccess1_fast64(code_codeText @0x226238,
                                                            //   map[int]string 类型 @0xf8f2c0) @0xe445b4；
                                                            //   concatstring3 @0xe4460a(0x459520)
logger := log.NewLogger(c)                                  // @0xe4462f → 0xd1b960（app_internal_pkg_log）
errRes := OpenaiNotStreamErrorResponse{                     // 类型 @0xfc75a0（B1 schema 32B 嵌套 Error{Code,Message}）
  Error: {Code: codeStr, Message: msg}}
trace := getCompletionTraceLogData(c, httpCode, errCode, errRes)  // @0xe44676 → 0xe592a0（B3）
logger.log(trace)                                           // zap (*SugaredLogger).log @0xe446cd(0xad58c0)；
                                                            //   trace 经 convTstring 装箱 @0xe44684(0x40fd20)
c.AbortWithStatusJSON(httpCode, errRes)                     // itab fun[2]@+0x28 @0xe4470c；errRes 经
                                                            //   runtime.convT 装箱 @0xe446e1(0x40fac0)
```

## 家族对比（本批 4 闭包）
| 维度 | FreqLimit.func1(本函数) | FreqLimitForEvaluate.func1 | ParamValidate.func1 | ParamValidateForNoFilter.func1 |
|---|---|---|---|---|
| 检查依赖 | checkApikeyLimit | checkApikeyLimitForEvaluate | checkParam | checkParamForNoFilter |
| 放行判定 | httpCode==200 | errCode==0 | httpCode==200 | httpCode==200 |
| 耗时打点 | Set("freq_limit_cost") | 无 | Set("param_validate_cost") | 无 |
| 响应信封 | OpenaiNotStreamErrorResponse(32B) | OpenaiForEvaluateResponse(88B) | OpenaiNotStreamErrorResponse(32B) | OpenaiNotStreamErrorResponse(32B) |
| HTTP 码 | 检查器返回 | 硬编码 200 | 检查器返回 | 检查器返回 |
| Header | Content-Type: application/json; charset=utf-8 | 同 | 同 | 同 |
| 日志链 | NewLogger+trace+zap | 无 | 同本函数 | 无 |
| 中止 | AbortWithStatusJSON(fun[2]) | 同 | 同 | 同 |

## 跨批依赖
五个跨批依赖（复杂核心 4960–9216B，显式记录留 P06-B3 独立子批，AGENTS §8）：
`(*middleware).checkApikeyLimit`（FUNC-0xe45320, 4960B）、`checkApikeyLimitForEvaluate`（FUNC-0xe46ea0, 6176B）、
`(*middleware).checkParam`（FUNC-0xe5f600, 5600B）、`(*middleware).checkParamForNoFilter`（FUNC-0xe60be0, 6688B）、
`getCompletionTraceLogData`（FUNC-0xe592a0, 9216B）——统一返回 `(httpCode int, errCode int, reason string)`
约定（errCode 为 `app/internal/web/code` 错误码，见 EV-P06-016 的 codeText 互证）。

## 未决问题
1. zap `(*SugaredLogger).log` 直调（0xad58c0）的 level/format 实参 Ghidra 渲染不全——语义=记录 trace 字符串（置信 B）。
2. `middleware` 结构体字段全表、`checkApikeyLimit` 内部限流算法（QPS/窗口）→ B3。
3. `codeText` 全表内容 = MOD-012 code 包（B1 未决项延续）。
4. FreqLimit 具体注册 URL（MOD-010 批次补证；P05 路由证据已锚定链序）。

## 证据分级
E1 运行时类型/接口元数据（Context 73 方法全表、5 个类型名解码）；E2 asm/反编译逐坐标；E3 DB 调用边
（checkApikeyLimit/getCompletionTraceLogData/NewLogger）；E5 asm+反编译+元数据三方一致。
