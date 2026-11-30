# FUNC-0xe435c0 — `app/internal/web/repository/api_repo/browser_result_repo.DecodeB64`（base64 解码器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func DecodeB64(s string) string`（DWARF 原型：void ...DecodeB64(string s, string ~r0)；Golang stacktrace: func ...DecodeB64(struct? {8, 8}) ???） |
| 源位 | /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:136（DWARF decl 与 pclntab pcfile 双口径一致，行号均 136，无分歧） |
| 指令数 | 53（entry 0xe435c0，排他端 0xe436a5=组表 end_excl，body 229B=0xE5；asm 末条 JMP@0xe436a0 长 5B 实算收口于 0xe436a5；asm 头部标签 body_end(excl)=0xe436a4 为 getMaxAddress 含端值恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=256（=0x100，pclntab 槽位口径 entry..next entry 0xe436c0（type:.eq），含对齐填充 27B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条 DETERMINED：trimHtml FUNC-0xe42b60 @0xe431c4（本包内） |
| 出边 | 直呼 5 条（全部 symtab 解析）：runtime.makeslice 0x455600 @0xe43625（elem uint8 类型 0xf3a800，Size=1 ELF 直读）/ runtime.stringtoslicebyte 0x4599c0 @0xe43641（tmpBuf @[RSP+0x40]）/ encoding/base64.(*Encoding).Decode 0x4bc140 @0xe43666 / runtime.slicebytetostring 0x459800 @0xe43677 / morestack_noctxt.abi0 0x471de0 @0xe4368c。间接 0 条 |

## 语义（伪源码重建；反汇编+反编译+ELF/symtab 三方一致，E5）
```go
// repo_result.go:136
func DecodeB64(s string) string {
    enc := base64.StdEncoding                          // 0xe435df MOV RDX,[0x2261cc8]（nm: encoding/base64.StdEncoding 全局 *Encoding）
    n := enc.DecodedLen(len(s))                        // 内联：0xe435e6 CMP dword[RDX+0x140],-1（padChar==NoPadding 检查，StdEncoding 有填充≠-1）→ 带填充路径 0xe4360b：len/4*3（SHR 2 + LEA×3）；无填充路径 0xe435ef：len*3/8（移位组合）
    dst := make([]byte, n)                             // 0xe43618 LEA 0xf3a800（uint8）→ 0xe43625 makeslice → [RSP+0x60]
    _, _ = enc.Decode(dst, []byte(s))                  // 0xe43641 stringtoslicebyte([RSP+0x40], s)；0xe43646 重载 enc；0xe4365b-0xe43666 CALL Decode(enc, dst{ptr=[RSP+0x60],len=n}, src)——返回的 n 实际解码长度（RBX）被丢弃（0xe4366b XOR EAX 直接越过），err 亦未检验（Decode 不返回 err，非法字符路径由 dst 留零体现——Decode 签名 (n int, err error)，两者均弃）
    return string(dst[:n])                             // 0xe4366d-0xe43677 slicebytetostring(nil, dst.ptr, n=DecodedLen 预算值)
}
```
- 观察事实（汇编直证，不外推）：返回长度用 DecodedLen 预算值 n 而非 Decode 实际解码数 b——若输入长度非 4 倍数或尾部不完整，返回串尾部可能含未写入的零字节；Decode 的 err 同样被丢弃（非法 base64 字符不报错）。
- 返回寄存器映射：~r0 string = RAX(ptr)/RBX(len)（0xe4367c 出口）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| StdEncoding 全局 | 0xe435df MOV RDX,[0x2261cc8]（nm: encoding/base64.StdEncoding） |
| DecodedLen 内联分支 | 0xe435e6（padChar@+0x140 vs -1）；带填充 0xe4360b-0xe43613（len/4*3）；无填充 0xe435ef-0xe43613（len*3/8） |
| makeslice | 0xe43618 LEA 0xf3a800 → 0xe43625 |
| Decode（双返回值丢弃） | 0xe43641-0xe43666；0xe4366b XOR EAX 后直接用预算 n |
| string 装配 | 0xe4366d-0xe43677 slicebytetostring |

## 并发面（Go 专项）
- 无（53 指令逐查：无锁/goroutine/channel/defer/panic/共享态写；StdEncoding 全局只读消费）。

## 未决问题
1.（非阻塞）返回串尾部可能含零字节（DecodedLen 预算 vs 实际解码数之差）与非法字符不报错——二进制事实如此；对调用方（trimHtml 链路）的影响属调用方范围，不外推。

## 证据分级
E1 nm symtab（makeslice/stringtoslicebyte/Encoding.Decode/slicebytetostring + encoding/base64.StdEncoding 全局）；E2 asm/伪代码逐坐标；E3 DB 冻结调用图（1 条 DETERMINED 入边）；E5 ELF 直读（uint8 类型 0xf3a800；padChar 偏移 0x140 分支比对值为 -1 常量）。
