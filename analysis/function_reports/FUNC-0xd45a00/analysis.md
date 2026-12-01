# FUNC-0xd45a00 — `images_service/entity.GetImageType`（图片类型路由查询）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func GetImageType(c gin-core.Context) string`（DWARF 原型：void ...(gin-core.Context c, string ~r0)；Golang info @0x21c96d0 "Flags: []"；包内导出函数） |
| 源位 | /go/src/app/internal/web/service/images_service/entity/param.go:81 |
| 指令数 | 47（entry 0xd45a00，排他端 0xd45ab6，body 182B=0xB6；asm 头部标签 body_end(excl)=0xd45ab5 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=192（=0xC0，pclntab 槽位口径 entry..next entry 0xd45ac0，含对齐填充 10B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 6 条全 DETERMINED（全部 app/internal/router/middleware 包）：FUNC-0xe49ac0 ×3 @0xe49ef5/0xe4a3b7/0xe4a866、FUNC-0xe4ab00 ×2 @0xe4b337/0xe4b7ec、FUNC-0xe58580 ×1 @0xe590a6 |
| 出边 | 直呼 3 条：util.ContextIsNil(0xd174c0)@0xd45a20 / runtime.mapaccess2_faststr(0x417a80)@0xd45a59 / runtime.morestack_noctxt.abi0(0x471de0)@0xd45aa2；间接 1 条：c 的 itab+0x140 槽方法调用 @0xd45a3a（Ghidra 类型推断为 Request() *net/http.Request，返回值按 *http.Request 使用，见语义段——方法槽身份为推断，调用坐标为事实） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// param.go:81
func GetImageType(c Context) string {
    if util.ContextIsNil(c) {                     // 0xd45a20 CALL ContextIsNil(0xd174c0)；0xd45a25 TEST AL
        return "notFound"                         // 0xd45a74 LEA RAX,[0x10f5b37]（E5 直读 'notFound'）EBX=8（另一副本 @0xd45a86，ContextIsNil 真分支）
    }
    req := c.Request()                            // 0xd45a29-0xd45a2e MOV RCX,[c.tab+0x140] → 0xd45a3a CALL RCX（间接，itab+0x140 槽）
    path := req.URL.Path                          // 0xd45a3c MOV RCX,[RAX+0x10]（http.Request+0x10=URL *url.URL）；0xd45a40/0xd45a44 取 URL+0x38(ptr)/+0x40(len)=Path
    v, ok := imageTypeMap[path]                   // 0xd45a48 MOV RBX,[0x22623a8]（symtab：app/internal/web/service/images_service/entity.imageTypeMap，E1）
                                                  // 0xd45a4f LEA RAX,[0xf8c260]（map 类型，E5 直读 name=map[string]string）→ 0xd45a59 CALL mapaccess2_faststr
    if !ok { return "notFound" }                  // 0xd45a60 TEST BL；0xd45a62 JZ → 0xd45a74
    return v                                      // 0xd45a64/0xd45a67 取值 {RAX=[RAX],RBX=[RAX+8]}
}
```
- 语义：Context 为空或路径未注册时返回哨兵串 "notFound"；否则用 `request.URL.Path`（net/url.URL.Path 在 +0x38）查包级全局 `imageTypeMap`（map[string]string，symtab 实名）返回图片类型串。
- imageTypeMap 内容由本包 map.init.0（FUNC-0xd45ae0）在运行时 init 阶段填充 21 条 `/v1/images/*` → 类型名映射（见该函数报告）。
- Ghidra 局部变量名（DWARF 解析）：`request`、`url`、`path`、`ok`、`t`。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ContextIsNil 分支 | 0xd45a20 CALL 0xd174c0；0xd45a25 TEST AL；0xd45a27 JNZ 0xd45a86 |
| Request 间接调用 | 0xd45a2e `MOV RCX,[RSP+0x30]→[RCX+0x140]`；0xd45a3a `CALL RCX` |
| URL.Path 提取 | 0xd45a3c `MOV RCX,[RAX+0x10]`；0xd45a40 `MOV RDX,[RCX+0x38]`；0xd45a44 `MOV RDI,[RCX+0x40]` |
| 全局 map 与类型 | 0xd45a48 `MOV RBX,[0x22623a8]`（E1 symtab imageTypeMap）；0xd45a4f LEA 0xf8c260（E5 map[string]string） |
| mapaccess2 | 0xd45a59 CALL 0x417a80；ok 判定 0xd45a60-0xd45a62 |
| notFound 字面量 | 0xd45a74/0xd45a7b 与 0xd45a86/0xd45a8d（0x10f5b37/8，E5 直读） |
| 栈扩容 | 0xd45a00-0xd45a08 前导；0xd45a98-0xd45ab5 慢路径 |

## 并发面（Go 专项）
- 无锁/无原子。读共享全局 imageTypeMap：该 map 由包 init（单 goroutine 启动阶段）填充后不再写入（map.init.0 末尾写全局一次 0xd460be，此后只读——GetImageType 及中间件侧均为读），运行期无并发写，map 读安全（E2+E3 联合定性；无 reader 侧屏障需求，init happens-before 所有 handler）。无 goroutine/channel/defer/panic（47 指令逐查）。

## 未决问题
1. itab+0x140 槽 = Request() 的身份为 Ghidra 类型推断（返回值按 *http.Request+0x10=URL 消费是事实）；如需 itab 实证，归接口表专项。
2. "notFound" 哨兵串与调用方（中间件 6 个调用点）的消费语义归 middleware 报告。

## 证据分级
E1 symtab（imageTypeMap 实名全局）；E2 asm/伪代码逐坐标；E3 DB 调用边（6 入边 3 直呼出边）；E5 ELF 数据直读（'notFound' 字面量、map[string]string rtype 名称）。
