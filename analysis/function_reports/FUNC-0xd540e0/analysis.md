# FUNC-0xd540e0 — `so_model_repo.(*repo).GetModerationResult`（内容审核模型调用）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetModerationResult(c gin-core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)`（DWARF 原型+from_rtti_method 同形；方法表 *so_model_repo.repo @0xfdf7e0） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:442（DWARF decl_line 442 与 pcfile 一致） |
| 指令数 | 318（entry 0xd540e0，排他端 0xd547e7，body 1799B=0x707；asm 头部标签 0xd547e6 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=1824（=0x720，pclntab 槽位口径 entry..next entry 0xd54800，含对齐填充 25B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED：Repo 接口方法（go:itab.*so_model_repo.repo,so_model_repo.Repo @0x1b00a50），调用方经 itab 动态分发——如实声明 |
| 出边 | 直呼 32 条：0xd54140 log.NewLogger / 0xd5418f slicebytetostring + 0xd54194 convTstring / 0xd541c8 zap.Info / 0xd541f9 getDomain(FUNC-0xd4f380) / 0xd54242 concatstring3 / 0xd54285 concatstring4 / 0xd542a7 convTstring + 0xd542d9 c.Set（CALL RDX 0x170 槽）/ 0xd542eb NewLogger / 0xd54369 zap.Info / 0xd54398 NewBeegoRequestWithCtx / 0xd543c0 convTslice + 0xd543d7 BeegoHTTPRequest.Body / 0xd54402 Canonical("Content-Type") / 0xd54420 newobject([1]string) / 0xd54460 mapassign / 0xd544da/0xd544f8 newobject(PrometheusBuilder×2) / 0xd545b3 growslice / 0xd54607 typedslicecopy / 0xd54664 BeegoHTTPRequest.Bytes / 0xd546b1 newobject([2]interface{}) / 0xd546e3 convTstring / 0xd54733 log.Error / 0xd54751 errors.Wrap / 0xd547b5 morestack.abi0；间接 2 条：0xd542d9 CALL RDX（c.Set "real_model"）、0xd54698 CALL RCX（err.Error()） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:442
func (r *repo) GetModerationResult(c core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
    log.NewLogger(c).Info("get moderation result params:", string(modelParam))   // 0xd54140/0xd541c8（静态头 0x1af4370→29B 直读）
    domain, path2 := getDomain(c, "so_model", modelType)    // 0xd541f9 CALL 0xd4f380（"so_model" 8B @0x10f5b77）
    api := domain + "/360?model=" + modelType               // 0xd54242 concatstring3（11B @0x10f9372 直读="/360?model="）
    if path2 != "" {                                        // 0xd5424c TEST（getDomain 第二返回值）
        api = domain + path2 + "?model=" + modelType        // 0xd54285 concatstring4（"?model=" 7B @0x10f4270）
    }
    c.Set("real_model", modelType)                          // 0xd542a7/0xd542d9（10B key @0x10f8222）
    log.NewLogger(c).Info("get moderation result api:", api)   // 0xd542eb/0xd54369（静态头 0x1af4380→26B）
    req := httplib.NewBeegoRequestWithCtx(context.Background(), api, "POST")   // 0xd54370-0xd54398（backgroundCtx itab 0x1b007b0 + zerobase 0x2298dc0；"POST" 4B）
    req.Body(modelParam)                                    // 0xd543c0 convTslice + 0xd543d7 CALL 0xd08580
    req.req.Header["Content-Type"] = []string{"application/json"}   // 0xd54402 Canonical（12B）/0xd54420 newobject（16B @0x10fe188）/0xd54460 mapassign
    req.Setting.ConnectTimeout = 20000000000                // 0xd544a3 MOV RCX,0x4a817c800（20s）→ [req.Setting+0x38]
    req.Setting.ReadWriteTimeout = 180000000000             // 0xd544b9 MOV RCX,0x29e8d60800（180s）→ [+0x40]
    builder := &httplib_filter.PrometheusBuilder{Api: api, Module: "moderation_result_not_stream"}   // 0xd544da/0xd544f8 newobject；Module 28B @0x110e873 直读
    req.Setting.FilterChains = append(req.Setting.FilterChains, builder.FilterChain)   // 0xd545b3 growslice + 0xd54607 typedslicecopy（FilterChain 0xf84820）
    rst, err := req.Bytes()                                 // 0xd54664 CALL 0xd0a560；0xd54669 TEST RDI
    if err != nil {
        log.Error(c, "get moderation result api err", err.Error())   // 0xd54698 CALL RCX=[RDI+0x18]；0xd546b1 newobject([2]interface{} 0xf4c320)；静态头 0x1af4390→29B；0xd54733 log.Error
        return rst, errors.Wrap(err, "get moderation result api err"), 10162   // 0xd54751 Wrap（29B @0x110fe9d）；返回 {RAX=rst.array,RBX=rst.len,RCX=rst.cap, err, 0x27b2}——错误时仍回传原始字节（0xd54738/0xd5473d 区装载）
    }
    return rst, nil, 0                                      // 0xd5477d-0xd54784：RDI/RSI/R8 全零（RawMessage 零值? — 注意：成功路径 RAX/RBX/RCX 保持 Bytes 返回的 rst 三词）→ 成功返回 {rst, nil, 0}
}
```
- 与同包另两方法的差异（单函数内事实）：无 GetModelConfig 调用、无 mod_glm 替换链、无超时配置表读取——固定 20s/180s 双超时常量（0x4a817c800/0x29e8d60800 逐字直读）；响应不做 Unmarshal，原样回传字节。
- 成功路径返回 rst=Bytes() 原始响应体；错误路径返回 rst=可能的部分字节 + Wrapped err + 码 10162（0x27b2）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| api 路径常量 | "/360?model=" 11B @0x10f9372；"?model=" 7B @0x10f4270（ELF 直读） |
| 双超时常量 | 0xd544a3 MOV RCX,0x4a817c800；0xd544b9 MOV RCX,0x29e8d60800 |
| Module tag | "moderation_result_not_stream" 28B @0x110e873 |
| 静态日志头 | 0x1af4370→{0x110fe80,29}/0x1af4380→{0x110ba37,26}/0x1af4390→{0x110fe9d,29}（ELF 头直读） |
| 错误码 | 0xd54761 MOV R8D,0x27b2（10162） |
| 错误时回传 rst | 0xd54738 MOV RAX,[RSP+0x98]/0xd5473d MOV RBX,[RSP+0x48] |

## 并发面（Go 专项）
无 goroutine/channel/锁/defer（318 条指令逐查）；同步 beego httplib 请求，超时由 Setting.ConnectTimeout/ReadWriteTimeout 显式设定（无 context 超时——context.Background()）。无共享可变状态，静态无竞争嫌疑。P10 候选：无。

## 未决问题
1. 审核响应体的消费方（service 层）与 getDomain 第二返回值 path2 的实际取值（恒 ""，见 FUNC-0xd4f380）——分支为死路径形态，如实记录不删除。
2. 固定 20s/180s 与可配置 TimeoutConfig 的口径不一致属源码事实，是否需统一留 P08 配置映射评审。

## 证据分级
E1 symtab（NewBeegoRequestWithCtx/Body/Bytes/log.NewLogger/errors.Wrap）；E2 asm/伪代码逐坐标（318 指令）；E3 DB 出边 32 条 DETERMINED 逐坐标；E5 ELF 直读（路径/键/超时常量/静态日志头）+ getDomain 返回值语义互证。
