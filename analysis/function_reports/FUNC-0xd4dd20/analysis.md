# FUNC-0xd4dd20 — `app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetAiCloudImageResult`（AI 云图片敏感检查）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetAiCloudImageResult(c core.Context, image string, imageType string) (bool, error, int)`（DWARF 原型：(*repo).GetAiCloudImageResult(repo *r, gin_core.Context c, string image, string imageType, bool ~r0, error ~r1, int ~r2)；RTTI 方法签名 `func (*repo) GetAiCloudImageResult(core.Context, string, string) (bool, error, int)`，方法属 *sensitive_word_repo.repo @0x1058d00。导出方法） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:667（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 554（entry 0xd4dd20，排他端 0xd4e86d，body 2893B=0xb4d；asm 头部标签 body_end(excl)=0xd4e86c 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=2912（=0xb60，pclntab 槽位口径 entry..next entry 0xd4e880，含对齐填充 19B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED——导出方法跨包经 repo 接口 itab 动态派发，静态边集无收录（同批导出方法同形态，非缺失） |
| 出边 | 直呼 20 个去重目标：duffzero 入口 0x47434b（272B）@0xd4ddaa / runtime.fastrand(0x45a600) @0xd4ddc3 / runtime.mapassign_faststr(0x417e60) 多处 / runtime.gcWriteBarrier1(0x473ca0)、gcWriteBarrier2(0x473cc0) 多处 / strings.ToUpper(0x512c80) @0xd4de80 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd4df11 / net/textproto.CanonicalMIMEHeaderKey(0x741300) @0xd4e00a 区、@0xd4e22a / runtime.newobject(0x412380) 多处 / getAuthHeader(0xd4e880) @0xd4dfed / duffzero 0x47438b（96B hiter）@0xd4e00a / runtime.mapiterinit(0x4141c0) @0xd4e025、@0xd4e1d1 区 / runtime.mapiternext(0x414460) @0xd4e037、@0xd4e1e4 / duffzero 入口 0x474334（336B）@0xd4e176 / runtime.growslice(0x4556e0) @0xd4e260 / net/url.Values.Encode(0x58e200) @0xd4e2e2 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd4e300 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd4e318 / log.Error(0xd1bea0) ×3 / github.com/pkg/errors.Wrap(0xa57240) ×2 / errors.callers(0xa58220) / encoding/json.Unmarshal(0x51b400) @0xd4e435 / slicebytetostring(0x459800) ×2 / convTstring 多处 / log.NewLogger(0xd1b960) @0xd4e50c / zap.(*SugaredLogger).Info(0xad4940) @0xd4e5eb / runtime.morestack_noctxt.abi0(0x471de0) @0xd4e840；**间接 1 条**：err.Error() itab @0xd4e33d（CALL RCX）。morestack 回环 0xd4e868→入口 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5；§12：ak 字面量已从导出件脱敏）
```go
// repo_result.go:667
func (r *repo) GetAiCloudImageResult(c core.Context, image string, imageType string) (bool, error, int) {
    params := map[string]string{                   // 栈上 map（0xd4ddaa duffzero 272B=map[string]string 单桶 bmap，E5；fastrand hash0）
        "template_id": "<24B 数字串>",              // 0xd4ddf7 区 key 0x10f972f len0xb="template_id"；值 0x11095b4 len0x18=24（E5 直读：24 位数字业务模板 ID）
        "image":       image,                      // key 0x10f86d2 len5="image"
        "image_type":  strings.ToUpper(imageType),  // 0xd4de80 CALL strings.ToUpper(0x512c80)；key 0x10eee77 len10="image_type"
    }
    req := httplib.NewBeegoRequestWithCtx(         // 0xd4df11 CALL 0xd08240
        context.Background(),                      // backgroundCtx itab 0x1b007b0 + zerobase（无 WithTimeout/cancel！）
        "http://ai.zyun.360.cn/v1/verify/image",   // 37B @0x111c08a（E5 直读，内网/外联端点如实登记）
        "POST")
    req.Header["Content-Type"] = ["application/x-www-form-urlencoded"]   // Canonical("Content-Type")；值 0x11150c5 len0x21（同 Check）
    ak := <32B 十六进制字面量 @0x1114905>          // §12：导出件已替换为 <redacted:32B@0x1114905>；撰写面只记坐标+形状
    sk := <32B 十六进制字面量 @0x1114925>          // Ghidra 呈 &DAT_01114925（无内联）
    h := getAuthHeader(params, ak, sk)             // 0xd4dfed CALL getAuthHeader(0xd4e880)：签名四头
    for k, v := range h {                          // 0xd4e00a duffzero 96B(hiter)；0xd4e025 mapiterinit/0xd4e037 mapiternext
        req.Header[CanonicalMIMEHeaderKey(k)] = [v]   // 0xd4e22a 区 Canonical + mapassign(MIMEHeader 0x1038960) + [1]string 装箱
    }
    uVals := make(url.Values)                      // 0xd4e176 duffzero 336B=url.Values 单桶（E5，同 Check）
    for k, v := range params {                     // 0xd4e1d1 区 mapiterinit
        uVals[k] = append(uVals[k], v)             // 0xd4e260 growslice(elem string 0xf3a4c0)
    }
    req.Body(uVals.Encode())                       // 0xd4e2e2 CALL Encode(0x58e200)；0xd4e300 CALL Body(0xd08580)
    req.ConnectTimeout = 10 * time.Second          // 立即数 10000000000（1e10 ns）
    req.ReadWriteTimeout = 10 * time.Second        // 立即数 10000000000（Ghidra setting 两字段）
    res, err := req.Bytes()                        // 0xd4e318 CALL Bytes(0xd0a560)
    if err != nil {                                // 0xd4e33d CALL RCX（err.Error() itab 间接①）
        log.Error(c, "get aicloud image sensitive api err", err.Error(), image)
                                                   // 消息 0x1118f46 len0x23=35（E5 直读）
        err = errors.Wrap(err, "get aicloud image sensitive api err")   // Wrap 内联 35B 消息
        return false, err, 10450                   // errCode 立即数 0x28d2=10450
    }
    response := new(RespImageFormat)               // newobject（类型 0x1018ca0，232B 结构，E5）
    if err := json.Unmarshal(res, response); err != nil {   // 0xd4e435 CALL Unmarshal(0x51b400)
        log.Error(c, "unmarshal aicloud image sensitive response err", string(res))
                                                   // 消息 0x1126d24 len0x2e=46（E5 直读）
        err = errors.New("unmarshal aicloud image sensitive response err")   // fundamental 直构（callers+newobject 0x1005b80）
        return false, err, 10451                   // errCode 立即数 0x28d3=10451
    }
    if response.Errcode != 0 {                     // Errcode 字段判定
        log.Error(c, "get aicloud image sensitive api code not zero", image, string(res))
                                                   // 消息 0x1126cf6 len0x2e=46（E5 直读，含尾随空格）
        err = errors.Wrap(<零值错误接口>, "get aicloud image sensitive api code not zero ")
                                                   // Ghidra 呈 Wrap 错误入参为零值接口（auVar6 清零）——pkg/errors.Wrap(nil,msg)=nil 语义，
                                                   // 该路径实际返回错误是否为 nil 属行为复核点（见未决）
        return false, err, 10450                   // errCode 0x28d2
    }
    suggest := response.Data.Body.SuggestSummary   // "PASS"=0x53534150 / "REVIEW"=0x49564552+0x5745 内联立即数比较
    if suggest == "PASS" || suggest == "REVIEW" {
        return false, nil, 0                       // 未命中
    }
    logger := log.NewLogger(c)                     // 0xd4e50c CALL log.NewLogger(0xd1b960)（zap SugaredLogger）
    logger.Info("aicloud image hit sensitive image", response.Data.Body.Image,
                "Suggest/SuggestModelDesc:", response.Data.Body.SuggestSuggestModelDesc)
                                                   // 0xd4e5eb CALL zap Info(0xad4940)；4 参变参接口切片
    return true, nil, 0                            // 命中
}
```
- 返回值语义：命中判定 = AI 云响应 `Data.Body.SuggestSummary` 非 "PASS" 且非 "REVIEW"（大小写敏感原值比较）；返回 {isHit, err, code}：HTTP 错误 code=10450（0x28d2）+Wrap 错误；Unmarshal 错误 code=10451（0x28d3）+fundamental；Errcode≠0 code=10450；通过检查 {false,nil,0}、命中 {true,nil,0}。
- 与 Check 的编排差异（单函数内事实，不作家族概括）：本函数无 context.WithTimeout/cancel（用 Background），改用 beego 请求级 ConnectTimeout/ReadWriteTimeout=10s；鉴权经 getAuthHeader 签名四头（ak/sk 为 32B 十六进制字面量，坐标 0x1114905/0x1114925，§12）；表单字段 template_id/image/image_type。
- §12 凭据自查（本组重点）：ak 字面量在伪代码导出件中为内联明文（Ghidra string 渲染），已按 B19-R1 规程替换为 `<redacted:32B@0x1114905>`（len 字段 0x20 未动），导出件 sha256 重算为 4c84ef8d1338956ff188dd9e2f7534b1c04f3738dc0d34d92f86afcb5afb8488/17653B；sk 在导出件中为 DAT 符号引用无内联，无需处理。撰写面仅坐标+形状。
- DWARF 未解析局部名：params、response（*RespImageFormat）、uVals（net/url.Values）、req、headers（map[string]string，getAuthHeader 返回）、sensitiveUrl、res、err、k、v。
- 帧大小 0x3e0 级。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| params 栈 map | 0xd4ddaa CALL 0x47434b（272B 单桶，E5）；0xd4ddc3 fastrand |
| 三字段 | template_id 值 0x11095b4 len0x18（24 位数字串，E5）/image/image_type（ToUpper@0xd4de80） |
| 请求构造 | 0xd4df11 CALL 0xd08240；URL 0x111c08a 37B（E5）；Content-Type 头 0x11150c5 |
| 签名调用 | 0xd4dfed CALL 0xd4e880；ak 0x1114905/sk 0x1114925（各 32B，§12） |
| 头循环+表单循环 | 0xd4e00a hiter 96B；0xd4e025/0xd4e037 迭代；0xd4e176 url.Values 336B；0xd4e1d1 区第二迭代；0xd4e260 growslice |
| 超时设置 | 1e10 ns 双立即数（Ghidra setting.ConnectTimeout/ReadWriteTimeout） |
| 错误路径 | 0xd4e318 Bytes；0xd4e33d err.Error①；消息 0x1118f46(35B)；Wrap；code 0x28d2；Unmarshal 0xd4e435；fundamental 0x1005b80+callers；消息 0x1126d24(46B)；code 0x28d3；Errcode 路径消息 0x1126cf6(46B) |
| 命中判定 | "PASS"/"REVIEW" 内联立即数；NewLogger 0xd4e50c；zap Info 0xd4e5eb |
| 栈扩容检查 | 0xd4dd20-0xd4dd2c 前导；0xd4e840 CALL 0x471de0 + 0xd4e868 JMP 回入口 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/原子构造（554 指令逐查）。无 context cancel（Background 直用），超时由 beego 请求级 ConnectTimeout/ReadWriteTimeout 承担（10s 双立即数）；HTTP 同步阻塞。两个栈上 map 均为本函数局部。

## 未决问题
1. ak/sk（0x1114905/0x1114925）的发放主体与轮换属凭据管理域；逆向侧已按 §12 在导出件脱敏并只登记坐标+形状（ISSUE 建议随 registrar 汇总）。
2. Errcode≠0 路径 errors.Wrap 的错误入参在 Ghidra 渲染为零值接口（pkg/errors.Wrap(nil,msg)=nil 语义）——该路径最终返回错误是否为 nil 需动态验证或源码侧复核，本报告登记为 HYPOTHESIS。
3. template_id（0x11095b4，24 位数字串）为业务模板标识，语义归接口文档域。
4. "aicloud image hit sensitive image"/"Suggest/SuggestModelDesc:" 两条日志串的 rodata 坐标未逐一直读（Ghidra gostr 符号名，E2），如需 R02 可补。

## 证据分级
E1 symtab/段表（20 个去重直呼目标）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 静态入边——接口派发形态）；E5 ELF 数据直读（端点 URL、template_id、三条日志消息、ak/sk 长度与形体、RespImageFormat 232B、duffzero 272B/336B/96B 实测、1e10 超时立即数）；§12 脱敏（导出件 1 处内联 ak 已标记）。
