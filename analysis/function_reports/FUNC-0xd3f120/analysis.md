# FUNC-0xd3f120 — `(*repo).DeleteFile`（Moonshot 文件删除仓储方法）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) DeleteFile(c gin_core.Context, fileId string) (json.RawMessage, error, int)`（DWARF：r *repo, c Context, fileId string, ~r0×2, ~r1×2, ~r2×2） |
| 源位 | repo_result.go:727（DWARF） |
| 指令数 | 493（entry 0xd3f120，排他端 0xd3fc57，body 0xB37=2871B；symtab st_value+st_size=0xd3fc57 一致；pclntab 槽位 0xC00=2880B 含对齐填充） |
| 入边 | DB CALL_DIRECT 入边=0；经接口 `openai_model_repo.Repo` itab @0x1b06ae8 分发，fun[0]=0xd3f120（fun[] 字母序首槽） |
| 出边 | 48 条全 DETERMINED CALL_DIRECT（含 runtime.concatstring2 @0xd3f198） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
结构与 RetrieveFile 同构，差异：method=DELETE、日志/错误文案为 delete 族、错误码三分（0x2a3c/0x2a3d/0x2a3e）、do-request 错误日志 label 为原源码 copy-paste 遗留（写 retrieve 族文案，见端点表注）：
```go
func (r *repo) DeleteFile(c core.Context, fileId string) (json.RawMessage, error, int) {
    url := "https://api.moonshot.cn/v1/files/" + fileId             // concatstring2 @0xd3f198（base 0x11163d9 33B）
    logger := log.NewLogger(c)                                      // 0xd3f1ba
    logger.Info("get moonshot file delete params : ", url)          // 0xd3f238（label @0x1af57c0→0x1117972 34B）
    client := new(http.Client)                                      // 0xd3f244
    req, err := http.NewRequestWithContext(context.Background(), "DELETE", url, nil) // 0xd3f280（"DELETE" 6B @0x10f24e8）
    if err != nil {
        log.Error(c, "file delete request delete interface new request error ", err.Error())    // 0xd3f337（label @0x1af57d0→0x112dd0d 55B）
        return nil, errors.Wrap(err, "file delete request delete interface new request error"), 10812 // 0xd3f355（wrap 54B @0x112d1b6）；码 0x2a3c
    }
    req.Header["Authorization"] = append(v, "Bearer sk-<已脱敏，静态字面量 58B @0x112fa40>")     // 0xd3f3e0-0xd3f488
    res, err := client.Do(req)                                      // 0xd3f4a4
    if err != nil {
        log.Error(c, "file delete request retrieve interface do request error ", err.Error())   // 0xd3fb59（label @0x1af57e0→0x112e8d1 56B，文案为 retrieve 族——原源码 copy-paste 遗留，ELF 直读证实）
        return nil, errors.Wrap(err, "file delete request delete interface do request error"), 10813 // 0xd3fb77（wrap 53B @0x112c2ce）；码 0x2a3d
    }
    if res.StatusCode == 200 {                                      // CMP [res+0x10],0xc8 @0xd3f4b2
        defer func() { res.Body.Close() }()                         // func2 = FUNC-0xd3fc60（:754）装配 @0xd3f890：funcval@RSP+0x148，指针 [RSP+0x190] @0xd3f8b7，deferBits bit1；调用 @0xd3f9fa/0xd3fa6d
        body, err := io.ReadAll(convI2I(io.Reader, res.Body))       // 0xd3f8e0/0xd3f8ed
        if err != nil {
            log.Error(c, "file delete request delete get response error ", err.Error())
            return nil, errors.Wrap(err, "file delete request delete get response error"), 10814 // 0xd3f9c2（wrap 45B @0x1125b99）；码 0x2a3e；先调 defer
        }
        return body, nil, 0                                         // 原始响应体不解析（DELETE 响应为 moonshot 删除确认 JSON）；先调 defer
    }
    defer func() { res.Body.Close() }()                             // func1 = FUNC-0xd3fcc0（:745）装配 @0xd3f4ed：funcval@RSP+0x158，指针 [RSP+0x198] @0xd3f514，deferBits bit0；调用 @0xd3f658/0xd3f82e
    body, err := io.ReadAll(convI2I(io.Reader, res.Body))           // 0xd3f538/0xd3f545
    if err != nil {
        log.Error(c, "file delete request delete get response error ", err.Error())
        return nil, errors.Wrap(err, "file delete request delete get response error"), 10814 // 0xd3f620；码 0x2a3e；先调 defer
    }
    log.Error(c, "file delete request delete interface", http.StatusText(res.StatusCode), string(body)) // 0xd3f797（3 参，label @0x1af5800→0x112a121）
    return nil, errors.New("file delete request delete interface code not 200 "), 10814 // 0xd3f7a0 callers + fundamental{50B @0x112a121}；先调 defer
}
```

## 端点/协议语义
| 项 | 值 | 坐标 |
|---|---|---|
| URL | `https://api.moonshot.cn/v1/files/{fileId}` | 0xd3f198 |
| method | DELETE（@0x10f24e8 6B，ELF 直读） | 0xd3f259 |
| 请求头 | `Authorization: <静态 Bearer token 58B @0x112fa40，脱敏>` | 0xd3f488 |
| query/body | 无 | 0xd3f272-0xd3f275 |
| Context | context.Background() | 0xd3f252 |
| 注 | do-request 错误日志 label 文案为 "file delete request **retrieve** interface do request error"（@0x112e8d1 56B，ELF 直读）；同函数 wrap 文案为正确的 delete 族——原源码字符串复制遗留，非逆向歧义 | 0xd3faf1 LEA / 0xd3fb72 wrap |

## 业务错误码（int 第三返回值）
| 路径 | 码 | 坐标 |
|---|---|---|
| NewRequest 错误 | 0x2a3c=10812 | 0xd3f37f |
| client.Do 错误 | 0x2a3d=10813 | 0xd3fba1 |
| ReadAll 错误 / 非 200 | 0x2a3e=10814 | 0xd3f64a、0xd3f820、0xd3f9ec |
| 成功 | 0 | 0xd3fa3e 块 |

## 并发面
同族其余方法：顺序执行、每调用独立零值 http.Client{} + context.Background()；无 goroutine/channel；无静态竞态嫌疑。P10 候选：无超时挂起、硬编码凭据、DELETE 无幂等键。

## 未决问题
1. do-request 错误日志 label 的 retrieve 文案遗留（原源码缺陷），重建时按现二进制文案如实恢复并在源码注释标记。
2. DELETE 响应体结构（deleted: true 形态）无本函数证据，P07 按消费方恢复。
3. fileId 未转义拼接同 RetrieveFile。

## 证据分级
E1 DWARF/symtab；E2 asm/伪代码逐坐标；E3 DB 48 出边 + itab fun[0]；E5 URL/method/文案（含 retrieve 遗留串）/Bearer 形状 ELF 直读交叉。
