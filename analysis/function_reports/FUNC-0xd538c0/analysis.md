# FUNC-0xd538c0 — `so_model_repo.(*repo).GetResultNotStream.func1`（backoff.RetryNotify 操作闭包：单次 HTTP POST + Body 落盘）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func() error`（DWARF 原型：GetResultNotStream.func1(error ~r0)——Ghidra 把返回 error 误读为入参；closure 10 词捕获：{fn@0, timeout@+1, api{ptr,len}@+2/+3, modelParam{ptr,len,cap}@+4/+5/+6, c.tab@+7, c.data@+8, &res@+9}，与父装配逐槽一致） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:305（DWARF decl_line 305 与 pcfile 一致） |
| 指令数 | 365（entry 0xd538c0，排他端 0xd5407b，body 1979B=0x7BB；asm 头部标签 0xd5407a 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=1984（=0x7C0，pclntab 槽位口径 entry..next entry 0xd54080，含对齐填充 5B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：funcval+捕获由 FUNC-0xd51d00 @0xd524ca（duffzero 80B=10 词捕获块实测）装配后经 backoff.RetryNotify（0xd5258a CALL 0xd2c960）以 operation funcval 间接调用——如实声明 |
| 出边 | 直呼 35 条（关键坐标）：0xd53961 context.WithTimeout / 0xd5398d NewBeegoRequestWithCtx / 0xd539ac convTslice + 0xd539c3 BeegoHTTPRequest.Body / 0xd53a1a Canonical("Content-Type") / 0xd53a6e mapassign / 0xd53ac0 intid.RequestIdString / 0xd53af4 Canonical("sid") / 0xd53b65 mapassign / 0xd53bba/0xd53bd8 newobject(PrometheusBuilder×2) / 0xd53c8d growslice / 0xd53ce0 typedslicecopy / 0xd53d37 BeegoHTTPRequest.getResponse / 0xd53dcb MIMEHeader.Get("infer_pod_ip") / 0xd53e20 convI2I / 0xd53e2d io.ReadAll / 0xd53f07/0xd53f91 http.StatusText / 0xd53f4d/0xd53fd8 fmt.Errorf / 0xd54071 morestack.abi0；间接 9 条：0xd53e00 CALL RDX（resp.Body.fun[0]=Close 直调，200 检查分支）、0xd53e7b/0xd53ec8 CALL RAX（open-coded defer func1.1=Body.Close 内联展开）、0xd53e8d CALL RAX（err.Error()）、0xd53eda CALL RAX（同）、0xd53efc/0xd53f72/0xd53ffd CALL RCX（cancel funcval）、0xd54038 CALL RAX（c.Set itab fun） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:305
func() error {
    ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second)  // 0xd53961 CALL WithTimeout（timeout 捕获@[DX+1]）
    defer cancel —— 非 defer：三路退出显式 CALL（0xd53efc/0xd53f72/0xd53ffd CALL RCX，[RSP+0x10]=cancel funcval）
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")        // 0xd5398d CALL（"POST" 4B @0x10e9ef7）
    req.Body(modelParam)                                           // 0xd539ac convTslice(modelParam 捕获@+4..+6)；0xd539c3 CALL 0xd08580
    req.Setting.Transport = http.DefaultTransport                  // 全局 @0x22426d0 → req.Setting（写屏障 0xd539e3）
    req.req.Header["Content-Type"] = []string{"application/json"}  // 0xd53a1a Canonical；0xd53a33 newobject([1]string)；0xd53a6e mapassign（16B @0x10fe188）
    req.req.Header["sid"] = []string{intid.RequestIdString(c)}     // 0xd53ac0 CALL RequestIdString；0xd53af4 Canonical("sid")；0xd53b65 mapassign
    builder := &httplib_filter.PrometheusBuilder{Api: api, Module: "so_model_not_stream"}   // 0xd53bba/0xd53bd8 newobject；Module 19B @0x1102823 直读
    req.Setting.FilterChains = append(req.Setting.FilterChains, builder.FilterChain)        // 0xd53c8d growslice + 0xd53ce0 typedslicecopy（FilterChain 0xf84820）
    resp, err := req.getResponse()                                 // 0xd53d37 CALL 0xd09920（非 Bytes：需要 Response 对象）
    if err != nil { cancel(); return err }                         // 0xd53e7b CALL RAX=err.Error()?? — 0xd53d37 后 0xd53dcb 起为 Body 分支；err 路径 0xd53efc cancel + return（错误值直接透传）
    if resp.Body == nil {
        cancel(); return fmt.Errorf("body empty:%s", http.StatusText(resp.StatusCode))  // 0xd53f07 StatusText；0xd53f4d fmt.Errorf（13B 格式串 "body empty:%s"）
    }
    if resp.StatusCode != 200 {
        resp.Body.Close()                                          // 0xd53e00 CALL RDX=[Body.tab+0x18]（fun[0]=Close，直调非 defer）
        cancel(); return fmt.Errorf("http code not 200: %s", http.StatusText(resp.StatusCode))  // 0xd53f91/0xd53fd8（21B "http code not 200: %s"）
    }
    podIp := resp.Header.Get("infer_pod_ip")                       // 0xd53dcb CALL MIMEHeader.Get（12B @0x10f... infer_pod_ip 头）
    c.Set("infer_pod_ip", podIp)                                   // 0xd54038 CALL RAX（c itab fun 槽=Set；0xd53dd0 convTstring）
    defer func(){ resp.Body.Close() }()                            // func1.1（FUNC-0xd54080）open-coded defer 注册点（funcval 槽 local_30）
    body, err := io.ReadAll(io.Reader(resp.Body))                  // 0xd53e20 convI2I(io.Reader)；0xd53e2d CALL 0x481b20
    *res = body                                                    // 0xd53e50 区：写回捕获槽 &[DX+9]→父帧 res []byte 三词（写屏障 0xd53e50 gcWriteBarrier2）
    cancel()
    return err                                                     // ReadAll 的 err 透传（nil 或读错误，触发上层 backoff 判定）
}
```
- 退出路径与 cancel/Close 对齐表（逐坐标）：getResponse err→cancel@0xd53efc；Body nil→cancel@0xd53f72；非 200→Close@0xd53e00+cancel@0xd53ffd；ReadAll 两路→defer func1.1 内联@0xd53e7b/0xd53ec8+cancel（同块）。
- "http code not 200" 与 "body empty" 错误均触发上层 GetResultNotStream 的 429/context canceled 判定（父报告）。
- 0xd54038 的 Set：itab fun 槽偏移 0x170（与父函数各 Set 同槽，gin-core.Context.Set）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 超时上下文 | 0xd53961 CALL 0x53ea60（timeout 捕获槽 ×1e9 由父侧 IMUL/SAR 序内联，0xd50400 区同构） |
| getResponse（非 Bytes） | 0xd53d37 CALL 0xd09920 |
| infer_pod_ip | 0xd53dcb CALL 0x73ebc0；c.Set 0xd54038 |
| Body 落盘 | 0xd53e2d io.ReadAll；0xd53e50 写回 *res 三词 |
| fmt.Errorf 格式串 | "body empty:%s"(13B)/"http code not 200: %s"(21B)（ELF 直读于伪代码标注地址 0x10f... 区） |
| open-coded defer | funcval 槽 local_30=0xd54080（FUNC-0xd54080 报告） |

## 并发面（Go 专项）
本闭包在 backoff.RetryNotify 的调用方 goroutine 内同步执行（MOD-038：RetryNotify 无独立 goroutine 时由调用方驱动；StopBackOff 策略=单次尝试，父函数装配 itab @zerobase）。无锁/channel；两个 defer 形态：cancel=显式调用（非 defer）、Body.Close=open-coded defer+一处直调。共享可变状态：*res 写回父帧——backoff 单次尝试下写者唯一，无静态竞争；若未来 Retry 次数>1 则每次重写 res（同 goroutine 顺序写，仍无竞争）。P10 候选：无。

## 未决问题
1. infer_pod_ip 响应头为 fork 特有（MOD-038 已记 fork 差异），其消费方（C.Set→后续日志/路由）属 P08 观察。
2. backoff.StopBackOff 使 RetryNotify 实际单次执行——"retry" 命名与实际行为的落差属源码形态事实，不推断意图。

## 证据分级
E1 symtab（getResponse/convI2I/io.ReadAll/fmt.Errorf/backoff.RetryNotify）；E2 asm/伪代码逐坐标（365 指令）；E3 DB 出边 35 条 DETERMINED 逐坐标；E5 ELF 直读（"POST"/"application/json"/Module 19B/两格式串）+ 父函数捕获块 80B duffzero 实测互证。
