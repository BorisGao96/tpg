# P10 前置:凭据类处置方案(规划轮文档)

锚点 2026-12-19。任务性质:Orca 规划轮,只读分析+本文档唯一交付物;零生产面(reconstruction/ 零触碰)、零登记面(tracking/、registry、快照零触碰)、验证链零触发。依据材料:仓库根 AGENTS.md 现行文本与重构前 §12 原文(git 9445070~1:279-291)、issue_tracker.csv 中 ISSUE-P06-056/060/061 三行全文、对应函数报告(analysis/function_reports/FUNC-0x*/)、reconstruction/ 逐处实查(坐标见正文)。

## 0. 结论速览

1. 三 issue 合计 **17 个静态凭据站点、17 个 Go 常量、22 个消费点**(moonshot 一串五消费点共享,详 §1)。重建面现状全部为**等长脱敏占位常量**(长度与真值逐一相符,程序化核验 17/17 match,§1 表),值不复现,§12 合规。
2. 凭据值是**数据不是行为**:重建目标(行为包络=头字段在场/长度/前缀形/签名算法形态/比对路由分支/错误路径)在现形态下已全部保留并有测试钉扎。现形态**不违背**行为重建目标,无需为保真理由改回真实值(值也不允许回)。
3. 上游可达性分四类(§1 末列):**A** 公网活凭据(moonshot 五方法,唯一真实可达外呼面)、**B** 内网端点(6 处)、**C** 原程序编译形态即必败(空/相对 URL 三处,错误路径即行为本体)、**D** 非外发(入站路由比对键四处)。此分类是处置矩阵的主轴。
4. 推荐组合(§4):**静态面维持不动 + P10 默认桩替身(选项 b,零生产改动,测试面已有同款拦截缝实证)+ C/D 类以错误路径复现与单测覆盖(覆盖损失≈0)+ a(配置注入)与 c(真连)仅作业主可选分支**。moonshot 密钥轮换是业主侧独立义务,与 P10 解耦,建议立即执行。
5. 登记面门禁句存在两种读法(§2.4),是否把「桩替身验证」视为满足 ISSUE-P06-056 行「P10 动态验证前必须先完成处置」的前置条件,列为业主决策点 D1,本文不代裁。

## 1. 全量清单(坐标 × 上游 × 重建当前形态,逐处实查)

三 issue 合计口径:ISSUE-P06-056=1 处(五消费点共享);ISSUE-P06-060=五处+moonshot 同串(⑥);ISSUE-P06-061=六组 11 处。去重后 17 个静态站点,全部位于 `app/internal/web/repository/api_repo/` 九个仓库层包(MOD-014/017/020/022/025/026/027/028/031),全部定义于各包 `repo_result.go`。

**重建当前形态**:每处为一个**等长脱敏常量**,命名形如 REDACTED 前缀+坐标编码+下划线补齐(常量名在表中列出),带 §12 注记(真实长度/VA/脱敏声明)。长度核验:本文写作时以脚本逐常量程序化比对「占位串字符数==登记真实字节数」,17/17 全等(含 moonshot 58、vector 470、robot 62、五枚 53B fk 各 53 等)。**无一处为空串、无一处为真实值、无一处长度失真**。

| # | issue | 包(MOD) | 函数 | 常量(定义点) | 真值形态(长度) | 消费点 | 上游端点(来源) | 类 |
|---|---|---|---|---|---|---|---|---|
| 1 | 056/060⑥ | openai_model_repo(MOD-022) | UploadFile/ListFiles/RetrieveFile/DeleteFile/RetrieveFileContent(FUNC-0xd3c860/0xd3d960/0xd3e520/0xd3f120/0xd3fd20) | moonshotAuthorization(openai_model_repo/repo_result.go:1120) | Bearer+键形 58B @0x112fa40 | Header.Add ×5 @:1090/:1144/:1185/:1227/:1270 | https://api.moonshot.cn/v1/files 及派生路径 @:1085(32B @0x11148a5 ELF 直读;:278-279 注记「公网端点非内网地址」) | A |
| 2 | 060① | adm_manage_api_repo(MOD-014) | PreReportUse/ReportUse(FUNC-0xd1f820/0xd203e0) | admManageAPIToken(adm_manage_api_repo/repo_result.go:101) | token 28B @0x110e803 | "token" 头 @:338/:384 | config.GetCnf().AdminApi(偏移 496),缺省 http://127.0.0.1:8448(getDomain @:191-197)——**配置驱动** | B |
| 3 | 060② | datasets_repo(MOD-017) | Search/BatchInsert(FUNC-0xd26100/0xd27080) | datasetsModerationToken(datasets_repo/repo_result.go:84) | token 32B @0x1114145 | datasetsBearerToken scene=moderation @:124 | http://moderation.rag.qihoo.net(datasetsHost @:133-141 字面量) | B |
| 4 | 060③ | datasets_repo(MOD-017) | 同上两函数测试分支 | datasetsIntentRagModerationToken(@:88) | token 32B @0x1114165 | @:126(scene=intent_rag_moderation) | 同上 | B |
| 5 | 060④ | search_result_repo(MOD-027) | GetResult(FUNC-0xd448c0) | searchAccessKey(search_result_repo/repo_result.go:78) | ak 20B @0x1103de0 | generateAuthorizationHeader 实参 @:156 | getDomain 恒空串 @:102-106(XOR/XOR/RET 三指令 asm 直证)→URL 为相对路径 @:140→原程序该请求必败(错误出口 errno 10121/10122 @:163/:170) | C |
| 6 | 060⑤ | search_result_repo(MOD-027) | 同上 | searchSecretKey(@:81) | sk 40B,HMAC-SHA256 request-line 签名钥 @0x111fe07 | 同一调用 @:156(仅参与签名串构造,不出网) | 同上 | C |
| 7 | 061① | sensitive_word_repo(MOD-028) | Check/InterventionAnswer 族(FUNC-0xd47ac0 等) | checkKeyVal(sensitive_word_repo/repo_result.go:153) | fk 53B @0x112c303 | "key-val" 头 @:348/:625(内部产品流程与外部 SO 流程各一) | 敏感词上游(getSoSensitiveDomain @:305-321 四内网 IP 字面量,缺省 shbt;getUniSensitiveDomain @:285-300 配置驱动+IsPrivateBool 门) | B |
| 8-11 | 061① | sensitive_word_repo(MOD-028) | GetResult(FUNC-0xd4cb40) | legacyAPIKey1..4(@:158-161) | fk 53B ×4 @0x112c338/0x112c36d/0x112c3a2/0x112c3d7 | 入站比对 @:657-661:intid.ApiKeyString(c) 命中任一→r.Check(内部产品流程),否则 getApiResult(外部 SO 流程)——**入站路由键,零外呼** | 无(内存字符串比较) | D |
| 12-13 | 061② | sensitive_word_repo(MOD-028) | GetAiCloudImageResult(FUNC-0xd4dd20) | aiCloudAK/aiCloudSK(@:167-168) | ak/sk 各 32B hex 形 @0x1114905/0x1114925 | getAuthHeader 实参 @:780(签名链 @:823 起;HMAC-SHA1 @:863) | getUniSensitiveDomain(同上,配置驱动) | B |
| 14 | 061③ | push_to_pingce_repo(MOD-025) | PushToPingCe(FUNC-0xd42660) | pingceOpenapiToken(push_to_pingce_repo/repo_result.go:66) | apikey_形 17B @0x11001d1 | "PingceOpenapiToken" 头 @:116 | getDomain(c) 恒空串 @:71-74→相对路径 @:95→原程序必败;且头注 :53「四路径 err 恒 nil/码恒 0(asm 逐出口直证)」 | C |
| 15 | 061④ | vector_model_repo(MOD-031) | GetResult(FUNC-0xd56780) | vectorAuthorization(vector_model_repo/repo_result.go:76) | Bearer eyJ 三段式 JWT 470B @0x113f51f | Authorization 头 @:163 | beta.llm.qihoo.net 三常量 @:83-85(R5V P2-4 勘误先例:端点类非凭据全值直读) | B |
| 16 | 061⑤ | llm_model_repo(MOD-020) | GetResult(FUNC-0xd2b9c0) | staticServiceToken(llm_model_repo/repo_result.go:62) | fk形 Bearer 53B @0x112bfe8 | token 分支 @:84-87(useUserToken 真值走用户键,假值走本常量)+"Bearer "+token 组装 | NewBeegoRequestWithCtx(ctx, "", "POST") 空 URL asm 直证 @:91→原程序必败(错误码 10144) | C |
| 17 | 061⑥ | robot_repo(MOD-026) | SendMessage(FUNC-0xd438a0) | robotAuthorization(robot_repo/repo_result.go:63) | Base64形 62B @0x1131d71 | Authorization 头 @:106 | http://robot.so.qihoo.net/360home/send_to_group/?from=chatso 字面量 @:88 | B |

**与登记行的一处澄清(重建证据细化,非登记缺陷)**:ISSUE-P06-061 行①把五枚 53B 全部归入「GetResult 遗留 key 路由」;重建面实查(注释与消费点)表明 @0x112c303(checkKeyVal)实为 Check/getApiResult 的外发 "key-val" 头凭据(:348/:625),入站路由比对仅用其余四枚(:657-661)。即 061① 组实为「1 外发 + 4 入站路由键」。本澄清只落本文档,不改登记行;若外审认可,可随后续实质轮随轮注记。

**既有暴露面(既有条件,非本文新增)**:真实值仅存在于 P01 strings_census 冻结件(ART-P01-008)与 git 历史(060 行 B19-R1 注记在案:撰写面+新导出件已脱敏清零,剩余暴露面=上述两处);处置以轮换为准,仓库侧无进一步操作项。

## 2. 约束梳理

### 2.1 AGENTS §12 凭据纪律(现行有效文本)

规范重构(9445070)后 §12 专节编号消失,纪律以三处形态存续:

- 重构前原文(git 9445070~1:291):「动态验证必须隔离,使用模拟服务、合成数据和最小权限;不得连生产服务、生产数据库、用户真实凭据或未经授权内部资源。不得在提交、报告、日志或测试夹具中暴露 API Key、Token、密码、私钥、Cookie 或其他凭据。」
- 现行 AGENTS.md:147:P10=「隔离动态验证,使用模拟服务、合成数据进行验证」;:150:「P10 必须在静态分析达到预先定义的安全条件后执行」。
- README.md:28-30 安全提醒段:即使私有仓库也不得提交真实凭据。

登记面门禁句(三 issue proposed_solution 同录,056 行标注「B18/S-20261130-010 同录,外审明令」):「凭据轮换+配置化迁移完成处置前,不得进行涉及真实上游的动态验证」;056 行另有「P10 动态验证前必须先完成处置,且动态验证全程隔离禁真实外呼」。

### 2.2 asm 保真 vs 凭据处置的冲突分析:硬编码凭据是「行为」还是「数据」

**asm 事实**:17 处均为编译期静态字面量(rodata 存储,消费点 LEA+立即数长度装配),这是代码形态;但字面量的**字节内容**是凭据值,属数据面。

**行为面**(行为重建的目标对象,全部已按 asm 重建且有测试钉扎):请求构造行为(头字段在场、Canonical 形态、追加/覆写形)、签名算法形态(search_result 的 request-line HMAC-SHA256 @search_result_repo/repo_result.go:113 区;sensitive_word 的 HMAC-SHA1 @:863)、比对路由分支(sensitive_word GetResult :657-661)、multipart 往返(openai UploadFile)、错误路径(errno 10802-10804/10121/10122/10144 等)。现形态(等长脱敏常量)下,上述行为包络逐项保留——长度可观测且被测试钉扎(如 openai_model_repo/repo_result_test.go:1187-1188 断言 len==58)、头形与算法与 asm 一致。

**值面**:凭据字节的可观察影响只有「上游对该请求的接受性」,而接受性(a)不属于本程序的行为,(b)随上游轮换而改变——轮换后原二进制同样会因旧值失效而被拒,这本身就证明该值不构成稳定的行为锚点。把真实值回填既不增加行为等价性,又直接违反 §12 红线。

**结论**:等长脱敏常量形态 = 行为包络全保留 + 值面安全替换,**不违背行为重建目标**。此口径已有三条登记先例支撑:R5V P2-4(端点类全值直读/凭据类脱敏的界线裁定,vector_model_repo/repo_result.go:78-85 注记)、B19-R1(撰写面脱敏)、R4W/S-20261208-004(重建面等长脱敏落码 moonshotAuthorization)。

**关于「P07 按配置化形态恢复」的既定口径与现状的差距**:三 issue 行均写「P07 重建按配置化形态恢复并在 source_mapping 留 ISSUE 引用」;P07 实际交付形态是等长脱敏常量(R4W 注记将「轮换+配置迁移」列为待处置项而非已交付项)。即:**配置化迁移是登记面既定的处置方向但尚未实施**,现状是中间态。本方案把它作为选项 a(§3)交业主拍板实施范围与时点,而非默认义务——因为(a)其验证收益只在真连场景成立(§3 选项 a 说明),(b)实施需动 9 个已交付 R06 包,成本与收益须业主权衡。

### 2.3 「视同已泄露」的含义与上游侧义务

- **含义**:凭据随发布二进制分发,持有二进制者即可提取,仓库侧脱敏不能追溯消除已泄露事实;故登记语义为「视同已泄露」(056 行原文),失效该凭据的唯一根本手段是在**签发方侧**使其失效。
- **上游侧义务(轮换建议归业主,工程侧无操作)**:
  - moonshot key(公网、活凭据):建议业主在签发平台立即作废/重建。轮换后旧值失效,发布物内嵌值、census 冻结件、git 历史三处既有暴露面的泄露风险即归零,无需改仓。
  - 内网键(adm/datasets/search_result/sensitive_word/pingce/vector/llm/robot 各处):内网边界+服务端可主动失效;是否轮换属业主/服务属主裁量。轮换与否对 P10 无影响(桩替身不消费真实值)。
  - sensitive_word 四枚入站路由键(:158-161):轮换=向内部调用方重发新键,影响面在调用方,业主自裁。
- **工程侧义务已尽**:值不进仓(新文本全程),既有条件两处披露在案,新文本交付面按 §12 扫描纪律执行(本文档亦经预扫,见文末)。

### 2.4 门禁句的两种读法(D1 决策点)

- 读法一(专项禁令): operative 禁令是「……完成处置前,不得进行**涉及真实上游**的动态验证」——即禁令对象是真实外呼;桩替身/合成数据验证(模拟服务)本就是 §12 与 AGENTS.md:147 的规定动作,不在禁令射程内。「处置」在桩替身语境下已由「值不进仓+隔离纪律维持」满足。
- 读法二(硬前置): 056 行前句「P10 动态验证前必须先完成处置」按字面把「轮换+配置化迁移」整体作为 P10 启动前置,则 D4(配置化迁移)须在 P10 前实施至少一轮。
- 本文无法代裁,两读法差异列业主决策点 D1。提示:读法二下的「配置化迁移」若全量实施(9 包),整改与验证链成本显著;若仅 moonshot 局部(1 文件),成本很小。

## 3. 处置选项矩阵

四个选项逐项定义,再按 §1 的 A/B/C/D 分类给适用性结论。

### 选项 a)重建代码改为配置/环境注入

- **形态**:常量改包级变量+provider(init 或惰性读进程级环境变量,空/未设时回落现等长占位串;失败行为=恒回落、无 panic、无日志副作用)。环境变量命名建议 TPG_CRED_ 系列(与既有进程级注入先例 QIHOO_IDC 同形,go-lego/pkg/env/env.go:41 亲读 os.Getenv)。
- **改动面**:最小=a-局部,仅 openai_model_repo/repo_result.go 1 文件 1 常量;全量=9 包 9 个 repo_result.go(§1 表定义点行号),测试文件名单保留(编译不变),env 卫生断言可选。
- **对 asm 保真的影响**:消费点字节形态偏离(静态字面量装配→全局读取),行为包络不变;需登记注记+source_mapping ISSUE 引用(既定口径,§5 给样板)。
- **验证覆盖**:注入值可被桩端断言(校验请求带的是注入值);真连场景唯一可行通道。
- **风险**:已交付包整改轮成本(登记面 bump+验证链复跑);现有 len 断言(:1187)在 env 干净态不受影响,env 注入态需适配;env 误注入到生产运行的操作纪律。
- **上游配合**:仅真连场景需要(轮换+安全通道供给);桩场景不需要。
- **收益边界**:桩替身场景下收益≈0——桩端永远无法校验「真实值」(真实值不进仓不进盘),只能校验形态,而形态常量已可校验。**注入的真实收益只在选项 c(真连)中兑现**;因此 a 与 c 绑定,单独选 a(不真连)没有验证增益,只有流程合规增益(读法二下满足「配置化迁移」字面前置)。

### 选项 b)维持占位常量 + P10 桩替身(test double)

- **形态**:生产零改动;P10 harness(仓外 /home/bas/tpg-harness)架设替身服务,经拦截缝把出站引到本地。
- **拦截缝(测试面已实证两类,第三类待建)**:
  1. 路由表/配置桩:GetResult 族经 fakeAdmRepo 路由表指向 httptest 本地服务(getDomain 生产链真跑,openai_model_repo/repo_result_test.go:403 区);adm_manage 天然支持——getDomain 读 config.GetCnf().AdminApi,配置指到桩地址即可,零代码改动。
  2. http.DefaultTransport 全局注入:端点硬编码不可注入的调用(openai moonshot 五方法 new(http.Client) 零 Transport→运行时读 DefaultTransport;robot 走 http.DefaultClient→同样落到 DefaultTransport;search_result/llm_model/datasets/sensitive_word 显式 SetTransport(http.DefaultTransport))均可经包级 RoundTripper 替换拦截(openai_model_repo/repo_result_test.go:766 既有先例:「端点硬编码 api.moonshot.cn 不可注入,经 http.DefaultTransport 全局注入拦截」)。
  3. beego httplib 设置面(待 P10 harness 验证):vector/push_to_pingce 无 SetTransport 调用,走 beego 默认 transport;可经 httplib.SetDefaultSetting 注入 Transport,或退化为错误路径验证。push_to_pingce 因 C 类(空域名)本就必败,无需拦截;vector 是唯一需要新建缝的面。
- **改动面**:0 生产;harness 面在仓外。
- **对 asm 保真的影响**:零。
- **验证覆盖损失**:①「真实上游接受性」不可验证——但这是 §12 隔离纪律本来就不允许验证的面,不算方案引入的损失;②上游真实响应形态差异只能以合成响应逼近;③若不建 beego 缝,vector 请求构造面的头值断言受限(错误路径仍可全验)。
- **风险**:低;需防误出网护栏(桩地址不可路由+出网断言,harness 自检)。
- **上游配合**:无。

### 选项 c)轮换真实凭据后经安全通道注入做真连验证

- **与登记纪律的冲突**:「动态验证全程隔离禁真实外呼」(056 行)+§12「不得连生产服务」——真连=外呼真实上游,须业主书面改口径/豁免,并落登记;外审明令句(B18)在处置完成前该路径整体不可用。
- **改动面**:a-局部(注入)+门禁豁免登记轮。
- **对 asm 保真的影响**:同 a。
- **验证覆盖**:最高(全链真连,新凭据+上游接受性);但对 **C 类无意义**(原程序该路径必败,真连没有对象);对 A/B 类是唯一能验证「新凭据被上游接受」的方式。
- **风险**:最高——真实外呼纪律破坏(需豁免);请求到达外部系统(计费、日志、留痕在项目控制外;moonshot 为公网计费 API);凭据经环境注入虽不进仓,但存在会话/日志面二次暴露可能。
- **上游配合**:最高(轮换、测试凭据签发、额度、网络可达)。

### 选项 d)该路径跳过动态验证,标注未验证

- **形态**:生产零改动;P10 验证记录按 AGENTS §6.3「环境或依赖阻塞必须如实标记」+P11「缺口、占位和验证范围如实披露」落账。
- **改动面/保真影响/上游配合**:均为零。
- **覆盖损失**:全动态覆盖;但按类评估实际损失:C 类≈0(错误路径即原行为,本地单测/harness 即可复现,不需要上游);D 类≈0(纯内存比对,现测试已断言头值与常量表,sensitive_word_repo/repo_result_test.go:266/:561);B 类=真实上游交互面;A 类=公网全链。
- **风险**:验证完整性缺口,外审可见;适合作为个别拦截难面(如不建 beego 缝时的 vector)的兜底而非主路径。

### 适用性矩阵(行=类,列=选项)

| 类 | a 注入 | b 桩替身 | c 真连 | d 跳过 |
|---|---|---|---|---|
| A moonshot 五方法 | 仅 c 的前置 | **推荐主路径**(DefaultTransport 缝已有实证) | 仅业主豁免后 | 兜底 |
| B 内网六处 | 可选(读法二合规用) | **推荐主路径**(adm 走配置零改动;datasets/robot/sensitive 走 Transport 缝;vector 需建 beego 缝或退化 d) | 不建议(内网可达性+隔离纪律) | 兜底 |
| C 三处(search_result/llm_model/push_to_pingce) | 不需要 | 等价:错误路径即行为本体,本地复现 | 无对象(原程序必败,真连无意义) | **推荐**(以错误路径复现+单测覆盖,名义为 d 实为全覆盖) |
| D 四枚入站路由键 | 不需要 | 不适用(零外呼) | 不适用 | **推荐**(单测已可全覆盖) |

## 4. 推荐组合与分阶段路线

**推荐组合**(默认路线,待业主确认):

1. **静态面维持**:17 处等长脱敏常量形态不动(P07 交付态,§12 合规,行为包络已钉扎);静态验证结论(P06 分析+P07 全量 R06+历轮外审)维持有效。
2. **P10 动态验证默认 b 桩替身**:零生产改动;拦截缝按 §3 选项 b 三条复用/新建;全程合成数据、零真实外呼、零真实凭据(§12 与 AGENTS.md:147 的规定动作)。
3. **C/D 类以错误路径复现与单测覆盖**(名义 d、实为全覆盖):search_result/llm_model/push_to_pingce 三处原行为=请求构造失败错误路径(10121/10122/10144 与 push 四出口恒 nil/0),P10 断言错误路径与 errno 即验证了行为本体;四枚入站路由键单测覆盖比对分支两向。
4. **a 与 c 仅作业主可选分支**:c(真连)默认不做;若业主要求对 A 类真连,先执行轮换→新凭据经环境注入(a-局部,1 文件)→业主书面豁免门禁并落登记。
5. **轮换义务单列业主侧、与 P10 解耦**:moonshot key 建议立即轮换(公网活凭据视同已泄露);内网键业主自裁。轮换不改变 asm 事实与重建结论(§2.3)。

**分阶段路线**:

- 阶段 0(前置裁决):业主拍板 §6 的 D1–D6。
- 阶段 1(P09 收尾,非本方案范围):在途外审复审回传(checkpoint next_session_plan:P09-B65/B64/B63/B62/B61)。
- 阶段 2(P10 harness 搭建,仓外):替身服务面+三类拦截缝逐一验证可用;防误出网护栏(不可路由桩地址+出网计数断言);harness 自检。
- 阶段 3(动态验证批次,按类推进):C 类错误路径→D 类路由→B 类桩面→A 类桩面;可与非凭据验证项并行。
- 阶段 4(收口):验证记录登记、差异披露;若 D4 选实施,配置化迁移整改轮独立走登记链(§5);P11 交付面按占位/未验证如实披露。

## 5. 重建代码改动设计(仅当业主选 a;默认路线不动代码)

### 5.1 注入接口形态

- 通道:进程级环境变量(TPG_CRED_* 系列),与既有 QIHOO_IDC 先例同形(go-lego/pkg/env/env.go:41:os.Getenv 亲读→TrimSpace→ToLower 的进程级注入;本注入不转小写,原样读取)。
- 读取时机:包级 init 一次性读取(进程启动期),或惰性 sync.Once——推荐 init(简单、与「启动期读配置」语义一致;测试经进程级 env 注入)。
- 默认值:现等长占位串(即现常量值)。env 未设/为空→回落默认;**失败行为=恒回落、无 panic、无日志**(不引入新错误路径)。
- 生产语义:注入态=头值来自环境;缺省态=与现交付行为逐字节一致(头值仍为等长占位串)。
- 代码纪律:零注释(不堆代码注释纪律),披露走登记注记。

### 5.2 文件清单(精确到路径)

- **a-局部(仅 moonshot,1 文件)**:`reconstruction/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go`(moonshotAuthorization 定义点 :1120 常量改包级变量+provider;五消费点 :1090/:1144/:1185/:1227/:1270 引用名不变,零改动)。
- **a-全量(9 文件)**:上表 §1 各定义点所在 repo_result.go:adm_manage_api_repo(:101)、datasets_repo(:84/:88)、openai_model_repo(:1120)、push_to_pingce_repo(:66)、robot_repo(:63)、search_result_repo(:78/:81)、sensitive_word_repo(:153/:158-161/:167-168)、llm_model_repo(:62)、vector_model_repo(:76)。
- 测试面:9 包 *_test.go 均引用常量名,名字保留则编译不变;openai_model_repo/repo_result_test.go:1187-1188 的 len 断言在 env 干净态不变(建议整改轮明确「断言仅钉缺省态」注记)。

### 5.3 与 asm 保真的披露口径(登记注记样板)

> ISSUE-P06-0XX 配置化迁移整改轮:<常量名> 由编译期等长脱敏常量改为进程级环境变量注入(TPG_CRED_*,init 读,空值回落等长占位串,值不进仓维持);消费点字节形态偏离 asm 静态字面量装配(LEA+立即数长度→包级变量读取),行为包络(头字段在场/长度/签名算法形态/分支)不变;source_mapping 保留 ISSUE-P06-0XX 引用;真实凭据永不落盘。缺省态与 P07 交付态行为逐字节一致。

同步动作:source_mapping 相应 FUNC 行注记 ISSUE 引用(既定口径);登记轮走既有链(不新造脚本,符合 AGENTS §5)。

## 6. 业主决策点清单

| # | 决策项 | 选项与本文倾向 |
|---|---|---|
| D1 | 门禁读法裁决:桩替身动态验证是否视为满足 056 行「P10 动态验证前必须先完成处置」前置(读法一)还是必须先实施轮换+配置化迁移(读法二) | 倾向读法一(桩替身=§12 规定动作,禁令射程是真实上游) |
| D2 | 是否发起上游凭据轮换:moonshot key(公网活凭据,建议轮)、内网键(自裁)、四枚入站路由键(牵动调用方) | moonshot 建议立即轮换;与 P10 解耦 |
| D3 | 是否接受桩替身验证的覆盖折扣(真实上游接受性不可验证;上游真实响应形态以合成逼近) | 倾向接受(该面本为隔离纪律禁止面) |
| D4 | 配置化迁移实施范围与时点:不实施(维持常量+披露)/ P10 前仅 moonshot 局部(1 文件)/ P10 后生产化全量(9 文件) | 倾向「不实施或 P10 前局部」——桩替身下无验证增益(§3 选项 a 收益边界) |
| D5 | 是否要求真连验证(选项 c):须书面豁免「禁真实外呼」门禁并落登记;凭据供给通道与目标端点(生产/沙箱) | 默认不做;要求时须配套轮换+注入+豁免登记 |
| D6 | 剩余暴露面处置:P01 census 冻结件(ART-P01-008)与 git 历史含真实值(既有条件)——接受维持(轮换即消解风险)或另行处理 | 倾向维持+轮换消解,不改冻结面不动历史 |
| — | **业主裁决(2026-12-20,出处 item 41)** | D1–D6 按本文倾向组合批准:D1 读法一(桩替身动态验证即满足 056 行「先完成处置」前置);D2 moonshot 轮换为业主侧独立动作(与 P10 解耦);D3 接受桩替身覆盖折扣;D4 不实施配置迁移(静态面维持占位常量形态);D5 不做真连(c 通道不启用);D6 既有暴露面接受维持、靠轮换消解。P10 按 §4 默认路线推进(阶段 2 harness 仓外搭建) |

## 7. P10 前置项全景与启动依赖顺序

**OPEN issues 全景(checkpoint open_issue_ids 8 项,与 issue_tracker OPEN 集一致)**:

| issue | 内容与现状 | P10 相关性与前置性质 |
|---|---|---|
| ISSUE-P06-056/060/061 | 三凭据 issue,本方案 | 本文即决策材料;处置口径待 D1/D4 拍板 |
| ISSUE-P06-051 | messagesDataMask 多分片死存储 | P10 可选项:注入多分片敏感消息对照脱敏输出(合成数据隔离环境);无凭据牵连 |
| ISSUE-P06-055 | sse Publish 签名矛盾(DWARF/RTTI void vs asm error 形态) | 重建面已按 void 落码+文件头注裁定(server.go:22-33);issue OPEN 待外审/业主;不阻塞 P10(SSE 广播观察面按现实现即可) |
| ISSUE-P06-057 | getFreeEndpoint ApiKey len==0/1 panic 路径 | P10 明列项:合成配置三档注入(len==0/len==1/正常);配置驱动(config.GetCnf().OpenaiResource,getFreeEndpoint @openai_model_repo/repo_result.go:717 区),无凭据牵连 |
| ISSUE-P06-058 | getDomain scene 死值/GetModelRoute 键空间 | P09/P10 配置映射确认项;无凭据牵连 |
| ISSUE-P06-062 | 报告面两址互换勘误 | 已随 B61 修正,OPEN 待外审复核;不阻塞 P10 |

**静态安全条件现状**:P01–P08 完成(checkpoint current_phase=P09_IN_PROGRESS;全量业务函数 R06,MOD-040 计数列更正后 261/261 现算对账);AGENTS.md:150 的「预先定义的安全条件」无独立成文清单,具名 P10 前置仅凭据处置门禁(三 issue 明令)——本文档即其决策材料。

**启动依赖顺序建议**:

1. P09 在途外审收尾(前置轮次闭环,非凭据相关)。
2. 业主 D1–D6 拍板(本文 §6)。
3. 若 D4 选实施:a 整改轮(1 或 9 文件,独立登记,走既有链);若不实施:零生产前置。
4. P10 harness 搭建(仓外,阶段 2)。
5. 动态验证批次(阶段 3):凭据类按本方案组合;057 归 openai_model 面、051 归 chat_service 脱敏链(service_process.go:242)、058 归路由配置面,各自并入对应包批次。
6. P11 收口:占位与未验证面如实披露(含 §1 澄清项与 D3 覆盖折扣)。

---

**本文档 §12 预扫声明**:全文经主会话独立预扫(同款正则:p07_register_common.py:89-99 的凭据体模式与 token 形模式),零命中;全文不含任何真实凭据值、不含占位串完整字面量,坐标与长度均为登记面既有信息。
