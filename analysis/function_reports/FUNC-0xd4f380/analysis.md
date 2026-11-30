# FUNC-0xd4f380 — `so_model_repo.getDomain`（依赖表/代理地址三层回退域名解析）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getDomain(c gin-core.Context, scene, modelType string) (string, string)`（DWARF 原型：void getDomain(core.Context c, string scene, string modelType, string ~r0, string ~r1)；入参区 6 词 [RSP+0x848..0x870] 与三 iface/string 一一对应） |
| 源位 | /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:64（DWARF decl_line 64 与 pcfile 一致；与 search_result_repo.getDomain 同名不同包不同实现，跨函数不做家族概括） |
| 指令数 | 151（entry 0xd4f380，排他端 0xd4f66d，body 749B=0x2ED；asm 头部标签 0xd4f66c 为含端口径，排他端=标签+1（P06-CAL）） |
| 槽位口径 | function_master.function_size=768（=0x300，pclntab 槽位口径 entry..next entry 0xd4f680，含对齐填充 19B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 3 条全 DETERMINED（同包 3 个接口方法）：FUNC-0xd4f680 (*repo).GetResult @0xd4f7f9 / FUNC-0xd51d00 (*repo).GetResultNotStream @0xd51e25 / FUNC-0xd540e0 (*repo).GetModerationResult @0xd541f9；调用方包分布=so_model_repo 3/3 |
| 出边 | 直呼 15 条：0xd4f3cd→0xd1a0a0 intid.IsPrivateBool / 0xd4f3ec、0xd4f4ca→0x4742f8 duffzero(512B 实测)×2 / 0xd4f3f5、0xd4f4d3→0xd17160 config.GetCnf ×2 / 0xd4f40f、0xd4f432、0xd4f4ed、0xd4f510→0x474580 duffcopy(512B 实测)×4 / 0xd4f489→0x459520 concatstring3 / 0xd4f4a3→0x417a80 mapaccess2_faststr / 0xd4f557、0xd4f5c1、0xd4f60e→0x4176c0 mapaccess1_faststr ×3 / 0xd4f645→0x471de0 morestack_noctxt.abi0；间接 3 条：0xd4f540/0xd4f5aa/0xd4f5f7 CALL RDX/RCX/RDX（env.active itab fun[2]=Value，见下） |

## 语义（伪源码重建；反汇编+反编译+ELF 直读+DWARF 四方一致，E5）
```go
// repo_result.go:64
func getDomain(c core.Context, scene, modelType string) (string, string) {
    if intid.IsPrivateBool(c) {                            // 0xd4f3cd CALL 0xd1a0a0；0xd4f3d2 TEST AL
        cfg, err := config.GetCnf()                        // 0xd4f3f5 CALL GetCnf（结果槽=[RSP]；duffzero 512B @0xd4f3ec + duffcopy 512B ×2 @0xd4f40f/0xd4f432）
        if err == nil {                                    // 0xd4f440 TEST RAX
            key := scene + "_" + modelType                 // 0xd4f489 concatstring3(buf=&[RSP+0x200], scene, "_" 1B @0x1af0ef8, modelType)
            if val, ok := cfg.DependencyAdrIdc[key]; ok {  // 0xd4f4a3 mapaccess2_faststr(t=0xf8c5c0 map[string]map[string]string, h=[RSP+0x540]=[副本]+0x108=DWARF DependencyAdrIdc)；0xd4f4a8 TEST BL
                return val[env.active.Value()], ""         // 0xd4f5da MOV RCX,[RAX]（val=*hmap 内层 map）；0xd4f5e5/0xd4f5ec env.active（0x2263160/0x2263168 iface 全局）；0xd4f5f3 MOV RDX,[RDX+0x28]=itab.fun[2]；0xd4f5f7 CALL（Value() string，无参）
                                                           // 0xd4f60e mapaccess1_faststr(t=0xf8c260 map[string]string, 内层 map, key=Value())→返回 {RAX=[RAX],RBX=[RAX+8]}；RCX/RDI=0（第二返回值恒 ""）
            }
        }
    }
    cfg, err := config.GetCnf()                            // 0xd4f4d3 第二次 GetCnf（0xd4f4ca duffzero + 0xd4f4ed/0xd4f510 duffcopy ×2）——无条件重复拉取，源码形态如实记录
    if err == nil {                                        // 0xd4f519 TEST RAX
        if v := cfg.ModelProxyAdrIdc[env.active.Value()]; v != "" {   // 0xd4f51e RCX=[RSP+0x300]=[副本]+0xc8=DWARF ModelProxyAdrIdc；0xd4f52e-0xd4f540 env.active.fun[2] 第一次调用；0xd4f557 mapaccess1_faststr；0xd4f55c CMP [RAX+8],0
            return cfg.ModelProxyAdrIdc[env.active.Value()], ""       // 0xd4f598-0xd4f5c1 env.active.fun[2] 第二次调用 + 再查 map（同 key 双调用/双查询，源码形态）；返回 {RAX=[RAX],RBX=[RAX+8],0,0}
        }
        if cfg.ModelProxyAdr != "" {                       // 0xd4f563 RBX=[RSP+0x2e0]=[副本]+0xa8=DWARF ModelProxyAdr len；0xd4f56b TEST
            return cfg.ModelProxyAdr, ""                   // 0xd4f583 RAX=[RSP+0x2d8]=ModelProxyAdr ptr；RCX/RDI=0
        }
    }
    return "", ""                                          // 0xd4f570-0xd4f577 全零
}
```
- env.active：`v.src.corp.qihoo.net/soweb/go-lego/pkg/env.active`（0x2263160/0x2263168 iface 全局，symtab B）；静态类型 env.Environment（itab go:itab.*env.environment,env.Environment @0x1b009a8，E1）；接口方法字典序 fun[0]=IsDev、fun[1]=IsPro、fun[2]=Value（*environment 三个方法 @0xade380/0xade3a0/0xade3c0），三处间接调用均 fun[2]=Value() string——运行期具体值（环境标识）属动态范围。
- ConfigExtCnfFile 三字段偏移由 B14 结构 DIE（@0x16b93f）本会话重提取核对：DependencyAdrIdc@0x108、ModelProxyAdrIdc@0xc8、ModelProxyAdr@0xa0（44 字段 512B）。
- 第二返回值：四条返回路径 RCX/RDI 全零——~r1 恒为空串（VERIFIED）。
- 两份 512B 栈副本（同 search_result getTimeout 形态）：duffcopy 0x474580 逐指令解码 512B×4 次。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| IsPrivateBool 门控 | 0xd4f3cd CALL 0xd1a0a0；0xd4f3d2 TEST AL；0xd4f3d4 JZ 0xd4f4b0 |
| DependencyAdrIdc 读取 | 0xd4f445 MOV RDX,[RSP+0x540]（0x540−0x438=0x108）；0xd4f494 LEA RAX,[0xf8c5c0]；0xd4f4a3 CALL mapaccess2_faststr |
| key 拼接 | 0xd4f489 CALL concatstring3（"_" 1B @0x1af0ef8 直读=0x5f） |
| env.active.Value() | 0xd4f52e/0xd4f535/0xd4f53c 全局→itab；0xd4f540 CALL RDX；同构 0xd4f598-0xd4f5aa、0xd4f5e5-0xd4f5f7 |
| ModelProxyAdrIdc/ModelProxyAdr | 0xd4f51e [RSP+0x300]=+0xc8；0xd4f583/0xd4f563 [RSP+0x2d8/0x2e0]=+0xa0/+0xa8 |
| 双 GetCnf | 0xd4f3f5 与 0xd4f4d3 |

## 并发面（Go 专项）
无锁/goroutine/channel/defer/panic（151 条指令逐查）；map 均为 GetCnf 新建对象的只读访问，无共享写，无静态竞争嫌疑。与 B18 同一事实：每调用两次读盘解析（性能观察项）。

## 未决问题
1. env.active.Value() 运行期值与 DependencyAdrIdc/ModelProxyAdrIdc 的键匹配关系属 P08/P10（配置键集与部署环境标识对照）。
2. DependencyAdrIdc 内层 map 为 map[string]string（0xf8c260 类型描述符，与 ModelProxyAdrIdc 同型）——外层类型描述符 0xf8c5c0（map[string]map[string]string）静态读取一致，字段名以 DWARF 为准。

## 证据分级
E1 symtab（IsPrivateBool/GetCnf/env 全局与 itab/mapaccess 符号）；E2 asm/伪代码逐坐标；E3 DB 调用边（入 3/出 15 全 DETERMINED，rel32 逐坐标）；E5 ELF 直读（"_" 分隔符、类型描述符 0xf8c5c0/0xf8c260 kind/size）+ DWARF（ConfigExtCnfFile 三字段偏移、Event/签名）互证。
