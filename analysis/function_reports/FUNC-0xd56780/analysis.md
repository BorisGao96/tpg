# FUNC-0xd56780 — `app/internal/web/repository/api_repo/vector_model_repo.(*repo).GetResult`（向量模型审校）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) GetResult(c gin-core.Context, vectorId string, input string) (vector_model_entity.VectorModelResponse, error, int)`（DWARF 原型含双份返回叠影；RTTI 方法签名 func (*repo) GetResult(core.Context, string, string) (vector_model_entity.VectorModelResponse, error, int)；方法属型 *vector_model_repo.repo @0xfae520。Golang info @0x21cac98） |
| 源位 | /go/src/app/internal/web/repository/api_repo/vector_model_repo/repo_result.go:58（DWARF decl 与伪代码头 Golang source 行一致，无双口径分歧） |
| 指令数 | 737（entry 0xd56780，排他端 0xd577f7，body 4215B=0x1077；asm 头部标签 body_end(excl)=0xd577f6 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=4224（=0x1080，pclntab 槽位口径 entry..next entry 0xd57800，含对齐填充 9B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条静态入边（导出方法，经 repo 接口动态调用）；方法属型 *vector_model_repo.repo @0xfae520 |
| 出边 | 直呼 23 类（全部经 symtab 解析）：runtime.newobject(0x412380) @0xd5680a/0xd57072/0xd5712e/0xd571c0/0xd571e0/0xd57380/0xd57525/0xd57614 / duffzero 入口 0x47434b（48B 栈上 hmap）@0xd5684f/0xd569ca/0xd56d8a / runtime.fastrand(0x45a600) @0xd56868/0xd569e3/0xd56da3（内联 makemap_small hash0） / runtime.mapassign_faststr(0x417e60) @0xd5688f/0xd568d5/0xd56920/0xd56966/0xd56a0a/0xd56a36/0xd56a62/0xd56a8e/0xd56dca/0xd56e12/0xd56e58/0xd56ecd/0xd570ad/0xd57169 / intid.ApiKeyString(0xd1ab20) @0xd56aaf / duffcopy 入口 0x4746ec @0xd56aea（param.Provider ← gostr_zhinao 0x1b06420） / runtime.mapaccess1_faststr(0x4176c0) @0xd56b32/0xd56b63 / intid.IsSafeBool(0xd1a460) @0xd56bac / runtime.convT(0x40fac0) @0xd56be0 / encoding/json.Marshal(0x521c60) @0xd56bef / err.Error（间接 CALL RCX @0xd56c11） / runtime.newobject 重复 / log.Error(0xd1bea0) @0xd56ca6/0xd57444/0xd575f6 / errors.Wrap(0xa57240) @0xd56cc4/0xd57462 / 本包 getDomain(0xd56640) @0xd56e83/0xd56f08 / runtime.concatstring2(0x459480) @0xd56ea0/0xd56f21 / runtime.mapaccess2_faststr(0x417a80) @0xd56f52 / 本包 getTimeout(0xd56660) @0xd56f80 / context.WithTimeout(0x53ea60) @0xd56f96 / httplib.NewBeegoRequestWithCtx(0xd08240) @0xd56fef / runtime.convTslice(0x40fdc0) @0xd5700e / httplib.(*BeegoHTTPRequest).Body(0xd08580) @0xd57025 / net_textproto.CanonicalMIMEHeaderKey(0x741300) @0xd57059/0xd57115 / runtime.growslice(0x4556e0) @0xd572a0 / runtime.typedslicecopy(0x418c60) @0xd572ee / httplib.(*BeegoHTTPRequest).Bytes(0xd0a560) @0xd57348 / json.Unmarshal(0x51b400) @0xd57510 / runtime.slicebytetostring(0x459800) @0xd57556 / errors.callers(0xa58220) @0xd57600 / runtime.morestack_noctxt.abi0(0x471de0) @0xd577ca；间接 4 条：CALL RCX err.Error @0xd56c11/0xd5736a，CALL R8/RAX/RAX cancel @0xd574bb/0xd576af/0xd57734 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:58
func (r *repo) GetResult(c Context, vectorId string, input string) (VectorModelResponse, error, int) {
    response := new(VectorModelResponse)           // 入口寄存器 RAX=r，RBX/RCX=c→[0x548]/[0x550]，RDI/RSI=vectorId→[0x558]/[0x560]，R8/R9=input→[0x568]/[0x570]
                                                   // 0xd56803 LEA RAX,[0xfcffa0]（E5 size=24 kind=Struct：Result 切片@+0）；0xd5680a newobject→[0x118]；0xd56817 Result=nil
    modelMap := map[string]string{                 // 0xd5684f duffzero(0x47434b)+0xd56868 fastrand（栈上 hmap 48B，hash0@+0xC→[RSP+0x1b4]）
        "360GPT_S2_V9.5": "text-embedding-ada-002",    // key 0x10fc6bb(14B)；值 0x1106a82(22B, E5 直读 'text-embedding-ada-002')
        "360GPT_S2_V9.6": "embedding_m3e_base_v1",     // key 0x10fc6c9；值 0x110552a(21B)
        "360GPT_S2_V9.8": "embedding_s1_v1.1",         // key 0x10fc6d7；值 0x11001e2(17B)
        "360GPT_S2_V9":   "embedding_s1_v1.1",         // key 0x10f9d89(12B)；同一值 0x11001e2
    }                                              // mapassign @0xd5688f/0xd568d5/0xd56920/0xd56966（类型 0xf8c260，E5 elem=string）
    topScore := map[string]float64{                // 0xd569ca duffzero(0x474362)+0xd569e3 fastrand；类型 0xf8c3e0（E5 elem=0xf3a600 Float64）
        "360GPT_S2_V9.5": 0.9, "360GPT_S2_V9.6": 0.9,      // 常量 0x1af0f10（E5 直读 =0.9）
        "360GPT_S2_V9.8": 0.95, "360GPT_S2_V9": 0.95,      // 常量 0x1af0f18（=0.95）
    }                                              // mapassign @0xd56a0a/0xd56a36/0xd56a62/0xd56a8e
    apiKeyPart := intid.ApiKeyString(c)            // 0xd56aaf CALL 0xd1ab20 → ptr [0xb0]
    if len(apiKeyPart) > 6 { apiKeyPart = apiKeyPart[:6] }     // 0xd56ac0 CMP RBX,0x6；0xd56ac6 MOV EBX,0x6（截断至 ≤6 字符）→ [0x60]
    var param VectorModelParam                     // 0xd56ad0 LEA RDI,[RSP+0x1d8]（栈结构，类型 0x10775a0 E5 size=96 kind=Struct）
    param.Provider = "zhinao"                      // 0xd56ad8 LEA RSI,[0x1b06420]（gostr 头→"zhinao" 6B）；0xd56aea CALL duffcopy(0x4746ec,16B) 至 [0x1d8]
    param.Input = input                            // 0xd56af3/0xd56b03 {ptr,len}→[0x1e8]/[0x1f0]
    param.Score = topScore[vectorId]               // 0xd56b13-0xd56b32 mapaccess1（缺键 0.0）→ [0x200]
    param.Model = modelMap[vectorId]               // 0xd56b44-0xd56b63 mapaccess1（缺键 ""）→ [0x208]/[0x210]
    param.ApiKeyPart = apiKeyPart                  // 0xd56b7f/0xd56b8f {ptr,len}→[0x228]/[0x230]
    if intid.IsSafeBool(c) {                       // 0xd56bac CALL 0xd1a460；0xd56bb1 TEST AL；0xd56bb3 JZ 跳过
        param.URL = "api_global_intervene"         // 0xd56bb5 LEA RCX,[0x11043a8]（20B，E5 直读 'api_global_intervene'）；[0x218]/[0x220]
    }
    paramJson, mErr := json.Marshal(param)         // 0xd56bd0 LEA RAX,[0x10775a0]+0xd56be0 CALL convT；0xd56bef CALL Marshal；paramJson{[0x90],[0x48],[0x50]} mErr{RDI,RSI}
    if mErr != nil {                               // 0xd56bf4 TEST RDI；JZ 0xd56d42
        log.Error(c, "post vector model marshal param err", mErr.Error())      // 0xd56c11 err.Error 间接；gostr 头 0x1af5a10→35B；0xd56ca6 log.Error
        return *response, errors.Wrap(mErr, "post vector model marshal param err"), 10204     // 0xd56cb8 LEA RCX,[0x1118f69]（35B）；0xd56cc4 errors.Wrap；返回码 [0x38]=0x27dc=10204
                                                   // ⚠ 本路径 cancel 尚未创建（WithTimeout 在后），直接返回——汇编无 cancel 调用、旗标 [0x37] 未清（E2 事实，见未决 2）
    }
    apiMap := map[string]string{                   // 0xd56d8a duffzero+0xd56da3 fastrand（栈上 hmap）
        "360GPT_S2_V9.5": <80B  http://beta.llm.qihoo.net/…>,      // 值 0x113713d len 0x50（形状：http:// 明文、beta 主机、无查询串；§12 端点类不计凭据，坐标+形状记录）
        "360GPT_S2_V9.6": <104B http://beta.llm.qihoo.net/…>,      // 值 0x113901f len 0x68（同形状）
        "360GPT_S2_V9.8": <50B  http://beta.llm.qihoo.net/v1/…>,   // 值 0x112a153 len 0x32（同形状）
    }                                              // mapassign @0xd56dca/0xd56e12/0xd56e58
    apiMap["360GPT_S2_V9"] = getDomain() + "/v1/intervene/moderations"     // 0xd56e83 CALL getDomain；0xd56ea0 concatstring2（0x110a9f4,25B）；0xd56ecd mapassign
    fallback := getDomain() + "/v1/intervene/moderations"                  // 0xd56f08 CALL；0xd56f21 concatstring2 → {ptr:[0xb8],len:[0x68]}
    api, ok := apiMap[vectorId]                    // 0xd56f3b-0xd56f52 mapaccess2 → ok BL→[0x36]，值{[0x108],[0x78]}
    timeout := getTimeout("vector_model")          // 0xd56f6f LEA RAX,[0x10fa785]（12B）；0xd56f80 CALL 0xd56660
    ctx, cancel := context.WithTimeout(context.Background(), timeout)  // 0xd56f85-0xd56f96；cancel→[0x528]，旗标 [0x37]=1
    if ok { api = apiMap[vectorId] } else { api = fallback }           // 0xd56fa8-0xd56fdd CMOVNZ 双字选择
    req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")            // 0xd56fef CALL 0xd08240 → [0xf8]
    req.Body(paramJson)                            // 0xd5700e convTslice；0xd57025 CALL Body（[]byte 0xf293e0）→ req2 [0x80]
    req2.Setting.Retries = 1                       // 0xd57033 `[RAX+0x78]=1`
    req2.Header["Content-Type"] = ["application/json"]                 // 0xd5704d-0xd570ec
    req2.Header["Authorization"] = [<静态 470B 串 @0x113f51f>]         // §12 静态凭据站点②：0xd57109 CanonicalMIME("Authorization" @0x10fabe4,13B)；0xd57127 newobject([1]string)；0xd5713b 值长 0x1d6=470；0xd57143 LEA RCX,[0x113f51f]；0xd57169 mapassign
    req2.FilterChains = append(…, PrometheusBuilder{Api: api, Module: "vector_model"}.FilterChain)     // 0xd571b7/0xd571e0 newobject；F=0xd257c0；Module{0x10fa785,12}；0xd572a0 growslice；0xd572ee typedslicecopy
    res, err := req2.Bytes()                       // 0xd57348 CALL Bytes
    if err != nil {                                // 0xd5734d TEST RDI；JZ 0xd574f4
        log.Error(c, "vector model api err", err.Error(), input)       // 0xd5736a err.Error；0xd57380 newobject([3]iface 0xf4f480)；gostr 头 0x1af5a20→20B；0xd573f4 convTstring(input)；0xd57444 log.Error
        cancel()                                   // 0xd574bb CALL（旗标清 0 @0xd574ab）
        return *response, errors.Wrap(err, "vector model api err"), 10205              // 0xd57456 LEA RCX,[0x1104394]（20B）；0xd57462 errors.Wrap；返回码 [0x38]=0x27dd=10205
    }
    err = json.Unmarshal(res, response)            // 0xd57501 LEA RDI,[0xf20ee0]（*VectorModelResponse 指针类型）；0xd57510 CALL json.Unmarshal
    if err != nil {                                // 0xd57515 TEST RAX；JNZ err 支
        log.Error(c, "unmarshal vector model response err res:", string(res), input)   // gostr 头 0x1af5a30→40B；0xd57556 slicebytetostring；0xd575a6 convTstring(input)；0xd575f6 log.Error
        cancel()                                   // 0xd576af CALL（旗标清 0 @0xd5769f）
        return *response, errors.New("unmarshal vector model response err"), 10206     // 0xd57600 callers；0xd57614 fundamental(0x1005b80)；msg{0x1118f8c,35B}；itab 0x1af6520；返回码 0x27de=10206
    }
    cancel()                                       // 0xd57734 CALL（旗标清 0 @0xd57724）
    return *response, nil, 0                       // 0xd576e7-0xd57712 response 三字（Result 切片）透传
}
```
- 返回值语义：三返回值 {VectorModelResponse{Result []…}，error，int 状态码}。Marshal 失败→Wrap + **10204**（0x27dc）；请求失败→Wrap("vector model api err") + **10205**（0x27dd）；Unmarshal 失败→fundamental + **10206**（0x27de）；成功→透传 response + {nil, 0}。
- 模型路由：vectorId（"360GPT_S2_V9.5/9.6/9.8/V9"）查静态 modelMap 得上游模型名（text-embedding-ada-002 / embedding_m3e_base_v1 / embedding_s1_v1.1）、查 topScore 得 0.9/0.95 缺省评分（缺键 0.0/""）、查 apiMap 得上游端点（三条 beta 环境 URL，缺键用 getDomain()+"/v1/intervene/moderations" 兜底）。
- **§12 静态凭据站点②（本批最重）**：`Authorization` 请求头的值是二进制内嵌 **470 字节静态串 @0x113f51f**（形状 `Bearer eyJ…`＝JWT 三段式：`Bearer ` 前缀 + 两枚 '.' 分隔的 base64url 段；熵 5.65bit/char，alpha 399/digit 68/special " ."）。**值本身不写入任何交付文件**，仅坐标+形状。导出件仅含 `&DAT_0113f51f` 符号，无需导出件脱敏/pin 重算；站点待 ISSUE 登记。
- apiMap 三条 URL 均 `http://beta.llm.qihoo.net`（内部 beta 端点，无查询参数——E5 直读形状复核无 '?'），按纪律端点不计凭据，坐标+形状记录。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| response 分配 | 0xd56803 `LEA RAX,[0xfcffa0]`；0xd5680a newobject；0xd56817 Result=nil |
| modelMap 四键 | mapassign @0xd5688f/0xd568d5/0xd56920/0xd56966；键 0x10fc6bb/c9/d7、0x10f9d89；值 0x1106a82/0x110552a/0x11001e2 |
| topScore 四键 | mapassign @0xd56a0a/0xd56a36/0xd56a62/0xd56a8e；常量 0x1af0f10=0.9 / 0x1af0f18=0.95（E5 f64 直读） |
| ApiKeyPart 截断 | 0xd56ac0 `CMP RBX,0x6`；0xd56ac6 `MOV EBX,0x6` |
| param 六字段 | Provider duffcopy @0xd56aea（0x1b06420）；Input @0xd56af3/b03；Score @0xd56b32→[0x200]；Model @0xd56b63→[0x208/0x210]；URL @0xd56bb5（0x11043a8）；ApiKeyPart @0xd56b7f/b8f |
| Marshal+返回码 10204 | 0xd56bd0 convT；0xd56bef Marshal；0xd56cc4 Wrap；0xd56d04 `[RSP+0x38]=0x27dc`；本路径无 cancel（0xd56cc9-0xd56d41 直落 RET） |
| apiMap 三键+兜底 | mapassign @0xd56dca/0xd56e12/0xd56e58（值 0x113713d/0x113901f/0x112a153）；V9 键 @0xd56ecd；兜底 @0xd56f08-0xd56f21 |
| ok CMOVNZ 选择 | 0xd56fa8-0xd56fdd（ok→[0x108]/[0x78]，否则 [0xb8]/[0x68]） |
| **§12 Authorization 头** | 0xd57109 `LEA RAX,[0x10fabe4]`；0xd57115 CALL 0x741300；0xd5713b `[RAX+8]=0x1d6`；0xd57143 `LEA RCX,[0x113f51f]`；0xd57169 mapassign(0x1038960) |
| Retries | 0xd57033 `[RAX+0x78]=1` |
| 三类返回码 | 10204 @0xd56d04；10205 @0xd574a2；10206 @0xd57696 |
| 栈扩容检查 | 0xd56780-0xd5678c 前导；0xd577a7-0xd577f2 慢路径 |

## 并发面（Go 专项）
- 无共享状态：modelMap/topScore/apiMap 均为栈上 hmap（duffzero+fastrand 内联 makemap_small，不逃逸），param 为栈结构。无锁/原子/sync、无 goroutine/channel/defer/panic（737 指令逐查）。cancel 在 Bytes-err/Unmarshal-err/成功 3 条路径显式调用；Marshal-err 路径在 WithTimeout 之前返回故无 cancel（旗标未置，无泄漏）。Retries=1 重试由 beego 内部同步处理。

## 未决问题
1. VectorModelParam 字段名（E5 size=96；asm 布局 Provider/Input/[+32 空 8B]/Score/Model/URL/ApiKeyPart——+0x20 处 8 字节未写入，或为对齐/未识别字段）与 VectorModelResponse.Result 元素类型归 vector_model_entity 实体报告。
2. **Marshal-err 路径不调 cancel 且不置旗标**：此时 WithTimeout 尚未执行（代码序使然），非泄漏；但与 so_model 同构路径一致（其 Marshal-err 亦无 cancel）——按汇编事实记录，源码层是否有意归后续对照。
3. **§12 站点②登记**：Authorization 静态 JWT @0x113f51f（470B Bearer eyJ 形状）待 ISSUE 登记（本批列明，登记由 registrar 汇总）。
4. apiMap 三条 beta 主机 URL（0x113713d/0x113901f/0x112a153，80/104/50B，无查询串）为端点类：坐标+形状已录；完整 URL 值不入交付件（导出件亦不含），如需主机名级事实由 registrar 决策。

## 证据分级
E1 symtab/段表；E2 asm/伪代码逐坐标；E3 DB 调用边（0 入边）；E5 ELF 数据直读（0xfcffa0/0x10775a0/0xf8c260/0xf8c3e0/0xf20ee0/0xf84820 类型结构验证；浮点常量 0.9/0.95；模型名 3 枚、"api_global_intervene"、gostr_zhinao 0x1b06420、gostr 头 0x1af5a10-30）。
**§12 凭据自查**：伪代码导出件字符串枚举无凭据值命中；ELF 级复核命中**站点②**（0x113f51f，470B Bearer JWT，值不在导出件内→无需导出件脱敏、metadata pin 不变，坐标+形状记录如上）；apiMap URL 无查询参数复核排除 key= 内嵌。
