# P07-B45 MOD-040 首波交付 外审提审简报（2f4ac9c）

- 提审对象：`main@2f4ac9c`（已推送远端，origin/main 同步；工作树 clean）
- 基线：`4693a99`（P07-B44 守卫还原裁决轮 brief 4933a99 前的最后代码提交 cdf1601，已通过外审）
- 提审日期：2026-12-15
- 会话：S-20261215-003（登记：REG 4187 行 / P02-002 v79 / 036 v159 / MT MOD-040 IN_PROGRESS / BT +P07-B45 / SH·CK·MF 同步 / Source Mapping MOD-040.json 落档）
- 交付面文件（sha256，审查字节对账锚点，ART-P07-0276..0296）：

| 文件 | sha256 |
|---|---|
| reconstruction/go-lego/pkg/errno/errno.go | `7689f2f61e476fc29f58d9ccba9fb05757abd5c7a71e314811cc5b6da92418ec` |
| reconstruction/go-lego/pkg/md5/md5.go | `79782efe33e2e4ea7da73ac5914635a9b0dd2ea858c1db196c371e2485a8da5c` |
| reconstruction/go-lego/pkg/color/string_linux.go | `7993df44389cb9486325c2e0c5a4abf9693b8f7de15fa71836097a3926cb88c6` |
| reconstruction/go-lego/pkg/browser/browser.go | `03884ede6332b6ad451a8db64963fedf1b0903c90f4e257709ff5248dcb45b55` |
| reconstruction/go-lego/pkg/time_parse/time_parse.go | `4451e7ae512458844aef2683c577468b80cfcc27031eac983cd77e7ad9cebd32` |
| reconstruction/go-lego/pkg/env/env.go | `b75d62dbbc3f672ea58951d33eefaac5832f5be8eab0a47a2acb08860e3f15a3` |
| reconstruction/go-lego/pkg/shutdown/shutdown.go | `c56fe49f9ccd43de29f426ee531e6ffc7f630574ece22a3288f83f57e4843bf5` |
| reconstruction/go-lego/ip-tools/ip.go | `d2cbd1f0f10b8d27d0f543143f474e20eb5e2cef64d3bf849d98b42b7b8c90d0` |
| reconstruction/go-lego/prometheus/middlewares/middlewares.go | `642c936880a9fa944b50975fa71c4f9eac5b355c7b9339ade52f4e5d9575d4c9` |

- 本轮零触碰面：已过外审冻结实现面（middleware 等 51 包 app 源码零改动）、issue_tracker（ISSUE-P07-010 保持 OPEN）、analysis/function_reports/ 全部 P06 报告面。唯一新增 Go 工程面 = `reconstruction/go-lego/` 独立重建模块（自带 go.mod，app 侧接线留 P09 沿 DEP-082 边界口径）。

## 0. 模块普查（261 函数全景，MOD-040 放行后首轮）

owner 放行 MOD-040（v.src.corp.qihoo.net/soweb/go-lego v1.12.38，P1_HIGH）后，按 function_master/function_progress/batch_tasks 拉全 261 函数清单：全部 F01_DISCOVERED / R00_NOT_STARTED，复杂度评估面为空（本轮普查即为首个评估口径），代码类别 240 THIRD_PARTY + 21 GENERATED。按子包分布：

| 子包 | 函数数 | 尺寸区间 | 说明 |
|---|---|---|---|
| gin-core | 192 | 32B–6944B | context 族（~90）+ router/mux 族（~40）+ StdContext 族（~35）+ New/tracerProvider 大函数与闭包（~17）+ .eq 10 |
| pkg/trace | 20 | 32B–416B | Trace/Dialog/Append 族 + .eq 5 |
| pkg/logger | 13 | 32B–3648B | NewJSONLogger（3648B）及闭包 + WithFileRotationPConfig + .eq 2 |
| pkg/errno | 8 | 32B–256B | err 六方法 + .eq 2（**本轮交付**） |
| prometheus | 7 | 32B–1504B | Init/QpsCountLog/LatencyLog/MetricsServerStart/GetWrapper + .eq 1 |
| ip-tools | 5 | 128B–416B | IP 解析族（**本轮交付**） |
| pkg/env | 4 | 32B–256B | environment 三方法 + init.0（**本轮交付**） |
| pkg/shutdown | 3 | 160B–256B | Hook 族（**本轮交付**） |
| pkg/color、pkg/browser、pkg/time_parse | 各 2 | 32B–288B | 叶子小函数（**本轮交付**） |
| pkg/md5、quc/entity、prometheus/middlewares | 各 1 | 224B–1056B | Encrypt / .eq.UserInfo / inArray（md5 与 middlewares **本轮交付**） |

**波次方案**（沿 B44 先例：小函数先行、大函数按依赖分波；受控零值前向声明仅限编译面收口并如实标注）：

- **W1（本轮，已交付）**：叶子小函数族 9 包 28 函数（26 业务 + 2 GENERATED .eq）。选波依据：全部为包内零 go-lego 依赖叶（errno 唯一外部依赖 = pkg/errors v0.9.1 DEP-039），与 gin-core/trace/logger/prometheus 无耦合，编译面无前向声明需求（零占位、零墓碑）。
- **W2**：pkg/trace 20（Trace/Dialog/Append 族 + 5 .eq 再生；gin-core context/New 的字段依赖）。
- **W3**：prometheus 7 + quc/entity .eq 1（Init 装配 + QpsCountLog/LatencyLog 打点面；gin-core PrometheusAccessLogger 链依赖）。
- **W4**：pkg/logger 13（NewJSONLogger 3648B 大函数 + 2 .eq 再生；zap/lumberjack 消费面）。
- **W5**：gin-core context 族 ~90（context 结构 + getter/setter/render 族 + newContext/releaseContext；依赖 W2/W4 类型面）。
- **W6**：gin-core router/mux 族 ~40（router 方法 + wrapHandlers 闭包 + mux + midParse）。
- **W7**：gin-core StdContext 族 ~35（context.Context + 日志包装方法族）。
- **W8**：gin-core New/tracerProvider 大函数族（New 5824B / New.func2.1 6944B / tracerProvider 1824B 及闭包；依赖全部前波）。
- **W9**：gin-core 10 GENERATED .eq 收口（再生折叠，沿 w51 先例）。

受控零值前向声明使用规则：仅当某波交付面为满足编译闭包需引用未交付波次的符号时使用，且逐符号标注受控占位（沿 stub 仓库纪律：panic 露桩不伪造行为、不入 R06）。W1 未触发该规则（28 函数零占位交付）。

## 1. 首波取证链（asm-first 三源互证）

### 1.1 取证方法（每函数同一链条）

1. **objdump 全文逐指令亲读**（原始 ELF，--start/--stop-address 按 function_master [entry,end) 区间，46KB 波1汇编全量在案 `/home/bas/tpg-harness/m040w1/asm/`）。
2. **ELF 类型/数据直读**（非 PIE 绝对 VA；structField.name 绝对 VA 解码沿 b44r2 配方）：errno.err desc 0x1043160（四字段名/无 tag/偏移逐项）、ToString 匿名 Marshal 结构 desc 0x1003740（json tag http_code/business_code/message 逐串）、env.environment desc 0xfc0ba0（单字段 value string）；全局串逐字节（browser.commands 六串、QIHOO_IDC 9B、X-Forwarded-For 15B、`#%s` 3B、布局 19B、Asia/Shanghai 13B、平台错误串 44B）；切片数据（trustedProxies=["224.3.6.0","224.33.66.0"]、innerIpCidr 四 CIDR、commands 三键值）。
3. **goresym Types + itab fun 槽位双源**：errno.Error 0xffde80 六方法 / env.Environment 0xfd3be0 三方法；itab fun 序 = 字典序三处互证（0x1b04b78 / 0x1b009a8 fun[0..2]=IsDev,IsPro,Value / 0x1afb4f0 fun[0]=Close,fun[1]=WithSignals）。
4. **DWARF decl 行**：dwarf_function_sources.json 逐函数（WithErr@45 / GetHttpCode@50 / GetBusinessCode@54 / GetMsg@58 / GetErr@62 / ToString@67 / env 27/31/35/41 / ip-tools 22/34/48/64/83 / shutdown 25/33/41 / time_parse 16/36 / color 11/14 / md5 24 / browser 9/15）。

### 1.2 关键裁定（请外审重点复核 1.2.1/1.2.4）

**1.2.1 WithErr = errors.WithStack 内联展开（非显式 else）**：0xba87c0 的 nil 路径显式双零存（e.Err.tab/data = 0）初读像显式 else 分支；但 (a) decl 行距 45→50 只容两行体，(b) github.com/pkg/errors v0.9.1 的 WithStack(nil) 本身返回 nil——两证据合裁定源级为 `e.Err = errors.WithStack(err); return e`，nil 路径双零存 = WithStack 内联体自身的 nil 早退。非 nil 路径 callers(0xa58220) + newobject(withStack desc 0x1021280) + itab 0x1af7780 与 pkg/errors v0.9.1 构造逐段对应。

**1.2.2 md5 Encrypt 手写 hex 循环**：0xdf4940 的双 nibble 查表循环（panicIndex 逐存界检）在 Encrypt 体内联——encoding/hex.Encode 在 go1.21 不可内联（循环体）→ 源级手写循环，查表串 0x10fe098 "0123456789abcdef" 亲读。digest 栈装配常量 0xefcdab8967452301/0x1032547698badcfe = md5.New 内联（Write/Sum 经 *digest 直呼 = 接口 devirt）。

**1.2.3 getTrustedClientIPByXFF 双路返回形态**：0xc3ab40 的信任循环（尾元素 vs trustedProxies，len+memequal，命中 break）与 ParseIP(parts[0]) 无条件执行共存——返回 = (ParseIP(parts[0]), 信任位)：未信任路径 IP 仍按 parts[0] 解析返回、bool=false（四象限行为表见测试）；**无 trim 语义**（带空格尾元素 " 224.3.6.0" ≠ 表项，memequal 直比无 TrimSpace）已入测试负向钉扎。

**1.2.4 inArray 签名序**：0xcf9fe0 若按 (arr, s) 顺序解读寄存器则循环边界与比较对象均不可解释；调用点 0xd145c0（gin-core PrometheusAccessLogger.func7.1）寄存器装载形态（rax/rbx=string、rcx/rdi/rsi=[]string）裁决为 inArray(s string, arr []string) bool。

### 1.3 受控命名披露族（二进制无痕迹，消费面/槽位锚点在案）

| 交付名 | 证据形态 | 锚点 |
|---|---|---|
| 包名 iptools | 目录 ip-tools 非合法标识符；符号仅存路径 | 消费锚 gin-core.New.func2 0xd11320 CALL GetClientIP |
| md5.Md5 别名 | 原始类型小写 md5（pclntab），导出构造面无独立符号 | chat_service.getStreamId 0xdf8ce4 零值局部 LEA（已冻结 app 面消费形态） |
| env.Active/IsTest/IsDev/Value 包级访问器 | 二进制中全量内联无独立符号 | itab fun[2]=Value（openai_model_repo 0xd3403c）/ fun[0]=IsDev（datasets_repo 0xd26262 受控名 IsTest；robot_repo 0xd4398f 受控名 IsDev） |
| env.ActiveOverride/IsTestOverride | harness 桩注入面契约（非二进制面） | 已冻结 app 测试面（so_model/sensitive_word/datasets repo_result_test）依赖 |
| middlewares.InArray 导出包装 | gin-core 跨包直呼小写 inArray = 导出包装全量内联展开形态 | 0xd145c0 CALL 直呼 |

## 2. 2 个 GENERATED .eq 再生折叠（同工具链指令级等同）

沿 w51 收口先例，但工具链对齐原始（go1.21.5 vs 原始 go1.21.5，无跨版本调度噪音）：

| .eq | 原始 | 再生（nm 符号在册） | 语义集 | 比对结论 |
|---|---|---|---|---|
| type:.eq.pkg/errno.err 0xba89e0 | 160B | 0x50fd60（160B） | cmp@0/@8/@0x18 + memequal@0x10 对 + cmp tab@0x20 + ifaceeq@0x28 | **指令级逐条等同**（栈形/spill/跳转形全同，仅地址差） |
| type:.eq.struct{HttpCode;BusinessCode;Message} 0xba8a80 | 128B | 0x50fe00（128B） | cmp@0/@8/@0x18 + memequal@0x10 对 | **指令级逐条等同**；再生符号名与原始 pclntab 符号（含 json tag 字面量）逐字节同形 |

反查链：desc equal 槽→.rodata 等式指针簇（0xeaf618/0xeaf620）→簇槽引用 VA−0x18 = 描述符（0x1043160/0x1003740），kind=0x19/size 双检。测试锚：err 值比较 + map[err] 往返 + 匿名结构 map 键往返（ART-P07-0285）。

## 3. 防假绿双向实证（9 包独立翻转）

harness 副本（flip-copy，预翻转 sha 全量在册 pre_flip_sha.txt）一次施加 9 个独立翻转（跨包无交互），全部 9 包变红（13 个 FAIL 行，`flip_fail_final.log` 在案）：

| 包 | 翻转 | 抓红用例 |
|---|---|---|
| errno | e.Err = errors.New(err.Error())（丢 withStack） | TestWithErrNilAndStack（nil 重置 + StackTrace 能力面） |
| md5 | hex 双 nibble 翻序 | TestEncryptKnownVectors + TestEncryptNonASCII |
| color | FormatInt 基 16→10 | TestRandomColorShape/Range |
| browser | linux 值 xdg-open→open | TestCommandsTable + TestOpenLinuxFoundPath |
| time_parse | In(cst) 摘除 | TestCSTOffsetTZNeutralSubprocess |
| env | IsPro 反转 | TestEnvironmentMethods |
| shutdown | Close 摘除 <-done | TestNewHookCloseOnSignal |
| ip-tools | 信任路解析尾元素 | TestGetTrustedClientIPByXFF + TestGetClientIPComposition |
| middlewares | 只比首元素 | TestInArray |

随后恢复 = 交付字节拷贝（flip_restored_sha.txt = delivered_sha.txt 逐行 diff 零差异），恢复后全量重跑绿。

**测试整形披露**：首轮翻转实测暴露 time_parse 偏移测试在 TZ=Asia/Shanghai 主机上对"摘除 In"不可观测（本机时区恰为 +08，摘除后输出同形）——测试面补 TZ=UTC 子进程中立钉扎（TestCSTOffsetTZNeutralSubprocess）后重翻转验证抓红。该整形只动测试面、不动实现面；首轮 errno 翻转（WithStack 摘除致 import 失效）以 build-fail 形态抓红后换用保编译翻转（errors.New）取得用例级 FAIL，两形态均在案。

## 4. 门禁口径（真实执行，最终字节）

1. **go-lego 模块**（go1.21.5 = 原始工具链，GOFLAGS=-mod=mod，GOCACHE 隔离）：`go test ./...` 9 包全 ok；`go test -race -count=1 ./...` 9 包全 ok（1.0–6.2s）；`gofmt -l` 空；`go vet ./...` 干净。
2. **.eq 再生**：`go test -c` → `go tool nm` 2 符号在册（§2）。
3. **反假绿**：§3。
4. **harness 合成模块消费面**（真实波1包 + 未交付包桩 + replace，harness=/home/bas/tpg-harness/m040w1/harness）：`go build ./...` rc=0；middleware plain 5.573s ok；`-race count=1/2/3/8` = 6.771s/12.557s/18.150s/46.765s 全 ok；internal 51 包 `-race -count=1` **32 ok / 19 no-test / 0 FAIL（r2）**；middleware scoped vet clean、gofmt clean。
5. **§12**：20 新文件 + MOD-040.json + go.mod/go.sum 扫描——go.sum 两命中 = pkg/errors v0.9.1 公共 Go sumdb 校验和串（非凭据面，extra_exclude 白名单披露，理由落 ART-P07-0296 desc）；其余零命中。
6. **登记一致性**：VAL-P06-003 PASS（4187 行 0 drift/0 missing/0 dup）+ p07_register_common self-test PASS + 终裸验证器 4187/4187 全查 PASS。

**如实披露（负载抖动）**：internal 门禁 r1 出现一次 middleware TestW46ImagesPairsTemplate×3 频控 reject 断言 fail（全包并行 -race 高负载下抖动；同字节同用例单独重放 ok，r2 全量重跑 0 FAIL）。W44 波4 已确立的 HB 判定非时序整形未覆盖该用例的窗口断言；不整改已冻结测试面，以 r2 口径落账并披露。

## 5. 披露清单（全量）

1. **受控命名族**（§1.3 五项）——二进制符号无痕迹，消费面锚点在案；后续波次（gin-core 消费 iptools.InArray、env 访问器等）沿同名面接线。
2. **env.IsPro 两形态不可二值定谳**：`!IsDev()` 内联与 `value != "dev"` 直等式同形（0xade3c0），取直等式交付。
3. **IsInnerIP ParseCIDR err 丢弃**（asm 无检查）：ipNet 仅在 cidr 非法时为 nil，innerIpCidr 为包内常量静态安全；nil-receiver Contains 理论 panic 路如实登记（不可达）。
4. **time_parse.go 16→36 行间距**：该区段未编译出独立函数（内联族或纯注释），未决如实登记；两编译函数 decl 行为 DWARF 亲读。
5. **browser.Open 平台错误分支为 GOOS=linux 编译期死分支**（GOOS 常量折叠：键与 %s 实参同串同址 0x10eef3a 互证）；报错串 = github.com/pkg/browser 同文案变体（windows 键值 start，非 cmd /c start）。
6. **color.init = `var _ = RandomColor()` 弃值形态**：调用保留、返回零存储；无独立断言面（间接钉扎=包导入即触发），如实披露。
7. **md5 crypto/md5 导入别名受控**（包内类型名 md5 冲突，别名符号无痕迹）。
8. **ToString Marshal err 丢弃**（asm 无检查；Marshal 失败路径仅返回空串，行为面测试覆盖正常域）。
9. **§12 go.sum 两命中白名单**（§4.5）。
10. **internal r1 抖动披露**（§4 如实披露段）。
11. **复杂度面口径**：function_master complexity_level 原生为空（MOD-040 放行前未评估），本简报以尺寸/依赖分层替代，波次边界随各波开批复核。

## 6. 复核焦点（请外审优先复核）

1. **WithErr 裁决链**（§1.2.1）：WithStack(nil)==nil 内联展开 vs 显式 else 的二值定谳——decl 行距 + pkg/errors v0.9.1 源码双证是否充分。
2. **getTrustedClientIPByXFF 语义表**（§1.2.3）：未信任路径返回非 nil IP + bool=false 的双路形态——与 0xc3ab40 返回寄存器四象限逐一对照。
3. **受控命名族边界**（§1.3）：五项交付名是否全部属于"二进制无痕迹、消费面锚点在案"口径；有无应转正的命名。
4. **.eq 再生口径升级**：同工具链指令级等同 vs w51 语义集——再生锚测试（map[err] / 值比较）是否足以作为触发面证据（原始触发点为 int32 typeOff 引用，绝对地址扫描不可见，如实未深挖）。
5. **反假绿批量形态**：9 包单批翻转 vs B44 逐翻转先例的等价性（跨包无交互论证）。
6. **r1 抖动披露充分性**：是否要求补第三轮全量跑或整改 W46 用例整形。
7. **独立模块面**：reconstruction/go-lego 独立 go.mod（app 侧接线留 P09）是否符合 DEP-082 边界口径预期。

## 7. 登记对账

REG 4166→4187（+ART-P07-0276..0296）；P02-002 v78→v79（FP 28 行随文件同步）；ART-P06-036 v158→v159（快照重生成，snapshot_gate 全字段校验）；FP 28 行 R00→R06（26 业务 + 2 GENERATED）+ 逐函数证据注记；MT MOD-040 NOT_STARTED→IN_PROGRESS（判定注记含全景与九波方案）；BT +P07-B45（28 函数，COMPLETED）；SH +S-20261215-003；CK current_module=MOD-040/current_batch=P07-B45；MF 尾注追加。ISSUE-P07-010 保持 OPEN，零生产同步机制新增。
