# FUNC-0xd3fd20 — `(*repo).RetrieveFileContent`（Moonshot 文件内容下载仓储方法）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) RetrieveFileContent(c gin_core.Context, fileId string) (json.RawMessage, error, int)`（DWARF：r *repo, c Context, fileId string, ~r0×2, ~r1×2, ~r2×2；"/content" 为函数内字面量，非参数） |
| 源位 | repo_result.go:764（DWARF） |
| 指令数 | 490（entry 0xd3fd20，排他端 0xd40857，body 0xB37=2871B；symtab st_value+st_size=0xd40857 一致；pclntab 槽位 0xC00=2880B 含对齐填充） |
| 入边 | DB CALL_DIRECT 入边=0；经接口 `openai_model_repo.Repo` itab @0x1b06ae8 分发，fun[7]=0xd3fd20 |
| 出边 | 48 条全 DETERMINED CALL_DIRECT（含 runtime.concatstring3 @0xd3fda5） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
结构与 RetrieveFile 同构，差异：URL 三段拼接（+"/content"）、错误码三分（0x2a3f/0x2a40/0x2a41）、非 200 分支 ReadAll 错误 wrap 文案复用 retrieve 族字符串（原源码 copy-paste 遗留）：
```go
func (r *repo) RetrieveFileContent(c core.Context, fileId string) (json.RawMessage, error, int) {
    url := "https://api.moonshot.cn/v1/files/" + fileId + "/content" // concatstring3 @0xd3fda5（base 0x11163d9 33B；"/content" 0x10f6057 8B）
    logger := log.NewLogger(c)                                       // 0xd3fdc7
    logger.Info("get moonshot file retrieve content params : ", url) // 0xd3fe45（label @0x1af5810→0x1124c64 44B）
    client := new(http.Client)                                       // 0xd3fe51
    req, err := http.NewRequestWithContext(context.Background(), "GET", url, nil) // 0xd3fe8c
    if err != nil {
        log.Error(c, "file retrieve content request retrieve interface new request error ", err.Error())     // 0xd3ff43（label @0x1af5820→0x11341ee 67B）
        return nil, errors.Wrap(err, "file retrieve content request retrieve interface new request error"), 10815 // 0xd3ff61（wrap 66B @0x1133e09）；码 0x2a3f
    }
    req.Header["Authorization"] = append(v, "Bearer sk-<已脱敏，静态字面量 58B @0x112fa40>")      // 0xd3ffea-0xd40092
    res, err := client.Do(req)                                       // 0xd400ae
    if err != nil {
        log.Error(c, "file retrieve content request retrieve interface do request error ", err.Error())      // 0xd40759（label @0x1af5830→0x1133dc7 66B）
        return nil, errors.Wrap(err, "file retrieve content request retrieve interface do request error"), 10816 // 0xd40777（wrap 65B @0x113348b）；码 0x2a40
    }
    if res.StatusCode == 200 {                                       // CMP [res+0x10],0xc8 @0xd400bc
        defer func() { res.Body.Close() }()                          // func2 = FUNC-0xd40860（:791）装配 @0xd40490：funcval@RSP+0x148，指针 [RSP+0x190] @0xd404b7，deferBits bit1；调用 @0xd405fa/0xd4066d
        body, err := io.ReadAll(convI2I(io.Reader, res.Body))        // 0xd404e0/0xd404ed
        if err != nil {
            log.Error(c, "file retrieve content request retrieve get response error ", err.Error())          // 0xd405a4（label @0x1af5840→0x112faee 58B，content 族）
            return nil, errors.Wrap(err, "file retrieve content request retrieve get response error"), 10817 // 0xd405c2（wrap 57B @0x112f139，content 族）；码 0x2a41；先调 defer
        }
        return body, nil, 0                                          // 文件二进制/JSON 内容原样返回（json.RawMessage 语义承载任意字节）；先调 defer
    }
    defer func() { res.Body.Close() }()                              // func1 = FUNC-0xd408c0（:782）装配 @0xd400f1：funcval@RSP+0x158，指针 [RSP+0x198] @0xd40118，deferBits bit0；调用 @0xd4025a/0xd4042e
    body, err := io.ReadAll(convI2I(io.Reader, res.Body))            // 0xd40140/0xd4014d
    if err != nil {
        log.Error(c, "file retrieve content request retrieve get response error ", err.Error())              // 0xd40204（label 同上 content 族）
        return nil, errors.Wrap(err, "file retrieve request retrieve get response error"), 10817             // 0xd40222：wrap 复用 RetrieveFile 的 49B 字符串 @0x11294b2（**不含 content**，原源码 copy-paste 遗留，ELF 直读证实）；码 0x2a41；先调 defer
    }
    log.Error(c, "file retrieve content request retrieve interface", http.StatusText(res.StatusCode), string(body)) // 0xd40397（3 参，label @0x1af5850→0x1131d33）
    return nil, errors.New("file retrieve content request retrieve interface code not 200 "), 10817 // 0xd403a0 callers + fundamental{62B @0x1131d33}；先调 defer
}
```
- 注意：文件内容为二进制时 io.ReadAll 结果含任意字节，返回类型 json.RawMessage（[]byte 别名）仅是容器语义，无 JSON 校验。

## 端点/协议语义
| 项 | 值 | 坐标 |
|---|---|---|
| URL | `https://api.moonshot.cn/v1/files/{fileId}/content`（concatstring3） | 0xd3fda5 |
| method | GET（@0x10e9364） | 0xd3fe66 |
| 请求头 | `Authorization: <静态 Bearer token 58B @0x112fa40，脱敏>` | 0xd40092 |
| query/body | 无 | 0xd3fe7f |
| Context | context.Background() | 0xd3fe5f |
| 注 | 非 200 分支 ReadAll 错误 wrap 文案为 "file retrieve request retrieve get response error"（49B @0x11294b2，与 RetrieveFile 共用同一 rodata 串）；同函数其余文案均为 content 族——原源码字符串复制遗留 | 0xd40216-0xd40222 |

## 业务错误码（int 第三返回值）
| 路径 | 码 | 坐标 |
|---|---|---|
| NewRequest 错误 | 0x2a3f=10815 | 0xd3ff8b |
| client.Do 错误 | 0x2a40=10816 | 0xd407a1 |
| ReadAll 错误 / 非 200 | 0x2a41=10817 | 0xd4024c、0xd40420、0xd405ec |
| 成功 | 0 | 0xd4042e 后块 |

## 并发面
同族其余方法：顺序执行、每调用独立零值 http.Client{} + context.Background()；无 goroutine/channel；无静态竞态嫌疑。P10 候选：无超时挂起（大文件内容下载尤为敏感）、硬编码凭据、fileId 未转义。

## 未决问题
1. 非 200 分支 wrap 文案 retrieve 遗留（原源码缺陷），重建时按现二进制如实恢复并注释标记。
2. /content 端点响应为文件流；仓库层无大小上限/限流逻辑，P10 大文件行为验证候选。
3. fileId 未转义拼接同 RetrieveFile/DeleteFile。

## 证据分级
E1 DWARF/symtab；E2 asm/伪代码逐坐标；E3 DB 48 出边 + itab fun[7]；E5 URL 三段/method/文案（含 49B 复用串）/Bearer 形状 ELF 直读交叉。
