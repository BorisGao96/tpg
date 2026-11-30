# FUNC-0xd3c860 — `openai_model_repo.(*repo).UploadFile`（multipart 文件上传→Moonshot /v1/files）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) UploadFile(c gin_core.Context, purpose string, fileInfo mime/multipart.File, fileHeader *mime/multipart.FileHeader) (json.RawMessage, error, int)`（DWARF prototype + from_rtti_method 双源一致） |
| 源位 | repo_result.go:598（DWARF decl） |
| 指令数 | 730（entry 0xd3c860，排他端 0xd3d89f=funcs_full.tsv end 列；asm 头部 body_end(excl) 0xd3d89e 恒小 1 禁用），body 0x103f=4159B；pclntab 槽位 0xd3c860..0xd3d8a0=4160B 含对齐填充，两口径并存 |
| 槽位注记 | 下一槽位=FUNC-0xd3d8a0（UploadFile.func2） |
| 入边 | 0 条 CALL_DIRECT；经 Repo 接口 itab 派发（itab @0x1b06ae8 fun[8]=0xd3c860 @0x1b06b40） |
| 出边 | 86 条全 CALL_DIRECT（DB，全组最多）：log.NewLogger、zap Info、randomBoundary、multipart.Writer.WriteField/CreateFormFile/Close/FormDataContentType、filepath.Base、io.CopyBuffer、io.ReadAll×2、http.NewRequestWithContext、http Client.do、StatusText、CanonicalMIMEHeaderKey×2、mapassign_faststr×2、growslice、errors.Wrap×5、errors.callers、log.Error×5、deferprocStack×2、deferreturn×5、convI2I×3、duffcopy、morestack |

## 语义（伪源码重建；asm 逐坐标 + 伪代码 + ELF 直读三方一致，E5）
```go
func (r *repo) UploadFile(c Context, purpose string, fileInfo multipart.File, fileHeader *multipart.FileHeader) (json.RawMessage, error, int) {
    // purpose 参数全程未消费（entry 仅保存 RBX/RCX/R8/R9/R10，RDI/RSI 不 spill → 编译器判定死参数）
    log.NewLogger(c).Info("get moonshot file upload params : ", fileHeader.Filename) // 0xd3c8da NewLogger(0xd1b960)；串头 0x1af56b0→0x1117950(34B)；Filename 经 convTstring 0xd3c929；Info 0xd3c960(0xad4940)
    payload := new(bytes.Buffer)                                     // 0xd3c965 LEA 0x100a7e0 → 0xd3c96c newobject
    writer := multipart.NewWriter(payload)                           // 0xd3c97a randomBoundary(0x746c80)；0xd3c98c newobject(0x100bda0)；w.tab=静态 itab bytes.Buffer→io.Writer 0x1af6e60 @0xd3c998
    writer.WriteField("purpose", "file-extract")                     // 0xd3ca01 "purpose"@0x10f468a/7；0xd3ca0d "file-extract"@0x10fa761/0xc；0xd3ca19 WriteField(0x747760)——purpose 字段值硬编码，不采用入参 purpose
    part2, err := writer.CreateFormFile("file", filepath.Base(fileHeader.Filename)) // 0xd3ca2d Base(0x53a420)；0xd3ca45 "file"@0x10e9eeb/4；0xd3ca4c CreateFormFile(0x747260)
    if _, err := io.CopyBuffer(part2, fileInfo, nil); err != nil {   // 0xd3ca61 convI2I(io.Reader, 0xfa5aa0)→0xd3ca70(0x40fe80)；0xd3ca98 CopyBuffer(0x481180)；src=fileInfo（R8/R9 入参 iface）
        log.Error(c, "copy file info to part2 error ", err.Error())  // 0xd3cb52；串头 0x1af56c0→0x1111c2b(30B, 尾空格)
        return nil, errors.Wrap(err, "copy file info to part2 error"), 10769 // Wrap 0xd3cb70 串 0x11105dd/0x1d；deferreturn 0xd3cba3；code 0x2a31 @0xd3cb9a
    }
    if err := writer.Close(); err != nil {                           // 0xd3cbe6 Close(0x747820)
        log.Error(c, "file upload writer close error ", err.Error()) // 0xd3cca0；串头 0x1af56d0→0x11130bd(31B)
        return nil, errors.Wrap(err, "file upload writer close error"), 10770 // Wrap 0xd3ccc0 串 0x1111c49/0x1e；deferreturn 0xd3ccf3；code 0x2a32 @0xd3ccea
    }
    client := new(http.Client)                                       // 0xd3cd2e LEA 0x103e120 → 0xd3cd35 newobject
    req, err := http.NewRequestWithContext(context.Background(), "POST", "https://api.moonshot.cn/v1/files", payload) // ctx 0x1b007b0/0x2298dc0 @0xd3cd43；"POST" 0x10e9ef7/4 @0xd3cd4a；URL 0x11148a5/0x20 @0xd3cd56；body itab 0x1af6aa0 @0xd3cd63；0xd3cd79 NewRequestWithContext(0x7a0980)
    if err != nil {
        log.Error(c, "file upload request upload interface new request error ", err.Error()) // 0xd3ce32；串头 0x1af56e0→0x112dc9f(55B)
        return nil, errors.Wrap(err, "file upload request upload interface new request error"), 10771 // Wrap 0xd3ce50 串 0x112d14a/0x36；deferreturn 0xd3ce83；code 0x2a33 @0xd3ce7a
    }
    req.Header.Add("Authorization", "Bearer sk-…（硬编码凭据，ELF 0x112fa40，58B，值脱敏）") // 0xd3ced8 Canonical("Authorization")；0xd3cefa mapassign；growslice 内联 append 0xd3cf29(0x4556e0)；值 0x112fa40/0x3a @0xd3cf88 → 0xd3cfa0
    req.Header.Set("Content-Type", writer.FormDataContentType())     // 0xd3cfc7 Canonical("Content-Type")；0xd3cfa0 FormDataContentType(0x746be0)；0xd3d044 mapassign
    res, err := client.Do(req)                                       // 0xd3d097 do(0x761960)
    if err != nil {
        log.Error(c, "file upload request upload interface do request error ", err.Error()) // 0xd3d1xx；串头 0x1af5700→0x112e899(56B)
        return nil, errors.Wrap(err, "file upload request upload interface do request error"), 10772 // code 0x2a34 @0xd3d801（错误分支尾）
    }
    if res.StatusCode == 200 {
        defer func() { res.Body.Close() }()                          // deferprocStack @0xd3d4f2(0x43b860)；fn=0xd3d8a0（UploadFile.func2, repo_result.go:642）@0xd3d4be；捕获 res.Body{tab,data}→闭包上下文 [RSP+0x208+8/0x10]
        body, err := io.ReadAll(res.Body)                            // 0xd3d520 convI2I(io.Reader)→0xd3d52d ReadAll(0x481b20)
        if err == nil { deferreturn; return body, nil, 0 }           // 0xd3d5xx
        log.Error(c, "file upload request upload interface get response error ", err.Error()) // 串头 0x1af5700
        return nil, errors.Wrap(err, "file upload request upload interface get response error"), 10773 // code 0x2a35 @0xd3d62c
    }
    defer func() { res.Body.Close() }()                              // deferprocStack @0xd3d115(0x43b860)；fn=0xd3d900（UploadFile.func1, repo_result.go:633）@0xd3d0de；捕获 res.Body→[RSP+0x228/0x230]
    body, err := io.ReadAll(res.Body)                                // 0xd3d147 convI2I → 0xd3d154 ReadAll
    if err == nil {
        log.Error(c, "file retrieve request upload interface code not 200 ", http.StatusText(res.StatusCode), string(body)) // 0xd3d2b7 StatusText(0x7b6660)；0xd3d2e7 串头 0x1af5710→0x112b8eb(52B, 尾空格)；3 参数 log.Error 0xd3d397
        return nil, errors.New("file retrieve request upload interface code not 200 "), 10773 // pkg/errors fundamental 内联：callers 0xd3d3a0(0xa58220)+newobject 0xd3d3b4(0x1005b80)+串 0x112b8eb/0x34 @0xd3d3c1；code 0x2a35 @0xd3d420
    }
    log.Error(c, "file upload request upload interface get response error ", err.Error()) // 0xd3d6xx；串头 0x1af56f0→0x112d114(54B)
    return nil, errors.Wrap(err, "file upload request upload interface get response error"), 10773 // code 0x2a35 @0xd3d5xx 分支
}
```
- 返回码：成功 0；10769(copy)/10770(writer close)/10771(new request)/10772(do)/10773(响应读取或非 200)（0x2a31..0x2a35 立即数钉扎：0xd3cb9a/0xd3ccea/0xd3ce7a/0xd3d801/0xd3d420+0xd3d62c）。
- 两个 defer 均为 open-coded defer（deferprocStack），闭包即 FUNC-0xd3d900/0xd3d8a0（`defer func(){ res.Body.Close() }`，itab+0x18=Close 单方法接口调用）；deferprocStack 返回非 0（panic 传播）时函数直接以命名返回值退出（asm 两处 EAX 检查）。
- 注意非 200 分支的 ReadAll 错误路径串头是 0x1af56f0（'...do request error '），而 200 分支读错误与 Do 错误共用 0x1af5700（'...get response error '）——三处 "request upload interface" 串（0x1af56e0/0x1af56f0/0x1af5700）文本相近但互不相同（ELF 逐条直读核对）。

## 端点/协议语义（multipart 构造）
- 目标：`https://api.moonshot.cn/v1/files`（0x11148a5 32B，ELF 直读）——直连 Moonshot（月之暗面）文件 API，**不经 getFreeEndpoint/getDomain 池**，与前述 OpenAI 族路由策略不同。
- multipart：`multipart.NewWriter(bytes.Buffer)`（randomBoundary）；字段 `purpose=file-extract`（硬编码，Moonshot 文件抽取用途）；文件字段 `file`，filename=`filepath.Base(fileHeader.Filename)`，内容 `io.CopyBuffer(part2, fileInfo, nil)`。
- 头部：`Authorization: Bearer sk-…`（**硬编码凭据 @0x112fa40，58B 含 "Bearer " 前缀**；按 AGENTS §12 本报告脱敏，仅记录坐标与形状；建议登记 issue 跟踪二进制内嵌凭据风险）；`Content-Type: <FormDataContentType()>`（带 boundary）。
- 响应：200 → 读全量 body 作为 RawMessage 返回（调用方继续解析）；非 200 → errors.New（含 StatusText 与 body 的日志）+ 10773。
- 传入参数 `purpose` 未使用；`fileInfo`（multipart.File）仅作 io.Reader 拷贝源。

## 并发面（P10 候选）
- 两个 defer 闭包（func1/func2）在各自分支注册，路径互斥，无重复 Close。
- 无 goroutine/channel；client/req/writer/payload 均调用栈局部；无静态竞争嫌疑（P10 无新增候选）。
- 错误路径的 deferreturn 均先于 return 生效（编译器保证）；deferprocStack 的 panic 重返回路径 asm 显式检查（E2）。

## 未决项
1. **二进制内嵌 Moonshot API Key**（0x112fa40/0x3a，`Bearer sk-…` 58B）——建议登记 issue_tracker（安全项）：密钥轮换、是否仍有效、是否应迁移至配置/getFreeEndpoint 池。本报告按 §12 脱敏。
2. 硬编码 URL 不走域名路由池，与 embeddings/images 族行为不一致——是否有意（Moonshot 专用链路）待业务确认（假设：有意）。
3. 服务层调用点经 Repo 接口（跨批次）；handler 侧 multipart.File 的打开/关闭职责在上游 handler（本函数不关闭 fileInfo，仅关闭 res.Body）。
4. json tag/响应结构（Moonshot /v1/files 返回）不在本函数解析，属调用方语义。

## 证据分级
E1 ELF 字符串/symtab（URL、purpose/file/file-extract、三串头、硬编码凭据坐标、modelTransport 不适用）；E2 asm/伪代码逐坐标（含 deferprocStack/deferreturn 与闭包捕获）；E3 DB 调用边（出 86、入 0）；E5 DWARF（签名）+ ELF 直读（串头 {ptr,len}）交叉。
