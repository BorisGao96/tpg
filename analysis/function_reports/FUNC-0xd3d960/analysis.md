# FUNC-0xd3d960 — `(*repo).ListFiles`（Moonshot 文件列表仓储方法）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) ListFiles(c gin_core.Context) (json.RawMessage, error, int)`（DWARF：r *repo, c Context, ~r0 RawMessage×2 寄存器拼接, ~r1 error×2, ~r2 int×2；RTTI method 签名同） |
| 源位 | repo_result.go:651（DWARF：/go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:651） |
| 指令数 | 482（entry 0xd3d960，排他端 0xd3e457，body 0xAF7=2807B；symtab st_value+st_size=0xd3e457 与排他端精确一致；pclntab 槽位 0xB00=2816B=entry..next entry 含对齐填充，两口径并存） |
| 入边 | DB CALL_DIRECT 入边=0（无直接调用方）；调用方经接口 `openai_model_repo.Repo` itab（.rodata @0x1b06ae8，inter=0x1021ac0，_type=*repo 0x1076700，hash decb3a88）分发，fun[5]=0xd3d960（fun[] 字母序：DeleteFile,GetEmbeddingResult,GetImagesGenerationsResult,GetResult,GetResultNotStream,ListFiles,RetrieveFile,RetrieveFileContent,UploadFile,runtime.unreachableMethod[第10槽方法名"i"，未导出，链接器不可达存根]） |
| 出边 | 47 条全 DETERMINED CALL_DIRECT（见证据 E3） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
func (r *repo) ListFiles(c core.Context) (json.RawMessage, error, int) {
    logger := log.NewLogger(c)                                          // 0xd3d9c8
    logger.Info("get moonshot list files params : ",                    // 0xd3da45（label 静态串头 @0x1af5720→0x11163b8 33B；
                "https://api.moonshot.cn/v1/files")                     //  args[1]=convTstring(0x11148a5,0x20) @0xd3da11
    client := new(http.Client)                                          // 0xd3da51（每次调用新建零值 Client，无 Timeout）
    req, err := http.NewRequestWithContext(context.Background(), "GET", // 0xd3da8c（backgroundCtx itab 0x1b007b0 + zerobase 0x2298dc0；
                "https://api.moonshot.cn/v1/files", nil)                //  "GET" @0x10e9364 len3；body=nil R9=R10=0）
    if err != nil {
        log.Error(c, "file list request list interface new request error ", err.Error()) // 0xd3db40
        return nil, errors.Wrap(err, "file list request list interface new request error"), 10806 // 0xd3db60；码 0x2a36
    }
    req.Header[CanonicalMIMEHeaderKey("Authorization")] =               // 0xd3dbe9（13B 键 @0x10fabe4）→ mapassign_faststr @0xd3dc03
        append(v, "Bearer sk-<已脱敏，静态字面量 58B @0x112fa40>")        // 0xd3dc73/0xd3dc91（growslice @0xd3dc32；值 ELF 直读已核对，报告脱敏）
    res, err := client.Do(req)                                          // 0xd3dcad
    if err != nil {
        log.Error(c, "file list request list interface do request error ", err.Error())  // 0xd3e359
        return nil, errors.Wrap(err, "file list request list interface do request error"), 10807 // 0xd3e377；码 0x2a37
    }
    if res.StatusCode == 200 {                                          // 0xd3dcbb（CMP [res+0x10],0xc8）
        defer func() { res.Body.Close() }()                             // 0xd3e090 装配 funcval@RSP+0x130{0xd3e460,Body.tab,Body.data}；
                                                                        // 指针存 [RSP+0x180] @0xd3e0b7；deferBits[RSP+0x47]=bit1(2)
        body, err := io.ReadAll(convI2I(io.Reader, res.Body))           // 0xd3e0e0 convI2I(0xfa5aa0)；0xd3e0ed ReadAll
        if err != nil {
            log.Error(c, "file list request list get response error ", err.Error())      // 0xd3e1a4
            return nil, errors.Wrap(err, "file list request list get response error"), 10808 // 0xd3e1c2；码 0x2a38；先调 defer Close @0xd3e275
        }
        return body, nil, 0                                             // 0xd3e23e..（原始响应体整体作为 json.RawMessage 返回，不做解析）；先调 defer Close @0xd3e275
    }
    defer func() { res.Body.Close() }()                                 // 0xd3dcf0 装配 funcval@RSP+0x148{0xd3e4c0,Body.tab,Body.data}；
                                                                        // 指针存 [RSP+0x188] @0xd3dd17；deferBits=bit0(1)
    body, err := io.ReadAll(convI2I(io.Reader, res.Body))               // 0xd3dd40/0xd3dd4d
    if err != nil {
        log.Error(c, "file list request list get response error ", err.Error())          // 0xd3de04
        return nil, errors.Wrap(err, "file list request list get response error"), 10808 // 0xd3de22；码 0x2a38；先调 defer Close @0xd3de5a
    }
    log.Error(c, "file list request list interface",                    // 0xd3df97（3 参：label @0x1af5760→0x1126c9a、StatusText(res.StatusCode) @0xd3deb7、
                http.StatusText(res.StatusCode), string(body))          //  slicebytetostring @0xd3df45）
    return nil, errors.New("file list request list interface code not 200 "), 10808 // 0xd3dfa0 callers() + errors.fundamental{msg 46B @0x1126c9a, stack}；码 0x2a38；先调 defer Close @0xd3e039
}
```
- 全部返回路径经 RSP+0x118/0x120/0x128（RawMessage）、RSP+0x108/0x110（error）、RSP+0x48（int 码）按寄存器 ABI 组装（RAX..R8）。
- 返回值不解析 JSON：仓库层把 HTTP 响应体原样作为 `json.RawMessage` 交给上层（body=io.ReadAll 结果直接返回）。
- 无 query 参数、无请求体（GET 空 body）；未做分页参数传递（label 写 "params" 但未携带任何参数，原源码文案）。
- 认证为**编译期静态字面量 Bearer token**（`0x112fa40` 58B，"Bearer sk-" + 51 字符；本报告按 AGENTS §12 脱敏，值可由 ELF 直读复核），四个文件 API 方法共用同一字面量。
- open-coded defer：两分支各装配一个闭包（func1 非200 分支 :672、func2 200 分支 :681），[RSP+0x47] 为 deferBits（0/1/2），每条返回路径手工调用闭包后清零；闭包捕获 res.Body（itab,data）并调用 itab.fun[0]（io.ReadCloser 接口方法按字母序 Close）。

## 端点/协议语义
| 项 | 值 | 坐标 |
|---|---|---|
| URL | `https://api.moonshot.cn/v1/files`（32B @0x11148a5，ELF 直读） | 0xd3da0a LEA / 0xd3da8c NewRequestWithContext |
| method | GET（@0x10e9364） | 0xd3da66 |
| 请求头 | `Authorization: <静态 Bearer token 58B @0x112fa40，脱敏>` | 0xd3dc91 |
| query/body | 无 | 0xd3da7f-0xd3da82 R9=R10=0 |
| 响应 | 原始 body（json.RawMessage），不校验响应 JSON 结构 | 0xd3e23e |
| Context | context.Background()（与 gin 请求上下文无关联：无超时、无取消传播） | 0xd3da5f |

## 业务错误码（int 第三返回值）
| 路径 | 码 | 坐标 |
|---|---|---|
| NewRequest 错误 | 0x2a36=10806 | 0xd3db8a |
| client.Do 错误 | 0x2a37=10807 | 0xd3e3a1 |
| ReadAll 错误 / 非 200 | 0x2a38=10808 | 0xd3de4c、0xd3e1ec、0xd3e020 |
| 成功 | 0 | 0xd3e25f |

## 并发面
顺序执行；无 goroutine/channel/mutex（defer 仅 Body.Close）。每次调用新建 `http.Client{}`（零值，Timeout=0）+ `context.Background()`：出站请求不受调用方 gin Context 取消/超时影响。函数内无共享可变状态 → 无静态竞态嫌疑；P10 候选（行为面）：(1) 零值 Client + background context 导致出站调用可能无限期挂起；(2) 硬编码凭据（0x112fa40）在隔离动态验证时需替换；(3) 接口第 10 方法槽 runtime.unreachableMethod（方法名 "i"）是否可达待 P08/P10 复核。

## 未决问题
1. ListFiles 调用方（service/handler 层经 `Repo` 接口分发）不在本组范围，itab @0x1b06ae8 的 itablink/构造点归属建议在 P08 路由映射批次回查。
2. `Authorization` 静态 Bearer token 的配置来源（源码常量）与轮换方式无证据；建议登记 issue 跟踪（安全边界，P10 前必须处置）。
3. 仓库层不解析响应体，上游字段结构（`object`/`data[]` 文件列表）无本函数证据，留给 P07/P08 按消费方恢复。
4. label "get moonshot list files params : " 暗示曾有参数传递，现版本无参数（ELF 直读仅 label+URL 两参），属原源码文案遗留。

## 证据分级
E1 ELF 符号/DWARF/symtab（签名、st_size、repo_result.go:651）；E2 asm/伪代码逐坐标；E3 DB 调用边+itab fun[5] 数据引用；E5 asm+反编译+ELF 字符串直读三方交叉（URL/method/错误文案/Bearer 形状）。
