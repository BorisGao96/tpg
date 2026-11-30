# FUNC-0xd36e80 — `openai_model_repo.(*repo).getFreeEndpoint`（oneapi 渠道端点/密钥选择器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (*repo) getFreeEndpoint(c gin_core.Context, modelType string, maxToken int) (string, string, string)`（DWARF prototype：~r0/~r1/~r2 三 string；返回实为 (Channel, ApiBase, ApiKey[idx])） |
| 源位 | repo_result.go:288（DWARF decl） |
| 指令数 | 339（entry 0xd36e80，排他端 0xd375b7=funcs_full.tsv end 列（末条 `JMP 0xd36e80`@0xd375b2+5B）；asm 头部 body_end(excl) 0xd375b6 恒小 1 禁用），body 0x737=1847B；pclntab 槽位 0xd36e80..0xd375c0=1856B 含对齐填充，两口径并存 |
| 槽位注记 | 下一槽位=FUNC-0xd375c0（removeImageMarkdown） |
| 入边 | 2 条 CALL_DIRECT（DB）：GetEmbeddingResult @0xd3b1a3、GetImagesGenerationsResult @0xd3bcf8 |
| 出边 | 42 条全 CALL_DIRECT（DB）：config.GetCnf、json.Marshal/Unmarshal、mapaccess2_faststr/mapaccess1_faststr/mapassign_faststr、fastrand、math/rand.Intn、log.Error×3、concatstring2、slicebytetostring、stringtoslicebyte、memequal、mapiternext（仅 mapiterinit 0x4141c0 一处动态表项）、panicIndex、newobject、duffzero/duffcopy、morestack |

**maxToken（第 4 参）全程未消费**：entry 仅 spill RCX/RBX（c）与 RDI/RSI（modelType），R8（maxToken）无任何 spill/读取（E2，asm 0xd36e9d-0xd36eb5）——预留参数（假设：与配额/Tpm-Rpm 限流相关但未接线）。

## 语义（伪源码重建；asm 逐坐标 + 伪代码 + DWARF + ELF 直读四方一致，E5）
```go
func (r *repo) getFreeEndpoint(c Context, modelType string, maxToken int) (string, string, string) {
    rateLimitCfg := map[string]struct{ ApiUrl string `json:"api_url"` }{} // 内联 makemap：hmap@RSP+0x278，hash0=fastrand @0xd36f07(0x45a600)
    cfgContent, err := config.GetCnf()                     // 0xd36f2a duffzero 512B → 0xd36f33 GetCnf(0xd17160) → duffcopy×2（512B 值返回）
    if err != nil {                                        // TEST RAX,RAX @0xd36f79（RAX=err.tab）
        log.Error(c, "model openai resource config read fail") // 0xd36fc0；串头 0x1af55b0→0x111d900(38B)
    } else {
        val, ok := cfgContent.OpenaiResource[modelType]    // OpenaiResource map[string][]configs.OpenaiResourceCfg @ConfigExtCnfFile+24（DWARF @0x16b995→typedef @0x16be21）；0xd36fda 类型 0xf8c320；0xd36ff1 mapaccess2(0x417a80)；键=modelType
        if !ok {
            val = cfgContent.OpenaiResource["default"]     // 0xd37016 "default"@0x10f3cb9/7；0xd37022 mapaccess1(0x4176c0)
        }
        tmp, err := json.Marshal(val)                      // 0xd37040 convTslice(0x40fdc0)+类型 0xf26560 → 0xd3704f Marshal(0x521c60)
        if err != nil {
            log.Error(c, "model openai resource config read fail:"+modelType) // 0xd3708f concatstring2("...fail:"@0x111f01c/0x27)→0xd37094 convTstring→0xd370e3 log.Error
        } else {
            rateLimitCfg[modelType] = struct{ApiUrl string}{string(tmp)} // 0xd370f2 slicebytetostring(0x459800)→0xd37126 mapassign(0x417e60, 类型 0xf96dc0)
        }
    }
    apiKeyBaseUrl := []openai_model_entity.ApiKeyBaseUrl{} // 0xd3716d newobject([]ApiKeyBaseUrl 切片类型)；局部变量
    apiUrl := rateLimitCfg[modelType].ApiUrl               // 0xd371a3 mapaccess1
    if err := json.Unmarshal([]byte(apiUrl), &apiKeyBaseUrl); err != nil { // 0xd371b1 stringtoslicebyte(0x4599c0)→0xd371c5 Unmarshal(0x51b400)
        log.Error(c, "unmarshal api key base url err", err.Error()) // 0xd37260 err.Error() 接口调用（itab+0x18）；0xd37290 串头 0x1af55c0→0x1111bd1(30B)；0xd37300 log.Error
        return "", "", ""                              // 0xd37305-0xd37312 三零串返回
    }
    apiKeyBaseUrlMap := map[string]ApiKeyBaseUrl{}     // 内联 makemap：hmap@RSP+0x248，hash0=fastrand @0xd37210；桶 1040B 栈分配（DWARF noalg.map.bucket[string]ApiKeyBaseUrl=1040B 印证）
    for _, val := range apiKeyBaseUrl {
        if len(val.Channel) == 6 && val.Channel == "oneapi" { // 0xd37353 CMP len,6；0xd37376 LEA "oneapi"@0x10f2da6；0xd37382 memequal(0x407780)
            apiKeyBaseUrlMap[val.OrganizationId] = val    // 0xd373a8 键=OrganizationId（@0x60=96 偏移，DWARF）；0xd373c7 mapassign(0x417e60, 类型 0xf96d60)
        }
    }
    var random ApiKeyBaseUrl
    for _, val := range apiKeyBaseUrlMap {                 // 0xd3746f mapiterinit(0x4141c0)；Go map 遍历起点随机
        if val.ApiBase == "" {                             // 0xd374b3 CMP [RSP+0x320],0（ApiBase.len @16+8）
            val.ApiBase = val.OrganizationId               // 0xd374be 从 OrganizationId 拷贝 {ptr,len}
        }
        random = val                                       // 0xd374de/0xd3750a duffcopy(0x4746de, 112B) 覆写 [RSP+0x3e8]
        break                                              // 后向边被编译器删除（无 mapiternext 调用、无回跳）→ 实际只取 map 任意一个元素
    }
    idx := rand.Intn(2)                                    // 0xd37513 MOV EAX,2 → 0xd37518 Intn(0x671c20)
    return random.Channel, random.ApiBase, random.ApiKey[idx] // 0xd3751d 读 ApiKey.len 边界检查（JNC panicIndex 0xd37528/0xd3756b）；返回寄存器装配 0xd3752a-0xd3755f
}
```
- `ApiKeyBaseUrl`（112B，DWARF @0x175a43）：`Channel string @0`、`ApiBase string @16`、`ApiKey []string @32`（DIE 0x7bbf0=[]string！）、`Quota int @56`、`ContentFilter string @64`、`Tpm int @80`、`Rpm int @88`、`OrganizationId string @96`。
- `configs.OpenaiResourceCfg`（112B，DWARF @0x16bed4）与 ApiKeyBaseUrl **逐字段同布局**（Channel/ApiBase/ApiKey []string/Quota/ContentFilter/Tpm/Rpm/OrganizationId）→ json.Marshal([]OpenaiResourceCfg) 产物可被 []ApiKeyBaseUrl 反序列化（默认字段名匹配，E5）。
- "先 Marshal 后立刻 Unmarshal 的往返" 借助局部 map `rateLimitCfg` 完成（map 为调用栈局部，hmap+桶均栈分配，非跨调用缓存——伪代码 unresolved 名 rateLimitCfg 为源码局部变量名）。
- 返回值语义：~r0=Channel（"oneapi"）、~r1=ApiBase（空则回退 OrganizationId）、~r2=ApiKey[rand.Intn(2)]——**在选中的 oneapi 渠道的密钥切片中随机取一条**（GetEmbeddingResult 用 ~r2 拼 `Bearer `，~r1 记日志，~r0 未消费）。

## 端点/协议语义（负载均衡语义判定）
- 渠道过滤：仅 `Channel=="oneapi"`（0x10f2da6 6B，ELF 直读）的资源配置入选；按 `OrganizationId` 去重建 map。
- 随机化双重来源：①Go map 遍历起点随机 → 选中的渠道（organization）随机；②`rand.Intn(2)` 在该渠道 `ApiKey []string` 中随机选一条密钥。
- 配置源：`config.GetCnf().OpenaiResource[modelType]`（缺省 `"default"` 键）→ JSON 往返 → []ApiKeyBaseUrl。
- **风险点（待验证假设 + P10 候选）**：`rand.Intn(2)` 与 `len(ApiKey)` 边界检查（0xd37525 CMP RAX,RCX; JNC panicIndex）——若某 oneapi 渠道 `ApiKey` 少于 2 条，idx=1 时将 `runtime panicIndex` panic（len=1 时 50% 概率、len=0 时 100%）。推断为对 "每渠道固定 2 键" 的隐式假设；真实配置下是否成立待动态验证。

## 并发面
- 两张 map、cfgContent、apiKeyBaseUrl 均为调用栈局部（内联 makemap + fastrand hash0 实证），无跨调用可变状态；并发安全（静态）。无 goroutine/channel/defer。
- 唯一全局读取为 `config.GetCnf()`（config 包全局，B14 已证 viper 只读装载）。

## 未决项
1. `rand.Intn(2)` 对 len(ApiKey)<2 的 panic 风险（P10 隔离动态验证候选；也建议 issue 登记）。
2. `Quota/Tpm/Rpm/ContentFilter` 字段在 json 往返中被携带但本函数未消费——"空闲度" 判定（函数名 getFreeEndpoint 暗示负载选择）并未实现，仅随机选键（待验证假设：完整选路逻辑可能上游另有实现，或为简化版）。
3. maxToken 未消费（上文）；`OpenaiResource` 配置的运行时观察值未随仓库提供，仅登记代码侧消费。

## 证据分级
E1 ELF（"oneapi"/"default"/两串头直读、symtab）；E2 asm 逐坐标（makemap 内联、mapiterinit 单元素遍历与后向边删除、rand.Intn 边界检查）；E3 DB 调用边（入 2 出 42）；E5 DWARF（ApiKeyBaseUrl/OpenaiResourceCfg/ConfigExtCnfFile.OpenaiResource@24）+ ELF 直读交叉。
