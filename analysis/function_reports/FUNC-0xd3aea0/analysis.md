# FUNC-0xd3aea0 — `openai_model_repo.(*repo).GetEmbeddingResult`（OpenAI embeddings 端点仓储）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetEmbeddingResult(c gin_core.Context, model string, input interface{}) (bert_model_entity.OpenaiEmbeddingsResponse, error, int)`（DWARF prototype + from_rtti_method 双源一致） |
| 源位 | repo_result.go:525（DWARF decl；/go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:525） |
| 指令数 | 560（entry 0xd3aea0，排他端 0xd3bb87=末条指令 `JMP 0xd3aea0`@0xd3bb82+5B（funcs_full.tsv end 列）；asm 头部 body_end(excl) 标签 0xd3bb86 恒小 1，P06-CAL 已定性禁用），body 0xce7=3303B；master pclntab 槽位 0xd3aea0..0xd3bba0=3328B 含对齐填充，两口径并存 |
| 槽位注记 | 下一 pclntab 槽位=FUNC-0xd3bba0 |
| 入边 | 0 条 CALL_DIRECT（call_graph_determined.jsonl 无 `"to": "0xd3aea0"`）；调用方经 Repo 接口 itab 动态派发 |
| 出边 | 53 条全 CALL_DIRECT（DB）：newobject×5、convT/convTstring、json.Marshal/Unmarshal、log.Error×3、log.NewLogger、zap SugaredLogger.Info、errors.Wrap×2、errors.callers、intid.PromptTokensInt、getFreeEndpoint、getDomain、concatstring2、NewBeegoRequestWithCtx、BeegoHTTPRequest.Body/Bytes、textproto.CanonicalMIMEHeaderKey×2、mapassign_faststr×2、growslice、typedslicecopy、slicebytetostring、gcWriteBarrier 系列、morestack |

接口归属（E5，ELF 数据直读+DWARF）：itab @0x1b06ae8 {inter=0x1021ac0=`openai_model_repo.Repo`（9 方法：DeleteFile/GetEmbeddingResult/GetImagesGenerationsResult/GetResult/GetResultNotStream/ListFiles/RetrieveFile/RetrieveFileContent/UploadFile）, _type=0x1076700=*repo}，`fun[1]=0xd3aea0`（fun[] 基址 0x1b06b00）。服务层经 `Repo` 接口调用本方法（服务层批次另行登记）。

## 语义（伪源码重建；asm 逐坐标 + 伪代码 + ELF 字符串直读三方一致，E5）
```go
func (r *repo) GetEmbeddingResult(c Context, model string, input interface{}) (OpenaiEmbeddingsResponse, error, int) {
    response := new(bert_model_entity.OpenaiEmbeddingsResponse)      // 0xd3af32 LEA 0x1046a60(类型) → 0xd3af39 newobject
    param := bert_model_entity.EmbeddingsBertParam{Model: model, Input: input} // 栈 32B @RSP+0x158，0xd3af58-0xd3af90 填充
    paramJson, err := json.Marshal(param)                            // 0xd3afa7 convT(0x40fac0, 类型 0xff5900) → 0xd3afb6 Marshal(0x521c60)
    if err != nil {
        log.Error(c, "post openai embeddings marshal param err", err.Error()) // 0xd3b078；串头 0x1af5640→0x1120217(40B)
        return *response, errors.Wrap(err, "post openai embeddings marshal param err"), 10207 // Wrap 0xd3b096(0xa57240) 串 0x1120217 len 0x28；code 0x27df @0xd3b136
    }
    maxToken := intid.PromptTokensInt(c)                             // 0xd3b173 (0xd1a520)；返回值仅透传 getFreeEndpoint 第4参
    apiBase, apiKey, _ := r.getFreeEndpoint(c, model, maxToken)      // 0xd3b1a3；返回 (Channel, ApiBase, ApiKey[rand])，Channel(~r0) 本函数未消费
    api := r.getDomain(c, "openai_model", model) + "/v1/embeddings"  // 0xd3b1e2 scene=0x10fa73d/0xc → 0xd3b1f6 getDomain(0xd33f40)；0xd3b1fe 路径 0x10fc69f/0xe → 0xd3b20f concatstring2(0x459480)
    log.NewLogger(c).Info("request openai embeddings api ", api, apiBase) // 0xd3b231 NewLogger(0xd1b960)；串头 0x1af5650→'request openai embeddings api '(30B, 尾空格)；Info 0xd3b2e1 (0xad4940, 3 参数)
    req := httplib.NewBeegoRequestWithCtx(context.Background(), api, "POST") // ctx={0x1b007b0 backgroundCtx itab, 0x2298dc0 zerobase} 0xd3b2e8-0xd3b2ef；"POST"=0x10e9ef7/4 @0xd3b303；0xd3b310 (0xd08240)
    req.Body(paramJson)                                              // 0xd3b334 convTslice → 0xd3b346 Body(0xd08580)
    req.Header("Content-Type", "application/json")                   // CanonicalMIMEHeaderKey("Content-Type"@0x10f9b9d) 0xd3b36a/0xd3b371(0x741300)；mapassign 内联 @0xd3b4e0(0x417e60)；值 "application/json"@0x10fe188/0x10
    req.Header("Authorization", "Bearer "+apiKey)                    // concatstring2("Bearer "@0x10f3cdc/7, apiKey) 0xd3b40f/0xd3b460；"Authorization"@0x10fabe4/0xd @0xd3b453
    req.Setting.ConnectTimeout = 5e9; req.Setting.ReadWriteTimeout = 5e9 // 5 秒（纳秒立即数，beego setting 字段写）
    req.AddFilter(httplib_filter.NewPrometheusBuilder(api, "openai_embeddings")) // 闭包对象 0xd3b549(0xfd9fe0)+FilterChain_fm=0xd257c0 @0xd3b55d+{F,R}类型 0xff3100 @0xd3b567；Module="openai_embeddings"@0x11001c0/0x11 @0xd3b5aa；growslice 0xd3b629+typedslicecopy 0xd3b680 内联 append FilterChains
    res, err := req.Bytes()                                          // 0xd3b6e2 (0xd0a560)
    if err != nil {
        log.Error(c, "openai embeddings api err", err.Error(), input) // 0xd3b7e0；串头 0x1af5660→0x110a977(25B)；args[2]=input 原样透传（eface tab/data）
        return *response, errors.Wrap(err, "openai embeddings api err"), 10208 // Wrap 0xd3b800 串 0x110a977/0x19；code 0x27e0 @0xd3b8a0
    }
    if err := json.Unmarshal(res, response); err != nil {            // 0xd3b8c8 LEA 0xf20ba0(*OpenaiEmbeddingsResponse) → 0xd3b8d7 Unmarshal(0x51b400)
        log.Error(c, "unmarshal openai embeddings response err res:", string(res)) // 0xd3b976；串头 0x1af5670→0x1125b6c(45B, '...err res:')
        return *response, errors.New("unmarshal openai embeddings response err"), 10209 // pkg/errors fundamental 内联：callers 0xd3b980(0xa58220)+newobject 0xd3b994(0x1005b80)+串 0x112023f/0x28 @0xd3b9a1；code 0x27e1 @0xd3ba76
    }
    return *response, nil, 0
}
```
- 三个错误路径返回值均为刚 newobject 的零值 `*response`（解引用返回），error 经 github.com/pkg/errors 包装（Wrap 带 err；尾路径 errors.New 自带 callers 栈）。
- `EmbeddingsBertParam`（32B，DWARF @0x1722ab）：`Model string @0`、`Input interface{} @16`。JSON 字段名是否带 tag DWARF 不携带，P07 重建需标注假设（未决）。
- `OpenaiEmbeddingsResponse`（72B，DWARF @0x176e55）：`Data []OpenaiEmbeddingsData @0`（元素 48B：Embedding @0 / Index @24 / Object @32）、`Model string @24`、`Object string @40`、`Usage OpenaiEmbeddingsUsage @56 {PromptTokens int @0, TotalTokens int @8}`。
- 返回码整数：成功 0；10207(marshal)/10208(request)/10209(unmarshal)（0x27df/0x27e0/0x27e1 立即数逐址钉扎）。

## 端点/协议语义
- 请求：`POST {getDomain(c,"openai_model",model)}/v1/embeddings`（路径常量 0x10fc69f 14B，ELF 直读 `/v1/embeddings`）。domain 由 getDomain 按 intid 私有网判定 + admManageApi.GetModelRoute 路由表选择（getDomain 语义归组 a，本函数仅记录调用契约：scene="openai_model"@0x10fa73d 12B）。
- 鉴权：`Authorization: Bearer <apiKey>`，apiKey 取自 `getFreeEndpoint` 返回的 `ApiKey[rand.Intn(2)]`（oneapi 渠道池，见 FUNC-0xd36e80）。
- 请求体：`json.Marshal(EmbeddingsBertParam{Model, Input})`；响应体按 `OpenaiEmbeddingsResponse` 反序列化。
- 超时：固定 ConnectTimeout=ReadWriteTimeout=5s（beego setting；区别于 images 族的 600s 可配超时）。
- 观测：zap Info 请求日志（api、apiBase）；错误统一 log.Error(c, msg, ...)；Prometheus filter（module="openai_embeddings"@0x11001c0 17B，ELF 直读）。

## 并发面
- 无 goroutine/channel/defer；请求对象、response、参数结构均为调用栈局部；getFreeEndpoint 内两张 map 亦为调用栈局部（FUNC-0xd36e80 内联 makemap + fastrand hash0 实证），本函数无跨调用可变共享状态。静态无竞争嫌疑（P10 无候选）。
- `c`（gin Context）向下传给 log/intid/getFreeEndpoint/getDomain，接口按只读消费对待（推断，intid 内部未逐个验证）。

## 未决项
1. 调用方为服务层经 `Repo` 接口（itab 0x1b06ae8）动态调用，具体调用点在服务模块批次登记（跨批次依赖）。
2. `EmbeddingsBertParam`/`OpenaiEmbeddingsResponse` 的 json tag DWARF 不含，重建字段名（默认导出名 vs tag）待 P07 结合响应样例定。
3. `getDomain` 内部路由表语义（admManageApi.GetModelRoute）归组 a FUNC-0xd33f40 报告，本报告不重复。
4. `intid.PromptTokensInt` 返回值作为 maxToken 传入 getFreeEndpoint 后未被消费（getFreeEndpoint 侧实证，见该函数报告）——该调用链的实际计费/限流效果待 intid 模块（MOD-006）报告交叉确认。

## 证据分级
E1 ELF 字符串/符号（路径、Bearer、场景串、Prometheus module、itab/类型描述符）；E2 asm/伪代码逐坐标；E3 DB 调用边（出 53 条、入 0 条）；E5 DWARF 结构 + ELF 数据段直读（itab fun[1]、gostr 串头 {ptr,len}）交叉验证。
