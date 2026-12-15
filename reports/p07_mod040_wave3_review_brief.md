# P07-B47 MOD-040 波3 交付 + W2 核验整改 外审提审简报（151665c）

- 提审对象：`main@151665c`（已推送远端，origin/main 同步）
- 基线：`a6e7571`（P07-B46 波2 brief 提审面，外审已通过）
- 提审日期：2026-12-15
- 会话：S-20261215-005（登记：REG 4195 行 / P02-002 v81 / 036 v161 / MT MOD-040 IN_PROGRESS / BT +P07-B47 / SH·CK·MF 同步）
- 本轮交付面文件（sha256，审查字节对账锚点）：

| 文件 | sha256 | 登记行 |
|---|---|---|
| reconstruction/go-lego/prometheus/prometheus.go | `a161bc7edc9565fb971ec3b878bb9d74cf67ee0ec1d6351efccd4b6e081c24ab` | ART-P07-0301（新） |
| reconstruction/go-lego/prometheus/prometheus_test.go | `923ebe6f6309b6a968a0c08f7985734076dcfd62b9398049641b1a88942caaa7` | ART-P07-0302（新） |
| reconstruction/go-lego/quc/entity/entity.go | `f719ceaa0cce27c567b7369c885f822b9d935fbdd968b35a840c293c36520e2d` | ART-P07-0303（新） |
| reconstruction/go-lego/quc/entity/entity_test.go | `dd38296b57b4c6276a46f887120e3fd3fba1f5765c32850aced613c79104d402` | ART-P07-0304（新） |
| reconstruction/go-lego/pkg/trace/trace_test.go | `83d939246131070204084bd1644c1753872e3303d337b15a35e21c91c522089c` | ART-P07-0299 v2（整改②③） |
| reconstruction/go-lego/go.mod | `75c2f810737b3f6f14325855a6f74ada2ac0b1ed3ae4758cdd59e129c625dc0a` | ART-P07-0295 v3 |
| reconstruction/go-lego/go.sum | `ede536ebbd554bc49b395d974c91c3b6013f8a682e55c82cf6006dcfa927c3ed` | ART-P07-0296 v3 |
| analysis/reconstruction/source_mapping/MOD-040.json | `22e8f7964de88b7e833cc2b7cd566e5dc2f067cce12e9a927e4d794508392805` | ART-P07-0294 v3 |

- 本轮零触碰面：已过外审全部实现面（app 源码零改动；go-lego 波1/波2 源文件零改动——整改只动测试面与登记面）、issue_tracker（ISSUE-P07-010 保持 OPEN）、P06 报告面。

## 1. W2 外审两点核验整改（业主裁决项）+ 序列化建议

**整改①（证据边界标注）**：New 的 io.ReadFull/io.ReadAtLeast(min=len) 机器码不可分（0xa5cb60 寄存器级联 edi→rsi→r8 与常量 10 级联产生同机器码）——按裁决在登记/报告面标注证据边界：
- FP FUNC-0xa5cb60 注记追加（append-only）：**"该形态判定不计为已完全确认的原始源码事实；交付取 ReadFull 为受控等价形态，行为面由测试钉扎"**；
- Mapping 面 MOD-040.json 0xa5cb60 注记同步；
- 交付面 trace.go 源注记（波2 落档的"不可定谳取 ReadFull 披露"）零改动——两面向前一致。

**整改②（随机性断言删除）**：TestNewGeneratedIDShape 删除 "两次连续生成 ID 不相同" 断言（随机性测试不宜依赖碰撞不可达性）；保留 20 位小写十六进制形状钉扎（idRe）。

**外审建议③（序列化验证）**：新增 TestTraceWholeSerialization——全字段装配 Trace（含九切片/嵌套 Request/Response/Dialog/Debug/SQL/Redis/Grpc/omitempty 面）→ json.Marshal **逐字节钉扎**（含 nil 切片出 null、err_code omitempty 出键的端到端形状）。

## 2. W3 取证链（prometheus 7 + quc/entity .eq 1）

### 2.1 双源结构核对

| 类型 | desc | 尺寸 | 字段面（ELF 亲读） |
|---|---|---|---|
| QPSRecord | 0x1056760 | 0x40 | Times float64@0 + Api@8 + Module@0x18 + Method@0x28 + Code int@0x38（**无 json tag** 逐槽 None 亲读；与已冻结 app 面 64B 注记互证） |
| prom | 0x1056840 | 0x48 | Appname@0 + Idc@0x10 + WatchPath []string@0x20 + counter@0x38 + histogram@0x40（counter/histogram desc name 亲读 = *prometheus.CounterVec / *prometheus.HistogramVec） |
| UserInfo | 0x10b0240 | 0x100 | 十七字段自然序（十五串 + UnsafeLogin int@0xc0 + Keepalive int@0xd8），17 个 json tag 逐串亲读（camelCase：userName/nickName/unSafeLogin/keepAlive 等），与 goresym Types 0x10b0240 双源**零偏差** |

LatencyRecord 载荷 = 0xcf9c60 寄存器布局裁决（Time time.Duration→rbx + Api/Module/Method 三串）——与已冻结 B42 app 面同形。

### 2.2 逐函数 asm 裁定

| 函数 | VA | 形态 |
|---|---|---|
| Init | 0xcf9160 | **void**（gin-core 调用点 0xd10998 不消费 rax）；appname/idc TrimSpace 空判 → panic（三串 38/34/46B 亲读：AppName/Idc/HistogramBucket）；buckets len==0 → panic；V2.NewCounterVec（module_responses + help "used to calculate qps, failure ratio" + 六标签 [app,module,api,method,code,idc] 逐串亲读）+ V2.NewHistogramVec（response_duration_milliseconds + "HTTP latency distributions" + buckets + 五标签 [app,module,api,method,idc]）；DefaultRegisterer.MustRegister **两次独立调用**（两 itab 包装 + 两次 fun[0] 变参间接调用）；prom 装配 **Appname/Idc 落原始未 Trim 值**（Trim 仅校验不回写，asm 直证）落 Wrapper 全局 0x22623b0 |
| MetricsServerStart | 0xcf9740 | (metricsPath string, metricsPort int)：go func 闭包（ctx 三捕获）→ DefaultServeMux.Handle(path, promhttp.Handler())（http.Handle 内联形态）→ `&http.Server{Addr: Sprintf(":%d",port)}.ListenAndServe()`（**返回无检查**）→ Fprintf(os.Stdout, "Prometheus start with path '/metrics' and port on %d\n" 53B 亲读，port) **无条件执行**；gin-core 调用点默认链（len→10、ptr→0x10f7d22、port→0x46a1=18081）属 gin-core 波次 |
| GetWrapper | 0xcf9920 | 全局单寄存器直读 |
| QpsCountLog | 0xcf9940 | **QPSRecord 单值实参寄存器展开**（Times→xmm0/Api→rbx,rcx/Module→rdi,rsi/Method→r8,r9/Code→r10）：api TrimSpace 空判**先于一切**（errors.New("QPSRecord.Api Can't Be Empty") 28B 亲读 = fundamental+callers 形态）→ times<=0 默认 1（0x3ff0000000000000）→ module 空 "self"/method 空 "GET" → code==0→200 → FormatInt 基 10 → GetMetricWithLabelValues(Appname,module,api,method,codeStr,Idc) **六标签位序=计数标签名序** → metric 获取错误 → **gopanic(err)**（iface→eface itab._type 形态，非 error 返回）→ Counter fun[0]=Add（字典序首槽）落值 → 成功恒 (1, nil) |
| LatencyLog | 0xcf9c60 | Time<=0 先于一切（"LatencyRecord.Time Must Greater Than 0" 38B）→ module/method 默认同上 → **api 不 Trim 不默认**（asm 无此段——与 QpsCountLog 不对称，逐函数如实区分）→ 五标签 → 错误 gopanic → Observer fun[0]=Observe（**单方法接口**，上游 v1.18.0 observer.go 亲读）落 **float64(Time/1e6)**（魔法数 0x431bde82d7b634db+sar 0x12 = 有符号除 1e6 毫秒——与指标名 _milliseconds 互证）→ 成功恒 (1, nil) |

**prometheus.v2 构造器裁决**：pclntab 符号 `client_golang/prometheus.v2.NewCounterVec` = 上游 client_golang v1.18.0 **原生 V2 值接收者方法**（`func (v2) NewCounterVec(opts CounterVecOpts)`，pkg.Type.Method 符号形态；desc.go/labels.go 亲读 = V2 变量 + UnconstrainedLabels）——**非 vendor 定制包**，DEP-040 v1.18.0 上游模块直接提供（go mod download + sumdb 校验）。

### 2.3 消费面（调用边）

- Init/MetricsServerStart ← gin-core.New（0xd10993/0xd109d3）；GetWrapper ← gin-core func7.1（0xd14547/0xd145a0/0xd145cd/0xd14697）。
- QpsCountLog/LatencyLog ← log.Error（0xd1bfc9）、httplib_filter（0xd1d991/0xd1db2d）、freq_limit/middleware 族（0xe6e991 等）——全部**直接 CALL 边**；已冻结 app 面的 void 消费与真实 (int, error) 签名兼容。

### 2.4 2 个 GENERATED .eq 再生折叠（同工具链指令级等同）

| .eq | 原始 | 再生 | 条数（到 retq） |
|---|---|---|---|
| eq.QPSRecord 0xcf9f00 | 224B | 0x865720（224B） | 52 |
| eq.UserInfo 0xadf760 | 1056B | 0x50bac0（1056B） | 206 |

比对口径同波2（符号标签/立即数/跳转目标归一化后指令序列逐条等同）。测试锚：QPSRecord 值相等+逐字段扰动+map 往返；UserInfo 17 字段逐项扰动+map 往返。

## 3. 防假绿实证（W3 双翻转 + 整改面）

1. **QpsCountLog 摘 times<=0 默认** → TestQpsCountLogBehavior FAIL（testutil 读回 0≠1）。
2. **Init 摘 buckets 空判** → TestInitValidationPanics FAIL（期望 panic 未 panic）。
3. 交付面 sha 核对零改动（flip 副本独立）。
4. 整改②③为测试面增删：序列化钉扎的抓红能力由既有 tag-face 翻转先例覆盖（json 键序逐字节即 tag 面）；随机性断言删除为**放宽**（消除 flake 源），无新增假绿面。

## 4. 门禁口径（真实执行，最终字节）

1. **go-lego 模块**（go1.21.5）：`go test ./...` **12 包全 ok**（新增 prometheus/quc/entity）；`go test -race -count=1 ./...` 12 包全 ok；gofmt 空；`go vet ./...` 干净。
2. **.eq 再生**：nm 2 符号在册 + 指令级等同（§2.4）。
3. **反假绿**：§3。
4. **harness 合成模块消费面**（真实波1-3 包 + 未交付桩 gin-core/logger + replace + **Init-first 种子**）：`go build ./...` rc=0；middleware plain 5.596s ok；`-race count=1/2/3/8` = 6.833s/12.606s/18.169s/46.827s 全 ok；internal 51 包 `-race -count=1` **32 ok / 19 no-test / 0 FAIL（首跑即绿）**；middleware scoped vet clean。
5. **§12**：改动面 7 文件 + MOD-040.json 零凭据面命中；go.sum 19 命中 = pkg/errors/client_golang 树（perks/xxhash/common/model/procfs/protobuf_extensions）Go sumdb 公共校验和串（extra_exclude 白名单，理由同波1/2，落 ART-P07-0296 v3 desc）。
6. **登记一致性**：VAL-P06-003 PASS（4195 行 0 drift/0 missing/0 dup）+ self-test PASS + 终裸验证器 4195/4191→4195 全查 PASS。

## 5. 披露清单（全量）

1. **Init void + 三路 panic**（AppName/Idc/HistogramBucket 精确串）——错误面为 panic 非 error 返回（asm 直证）；Appname/Idc **落原始未 Trim 值**（Trim 仅校验）。
2. **QpsCountLog/LatencyLog metric 获取错误 → gopanic(err)** 非 error 返回（iface→eface 形态直证）；可观测 error 仅校验链（api 空/Time≤0）——已冻结 app 面（httplib_filter/log.go）的 err 分支消费与新签名兼容。
3. **Wrapper 原始无包级 init**（0x22623b0 初始 nil）：nil Wrapper + 校验通过 → 解引用 panic（真实语义，无防御分支）；nil Wrapper + 空参 → 校验错误先返回（校验先于解引用的次序直证）——测试面 TestNilWrapperSemantics 双路钉扎。**harness 合成模块以 Init-first 种子模拟生产启动序**（原始二进制 gin-core.New 启动期即 Init；冻结测试面按该序假设写成——"Wrapper 桩 nil 安全"先例的行为等价替代），种子 harness-only 不回写主仓、不属交付集（交付面字节零改动）。
4. **LatencyLog api 不 Trim 不默认**（与 QpsCountLog 不对称）；Observe 单位=毫秒（Time/1e6 魔法数 + 指标名 _milliseconds 互证）——与已冻结 cache 面 CostSeconds=秒（1e9）不同源不同单位，逐面如实区分。
5. **prometheus.v2 = 上游原生 V2 API**（值接收者方法符号形态裁决，非 vendor 定制包）；CounterVecOpts/HistogramVecOpts 上游结构对应原始 opts 域 duffzero 布局；UnconstrainedLabels = 上游原生。
6. **MetricsServerStart ListenAndServe 返回无检查** + Fprintf 无条件执行（53B 串含字面 '/metrics' 措辞——与动态 path 无关，原始文案如此）；gin-core 默认链（10/0x10f7d22/18081）属 gin-core 波次。
7. **测试面 DefaultRegisterer 编排**：MustRegister 重名 panic 为原始语义（生产单次启动）；测试进程多 Init 重放经上游可赋值 DefaultRegisterer 变量换新注册域（上游设计面，非交付面改动）；metrics 集成测试置于文件首位独占默认注册域。
8. **MetricsServerStart 集成测试**：net.Listen(:0) 预取空闲端口后释放复用（微秒级竞窗，测试内自建自连零外部副作用）；CounterVec/HistogramVec 无子序列不出现在 /metrics——probe 打点后断言。
9. **eq.UserInfo/eq.QPSRecord 原始触发点未深挖**（typeOff 不可见，再生锚测试面代偿——波1/2 同披露）。
10. **整改①证据边界**：ReadFull/ReadAtLeast 形态判定不计为已完全确认的原始源码事实（FP 0xa5cb60 + Mapping 同步）。
11. **quc/entity 包面=类型面**：261 清单唯一成员为 .eq（无编译函数）；UserInfo 类型声明文件无 DWARF 函数证据（entity.go 受控布局）。

## 6. 复核焦点（请外审优先复核）

1. **Init void 裁决**：gin-core 调用点不消费 rax——是否足以排除返回值签名。
2. **QpsCountLog/LatencyLog 的 panic(err) 形态**：metric 获取错误 gopanic 而非 error 返回——与已冻结 app 面 err 分支消费的兼容性论证（error 仅来自校验链）是否成立。
3. **nil-Wrapper 真实语义 + harness Init-first 种子**：种子作为冻结测试面"桩 nil 安全"先例的行为等价替代是否被认可（harness-only、交付面零改动）。
4. **Observe 毫秒单位**：除 1e6 魔法数 + 指标名互证是否充分（与 cache 面秒单位的差异为原始本然）。
5. **prometheus.v2 = 上游原生 V2 方法**裁决：pclntab 符号形态（pkg.Type.Method）+ 上游 desc.go/labels.go 亲读链是否闭环。
6. **整改①口径**："不计为已完全确认的原始源码事实"的登记面表述是否满足裁决要求。
7. **LatencyRecord 载荷命名**：寄存器布局裁决 + B42 冻结面同形——无独立类型 desc 名证据（goresym Types 无 LatencyRecord 条目），受控命名沿用已冻结 app 面——是否需转正。

## 7. 登记对账

REG 4191→4195（+ART-P07-0301..0304）；ART-P07-0294 v3（Mapping 56 映射+整改①注记）；ART-P07-0295/0296 v3（go.mod/go.sum client_golang 树）；ART-P07-0299 v2（整改②③）；P02-002 v80→v81（FP 8 行+1 证据边界注记随文件同步）；ART-P06-036 v160→v161（快照重生成 snapshot_gate 全字段校验）；FP 8 行 R00→R06；MT MOD-040 追注（56/261）；BT +P07-B47（8 函数 COMPLETED，dependency P07-B46）；SH +S-20261215-005；CK current_batch=P07-B47；MF 尾注追加。ISSUE-P07-010 保持 OPEN，零生产同步机制新增。
