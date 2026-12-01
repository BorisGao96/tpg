# FUNC-0xd45ac0 — `images_service/entity.init`（包初始化入口）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func init()`（编译器生成的包 init 壳；Golang info Flags 见 DWARF；无参无返回值） |
| 源位 | /go/src/app/internal/web/service/images_service/entity/param.go:57（DWARF 归属行=包级） |
| 指令数 | 9（entry 0xd45ac0，排他端 0xd45ad8，body 24B=0x18；asm 头部标签 body_end(excl)=0xd45ad7 含端恒小 1（P06-CAL 定性），排他端=标签+1） |
| 槽位口径 | function_master.function_size=32（=0x20，pclntab 槽位口径 entry..next entry 0xd45ae0，含对齐填充 8B），与 body 口径并存已声明 |
| 入边 | DB 冻结调用图 0 条 DETERMINED。Go 运行时经 init 任务表（.init_array/inittask 链）调度包 init，不经直呼 rel32——0 入边属预期，不构成孤立函数 |
| 出边 | 直呼 2 条：map.init.0(0xd45ae0)@0xd45aca / runtime.morestack_noctxt.abi0(0x471de0)@0xd45ad1；间接 0 条 |

## 语义（伪源码重建；E2）
```go
// param.go:57（包级）
func init() {
    mapInit()          // 0xd45aca CALL 0xd45ae0（map.init.0：imageTypeMap 构造）；本包唯一 init 动作
}
```
- 语义：包初始化壳，仅转调 map.init.0 构造包级全局 `imageTypeMap`（symtab 实名 0x22623a8）；无其他包级变量初始化、无注册副作用。
- 栈检查为 `CMP RSP,[R14+0x10]` 叶子形（0xd45ac0），JBE 慢路径 CALL morestack 后 JMP 回入口。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| init 主体 | 0xd45ac0 `CMP RSP,[R14+0x10]`；0xd45ac4 `JBE 0xd45ad1`；0xd45aca `CALL 0xd45ae0`；0xd45acf `POP RBP`；0xd45ad0 `RET` |
| 慢路径 | 0xd45ad1 CALL morestack(0x471de0)；0xd45ad6 JMP 回入口 |

## 并发面（Go 专项）
- init 阶段单 goroutine 顺序执行（runtime 调度）；imageTypeMap 一次性写入后只读，与 GetImageType 的读构成 init happens-before 关系，无竞态。

## 未决问题
- 无未决项。

## 证据分级
E1 symtab/DWARF（init 命名与源行）；E2 asm 逐坐标；E3 DB 调用边（出边 2 条；入边 0 属 init 调度特性）。
