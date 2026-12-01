# FUNC-0xd42660 — `app/internal/web/repository/api_repo/push_to_pingce_repo.(*repo).PushToPingCe`（评push上行）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) PushToPingCe(c gin-core.Context, source2 string) (push_to_pingce_entity.PushToPingCeResponse, error, int)`（DWARF 原型含双份返回叠影；RTTI 方法签名 func (*repo) PushToPingCe(core.Context, string) (push_to_pingce_entity.PushToPingCeResponse, error, int)；方法属型 *push_to_pingce_repo.repo @0xfae420。Golang info @0x21c92e8） |
| 源位 | /go/src/app/internal/web/repository/api_repo/push_to_pingce_repo/repo_result.go:52（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 865（entry 0xd42660，排他端 0xd43885，body 4645B=0x1225；asm 头部标签 body_end(excl)=0xd43884 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=4672（=0x1240，pclntab 槽位口径 entry..next entry 0xd438a0，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条静态入边（导出方法，经 repo 接口动态调用）；方法属型 *push_to_pingce_repo.repo @0xfae420 |
| 出边 | 直呼 21 类（全部经 symtab 解析）：runtime.newobject(0x412380) @0xd426da/0xd43047/0xd43109/0xd431a0/0xd431c0/0xd43369/0xd434c2/0xd436f9 / 本包 getDomain(0xd42520) @0xd42700 / runtime.concatstring2(0x459480) @0xd42719 / log.NewLogger(0xd1b960) @0xd42740/0xd435e3 / runtime.convTstring(0x40fd20) @0xd4278d/0xd433a0/0xd43634/0xd4372f / zap.(*SugaredLogger).Info(0xad4940) @0xd427c1/0xd43668 / duffzero 入口 0x474334（48B 栈上 hmap）@0xd4280a / runtime.fastrand(0x45a600) @0xd42823（内联 makemap_small 的 hash0 初始化） / runtime.mapassign_faststr(0x417e60) @0xd4284b/0xd42906/0xd42a34/0xd42b20/0xd42c06/0xd42ced/0xd42dd9/0xd42ece/0xd43085/0xd43147 / runtime.growslice(0x4556e0) @0xd42880/0xd42935/0xd42a63/0xd42b4f/0xd42c35/0xd42d20/0xd42e08/0xd42efd/0xd43281 / 本包 getTimeout(0xd42540) @0xd42f8a / context.WithTimeout(0x53ea60) @0xd42fa0 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd42fcf / net_url.Values.Encode(0x58e200) @0xd42fe4 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd43000 / net_textproto.CanonicalMIMEHeaderKey(0x741300) @0xd4302b/0xd430ed / time.Now(0x4d8300) @0xd429b2 / strconv.FormatInt(0x48d160) @0xd42a07 / intid.ParamMessageString(0xd17d20) @0xd42af0 / intid.ParamUserString(0xd18420) @0xd42bd9 / intid.ModelString(0xd1b120) @0xd42cc0 / intid.CompletionReplyRstString(0xd184e0) @0xd42dac / intid.ApiKeyString(0xd1ab20) @0xd42e92 / runtime.typedslicecopy(0x418c60) @0xd432d8 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd43338 / json.Unmarshal(0x51b400) @0xd43498 / runtime.slicebytetostring(0x459800) @0xd434f3/0xd4362f/0xd4372a / log.Error(0xd1bea0) @0xd433f1/0xd43548/0xd43780 / runtime.morestack_noctxt.abi0(0x471de0) @0xd43860；间接 4 条：CALL RCX err.Error @0xd43350，CALL R8/R8/RCX cancel @0xd43443/0xd4359a/0xd436ba/0xd437d2 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:52
func (r *repo) PushToPingCe(c Context, source2 string) (PushToPingCeResponse, error, int) {
    response := new(PushToPingCeResponse)          // 入口寄存器 RAX=r，RBX/RCX=c{tab,data}→[RSP+0x398]/[0x3a0]，RDI/RSI=source2{ptr,len}→[0x3a8]/[0x3b0]
                                                   // 0xd426d3 LEA RAX,[0xff5a40]（类型，E5 size=24 kind=Struct：Errno@+0、Message string@+8）；0xd426da newobject→[0x190]；0xd426e7 [RAX+8]=0
    domain := getDomain(c)                         // 0xd42700 CALL 0xd42520（恒空串）
    api := domain + "/v1/openapi-pingce/third-pingce-data-add"         // 0xd42708 LEA RDI,[0x1120267]（40B 路径）；0xd42719 concatstring2；api{[0xf0],[0x88]}
    logger := log.NewLogger(c)                     // 0xd42740 CALL 0xd1b960 → [0x180]
    logger.Info("push to pingce api:", api)        // 0xd4275f/0xd4276e iface{string 类型 0xf3a4c0, gostr 头 0x1af5890→"push to pingce api:" 19B}；0xd4278d convTstring(api)；0xd427c1 CALL zap Info(0xad4940)
    qs := url.Values{}                             // 0xd427e1-0xd4280a duffzero(0x474334) 清 48B 栈上 hmap；0xd42823 CALL fastrand → hmap.hash0（+0xC，E2 坐标 [RSP+0x204]）
    qs["source"] = ["2"]                           // 0xd4283f mapassign（url.Values 类型 0x104a9c0，E5 elem=string 切片 0xf29de0）；值 "2"（0x1aeddb0,1B）@0xd428df
    qs["source2"] = [source2]                      // 0xd428fa key "source2"@0x10f4698；值{[0x3a8],[0x3b0]} @0xd42976/0xd4298c
    t := time.Now()                                // 0xd429b2 CALL 0x4d8300；{wall:[0x1c0],ext:[0x1c8],loc:[0x1b8]}
    qs["ts"] = [strconv.FormatInt(t.Unix(), 10)]   // 0xd429d8-0xd429fe wall/ext 拆位算 Unix 秒（+0xdd7b17f80/-0xe7791f700 常量）；0xd42a07 FormatInt(base10)；0xd42a19 key "ts"@0x10e8e2b
    qs["prompt"] = [intid.ParamMessageString(c)]   // 0xd42af0 CALL 0xd17d20；0xd42b02 key "prompt"@0x10f2dac
    qs["qid"] = [intid.ParamUserString(c)]         // 0xd42bd9 CALL 0xd18420；0xd42beb key "qid"@0x10e9ab4
    qs["model_type"] = [intid.ModelString(c)]      // 0xd42cc0 CALL 0xd1b120；0xd42cd2 key "model_type"@0x10f86be
    qs["reply"] = [intid.CompletionReplyRstString(c)]                  // 0xd42dac CALL 0xd184e0；0xd42dbe key "reply"@0x10eeed1
    apiKeyPart := intid.ApiKeyString(c)            // 0xd42e92 CALL 0xd1ab20 → ptr [0xe8]
    if len(apiKeyPart) > 16 { apiKeyPart = apiKeyPart[:16] }           // 0xd42ea0 CMP RBX,0x10；0xd42ea6 MOV EBX,0x10（截断至 ≤16 字符）→ len [0x80]
    qs["apikey"] = [apiKeyPart]                    // 0xd42eba key "apikey"@0x10f2db2；值{[0xe8],[0x80]}
    timeout := getTimeout("push_to_pingce")        // 0xd42f7e LEA RAX,[0x10fc6ad]（14B）；0xd42f8a CALL 0xd42540
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd42f8f-0xd42fa0（0x2298dc0/0x1b007b0）；cancel→[0x378]，旗标 [0x47]=1
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")            // 0xd42fcf CALL 0xd08240（"POST" @0x10e9ef7）→ [0x138]
    req.Body(qs.Encode())                          // 0xd42fe4 CALL Values.Encode(0x58e200)（RAX=&qs）；0xd42fe9 convTstring；0xd43000 CALL Body
    req.Header["Content-Type"] = ["application/x-www-form-urlencoded"] // 0xd43024 CanonicalMIME("Content-Type")；0xd43054 值 33B @0x11150c5；0xd43085 mapassign
    req.Header["PingceOpenapiToken"] = [<静态 17B 串 @0x11001d1>]      // §12 静态凭据站点①：0xd430e1 CanonicalMIME("PingceOpenapiToken" @0x1101605,18B)；0xd4310e newobject([1]string 0xf4d800)；0xd43116 值长 0x11=17；0xd4311e LEA RCX,[0x11001d1]（值指针，形状见 §12 段）；0xd43147 mapassign
    req2.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "push_to_pingce"}.FilterChain)   // 0xd431a0/0xd431c0 newobject(0xfd9fe0/0xff3100)；F=0xd257c0 @0xd431ad；Api{[0xf0],[0x88]}；Module{"push_to_pingce",14}；0xd43281 growslice(0xf84820)；0xd432d8 typedslicecopy
    res, err := req2.Bytes()                       // 0xd43338 CALL Bytes；res{RAX,RBX,RCX} err{RDI,RSI}
    if err != nil {                                // 0xd43340 TEST RDI；JZ 0xd4347c
        log.Error(c, "push to pingce err:", err.Error())               // 0xd43350 err.Error 间接；0xd43369 newobject([2]iface)；gostr 头 0x1af58a0→"push to pingce err:" 19B；0xd433f1 log.Error
        cancel()                                   // 0xd43443 间接 CALL（旗标 [0x47]=0 @0xd43433）
        return *response, nil, 0                   // 返回 response 当前值（Errno/Message 均零值）@0xd433f6-0xd43433；第三返回值恒 0 @0xd4342a
    }
    err = json.Unmarshal(res, response)            // 0xd4348c LEA RDI,[0xf20c20]（*PushToPingCeResponse 指针类型，E5 kind=22）；0xd43490 RSI=[0x190]；0xd43498 CALL json.Unmarshal
    if err != nil {                                // 0xd434a0 TEST RAX；JNZ 0xd436f2
        log.Error(c, "unmarshal push to pingce response err res:", string(res))    // gostr 头 0x1af58b0→42B；0xd4372a slicebytetostring；0xd43780 log.Error
        cancel(); return *response, nil, 0         // 0xd437d2 cancel；0xd43785-0xd437c7 返回
    }
    if response.Errno == 0 {                       // 0xd434b1 CMP qword [RCX],0（Errno @+0）
        log.NewLogger(c).Info("push to pingce suc ", string(res))      // 0xd435d3 起：0xd435e3 NewLogger；gostr 头 0x1af58d0→"push to pingce suc " 19B；0xd4362f slicebytetostring；0xd43668 zap Info
        cancel(); return *response, nil, 0         // 0xd436ba cancel
    }
    log.Error(c, "unmarshal push to pingce response code not zero res:", string(res))  // Errno!=0：0xd434bb 起；gostr 头 0x1af58c0→52B；0xd434f3 slicebytetostring；0xd43548 log.Error
    cancel(); return *response, nil, 0             // 0xd4359a cancel
}
```
- 返回值语义：**三返回值中 error 恒 nil、int 恒 0**；业务结果全在 PushToPingCeResponse{Errno, Message}（Errno @+0 为 8 字节宽度读取 0xd434b1 `CMP qword`）透传。上游 Errno==0 记 Info 成功日志，非 0 记 Error（日志前缀仍为 unmarshal…code not zero）。所有 4 条路径均显式 cancel()。
- 请求形态：POST form 表单（application/x-www-form-urlencoded），体为 qs.Encode()；8 个表单键 source/source2/ts/prompt/qid/model_type/reply/apikey。
- **§12 静态凭据站点①**：`PingceOpenapiToken` 请求头的值是二进制内嵌 17 字节静态串 @0x11001d1（形状 `apikey_<10位数字>` 前缀体，熵 3.73bit/char，无空格无特殊符号；**值本身不写入任何交付文件**，仅坐标+形状）。该值不在伪代码导出件内（导出件仅 `&DAT_011001d1` 符号），故导出件无需脱敏、metadata pin 无需重算；站点列明待 ISSUE 登记。
- apiKeyPart 截断：表单 apikey 键值取 ApiKeyString(c) 前 ≤16 字符（0xd42ea0-0xd42ea6），防止整钥上行。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| response 分配 | 0xd426d3 `LEA RAX,[0xff5a40]`；0xd426da CALL 0x412380；0xd426e7 `[RAX+8]=0` |
| api 拼接 | 0xd42708 `LEA RDI,[0x1120267]`；0xd42719 CALL 0x459480 |
| 栈上 hmap + fastrand | 0xd4280a CALL 0x474334（48B=sizeof(hmap)）；0xd42823 CALL 0x45a600；0xd42828 `[RSP+0x204]=EAX`（hash0 @+0xC） |
| 8 个表单键 | source@0xd4284b（值 "2"@0x1aeddb0 @0xd428df）；source2@0xd42906；ts@0xd42a34；prompt@0xd42b20；qid@0xd42c06；model_type@0xd42ced；reply@0xd42dd9；apikey@0xd42ece |
| apikey 截断 | 0xd42ea0 `CMP RBX,0x10`；0xd42ea4 `JL 0xd42eab`；0xd42ea6 `MOV EBX,0x10` |
| WithTimeout | 0xd42f8f/0xd42f99 LEA 0x2298dc0/0x1b007b0；0xd42fa0 CALL 0x53ea60；cancel [0x378] @0xd42fa5 |
| 表单 Content-Type | 0xd4302b CALL 0x741300；0xd43054/0xd4305c 值 0x21/0x11150c5 |
| **§12 Token 头** | 0xd430e1 `LEA RAX,[0x1101605]`("PingceOpenapiToken")；0xd430ed CALL 0x741300；0xd43116 `[RAX+8]=0x11`；0xd4311e `LEA RCX,[0x11001d1]`；0xd43147 mapassign(0x1038960) |
| Errno 判定 | 0xd434b1 `CMP qword ptr [RCX],0x0`；0xd434b5 `JZ 0xd435d3`（成功支） |
| 四路返回（err 恒 nil、int 恒 0） | 0xd43421-0xd4342a / 0xd43578-0xd43581 / 0xd43698-0xd436a1 / 0xd437b0-0xd437b9（err iface 清零 XMM15）；0xd4342a/0xd43581/0xd436a1/0xd437c2 `[RSP+0x48]=0` |
| 栈扩容检查 | 0xd42660-0xd4266c 前导；0xd43846-0xd43880 慢路径 |

## 并发面（Go 专项）
- 无共享状态：请求级局部（qs 栈上 hmap 不逃逸——duffzero+fastrand 内联 makemap_small 是逃逸分析产物）。无锁/原子/sync、无 goroutine/channel/defer/panic（865 指令逐查）。cancel 全部 4 条路径显式调用。上游 HTTP 调用经 beego 同步 Bytes()。

## 未决问题
1. PushToPingCeResponse.Errno 判定用 8 字节宽读取（`CMP qword`@0xd434b1）而类型 E5 size=24（Errno 语义宽度依实体定义，可能 int64 或对齐填充效应）；字段名/类型细目归 push_to_pingce_entity 实体报告。
2. error 恒 nil / int 恒 0：调用方如何感知失败（只能靠 Errno）——接口契约属调用方报告范围，本函数按汇编事实记录。
3. **§12 站点①登记**：PingceOpenapiToken 静态值 @0x11001d1（17B，`apikey_<数字>` 形状）待 ISSUE 登记（本批列明，登记由 registrar 汇总）。

## 证据分级
E1 symtab/段表（21 类直呼目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（0 入边）；E5 ELF 数据直读（0xff5a40/0x104a9c0/0xf20c20 类型结构验证；路径 "…third-pingce-data-add"、头部名 "PingceOpenapiToken"、表单键 8 枚、gostr 头 0x1af5890-a0-b0-c0-d0）。
**§12 凭据自查**：伪代码导出件字符串枚举无凭据值命中（仅键名/端点/日志前缀）；ELF 级复核命中**站点①**（0x11001d1，值不在导出件内，无需脱敏/pin 重算，坐标+形状记录如上）。
