# FUNC-0xd17160 — `app/internal/pkg/config.GetCnf`（ext 配置文件装载器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func GetCnf() (app/configs.ConfigExtCnfFile, error)`（DWARF 原型：void app/internal/pkg/config.GetCnf(app/configs.ConfigExtCnfFile ~r0, error ~r1)；Golang stacktrace: func app/internal/pkg/config.GetCnf() ???；Golang info @0x21c33d0 "Flags: []"） |
| 源位 | /go/src/app/internal/pkg/config/config.go:27（DWARF） |
| 指令数 | 180（entry 0xd17160，排他端 0xd174ab，body 843B=0x34B；asm 头部标签 body_end(excl)=0xd174aa 实为含端末字节值（导出器 getMaxAddress，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=864（=0x360，pclntab 槽位口径 entry..next entry 0xd174c0，含对齐填充 21B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 58 条全 DETERMINED（54 个去重调用方，19 个包）：middleware 12（11 方）、chat_service 11（10 方）、adm_manage_api_repo 5、openai_model_repo 5（4 方）、sensitive_word_repo 5、so_model_repo 4（3 方）、freq_limit_info_repo 2、gpu_usage_api_repo 2、pot_api_repo 2、datasets_repo/llm_model_repo/openai_tokenize_repo/push_to_pingce_repo/search_result_repo/so_model_tokenize_repo/vector_model_repo/browser_result_repo/location_info_repo/crontab_service 各 1；样例坐标 adm_manage FUNC-0xd1dd20 @0xd1dd73 |
| 出边 | 直呼 21 条：duffzero(512B)×1 / newobject×3（ConfigExtCnfFile 512B @0xd171a0 + errors.fundamental @0xd172a9/0xd173f7） / duffcopy(608B)×1 / os.ReadFile×1 / zap.S×2 / zap.(*SugaredLogger).Error×2 / runtime.concatstring2×2 / github.com/pkg/errors.callers×2 / encoding/json.Unmarshal×1 / runtime.gcWriteBarrier2×2 / duffcopy(512B)×3 / morestack_noctxt.abi0×1；间接 2 条：CALL RDX（err.Error()，itab.fun[0]）×2。全部目标经 symtab 解析（见语义段） |

## 语义（伪源码重建；反汇编+反编译+ELF 数据直读三方一致，E5）
```go
// config.go:27
func GetCnf() (ConfigExtCnfFile, error) {                   // ~r0 于调用方帧 entry+0x2f8（0xd1717d LEA），入口 0xd1718f CALL duffzero(0x4742f8) 512B 清零返回槽
    cnf := new(ConfigExtCnfFile)                            // 0xd17198 LEA 类型描述符 @0x10ccee0（Size=512 ELF 直读）→ 0xd171a0 CALL runtime.newobject(0x412380)（分配即清零）→ 0xd171a5 cnf 指针存 [RSP+0x60]
    c := *config                                            // 0xd171aa 载入全局 *config（app/configs.config @0x2261700）
                                                            // 0xd171b1 nil 检查（TEST byte[RSI],AL 强制解引用）
                                                            // 0xd171ca duffcopy 实测 608B 整结构值拷贝到栈 RSP+0x88
    data, err := os.ReadFile(c.ConfigExt.CnfFile)           // 0xd171d3 读栈副本 offset 552(0x228) 处 CnfFile string{ptr,len}
                                                            // 0xd171e6 CALL os.ReadFile
    if err != nil {                                         // 0xd171eb TEST RDI,RDI（err.tab）
        zap.S().Error("err:", err)                          // 0xd17200/0xd17260；前缀=静态 string 头 @0x1af3d80 → {0x10ea9e7,4}="err:"（ELF 直读）
        return *cnf, errors.New("read config file err" + err.Error())
        // 0xd17273 间接 CALL err.Error()；0xd17289 concatstring2(nil, 前缀 20B @0x1103c78, err.Error())
        // 0xd17298 errors.callers + 0xd172a9 newobject(errors.fundamental，Size=24 ELF 直读)——pkg/errors.New 内联（msg+stack）
        // 0xd172eb-0xd1730a duffcopy 512B *cnf（newobject 清零后从未被写入=零值）→~r0（src=[RSP+0x60] @0xd172f3）
    }
    if err := json.Unmarshal(data, cnf); err != nil {       // 0xd17326 iface{tab=*ConfigExtCnfFile 指针类型 @0xf0cc20, data=[RSP+0x60]=cnf 指针 @0xd1732d}；0xd17332 CALL json.Unmarshal
        zap.S().Error("err:", err)                          // 0xd17353/0xd173ae（第二份内联同构日志/包装块）
        return *cnf, errors.New("read config file unmarshal err" + err.Error())
        // 前缀 30B @0x111146f（0xd173d0）
        // 0xd17437-0xd1744e duffcopy 512B *cnf（零值）→~r0
    }
    return *cnf, nil                                        // 0xd1746a-0xd1748a duffcopy 512B *cnf→~r0；0xd17493/0xd17495 XOR EAX/EAX → (值, nil)
}
```
- 返回类型 `ConfigExtCnfFile`（512B，44 字段，B14 MOD-001 DWARF 恢复）经三个独立口径互证一致：入口 duffzero（~r0 返回槽 @0xd1718f）实测 512B、三出口返回拷贝 duffcopy（*cnf→~r0）实测 512B、类型描述符 @0x10ccee0 ELF 直读 Size=512（Kind=0x19 Struct）。
- 错误路径返回**零值** `*cnf`：cnf 为 0xd171a0 runtime.newobject 堆分配（分配即清零），三路出口前从未被写入，duffcopy src=[RSP+0x60]（0xd172f3/0xd1732d/0xd17472）→~r0；入口 0xd1718f duffzero 清零的是 ~r0 返回槽本身（0xd1717d LEA [RSP+0x2f8]），非 src。+ pkg/errors 包装错误（itab `_pkg_errors_fundamental__implements__error__itab` @0x1af6520）。
- 三个字符串 ELF .rodata 直读核对（Addr 0xeab000/File off 0xaab000，off=VA−0x400000）：`read config file err`（20B @0x1103c78）、`read config file unmarshal err`（30B @0x111146f）、zap 日志参数 `"err:"`（静态 string 头 @0x1af3d80 → ptr 0x10ea9e7/len 4，ELF 直读 4B=`err:`）。
- `zap.S().Error(args ...any)`：堆上 [2]any 数组（0xd172a2 newobject 0x1005b80）装配 {array=RSP+0x68,len=2,cap=2}，elem0={string 类型 0xf3a4c0, "err:" 头}、elem1={err._type（itab+8）, err.data}，带 runtime.writeBarrier 写屏障分支（标志 [0x22995e0]）。
- **每次调用都重新 ReadFile+Unmarshal，无任何缓存全局**：58 个调用点（请求路径 middleware/service/repo）逐次读盘解析 ext 配置。判定为直接证据（函数内无全局写、无 sync 调用）。

## 与 B14 MOD-001 的交叉关系
- B14 未决#1（"ConfigExt.CnfFile 指向的 ext 配置解析/加载函数不在本组范围"）由本函数解决：GetCnf 即该装载器——读 `config.ConfigExt.CnfFile`（Config 偏移 552，B14 布局）指定的 ext 配置文件路径，JSON 解析为 `ConfigExtCnfFile` 返回。
- B14 消费方表将 GetCnf 定性为"跨包访问器（其余包经此取配置）"不准确：GetCnf **读取** configs.config 以取得文件路径，返回的是 ext 配置文件内容而非 configs.Config 本身；对 configs.config 的 1 条 DATA 读引用（0xd171aa）是路径来源。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 全局 *config 载入 + nil 检查 | 0xd171aa `MOV RSI,[0x2261700]`；0xd171b1 `TEST byte[RSI],AL` |
| Config 整结构值拷贝（608B 实测） | 0xd171b3 `LEA RDI,[RSP+0x88]` → 0xd171ca CALL 0x47452c |
| CnfFile 读取（offset 552） | 0xd171d3 `MOV RCX,[RSP+0x2b0]`；0xd171db `MOV RBX,[RSP+0x2b8]` |
| os.ReadFile | 0xd171e6 CALL 0x4f6520 |
| zap "err:" 静态头 | 0xd1721d `LEA RCX,[0x1af3d80]`（头内容 {0x10ea9e7,4} ELF 直读） |
| err.Error() 间接调用 ×2 | 0xd17273 / 0xd173c1 `CALL RDX`（RDX=[itab+0x18]） |
| concatstring2 前缀 ×2 | 0xd17282 `LEA RBX,[0x1103c78]`(20B)；0xd173d0 `LEA RBX,[0x111146f]`(30B) |
| pkg/errors.New 内联（callers+fundamental） | 0xd17298+0xd172a9 / 0xd173e6+0xd173f7 |
| json.Unmarshal iface 类型字 | 0xd17326 `LEA RDI,[0xf0cc20]`（0xf0cc20 ELF 直读 Kind=0x36=Pointer+DirectIface 位） |
| duff 实测 | duffzero base 0x474240 RET 0x4743b0：入口 0x4742f8 清零恰 512B；duffcopy base 0x4743c0 RET 0x474740：入口 0x47452c 拷贝 608B、入口 0x474580 拷贝 512B（逐指令解码实证） |

## 并发面（Go 专项）
- **P10 候选（PARTIAL）**：GetCnf 对 `app/configs.config`（0x2261700）执行 608B 整结构值拷贝（0xd171ca，58 个请求路径调用点高频执行），函数内**无任何锁/原子操作**（180 条指令逐查）。B14 记录 configs.Init 配置了 `WatchConfig`+`OnConfigChange(Init.func1 @0x8c08c0)` 热更新链：若 Init.func1 直接写 config 全局，则热更新回调与请求路径读之间存在**无同步读写窗口（撕裂读风险）**。读侧无同步已证（本函数，VERIFIED）；写侧行为属 Init.func1 分析范围，未证（PARTIAL）。
- 无 goroutine/channel/defer/panic 直接构造（panic 仅经返回 error 由调用方决策；180 条指令内无 runtime.gopanic 调用点）。

## 未决问题
1. Init.func1（0x8c08c0）对 config 全局的写方式与是否有锁，决定上述 P10 候选是否成立（建议 func1 分析时关闭）。
2. GetCnf 无缓存、每次调用读盘解析——58 个调用方是否有上层结果缓存未逐一核验（性能观察项，非阻塞）。
3. ConfigExtCnfFile 44 字段明细沿用 B14 MOD-001 报告（0x16b93f DIE），本报告不重复登记。

## 证据分级
E1 symtab/段表（全局与调用目标名）；E2 asm/伪代码逐坐标；E3 DB 调用边（58 全 DETERMINED）+ references；E5 ELF 数据直读（字符串/类型描述符/duff 字节流实测）+ B14 DWARF 尺寸互证。
