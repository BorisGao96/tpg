# FUNC-0xd4cf60 — `app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).getApiResult`（SO 敏感词服务调用与结果映射）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) getApiResult(c core.Context, word string) (bool, bool, string, error, int)`（DWARF 原型：(*repo).getApiResult(repo *r, gin_core.Context c, string word, 5 个返回值各两份寄存器副本)；Golang method in type *sensitive_word_repo.repo @0x1058d00；RTTI 完整签名缺失（params_missing/return_info_missing，Ghidra 注记）。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:620（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 640（entry 0xd4cf60，排他端 0xd4dd1b，body 3515B=0xdbb；asm 头部标签 body_end(excl)=0xd4dd1a 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=3520（=0xdc0，pclntab 槽位口径 entry..next entry 0xd4dd20，含对齐填充 5B——本组次小填充），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED（1 个调用方，本包）：(*repo).GetResult @0xd4cd00（包外无静态入边——小写未导出） |
| 出边 | 直呼 20 个去重目标：getSoSensitiveDomain(0xd478e0) @0xd4cfd1 / runtime.concatstring2(0x459480) @0xd4cfea / getTimeout(0xd47520) @0xd4d0b1 / context.WithTimeout(0x53ea60) @0xd4d0c7 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd4d0f3 / net/textproto.CanonicalMIMEHeaderKey(0x741300) @0xd4d120 / runtime.newobject(0x412380) 多处 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd4d1e0 / runtime.convTstring(0x40fd20) @0xd4d1c7 / runtime.growslice(0x4556e0) @0xd4d301 / runtime.typedslicecopy(0x418c60) @0xd4d34e / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd4d3a5 / log.Error(0xd1bea0) ×3 @0xd4d4a1、@0xd4d9c0（区）、@0xd4dbe0 区 / github.com/pkg/errors.Wrap(0xa57240) @0xd4d4c0 / errors.callers(0xa58220) ×2 @0xd4d9c5、@0xd4dbd3 / encoding/json.Unmarshal(0x51b400) @0xd4d588 / runtime.stringtoslicebyte(0x4599c0) ×3 / runtime.slicebytetostring(0x459800) ×2 / runtime.convTslice(0x40fdc0) ×2 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4dcf8；**间接 8 条**：err.Error() itab @0xd4d3c7（CALL RCX）；cancel() 函数值 ×7 @0xd4d501、@0xd4d6e8、@0xd4d760、@0xd4d7d6、@0xd4d84c、@0xd4da5a、@0xd4dc68（全部 CALL R8/RAX）。morestack 回环 0xd4dd16→入口 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:620
func (r *repo) getApiResult(c core.Context, word string) (bool, bool, string, error, int) {
    sensitiveUrl := getSoSensitiveDomain() +       // 0xd4cfd1 CALL getSoSensitiveDomain(0xd478e0)
        "/mod_sensitiveword/Match/?pid=18&pd=1&b=1&product=inner_check&client=gpt&aiso_dbg_json=1&is_one=1"
                                                   // 0xd4cfd9 LEA 0x1138a9f len0x61=97（E5 直读路径）；0xd4cfea concatstring2
    word = word[max(0,len-1024):]                  // 0xd4d021 区：len≥0x401 时 ptr+=len-0x400、len=0x400（尾 1024B 截取）
    if len(word) == 0 || word == "\n" {            // len==0 或 (len==1 且 byte=='\n')：0xd4d02b 区判定
        return false, false, "", nil, 0            // 空词短路：五元组零值
    }
    timeout := getTimeout("api_sensitive_result")  // 0xd4d0b1 CALL getTimeout(0xd47520)；scene 0x1104380 len0x14（E5 直读）
    ctx, cancel := context.WithTimeout(            // 0xd4d0c7 CALL context.WithTimeout(0x53ea60)
                        context.Background(), timeout)
    req := httplib.NewBeegoRequestWithCtx(ctx, sensitiveUrl, "POST")   // 0xd4d0f3 CALL 0xd08240
    req.Header["Content-Type"] = ["text/plain"]    // 0xd4d120 CALL CanonicalMIMEHeaderKey("Content-Type"@0x10f9b9d)
                                                   // 值 0x10f7c3c len10="text/plain"（E5 直读）；newobject([1]string)+mapassign(MIMEHeader 0x1038960)
    req.Body(word)                                 // 0xd4d1c7 convTstring；0xd4d1e0 CALL Body(0xd08580)：正文=截短后 word
    req.SetTransport(http.DefaultTransport)        // 同 Check（默认传输器）
    req.AddFilter(PrometheusBuilder{Api: sensitiveUrl, Module: "sensitive_result"})
                                                   // 0xd4d227 闭包类型 0xfd9fe0；0xd4d23b 方法值 0xd257c0；0xd4d245 Builder 0xff3100
                                                   // Api=完整 sensitiveUrl（动态，非常量）；Module=0x10fed38 len0x10
    res, err := req.Bytes()                        // 0xd4d3a5 CALL Bytes(0xd0a560)
    if err != nil {                                // 0xd4d3c7 CALL RCX（err.Error() itab 间接①）
        log.Error(c, "get sensitive word api err", err.Error(), word)
                                                   // 0xd4d4a1 CALL log.Error；消息 0x110bf99 len26（E5 直读，LEA @0xd4d4b3）
        err = errors.Wrap(err, "get sensitive word api err")   // 0xd4d4c0 CALL errors.Wrap(0xa57240)（消息 26B 同串）
        cancel()                                   // 0xd4d501 CALL R8（间接②）
        return false, false, "", err, <code0>      // Ghidra mVar21：bool×2/串/码零值 + 包装 err
    }
    response := new([]SensitiveWordResponse)       // 0xd4d54e LEA 0xf304c0（[]SensitiveWordResponse，E5）+ newobject
    if err := json.Unmarshal(res, response); err != nil {   // 0xd4d588 CALL Unmarshal(0x51b400)
        log.Error(c, "unmarshal sensitive word response err", string(res), word, []byte(word))
                                                   // 4 参日志；消息 0x111c065 len0x25=37（E5 直读）；0xd4d9c0 区 CALL log.Error
        err = errors.New("unmarshal sensitive word response err")   // pkg/errors fundamental 直构（0xd4d9c5 callers + newobject 0x1005b80，
                                                   // msg=0x111c065、stack=callers()，itab 0x1af6520 fundamental→error）
        cancel()                                   // 0xd4d6e8 CALL R8（间接③）
        return false, false, "", err, <code0>
    }
    if len(*response) == 0 {                       // 空数组与上分支同构（同一消息/同一 fundamental 构造）
        log.Error(...); err = errors.New("unmarshal sensitive word response err")
        cancel()                                   // 0xd4d760 CALL RAX（间接④）
        return false, false, "", err, <code0>
    }
    resp0 := (*response)[0]                        // Action/HitWord 字段读取（SensitiveWordResponse，E5：elem 类型 0xf30500 指针型）
    switch resp0.Action {                          // 0xd4d7ac 区三路比较
    case 0:                                        // 未命中
        cancel()                                   // 0xd4d7d6 CALL RAX（间接⑤）
        return false, false, resp0.HitWord, nil, 0
    case 100:                                      // Ghidra mVar24：偏移 8 置 1 → 第二 bool=true
        cancel()                                   // 0xd4d84c CALL RAX（间接⑥）
        return false, true, resp0.HitWord, nil, 0
    case 1:                                        // Ghidra mVar23：偏移 0 置 1 → 第一 bool=true
        cancel()                                   // 0xd4da5a CALL RAX（间接⑦）
        return true, false, resp0.HitWord, nil, 0
    default:
        log.Error(c, "sensitive type err", word, string(res))   // 0xd4dbe0 区 CALL log.Error（3 参）
        cancel()                                   // 0xd4dc68 CALL RAX（间接⑧）
        return true, false, "", nil, 0             // Ghidra mVar22：偏移 0 置 1、其余零值
    }
}
```
- 返回值语义（寄存器事实）：返回 (bool A, bool B, string hitWord, error, int)。Action==0 → {false,false,hitWord}；Action==100 → {false,true,hitWord}；Action==1 → {true,false,hitWord}；其他 Action → 记 "sensitive type err" 日志后 {true,false,""}（Ghidra mVar22 偏移 0 字节置 1）。两个 bool 的业务命名（命中/替换等）不可从二进制单独判定，按寄存器位登记；成功路径 errCode=0、错误路径 err 为包装/新建 error。
- 请求编排：POST `getSoSensitiveDomain() + 固定 97B 路径`（pid=18、pd=1、b=1、product=inner_check、client=gpt、aiso_dbg_json=1、is_one=1），Content-Type: text/plain，正文=尾 1024B 截取后的 word；超时 getTimeout("api_sensitive_result")；Prometheus 过滤器 Api=完整 URL（与 Check 的常量 Api 不同）。
- 错误处理三形态（本函数内）：HTTP 错误 → pkg/errors.Wrap（消息 0x110bf99）；Unmarshal 失败与空响应 → 手工构造 errors.fundamental（msg=0x111c065 len37 + errors.callers() 栈，绕过 errors.New 包装函数直接内联构造）。
- 空词/纯换行短路：len==0 或 (len==1 && word[0]=='\n') 直接零值返回，不发请求；超长词尾截 1024B。
- DWARF 未解析局部名：resType（int）、cancel、response（[]SensitiveWordResponse）、sensitiveUrl、ctx、res、err、hitWord。
- 帧大小 0xd8 级。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| URL 拼接 | 0xd4cfd1 CALL 0xd478e0；0xd4cfd9 `LEA RDI,[0x1138a9f]`（97B 路径，E5）；0xd4cfea CALL 0x459480 |
| 词截取与短路 | 0xd4d021 区（0x401/0x400 比较）；0xd4d02b 区 len==0/'\n' 判定 |
| 超时+ctx+请求 | 0xd4d0b1 CALL 0xd47520；0xd4d0c7 CALL 0x53ea60；0xd4d0f3 CALL 0xd08240 |
| 头与正文 | 0xd4d120 Canonical("Content-Type"@0x10f9b9d)；0xd4d14e `LEA RCX,[0x10f7c3c]`（"text/plain"，E5）；0xd4d1e0 CALL 0xd08580 |
| 过滤器 | 0xd4d227/0xd4d23b/0xd4d245/0xd4d288（Api=动态 URL、Module="sensitive_result"@0x10fed38）；0xd4d301 growslice+0xd4d34e typedslicecopy |
| HTTP 错误路径 | 0xd4d3a5 CALL 0xd0a560；0xd4d3c7 CALL RCX（err.Error①）；0xd4d4b3 `LEA RCX,[0x110bf99]`（26B 消息，E5）；0xd4d4a1 CALL 0xd1bea0；0xd4d4c0 CALL 0xa57240（Wrap）；0xd4d501 CALL R8（cancel②） |
| Unmarshal/空响应路径 | 0xd4d54e 类型 0xf304c0；0xd4d588 CALL 0x51b400；0x111c065 消息 37B（E5，LEA @0xd4d9e6/@0xd4dbf4）；fundamental 直构 0xd4d9c5 callers+0xd4d9d2 newobject(0x1005b80)；cancel ③0xd4d6e8/④0xd4d760 |
| Action 分派 | 0xd4d7ac 区比较 0/100/1；cancel ⑤0xd4d7d6/⑥0xd4d84c/⑦0xd4da5a；default 日志 0xd4dbe0 区 + cancel⑧0xd4dc68 |
| 栈扩容检查 | 0xd4cf60-0xd4cf6c 前导；0xd4dcf8 CALL 0x471de0 + 0xd4dd16 JMP 回入口 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/原子构造（640 指令逐查）。cancel 显式调用 7 处覆盖全部返回路径（无 defer）；HTTP 同步阻塞。

## 未决问题
1. SensitiveWordResponse.Action 的枚举语义（0/100/1 与两个 bool 位的服务端契约）归接口文档域；本报告按寄存器位登记。
2. errors.fundamental 直构（绕过 errors.New）为编译器内联形态，非源码级事实声明。

## 证据分级
E1 symtab/段表（20 个去重直呼目标、errors itab 0x1af6520）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED）；E5 ELF 数据直读（97B URL 路径、"text/plain"、"api_sensitive_result"、两条日志消息串、[]SensitiveWordResponse 类型 0xf304c0、fundamental 类型 0x1005b80）。
