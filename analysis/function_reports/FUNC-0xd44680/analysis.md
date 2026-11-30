# FUNC-0xd44680 — `search_result_repo.generateAuthorizationHeader`（HMAC-SHA256 请求签名器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func generateAuthorizationHeader(accessKey, secret, headerDate, requestUri string) string`（DWARF 原型：void generateAuthorizationHeader(string accessKey, string secret, string headerDate, string requestUri, string ~r0)；4 入参×2 词=RAX..R10，0xd44692-0xd446bf 全部溢出与 R10 直用一一对应） |
| 源位 | /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:64（DWARF decl_line 64 与 pcfile 一致） |
| 指令数 | 114（entry 0xd44680，排他端 0xd448a7，body 551B=0x227；asm 头部标签 0xd448a6 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=576（=0x240，pclntab 槽位口径 entry..next entry 0xd448c0，含对齐填充 25B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条全 DETERMINED：FUNC-0xd448c0（同包 (*repo).GetResult，坐标 0xd44d29，实参 ak/sk/date/requestUri 四串见该报告） |
| 出边 | 直呼 11 条：0xd446d9/0xd44700/0xd447f3/0xd44813→0x40fd20 runtime.convTstring ×4 / 0xd4472f、0xd44842→0x5001c0 fmt.Sprintf ×2 / 0xd44750、0xd44780→0x4599c0 runtime.stringtoslicebyte ×2 / 0xd44765→0x6e4980 crypto/hmac.New / 0xd447cb→0x4bba80 encoding/base64.(*Encoding).EncodeToString / 0xd44875→0x471de0 morestack_noctxt.abi0；间接 2 条：0xd4479c CALL RSI=[itab+0x38]（hmac.Hash iface fun[4]=Write，方法名按 itab 字典序排布：BlockSize,Reset,Size,Sum,Write）、0xd447b6 CALL RDX=[itab+0x30]（fun[3]=Sum） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:64
func generateAuthorizationHeader(accessKey, secret, headerDate, requestUri string) string {
    requestLine := fmt.Sprintf("GET %s HTTP/1.1\ndate: %s",       // 0xd44716 LEA RAX,[0x1109044]（24B ELF 直读="GET %s HTTP/1.1\ndate: %s"）
                              requestUri, headerDate)             // 0xd446d3-0xd446de convTstring(requestUri)→any@[RSP+0x48]；0xd446ef-0xd44705 convTstring(headerDate)→any@[RSP+0x58]
                                                                  // 0xd44722 EDI=2（[2]any）；0xd4472f CALL fmt.Sprintf
    h := hmac.New(sha256.New, []byte(secret))                     // 0xd4473e RCX=[RSP+0x90]/0xd44748 RBX=[RSP+0x88]=secret；0xd44750 stringtoslicebyte(buf=nil)
                                                                  // 0xd4475e LEA RAX,[0x19c0350]（funcval→0x543c60=crypto/sha256.New，ELF 指针直读）；0xd44765 CALL hmac.New
    h.Write([]byte(requestLine))                                  // 0xd44780 stringtoslicebyte(sign)；0xd4478a MOV RSI,[RDX+0x38]；0xd4479c CALL RSI（iface itab.fun[4]=Write，RBX/RCX/RDI=slice{ptr,len,cap}）
    signature := base64.StdEncoding.EncodeToString(h.Sum(nil))    // 0xd447a3 MOV RCX,[RCX+0x30]=fun[3]=Sum；0xd447ac-0xd447b3 RBX/RCX/RDI=0（b=nil）；0xd447b6 CALL RDX
                                                                  // 0xd447b8 MOV RDX,[0x2261cc8]=encoding/base64.StdEncoding（symtab BSS 全局）；0xd447cb CALL EncodeToString
    return fmt.Sprintf(`hmac username="%s", algorithm="hmac-sha256", headers="request-line date", signature="%s"`,
                       accessKey, signature)                      // 0xd447da-0xd447ff convTstring(accessKey)/convTstring(signature)→[2]any；0xd44829 LEA RAX,[0x1137fd9]（88B ELF 直读=上述模板）；0xd44842 CALL fmt.Sprintf；0xd4484c RET
}
```
- itab 方法槽序证据：hash.Hash 接口方法按名字典序 fun[0..4]=BlockSize,Reset,Size,Sum,Write（itab.fun 起始 +0x18），故 +0x38=Write、+0x30=Sum——与实参形状（Write(p []byte) 三词、Sum(b []byte) 全零）互证；两次调用 receivers 均 RAX=[RSP+0x40]=h.data。
- any 元素类型字 0xf3a4c0 与 B18 GetCnf zap 参数的 string 类型描述符同值（0xd446de/0xd44705 LEA）。
- 三串 ELF 直读核对：模板 1（24B @0x1109044）、模板 2（88B @0x1137fd9）、funcval @0x19c0350→0x543c60。
- 签名算法事实：RFC-style request-line 签名（GET 行+date 头），HMAC-SHA256(secret)，base64 StdEncoding，格式串固定 headers="request-line date"。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| request-line 模板 | 0xd44716 LEA RAX,[0x1109044]（24B 直读） |
| sha256.New funcval | 0xd4475e LEA RAX,[0x19c0350]（内容 0x543c60=crypto/sha256.New ELF 直读） |
| hmac.Write 间接调用 | 0xd4478a MOV RSI,[RDX+0x38] → 0xd4479c CALL RSI |
| h.Sum(nil) 间接调用 | 0xd447a3 MOV RCX,[RCX+0x30] → 0xd447b6 CALL RDX（RBX/RCX/RDI 全零） |
| base64 StdEncoding 全局 | 0xd447b8 MOV RDX,[0x2261cc8]（symtab B） |
| Authorization 模板 | 0xd44829 LEA RAX,[0x1137fd9]（88B 直读） |

## 并发面（Go 专项）
无锁/goroutine/channel/defer/panic（114 条指令逐查）；每次调用新建 hmac.Hash，无共享可变状态，无静态竞争嫌疑。

## 未决问题
1. accessKey/secret 为调用方传入（GetResult 传入二进制内嵌常量 0x1103de0(20B)/0x111fe07(40B)，按 AGENTS §12 在报告中脱敏，仅登记坐标与形状）；密钥管理属安全审计线（建议随批次收口登记 issue），本函数不引入新凭据。
2. 服务端校验行为（是否严格按该 request-line 格式）属 P10 隔离验证范围。

## 证据分级
E1 symtab（hmac.New/base64/StdEncoding/sha256.New 全链符号）；E2 asm/伪代码逐坐标；E3 DB 入边 1 条 DETERMINED；E5 ELF 直读（两模板串、funcval 指针、StdEncoding 全局地址）+ itab 槽序推演与实参形状互证。
