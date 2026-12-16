# W7 证据报告 — gin-core StdContext 族（55 符号）+ DisableTrace + contextPool.New

轮次：W7 波次分析（2026-12-16）。只读分析，无源码改动。
工具：objdump（original/app ELF 直读）、冻结 DB（call_edges/references/instructions）、goresym_app_full.json、go1.21.5 同形探针程序对照（编译于 /root/.gvm/gos/go1.21.5，探针副本在 /tmp/w7probe，报告内嵌全部对照结论，不依赖 /tmp 存活）。

---

## 0. 结论速览

1. **StdContext 结构裁决**：`core.StdContext`（包路径 v.src.corp.qihoo.net/soweb/go-lego/gin-core，目录 gin-core / 包名 core）= 40B（0x28）三字段 struct，ELF 直读 **三个字段全部是匿名字段嵌入**（name flag=0x09 = exported|embedded）：`context.Context` @0x0（iface 16B）、`Trace`（= **trace.T 的类型别名**）@0x10（iface 16B）、`*zap.Logger` @0x20（ptr 8B）。零手写方法，54 个方法符号全部为编译器再生提升包装（DWARF DW_AT_trampoline=1）。
2. **55 符号形状**：27 对「值接收者 + 指针接收者」包装（54 个）+ `type:.eq.StdContext`（0xd14a20，44 指令）。无任何单形态符号。eq 函数与 go1.21.5 同形探针逐指令等同（仅地址差）——再生折叠预检 PASS。
3. **DisableTrace（0xd0e1a0）**：包级导出薄包装，19 指令，`mov 0x200(%rax),%rcx; mov %rbx,%rax; callq *%rcx` = 接口参数（rax=itab/rbx=data）的 **itab fun[61]（disableTrace）间呼**。无直接 call 入边；消费点 = 0xea2158（波5 已披露的 middle_disablelog slot61 间呼，同形）。
4. **glob..func1（0xd0b3c0）**：`contextPool` 的 **sync.Pool.New 闭包**实证：`func() any { return &context{} }`（返回 eface：rax=0x10cfda0=`*core.context` 类型描述符、rbx=newobject）。funcval@0x19bfd00（go:func.* 区）；**无 init 写点——.data 复合字面量初始化**：contextPool（0x2241818）是 `*sync.Pool` 指针全局，指向 .data 字面量 0x2249d40（local/localSize/victim/victimSize=0，New@+0x20=&funcval{0xd0b3c0}）。源级 = `var contextPool = &sync.Pool{New: func() any { return &context{} }}`。
5. **交付面新发现（需要主会话裁决的波2/波5 修正项）**：
   - app 的 `trace.T` 接口实际 **8 个方法**：7 导出 + 未导出 `i func()`（0xf261e0=`func()`）。静态 itab (trace.T, *Trace) 0x1b057f0 的 fun[7] = `runtime.unreachableMethod`（0x4101a0）→ 源级声明过 `(*Trace).i` 但函数体被链接器死码剪除（调用即 panic 语义）。波2 交付的 T 接口缺 `i()`。
   - app 的 `Context.RequestContext()` 返回类型 = **`core.StdContext`（结构值）**（Context 接口 desc 0x10bd740 imethod ityp=0xf3f2c0 = `func() core.StdContext`），不是波5 交付的 `stdctx.Context`。真形态 = 装配 `StdContext{context.Background(), Get("_trace_")→trace.T（ok 形断言+nil 检查）, Get("_logger_")→*zap.Logger（panic 形断言）}` 栈返回——波5 已交付的断言不对称形完全吻合，只是装配字被误读为「返回面无消费」。
   - `newContext` 真形态 = `ctx := contextPool.Get().(*context)`（panic 断言形，唯一分支 cmp eface type==*context，失配即 panicdottypeE）——**没有 `v != nil` 分支、没有 `&context{}` 兜底**（波5 交付形态行为等价但形状失真）。

---

## 1. 方法论定标（可复查配方事实）

| 事实 | 值 | 证据 |
|---|---|---|
| firstmoduledata | 0x2206900 (592B, .noptrdata) | readelf 符号表 |
| types base | **0xeab000**（moduledata+0x128）| firstmoduledata 直读；etypes=0x1b50430（+0x130）|
| text base | 0x401000（runtime.text 符号）| nm |
| go:func.* 区基址 | 0x19be148（funcval 中间体区）| nm；Equal 槽之谜的解 |
| abi.Type 布局 | Size@0 / PtrBytes@8 / Hash@0x10 / TFlag@0x14 / Align@0x15 / FieldAlign@0x16 / Kind@0x17 / **Equal@0x18（funcval 指针，调用点解引用）** / GCData@0x20 / Str@0x28(i32) / PtrToThis@0x2c(i32) | go1.21.5 src/internal/abi/type.go + runtime/alg.go（`eq := t.Equal; eq(x,y)` 编译为经 funcval 解引用调用）|
| tflag 位序 | **tflagUncommon=1<<0**、tflagExtraStar=1<<1、tflagNamed=1<<2、tflagRegular=1<<3 | go1.21.5 runtime/type.go（本次分析曾按位 2 误判 uncommon，已按源码更正——*zap.Logger/*Trace 的 tflag=9 即 uncommon+regular）|
| abi.StructField | `{Name Name(8B 绝对指针), Typ *Type(8B 绝对), Offset uintptr(直读)}`；**embedded 标志在 name flag bit3** | go1.21.5 internal/abi/type.go:547-555（`IsEmbedded() = flag&8`）|
| name 编码 | flag 字节（bit0 exported / bit1 tag / bit3 embedded）+ varint len + bytes | 定标样本 0xeab3c8=`00 03 6d 75 78`（flag 0 + len 3 + "mux"，Trace.mux 未导出名）|
| goresym Types VA | 可为伪影（同 VA 重复行之外的地址错位）：core.StdContext 给 0x10b3c40，真 desc=0x10bad40 | 0x10b3c40 起始 40B 为「文本地址对 + 0xffffffff 标记」数据（非 rtype 结构）；用 size=0x28/kind=0x19/fields=3 全盘扫描定位真 desc（104 候选逐一解码）|

---

## 2. StdContext 类型面直读（问题 A）

### 2.1 类型描述符

**StdContext 值型 desc = 0x10bad40**（扫描定位于 .rodata）：

```
size=0x28  ptrbytes=0x28  hash=0x9955a052  tflag=0x07(named|extraStar|uncommon)
kind=0x19 (Struct)  equal=funcval  gcdata=0x1aed8b8
```

pkgPath(@0x30)=0（空 Name）；uncommon 内 pkgPath（NameOff 0x58ebf → 0x1403ebf）解码为 `v.src.corp.qihoo.net/soweb/go-lego/gin-core` —— 类型属主包 = gin-core 目录 / **包名 core**（与 goresym 的 `core.StdContext` 命名、nm 符号 `.../gin-core.StdContext.*` 一致）。

**三字段（fields @0x10bada0，len=cap=3）**：

| # | name（flag） | typ desc | typ 名 | offset | size |
|---|---|---|---|---|---|
| 0 | `Context` (0x09: exp+**embedded**) | 0xfd3760 | `*context.Context`（iface，kind 0x14，size 0x10）| 0x0 | 16 |
| 1 | `Trace` (0x09: exp+**embedded**) | 0x1005f40 | `*trace.T`（iface，kind 0x14，size 0x10）| 0x10 | 16 |
| 2 | `Logger` (0x09: exp+**embedded**) | 0x1095320 | `*zap.Logger`（ptrType，kind 0x36，size 8，Elem=0x10854c0 zap.Logger struct 0x70）| 0x20 | 8 |

size 0x28 = 16+16+8 ✓（任务预期 40B）。

**\*StdContext 指针型 desc = 0x10b47a0**：size=8、kind=0x36、str=`*core.StdContext`、Elem=0x10bad40；uncommon@0x10b47d8（mcount=30, xcount=27, moff=0x10）——30 条全部 `ifn=tfn=*StdContext.X` 指针形包装。

### 2.2 嵌入裁定与 field1 别名铁证

- 三字段 name flag 均为 0x09（exported + **embedded bit 置位**）→ 源级均为匿名字段（命名字段不会置 embedded 位）。
- **矛盾点与消解**：嵌入 `trace.T` 的字段名必须是类型名 `T`（去掉包限定符），但二进制字段名 = `Trace`。类型描述符 typ=0x1005f40 自身名 = `trace.T`（str "*trace.T"，tflagExtraStar 去 `*`）→ field1 是 **「名为 Trace 的别名」嵌入**：别名透明（不产生新 desc，typ 仍是 trace.T），嵌入别名取别名名为字段名、embedded 置位，方法集提升与直接嵌入完全一致。源级形态二选一（编译产物相同，二进制不可裁决）：
  - core 包内：`type Trace = trace.T` 后嵌入 `Trace`；
  - trace 包内：`type Trace = T` 后嵌入 `trace.Trace`。
  语义完全等价，见 §5 建议。
- field0 `context.Context` 嵌入（名 Context ✓）与 field2 `*zap.Logger` 嵌入（指针嵌入名去 `*` = Logger ✓）均为标准形态，无别名。

### 2.3 uncommon 方法表与幽灵项

**值型 desc 0x10bad40 uncommon@0x10bad90**（pkg=gin-core 路径, mcount=30, xcount=27, moff=0x58, methods@0x10bade8）：

- [0..26] = 27 个导出提升方法（flag=0x01），字典序，每条 ifn=(*StdContext).X、tfn=(StdContext).X（任务 VA 表逐一吻合）。
- [27..29] = **3 条非导出幽灵项**（flag=0x04，**ifn=tfn=-1（0x400fff=text base-1 哨兵）**）：`check`（mtyp=`func(zapcore.Level,string)*zapcore.CheckedEntry` @0xf72080）、`clone`（mtyp=`func()*zap.Logger` @0xf3d7c0）、`i`（mtyp=`func()` @0xf261e0）。

**幽灵项机制实证（探针 p2 复现）**：go1.21.5 编译的探针（embed `*bytes.Buffer`）uncommon 收录 **完整提升方法集（含跨包非导出方法）**，未生成包装的项 textOff=-1 哨兵（probe2：mcount=32，`empty/grow/readSlice/tryGrowByReslice` 4 条幽灵）。即：uncommon 是「方法集完备性记录」，-1 = 该方法存在于方法集但包装被死码消除/从未需要。app 的 3 条幽灵对应 *zap.Logger 的非导出 `check/clone`（vanilla v1.24.0 恰有这两个非导出方法：logger.go:284/289）与 trace.T 的未导出接口方法 `i`（见 §8.1）。

**27 导出方法归属计数**：context.Context 4（Deadline/Done/Err/Value）+ trace.T 7（AppendDialog/AppendGRPC/AppendRedis/AppendSQL/ID/WithRequest/WithResponse）+ *zap.Logger 16（Check/Core/DPanic/Debug/Error/Fatal/Info/Level/Log/Named/Panic/Sugar/Sync/Warn/With/WithOptions）= 27 ✓✓（zap 无 `Name` 方法 —— v1.24.0 logger.go 无 Name，v1.25+ 才加入 —— 反证 zap 版本 v1.24.0 ✓；zapcore.Core desc 0xfde2a0 = {Check,Enabled,Sync,With,Write}、LevelEnabler desc 0xfa6520 = {Enabled}，均与 vanilla v1.24.0 一致）。

**无同名冲突**：三嵌入字段的方法名两两不交（27 名唯一），无歧义覆盖；未导出方法跨包不提升（check/clone/i 仅入 uncommon 记录，不进可调用方法集）。

---

## 3. 55 方法逐行表（asm 首尾锚点 + 被调 VA + 归属字段）

通用形态说明：

- **值接收者寄存器展开**（ABI 实证）：`StdContext` 值 = 5 字寄存器传递 `rax=Context.tab, rbx=Context.data, rcx=Trace.tab, rdi=Trace.data, rsi=Logger`；包装先 spill 到栈（rax→0x18/0x20/0x28/0x30/0x38 或 0x28..0x58 段，随帧大小不同），再按归属字段取 iface tab/data 或 Logger 指针。**此展开本身即字段序 0/0x10/0x20 的寄存器级反证。**
- **指针接收者**：`rax=*StdContext`；Context 字段=(%rax)/0x8(%rax)，Trace 字段=0x10(%rax)/0x18(%rax)，Logger=0x20(%rax)。
- iface 提升形：`mov fun槽(%tab),%rcx; callq *%rcx`（fun 槽=0x18+8k，k=接口内方法序）。
- zap 提升形：`mov Logger字,%rax; callq zap.VA`（指针形直接 0x20(%rax)）。
- 每个函数尾部均为 `add $N,%rsp; pop %rbp; retq` + morestack 回边（`callq 0x471de0 runtime.morestack_noctxt.abi0; jmpq 入口`），下表不再重复。
- 值形与指针形指令序与探针（probe2 `main.StdContext.TID` / `main.(*StdContext).TID`）同族逐指令同形。

**context.Context 组（嵌入字段 Context @0x0/0x8；接口序 Deadline/Done/Err/Value=fun[0..3]）**：

| 方法 | 值 VA | 值形锚点 | 指针 VA | 指针形锚点 | 归属 |
|---|---|---|---|---|---|
| Deadline | 0xd152a0 | tab=spill 0x18(%rsp)；`mov 0x18(%rcx),%rcx`(fun[0])；data=spill 0x20(%rsp) | 0xd15340 | `mov (%rax),%rcx; mov 0x8(%rax),%rax; mov 0x18(%rcx),%rcx; callq *%rcx` | Context |
| Done | 0xd15520 | 同上形，fun 槽 `0x20`（fun[1]）| 0xd155c0 | 同上形，fun 槽 0x20 | Context |
| Err | 0xd15620 | 同上形，fun 槽 `0x28`（fun[2]）| 0xd156c0 | 同上形，fun 槽 0x28 | Context |
| Value | 0xd16540 | tab=spill 0x28(%rsp)；fun 槽 `0x30`（fun[3]）→ `callq *%rdx`；实参 rbx←r8, rcx←r9 | 0xd16620 | `mov (%rax),%rdx; mov 0x8(%rax),%rax; mov 0x30(%rdx),%rdx; callq *%rdx` | Context |

**trace.T 组（嵌入字段 Trace @0x10/0x18；接口序 fun[0..6]=AppendDialog/AppendGRPC/AppendRedis/AppendSQL/ID/WithRequest/WithResponse；与静态 itab (trace.T,*Trace)@0x1b057f0 fun 序双源互证）**：

| 方法 | 值 VA | 值形锚点（tab=spill 0x30(%rsp)，data=spill 0x38(%rsp)）| 指针 VA | 指针形锚点（tab=0x10(%rax)，data=0x18(%rax)）| 归属 |
|---|---|---|---|---|---|
| AppendDialog | 0xd14ac0 | `mov 0x18(%rcx),%rcx`(fun[0])；实参 rbx←r8；`callq *%rcx` | 0xd14b80 | `mov 0x10(%rax),%rcx; mov 0x18(%rcx),%rcx; mov 0x18(%rax),%rax; callq *%rcx` | Trace |
| AppendGRPC | 0xd14be0 | fun 槽 `0x20`(fun[1]) | 0xd14ca0 | 同上形，fun 0x20 | Trace |
| AppendRedis | 0xd14d00 | fun 槽 `0x28`(fun[2]) | 0xd14dc0 | 同上形，fun 0x28 | Trace |
| AppendSQL | 0xd14e20 | fun 槽 `0x30`(fun[3]) | 0xd14ee0 | 同上形，fun 0x30 | Trace |
| ID | 0xd15a20 | fun 槽 `0x38`(fun[4]) | 0xd15ac0 | 同上形，fun 0x38 | Trace |
| WithRequest | 0xd16ae0 | fun 槽 `0x40`(fun[5]) | 0xd16ba0 | 同上形，fun 0x40 | Trace |
| WithResponse | 0xd16c00 | fun 槽 `0x48`(fun[6]) | 0xd16cc0 | 同上形，fun 0x48 | Trace |

**\*zap.Logger 组（嵌入字段 Logger @0x20；直呼形）**：

| 方法 | 值 VA | 值形锚点（rax←rsi=Logger 字）| 指针 VA | 指针形锚点 | 被调 VA | 归属 |
|---|---|---|---|---|---|---|
| Check | 0xd14f40 | `mov %rsi,%rax; mov %r8d,%ebx; mov %r9,%rcx; mov %r10,%rdi; callq` | 0xd15020 | `mov %rcx,0x40(%rsp); mov 0x20(%rax),%rax; callq` | **0xad2540 zap.(\*Logger).check**（Check 单行体 `return log.check(...)` 被内联，vanilla logger.go:196→289）| Logger |
| Core | 0xd150a0 | `mov (%rsi),%rax; mov 0x8(%rsi),%rbx; retq`（直返 log.core 双字，zap.Core 内联）| 0xd150e0 | `mov 0x20(%rax),%rcx; mov (%rcx),%rax; mov 0x8(%rcx),%rbx; retq` | 无调（字段直返）| Logger |
| DPanic | 0xd15120 | repack + `callq` | 0xd15200 | `mov %rbx,0x48(%rsp); mov %rdi,0x58(%rsp); mov 0x20(%rax),%rax; callq` | 0xad2300 zap.(\*Logger).DPanic | Logger |
| Debug | 0xd153a0 | repack + `callq` | 0xd15480 | 同上形 | 0xad2080 zap.(\*Logger).Debug | Logger |
| Error | 0xd15720 | repack + `callq` | 0xd15800 | 同上形 | 0xad2260 zap.(\*Logger).Error | Logger |
| Fatal | 0xd158a0 | repack + `callq` | 0xd15980 | 同上形 | 0xad2440 zap.(\*Logger).Fatal | Logger |
| Info | 0xd15b20 | repack + `callq` | 0xd15c00 | 同上形 | 0xad2120 zap.(\*Logger).Info | Logger |
| Level | 0xd15ca0 | `mov (%rsi),%rbx; mov 0x8(%rsi),%rcx`（log.core iface）→ `lea 0xfa6520(LevelEnabler)`; `callq 0x40fe80 runtime.convI2I`; `callq 0xaa76a0 zapcore.LevelOf` | 0xd15d60 | `mov 0x20(%rax),%rcx; mov (%rcx),%rbx; mov 0x8(%rcx),%rcx;`→同 convI2I+LevelOf | convI2I 0x40fe80 + **zapcore.LevelOf 0xaa76a0**（zap.Level 内联 = `LevelOf(log.core)`，vanilla logger.go:189）| Logger |
| Log | 0xd15de0 | repack（r8d→ebx=level）+ `callq` | 0xd15ec0 | `mov %rcx,0x58(%rsp); mov %rsi,0x68(%rsp); mov 0x20(%rax),%rax; callq` | 0xad1fe0 zap.(\*Logger).Log | Logger |
| Named | 0xd15f60 | repack + `callq` | 0xd16020 | `mov %rbx,0x30(%rsp); mov 0x20(%rax),%rax; callq` | 0xad1b60 zap.(\*Logger).Named | Logger |
| Panic | 0xd160a0 | repack + `callq` | 0xd16180 | 同上形 | 0xad23a0 zap.(\*Logger).Panic | Logger |
| **Sugar** | 0xd16220 | **全内联展开（非尾调）**：`newobject(zap.Logger 0x10854c0)` → `wbMove` 0x70 拷贝（clone 内联）→ `duffcopy` → `addq $0x2,0x58(%rax)`（**callerSkip@0x58 += 2**，zap.Logger 布局 core@0(16)/development@16/addCaller@17/onFatal@24/name@40/errorOutput@56/addStack@72/callerSkip@88=0x58/clock@96，总 0x70 ✓）→ `newobject(SugaredLogger 0xfbf6a0)` → 存 base 指针 | 0xd16340 | 同展开形（`mov 0x20(%rax),%rcx` 起头）| 无调（zap.Sugar+clone 双内联，vanilla logger.go:144）| Logger |
| Sync | 0xd16440 | `mov (%rsi),%rcx`(log.core.tab); `mov 0x8(%rsi),%rax`(core.data); `mov 0x28(%rcx),%rcx`(**zapcore.Core fun[2]=Sync**)；`callq *%rcx` | 0xd164e0 | `mov 0x20(%rax),%rcx; mov (%rcx),%rdx; mov 0x8(%rcx),%rax; mov 0x28(%rdx),%rcx; callq *%rcx` | 间呼 zapcore.Core.fun[2]（Core desc 0xfde2a0：Check@0x18/Enabled@0x20/**Sync@0x28**/With@0x30/Write@0x38；zap.Sync 内联 = `log.core.Sync()`，vanilla logger.go:275）| Logger |
| Warn | 0xd166a0 | repack + `callq` | 0xd16780 | 同上形 | 0xad21c0 zap.(\*Logger).Warn | Logger |
| With | 0xd16820 | repack + `callq` | 0xd16900 | `mov %rbx,0x38(%rsp); mov 0x20(%rax),%rax; callq` | 0xad1e00 zap.(\*Logger).With | Logger |
| WithOptions | 0xd16980 | repack + `callq` | 0xd16a60 | 同上形 | 0xad1d00 zap.(\*Logger).WithOptions | Logger |

**eq 函数**：

| 符号 | VA | 形状 |
|---|---|---|
| type:.eq.StdContext | 0xd14a20（44 指令，160B）| 字段0：`mov (%rax),%rdx; cmp %rdx,(%rbx); jne false` + `runtime.ifaceeq`(0x408980) 比数据字；字段1@0x10 同形；字段2@0x20 单 `cmp` 指针字 + `sete`；汇合 `mov %ecx,%eax`。与探针 `type:.eq.main.StdContext`（同 iface/iface/ptr 形）**逐指令同形**（仅 ifaceeq 地址 0x403c40 与跳距差）→ 同工具链 go1.21.5 再生折叠预检 PASS（波2 trace .eq 先例的形态级推广，非逐字节等同承诺）|

被调 zap 函数与 *zap.Logger uncommon 表（0x1095320+0x38，mcount=18：16 导出 + check@0xad2540 有码 + clone 码 NONE）逐一吻合；zap 源码（GOMODCACHE go.uber.org/zap@v1.24.0/logger.go 方法行号 144-289）逐一对应。

---

## 4. 值/指针方法集生成规律（问题 B）

- **27/27 成对**：每个方法同时存在 `StdContext.X`（值）与 `(*StdContext).X`（指针）符号，无单形态符号（nm 全量枚举实证）。
- **规律**：三嵌入字段全部满足「值接收者方法 → 同时进值/指针方法集」（context.Context 与 trace.T 是接口：接口值方法即两方法集全部；*zap.Logger 全部方法为指针接收者，经嵌入指针字段提升进两方法集）。值形包装以 5 字寄存器值接收者起步；指针形以单字接收者起步。
- **uncommon 双表**：值型 desc 记 `(ifn=*wrapper, tfn=值wrapper)`（iface 装箱后统一走指针形作 ifn）；指针型 desc 0x10b47a0 记 `(ifn=tfn=*wrapper)`。与 go 编译器生成规则一致（探针同形复现）。
- **zap 侧独立性**：*zap.Logger 自身 uncommon（0x1095320+0x38）18 方法（16 导出全码 + check 0xad2540 有码 + clone 码 NONE 死码消除）——StdContext 幽灵项 check/clone 与之对应但均为 NONE（提升包装从未生成）。

---

## 5. 源级形态裁决（问题 C）

**最终建议源级声明**（包 gin-core，交付包名 gincore 受控命名不变；字段顺序=ELF 偏移序 0x0/0x10/0x20）：

```go
type Trace = trace.T // 别名（定义位置二进制不可裁决：core 内或 trace 内均可，语义等价）

type StdContext struct {
	context.Context
	Trace
	*zap.Logger
}
```

- **零手写方法、全部编译器再生**：54 包装 + 1 eq 全部由 `type` 声明经嵌入自动再生（重建时仅需声明类型本身）；DWARF 抽检 `StdContext.Deadline`/`(*StdContext).Deadline` 两 DIE 均 `DW_AT_trampoline: 1`（简报全量 `<autogenerated>` 一致）。
- 无任何包装与 asm 提升形态不符 → 无手写方法嫌疑项。
- field1 别名形态的替代写法（named 字段 `Trace trace.T`）**被否决**：named 不置 embedded 位（flag 应为 0x01 而实测 0x09），且不产生提升方法集（54 包装将不存在）。
- zap 依赖定性：vanilla go.uber.org/zap **v1.24.0**（LevelEnabler={Enabled}、Core=5 方法、Logger 无 Name、callerSkip@0x58、Sugar/clone/Level=LevelOf 全部逐行吻合源码）。

---

## 6. DisableTrace 0xd0e1a0（问题 D）

### 6.1 全 19 指令解读

```
d0e1a0  cmp 0x10(%r14),%rsp        ; 栈检查（g 来的 stackguard）
d0e1a4  jbe d0e1ca                 ; → morestack 路径
d0e1a6  push %rbp; mov %rsp,%rbp; sub $0x8,%rsp
d0e1ae  mov %rax,0x18(%rsp)        ; spill itab 字
d0e1b3  mov %rbx,0x20(%rsp)        ; spill data 字
d0e1b8  mov 0x200(%rax),%rcx       ; rcx = itab.fun[61]   ((0x200-0x18)/8 = 61)
d0e1bf  mov %rbx,%rax              ; data 字 → 方法接收者（单字接收者）
d0e1c2  callq *%rcx                ; 间呼 c.disableTrace()
d0e1c4  add $0x8,%rsp; pop %rbp; retq
d0e1ca..d0e1e3                  ; morestack 回边
```

**参数形态**：接口（AX=itab、BX=data 两字）→ `DisableTrace(c Context)`，非具体类型。单一语义 = 对接口 fun[61] 的裸间呼，无任何前置检查。

### 6.2 槽 61 = disableTrace 证据链

1. Context 接口 desc（itab 0x1b13918 的 inter 字 → 0x10bd740）：**73 个 imethod** = 60 导出（ASCII 大写序，fun[0..59]）+ 13 未导出（小写序，fun[60..72]）。
2. 未导出段字典序：abortError(60), **disableTrace(61)**, getPayload(62), init(63), setAlias(64), setClientIP(65), setDebugVal(66), setIsInner(67), setLogger(68), setQihooUser(69), setTrace(70), setUserID(71), setUserName(72)。`0x200 = itab头0x18 + 8×61` → fun[61] ✓（波5 d46765d 增补槽批注与本轮独立复核一致）。
3. (context 方法) disableTrace 实现 = 0xd0bee0（`Set("_trace_", nil)` 哨兵，波5 已交付）。

### 6.3 调用方

- call_edges 反查 `to=0xd0e1a0`：**0 条直接入边**（间接间呼不产生边）。
- 消费实证：0xea2158（middle_disablelog 内，波5 已披露点）`mov 0x200(%rax),%rcx; mov %rbx,%rax; callq *%rcx` —— 与 DisableTrace 本体同形的 fun[61] 间呼（中间件选择直呼槽位而非经包函数；DisableTrace 作为导出面仍被编译器保留 = 有活引用，推测经其他接口消费或导出符号需求）。
- references 反查：无 DATA 引用（不在 itab/funcval 中）。

### 6.4 源级形态与受控适配建议

原始源码高度可信为：

```go
func DisableTrace(c Context) { c.disableTrace() }
```

且原始 `Context` 接口含 13 个未导出方法（fun[60..72]）。交付面已裁剪未导出方法（波5 受控披露），因此 `c.disableTrace()` 在交付面不可编译。**受控适配选项**（供主会话裁决）：

1. **包内断言接口**（推荐）：`func DisableTrace(c Context) { if dt, ok := c.(interface{ disableTrace() }); ok { dt.disableTrace() } }` —— 同包内含未导出方法的接口字面量合法；*context 实现该形。披露调用面差异：原始=itab fun[61] 直调（编译期绑定槽位、无运行期失配路径），适配=运行期断言（失配静默跳过 vs 原始不可能失配——Context 接口约束下恒有该方法）。实际消费方传的均是 `*context`，行为等价。
2. 改导出方法直呼：`DisableTrace(c Context)` 内部 `c.(*context).disableTrace()`（类型断言 panic 形）——更接近「恒成功」语义但引入 panic 路径。
3. 维持现状（波5 的 `(*context).DisableTrace()` 方法 + 不提供包级函数）——但二进制确有包级 `gin-core.DisableTrace` 符号，交付面缺符号=函数级缺口。

---

## 7. glob..func1 / contextPool.New（问题 E）

### 7.1 glob..func1 0xd0b3c0 全 14 指令

```
d0b3c0  cmp 0x10(%r14),%rsp; jbe d0b3ea        ; 栈检查
d0b3c6  push %rbp; mov %rsp,%rbp; sub $0x10,%rsp
d0b3ce  lea 0x2b64cb(%rip),%rax   # 0xfc18a0   ; core.context 结构 desc
d0b3d5  callq 0x412380 runtime.newobject          ; new(context)
d0b3da  mov %rax,%rbx                             ; rbx = 对象指针
d0b3dd  lea 0x3c49bc(%rip),%rax   # 0x10cfda0    ; rax = *core.context 类型描述符
d0b3e4  add $0x10,%rsp; pop %rbp; retq            ; 返回 eface (rax=type, rbx=data)
d0b3ea  morestack 回边
```

- **0x10cfda0 = ptrType `*core.context`**（size 8 / kind 0x36 / **Elem=0xfc18a0 ✓** / str 名带 extraStar）——作为 eface（`any`）的类型字返回，非 itab。
- 语义 = `func() any { return &context{} }` —— sync.Pool.New 签名（`New func() any`）✓。

### 7.2 funcval 与写点（无 init 函数参与）

- **funcval：0x19bfd00（go:func.* 区，基址 0x19be148）内容 = 0xd0b3c0** ✓（references DATA 命中 3 处：0x19bfd00 主体（8B 指针）；0x1fa2540/0x21bf3a8 为 gopclntab 区的 int32 textOff 命中（0x0090a3c0+0x401000=0xd0b3c0，pclntab 函数表项性质），非指针引用面）。
- **写点搜索**：references/objdump 无任何对 0x2241818 或 0x2249d60 的运行期 WRITE —— New 指针是 **.data 静态映像**，非 init 赋值。
- **contextPool 符号 = 0x2241818**（objdump 符号注解 `v.src.corp.qihoo.net/soweb/go-lego/gin-core.contextPool` 直接实证）；其 .data 内容 = 0x2249d40（指针！）→ **`contextPool` 是 `*sync.Pool` 型全局**（值型 Pool 会使 newContext 以 `lea` 取地址；实测 `mov 0x15363fe(%rip),%rcx` 装载指针再入 rax 作 Get 接收者）。
- **pool 字面量 @0x2249d40**：`[0..3]=0`（local/localSize/victim/victimSize），**[+0x20]=0x19bfd00（New=&funcval{glob..func1}）**。与 go1.21.5 sync/pool.go 布局逐槽吻合：noCopy 0B + local@0x00 + localSize@0x08 + victim@0x10 + victimSize@0x18 + **New@0x20** ✓。

**结论**：`var contextPool = &sync.Pool{New: func() any { return &context{} }}` **成立**（三源：funcval 内容、.data 映像、符号名+指针装载形）。

### 7.3 消费方

| 消费点 | 函数 | 用法 |
|---|---|---|
| 0xd0b413 | newContext (0xd0b400) | `contextPool.Get().(*context)`（见 7.4）|
| 0xd0b4e2 | releaseContext (0xd0b4a0) | 断言回 *context → ctx=nil → `contextPool.Put(ctx)` |
| 0xd11385 | **New.func2 (0xd11320)** | core.New 家族闭包，同 panic 形 `contextPool.Get()` + `*context` 类型 cmp（0x10cfda0）；函数体超本轮范围（New 家族另行分析），仅记录 pool 第三消费点 |

### 7.4 E⑤ 自洽性反证：newContext 真形态

```
d0b400..d0b420  prologue + mov contextPool(%rip),%rax
d0b420          callq sync.(*Pool).Get
d0b425          lea 0x10cfda0,%rcx          ; *context 类型
d0b42c          cmp %rcx,%rax               ; Get 返回的 eface type == *context?
d0b42f          jne d0b467                  ; 失配 →
  （成功路径）writeBarrier 守护 store：mov 0x28(%rsp),%rcx(=gin.Context 入参 c) → (%rbx)(=ctx.ctx 字段)
d0b45a          lea go:itab.*context→Context (0x1b13918),%rax; ret   ; 返回 ctx
d0b467          mov %rcx,%rbx; lea 0xf74b20,%rcx; callq runtime.panicdottypeE   ; 断言失败即 panic
```

- **二进制没有 `v != nil` 分支，也没有 `&context{}` 兜底**——0xd0b467 是 panicdottypeE 而非 newobject。波5 交付形态（`if v := Get(); v != nil {…} return &context{ctx: c}`）与汇编不符：`v != nil` 会多编译一条 nil 比较，兜底分支在二进制中不存在。
- **行为面**：装配 New 后 Get 恒返回非 nil 且恒为 *context → 两形态在全部可达状态下行为一致（原形态在 nil 时 panic，交付形态静默新建——该状态不可达）。**源级形态修正建议**：

```go
func newContext(c *gin.Context) Context {
	ctx := contextPool.Get().(*context)
	ctx.ctx = c
	return ctx
}
```

### 7.5 context.go / context_impl.go 最小 amendment 形态（波5 面，需披露）

1. `var contextPool sync.Pool` → `var contextPool = &sync.Pool{New: func() any { return &context{} }}`（行为差：原交付面 Get 空池返回 nil → 走兜底新建；修正后走 New 闭包新建。终态对象相同，路径差与原始一致）。
2. `newContext` 按 7.4 改写（删 `v != nil` 与兜底）。
3. 随轮披露：波5 的 contextPool「零值 Pool + Get 空判」形态误读、panicdottypeE 回退的真实语义。

---

## 8. 新发现的交付面影响（主会话裁决项）

### 8.1 trace.T 第 8 方法 `i func()`（波2 面）

- `trace.T` 接口 desc 0x1005f40：**mlen=8**，imethod[0..6] = 7 导出（波2 已交付）+ **imethod[7] = `i`（flag=0x00 未导出，ityp=0xf261e0=`func()`）**。
- `*Trace`（ptr desc 0x1055ce0）uncommon mcount=9：8 导出（AppendDebug 亦在——方法集超接口，正常）+ `i` **ifn=tfn=NONE**。
- 静态 itab (trace.T, *Trace) **0x1b057f0** fun[0..6]=七个已交付实现 VA、**fun[7]=0x4101a0 = `runtime.unreachableMethod`** —— 链接器对「源级存在但函数体死码剪除」方法的占位：**方法一经实际调用即 panic**。
- 裁决：原始 trace.go 声明过 `(*Trace).i`（或 Trace 值接收者 `i`），函数体不可恢复（死码）。
- 波及：StdContext uncommon 幽灵项 `i` 的来源；`v.(trace.T)` 断言的方法集形状（8 槽 vs 交付 7 槽）。
- 建议：交付面 T 接口补 `i()` + Trace 补 `func (t *Trace) i() { panic("unreachable method") }`（受控占位=unreachableMethod 语义；波2 已交付包加文件/加方法需按登记轮规则处理）。

### 8.2 RequestContext 返回型（波5 面）

- Context 接口 desc 0x10bd740 imethod[38] `RequestContext` ityp=0xf3f2c0 = `*func() core.StdContext` —— **返回 core.StdContext 结构值**，非波5 交付的 `stdctx.Context`。
- RequestContext 0xd0d600 全量解读：零化 0x28B 栈区 → `Get("_trace_")`：`ok && 数据非 nil` → `assertE2I trace.T`(0x1005f40) 存 0x18/0x20 → `Get("_logger_")`：ok→`cmp type==0x1095320` 失配跳 0xd0d703（panic 路径）→ 装配返回结构 {0x30=0x1b007b0 backgroundCtx itab, 0x38=zerobase, 0x40/0x48=Trace tab/data, 0x50=Logger} = **StdContext{context.Background(), trace, logger}** 按值返回（5 字寄存器 rax/rbx/rcx/rdi/rsi）。
- 波5 已交付体的断言不对称形（trace=ok 形+nil 检查、logger=panic 形）与二进制完全吻合；误读仅在于装配字被当作「返回面无消费」。
- 修正建议：

```go
func (c *context) RequestContext() StdContext {
	var s StdContext
	if v, ok := c.ctx.Get(keyTrace); ok && v != nil {
		s.Trace = v.(trace.T)
	}
	if v, ok := c.ctx.Get(keyLogger); ok {
		s.Logger = v.(*zap.Logger)
	}
	s.Context = context.Background()
	return s
}
```

（背景 itab+zerobase 在二进制中先装配——编译器重排，源级顺序不受限。）行为差异：交付面调用方拿不到 Trace/Logger 字段；修正后 StdContext 的 27 个提升方法在调用侧可用（这正是 54 个包装存在的消费学原因：RequestContext 返回值的接口化使用触发 itab 构建）。

### 8.3 newContext / contextPool（波5 面）

见 §7.4 / §7.5。

---

## 9. 风险与未决（问题 F，UNKNOWN 如实标注）

1. **别名 `Trace` 的定义位置不可裁决**（core 包内 vs trace 包内别名，编译产物逐位相同）——语义零影响，交付时取一即可（建议 core 侧，贴近消费）。
2. **0x10b3c40 区域归属未深究**：goresym 给出的「StdContext desc」地址实为「文本地址对 + 0xffffffff」数据块（疑似相邻类型 uncommon 方法表或链接器数据）；真 desc 已由结构扫描定位（0x10bad40/0x10b47a0），结论不受影响。已按项目规则对 goresym 双形态核对（0x10b3c40 十进制 17542464 引证无效）。
3. **StdContext 无静态 itab**：全盘扫描 itab 具体型槽（`{inter, 0x10bad40}` 与 `{inter, 0x10b47a0}` 8B 模式）0 命中——StdContext/*StdContext 从不作为静态 itab 具体型出现（接口转换在运行期按需构建）。54 包装的静态引用面 = 自身两张 uncommon 表 + gopclntab 区 textOff 条目；「为何保留」的编译学解释 = RequestContext 返回值消费触发的运行期 itab 需求（推断，非直接观察）。
4. **New.func2 全量语义未分析**（New 家族范围）：仅记录其为第三 pool 消费点（Get + *context panic 断言形，0xd11385）。
5. **DisableTrace 的非中间件消费面 UNKNOWN**：call_edges 无直接入边；编译器保留该导出符号说明存在活引用（推断经接口 fun[61] 消费 = 0xea2158 或未编目的同形点），未做全 .text slot-61 扫描复核（波5 d46765d 已做过增补槽批注，本轮未重扫）。
6. **探针副本在 /tmp/w7probe**（probe=单 embed、p2=bytes.Buffer embed）：全部对照结论已内嵌本报告；/tmp 不持久，如需复验按 §1 配方重建即可（源码要点：`type StdContext struct { context.Context; Trace 别名iface; *bytes.Buffer }` + itab 强制使用点）。
7. **值形包装 spill 偏移随帧大小漂移**（0x18..0x58 段不等）：表中锚点按各函数实际偏移记录，跨函数不可比；形状判据以「字段装载偏移 + fun 槽 + 被调 VA」为准。

## 10. 复查索引（关键 VA 一览）

StdContext desc 0x10bad40 / *StdContext desc 0x10b47a0 / uncommon 0x10bad90(值)/0x10b47d8(指针) / 方法表 0x10bade8(值)/0x10b47e8(指针) / eq 0xd14a20 / trace.T iface 0x1005f40(8 方法) / itab(trace.T,*Trace) 0x1b057f0(fun[7]=0x4101a0 unreachableMethod) / Context iface 0x10bd740(73 方法) / itab(*context,Context) 0x1b13918(fun[61]=disableTrace) / *context type 0x10cfda0 / context desc 0xfc18a0 / contextPool 0x2241818(指针) / pool 字面量 0x2249d40(New@+0x20=0x19bfd00) / funcval 0x19bfd00 / glob..func1 0xd0b3c0 / DisableTrace 0xd0e1a0 / 消费点 0xea2158(中间件 slot61) / RequestContext 0xd0d600 / newContext 0xd0b400 / releaseContext 0xd0b4a0 / New.func2 0xd11320 / zap: check 0xad2540, Core 0xad2520, DPanic 0xad2300, Debug 0xad2080, Error 0xad2260, Fatal 0xad2440, Info 0xad2120, LevelOf 0xaa76a0, Log 0xad1fe0, Named 0xad1b60, Panic 0xad23a0, Sugar 0xad1aa0, Sync 0xad24e0, Warn 0xad21c0, With 0xad1e00, WithOptions 0xad1d00 / zap.Logger struct 0x10854c0(0x70, callerSkip@0x58) / SugaredLogger 0xfbf6a0 / zapcore.Core 0xfde2a0 / zapcore.LevelEnabler 0xfa6520。


---

## 11. 实施轮勘误（S-20261216-003，实施+主会话裁决，原文保留不改）

1. **DisableTrace 受控适配定谳**：交付形 = `c.(*context).disableTrace()`（断言 panic 形，选项 2）而非 §6.4 首选 ok 断言形（选项 1）——任务测试规格要求非 *context 动态类型 panic 路径；原始为 itab fun[61] 直调，两案皆受控适配，登记面已披露。
2. **trace.T i() / RequestContext StdContext / newContext panic 断言形**三项裁决经业主批准入本轮（波2/波5 面修正已交付：T+8 方法含 panic 露桩 i()、RequestContext 返回 StdContext、contextPool=&sync.Pool{New:...}）。
3. **getPayload 真形**：无参（rax 外无实参寄存器）+ok 位分支（!ok 返回零值 any）——与波5 交付的带 key 参数形态不符，实施轮已随 W7-C 回正。
4. **goresym 0x10b3c40 伪影结论**（§9-2）经主会话十进制/十六进制双形态复核确认；真 desc=0x10bad40 维持。
