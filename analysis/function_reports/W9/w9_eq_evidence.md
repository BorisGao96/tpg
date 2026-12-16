# W9 证据报告 — MOD-040 剩余 3 个 GENERATED `.eq` 函数（otel attribute 族）

- 日期：2026-12-16（分析子代理 W9 轮）
- 目标函数：FUNC-0xbe80e0 `type:.eq.go.opentelemetry.io/otel/attribute.Value`、FUNC-0xbe8180 `type:.eq.go.opentelemetry.io/otel/attribute.KeyValue`、FUNC-0xbea660 `type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue`
- 原始二进制：`original/app`（binary_id sha256:774c2207…2d0e5bd）
- 再生探针：`go test -c ./gin-core` @ reconstruction HEAD 3de0016（工作树干净），产物 `validation/w9_probe/build/probe_test`（go1.21.5 GOTOOLCHAIN=local）
- 证据分级：【直接观察】= 本轮亲测（objdump/DB/ELF 直读/模块源码 grep）；【推断】= 由直接观察组合推出；【假设】= 未验证。

## 结论（TL;DR）

| 函数 | 原指令条数 | 再生条数 | 等同判定 | 结论 |
|---|---|---|---|---|
| `type:.eq.…attribute.Value` @0xbe80e0 | 46 | 46 | 逐指令字节等同（仅 CALL rel32 因布局不同而编码不同，解析目标同名） | R06 = 编译器再生折叠 |
| `type:.eq.…attribute.KeyValue` @0xbe8180 | 33 | 33 | 同上 | R06 = 编译器再生折叠 |
| `type:.eq.[2]…attribute.KeyValue` @0xbea660 | 37 | 37 | 同上 | R06 = 编译器再生折叠（探针含 [2]，见 §3.4） |

**实现轮无需写任何生产代码**：三个函数均由 go1.21.5 编译器在链接到 otel 类型描述符时自动生成，重建工程当前源码（HEAD 3de0016）的 `go test -c ./gin-core` 探针已经稳定再生三者。

---

## 1. 指令级比对（任务 A）

### 1.1 方法
- 原始侧：`go tool objdump -s 'type:.eq.<sym>' original/app`（注意 `[2]` 符号须作为正则转义或部分匹配，字面量 `type:.eq.[2]…` 中方括号是字符类，直接 grep 匹配不到——见 §3.4 重要发现）。
- 再生侧：同一工具对 `probe_test`。
- 比对维度：逐条指令（VA、字节、助记、操作数）。全量表见 `validation/w9_probe/instruction_comparison.md`；原始侧全量指令另存 `validation/w9_probe/orig_disasm/{Value,KeyValue,Arr2,Arr1,Arr3}.jsonl`。

### 1.2 Value .eq（0xbe80e0，46 条）
- 46/46 条字节完全一致；10 处「操作数不同」全部是相对跳转/调用被 objdump 渲染为绝对 VA（`JBE 0xbe8161`↔`JBE 0xa6eb61`，偏移字节 `767b` 相同）。
- 2 处 CALL 编码不同（`e853f681ff`↔`e8f38f99ff`、`e8690782ff`↔`e809a199ff`），解析目标同名：`runtime.memequal`、`runtime.efaceeq`；1 处 `morestack_noctxt` 同理。
- 跳转相对位移逐条等同（【直接观察】relcheck 脚本 PASS，`validation/w9_probe/run/relcheck.py`）。

### 1.3 KeyValue .eq（0xbe8180，33 条）
- 33/33 字节一致；6 处差异同一类（相对 VA 渲染 + CALL rel32）。调用面：`runtime.memequal`（Key.str 比较）+ 尾调 `type:.eq.…attribute.Value` @0xbe81cd（原始 `CALL e80effffff → 0xbe80e0`）。

### 1.4 [2]KeyValue .eq（0xbea660，37 条）
- 37/37 字节一致；5 处差异同一类（含唯一 CALL `morestack_noctxt`）。
- 形态：`for i := 0; i < 2; i++ { if !(kv[i] == kv2[i]) { return false } }; return true` 的编译器循环展开面：`CMP $0x2`、步长 `SHL $0x6`（KeyValue=0x40B）、元素比较直调 KeyValue eq（原始 `CALL e8d1daffff → 0xbe8180`）。

### 1.5 簇同构复核（precedent: typeeq-regen-folding）
- 原始侧 [2] vs [3] vs [4] vs [5] vs [10]：37 条中 33 条字节相同，唯一差异 = 两处 `CMP $N` 立即数（0x02/0x03/0x04/0x05/0x0a）+ 两处 CALL rel32（【直接观察】）。[1] 单独为 15 条直尾调形态。族内同构成立，[2] 与其余 [N] 同属一族、无特殊语义。

## 2. [2]KeyValue .eq 发射点判定（任务 B）

### 2.1 运行时类型描述符链（原始侧，全部【直接观察】ELF 直读）
本二进制（go1.21.5，非 PIE）的 `rtype.equal` 槽不直接存 eq 函数 VA，而是存一个 **rodata 间接槽** 的 VA，槽内容才是 eq 函数 VA（对照 hello 控制实验同机制，见 §3.2）：

| 类型 | rtype VA | size | kind | equal 槽 → eq |
|---|---|---|---|---|
| `[2]attribute.KeyValue` | 0xf52940 | 0x80 | 17 (array, tflag=2 extraStar, hash 0x7528e312, elem=KeyValue rtype, len=2) | 0xeae0e8 → **0xbea660** |
| `attribute.KeyValue` | 0x10064e0 | 0x40 | 25 (struct) | 0xeaf678 → 0xbe8180 |
| `attribute.Value` | 0x10a8e60 | 0x30 | 25 (struct) | 0xeaf670 → 0xbe80e0 |
| `[1]attribute.KeyValue` | 0xf5dac0 | 0x40 | 17, len=1 | 0xeaf688 → 0xbea620 |
| `[3]attribute.KeyValue` | 0xf5db20 | 0xc0 | 17, len=3 | 0xeaf690 → 0xbea700 |
| `[4]`/`[10]` | 0xf5db80 / 0xf5da60 | 0x100 / 0x280 | 17 | 0xeaf698 / 0xeaf680 |

- `[2]` rtype 名字串：rodata+0x342db（flag=0, len=22, `*[2]attribute.KeyValue`，tflag extraStar 共享命名形态）。
- 簇反查：0xeaf658–0xeaf6c8 是**连续的 eq 间接槽表**（Value/KeyValue/[10]/[1]/[3]/[4]/[5]/[6]/[7]/[8]/[9]/struct{Type string; Value interface{}}），[2] 的槽 0xeae0e8 不在此簇而在 0xeae0d0 的另一张同性质槽表（gin-core StdContext/OpenTelemetryOpts/PayloadField/[2]zap.Field/[9]zap.Field/匿名 struct/[2]TextMapPropagator/chat_handler.handler）。全文件字节扫描 `QW(0xbea660)` 仅两命中：0xeae0e8（该槽）+ symtab 符号项本身。

### 2.2 控制实验（机制自证）
最小 hello（`validation/w9_probe/run/hello/`，同工具链）中 `type:.eq.main.KV` 0x457720 同样被 `struct{a int; b string}` rtype（0x4602c0, kind 25, size 0x18）以 equal→rodata 槽 0x4584f0 间接引用。⇒ 该间接形态是本工具链的标准产物，非本项目特例（【直接观察】）。

### 2.3 发射归属（源码级，模块缓存亲读 /root/.gvm/pkgsets/go1.24.9/global/pkg/mod）
- 发射源 = **第三方 otel v1.11.2 `attribute/set.go` `computeDistinctFixed` case 2**：`ptr := new([2]KeyValue); copy(...); return *ptr` —— [2]KeyValue 被装箱进 `Distinct{iface interface{}}`，静态 [2] rtype 随之链接，eq 函数随之生成。case 1/3/…/10 同理生成 [1]/[3]/…/[10]。
- 运行时消费点 = **jaeger v1.5.0 `jaeger.go:307-323`**：`batchDict := make(map[attribute.Distinct]*gen.Batch)` + `resourceKey := ss.Resource().Equivalent()` 的 map 查找 → `Distinct`（iface）等值比较 → `runtime.efaceeq` → 动态类型（[N]KeyValue）的 equal 槽 → 本组 eq 函数。同路径还有 sdk/resource `Resource.Equal`（resource.go:157 `r.Equivalent() == eq.Equivalent()`）。
- **go-lego 自有源码无 [2]KeyValue ==/map-key 构造**（重建源码 grep 仅 core.go:404-405 `attribute.String("service.name"…)`×2）。归属裁决：**第三方发射，go-lego 仅通过 gin-core 的 tracerProvider 链路（resource.NewWithAttributes 双属性 → NewSet → computeDistinctFixed case 2 运行时执行；jaeger/sdk 链接）触发链接**。
- 直接调用边（DB call_edges）：三函数零业务入边，入边全部为 .eq 簇内部（[N]→KeyValue、KeyValue→Value @0xbe81cd），与「经描述符 equal 槽触发」一致（【直接观察】+【推断】）。

### 2.4 再生侧与「探针缺失」澄清（重要）
- **本轮全新探针（HEAD 3de0016 干净树）已再生 [2]**：`nm probe_test` → `a71060 T type:.eq.[2]go.opentelemetry.io/otel/attribute.KeyValue`（[1] 0xa71020、[3] 0xa71100、[10] 0xa70f80 全在）。探针 [2] rtype @0xc1e500（size 0x80, kind 17, len 2, elem=0xca2c60=探针 KeyValue rtype, equal→0xbb4440→0xa71060）——与原始侧结构同构。
- **主会话预探「[2] 未再生」判断的原因（高置信推断）**：其检索模式 `grep "type:.eq.go.opentelemetry"` 对 `type:.eq.[2]go.opentelemetry…` 天然不匹配（`[2]` 前缀打断了字面量），属检索盲区而非链接缺失。本轮以 `go tool nm | grep "type:.eq.\["` 复核证实。
- 死代码消除问题不存在：jaeger exporter 在 go.mod（DEP-065 v1.5.0）且被 gin-core 直接 import，attribute 包 boxing 代码随之链接。

### 2.5 DEP 版本钉扎核对（【直接观察】）
- `analysis/elf/go_buildinfo.json`：otelgin v0.29.0 / otel v1.11.2 / jaeger v1.5.0 / stdouttrace v1.11.2 / sdk v1.11.2 / trace v1.11.2，GOARCH=amd64 GOOS=linux。
- `reconstruction/go-lego/go.mod` 同值（DEP-059…DEP-064 行内亲读注释），`go 1.21.5`；`tracking/csv/dependency_master.csv` DEP-059~064 行一致。无版本漂移。

## 3. 附加事实与陷阱记录

1. 本工具链 rtype.equal 为 rodata 间接槽形态；扫描 eq 引用时必须先解一层指针。goresym 十进制/十六进制双形态核对过 0xbea660/0xbe8180/0xbe80e0。
2. pclntab 内另有 6 处以 text 相对偏移（VA−0x401000，如 0x7e9660=0xbea660−0x401000）出现的三函数引用，位于 `main.main.WithInfoLevel.func7`（真实函数体）相关 inline/functype 元数据；不影响链接判定，仅记录（【直接观察】形态、【假设】精确归属）。
3. typelink 直读：探针 typelinks 0x1701ec0（5638 项）；原始 moduledata @0x2206900，typelinks 槽在 moduledata+352（{0x1b51120, 7935}）。name 解码基 = moduledata.types（0x21fa0e0）不成立，实际 name 串基 = rodata 起始 0xeab000（与既有 elf-structtype-direct-read-recipe 记忆一致）。
4. **grep 陷阱**：`type:.eq.[N]…` 符号用未转义 `[N]` 的 grep 检索必然漏报——预探「[2] 缺失」结论由本轮撤销。
5. 原始侧 objdump 符号参数需正则转义（`[2]` 是字符类）；用 `re.escape(sym)`。

## 4. 产物清单

- `validation/w9_probe/build/probe_test` — 再生探针（HEAD 3de0016, go1.21.5）
- `validation/w9_probe/instruction_comparison.md` — 三函数逐指令比对全表（原 VA/字节/助记/操作数 vs 再生）
- `validation/w9_probe/orig_disasm/*.jsonl` — 原始侧 Value/KeyValue/[1]/[2]/[3] 指令全量
- `validation/w9_probe/run/{compare.py, relcheck.py}` — 比对与相对位移校验脚本
- `validation/w9_probe/run/hello/` — rtype.equal 间接槽机制控制实验
- `validation/w9_probe/*.py` — 描述符/typelink/模块数据直读脚本（find_descriptors, type_names*, typelink_*, md2/md3 等，中间过程留档）

## 5. 实现轮待办

无。三函数判定 R06 = 编译器再生折叠，MOD-040 可按 261/261 收口（登记轮据本报告更新 FP 三行 + mapping）。
