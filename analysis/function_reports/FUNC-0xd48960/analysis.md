# FUNC-0xd48960 — `app/internal/web/repository/api_repo/sensitive_word_repo.buildPassthrough`（透传请求体构造）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func buildPassthrough(externalId string, appName string) string`（DWARF 原型：void ...buildPassthrough(string externalId, string appName, string ~r0)；Golang stacktrace: func ...(struct? {8, 8}, struct? {8, 8}) ???。包内小写未导出） |
| 源位 | /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:296（导出日志 Golang source 行与组表一致；DWARF per_function_map 无本函数 decl 条目） |
| 指令数 | 90（entry 0xd48960，排他端 0xd48abf，body 351B=0x15f；asm 头部标签 body_end(excl)=0xd48abe 为含端值（P06-CAL 定性），排他端=标签+1，与组表 end_excl 一致） |
| 槽位口径 | function_master.function_size=352（=0x160，pclntab 槽位口径 entry..next entry 0xd48ac0，含对齐填充 1B——本组最小填充），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 2 条全 DETERMINED（2 个调用方，本包）：(*repo).UniSensitive @0xd49c4d、(*repo).UniSensitiveImage @0xd4af0d（包外无入边——小写未导出） |
| 出边 | 直呼 6 条：runtime.makemap_small(0x412de0) @0xd4899a / runtime.mapassign_faststr(0x417e60) @0xd489c4、@0xd48a20 / encoding/json.Marshal(0x521c60) @0xd48a66 / runtime.slicebytetostring(0x459800) @0xd48a82 / runtime.gcWriteBarrier2(0x473cc0) @0xd489e2、@0xd48a40 / runtime.morestack_noctxt.abi0(0x471de0) @0xd48aa1；间接 0 条。内部 JMP：写屏障快慢路 0xd489e0→0xd489f6、0xd48a3c→0xd48a54；morestack 回环 0xd48aba→入口。全部目标经 symtab 解析 |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// repo_result.go:296
func buildPassthrough(externalId string, appName string) string {
    if externalId == "" && appName == "" {         // 0xd48986 TEST RBX,RBX（externalId.len）；0xd48989 JNZ；0xd4898b TEST RDI,RDI（appName.len）；0xd4898e JNZ
        return ""                                  // 0xd48990 XOR EAX,EAX；0xd48992 XOR EBX,EBX：双空直接零串返回
    }
    m := make(map[string]string)                   // 0xd4899a CALL runtime.makemap_small(0x412de0)；map 头存 [RSP+0x20]
    if externalId != "" {                          // 0xd489a4 读回 len；0xd489a9 TEST；0xd489ac JZ 跳过
        m["externalId"] = externalId               // 0xd489b1 LEA RCX,[0x10f86c8] len 10（E5 直读 "externalId"）；0xd489bd LEA RAX,[0xf8c260]
                                                   // 0xd489c4 CALL mapassign_faststr；0xd489ce/0xd489f6 写 val{ptr,len}（写屏障 0xd489d2 CMP runtime.writeBarrier 0x22995e0 门控 → 0xd489e2 gcWriteBarrier2）
    }
    if appName != "" {                             // 0xd489fe/0xd48a03 TEST；0xd48a06 JZ
        m["appName"] = appName                     // 0xd48a0b LEA RCX,[0x10f46ad] len 7（E5 直读 "appName"）；0xd48a17 LEA RAX,[0xf8c260]；0xd48a20 mapassign
                                                   // 0xd48a2a/0xd48a54 写 val（写屏障 0xd48a2e 门控 → 0xd48a40 gcWriteBarrier2，与上文同构）
    }
    b, err := json.Marshal(m)                      // 0xd48a5c MOV RBX,RAX（hmap）；0xd48a5f LEA RAX,[0xf8c260]（map 类型作 eface 类型字）；0xd48a66 CALL json.Marshal(0x521c60)
                                                   // 0xd48a6b TEST RDI,RDI（err 非接口字=tab）→ JZ 成功路径
    if err != nil { return "" }                    // 0xd48a70 XOR EAX,EAX；0xd48a72 XOR EBX,EBX：出错零串
    return string(b)                               // 0xd48a7a/0xd48a7d {RAX→RBX? RCX←RBX(b.len), RBX←RAX(b.ptr)}；0xd48a80 XOR EAX（tmpBuf=nil）；0xd48a82 CALL slicebytetostring
}
```
- 返回值语义：把非空的 externalId/appName 组装为 map[string]string 后 JSON 序列化为字符串（透传请求体）；双空输入、或 Marshal 出错均返回空串。无默认值填充、无日志。
- DWARF 未解析局部名：m（map[string]string）、b（[]uint8）、err。
- eface 装箱：接口类型字直接用 map[string]string 类型描述符 0xf8c260（0xd48a5f），无 itab（非接口类型 eface）。
- 帧大小 0x28（小帧，无 512B 配置副本——本函数不查配置）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 双空短路 | 0xd48986 `TEST RBX,RBX`；0xd4898b `TEST RDI,RDI`；0xd48990-0xd48999 零串 RET |
| 建空 map | 0xd4899a CALL 0x412de0；0xd4899f `[RSP+0x20]` |
| externalId 赋值 | 0xd489b1 `LEA RCX,[0x10f86c8]`+0xd489b8 `MOV EDI,0xa`；0xd489bd `LEA RAX,[0xf8c260]`；0xd489c4 CALL 0x417e60 |
| appName 赋值 | 0xd48a0b `LEA RCX,[0x10f46ad]`+0xd48a12 `MOV EDI,0x7`；0xd48a17 `LEA RAX,[0xf8c260]`；0xd48a20 CALL 0x417e60 |
| eface 装箱+Marshal | 0xd48a5c/0xd48a5f；0xd48a66 CALL 0x521c60 |
| err 分支 | 0xd48a6b `TEST RDI,RDI`；0xd48a6e `JZ 0xd48a7a`；出错 0xd48a70 零串 |
| bytes→string | 0xd48a80 `XOR EAX`（tmpBuf nil）；0xd48a82 CALL 0x459800 |
| 写屏障门控 | 0xd489d2/0xd48a2e `CMP dword [0x22995e0],0`（runtime.writeBarrier，E1 符号） |
| 栈扩容检查 | 0xd48960-0xd48964 CMP 前导；0xd48a8d-0xd48aba 慢路径（CALL 0x471de0 + JMP 回入口） |

## 并发面（Go 专项）
- 无。无锁/原子/sync、goroutine/channel/defer/panic 主动构造（90 指令逐查）；map 为本次调用 makemap_small 新建局部对象，Marshal 为纯函数调用，无共享状态。

## 未决问题
1. externalId/appName 的业务来源（调用方 UniSensitive/UniSensitiveImage 的请求字段）归调用方分析，本函数只登记组装行为。

## 证据分级
E1 symtab/段表（调用目标名、runtime.writeBarrier 符号）；E2 asm/伪代码逐坐标；E3 DB 调用边（2 全 DETERMINED）；E5 ELF 数据直读（键字面量 0x10f86c8 "externalId"/0x10f46ad "appName"、map 类型 0xf8c260）。
