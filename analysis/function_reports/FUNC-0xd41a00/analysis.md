# FUNC-0xd41a00 — `app/internal/web/repository/api_repo/pot_api_repo.(*repo).GetResult`（pot 审校结果获取）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResult(c gin-core.Context, prams string) (json.RawMessage, error, int)`（DWARF 原型含双份 RawMessage/error/int 返回叠影；RTTI 方法签名 func (*repo) GetResult(core.Context, string) (json.RawMessage, error, int)；方法属型 *pot_api_repo.repo @0xfae3a0。Golang info @0x21c9188） |
| 源位 | /go/src/app/internal/web/repository/api_repo/pot_api_repo/repo_result.go:56（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 479（entry 0xd41a00，排他端 0xd424bd，body 2749B=0xABD；asm 头部标签 body_end(excl)=0xd424bc 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=2752（=0xAC0，pclntab 槽位口径 entry..next entry 0xd424c0，含对齐填充 3B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条静态入边（导出方法，经 repo 接口/方法值动态调用）；Ghidra 标注方法属型 *pot_api_repo.repo @0xfae3a0 |
| 出边 | 直呼 24 类（全部经 symtab 解析）：runtime.convTstring(0x40fd20) @0xd41a8e/0xd41e95/0xd41eda/0xd42357 / encoding/json.Marshal(0x521c60) @0xd41aa0 / 本包 getDomain(0xd41760) @0xd41ad3 / runtime.concatstring2(0x459480) @0xd41aec / 本包 getTimeout(0xd418e0) @0xd41b0a / context.WithTimeout(0x53ea60) @0xd41b20 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd41b4c / net/textproto.CanonicalMIMEHeaderKey(0x741300) @0xd41b77 / runtime.newobject(0x412380) @0xd41b93/0xd41c60/0xd41c80/0xd41e63/0xd42114/0xd42073/0xd421d8/0xd42279 / runtime.mapassign_faststr(0x417e60) @0xd41bd1 / runtime.convTslice(0x40fdc0) @0xd41c25 / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd41c40 / runtime.growslice(0x4556e0) @0xd41d41 / runtime.typedslicecopy(0x418c60) @0xd41d95 / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd41df2 / strings.Index(0x515200) @0xd41e2b / log.Error(0xd1bea0) @0xd41f2f / errors.Wrap(0xa57240) @0xd41f4d / json.Unmarshal(0x51b400) @0xd4200a / runtime.slicebytetostring(0x459800) @0xd420a4/0xd42209 / errors.callers(0xa58220) @0xd42100/0xd42265 / duffzero 入口 0x47438b(16B) @0xd4204a / runtime.mapiterinit(0x4141c0) @0xd42062 / mapaccess1_faststr 不经本函数（迭代器直读）/ runtime.mapiternext(0x414460) @0xd423c1 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4249a；间接 8 条：CALL RCX/RDX err.Error @0xd41e1d/0xd41e4a，CALL RSI/RAX/RAX cancel @0xd41f90/0xd42199/0xd422fc，CALL RDX gin Context.Set（c.itab+0x170）@0xd423b7，CALL RAX cancel @0xd4240e |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:56
func (r *repo) GetResult(c Context, prams string) (json.RawMessage, error, int) {
    paramStu := PotApiParam(prams)                 // 入口寄存器 RAX=r（未用），RBX/RCX=c{tab,data}→[RSP+0x1d8]/[0x1e0]，RDI/RSI=prams{ptr,len}→[0x1e8]/[0x1f0]
                                                   // 0xd41a8e CALL convTstring（prams 装 string 形值）；0xd41a96 LEA RAX,[0xfcfea0]（PotApiParam 类型，E5：size=16 kind=25 Struct，string 形单字段布局，DW 名 paramStu）
    paramJson, err := json.Marshal(paramStu)       // 0xd41aa0 CALL json.Marshal(0x521c60)；结果 {array:[RSP+0x90], len:[0x50], cap:[0x58]}，err{RDI,RSI}
    domain := getDomain(c, "pot_api")              // 0xd41ab7/0xd41acc scene{0x10f4691 "pot_api",7}；0xd41ad3 CALL 0xd41760
    api := domain + "/parse-pot"                   // 0xd41ae7-0xd41aec concatstring2（/parse-pot @0x10f86b4,10B）；api{[0xc0],[0x70]}
    timeout := getTimeout("pot_api")               // 0xd41afe/0xd41b05；0xd41b0a CALL 0xd418e0
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd41b0f LEA RBX,[0x2298dc0 zerobase]；0xd41b19 LEA RAX,[0x1b007b0 backgroundCtx itab]；0xd41b20 CALL 0x53ea60；cancel→[0x1b8]，存活旗标 [0x37]=1
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")            // 0xd41b4c CALL 0xd08240（"POST" @0x10e9ef7）→ [0xb8]
    req.Header["Content-Type"] = []string{"application/json"}          // 0xd41b59/0xd41b5d 读 req+0x10→+0x38 Header；0xd41b77 CanonicalMIMEHeaderKey("Content-Type" @0x10f9b9d)；0xd41b8c newobject([1]string 0xf4d800) 填 "application/json"（0x10fe188）；0xd41bd1 mapassign（MIMEHeader 0x1038960）
    req.Body(paramJson)                            // 0xd41c13-0xd41c25 convTslice；0xd41c40 CALL Body(0xd08580)（[]byte 类型 0xf293e0）→ req2 [0xb0]
    req2.FilterChains = append(req2.FilterChains, PrometheusBuilder{Api: api, Module: "pot_api"}.FilterChain)
                                                   // 0xd41c59 newobject({F,R} 0xfd9fe0)，F=0xd257c0（FilterChain-fm）；0xd41c77 newobject(PrometheusBuilder 0xff3100)：Api{ptr=[0xc0]→+0,len=[0x70]→+8}，Module{"pot_api",7}@+0x10/+0x18
                                                   // 0xd41d41 growslice（FilterChain func 类型 0xf84820）；0xd41d95 typedslicecopy；0xd41da7-db 写回 req2+0x88/0x90/0x98
    res, err := req2.Bytes()                       // 0xd41df2 CALL Bytes(0xd0a560)；res{[0x88],[0x40],[0x48]} err{RDI,RSI}
    if err != nil {                                // 0xd41e00 TEST RDI,RDI；JZ 0xd41fc8
        if strings.Index(err.Error(), "context canceled") < 0 {        // 0xd41e1d err.Error（itab+0x18 间接）；0xd41e2b CALL strings.Index（"context canceled" @0x10fde88）；0xd41e33 JGE 跳过日志
            log.Error(c, "pot api err ", err.Error(), prams)           // 0xd41e5c newobject([3]interface{} 0xf4f480)：{string 类型 0xf3a4c0, gostr "pot api err " 头 0x1af5860→"pot api err " 12B}，0xd41e95 convTstring(err)，0xd41eda convTstring(prams)；0xd41f2f CALL log.Error(0xd1bea0)
        }
        cancel()                                   // 0xd41f85-0xd41f90 间接 CALL [cancel]
        return nil, errors.Wrap(err, "pot api err"), 10187             // 0xd41f4d CALL errors.Wrap（"pot api err" @0x10f970e,11B）；返回码 [0x38]=0x27cb=10187
    }
    response := map[string]string{}                // 0xd41fda LEA RAX,[0xf8c260]（map[string]string，E5）；0xd41fe1 newobject → *map 槽
    err = json.Unmarshal(res, &response)           // 0xd41ff8 LEA RDI,[0xf26420]（*map[string]string 指针类型，E5 kind=22）；0xd4200a CALL json.Unmarshal
    if err != nil {                                // 0xd4200f TEST RAX；JNZ 0xd421d1
        log.Error(c, "unmarshal pot response err res:", string(res))   // 0xd421d8 newobject([2]iface)；gostr 头 0x1af5870→"unmarshal pot response err res:" 31B；0xd42209 slicebytetostring(res)；0xd42260 log.Error
        cancel()                                   // 0xd422fc 间接 CALL
        return nil, errors.New("unmarshal pot response err"), 10188    // 0xd42265 errors.callers；0xd42279 newobject(fundamental 0x1005b80)；msg{0x110bf4b,26B="unmarshal pot response err"}；itab 0x1af6520；返回码 0x27cc=10188
    }
    if len(response) == 0 {                        // 0xd42020-0xd42032 读 h.count（nil→0）；JZ 0xd4206c
        log.Error(c, "pot response empty res:", paramJsonstr)          // gostr 头 0x1af5880→"pot response empty res:" 23B；0xd420a4 slicebytetostring（注意：此处记的是请求 paramJson{[0x90],[0x50]}，非响应）；0xd420f9 log.Error
        cancel()                                   // 0xd42199 间接 CALL
        return nil, errors.New("pot response empty res"), 10188        // 0xd42114 fundamental；msg{0x1106a6c,22B="pot response empty res"}；返回码 0x27cc=10188
    }
    for key, val := range response {               // 0xd4203a/0xd4204a duffzero(0x47438b) 清 hiter 尾；0xd42062 mapiterinit(map[string]string, h, &it@[0x158])；循环头 0xd423c6（it.key 判空）
        c.Set("pot_"+key, val)                     // 0xd42334-0xd42380：key{[0x98],[0x60]}，val 经 convTstring @0xd42357；0xd42380 concatstring2（"pot_" @0x10ea9eb,4B）；0xd4238d c.itab+0x170=Set；0xd423b7 CALL RDX（gin Context.Set(key2, iface(val))）
    }
    cancel()                                       // 0xd4240e 间接 CALL（旗标 [0x37]=0）
    return nil, nil, 0                             // 0xd423d7-0xd423f5 全零返回区；返回码 [0x38]=0
}
```
- 返回值语义：三返回值 {json.RawMessage（恒 nil），error，int 状态码}。请求失败→Wrap("pot api err") + **10187**（0x27cb）；Unmarshal 失败→fundamental("unmarshal pot response err") + **10188**（0x27cc）；响应空 map→fundamental("pot response empty res") + **10188**；成功→nil, nil, **0**。成功路径把 pot 响应 map 以 `"pot_"+key` 为键逐项写回 gin Context（Set），下游 handler 从 Context 取值。
- 错误日志面：请求错误含 "context canceled" 子串时静默（0xd41e33 JGE 跳过 log.Error）；Unmarshal 空分支记的是**请求** paramJson 字符串而非响应体（0xd42095 RBX=[RSP+0x90] paramJson.array、0xd4209f RCX=[RSP+0x50] len，坐标级确认）。
- 三个 return-err 路径均先 cancel() 再返回；cancel 为 WithTimeout 闭包（间接调用 [RSP+0x1b8]+0x0），旗标 [RSP+0x37] 置 0。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| PotApiParam 装箱与 Marshal | 0xd41a8e CALL 0x40fd20；0xd41a96 `LEA RAX,[0xfcfea0]`（E5 size=16 kind=Struct）；0xd41aa0 CALL 0x521c60 |
| api 拼接 | 0xd41acc `LEA RCX,[0x10f4691]`("pot_api") + 0xd41ad3 CALL 0xd41760；0xd41adb `LEA RDI,[0x10f86b4]`("/parse-pot") + 0xd41aec CALL 0x459480 |
| WithTimeout | 0xd41b0f `LEA RBX,[0x2298dc0]`；0xd41b19 `LEA RAX,[0x1b007b0]`；0xd41b20 CALL 0x53ea60；cancel 存 [0x1b8] @0xd41b25 |
| Header 写入 | 0xd41b93 newobject(0xf4d800)+0xd41ba0/+0xd41ba8 填 0x10/"application/json"@0x10fe188；0xd41bd1 mapassign(0x1038960) |
| Filter 链 | 0xd41c60/0xd41c80 newobject(0xfd9fe0/0xff3100)；F=0xd257c0 @0xd431…见 0xd41c6d `LEA RDX,[0xd257c0]`+0xd41c74 存 [RAX]；0xd41d41 growslice(0xf84820)；0xd41d95 typedslicecopy |
| 请求错误分支 | 0xd41e00 TEST；0xd41e1d/0xd41e4a err.Error 间接；0xd41e2b strings.Index；0xd41f2f log.Error；0xd41f4d errors.Wrap；0xd41f77 `[RSP+0x38]=0x27cb`；0xd41f90 cancel 间接 |
| Unmarshal 空判 | 0xd42020 `MOV RBX,[RDX]`（*hmap）；0xd42028 `MOV RDX,[RBX]`（h.count）；0xd4202f/0xd42032 TEST+JZ |
| 迭代回写 Context | 0xd42062 mapiterinit；0xd423c6 循环头；0xd42380 concatstring2("pot_")；0xd423b7 CALL RDX（Set） |
| 三类返回码 | 10187 @0xd41f77；10188 @0xd42180/0xd422e3；0 @0xd423f5 |
| 栈扩容检查 | 0xd41a00-0xd41a0c 前导；0xd42481-0xd424b8 慢路径 |

## 并发面（Go 专项）
- 无共享状态读写：请求级局部变量；BeegoHTTPRequest 单协程构造-使用-丢弃。无锁/原子/sync、无 goroutine/channel（479 指令逐查；growslice/typedslicecopy 为编译器切片追加内联，非并发结构）。context.WithTimeout 计时器由 ctx 内部管理，cancel 在全部 4 条路径显式调用。FilterChain 回调（PrometheusBuilder）在 Bytes() 执行期内同步运行，无 escape 共享。

## 未决问题
1. PotApiParam 类型 @0xfcfea0（E5：size=16 kind=Struct、convTstring 装 string 形值）的具体字段名与 json tag 归 pot_api_entity（DW 名 paramStu 布局=单 string 两 piece）；实体层细目由实体模块报告承担，此处按形状记录。
2. 请求错误被 Wrap 后返回 10187、未重试；beego setting.Retries 本函数未设置（对照 so/vector 均 =1）——是否有意待源码对照（无源码，仅记录汇编事实）。

## 证据分级
E1 symtab/段表（24 类直呼目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（本函数 0 入边，出边为 E1/E2）；E5 ELF 数据直读（0xfcfea0/0xf8c260/0xf26420/0xf4f480 等类型描述符结构验证；字符串 "pot_api"/"/parse-pot"/"pot api err"/"pot_"/fundamental msg 0x110bf4b/0x1106a6c；gostr 头 0x1af5860/70/80）。
**§12 凭据自查：导出件无线索命中**（全部字符串字面量已枚举分类：仅端点/头部名/错误消息；无 ≥24 高熵字母数字串；无 Bearer/JWT 形体）。头部 Authorization 非本函数面（对照 vector FUNC-0xd56780 有静态 Authorization 站点，已在该函数列明）。
