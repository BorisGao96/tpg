# P07-B46 MOD-040 波2 交付 + browser 测试整改 外审提审简报（6b9715b）

- 提审对象：`main@6b9715b`（已推送远端，origin/main 同步）
- 基线：`8bea5e1`（P07-B45 波1 brief 提审面）
- 提审日期：2026-12-15
- 会话：S-20261215-004（登记：REG 4191 行 / P02-002 v80 / 036 v160 / MT MOD-040 IN_PROGRESS / BT +P07-B46 / SH·CK·MF 同步）
- 本轮交付面文件（sha256，审查字节对账锚点）：

| 文件 | sha256 | 登记行 |
|---|---|---|
| reconstruction/go-lego/pkg/trace/trace.go | `bd6e5a7077f8e158198fbb7724336aebdcac9eb5a7a84e3d4b6a8b98b33ba37d` | ART-P07-0297（新） |
| reconstruction/go-lego/pkg/trace/dialog.go | `a7d18774470eed41648894858492a8c8ac1c3df512231742d8d1a9ae5110d194` | ART-P07-0298（新） |
| reconstruction/go-lego/pkg/trace/trace_test.go | `9b3e3566bb45c3a8e5c7d74a36a762e1e5169e0645398f2018b914e3b1262d8c` | ART-P07-0299（新） |
| reconstruction/go-lego/pkg/trace/dialog_test.go | `ec894249ab1a266bb7ee2c86e161d87cc5b90dc901a455b30520367ba31a84db` | ART-P07-0300（新） |
| reconstruction/go-lego/pkg/browser/browser_test.go | `81e8a24954f596cc22dcfd3d0a4727ae3f4fe26ec5443723b947b4cfa556f40a` | ART-P07-0288 v2（整改） |
| reconstruction/go-lego/go.mod | `5e3e78d2ec22426cce852332c83395fe359e22c6a9dd4c0d407214d1e6760b9e` | ART-P07-0295 v2 |
| reconstruction/go-lego/go.sum | `fd3197a92ef758c21ba82acd7a2ac177e62c8e9a2ec122363fe00086300ea5fe` | ART-P07-0296 v2 |
| analysis/reconstruction/source_mapping/MOD-040.json | `76ff01392916f1fbb68ebbd65c6134dd7b37ab1d1e140ff3bdce8d1b4a7d12f4` | ART-P07-0294 v2 |

- 本轮零触碰面：已过外审全部实现面（middleware 等 app 源码零改动、go-lego 波1源文件零改动——browser 整改只动测试面）、issue_tracker（ISSUE-P07-010 保持 OPEN）、P06 报告面。

## 1. browser 测试整改记录（外审点名项闭合）

**外审点名**：波1 TestOpenLinuxFoundPath 经 PATH 直发两次真实 `xdg-open`（`exec.Command(...).Start()` 直发对拍 + Open 本体）——宿主机外部副作用。

**整改**（ART-P07-0288 v2，实现面零改动）：

1. `TestOpenLinuxFoundPath` 隔离化：`t.TempDir()` 内生成假执行体 `xdg-open`（`/bin/sh` 脚本：逐 argv 追加落盘后 exit 0，0755），`t.Setenv("PATH", dir)` 注入——Open 走**全真实路径**（commands["linux"] 命中 → `exec.Command(cmd, url).Start()`），被执行物是测试造物，宿主程序零执行。参数接线断言 = 造物捕获 argv == `[url]`（经 10s 上限有界等待——Start 返回后子进程异步执行，等效果非时序断言，上限远大于脚本延迟）。
2. 新增 `TestOpenStartErrPassthrough`：空 PATH 下 LookPath 失败经 Start 直通返回，`errors.As` 断言 `*exec.Error` 且 `Name=="xdg-open"`——命令串来自 commands[GOOS] 的行为面钉扎（原 0xc3adda err 直通无中间检查的 asm 形态）。
3. `TestCommandsTable` 零改动（纯数据面，无执行）。
4. **防假绿实证**：flip-copy 中摘除 Open 的 url 实参（`exec.Command(cmd).Start()`）→ `TestOpenLinuxFoundPath` 10.00s 判负（有界等待捕获不到 url）；交付面 sha 核对零改动（flip 副本独立，`flip differs from delivered` 在案）。
5. **隔离化技术前提**：go1.21.5 os/exec 无 LookPath 结果缓存（源码 grep `cachedLookPath` 零命中——该缓存 go1.19 仅限 Windows lookExtensions），同进程两次 PATH 注入互不污染；实现面未加注入缝变量（保持波1交付字节，与 env 注入面先例的差别=env 原始即无独立符号可加缝，browser 生产面已冻结不改）。
6. **登记随实改**：ART-P07-0288 v2（sha/size 重钉+整改注记）；FP FUNC-0xc3ad60 注记追加（append-only）；TestOpenLinuxFoundPath 原两处直发形态在 v1 行描述中留痕不改写。

## 2. W2 取证链（pkg/trace 20 函数：15 业务 + 5 GENERATED）

### 2.1 双源结构核对（ELF 权威 + goresym 互证，逐字段）

8 个类型 ELF structType 直读（非 PIE 绝对 VA，structField.name 绝对 VA 解码沿 b44r2 配方），与 goresym Types 逐字段/逐 tag/逐偏移互证，零偏差：

| 类型 | desc | 尺寸 | 字段面（ELF 亲读） |
|---|---|---|---|
| Trace | 0x1097420 | 0xb0 | mux@0 + Identifier@8(json:"trace_id") + Request@0x18 + Response@0x20 + ThirdPartyRequests@0x28(third_party_requests) + Debugs@0x40(debugs) + SQLs@0x58(sqls) + Redis@0x70(redis) + GRPCs@0x88(grpc) + Success@0xa0(success) + CostSeconds@0xa8(cost_seconds)——自然序逐槽吻合 |
| Dialog | 0x1055b20 | 0x38 | mux@0 + Request@8 + Responses@0x10(responses) + Success@0x28 + CostSeconds@0x30 |
| Request | 0x1055a40 | 0x50 | TTL@0(ttl) + Method@0x10(method) + DecodedURL@0x20(decoded_url) + Header@0x30(header) + Body@0x40(body) |
| Response | 0x1073d60 | 0x58 | Header@0 + Body@0x10 + BusinessCode@0x20(business_code,**omitempty**) + BusinessCodeMsg@0x28(**omitempty**) + HttpCode@0x38(http_code) + HttpCodeMsg@0x40 + CostSeconds@0x50 |
| Debug | 0x100eda0 | 0x28 | Key@0(key) + Value@0x10(value) + CostSeconds@0x20 |
| SQL | 0x1055c00 | 0x40 | Timestamp@0 + Stack@0x10 + SQL@0x20 + Rows@0x30(rows_affected) + CostSeconds@0x38 |
| Redis | 0x1067f20 | 0x50 | Timestamp@0 + Handle@0x10 + Key@0x20 + Value@0x30(value,**omitempty**) + TTL@0x40(ttl,**omitempty**) + CostSeconds@0x48 |
| Grpc | 0x1088bc0 | 0x70 | Timestamp/Addr/Method + Meta@0x30(meta)=map[string][]string（map desc key kind=24/0x10、elem kind=23/0x18 亲读=metadata.MD 形态）+ Request/Response map + CostSeconds + Code@0x50(err_code,**omitempty**) + Message@0x60(err_message,**omitempty**) |

接口 T = goresym 0x1005f40 七方法（AppendDialog/AppendGRPC/AppendRedis/AppendSQL/ID/WithRequest/WithResponse，字典序）。**Redis CostSeconds@0x48=72 与已冻结 cache/redis.go 布局注记（P06 DWARF）互证**——波1桩"中间 48..72 未名字段"区间由本波落名为 Value/TTL。

### 2.2 逐函数 asm 裁定（外审焦点：真实调用语义）

| 函数 | VA | 形态 |
|---|---|---|
| New | 0xa5cb60 | identifier 空串（len==0）→ crypto/rand.Reader 10B（ReadAtLeast 形态）→ 手写 hex 双 nibble 循环（makeslice 20 + panicIndex 界检，共享 hexTable 0x10fe098）→ 20 位小写十六进制；双路收敛单对象装配（Identifier@8/0x10）；非空透传 |
| ID | 0xa5ccc0 | Identifier 串头双寄存器直读 |
| WithRequest/WithResponse | 0xa5cce0/0xa5cd40 | **无锁**单字段落 Request@0x18 / Response@0x20，回链接收者 |
| AppendDialog | 0xa5cda0 | **nil 守卫先于锁**（test rbx/je 早退在 lock cmpxchg 之前）→ Lock → **defer Unlock**（func1 闭包，ctx+8=mutex）→ append ThirdPartyRequests（growslice elem *Dialog 0xfa9920）→ 回链 |
| AppendDebug/SQL/Redis/GRPC | 0xa5cf80/0xa5d160/0xa5d340/0xa5d520 | 同族形态（切片槽 0x40/0x58/0x70/0x88，elem 0xf14520/0xf14620/0xf145e0/0xf145a0）；GRPC 416B=调度差非语义差 |
| Dialog.AppendResponse | 0xa5ca40 | nil 守卫先于锁 → Lock → append Responses@0x10 → **Unlock 内联快路径（lock xadd+unlockSlow，无 defer 记录）**——与 Trace 族 defer 形态相反；**void 签名裁决**（asm 末尾无接收者重载入 rax，非 nil 路径 rax=slice ptr） |

**nil-before-lock 的行为面钉扎**（外审"真实调用语义"焦点）：测试持锁状态下调用 nil 追加，2s 超时判负——若实现先 Lock 即死锁（Append 族五函数 + AppendResponse 全覆盖）。

### 2.3 消费面（调用边）

- `trace.New` ← gin-core.New.func2（0xd11320 直接 CALL，波1已锚）。
- `(*Trace).AppendRedis` ← app/internal/pkg/cache Del/Incr/IncrBy 延迟闭包（0xa5f120/0xa5f4a0/0xa5f840 直接 CALL 边）——已冻结 cache 面的 `opt.Trace.AppendRedis(r)` void 消费与真实 `*Trace` 返回签名兼容（Go 丢弃返回值）；option 载荷注入方在 gin-core 波次（未交付）。
- 其余 Append*/With*/ID 经 trace.T itab 分派（业务调用图间接边，gin-core 波次落锚）。

### 2.4 5 个 GENERATED .eq 再生折叠（同工具链指令级等同）

| .eq | 原始 | 再生 | 条数（到 retq） | runtime 调用序 |
|---|---|---|---|---|
| eq.Request 0xa5d900 | 288B | 0x516c20（288B） | 68 | memequal×3 + efaceeq×2 |
| eq.Response 0xa5d720 | 288B | 0x516d40（288B） | 67 | efaceeq×2 + memequal×2 + float jp 序 |
| eq.Debug 0xa5d840 | 192B | 0x516e60（192B） | 42 | memequal + efaceeq |
| eq.SQL 0xa5db60 | 256B | 0x516f20（256B） | 57 | memequal×3 + int64/float64 直比 |
| eq.Redis 0xa5da20 | 320B | 0x517020（320B） | 70 | memequal×4 + float ucomisd + jp 序 |

比对口径：objdump 双侧全量反汇编 → 符号标签/立即数/跳转目标归一化 → **指令序列逐条等同**（尺寸逐一相等）。再生锚测试：五型值相等（==）+ map 键往返（接口字段取可比较动态值）。eq.Redis 无 eq.Grpc 与类型面一致（Grpc 含 map 字段不可比较）。

## 3. 门禁口径（真实执行，最终字节）

1. **go-lego 模块**（go1.21.5）：`go test ./...` **10 包全 ok**（新增 trace）；`go test -race -count=1 ./...` 10 包全 ok；gofmt 空；`go vet ./...` 干净。
2. **.eq 再生**：nm 5 符号在册 + 指令级等同（§2.4）。
3. **反假绿**：trace 双翻转（AppendRedis nil 守卫摘除 → `TestAppendNilBeforeLock` 2.00s 死锁判负；AppendDialog 摘锁 → -race **DATA RACE**×4 + `TestAppendConcurrentRace` 判负）+ browser 摘 url 翻转（§1.4）；交付面 sha 零改动核验在案。
4. **harness 合成模块消费面**（真实波1+2 包 + 未交付桩 gin-core/logger/prometheus + replace）：`go build ./...` rc=0；middleware plain 5.565s ok；`-race count=1/2/3/8` = 6.819s/12.569s/18.139s/46.929s 全 ok；internal 51 包 `-race -count=1` **32 ok / 19 no-test / 0 FAIL（首跑即绿）**；middleware scoped vet clean。
5. **§12**：改动面 7 文件 + MOD-040.json 零凭据面命中；go.sum 6 命中 = pkg/errors/x/sys/grpc 三模块 Go sumdb 公共校验和串（extra_exclude 白名单，理由同波1，落 ART-P07-0296 v2 desc）。
6. **登记一致性**：VAL-P06-003 PASS（4191 行 0 drift/0 missing/0 dup）+ self-test PASS + 终裸验证器 4191/4191。

## 4. 披露清单（全量）

1. **New 的 ReadFull/ReadAtLeast 两形态不可二值定谳**：min=len(buf) 寄存器级联（edi→rsi→r8）与常量 10 级联同形，取 io.ReadFull 交付。
2. **类型声明文件受控布局**：类型 decl 无 DWARF 函数证据——记录型归 trace.go、Dialog 归 dialog.go；形参名（identifier/d/s/r/g/req/resp）受控。
3. **AppendResponse void + 内联 Unlock 无 defer**（与 Trace 族 defer 形态相反）——两族差异逐函数如实区分，未做统一。
4. **With 家族无锁**：单指针字段落，锁面只在 Append 族——并发消费 With* 与 Append* 的组合行为与原程序一致（无锁写 + 锁内 append），不做额外加锁。
5. **Grpc.Meta 引入 DEP-074 grpc v1.65.0**（metadata.MD 类型面）；go.mod/go.sum v2 重钉；go.sum 六命中白名单（§3.5）。
6. **nil-before-lock 语义与 cache nil-Redis 崩溃契约的关系**：Append* 的 nil 守卫只挡 nil 入参；cache 侧 `opt.Redis` 直接解引用仍按原程序崩（已冻结面注释契约不受影响）。
7. **Wave-1 桩面差异消化**：桩 Trace{redis []*Redis} → 真实 11 字段结构；桩 Redis 四字段无名区间 → 真实 Value/TTL 落名（已冻结 cache 注释 80B 布局注记与真实布局互证）；桩 Records() 观测面无仓库消费点，真实包不携带（grep 零消费在案）。
8. **AppendGRPC 416B vs 同族 384B**：调度/溢出差异，语义集全同，不作为独立形态披露。
9. **type:.eq 原始触发点未深挖**：绝对地址扫描仅见描述符 equal 槽→簇（波1同款）；int32 typeOff 引用面不可见，再生锚测试面代偿（与波1同披露）。

## 5. 复核焦点（请外审优先复核）

1. **AppendResponse void 裁决**：非 nil 路径 rax=slice-ptr 无接收者重载——是否足以排除 `*Dialog` 返回签名。
2. **AppendResponse 无 defer vs Trace 族有 defer**：两族 Unlock 形态差异是否成立（0xa5ca40 无 defer 记录/0xa5cda0 有 func1 闭包）。
3. **nil-before-lock 行为面钉扎充分性**：持锁死锁判负（2s 上限）是否被认可为"守卫先于锁"的测试化证据。
4. **browser 隔离化口径**：PATH 注入假执行体（实现面零改动）vs 注入缝变量（实现面加缝）——前者是否符合"仓库既有测试桩/注入纪律"预期；有界等待（10s）是否可接受。
5. **eq.Redis float 比较序**（ucomisd+jp）与 70 条等同——NaN 语义（map 键 NaN 恒 miss）未测，是否要求补。
6. **DEP-074 引入方式**：go-lego 模块 require grpc v1.65.0（buildinfo 证据版）+ sumdb 校验下载——离线/网络口径是否符合仓库预期。
7. **桩 Records() 摘除**：真实包不携带桩观测面——harness 后续波次合并是否需要回归面。

## 6. 登记对账

REG 4187→4191（+ART-P07-0297..0300）；ART-P07-0288 v2（browser_test 整改）；ART-P07-0294 v2（MOD-040.json 48 映射）；ART-P07-0295/0296 v2（go.mod/go.sum）；P02-002 v79→v80（FP 20 行+1 整改注记随文件同步）；ART-P06-036 v159→v160（快照重生成 snapshot_gate 全字段校验）；FP 20 行 R00→R06；MT MOD-040 追注（48/261）；BT +P07-B46（20 函数 COMPLETED，dependency P07-B45）；SH +S-20261215-004；CK current_batch=P07-B46；MF 尾注追加。ISSUE-P07-010 保持 OPEN，零生产同步机制新增。
