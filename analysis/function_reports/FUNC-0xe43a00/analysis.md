# FUNC-0xe43a00 — `app/internal/web/repository/api_repo/location_info_repo.(*repo).GetResult`（IP 归属地查询 GET）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (r *repo) GetResult(c gin_core.Context, ip string) (string, error, int)`（DWARF 原型 + RTTI：func (*repo) GetResult(core.Context, string) (string, error, int)） |
| 源位 | /go/src/app/internal/web/repository/api_repo/location_info_repo/repo_result.go:51（DWARF decl 与伪代码头一致） |
| 类别 | PROJECT_BUSINESS |
| 指令数 | 323（entry 0xe43a00，排他端 0xe44145，body 1861B；asm 头部标签 body_end(excl)=0xe44144 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1；pclntab 槽位 1888B（function_master.function_size 口径），含对齐填充 27B） |
| 入边 | DB CALL_DIRECT 入边=0（Repo 接口方法经 itab 分发），非缺口 |
| 出边 | 直呼 33 条全 DETERMINED（见 evidence）；关键业务边：本包 getDomain(0xe438c0) @0xe43a67 / net/url.escape(0x58b0e0) @0xe43a91 / concatstring4(0x4595e0) @0xe43ac7 / 本包 getTimeout(0xe438e0) @0xe43ae5 / context.WithTimeout @0xe43b00 / NewBeegoRequestWithCtx @0xe43b2c / newobject ×4 @0xe43b84/0xe43ba2/0xe43d36/0xe43e9a/0xe43f00 / growslice @0xe43c41 / typedslicecopy @0xe43c95 / httplib.Bytes(0xd0a560) @0xe43cf2 / json.Unmarshal(0x51b400) @0xe43ec3 / log.Error ×2 @0xe43dfa/0xe43fce / errors.Wrap ×2 @0xe43e18/0xe43fec / concatstring2 @0xe4406e / morestack @0xe44122；间接 0 |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:51
func (r *repo) GetResult(c gin_core.Context, ip string) (string, error, int) {
    domain := getDomain()                                // 0xe43a67 CALL（恒 ""，见 FUNC-0xe438c0）
    escIP := url.QueryEscape(ip)                         // 0xe43a91 CALL escape（escape(arg,6)=encodeQueryComponent 形态；Ghidra 渲染 escape(param_3,6)）
    locationInfoUrl := domain + "/ipquery/?source=default" + "&ip=" + escIP
                                                         // 0xe43ac7 concatstring4；24B 路径串 @0x110902c（E5 直读 "/ipquery/?source=default"）；4B "&ip=" @0xe43abx
                                                         // 注意：无 fallback 分支（与 openai_tokenize 不同），getDomain 恒 "" → URL 为无 host 路径形态
    timeout := getTimeout("location_info")               // 0xe43ad9 LEA RAX,[0x10fb486]（13B，E5）+ 0xe43ae5 CALL
    ctx, cancel := context.WithTimeout(context.Background(), timeout)   // 0xe43b00；cancel 槽
    req := httplib.NewBeegoRequestWithCtx(ctx, locationInfoUrl, "GET")   // 0xe43b2c（method="GET" 3B @0xe43df2 区域? — 0xd08240 调用前置 RSI/R8 装载）
    req.setting.Retries = 1                              // 0xe43b32 MOV qword [RAX+0x78],0x1（setting.Retries@+0x78=1——本组三 repo 中唯一启用 beego 重试者）
    req.setting.Transport = http.DefaultTransport        // 0xe43b48 MOV [RAX+0x58],RCX（setting.Transport.tab@+0x58；data@+0x60）
    pb := &PrometheusBuilder{Api: "/ipquery/?source=default", Module: "location_info"}
                                                         // 0xe43b84/0xe43ba2 newobject ×2（闭包 {F=0xd257c0, R=pb}）；Api=24B 路径 @0x110902c、Module="location_info" 13B @0x10fb486（均 E5）
    req.setting.FilterChains = append(req.setting.FilterChains, FilterChain(pb))   // 0xe43c41 growslice + 0xe43c95 typedslicecopy
    res, err := req.Bytes()                              // 0xe43cf2 CALL Bytes
    if err != nil {
        log.Error(c, "get location result api err:", err.Error(), locationInfoUrl)   // 0xe43dfa（3 参；tag @0x110d155 26B "get location result api er.."，E5）
        cancel()
        return "", errors.Wrap(err, "get location result api err"), 0x2789   // 0xe43e18 Wrap（27B msg）；0xe43e36 MOV ...,0x2789（10121）
    }
    response := new(location_info_entity.LocationResultResponse)   // 0xe43e9a newobject（指针类型 0x1015e20 @0xe43e93）
    if err := json.Unmarshal(res, response); err == nil {   // 0xe43ec3
        cancel()
        return response.Data.Province + response.Data.City, nil, 0   // 0xe4406e concatstring2（省+市拼接）
    }
    log.Error(c, "unmarshal location result response:", err.Error(), string(res))   // 0xe43fce（3 参；tag @0x111d2ea 27B "unmarshal location result r.."，E5）
    cancel()
    return "", errors.Wrap(err, "unmarshal location result response err"), 0x278a   // 0xe43fec Wrap（38B msg）；0xe4400a MOV ...,0x278a（10122）
}
```
- 业务错误码：10121（0x2789，API 失败）/ 10122（0x278a，Unmarshal 失败）；成功返回 (Province+City, nil, 0)。
- **URL 语义发现**：getDomain 恒 "" 且本包无 fallback——locationInfoUrl 为 `/ipquery/?source=default&ip=...` 路径形态（无 scheme/host）。beego httplib 对相对 URL 的实际行为（必然失败或相对注入）属 P10 材质；函数内无 host 补全调用，如实落档。
- 与 openai_tokenize GetResult 同族但差异逐项核对：GET vs POST、Retries=1 vs 缺省、无 fallback vs IP fallback、返回拼接串 vs TokenNum、pb.Api=路径串 vs api 全 URL。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| URL 组装 | 0xe43a67 CALL getDomain；0xe43a91 escape；0xe43ac7 concatstring4；"/ipquery/?source=default" 24B @0x110902c（E5） |
| 超时链 | 0xe43ad9 LEA 0x10fb486（"location_info" 13B，E5）；0xe43ae5 CALL；0xe43b00 WithTimeout |
| Retries=1 | 0xe43b32 `MOV qword [RAX+0x78],0x1` |
| Transport/过滤链 | 0xe43b48 [RAX+0x58]；0xe43b84/0xe43ba2 newobject（{F=0xd257c0,R=pb}）；0xe43c41/0xe43c95 append |
| API 错误路径 | 0xe43cf2 Bytes；0xe43dfa log.Error（tag 0x110d155）；0xe43e18 Wrap；0xe43e36 `0x2789`（10121） |
| 解析/成功 | 0xe43ec3 Unmarshal（0x1015e20）；0xe4406e concatstring2（Province+City）；返回码 0 |
| Unmarshal 错误路径 | 0xe43fce log.Error（tag 0x111d2ea）；0xe43fec Wrap；0xe4400a `0x278a`（10122） |

## 端点/协议语义
GET `<domain="";>/ipquery/?source=default&ip=<QueryEscape(ip)>`（无 host 形态，Retries=1）；响应 LocationResultResponse JSON，取 Data.Province+Data.City；错误码 10121/10122，成功 0。

## 并发面（Go 专项）
- 无 goroutine/channel/mutex；cancel 显式调用贯穿各出口；FilterChain 闭包请求期间接执行（FUNC-0xd257c0 链）。

## 未决问题
1. 无 host URL 的可达性与下游注入（同 llm_model 空 URL 语义但形态不同：路径串 vs 全空）——P08/P10 材质，登记待补。
2. LocationResultResponse 字段名（Data.Province/City）经 Ghidra 类型引用核对，完整 DWARF 表留 P07。

## 证据分级
E1 symtab/DWARF；E2 asm/伪代码逐坐标；E3 DB 出边 33 条全 DETERMINED；E5 ELF 直读（路径串 0x110902c、scene/Module 串、tag 串、错误码立即数、类型 0x1015e20）。
