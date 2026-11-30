# FUNC-0xd44540 — `search_result_repo.getTimeout`（场景超时读取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getTimeout(scene string) time.Duration`（DWARF 原型：void getTimeout(string scene, time.Duration ~r0)；Golang stacktrace: func getTimeout(struct? {8, 8}) ???——Ghidra 把返回值误读为入参） |
| 源位 | /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:36（DWARF decl_line 36 与 pcfile 一致） |
| 指令数 | 52（entry 0xd44540，排他端 0xd44649，body 265B=0x109；asm 头部标签 body_end(excl)=0xd44648 实为 getMaxAddress 含端末字节值（导出器口径，P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=288（=0x120，pclntab 槽位口径 entry..next entry 0xd44660，含对齐填充 23B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 1 条全 DETERMINED：FUNC-0xd448c0（同包 (*repo).GetResult，调用坐标 0xd44bcb，实参 "search_result" 13B @0x10fb493 ELF 直读） |
| 出边 | 直呼 6 条（rel32 逐坐标）：0xd4458a→0x4742f8 runtime.duffzero（链内入口，512B 清零实测）/ 0xd44593→0xd17160 app/internal/pkg/config.GetCnf / 0xd445ad→0x474580、0xd445d0→0x474580 runtime.duffcopy（链内入口，各 512B 实测）/ 0xd44604→0x417a80 runtime.mapaccess2_faststr / 0xd44635→0x471de0 runtime.morestack_noctxt.abi0；无间接 CALL |

## 语义（伪源码重建；反汇编+反编译+ELF 直读三方一致，E5）
```go
// repo_result.go:36
func getTimeout(scene string) time.Duration {
    cfg, err := config.GetCnf()                       // 0xd44593 CALL 0xd17160；结果槽=调用方参数区 [RSP+0x000..0x1ff]（regabi 内存返回，callee 内 LEA [RSP_entry+0x8] 自算，B18 GetCnf 0xd1717d 同构）
                                                      // err 在 RAX(tab)/RBX(data)；0xd445d9 TEST RAX,RAX
    timeout := 500                                    // 0xd445de MOV ESI,0x1f4（默认值，err 路径与 miss 路径共用）
    if err == nil {
        c := cfg                                      // 0xd445ad duffcopy 512B：结果槽[RSP]→[RSP+0x400]；0xd445d0 第二次 512B：[RSP+0x400]→[RSP+0x200]（两份栈副本，B18 GetCnf 同型）
        if v, ok := c.TimeoutConfig[scene]; ok {      // 0xd445e5 RBX=[RSP+0x2c0]=[RSP+0x200]+0xc0 → TimeoutConfig map（DWARF：ConfigExtCnfFile.TimeoutConfig @0xc0，map[string]int）
                                                      // 0xd445ed LEA RAX,[0xf8c440]（map 类型描述符）；0xd445f4/0xd445fc RCX/RDI=scene{ptr,len}=[RSP+0x610/0x618]
                                                      // 0xd44604 CALL mapaccess2_faststr；0xd44609 MOV RDX,[RAX]（值）；0xd4460c MOVZX ESI,BL（ok）
            timeout = v                               // 0xd44617 CMOVNZ RSI,RDX
        }
    }
    return time.Duration(timeout) * time.Millisecond  // 0xd4461b IMUL RAX,RSI,0xf4240（1e6，ms→ns）；0xd44629 RET
}
```
- GetCnf 调用约定证据：GetCnf 入口 0xd1717d `LEA RDI,[RSP+0x2f8]` 自算调用方参数区槽位并 512B duffzero——内存结果地址按栈布局静态约定传递（非寄存器），本函数结果槽=body RSP+0x000；两份 duffcopy（0x474580，逐指令解码各 512B：64 MOVUPS×16B）与 search_result/so_model 两包同型函数一致。
- scene 入参：入参区在 body RSP+0x610/0x618（=RSP_entry+8 起，含 8B 返回地址+0x608 帧头），0xd4455d/0xd44565 溢出后 0xd445f4/0xd445fc 重载作 map key。
- 默认 500ms（0x1f4）×1e6；错误/miss 两路径同值（0xd445de 与 0xd44612 双写入点）。
- ELF 直读（off=VA−0x400000）：scene 实参 "search_result"（13B @0x10fb493，由唯一调用方 GetResult 0xd44bcb 提供，本函数内不读字符串常量）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| GetCnf 调用 | 0xd44593 CALL 0xd17160（入边 DB 一致） |
| duffzero 512B（GetCnf 结果槽） | 0xd4456d LEA RDI,[RSP+0x400] → 0xd4458a CALL 0x4742f8（0x4742f8 起恰 64 条 MOVUPS=512B，逐指令解码实测） |
| 两份 512B 栈副本 | 0xd445ad / 0xd445d0 CALL 0x474580（各 64 条 MOVUPS=512B 实测） |
| 错误检查 | 0xd445d9 TEST RAX,RAX；0xd445dc JZ |
| TimeoutConfig 读取（offset 0xc0） | 0xd445e5 MOV RBX,[RSP+0x2c0]；0xd445ed LEA RAX,[0xf8c440]；0xd44604 CALL 0x417a80 |
| ms→ns | 0xd4461b IMUL RAX,RSI,0xf4240 |
| 默认 500 双写入点 | 0xd445de MOV ESI,0x1f4；0xd44612 MOV ESI,0x1f4 |

## 并发面（Go 专项）
无锁/goroutine/channel/defer/panic（52 条指令逐查）。mapaccess2_faststr 只读 hmap；TimeoutConfig map 的写方在配置装载侧（GetCnf 每次 JSON 反序列化新建对象，无共享 map 写），无静态竞争嫌疑。与 B18 GetCnf 结论一致：每次调用重新读盘解析 ext 配置，无缓存。

## 未决问题
1. TimeoutConfig 键集与部署配置 `tpg_common_service.json` 的对应关系属 P08 config_dictionary 范围，本函数只证明消费点（scene="search_result"）。
2. 500ms 默认值与秒级配置的换算口径（配置值×1ms）以本函数 IMUL 1e6 为准；配置文件内该键单位为 ms 的判断留待 P08。

## 证据分级
E1 symtab/段表（GetCnf/mapaccess2_faststr 符号）；E2 asm/伪代码逐坐标；E3 DB 调用边（入 1/出 6 全 DETERMINED）；E5 ELF 直读（"search_result" 13B）+ duff 链逐指令解码（512B/512B/512B 实测）+ DWARF ConfigExtCnfFile.TimeoutConfig@0xc0（B14 DIE @0x16b93f 本会话重提取）互证。
