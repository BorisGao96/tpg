# P07-B49 MOD-040 波5 交付 + W4 整改① 外审提审简报（bfc6e53）

- 提审对象：`main@bfc6e53`（已推送远端，origin/main 同步）
- 基线：`73bb37e`（P07-B48 波4 brief 提审面，外审已通过、无退回项）
- 提审日期：2026-12-15
- 会话：S-20261215-007（登记：REG 4201 行 / P02-002 v83 / 036 v163 / MT MOD-040 IN_PROGRESS / BT +P07-B49 / SH·CK·MF 同步）
- 本轮交付面文件（sha256，审查字节对账锚点）：

| 文件 | sha256 | 登记行 |
|---|---|---|
| reconstruction/go-lego/gin-core/context.go | `e15d14a82a08214f792cfac8a6dc00d758fbda5309f60ed9370c2607cb3c3779` | ART-P07-0307（新） |
| reconstruction/go-lego/gin-core/context_impl.go | `9c64498686b216b1713478479102278989fb301a7717832e5a8f308b10b6f368` | ART-P07-0308（新） |
| reconstruction/go-lego/gin-core/context_test.go | `a1770f0574f3d5d5728f51e0423327172d90e8d7dd5309512c5477093e2bbb23` | ART-P07-0309（新） |
| reconstruction/go-lego/pkg/logger/logger_test.go | `4fcb35088c7d9ea8aa7c0b639bcfba7030b08e18fd543b60e03cff2acb4c32ba` | ART-P07-0306 v2（整改①） |
| reconstruction/go-lego/go.mod | `ee68ca808770ec722e1de27200de1be6d14ea777eb210dad19814b2ae5c5bf86` | ART-P07-0295 v5 |
| reconstruction/go-lego/go.sum | `f902a90442c394b9a6e3c56ff60bd3e5698afd99ab40c815004b2024139e070c` | ART-P07-0296 v5 |
| analysis/reconstruction/source_mapping/MOD-040.json | `3157dd2bea770522e8c42be422412cfa6e9249b98e5213f2fe8ab6d089ad74bb` | ART-P07-0294 v5 |

- 本轮零触碰面：已过外审全部实现面（app 源码零改动；go-lego 波1-4 源文件零改动——整改①只动测试面）、issue_tracker（ISSUE-P07-010 保持 OPEN）、P06 报告面。

## 1. W4 整改①（Fatal 退出行为真实验证——外审点名覆盖缺口闭合）

**外审点名**：波4 TestPackageForwarders 对 Fatal 仅验"不 panic"——未覆盖 zap Fatal 日志后退出进程的语义。

**整改**（ART-P07-0306 v2，测试面 only）：
1. **TestFatalExitsProcess**：`M040_FATAL_REPLAY=1` 环境门子进程自重放（仓库既有 env/metrics 先例）——子进程调 Fatal("fatal-exit-probe")，父进程 `cmd.Run()` 断言 `*exec.ExitError` 且 **ExitCode()==1**（zap Fatal 语义 = 日志后 os.Exit(1)，进程内无法 recover，子进程重放为唯一真实验证形态）。
2. **TestPackageForwarders 拆分**：Fatal 移出"no-panic 转发面"（该面保留 S/Info）。
3. **防假绿**：flip-copy 中 Fatal 翻转为 Info（`zap.S().Info(args...)`）→ TestFatalExitsProcess 判负（"Fatal replay must exit nonzero via os.Exit, got <nil>"，`w5 flip` 记录在案）——退出行为检测力实证；交付面 sha 核对零改动。
4. **lock-copy vet 警告**：按业主裁决维持披露不改（`func (f *fakeContext)` 无涉；logger.go 96B 按值传参 = 原始源码同形）。

## 2. W5 取证链（gin-core context 族 75 函数）

### 2.1 双源结构核对

- **context 结构**：ELF desc 0xfc18a0 直读——**单字段 `ctx *gin.Context` @0x0，size 8**（所有方法经 `c.ctx.<gin method>` 直呼，gin v1.10.0 DEP-013 上游模块提供底层——与 P06 已冻结 gin_core 消费面互证）。
- **Context 接口**：itab 0x1b13918 fun 序 **60 导出方法字典序**逐槽亲读（AbortWithError..UserName）+ fun[60..73] 未导出（abortError/disableTrace/getPayload/init/setClientIP/setDebugVal/setIsInner/setLogger/setTrace + 3 unreachableMethod）。
- **17 数据键全串亲读**：`_body_`/`_trace_`/`_alias_`/`_payload_`/`_graph_payload_`/`_user_id_`/`_user_name_`/`_request_id_`/`_logger_`/`_inner_ip_`/`_debug_val`/`_debug_info`/`_client_ip_`/`_abort_error_`/`_qihoo_user_info_`/`QiHooGUID`(cookie)/`__guid`/`__md`(cookie)。
- **DWARF decl 行**：context.go 268..748 逐函数（init@268/Param@280/ShouldBind*286..311/.../Next@748）+ options.go 63（SetLogger*.Fields.func1 闭包）。
- **消费锚**：已冻结 app 面 117 处 gin_core import（middleware ShouldBindJSON fun[50]/log.NewLogger Logger/GetHeader/intid RequestID 等 itab 槽位坐标逐一在案）。

### 2.2 形态分类（75 函数）

| 类 | 数量 | 代表 |
|---|---|---|
| gin 直呼 | 26 | Get/Set/Cookie/JSON/PureJSON/AbortWithStatus*/FormFile/PostForm/Next/ShouldBind* |
| 数据键存取 | 21 | RequestID/SetRequestID/UserID/UserName/Alias/ClientIP/IsInner/Logger/Trace/Payload 族/abortError |
| 字段直读 | 5 | Request/Method/Host/Path/ResponseWriter |
| 复合 | 21 | init（GetRawData+_body_+NopCloser 双形态+debug_info）/DebugOutput（三重门）/GetQihooUser（0x100 duffcopy）/Mid（cookie→midParse）/URI（RequestURI+QueryUnescape mode 6）等 |
| 闭包（zap 内联展开） | 2 | SetLogger*.Fields.func1（zap.String Type=15+core.With 形态） |

**关键裁定**：
- **HTML code 强制 200**（asm `mov $0xc8,%ebx` 直证——入参 code 无消费）。
- **abortError = error 断言**（assertE2I 形态）：对 AbortWithError 存的 `err.Error()` **string** 取回即 panic——原始真实语义无防御（测试面双路钉扎：string 存 panic/error 存正常取回）。
- **RequestContext**：Get(_trace_)→trace.T 断言 + Get(_logger_)→*zap.Logger 断言后返回 **context.Background()**（backgroundCtx itab 0x1b007b0+zerobase 直返——trace/logger 装配栈字在返回面无消费，**证据边界披露**同波2 ReadFull 口径）。
- **midParse** 三段式：Split(cookie,".") → Atoi(parts[1]) → start=n+2 → `cookie[2:start]` + `cookie[start+15:]` concat → **len==32 过滤**（panic 面 start<2/start>len 不设防——原始语义）。
- **GetQihooUser/Qid**：`_qihoo_user_info_` 键 → *quc/entity.UserInfo 断言（desc 0x10b0240=波3 已交付型）→ 值拷贝/活指针两种返回形态（asm duffcopy/直接解引用逐函数区分）。

### 2.3 接口面裁定（与冻结消费面对齐）

- **ResponseWriter() http.ResponseWriter**（冻结 app/repo 面契约优先——asm 返回值仅透传 gin.Context.Writer，其 gin.ResponseWriter 实现 http.ResponseWriter，接口面取冻结面口径）。
- **DisableTrace/TraceDisabled 增补槽**（itab 无此导出名但冻结 app 面消费——d46765d 批注先例维持）。

## 3. 防假绿实证

1. **HTML code 200→500** 翻转 → TestHTTPMethodFaces FAIL。
2. **midParse 32→30** 翻转 → TestMidParse FAIL。
3. **disableTrace 哨兵 nil→"off"** 翻转 → TestContextStoreKeysRoundTrip FAIL（Trace() 断言面）。
4. **整改①面**：Fatal→Info 翻转 → TestFatalExitsProcess FAIL（§1.3）。
5. 交付面 sha 核对零改动。

## 4. 门禁口径（真实执行，最终字节）

1. **go-lego 模块**（go1.21.5）：`go test ./...` **14 包全 ok**（新增 gin-core）；`go test -race -count=1 ./...` 14 包全 ok；gofmt 空；vet = 仅 logger.go 2 处既有基线 lock-copy（披露维持）。
2. **反假绿**：§3 四翻转。
3. **harness 合成模块消费面**（真实波1-5 + 未交付路由桩 + **adapter 测试面**——fakeCtx/paramStubContext/fakeContext 接口适配 + SetObserver observeCtx 包装 + binding.Validator=nil 纯解码契约，**冻结测试文件零改动**，全部 adapter 仅存于 harness 不回写主仓）：`go build ./...` rc=0；middleware plain 5.592s ok；`-race count=1/2/3/8` = 6.805s/12.586s/18.188s/46.813s 全 ok；internal 51 包 `-race -count=1` **32 ok / 19 no-test / 0 FAIL（首跑即绿）**；middleware scoped vet clean。
4. **§12**：改动面 6 文件 + MOD-040.json 零凭据面命中（context_test.go 首稿 1.2.3.4 测试 IP 触发 CRED_RUN 形态——换 TEST-NET-1 文档保留地址 192.0.2.7 + 测试函数名数字串误报重命名，均如实披露）；go.sum 逐命中校验为校验行内片段后白名单（波4 升格口径维持）。
5. **登记一致性**：VAL-P06-003 PASS（4201 行 0 drift/0 missing/0 dup）+ self-test PASS + 终裸验证器 4201/4201。

## 5. 披露清单（全量）

1. **包名 gincore** 受控命名（目录 gin-core 非合法标识符；消费面锚点=冻结 app 面 117 处 import）。
2. **HTML code 强制 200**（入参 code 无消费，asm 0xc8 直证；行为面钉扎）。
3. **abortError panic 语义**（§2.2；无防御分支——原始保真）。
4. **RequestContext 证据边界**（trace/logger 装配字返回面无消费——不计为已完全确认的原始源码事实；返回 context.Background 受控等价形态）。
5. **ResponseWriter 接口面取冻结面口径**（http.ResponseWriter 非 gin.ResponseWriter——asm 仅透传，两型在调用面等价，如实披露）。
6. **DisableTrace/TraceDisabled 增补槽**（接口含 itab 无的导出名——冻结消费面契约，波3 前替身面先例）。
7. **midParse 窗位拼合推导**（三段式公式经行为面测试钉扎——panic 面不设防为原始语义）。
8. **§12 两处测试面误报整改**（1.2.3.4→192.0.2.7 TEST-NET-1；TestContextStoreRoundTrips2 数字串→重命名）——测试面 only。
9. **harness adapter 面**（fakeCtx/paramStubContext/fakeContext 60+ 槽接口适配 + observeCtx SetObserver 包装 + binding.Validator=nil 纯解码契约 + harnessChain abort 检查）——全部 harness-only，冻结测试文件零字节改动，不回写主仓。
10. **lock-copy vet** 维持披露（业主裁决）。
11. **P07-B49 首次执行快照生成失败**（bump 顺序：0294/0306 在快照后重钉→drift 4）——登记脚本修正 bump 前置于快照后重跑，全程 rc=1→PASS 记录在案（事务回滚保障零残留）。

## 6. 复核焦点（请外审优先复核）

1. **ResponseWriter 接口面**（http.ResponseWriter vs gin.ResponseWriter）：冻结消费面口径优先的裁定——asm 透传语义下两型调用面等价论证是否闭环。
2. **RequestContext 证据边界**：返回 context.Background 的受控等价形态 + trace/logger 装配字无消费——是否满足"不计为已完全确认事实"的登记要求（同波2 ReadFull 先例）。
3. **abortError panic 语义**：string 存值取回 panic（assertE2I 形态）——原始无防御语义保真 vs 防御性修复取舍（业主既有裁决=忠实原始）。
4. **HTML code 覆盖**：入参 code 无消费的 asm 直证 + 行为面钉扎。
5. **midParse 窗位拼合**：三段式公式（Atoi+双切片+32 过滤）与 0xd0d0e0 逐指令对照（genSplit/Atoi/concatstring2/panicSlice 边界逐点）。
6. **Fatal 子进程钉扎**：ExitCode()==1 断言 + 翻转实证是否充分覆盖 zap Fatal 语义。
7. **harness adapter 面**：60+ 槽接口适配 + SetObserver/Validator 契约保真的"冻结测试文件零改动"论证——有无更优形态。

## 7. 登记对账

REG 4197→4201（+ART-P07-0307..0310）；ART-P07-0294 v5（Mapping 143 映射）；ART-P07-0295/0296 v5（go.mod/go.sum gin 树）；ART-P07-0306 v2（整改①）；P02-002 v82→v83（FP 75 行随文件同步）；ART-P06-036 v162→v163（快照重生成 snapshot_gate 全字段校验）；FP 75 行 R00→R06；MT MOD-040 追注（144/261）；BT +P07-B49（75 函数 COMPLETED，dependency P07-B48）；SH +S-20261215-007；CK current_batch=P07-B49；MF 尾注追加。ISSUE-P07-010 保持 OPEN，零生产同步机制新增。

## 8. 整改②外审复审结论（S-20261215-008，646b32bf）

**结论：整改②复审通过；Wave 5 有条件通过，不要求返工整个批次。**

外审逐项确认：

1. **三处类型断言语义缺陷全部修复**（DebugOutput `[][]any` 裸断言 / `_inner_ip_` bool 裸断言 / SetLoggerRequestID+SetLoggerTraceID 裸断言+双路汇合无 nil 早退）——外审明确肯定"不能为防御性安全改写原始二进制 panic 行为"的整改方向，指令保留不回退。
2. **异常分支测试有效**（4 组 panic 面+独立 gin ctx 防池化态污染）——非数量性补测。
3. **Wave 5 逆向质量点肯定**：GetQihooUser 值拷贝与 GetQihooQid 活指针未合并处理；RequestContext 证据不足面未包装成已完全确认的原始源码事实。

外审同时声明的边界（登记时如实保留）：

- **75 函数未经外审方逐函数独立反汇编复核**——不得记为"全部 75 函数已获独立外审确认"；逐函数二进制等价性以原始反汇编证据为最终依据。
- 遗留低/中位项（均已有披露，不阻塞）：panic 测试仅验发生不验类型（可后续补强）；SetLoggerTraceID 缺失键由同族覆盖；ResponseWriter 接口面（http.ResponseWriter，中，已有披露）；DisableTrace/TraceDisabled 冻结消费面兼容扩展（中，已有披露）；RequestContext 装配证据边界（中，已有披露）。

后续处理指令：①保留三处整改不回退；②不重跑 Wave 5；③后续重点复核 ResponseWriter/RequestContext/复合函数的原始汇编证据；④panic 测试类型断言可在后续轮补强，不重开批次。
