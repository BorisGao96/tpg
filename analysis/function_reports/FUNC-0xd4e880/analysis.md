# FUNC-0xd4e880 — `app/internal/web/repository/api_repo/sensitive_word_repo.getAuthHeader`（签名鉴权头构造）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getAuthHeader(params map[string]string, ak string, sk string) map[string]string`（DWARF 原型：void ...(map[string]string params, string ak, string sk, map[string]string ~r0)。包内小写未导出；ak/sk 为调用方传入参数——本函数不含凭据字面量） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:710（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 364（entry 0xd4e880，排他端 0xd4f025，body 1957B=0x7a5；asm 头部标签 body_end(excl)=0xd4f024 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=1984（=0x7c0，pclntab 槽位口径 entry..next entry 0xd4f040，含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED（1 个调用方，本包）：(*repo).GetAiCloudImageResult @0xd4dfed（包外无入边——小写未导出） |
| 出边 | 直呼 24 个去重目标：time.Now(0x4d8300) @0xd4e8c5、@0xd4e9d4 区 / runtime.convT64(0x40fca0) ×2 / fmt.Sprintf(0x5001c0) ×3（"%d"×2、"%s%s=%s"）/ math/rand.Seed(0x671aa0) @0xd4e9d4 区 / math/rand.Intn(0x671c20) @0xd4e9e0 / duffzero 入口 0x47438b（96B=hiter 结构，E5）@0xd4ea54 / runtime.mapiterinit(0x4141c0) @0xd4ea74 / runtime.mapiternext(0x414460) @0xd4ea96 / runtime.growslice(0x4556e0) / runtime.gcWriteBarrier2(0x473cc0) 多处 / runtime.convTslice(0x40fdc0) / sort.Sort(0x4bcf20) @0xd4eb6f / runtime.convTstring ×3(0x40fd20) / runtime.mapaccess1_faststr(0x4176c0) @0xd4ec2d / md5Encode(0xd4f040) @0xd4ecb4、@0xd4ecd9 / runtime.concatstring2(0x459480) @0xd4ecd4 区 / runtime.concatstrings(0x459240) @0xd4eb60 / runtime.stringtoslicebyte(0x4599c0) ×2 / hashMacSha1(0xd4f0e0) @0xd4ee23 / base64.(*Encoding).EncodeToString(0x4bba80) @0xd4ee40 / runtime.concatstring3(0x459520) @0xd4ee80 区 / runtime.makemap_small(0x412de0) @0xd4ee80 区 / runtime.mapassign_faststr(0x417e60) ×4 / runtime.morestack_noctxt.abi0(0x471de0) @0xd4f000；间接 0 条。morestack 回环 0xd4f020→入口 |

## 语义（伪源码重建；反汇编+反编译三方一致；ELF 直读覆盖关键常量与 itab）
```go
// repo_result.go:710
func getAuthHeader(params map[string]string, ak string, sk string) map[string]string {
    nowTime := fmt.Sprintf("%d", time.Now().Unix())      // 0xd4e8c5 CALL time.Now；0xd4e920 convT64(int64 类型 0xf3a700，E5)
                                                         // 0xd4e958 CALL fmt.Sprintf("%d"@0x10e9104 len2)
    rand.Seed(time.Now().UnixNano())                     // 0xd4e9d4 区 CALL time.Now + 0xd4e9d4 CALL rand.Seed(0x671aa0)
                                                         // UnixNano 内联运算：ext*1e9 + (wall&0x3fffffff) − 0x5e4dfc14c2e60000（Ghidra 呈现）
    randNum := fmt.Sprintf("%d", rand.Intn(8999)+1000)   // 0xd4e9e0 CALL rand.Intn(0x671c20)（arg 8999）；+1000 后 0xd4ea2c 区 Sprintf("%d")
                                                         // → 4 位随机数串（1000..9999）
    keys := []string{}                                   // 0xd4ea54 CALL duffzero(0x47438b，96B=hiter 迭代器结构，E5)
    for key := range params {                            // 0xd4ea74 CALL mapiterinit(0x4141c0)；循环内 0xd4ea96 CALL mapiternext(0x414460)
        keys = append(keys, key)                         // growslice(0x4556e0) 追加语义
    }
    sort.Sort(sort.StringSlice(keys))                    // 0xd4eb6f CALL sort.Sort(0x4bcf20)；eface itab=0x1afe2e0（sort.StringSlice→sort.Interface，nm+E5）
    strParams := ""                                      // 0xd4eae0 区起逐 key：convTstring×3 + 0xd4ec2d CALL mapaccess1_faststr(0x4176c0)
    for _, key := range keys {                           // 0xd4ec78 CALL fmt.Sprintf("%s%s=%s"@0x10f46b4 len7)
        strParams = fmt.Sprintf("%s%s=%s", strParams, key, params[key])
    }
    sign := md5Encode(strParams)                         // 0xd4ecb4 CALL md5Encode(0xd4f040)①
    sign = md5Encode(sign + randNum)                     // 0xd4ecd4 区 concatstring2(0x459480)；0xd4ecd9 CALL md5Encode②（双 MD5+随机盐）
    splice := strings.Join([]string{                     // 0xd4eb60 CALL concatstrings(0x459240)；7 元素 {ptr,len} 栈数组（Ghidra local_78 区）
                ak, "\n", nowTime, "\n", randNum, "\n", sign}, "\n")
                                                         // "\n" 1B 字面量 ×3（Ghidra local_68/48/28）
    auth := base64.StdEncoding.EncodeToString(           // 0xd4ee40 CALL base64.(*Encoding).EncodeToString(0x4bba80)
                hashMacSha1([]byte(splice), []byte(sk))) // 0xd4ee23 CALL hashMacSha1(0xd4f0e0)；stringtoslicebyte ×2 转参
                                                         // StdEncoding 全局（Ghidra encoding_base64_StdEncoding）
    auth = ak + ":" + auth                               // 0xd4ee80 区 concatstring3(0x459520)（":" 1B）
    h := make(map[string]string)                         // makemap_small
    h["Auth-Ver"] = "1.0"                                // key 8B @0x10f605f；值 3B @0x10e9352（E5 直读 "1.0"，LEA @0xd4eec8）
    h["Authorization"] = auth                            // key 13B @0x10fabe4（LEA @0xd4eee1）
    h["Auth-Time"] = nowTime                             // key 9B @0x10f7400（LEA @0xd4ef37）
    h["Rand-Num"] = randNum                              // key 8B @0x10f6067（LEA @0xd4ef8d）
    return h
}
```
- 返回值语义：AI 开放平台式签名头——Auth-Time=秒级时间戳、Rand-Num=1000..9999 随机数、Authorization=`ak + ":" + base64(HMAC-SHA1(ak+"\n"+nowTime+"\n"+randNum+"\n"+md5(md5(排序参数串)+randNum), sk))`、Auth-Ver="1.0"。签名原材料：params 各键排序后 `k=v` 串接、双 MD5 加 randNum 盐、HMAC-SHA1 密钥为 sk（调用方传入）。ak/sk 均为参数，本函数无内联凭据（§12 自查通过）。
- rand.Seed 显式播种（每次调用重播种全局源）——Go 并发注意点：math/rand 全局源自带锁，无竞态，但全局 Seed 影响进程级随机序列（行为事实登记）。
- DWARF 未解析局部名：nowTime、randNum、keys（[]string）、strParams、sign、splice、auth、key。
- 帧大小 0x1e8 级；hiter 迭代器 96B duffzero 区。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 时间戳与随机数 | 0xd4e8c5 CALL 0x4d8300；0xd4e920 convT64；0xd4e958 Sprintf "%d"@0x10e9104；0xd4e9d4 区 rand.Seed 0x671aa0；0xd4e9e0 rand.Intn(8999)；0xd4ea2c 区 Sprintf |
| keys 收集与排序 | 0xd4ea54 CALL 0x47438b（duffzero 96B/8 指令=hiter，E5）；0xd4ea74 mapiterinit/0xd4ea96 mapiternext；0xd4eb6f CALL sort.Sort + itab 0x1afe2e0 |
| 参数串拼装 | 0xd4ec2d mapaccess1_faststr；0xd4ec78 Sprintf "%s%s=%s"@0x10f46b4 |
| 双 MD5 签名 | 0xd4ecb4 + 0xd4ecd9 CALL 0xd4f040；0xd4ecd4 区 concatstring2 |
| splice 7 段拼串 | 0xd4eb60 CALL 0x459240（concatstrings） |
| HMAC + base64 | 0xd4ee23 CALL 0xd4f0e0；0xd4ee40 CALL 0x4bba80；0xd4ee80 区 concatstring3 |
| 结果 map 四键 | Auth-Ver@0xd4ee90(0x10f605f)/Authorization@0xd4eee1(0x10fabe4)/Auth-Time@0xd4ef37(0x10f7400)/Rand-Num@0xd4ef8d(0x10f6067)；值 "1.0"@0x10e9352 |
| 栈扩容检查 | 0xd4e880-0xd4e88c 前导；0xd4f000 CALL 0x471de0 + 0xd4f020 JMP 回入口 |

## 并发面（Go 专项）
- 无 goroutine/channel/锁/原子构造（364 指令逐查）。并发相关行为事实：rand.Seed 每调用重播种 math/rand 全局源（0xd4e9d4），多协程并发调用本函数时会相互覆盖全局种子——全局源内部有锁无数据竞态，但随机序列可预测性/重复性受影响；属行为登记而非缺陷判定。

## 未决问题
1. ak/sk 实参来源（GetAiCloudImageResult 传入两个 32B 十六进制字面量，坐标 0x1114905/0x1114925，§12 已在彼处脱敏登记）——本函数按参数处理，无凭据暴露。
2. 签名算法与服务端校验契约归接口文档域，逆向侧登记算法步骤即可。

## 证据分级
E1 symtab/段表（24 个去重直呼目标、sort itab 0x1afe2e0）；E2 asm/伪代码逐坐标；E3 DB 调用边（1 DETERMINED）；E5 ELF 数据直读（四头键字面量、"1.0"、"%d"/"%s%s=%s" 格式串、duffzero 96B=hiter 实测、sort itab 符号）。
