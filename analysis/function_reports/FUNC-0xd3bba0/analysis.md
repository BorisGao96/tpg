# FUNC-0xd3bba0 — `openai_model_repo.(*repo).GetImagesGenerationsResult`（OpenAI images/generations 端点仓储）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetImagesGenerationsResult(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)`（DWARF prototype + from_rtti_method 双源一致） |
| 源位 | repo_result.go:561（DWARF decl） |
| 指令数 | 536（entry 0xd3bba0，排他端 0xd3c859=funcs_full.tsv end 列；asm 头部 body_end(excl) 0xd3c858 恒小 1 禁用），body 0xcb9=3257B；pclntab 槽位 0xd3bba0..0xd3c860=3264B 含对齐填充，两口径并存 |
| 槽位注记 | 下一槽位=FUNC-0xd3c860 |
| 入边 | 0 条 CALL_DIRECT；经 Repo 接口 itab 派发（itab @0x1b06ae8 fun[2]=0xd3bba0 @0x1b06b10，inter=*openai_model_repo.Repo @0x1021ac0） |
| 出边 | 58 条全 CALL_DIRECT（DB）：log.NewLogger×2、zap Info×2、getFreeEndpoint、getDomain、concatstring2、config.GetCnf、context.WithTimeout、NewBeegoRequestWithCtx、Body、Bytes、StatusText、strings.Index、fmt.Sprintf×2、log.Error×2、errors.Wrap×2、mapaccess2_faststr、duffzero/duffcopy、growslice、typedslicecopy、convTstring、slicebytetostring、gcWriteBarrier 系列、morestack |

## 语义（伪源码重建；asm 逐坐标 + 伪代码 + ELF 直读三方一致，E5）
```go
func (r *repo) GetImagesGenerationsResult(c Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
    log.NewLogger(c).Info("get openai images generations params:", string(modelParam)) // 0xd3bc40 NewLogger；串头 0x1af5680→0x111c040(37B)；Info 0xd3bcc8(0xad4940, 2 参数)
    apiBase, apiKey, _ := r.getFreeEndpoint(c, modelType, ?)         // 0xd3bcf8；本调用点 R8(maxToken) 实参来源见 asm 0xd3bcex（返回 (Channel, ApiBase, ApiKey[rand])，Channel 未消费）
    api := r.getDomain(c, "openai_model", modelType) + "/v1/images/generations" // 0xd3bd3d scene=0x10fa73d/0xc；0xd3bd51 getDomain；0xd3bd59 路径 0x1106a56/0x16；0xd3bd6a concatstring2
    log.NewLogger(c).Info("request openai images generations api ", api, apiBase) // 0xd3bd8f；串头 0x1af5690→0x111d926(38B, 尾空格)；Info 0xd3be45 (3 参数)
    cfgContent, err := config.GetCnf()                               // 0xd3be6a duffzero 512B → 0xd3be73 GetCnf(0xd17160, 返回 (configs.ConfigExtCnfFile 值, error)，DWARF @0x81155d) → duffcopy×2
    timeout := 600                                                   // 0xd3bebe/0xd3bef1 默认 0x258
    if err == nil {                                                  // TEST RAX,RAX @0xd3beb9（RAX=err.tab）
        if v, ok := cfgContent.ConstCfg["openai_model_images_generations_timeout"]; ok && v >= 1 { // ConstCfg map[string]int @ConfigExtCnfFile+248（DWARF @0x16bb79）；键 0x111f043/0x27 @0xd3bed4；mapaccess2 0xd3bee0(0x417a80)
            timeout = v
        }
    }
    ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second) // 0xd3befd/0xd3bf04 backgroundCtx；IMUL 0x3b9aca00 @0xd3bef6；WithTimeout 0xd3bf0b (0x53ea60)
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")          // 0xd3bf30 "POST"=0x10e9ef7/4；0xd3bf40 (0xd08240)
    req.Body(modelParam)                                             // 0xd3bf65 convTslice → 0xd3bf80 Body(0xd08580)
    req.SetTransport(modelTransport)                                 // 0xd3bf85 MOV RDX,[0x2262b38](symtab 全局 modelTransport, .bss 8B, init 初始化)；0xd3bf8c LEA RSI,[0x1af7200]=静态 itab(net/http.Transport→http.RoundTripper)；存 setting.Transport{tab@+0x58, data@+0x60}（带写屏障 0xd3bfa2）
    req.Header("Content-Type", "application/json")                   // 0xd3bfd5 Canonical(0x10f9b9d)；值 "application/json"
    req.Header("Authorization", "Bearer "+apiKey)                    // 0xd3c084 "Bearer "@0x10f3cdc/7 → 0xd3c0a0 concat；"Authorization"@0x10fabe4 @0xd3c0ce
    req.AddFilter(httplib_filter.NewPrometheusBuilder(api, "openai_images_generations")) // 0xd3c1ad 闭包(0xfd9fe0+0xd257c0+0xff3100)；Module 0x110a990/0x19 @0xd3c20a；growslice 0xd3c289+typedslicecopy 0xd3c2e0
    res, err := req.Bytes()                                          // 0xd3c342 (0xd0a560)
    if err == nil {
        cancel()                                                     // 间接 CALL RDX @0xd3c429
        return res, nil, 0                                           // RawMessage=res 原样返回
    }
    if strings.Index(err.Error(), http.StatusText(429)) < 0 {        // 0xd3c380 StatusText(0x7b6660, code 0x1ad=429)；0xd3c3a0 strings.Index(0x515200)
        log.Error(c, "get openai images generations error:", err.Error()) // 0xd3c6a0；串头 0x1af56a0→0x111a90c(36B)
        cancel()                                                     // CALL RDX @0xd3c600
        return nil, errors.Wrap(err, "get openai images generations error"), 10702 // Wrap 0xd3c6c1 串 0x1118f23/0x23；code 0x29ce @0xd3c6eb
    }
    msg := fmt.Sprintf("%s gpu busy", modelType)                     // 0xd3c3e3/0xd3c530 格式串 0x10f9367/0xb；Sprintf 0xd3c400/0xd3c54c(0x5001c0)
    log.Error(c, msg, err.Error())                                   // 0xd3c4f6 (2 参数)
    cancel()                                                         // CALL R8 @0xd3c5b0
    return nil, errors.Wrap(err, msg), 10701                         // Wrap 0xd3c567；code 0x29cd @0xd3c591
}
```
- 与 GetEmbeddingResult 的关键差异：①返回 `json.RawMessage`（res 原样透传，不 Unmarshal）；②带 context.WithTimeout 超时（可配，默认 600s）且每条返回路径显式 cancel()；③使用包级 `modelTransport`（symtab 31437：0x2262b38，8B 指针，.bss；由模块 init FUNC-0xd40920 初始化）替代默认传输；④对 429（"Too Many Requests"）错误文本做专判，映射不同返回码。
- 返回码：成功 0；10702（一般请求错误，0x29ce）；10701（429/gpu busy，0x29cd）。
- `ConfigExtCnfFile`（512B）字段 `ConstCfg map[string]int @248`（DWARF @0x16bb79→typedef map[string]int @0x9a0ba）；键 `openai_model_images_generations_timeout`（0x111f043 39B，ELF 直读）。
- `config.GetCnf()` 签名 `func GetCnf() (configs.ConfigExtCnfFile, error)`（DWARF @0x81155d：~r0=*ConfigExtCnfFile typedef 值 512B 栈返回，~r1=error；err!=nil → 直接默认 600）。

## 端点/协议语义
- 请求：`POST {getDomain(c,"openai_model",modelType)}/v1/images/generations`（路径常量 0x1106a56 22B `/v1/images/generations`，ELF 直读）。
- 鉴权：`Authorization: Bearer <apiKey>`（getFreeEndpoint oneapi 渠道池随机键）。
- 请求体：`modelParam`（json.RawMessage）原样作为 body；Content-Type: application/json。
- 超时：`ConstCfg["openai_model_images_generations_timeout"]`（秒），缺省/非正/GetCnf 出错均回退 600s；同时走自定义 Transport。
- 错误分类：err.Error() 文本含 `http.StatusText(429)`（"Too Many Requests"）→ 10701（gpu busy 语义，消息 `"<modelType> gpu busy"`）；否则 10702。
- 观测：两次 Info（入参、请求 api+apiBase）；Prometheus module="openai_images_generations"@0x110a990 25B（ELF 直读）。

## 并发面（P10 候选）
- **包级共享 `modelTransport`（@0x2262b38）被并发请求复用**：init 初始化后只读使用；`*http.Transport` 按标准库文档并发安全 → 静态嫌疑低，但列为 P10 动态验证候选（并发 images 请求下的连接池行为）。
- `cancel()` 三路径均显式调用，无 defer 泄漏路径（200/10701/10702 三处 CALL 钉扎）。
- 无 goroutine/channel 自建；getFreeEndpoint/getDomain 内部状态均调用栈局部。

## 未决项
1. 服务层调用点经 Repo 接口（跨批次）；2. `modelTransport` 的初始化参数（代理/超时/Dialer）在 init（FUNC-0xd40920，组 a）报告展开；3. 429 判定依赖上游错误文本包含 "Too Many Requests"——beego Bytes() 对非 2xx 是否返回含状态文本的 err 待 P10 隔离验证；4. getFreeEndpoint 第 4 参 maxToken 本调用点实参值（asm 0xd3bcex 区域）因该参数整体未被消费而语义无效（见 FUNC-0xd36e80 未决项）。

## 证据分级
E1 ELF 字符串/symtab（路径、超时键、Prometheus module、modelTransport 符号、itab）；E2 asm/伪代码逐坐标；E3 DB 调用边（出 58、入 0）；E5 DWARF（GetCnf 签名、ConfigExtCnfFile.ConstCfg @248）+ ELF 直读（串头 {ptr,len}）交叉。
