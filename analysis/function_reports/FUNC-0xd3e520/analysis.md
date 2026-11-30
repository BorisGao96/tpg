# FUNC-0xd3e520 — `(*repo).RetrieveFile`（Moonshot 文件元信息查询仓储方法）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) RetrieveFile(c gin_core.Context, fileId string) (json.RawMessage, error, int)`（DWARF：r *repo, c Context, fileId string, ~r0×2, ~r1×2, ~r2×2） |
| 源位 | repo_result.go:690（DWARF） |
| 指令数 | 493（entry 0xd3e520，排他端 0xd3f057，body 0xB37=2871B；symtab st_value+st_size=0xd3f057 一致；pclntab 槽位 0xC00=2880B 含对齐填充） |
| 入边 | DB CALL_DIRECT 入边=0；经接口 `openai_model_repo.Repo` itab @0x1b06ae8 分发，fun[6]=0xd3e520（itab 细节见 FUNC-0xd3d960） |
| 出边 | 48 条全 DETERMINED CALL_DIRECT（比 ListFiles 多 runtime.concatstring2 @0xd3e598） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
结构与 ListFiles（FUNC-0xd3d960）完全同构，差异仅 URL 拼接、日志文案与错误码：
```go
func (r *repo) RetrieveFile(c core.Context, fileId string) (json.RawMessage, error, int) {
    url := "https://api.moonshot.cn/v1/files/" + fileId             // concatstring2 @0xd3e598（base 33B @0x11163d9）
    logger := log.NewLogger(c)                                      // 0xd3e5ba
    logger.Info("get moonshot file retrieve params : ", url)        // 0xd3e638（label 静态串头 @0x1af5770→0x111a930 36B）
    client := new(http.Client)                                      // 0xd3e644
    req, err := http.NewRequestWithContext(context.Background(), "GET", url, nil) // 0xd3e680
    if err != nil {
        log.Error(c, "file retrieve request retrieve interface new request error ", err.Error()) // 0xd3e737
        return nil, errors.Wrap(err, "file retrieve request retrieve interface new request error"), 10809 // 0xd3e755；码 0x2a39
    }
    req.Header["Authorization"] = append(v, "Bearer sk-<已脱敏，静态字面量 58B @0x112fa40>")     // 0xd3e7e0-0xd3e888（与 ListFiles 共用同一 rodata 字面量）
    res, err := client.Do(req)                                      // 0xd3e8a4
    if err != nil {
        log.Error(c, "file retrieve request retrieve interface do request error ", err.Error())  // 0xd3ef4c 块
        return nil, errors.Wrap(err, "file retrieve request retrieve interface do request error"), 10809 // 0xd3ef77；码 0x2a39（与 new-request 同码，不同于 ListFiles 的分码）
    }
    if res.StatusCode == 200 {                                      // 0xd3e8b2 附近（CMP [res+0x10],0xc8）
        defer func() { res.Body.Close() }()                         // func2 = FUNC-0xd3f060（:717，组 c 交付）装配 @0xd3ec90
        body, err := io.ReadAll(convI2I(io.Reader, res.Body))       // 0xd3ece0/0xd3eced
        if err != nil {
            log.Error(c, "file retrieve request retrieve get response error ", err.Error())
            return nil, errors.Wrap(err, "file retrieve request retrieve get response error"), 10811 // 码 0x2a3b；先调 defer
        }
        return body, nil, 0                                         // 原始响应体不解析；先调 defer
    }
    defer func() { res.Body.Close() }()                             // func1 = FUNC-0xd3f0c0（:708，组 c 交付）装配 @0xd3e8ed
    body, err := io.ReadAll(convI2I(io.Reader, res.Body))           // 0xd3e938/0xd3e945
    if err != nil {
        log.Error(c, "file retrieve request retrieve get response error ", err.Error())
        return nil, errors.Wrap(err, "file retrieve request retrieve get response error"), 10811 // 码 0x2a3b；先调 defer
    }
    log.Error(c, "file retrieve request retrieve interface", http.StatusText(res.StatusCode), string(body)) // 0xd3eb97（3 参，label @0x1af57b0→0x112d180）
    return nil, errors.New("file retrieve request retrieve interface code not 200 "), 10811 // 0xd3eba0 callers + fundamental{54B @0x112d180}；先调 defer
}
```
- fileId 直接拼入 URL 路径，未见转义/校验（url.PathEscape 之类不在出边中）→ fileId 含特殊字符时的行为留给 P10（推断项）。
- 响应体原样返回（json.RawMessage），仓库层不解析。

## 端点/协议语义
| 项 | 值 | 坐标 |
|---|---|---|
| URL | `https://api.moonshot.cn/v1/files/{fileId}`（运行时拼接；base 0x11163d9 33B） | 0xd3e598 |
| method | GET（@0x10e9364） | 0xd3e659 |
| 请求头 | `Authorization: <静态 Bearer token 58B @0x112fa40，脱敏>`（四方法共用） | 0xd3e888 |
| query/body | 无 | 0xd3e672-0xd3e675 |
| Context | context.Background()（无超时/取消） | 0xd3e652 |

## 业务错误码（int 第三返回值）
| 路径 | 码 | 坐标 |
|---|---|---|
| NewRequest 错误 / Do 错误 | 0x2a39=10809（两阶段共用） | 0xd3e77f、0xd3efa1 |
| ReadAll 错误 / 非 200 | 0x2a3b=10811 | 0xd3ea4a、0xd3ec20、0xd3edec |
| 成功 | 0 | 0xd3ec3e 块 |

注：错误码序列 0x2a3a=10810 在本族四函数中均未出现（跳号），为原始源码事实。

## 并发面
同 ListFiles：顺序执行、每调用独立 http.Client{}（零值无超时）+ context.Background()；无 goroutine/channel；无静态竞态嫌疑。P10 候选：无超时挂起、硬编码凭据、fileId 未转义的路径注入面（/files/{id} 拼接）。

## 未决问题
1. fileId 的上层校验（service 层）不在本组；路径拼接无转义待 P08/P10 复核。
2. 0x2a3a 跳号是否与其它模块错误码规划冲突，建议批次登记时对照 error code 字典。
3. 响应体（moonshot 文件对象元信息）结构无本函数证据，P07 按消费方恢复。

## 证据分级
E1 DWARF/symtab；E2 asm/伪代码逐坐标；E3 DB 48 出边 + itab fun[6]；E5 URL/base/method/文案/Bearer 形状 ELF 直读交叉。
