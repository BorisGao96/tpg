# FUNC-0xd47ac0 — `app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).Check`（内部产品敏感词检查：HTTP 调用 uni-sensitive 服务）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) Check(c core.Context, word string, source string) (bool, string, error, int)`（DWARF 原型：(*repo).Check(repo *r, gin_core.Context c, string word, string source, bool ~r0, bool ~r0, string ~r1, string ~r1, error ~r2, error ~r2, int ~r3, int ~r3——两份返回值寄存器副本)；RTTI 方法签名 `func (*repo) Check(core.Context, string, string) (bool, string, error, int)`，方法属 *sensitive_word_repo.repo @0x1058d00。导出方法） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:251（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 697（entry 0xd47ac0，排他端 0xd48945，body 3717B=0xe85；asm 头部标签 body_end(excl)=0xd48944 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=3744（=0xea0，pclntab 槽位口径 entry..next entry 0xd48960，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED（1 个调用方，本包）：(*repo).GetResult @0xd4cc76（包外静态零入边；跨包经 repo 接口 itab 动态派发的形态由 GetResult 报告登记，此处不重复概括） |
| 出边 | 直呼 26 个去重目标（逐坐标见语义段/证据表）：getShortAnswer(0xd4cda0) @0xd47b52 / duffzero 入口 0x474334（336B）@0xd47baa / runtime.fastrand(0x45a600) @0xd47bc3 / runtime.mapassign_faststr(0x417e60) 多处 / runtime.growslice(0x4556e0) 多处 / runtime.gcWriteBarrier1(0x473ca0)、gcWriteBarrier2(0x473cc0) 多处 / intid.RequestIdString(0xd17720) @0xd47e13 / getUniSensitiveDomain(0xd47760) @0xd480a6 / runtime.concatstring2(0x459480) @0xd480c8 / runtime.convTstring(0x40fd20) @0xd480cd / fmt.Sprintf(0x5001c0) @0xd48105 / getTimeout(0xd47520) @0xd48126 / context.WithTimeout(0x53ea60) @0xd4816f / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd4816f 前 / net/url.Values.Encode(0x58e200) @0xd48184 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd481a0 / net/textproto.CanonicalMIMEHeaderKey(0x741300) @0xd481e7、@0xd482a9 / runtime.newobject(0x412380) 多处 / runtime.typedslicecopy(0x418c60) @0xd48486 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd484e6 / log.Error(0xd1bea0) @0xd485e5、@0xd487a8 / encoding/json.Unmarshal(0x51b400) @0xd486a9 / strings.ToUpper(0x512c80) @0xd48837 / runtime.morestack_noctxt.abi0(0x471de0) @0xd48915；**间接 5 条**：err.Error() 接口方法经 itab @0xd48508（CALL RCX）、@0xd486cb（CALL RCX）；cancel() 函数值调用 @0xd4862e（CALL R8）、@0xd487f1（CALL R8）、@0xd48885（CALL RAX 正常路径）。morestack 回环 0xd48940→入口 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5；§12：凭据只记坐标+形状，导出件无内联值无需脱敏）
```go
// repo_result.go:251
func (r *repo) Check(c core.Context, word string, source string) (bool, string, error, int) {
    if source == "answer" {                        // 0xd47ad8 参数检查：len==6 + "answ"(0x77736e61)+"er"(0x7265) 内联立即数
        word = getShortAnswer(word)                // 0xd47b52 CALL getShortAnswer(0xd4cda0)
    }
    qs := make(url.Values)                         // 栈上 map[string][]string：0xd47baa CALL duffzero(0x474334，336B=url.Values 单桶 bmap，E5)
                                                   // 0xd47bc3 CALL fastrand → hash0；buckets=[RSP+...]（与 getSoSensitiveDomain 同构的栈分配形态）
    qs["src"] = ["tpg_api"]                        // 0xd47c7f LEA 0x10f469f len7（E5 直读 "tpg_api"）；0xd47c8b 类型 0x104a9c0（url.Values=map[string][]string）
                                                   // 0xd47ca6 mapassign + 0xd47c20 growslice(elem=string 0xf3a4c0) 追加语义
    qs["stg"] = ["1,2,3,5,6,7"]                    // 0xd47d34 LEA 0x10f9719 len0xb=11（E5 直读）
    qs["content"] = [word]                         // 0xd47d4e LEA 0x10f42e0 len7="content"；值=word{[RSP+...]}
    requestId := intid.RequestIdString(c)          // 0xd47e13 CALL intid.RequestIdString(0xd17720)
    qs["trace_id"] = [requestId]                   // 0xd47e25 LEA 0x10f5687 len8="trace_id"
    if source == "question" {                      // len==8 + 0x6e6f697473657571 内联立即数
        qs["src_j"] = ["tpg_api_1"]                // 内联 9B 立即数
    } else {
        qs["src_j"] = ["tpg_api_2"]                // 0xd47fd0 LEA 0x10f703d len9（E5 直读 "tpg_api_2"）
    }
    addr := fmt.Sprintf("%s%s",                    // 0xd480a6 CALL getUniSensitiveDomain(0xd47760)（scene="sensitive_result" len0x10 @0x1104358）
                        getUniSensitiveDomain(c, "sensitive_result"),
                        "/v1/moderations/text")    // 0xd480c8 CALL concatstring2(0x459480)（"/v1/moderations/text" len0x14 @0x1104358）
                                                   // 0xd480cd convTstring + 0xd48105 CALL fmt.Sprintf(0x5001c0)("%s")
    timeout := getTimeout("sensitive_result")      // 0xd48126 CALL getTimeout(0xd47520)（scene 0x1104358 len0x10）
    ctx, cancel := context.WithTimeout(            // 0xd4816f CALL context.WithTimeout(0x53ea60)
                        context.Background(), timeout)   // parent={itab: backgroundCtx→Context itab 0x1b007b0, data:&zerobase 0x2298dc0}
    req := httplib.NewBeegoRequestWithCtx(         // 0xd4816f? 见证据表——NewBeegoRequestWithCtx(0xd08240)
                        ctx, addr, "POST")
    req.Body(qs.Encode())                          // 0xd48184 CALL url.Values.Encode(0x58e200)；0xd481a0 CALL BeegoHTTPRequest.Body(0xd08580)
    req.GetRequest().Header["Key-Val"] = [<K1>]    // 0xd481c4 LEA 0x10f46a6 "key-val" → 0xd481e7 CanonicalMIMEHeaderKey(0x741300)→"Key-Val"
                                                   // 0xd481e0 LEA 0xf4d800（[1]string 数组类型）+0xd481fc LEA 0x112c303（§12：53B 凭据形体 "fk"+10数字+"."+40字符）
                                                   // 0xd48225 mapassign(textproto.MIMEHeader 类型 0x1038960) 写入请求头
    req.GetRequest().Header["Content-Type"] =      // 0xd48281 LEA 0x10f9b9d "Content-Type" → 0xd482a9 CanonicalMIMEHeaderKey
        ["application/x-www-form-urlencoded"]      // 0xd482be LEA 0x11150c5 len0x21=33（E5 直读）；0xd482e7 mapassign（与上文同构）
    req.SetTransport(http.DefaultTransport)        // 默认传输器设置（Ghidra：Transport{tab,data}←net_http_DefaultTransport）
    req.AddFilter(PrometheusBuilder{               // 0xd4836c LEA 0xfd9fe0（闭包 struct{F uintptr;R *PrometheusBuilder} 类型，E5）
        Api: "/v1/moderations/text",               // 0xd48380 LEA 0xd257c0（(*PrometheusBuilder).FilterChain-fm 方法值，nm）
        Module: "sensitive_result"})               // 0xd48373 newobject(0xff3100 PrometheusBuilder)；Api=0x1104358 len0x14；Module=0x10fed38 len0x10
                                                   // FilterChains 追加：growslice(0x4556e0)@0xd4842f + typedslicecopy(0x418c60)@0xd48486
    res, err := req.Bytes()                        // 0xd484e6 CALL httplib.(*BeegoHTTPRequest).Bytes(0xd0a560)
    if err != nil {                                // 0xd48508 CALL RCX（err.Error() itab 间接①）
        log.Error(c, "get sensitive word api err", err.Error(), word)
                                                   // 0xd485e5 CALL log.Error(0xd1bea0)；消息串头 0x1af5900→E5 直读 0x110bf99 len26
        cancel()                                   // 0xd4862e CALL R8（cancel 函数值间接②）
        return false, "", err, 10160               // errCode 立即数 0x27b0=10160（Ghidra auVar1._32_8_）
    }
    result := new(UniResult)                       // 0xd48680 CALL newobject（类型 0x106a020 UniResult 216B，E5）
    if err := json.Unmarshal(res, result); err != nil {   // 0xd486a9 CALL json.Unmarshal(0x51b400)
        log.Error(c, "unmarshal sensitive response err", err.Error(), word)
                                                   // 0xd487a8 CALL log.Error；消息串头 0x1af5910→E5 直读 0x11148c5 len32；0xd486cb CALL RCX（err.Error() 间接③）
        cancel()                                   // 0xd487f1 CALL R8（间接④）
        return false, "", err, 10161               // errCode 立即数 0x27b1=10161
    }
    isHit := strings.ToUpper(result.Result.Suggest) != "PASS"
                                                   // 0xd48837 CALL strings.ToUpper(0x512c80)；len==4 且 !=0x53534150（"PASS" 内联立即数）
    cancel()                                       // 0xd48885 CALL RAX（正常路径 cancel，间接⑤）
    return isHit, "", nil, 0                       // mVar25.~r3=0：成功 errCode=0；word 位空串返回
}
```
- 返回值语义：命中判定 = uni-sensitive 服务返回的 `Result.Suggest` 大写后 ≠ "PASS"；成功路径 errCode=0；HTTP 失败 errCode=10160（0x27b0）、JSON 解析失败 errCode=10161（0x27b1），二者均记录日志并转发原始 err；`word` 位置返回恒空串（伪代码 ~r1 用零值）。
- 请求编排：POST `getUniSensitiveDomain(c,"sensitive_result") + "/v1/moderations/text"`，表单字段 src=tpg_api、stg=1,2,3,5,6,7、content=word（answer 源先截短）、trace_id=RequestIdString(c)、src_j=tpg_api_1（question 源）/tpg_api_2（其余）；超时取自 getTimeout("sensitive_result") 配置。
- 鉴权形态（§12）：请求头 `Key-Val`（CanonicalMIMEHeaderKey("key-val")）携带一个 53B 凭据形体字面量（坐标 0x112c303，"fk"+10数字+"."+40字符；与 GetResult 比对的 5 个 fk 常量区同段但本函数引用第 1 个）。导出件 Ghidra 以 DAT_ 符号呈现无内联值，**无需脱敏**；撰写面仅记坐标+形状。
- Go 专项：url.Values 栈分配 map（336B duffzero 桶区 + fastrand hash0，与 getSoSensitiveDomain 同构）；context.WithTimeout 返回的 cancel 为函数值，3 处间接调用（2 错误路径 + 1 正常路径），defer 未使用（显式 cancel 调用）；err.Error() 2 处 itab 间接调用；日志经 log.Error(c, args...) 变参接口切片（静态串头 0x1af5900/0x1af5910 + convTstring 动态装箱）。
- 帧大小 0x2a0 级（Ghidra local_2a0 覆盖 addr/headers 区）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| source=="answer" 截短 | 0xd47ad8 区内联立即数比较；0xd47b52 CALL 0xd4cda0 |
| url.Values 栈分配 | 0xd47baa CALL 0x474334（duffzero 入口实测 336B/27 指令=map[string][]string 单桶 bmap，E5）；0xd47bc3 fastrand |
| qs 四字段+src_j | 0xd47c7f/0xd47d34/0xd47d4e/0xd47e25/0xd47fd0（LEA 与 mapassign/growslice 成组，0xd47ca6/0xd47cd5/0xd47d89/0xd47e40/0xd48020） |
| 域名+URL 拼接 | 0xd480a6 CALL 0xd47760；0xd480c8 CALL 0x459480（concatstring2）；0xd480cd convTstring；0xd48105 Sprintf |
| 超时+ctx | 0xd48126 CALL 0xd47520；0xd4816f CALL 0x53ea60 |
| 请求构造 | 0xd4816f 区 CALL 0xd08240（NewBeegoRequestWithCtx）；0xd48184 CALL 0x58e200（Encode）；0xd481a0 CALL 0xd08580（Body） |
| Key-Val 头 + <K1> | 0xd481c4/0xd481e7（Canonical）；0xd481e0+0xd481fc（[1]string 类型 0xf4d800 + 值 0x112c303，§12 形体）；0xd48225 mapassign 0x1038960 |
| Content-Type 头 | 0xd48281/0xd482a9；0xd482be LEA 0x11150c5 len0x21；0xd482e7 mapassign |
| Prometheus 过滤器 | 0xd4836c（闭包类型 0xfd9fe0）/0xd48380（方法值 0xd257c0）/0xd48373（Builder 0xff3100）/0xd4839e+0xd483b0（Api/Module）；0xd4842f growslice+0xd48486 typedslicecopy |
| Bytes + HTTP 错误路径 | 0xd484e6 CALL 0xd0a560；0xd48508 CALL RCX（err.Error①）；0xd485e5 CALL 0xd1bea0（串头 0x1af5900→0x110bf99 len26，E5）；0xd4862e CALL R8（cancel①）；errCode 0x27b0 |
| Unmarshal + 错误路径 | 0xd48680 newobject UniResult 0x106a020；0xd486a9 CALL 0x51b400；0xd486cb CALL RCX（②）；0xd487a8 CALL 0xd1bea0（串头 0x1af5910→0x11148c5 len32，E5）；0xd487f1 CALL R8（cancel②）；errCode 0x27b1 |
| isHit 判定 | 0xd48837 CALL 0x512c80；"PASS"=0x53534150 内联比较 |
| 正常 cancel+返回 | 0xd48885 CALL RAX（cancel③）；~r3=0 |
| 栈扩容检查 | 0xd47ac0-0xd47acc 前导；0xd48915 CALL 0x471de0 + 0xd48940 JMP 回入口 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/原子构造（697 指令逐查）。context.WithTimeout 产生超时上下文（到期由 runtime timer 触发取消，本函数不启动 goroutine）；cancel 显式调用 3 处覆盖所有返回路径，无 defer 形态。HTTP 请求为同步调用（req.Bytes 阻塞）。栈上 url.Values 为本函数局部，无跨协程共享。

## 未决问题
1. `Result.Suggest`/`Result.Answer` 等 UniResult 字段语义（216B 结构，rtype 0x106a020）归 R04 类型映射；本函数只登记 Suggest 的 "PASS" 判定行为。
2. PrometheusBuilder 过滤器（Api/Module 指标维度）的运行时行为归 httplib_filter 包批次。
3. <K1>（0x112c303）的发放主体与 Key-Val 头的协议约定属凭据管理/接口文档语义，逆向侧只登记坐标+形状（§12）。

## 证据分级
E1 symtab/段表（26 个直呼目标名、闭包/方法值符号）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED 入边）；E5 ELF 数据直读（duffzero 336B 逐指令实测、url.Values/MIMEHeader/UniResult/[1]string 类型描述符、两个日志串头解引用、qs 字段字面量、errCode 立即数 0x27b0/0x27b1、"PASS"/"question"/"answer" 内联立即数）。
