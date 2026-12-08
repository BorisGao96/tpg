// Reconstruction of app/internal/web/repository/api_repo/so_model_repo
// — MOD-029（P07-B39 实施轮：13 业务函数全量 + Repo 接口/repo 载体包骨架 + so_model_entity
// 类型包 3 类型（独立文件 types.go，B36/B37 实体先例），repos 业务层放量批第五例）。
// 深度 R02..R06：真实源码实现 + 包级真实行为测试（repo_result_test.go）。
//
// 语义依据（P06-B19 五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd4f380, FUNC-0xd4f680, FUNC-0xd50ba0, FUNC-0xd51b20,
//	FUNC-0xd51b60, FUNC-0xd51ba0, FUNC-0xd51c00, FUNC-0xd51c80, FUNC-0xd51d00,
//	FUNC-0xd538c0, FUNC-0xd54080, FUNC-0xd540e0, FUNC-0xd54800/
//	    {analysis.md, disassembly.asm, metadata.json, evidence.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序，与原源文件布局一致）：getDomain:64 / GetResult:90 /
// func1:149 / func1.1:196 / func1.2:233 / GetResultNotStream:265 / func1:305 /
// func1.1:328 / GetModerationResult:442（另 4 闭包 decl_file=sse client.go:31/37/43 分叉，
// 符号归本包、闭包类型声明在被内联的 sse 工厂——沿 B17 openai_model_repo 同型判定折叠落码）。
//
// ── 关键判定（报告逐条落实+ELF 直读独立复核，非模板转抄）─────────────────────────────
//
//  1. Repo 接口方法集全量直证：goresym Types VA 0xfd45e0 Interface Reconstructed
//     （3 业务方法+i()）+ itab go:itab.*so_model_repo.repo,so_model_repo.Repo @0x1b00a50
//     （ELF 直读：inter=0xfd45e0/type=0xfdf7e0，fun[0..2]=GetModerationResult/GetResult/
//     GetResultNotStream 字母序逐项，fun[3]=0x4101a0 runtime.unreachableMethod=i() 空方法
//     链接器置换——源码落 i()，与 B35/B34/B37 先例同形）；`var _ Repo = (*repo)(nil)`
//     编译期断言随批补入（方法集 3/3 齐即收口，无 B37 第四波分波缩口态）。
//
//  2. repo 载体双字段：goresym Types VA 0xfdf7e0 Struct（cache cache.Repo @0x00 /
//     admManageApi adm_manage_api_repo.Repo @0x10）；chat_service.New 装配表
//     FUNC-0xdf4ca0 伪代码直证 `soModel := &so_model_repo.repo{cache: cache, admManageApi:
//     admRepo}`（构造点：服务注册期，FUNC-0xdf4ca0 报告在案）。getDomain asm [RAX=r]
//     零接收者字段访问（IsPrivateBool→GetCnf→map 三层链全无 r 解引用，0xd4f380 逐查），
//     与 openai/sensitive 两 repo 同形（r 仅作接收者传递）。cache 字段消费点不在 13 函数
//     报告面（chat_service 服务层），如实保留字段不编造消费。
//
//  3. getDomain 双返回值勘误（本包独立面，与 openai 单返回分叉）：DWARF 原型
//     `void getDomain(core.Context c, string scene, string modelType, string ~r0, string ~r1)`
//     四条返回路径 RCX/RDI 全零——第二返回值恒 ""（FUNC-0xd4f380 报告 VERIFIED）。
//     路由键=scene+"_"+modelType 拼接（concatstring3 "_" 1B @0x1af0ef8），非 openai 的
//     按 modelType 直查（openai scene 死参丢弃、本包 scene 参与键拼接——调用点传 "so_model"
//     静态串 0x10f5b77/8）。GetCnf 无条件两次调用（0xd4f3f5/0xd4f4d3）+ env.Active()
//     同 key 双调用双查询（0xd4f540/0xd4f5aa/0xd4f5f7 三处 Value()）——源码形态如实保留。
//
//  4. GetResult（FUNC-0xd4f680，866 指令/5386B，本模块最大函数）逐项判定（本包 asm 独立
//     复核）：路由解析 getDomain（domain 空→10140 @0xd4f8b7+0xd4f8d3/0x279c）→ api=domain+"?model="+
//     modelType（path 非空改四段拼接）→ admManageApi.GetModelConfig（err 直返透传）→
//     InnerModel 替换链（mod_glm 域+内层含 "-"→"-"→"_" 改写）→ QpsCountLog("Model Usage")
//     → sse 客户端装配（4 个 opts 闭包：Header.func3/func4、Body.func5、静态
//     MethodPost.func2 @0x19c0a48→0xd54800——opts 顺序 asm @0xd4fdcf(0xd51c80)/
//     0xd4fe44(0xd51c00)/0xd4fed3(0xd51ba0)/0xd4fefc(0x19c0a48)，报文 opts[1..4]）→
//     StopBackOff 重连禁用 → 双计时/created/requestId/apikeyShort → QpsCountLog("Token
//     Usage") → 超时 TimeoutConfig["so_model_stream_timeout"]（缺省 600，v>=1 才采纳
//     @0xd501ea JG）→ WithTimeout → func1 17 槽捕获（144B duffzero 0x474379）→
//     SubscribeWithContext → model_cost/model_interval_cost 回写 → 连接标志&&ContextIsNil
//     双门 QpsCountLog("Empty Content") → replyChan←{end,ok} → 错误分类 429→10143 /
//     canceled 免日志 / 其余→10141。errno（asm 立即数亲手换算）：0x279c=10140 @0xd4f8b7/
//     0xd4f8d3、0x279f=10143 @0xd5087c、0x279d=10141 @0xd50a47——code.go:60-63 在案。
//
//  5. func1（SSE 回调，FUNC-0xd50ba0，733 指令；17 槽捕获布局以父装配+本函数读取双证：
//     +0x08 r/+0x10 c.tab/+0x18/+0x20 modelType/+0x28 &isChinese/+0x30 &isFirst/+0x38
//     &sTime/+0x40/+0x48 apikeyShort/+0x50 &modelWordMaxIntervalCost/+0x58 created/
//     +0x60/+0x68 requestId/+0x70 &modelConfig/+0x78 once/+0x80 replySig/+0x88 replyChan）：
//     Comment→Set("infer_pod_ip")（Event.Comment@0x78 fork 特有）→ utf8.Valid(msg.Data)
//     失败→QpsCountLog("Error Content") → "<br>"→"\n" → isChinese 门 ","→"，"（全角逗号
//     EF BC 8C @0x10e9961）→ regexp `^[一-鿿]{0,}$`（上界 U+9FFF
//     @0x10fd392 ELF 直读字节序 e4b880-2d-e9bfbf——R5F 复核 P2-2 勘误：初版误落 U+9FA5 龥，rodata 零命中）
//     回写 isChinese（初值 false @0xd4ffdd——R5F P1-1 勘误；先替换后检测——上一事件状态影响
//     本次替换，跨事件可变状态闭环，首事件不做全角替换）→ "data: " 前缀剥除 → isFirst 双计时
//     （首片 model_first_word_cost+First Res+First Res KToken（PromptTokensInt/1000+1，
//     除零 panicdivide 守卫；-1 特判取负 @0xd51089）；次片 Every Res+maxInterval 更新）
//     → RequestModelString → choices 初值 {Delta.Content=data} → modelConfig.StreamJson
//     门（ModelConfigData.StreamJson@0x38）：Unmarshal OpenaiResponse+RealPrefixCacheLength
//     钳制+空 Choices/空 Content once 信号后丢弃（func1.1）+ token 四键 → agent 五名表
//     （memequal ×5 @0xd51766-0xd51840）+json.Valid→Choices 整表替换 → reply 组装
//     （Choices/Created=捕获/Id=捕获 requestId/Model=RequestModelString）→ Marshal err
//     丢弃 → replyChan←{message,replyJson} → once 信号（func1.2）→ QpsCountLog("Token
//     Usage") Code=0。
//
//  6. GetResultNotStream（FUNC-0xd51d00，1211 指令/7102B）：与 GetResult 同前段
//     （getDomain→api 拼接→GetModelConfig err 透传 @0xd51fb9 JNZ 0xd52dcf→mod_glm 替换链）
//     → 超时键 "so_model_not_stream_timeout"（27B @0x110d098，缺省 600 v>=1）——asm 序：
//     GetModelConfig 先、GetCnf 后、mod_glm 替换再后（与 GetResult 的 GetModelConfig→
//     替换→GetCnf 序不同，逐坐标如实落码）→ backoff.RetryNotify(func1, StopBackOff, nil)
//     单次执行（operation 闭包 10 槽捕获 80B duffzero 0x474390）→ 错误分类 429→10143/
//     canceled 免日志/其余→10141 → model_cost+LatencyLog("Not Stream Res") → Unmarshal
//     SoModelNotStreamResponse（newobject 0x106a120 @0xd52acf；err→10142 @0xd52dbe/0x279e）
//     → RealPrefixCacheLength 钳制 → Output 空&&ContextIsNil 双门 QpsCountLog("Empty
//     Content") → Output→choices 循环（Role="assistant" 9B @0x10f6ffe+Delta.Content=out；
//     len(out)==0→"Empty Content"、!utf8.ValidString→"Error Content"）→ agent 五名表
//     &&len(response.Choices)>0→choices 整表替换 → QpsCountLog("Token Usage NotStream")
//     In/Out 双打（Code=1/0）→ ParamMessageOuterString 三调形态（试空+Valid+取值，编译器
//     零 CSE）+ ResponseDatasetsInfoString 双调 → reply OpenaiNotStreamResponse 重组
//     （Choices/Created=捕获/Id=捕获 requestId 无响应 Id 拼接（asm 零 concat 面——与
//     openai GetResultNotStream 的 Id|resp.Id 分叉，0xd51d00 全文零 "|" 立即数直证）/
//     Model=RequestModelString/Usage 五值：In/Out/In+Out/RealPrefixCacheLength（cache hit）/
//     In-RealPrefixCacheLength（non-cached，asm @0xd536a7 ADD/@0xd536c3 SUB 直证））→
//     token 四键 Set → Marshal 返回 (b,nil,0)。Usage 五值字段名按
//     openai_model_entity.OpenaiNotStreamResponseUsage 既有交付面（CompletionTokens/
//     PromptTokens/TotalTokens/PromptCacheHitTokens/PromptCacheMissTokens）落位：
//     asm 装配序 +0x50=Out/+0x58=In/+0x60=In+Out/+0x68=Real/+0x70=In-Real——第 4 槽
//     RealPrefixCacheLength 落 PromptCacheHitTokens（键名 prompt_cache_hit_tokens 23B
//     @0x1107aa3 与 GetResultNotStream S14 c.Set 同串互证）、第 5 槽落
//     PromptCacheMissTokens（FUN-0xd51d00 报告未决 3「CachedTokens→映射留 R04」按
//     交付面字段表+键串证据落定）。
//
//  7. GetResultNotStream.func1（backoff operation，FUNC-0xd538c0，365 指令；捕获布局：
//     +0x08 timeout/+0x10/+0x18 api/+0x20/+0x28/+0x30 modelParam/+0x38/+0x40 c iface/
//     +0x48 &res）：WithTimeout(timeout*1e9) → beego POST（SetTransport=
//     http.DefaultTransport 全局直写 @0x22426d0——非 modelTransport，与 openai 非流式分叉）
//     → Content-Type/sid 双头（"sid" 键 3B @0x10e9ae7——openai 族 u-request-id 头缺失，
//     独立面）→ PrometheusBuilder{Api,Module:"so_model_not_stream" 19B @0x1102823}+
//     AddFilters → getResponse → err→cancel+透传 / Body nil→fmt.Errorf("body empty:%s",
//     StatusText)/非 200→Body.Close 直调+fmt.Errorf("http code not 200: %s",StatusText)
//     → podIp=Header.Get("infer_pod_ip") → c.Set → defer resp.Body.Close()（func1.1
//     open-coded defer）→ io.ReadAll → *res=body → cancel → return err（ReadAll err
//     透传驱动上层错误分类）。
//
//  8. GetModerationResult（FUNC-0xd540e0，318 指令）：log 参数→getDomain("so_model")→
//     api=domain+"/360?model="+modelType（path2!="" 分支改拼）→ Set(real_model)→log api→
//     beego POST（context.Background 无 WithTimeout）→Body→Content-Type 单头→
//     SetTimeout(20s,180s) 固定常量（0x4a817c800/0x29e8d60800 ELF 直读；非配置表，beego
//     SetTimeout 双字段 setter 内联形态——openai 嵌入族同口径落码）→ PrometheusBuilder
//     Module="moderation_result_not_stream"（28B @0x110e873）→Bytes→err→log.Error+
//     errors.Wrap("get moderation result api err" 29B @0x110fe9d)+10162（0x27b2
//     @0xd54761）且回传原始字节 rst；成功 (rst,nil,0)。无 GetModelConfig/mod_glm/
//     Unmarshal（与同包另两方法差异为单函数事实）。响应体不解析整体 RawMessage 透传。
//
//  9. 4 个 sse 工厂闭包折叠（FUNC-0xd51c80/0xd51c00/0xd51ba0/0xd54800，decl_file=
//     sse client.go:31/37/43 分叉——符号归属本包、闭包类型声明在被内联的 sse 工厂
//     ClientRequestHeader/ClientRequestBody/ClientRequestMethodPost，编译器改名
//     Caller.<工厂>.funcN；沿 B17 openai_model_repo 同型 FUNC-0xd40960 判定+MOD-038
//     sse client.go 无工厂方法交付面）：源码落 GetResult 体内 sse.NewClient opts
//     字面量（func(c *sse.Client){...} 形态），登记照录 decl_file 事实：
//     ①func2 Method="POST"（零捕获静态 funcval 0x19c0a48 .rodata 直读→0xd54800）；
//     ②func3 Headers["sid"]=requestId（键 3B @0x10e9ae7 捕获）；③func4
//     Headers["Content-Type"]="application/json"（12B/16B 捕获）；④func5
//     Body=bytes.NewBuffer(modelParam)（newobject bytes.Buffer 0x100a7e0 @0xd4fe86
//     buf 三字=modelParam 捕获）。与 openai 侧四闭包差异：键 sid（非
//     u-request-id）+ Authorization/360GPT-Organization 两头缺失（openai 六 opts、
//     本包四 opts——asm opts 装配点 0xd4fe24-0xd4ff5c 恰 4 槽直证）。
//
//  10. func1.1/func1.2（FUNC-0xd51b60/0xd51b20，各 13 指令逐指令同构）：共享 once 的
//     `replySig <- struct{}{}` 闭包（func1.1=:196 空 Choices 守卫路径、func1.2=:233
//     正常 message 发送后路径）；func1.1 空守卫分支含 isFirst 条件日志
//     "request so model err choices empty "（34B @0x1af4340 ELF 直读）。
//
//  11. 指针包装折叠逐函数取证：本包无值/指针成对方法。nm 穷举 so_model_repo.* 恰 13
//     T 符号 + 4 sse 工厂闭包（decl_file 分叉件）+ GENERATED type:.eq 不入业务分母。
//     GetResultNotStream.func1.1（FUNC-0xd54080，22 指令）= defer resp.Body.Close()
//     方法值编译件（open-coded defer panic 帧簿记 [R14+0x20] 形态）——折叠 defer 语句
//     落码（B28/B35/B37 先例）。
//
//  12. §12 注记：本文件无凭据/内网地址字面量。"so_model"/"mod_glm"/"sid"/"/360?model="/
//     超时键/日志文案全量 ELF 直读入源；上游域名经 getDomain 配置链读取（零硬编码）。
//
// 依赖：app/internal/pkg/{cache,config,httplib_filter,intid,log,util}、app/configs
// （经 config.GetCnf 间接）、app/internal/web/code（错误码语义面，asm 立即数对账）、
// app/internal/web/repository/api_repo/{adm_manage_api_repo,openai_model_repo/
// openai_model_entity,so_model_repo/so_model_entity}、app/pkg/r3labs/sse（MOD-038
// 交付面）、beego v2.1.6 client/httplib（DEP-003：NewBeegoRequestWithCtx 0xd08240/Body
// 0xd08580/Response→getResponse 0xd09920/Bytes 0xd0a560）、pkg/errors v0.9.1（DEP-039：
// fundamental itab 0x1af6520+callers 0xa58220/Wrap 0xa57240）、backoff.v1（DEP-076：
// StopBackOff itab 0x1afc4e0/RetryNotify 0xd2c960）、gin-core（DEP-082 类型面）、
// go-lego pkg/env（getDomain 兜底键，B35 判 6a 同机制）、go-lego prometheus（Wrapper
// 0x22623b0：GetResult Model Usage/Token Usage/Empty Content；func1 三 LatencyLog+
// 双 QpsCountLog；GetResultNotStream Not Stream Res/双 Empty/Error Content/Token Usage
// NotStream ×2）。go.mod/go.sum 零改动。
package so_model_repo

import (
	"bytes" // GetResult bytes.NewBuffer（newobject 0x100a7e0 @0xd4fe86 直证）
	"context"
	"encoding/json"
	"fmt"           // GetResult/GetResultNotStream Sprintf（0x5001c0 @0xd506e0/0xd52640 直证）
	"io"            // func1 HTTP op io.ReadAll 0x481b20 @0xd53e2d
	"net/http"      // GetResult/GetResultNotStream StatusText 0x7b6660；http.DefaultTransport 0x22426d0（func1）
	"net/textproto" // func1 HTTP op CanonicalMIMEHeaderKey 0x741300 @0xd53a1a/0xd53af4
	"regexp"        // func1 MatchString 0x61c200（每调用重新编译——非包级缓存，asm 无包级 regexp 符号直证）
	"strings"       // Replace 0x514980/Index 0x515200/HasPrefix 内联
	"sync"          // GetResult once（newobject sync.Once 0xfe7620 @0xd4f720 直证）
	"time"          // 双计时/WithTimeout/SetTimeout
	"unicode/utf8"  // func1 Valid 0x485620；GetResultNotStream ValidString 0x4857a0

	"github.com/beego/beego/v2/client/httplib" // DEP-003 v2.1.6（func1 HTTP op：NewBeegoRequestWithCtx 0xd08240/Body 0xd08580/Response→getResponse 0xd09920/Bytes 0xd0a560；头注判 7/8）
	"github.com/pkg/errors"                    // DEP-039 v0.9.1（fundamental itab 0x1af6520 + callers 0xa58220/Wrap 0xa57240 直证）
	backoff "gopkg.in/cenkalti/backoff.v1"     // DEP-076 v1.1.0（StopBackOff itab 0x1afc4e0/RetryNotify 0xd2c960 直证）

	"app/internal/pkg/cache"
	"app/internal/pkg/config"
	"app/internal/pkg/httplib_filter" // PrometheusBuilder{Api,Module}（newobject 0xff3100 @0xd53bd8/0xd544f8）+FilterChain 方法值（0xd257c0/闭包 0xfd9fe0）
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/pkg/util" // ContextIsNil 0xd174c0（GetResult 0xd504a9/GetResultNotStream 0xd52b45）
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity" // ModelConfigData 零值形态（GetModelConfig 返回槽 320B，头注判 2）
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/so_model_repo/so_model_entity"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"           // getDomain env.active 全局（头注判 3）
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"        // DEP-082（Wrapper @0x22623b0：QpsCountLog 0xcf9940/LatencyLog 0xcf9c60）
)

// Repo — so 模型上游服务仓储接口（goresym Types VA 0xfd45e0 Interface Reconstructed 全量
// 直证：3 业务方法 + 未导出 i() 标记方法，字母序 = itab 0x1b00a50 fun[0..3] 逐项）。
// 签名面 = DWARF 原型 + from_rtti_method 双源一致（core.Context 即 gin-core.Context）。
type Repo interface {
	GetModerationResult(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)
	GetResult(c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int)
	GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)
	i()
}

// var _ Repo — 编译期断言：*repo 方法集全覆盖 Repo 3 业务方法+i()（头注判 1，itab
// fun[0..2]=GetModerationResult/GetResult/GetResultNotStream 与本声明互证）。
var _ Repo = (*repo)(nil)

// repo — Repo 唯一实现（goresym Types VA 0xfdf7e0：cache.Repo @0x00 + adm_manage_api_repo.
// Repo @0x10）。构造点：chat_service.New 装配表 FUNC-0xdf4ca0 `soModel := &so_model_repo.repo
// {cache: cache, admManageApi: admRepo}`（头注判 2）。
type repo struct {
	cache        cache.Repo
	admManageApi adm_manage_api_repo.Repo
}

// i() — 接口密封标记（itab fun[3]=runtime.unreachableMethod 0x4101a0：空方法从未被调用，
// 链接器置换直证；与 B35/B34/B37 先例同形）。
func (r *repo) i() {}

// Reconstruction of FUNC-0xd4f380 (P06-B19) — evidence: analysis.md (E2/E5); R-state: R06
// repo_result.go:64。依赖表/代理地址三层回退域名解析（151 指令）：IsPrivateBool 门控内
// DependencyAdrIdc[scene+"_"+modelType] 命中返回 val[env.Active()]；否则无条件二次 GetCnf
// 读 ModelProxyAdrIdc[env.Active()] 非空返回之，再回退 ModelProxyAdr 非空返回之；全部路径
// 第二返回值恒 ""（头注判 3——双返回值为 DWARF 原型事实，与 openai 单返回分叉）。
func (r *repo) getDomain(c gin_core.Context, scene string, modelType string) (string, string) {
	if intid.IsPrivateBool(c) { // 0xd4f3cd CALL 0xd1a0a0；0xd4f3d2 TEST AL；0xd4f3d4 JZ 0xd4f4b0
		cfg, err := config.GetCnf() // 0xd4f3f5 CALL 0xd17160（duffzero/duffcopy 512B）——GetCnf 调用点 #1
		if err == nil {             // 0xd4f440 TEST RAX
			key := scene + "_" + modelType                // 0xd4f489 concatstring3（"_" 1B @0x1af0ef8 直读=0x5f）——scene 参与键拼接（与 openai 死参分叉）
			if val, ok := cfg.DependencyAdrIdc[key]; ok { // 0xd4f4a3 mapaccess2_faststr（DependencyAdrIdc@0x108，map[string]map[string]string 0xf8c5c0）
				return val[env.Active()], "" // 0xd4f5da-0xd4f60e：val=*hmap 内层 map；env.active（0x2263160/0x2263168）fun[2]=Value()；mapaccess1（0xf8c260）；RCX/RDI=0（第二返回值恒 ""）
			}
		}
	}
	cfg, err := config.GetCnf() // 0xd4f4d3 第二次 GetCnf——无条件重复拉取，源码形态如实记录（头注判 3）
	if err == nil {             // 0xd4f519 TEST RAX
		if v := cfg.ModelProxyAdrIdc[env.Active()]; v != "" { // 0xd4f51e ModelProxyAdrIdc@0xc8；0xd4f52e-0xd4f540 env.Value() 第一次；mapaccess1（同 key 双调用/双查询）
			return cfg.ModelProxyAdrIdc[env.Active()], "" // 0xd4f598-0xd4f5c1 env.Value() 第二次 + 再查 map——源码逐点形态
		}
		if cfg.ModelProxyAdr != "" { // 0xd4f563 ModelProxyAdr@0xa0；0xd4f56b TEST
			return cfg.ModelProxyAdr, "" // 0xd4f583
		}
	}
	return "", "" // 0xd4f570-0xd4f577 全零
}

// Reconstruction of FUNC-0xd4f680 (P06-B19) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:90。so 模型流式对话主入口（866 指令/5386B 槽位，本模块最大函数；头注判 4）：
// 路由解析 getDomain（domain 空→10140）→ api=domain+"?model="+modelType（path 非空改拼）→
// GetModelConfig（err 透传）→ InnerModel 替换链（mod_glm+"-"→"_"）→ QpsCountLog("Model
// Usage") → sse 客户端（4 opts 闭包：sid/Content-Type/Body/POST——头注判 9 折叠面）→
// StopBackOff → 超时 so_model_stream_timeout（缺省 600）→ func1 订阅（17 槽捕获）→
// model_cost/model_interval_cost 回写 + 连接标志双门 Empty Content 打点 → 终态 end/ok →
// 错误分类 429→10143/canceled 免日志/其余→10141。
// errno 映射（asm 立即数逐个复核）：0x279c=10140 @0xd4f8b7/0xd4f8d3（路由缺失；R5F P2-1 勘误）、
// 0x279f=10143 @0xd5087c（429 文本）、0x279d=10141 @0xd50a47（默认）——code.go:60-63 在案。
// 闭包谱系：func1（:149，17 槽捕获 144B 见其头注）+func1.1（:196）/func1.2（:233）（once
// 信号折叠）+ClientRequestHeader.func3/func4、ClientRequestBody.func5、
// ClientRequestMethodPost.func2（decl_file=sse client.go:31/37/43 分叉——折叠落 opts 字面量，
// 头注判 9；登记照录 decl_file 事实）。
func (r *repo) GetResult(c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int) {
	once := &sync.Once{}                                              // newobject(sync.Once 0xfe7620) @0xd4f720 → [RSP+0x368]（func1/1.1/1.2 共享）
	log.NewLogger(c).Info("get so model params:", string(modelParam)) // NewLogger @0xd4f740；串头 0x1af4300→20B "get so model params:"；zap Info EDI=2 @0xd4f7c8
	domain, path := r.getDomain(c, "so_model", modelType)             // 0xd4f7f9 CALL 0xd4f380（"so_model" 8B @0x10f5b77 ELF 直读）
	if domain == "" {                                                 // 0xd4f800 TEST RBX → 0xd4f8e1
		log.Error(c, "get model type domain err,not exist")             // 串头 0x1af4310→35B ELF 直读；EDI=1 @0xd4f83d
		return errors.New("get model type domain err,not exist"), 10140 // msg 35B@0x11188b6；fundamental itab 0x1af6520 + callers @0xd4f84a；0x279c @0xd4f8b7/0xd4f8d3（R5F P2-1 勘误：双落点 movq+mov）
	}
	api := domain + "?model=" + modelType // 0xd4f925 concatstring3（"?model=" 7B @0x10f4270）
	if path != "" {                       // 0xd4f932 TEST RSI
		api = domain + path + "?model=" + modelType // 0xd4f96e concatstring4
	}
	var err error                                               // asm [RSP+0x370/0x378] err 槽（GetModelConfig 与订阅错误共用——0xd4fa56 TEST 复查 + 订阅 0xd50632 同槽）
	c.Set("dst_url", api)                                       // 键 7B@0x10f4231；convTstring @0xd4f983；Set fun[43]（itab+0x170）@0xd4f9b5
	var modelConfig adm_manage_api_entity.ModelConfigData       // 0xd4f9ca duffzero(0x47433d=320B ModelConfigData 返回槽) + 320B duffcopy ×2（0xd4fa2a/0xd4fa4d，副本 @RSP+0x598）
	modelConfig, err, _ = r.admManageApi.GetModelConfig(c, api) // 0xd4fa0a CALL RDX（iface fun[1]）
	if err != nil {                                             // 0xd4fa56 TEST RAX；0xd4fa59 JNZ 0xd50ad4
		return err, 0 // 0xd50ad4-0xd50ae4：err.tab/data/码(RCX=0) 透传直返
	}
	innerModelType := modelType       // 默认请求模型
	if modelConfig.InnerModel != "" { // 0xd4fa6f TEST RDX（副本 InnerModel@0x10 len 槽）
		innerModelType = modelConfig.InnerModel // 0xd4fa7d/0xd4fa94 CMOVNZ
	}
	api = strings.Replace(api, modelType, innerModelType, -1) // 0xd4fab7 CALL 0x514980（R9=-1）
	if strings.Index(domain, "mod_glm") >= 0 {                // 0xd4fae8 CALL 0x515200（"mod_glm" 7B @0x10f4277）
		if strings.Index(innerModelType, "-") >= 0 { // 0xd4fb23 CALL（"-" 1B @0x1aedc60）
			api = strings.Replace(api, innerModelType, strings.Replace(innerModelType, "-", "_", -1), -1) // 0xd4fb6d/0xd4fba0 双 Replace（"_" 1B @0x1af0ef8）
		}
	}
	log.NewLogger(c).Info("get so model api:", api)      // NewLogger @0xd4fbc5；串头 0x1af4320→17B "get so model api:"；Info EDI=2 @0xd4fc46
	c.Set("real_model", modelType)                       // 键 10B@0x10f8222；Set @0xd4fc92
	c.Set("proxy_model", innerModelType)                 // 键 11B@0x10f92ee；Set @0xd4fcd6
	modelString := intid.ModelString(c)                  // 0xd1b120 @0xd4fce8
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // Wrapper [0x22623b0] @0xd4fced；CALL 0xcf9940 @0xd4fdae；64B 模板 0x1b01f40..0x1b01f70 duffcopy
		Times:  1.0,           // 0x3ff0000000000000 @0x1af0e78
		Api:    modelType,     // +0x08/+0x10
		Module: "Model Usage", // 模板 +0x18/+0x20（0x10f935c/11，ELF 直读）
		Method: modelString,   // +0x28/+0x30
		Code:   1,             // +0x38 @0xd4fd60
	})
	hdrSid := intid.RequestIdString(c)  // 0xd17720 @0xd4fe24（func3 捕获值）
	body := bytes.NewBuffer(modelParam) // newobject(bytes.Buffer 0x100a7e0) @0xd4fe86；buf 三字=modelParam @0xd4fe8b-0xd4fec6（func5 捕获值）
	client := sse.NewClient(api,        // 0xd4ff60 CALL 0xd2cfa0；opts[4] @0xd4ff4b（funcval 数组 [RSP+0x3b8..0x3d0]）
		// Reconstruction of FUNC-0xd54800 (P06-B19) — evidence: analysis.md (E2/E5); R-state: R06（折叠，B17 先例）
		// decl_file=sse client.go:31（分叉：符号归属本包、闭包类型声明在被内联工厂
		// sse.ClientRequestMethodPost——头注判 9）。18 指令/96B 槽位；零捕获静态 funcval
		// 0x19c0a48（.rodata 直读 8B=0xd54800 自证，ELF 直读）经 opts[3] @0xd4fefc LEA 传入。
		// 职责：SSE 默认 GET 唯一运行时覆盖点——Method 改写 POST（[c+0xa0]="POST" 4B
		// @0x10e9ef7、len [c+0xa8]=4，指针字写屏障 0x473ca0）。
		func(c *sse.Client) { c.Method = "POST" }, // 0xd54800：[RAX+0xa0]/[RAX+0xa8] 双字写
		// Reconstruction of FUNC-0xd51c80 (P06-B19) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="sid"（3B @0x10e9ae7）/
		// value=hdrSid（RequestIdString 产物 @0xd4fe24），ctx @[RSP+0x3f8..0x418] 装配
		// @0xd4fe29-0xd4fe76，opts[1] @0xd4ff23。职责：mapassign_faststr（0x417e60）写
		// c.Headers（[c+0x40]）——request() 逐头 CanonicalMIMEHeaderKey 后 Set（MOD-038）。
		// 与 openai 族差异：键 sid（非 u-request-id）+ Authorization/360GPT-Organization
		// 两头缺失（头注判 9）。
		func(c *sse.Client) { c.Headers["sid"] = hdrSid }, // 0xd51c80：mapassign @0xd51cb3
		// Reconstruction of FUNC-0xd51c00 (P06-B19) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="Content-Type"（12B
		// @0x10f9b9d）/value="application/json"（16B @0x10fe188），ctx @[RSP+0x420..0x440]
		// @0xd4fdcf-0xd4fe0c，opts[0] @0xd4ff0b。职责同 func3（mapassign @0xd51c33）。
		// 与 func3 逐指令同构（报告面双证：相同 body、不同捕获）。
		func(c *sse.Client) { c.Headers["Content-Type"] = "application/json" }, // 0xd51c00
		// Reconstruction of FUNC-0xd51ba0 (P06-B19) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:43（分叉）。19 指令/96B；捕获 body *bytes.Buffer 1 字（nil
		// 守卫 TEST byte [RAX],AL + 写屏障 0x473cc0），ctx @[RSP+0x380..0x388] @0xd4feca-0xd4fee2，
		// opts[2] @0xd4ff1b。职责：c.Body=body（[c+0x98]）——request() 以 io.Reader 读出 POST 体。
		func(c *sse.Client) { c.Body = body }, // 0xd51ba0：[RAX+0x98] 写
	)
	client.ReconnectStrategy = &backoff.StopBackOff{}    // StopBackOff itab 0x1afc4e0 → client+0x18 @0xd4ff6c + zerobase 0x2298dc0 → client+0x20 @0xd4ff90（关闭 sse 自动重连）
	isFirst := true                                      // [RSP+0x205]=1 @0xd4ff9b（首片标志：func1 首事件清零 @0xd5117f；订阅后 0xd5048b 复查=Empty Content 门控变量——R5F 复核 P1-2 勘误：二进制无双变量，0x205 单变量身兼首片标志与 Empty Content 门控，无独立 connected）
	sTime := time.Now()                                  // 0xd4ffa3 → [RSP+0x3a0..0x3b8]（func1 首片基准，指针捕获/回写）
	sTime2 := time.Now()                                 // 0xd4ffc0 → [RSP+0x288/0x280/0x340]（订阅耗时基准）
	isChinese := false                                   // [RSP+0x206]=0 @0xd4ffdd（R5F 复核 P1-1 勘误：ELF 直读初值 false 非 true——首事件不做全角逗号替换，经正则回写后次事件生效；func1 每事件经中文正则回写——asm 0xd50de5 读/0xd50e44 写双证）
	created := intid.CreatedInt(c)                       // 0xd187e0 @0xd4fff5
	requestId := intid.RequestIdString(c)                // 0xd17720 @0xd50012
	apikeyShort := intid.ApiKeyShortString(c)            // 0xd1ad60 @0xd50037
	var modelWordMaxIntervalCost int64                   // [RSP+0x228]=0 @0xd5004c（func1 维护最大片间隔，订阅后回读）
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd5013a；64B 模板 0x1b01ec0..0x1b01ef0 duffcopy
		Times:  float64(intid.PromptTokensInt(c)), // 0xd1a520 @0xd50068 + CVTSI2SD @0xd50077
		Api:    modelType,                         // +0x08/+0x10 @0xd500c1-0xd500d9
		Module: "Token Usage",                     // 模板 +0x18/+0x20（0x10f9351/11）
		Method: apikeyShort,                       // +0x28/+0x30 @0xd500e1-0xd500f9
		Code:   1,                                 // +0x38 @0xd50101
	})
	timeout := 600                               // :178（0x258 @0xd501b8/0xd501ec 双落点）
	if cfg, err := config.GetCnf(); err == nil { // GetCnf 调用点 @0xd5015a + 双 duffcopy；err!=nil 直落 600（0xd501b3 JZ）
		if v, ok := cfg.TimeoutConfig["so_model_stream_timeout"]; ok && v >= 1 { // mapaccess2_faststr（0xf8c440 map[string]int）；键 23B @0x1107b2d @0xd501ce；v>=1 JG @0xd501e7
			timeout = v
		}
	}
	ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second) // 0xd50206 CALL 0x53ea60（IMUL 0x3b9aca00 @0xd501f1）；武装标志 [RSP+0x207]=1 @0xd50223
	handler := func(msg *sse.Event) {
		// Reconstruction of FUNC-0xd50ba0 (P06-B19) — evidence: analysis.md (E2/E3/E5); R-state: R06
		// repo_result.go:149。SSE 逐事件处理器闭包（733 指令/3963B 槽位；经 funcval @[RSP+0x508]
		// 17 槽 ctx @0xd5024a-0xd5038a 传入 SubscribeWithContext handler 形参，读循环在
		// SubscribeWithContext.func1 select 内同步 CALL RCX @0xd2d752——与 GetResult 同
		// goroutine，MOD-038 FUNC-0xd2d240）。闭包捕获布局（GetResult 装配坐标→偏移）：
		// +0x00 code=0xd50ba0（LEA @0xd50253）/+0x08 r（@0xd5026a）/+0x10/+0x18 c
		// （@0xd5027a/0xd50272）/+0x20/+0x28 modelType（@0xd5029a/0xd5028a）/+0x28 &isChinese
		// （LEA [RSP+0x206] @0xd502a2→store ctx+0x28=0x530；func1 spill 0xd50c09→0x138；逗号门 0xd50e3c 读/0xd50e44 写）
		// +0x38 &sTime（LEA [RSP+0x3a0] @0xd502c2——0xd50ec1 读+0xd5114b 写直证）/+0x40/+0x48
		// apikeyShort（@0xd502e2/0xd502d2）/+0x50 &modelWordMaxIntervalCost（LEA [RSP+0x228]
		// @0xd502f2）/+0x58 created（@0xd5030a）/+0x60/+0x68 requestId（@0xd50322/0xd50312）/
		// +0x70 &modelConfig（LEA [RSP+0x598] @0xd50332）/+0x78 once（@0xd50342）/+0x80
		// replySig（@0xd50352）/+0x88 replyChan（@0xd50362）——17 槽 144B duffzero 0x474379。
		// msg.Data/Comment 为 *sse.Event 槽（Data@+0x30/Comment@+0x78，MOD-038 Event 布局）。
		c.Set("infer_pod_ip", string(msg.Comment)) // 0xd50ca0 slicebytetostring（Comment@0x78）；键 12B@0x10f9dd1；Set @0xd50ce0——Pod IP 经响应头随每事件下发（fork 特有，MOD-038）
		if !utf8.Valid(msg.Data) {                 // 0xd50cf7 CALL 0x485620；0xd50d02 JNZ 跳过
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd50da3
				Times:  1.0,             // 0x1af0e78
				Api:    modelType,       // @0xd50d45-0xd50d5a
				Module: "Error Content", // 13B @0x10fb42b ELF 直读
				Method: apikeyShort,     // @0xd50d86-0xd50d96
				Code:   0,               // 模板零值（uStack 区零写）
			})
		}
		data := strings.Replace(string(msg.Data), "<br>", "\n", -1) // 0xd50dba slicebytetostring + 0xd50de0 CALL 0x514980（"<br>" 4B @0x10ea9ff/1B "\n" @0x1aed8f8）
		if isChinese {                                              // 0xd50ded CMP byte [RDX],0（先按上一事件状态决定替换——跨事件状态闭环，头注判 5）
			data = strings.Replace(data, ",", "，", -1) // 0xd50e13（"," 1B @0x1aed9f8→"，" 3B @0x10e9961=EF BC 8C）
		}
		isChinese = regexp.MustCompile(`^[一-鿿]{0,}$`).MatchString(data) // 0xd50e37 CALL 0x61c200（模式 15B @0x10fd392=`^[一-鿿]{0,}$` ELF 直读）；0xd50e44 byte 写回——"是否全中文"判定（报告未决 2 如实记录：空串/全中文=true，含非中文=false）
		if strings.HasPrefix(data, "data: ") {                          // 0xd50e4b len==6 + 0xd50e69 memequal（"data: " 6B @0x10f299e）
			data = data[6:] // 0xd50e80 区截断（panicSliceB 守卫 0xd51b01）
		}
		if isFirst { // 0xd50ec9 CMP byte 0 → 0xd51187 首片
			firstCost := time.Now().Sub(sTime).Milliseconds()       // 0xd51187-0xd511bd（Now+Sub+魔除 0x431bde82d7b634db）
			c.Set("model_first_word_cost", firstCost)               // 键 21B@0x1105014 @0xd50f21 邻区；Set @0xd50f40
			prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60 @0xd51141
				Time:   time.Now().Sub(sTime), // 二次 Sub @0xd51146 区（源级重算直证）
				Api:    modelType,             // @0xd510c8-0xd510dd
				Module: "First Res",           // 9B @0x10f7058
				Method: apikeyShort,           // @0xd51100-0xd51118
			})
			d2 := time.Now().Sub(sTime)                             // 三次 Sub @0xd511cd 区（Sprintf 前 KToken 分母基准）
			k := intid.PromptTokensInt(c)/1000 + 1                  // 0xd1a520 @0xd5104b + IDIV 守卫（除零 panicdivide 0xd51af7；k==-1 特判取负 @0xd51089——INT_MIN/1000+1 边界）
			prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60 @0xd512e0
				Time:   d2 / time.Duration(k), // 每千 token 首字间隔 @0xd510c0 区（asm IDIV 有符号整除后直传——duration/int 形态）
				Api:    modelType,
				Module: "First Res KToken", // 16B @0x10fe838
				Method: apikeyShort,
			})
			sTime = time.Now() // 0xd51146-0xd51173 三字回写（写屏障）
			isFirst = false    // 0xd5117f byte 清零
		} else { // 0xd50ed2 次片
			if d := time.Now().Sub(sTime).Milliseconds(); modelWordMaxIntervalCost < d { // 0xd50eea-0xd511c8：Sub+魔除+CMP [RAX],RDX
				modelWordMaxIntervalCost = time.Now().Sub(sTime).Milliseconds() // 重算 @0xd511cd-0xd51205（源级二次调用直证）
			}
			prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60 @0xd512e0
				Time:   time.Now().Sub(sTime), // 第三次计算 @0xd51210-0xd51228
				Api:    modelType,
				Module: "Every Res", // 9B @0x10f7061
				Method: apikeyShort,
			})
			sTime = time.Now() // 0xd512e5-0xd51312
		}
		requestModel := intid.RequestModelString(c)                                                                       // 0xd17960 @0xd51326
		choices := []openai_model_entity.OpenaiResponseChoices{{Delta: openai_model_entity.OpenaiMessage{Content: data}}} // 0xd51394 newobject([1]Choices 0xf5c020) + Content any{string 0xf3a4c0, convTstring(data)}
		reply := openai_model_entity.OpenaiResponse{                                                                      // 栈 160B duffzero 0x474374 @0xd5134a + 字段装配 @0xd51353-0xd51385
			Created: created,      // +0x18（捕获 @0xd50c21/RSP+0x78 → 0xd51363）
			Id:      requestId,    // +0x20（捕获 @0xd50c5a/0xd50c2a → 0xd51370/0xd51380）——无响应 Id 拼接（asm 零 "|"）
			Model:   requestModel, // +0x30（@0xd51353/0xd5135b）
		}
		if modelConfig.StreamJson { // 0xd5140b CMP byte [RDX+0x38],0（DWARF ModelConfigData.StreamJson@0x38）
			resp := &openai_model_entity.OpenaiResponse{}        // newobject 0x10978a0 @0xd51420
			json.Unmarshal(msg.Data, resp)                       // 0xf156a0 @0xd51454（err 忽略）
			if resp.InputTokenNum < resp.RealPrefixCacheLength { // +0x88 vs +0x98 @0xd51468
				resp.RealPrefixCacheLength = resp.InputTokenNum // 钳制 @0xd51471
			}
			if len(resp.Choices) == 0 || resp.Choices[0].Delta.Content == "" { // 0xd51478 len==0 / 0xd514b4 efaceeq（与 "" @0x1af1490 16 零字节）
				once.Do(func() { replySig <- struct{}{} }) // FUNC-0xd51b60（func1.1，repo_result.go:196，13 指令/64B 槽位——折叠：funcval {0xd51b60, replySig} 栈装配 @0xd514d9-0xd514f0，doSlow 0x47f080 @0xd5150e；闭包体 chansend1 0x40a4e0 @0xd51b77，捕获 chan [RDX+8] @0xd51b6e）
				if isFirst {                               // 0xd51522 CMP byte [RCX],0——[RSP+0x130]=ctx+0x30 槽=isFirst 指针复判（R5F 复核 P3 勘误：初版注释误记 isChinese；语义=首片标志在空守卫路径的复判，报告面 "*isFirst 区条件" 归位）
					log.Error(c, "request so model err choices empty ", string(msg.Data)) // 串头 0x1af4340→35B ELF 直读（含尾空格）；EDI=2 @0xd515b6
				}
				return // 0xd515c5——空守卫：不回写事件
			}
			choices[0].Delta.Content = resp.Choices[0].Delta.Content // any 透传（tab+data 双字 @0xd515e8-0xd51618）
			if resp.InputTokenNum > 0 {                              // +0x88 JLE @0xd51626
				c.Set("prompt_tokens", resp.InputTokenNum) // 键 13B@0x10faed6；int 装箱 0xf3a640 @0xd51643
			}
			if resp.OutputTokenNum > 0 { // +0x90 JLE @0xd5166e
				c.Set("completion_tokens", resp.OutputTokenNum) // 键 17B@0x10ff599 @0xd51684
			}
			if resp.InputTokenNum > 0 && resp.OutputTokenNum > 0 { // 双 TEST @0xd516b3/0xd516c0
				c.Set("total_tokens", resp.InputTokenNum+resp.OutputTokenNum) // 键 12B@0x10f9d71；LEA RAX,[RDX+RBX] @0xd516c5
			}
			c.Set("prompt_cache_hit_tokens", resp.RealPrefixCacheLength) // 键 23B@0x1107aa3 @0xd51720——无条件（零门控，asm 0xd51705 直读后直落）
		}
		if modelType == "360GPT_S2_V10_AGENT" || modelType == "360GPT_S2_V10.1_AGENT" || // memequal ×5 @0xd51766(19B @0x1101f4e)/0xd517a0(21B @0x1104a6b)/0xd517c7(22B @0x1105c96)/0xd51809(19B @0x11027fd)/0xd51840(19B @0x1102810)
			modelType == "360gpt-turbo-32k-agent" || modelType == "360gpt-pro-4k-agent" || modelType == "360gpt-pro-8k-agent" {
			if json.Valid(msg.Data) { // 0xd51861 CALL 0x52b3a0
				resp2 := &openai_model_entity.OpenaiResponse{} // newobject @0xd51871
				json.Unmarshal(msg.Data, resp2)                // 0xf156a0 @0xd518a0（err 忽略）
				if len(resp2.Choices) > 0 {                    // @0xd518ad/0xd518b9 双判（array!=nil && len!=0）
					choices = resp2.Choices // 整表替换（0xd518c2-0xd518d8 三字组）
				}
			}
		}
		reply.Choices = choices                                    // +0x00..0x10 @0xd518da 区（choices 三字组回填栈 reply）
		b, _ := json.Marshal(reply)                                // convT 0x40fac0 @0xd518e9 + Marshal 0x521c60 @0xd518f8（err 丢弃——报告未决 3 如实记录）
		replyChan <- &sse.Event{Event: []byte("message"), Data: b} // "message" 7B 逐字节立即数 @0xd51923-0xd5192d（0x7373656d/0x65676173）；Event 装配 Data{+0x30..0x40}/Event{+0x48..0x58} @0xd5193c-0xd519a9；chansend1 @0xd519c5
		once.Do(func() { replySig <- struct{}{} })                 // FUNC-0xd51b20（func1.2，repo_result.go:233——折叠：funcval {0xd51b20, replySig} @0xd519d3-0xd519ea，doSlow @0xd51a0c；体同 func1.1 @0xd51b37）——流结束信号恰发一次
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{       // CALL 0xcf9940 @0xd51ad5；模板复拷
			Times:  1.0,           // 0x1af0e78
			Api:    requestModel,  // RequestModelString 产物（与 Api=modelType 前两次区分——asm @0xd51a19 装载 RSP+0x2b8/0x2c0）
			Module: "Token Usage", // 模板（0x10f9351/11）
			Method: apikeyShort,
			Code:   0, // @0xd51aa5（与订阅侧 Code=1 区分）
		})
	}
	err = client.SubscribeWithContext(ctx, string(modelParam), handler) // CALL 0xd2d140 @0xd503b5（stream 实参 0xd5038a slicebytetostring(modelParam)——stream/body 同源，client.go:106 fork 特有）
	c.Set("model_cost", time.Now().Sub(sTime2).Milliseconds())          // Now @0xd503ca + Sub(sTime2) @0xd503e7 + 魔除 + convT64 @0xd5040d；键 10B@0x10f820e；Set @0xd50445
	c.Set("model_interval_cost", modelWordMaxIntervalCost)              // 键 19B@0x1102765；[RSP+0x228] 回读 @0xd50448 + convT64 @0xd50450；Set @0xd50488
	if isFirst && !util.ContextIsNil(c) {                               // 0xd5048b CMP byte [RSP+0x205],0（isFirst 槽=0x205：订阅期从未走首片分支=无数据事件）+ 0xd504a9 CALL 0xd174c0——R5F 复核 P1-2 勘误：单变量门控非 connected
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd50554
			Times:  1.0,             // 0x1af0e78
			Api:    modelType,       // @0xd504f3-0xd5050b
			Module: "Empty Content", // 13B @0x10fb438（与 func1 "Error Content" 同址邻串）
			Method: apikeyShort,     // func1 捕获槽回读？否——[RSP+0xc50/0xc58]=modelType 邻区 @0xd50537-0xd5054f
			Code:   0,
		})
	}
	replyChan <- &sse.Event{Event: []byte("end"), Data: []byte("ok")} // "end" 3B 逐字节 @0xd5056d-0xd50572（0x6e65/0x64）；"ok" 2B @0xd5058d（0x6b6f）；Event 装配 @0xd5059e-0xd50609；chansend1 @0xd50625——终态事件无条件发送
	if err == nil {                                                   // 0xd50632 TEST RCX → 0xd50a89
		cancel()      // 0xd50ab1 CALL RAX（武装标志清零 @0xd50a9e）
		return nil, 0 // [RSP+0x208]=0 @0xd50a92
	}
	msg := err.Error()                                                        // itab fun[0]=Error 间接 @0xd50647
	if strings.Index(msg, http.StatusText(http.StatusTooManyRequests)) >= 0 { // 0x1ad @0xd50659 → StatusText 0x7b6660 @0xd50660；Index 0x515200 @0xd50680
		log.Error(c, fmt.Sprintf("%s gpu busy", modelType), err.Error()) // 格式串 11B@0x10f9367；Sprintf @0xd506e0；Error 再调 @0xd50709；EDI=2 @0xd507d6
		cancel()                                                         // 0xd5089b CALL RAX（先 cancel 后构造错误——asm 0xd50888 区直证）
		return errors.New(err.Error()), 10143                            // Error 三调 @0xd507ef；callers @0xd50801；0x279f @0xd5087c——GPU 过载分类
	}
	if strings.Index(err.Error(), "context canceled") < 0 { // 0xd508e0 Index（16B @0x10fde88）；Error 再调 @0xd508d2
		log.Error(c, "request 360so err:", err.Error()) // 串头 0x1af4330→18B "request 360so err:"；Error 三调 @0xd509bb；EDI=2 @0xd509a2
	}
	cancel()                              // 0xd50a66 CALL RAX
	return errors.New(err.Error()), 10141 // Error 四调 @0xd508d2 区（源级重调直证）；callers @0xd509cd；0x279d @0xd50a47——默认分类（context canceled 静默路径同码）
}

// GetResultNotStream 前插入边界（GetResult 族 decl 序：64/90/149/196/233 + client.go:31/37/43
// 折叠件已全部落码；本注释仅为登记定位锚，无源码语义）。

// Reconstruction of FUNC-0xd51d00 (P06-B19) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:265。so 模型非流式对话主路径（1211 指令/7102B 槽位；判定全链见头注判 6，
// 逐项 asm 独立复核）：路由解析 getDomain（空→10140）→ api 拼接 → GetModelConfig err 透传 →
// 超时键 so_model_not_stream_timeout（缺省 600）→ mod_glm 替换链（序与 GetResult 不同——
// GetModelConfig→GetCnf→替换，asm 0xd51f6a/0xd51ffa/0xd52120 直证）→ backoff.RetryNotify
// 单次执行（func1 HTTP op）→ 错误分类 429→10143/canceled 免日志/其余→10141 → Unmarshal
// SoModelNotStreamResponse（err→10142）→ RealPrefixCacheLength 钳制 → Output 规整循环
// （assistant+Delta.Content；空/非法 utf8 打点）→ agent 五名表 Choices 替换 → token 双指标 →
// reply 重组（Usage 五值）→ token 四键 → Marshal 返回。
// errno（asm 立即数亲手换算）：0x279c=10140（路由缺失——本函数无此出口：asm 全文零 0x279c
// 装载，getDomain domain 空时 api="?model="+modelType 直落 GetModelConfig——与 GetResult
// 分叉，E2 直证）、0x279f=10143 @0xd527d4、0x279d=10141 @0xd52961、0x279e=10142 @0xd52dbe。
func (r *repo) GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
	log.NewLogger(c).Info("get so model params:", string(modelParam)) // NewLogger @0xd51d6b；串头 0x1af4300→20B；Info EDI=2 @0xd51df4
	domain, path := r.getDomain(c, "so_model", modelType)             // 0xd51e25 CALL 0xd4f380
	api := domain + "?model=" + modelType                             // 0xd51e74 concatstring3（"?model=" 7B @0x10f4270）——domain 空时零串拼接直落（无 10140 出口，头注判 6）
	if path != "" {                                                   // 0xd51e81 TEST RSI
		api = domain + path + "?model=" + modelType // 0xd51ec0 concatstring4
	}
	c.Set("dst_url", api)                                        // 键 7B@0x10f4231；Set @0xd51f07
	modelConfig, err, _ := r.admManageApi.GetModelConfig(c, api) // 0xd51f2a duffzero 320B + 0xd51f6a CALL RDX + duffcopy ×2
	if err != nil {                                              // 0xd51fb6 TEST RAX；0xd51fb9 JNZ 0xd52dcf
		return nil, err, 0 // 0xd52dcf-0xd52de7：RawMessage 零值 + err 透传
	}
	innerModelType := modelType       // 默认
	if modelConfig.InnerModel != "" { // 0xd5205b TEST RCX（InnerModel len）
		innerModelType = modelConfig.InnerModel // CMOVNZ @0xd52069/0xd52088
	}
	cfg, err := config.GetCnf() // 0xd51ffa CALL 0xd17160 + 双 duffcopy（GetCnf 先于替换链——与 GetResult 分叉）
	timeout := 600              // 0x258 @0xd52099/0xd520d1 双落点
	if err == nil {             // 0xd52094 TEST RAX
		if v, ok := cfg.TimeoutConfig["so_model_not_stream_timeout"]; ok && v >= 1 { // mapaccess2（0xf8c440）；键 27B @0x110d098 @0xd520b1；JG @0xd520cf
			timeout = v
		}
	}
	api = strings.Replace(api, modelType, innerModelType, -1) // 0xd52120 CALL 0x514980（R9=-1）
	if strings.Index(domain, "mod_glm") >= 0 {                // 0xd52151 CALL 0x515200（"mod_glm" @0x10f4277）
		if strings.Index(innerModelType, "-") >= 0 { // 0xd5218c CALL（"-" @0x1aedc60）
			api = strings.Replace(api, innerModelType, strings.Replace(innerModelType, "-", "_", -1), -1) // 0xd521d6/0xd52209
		}
	}
	apikeyShort := intid.ApiKeyShortString(c)            // 0xd1ad60 @0xd5222e
	log.NewLogger(c).Info("get so model api:", api)      // NewLogger @0xd52253；串头 0x1af4320→17B；Info EDI=2 @0xd522d4
	c.Set("real_model", modelType)                       // 键 10B@0x10f8222；Set @0xd5231b
	c.Set("proxy_model", innerModelType)                 // 键 11B@0x10f92ee；Set @0xd52360
	modelString := intid.ModelString(c)                  // 0xd1b120 @0xd52372
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd52435；模板 0x1b01f40（"Model Usage"）
		Times:  1.0,
		Api:    modelType,
		Module: "Model Usage",
		Method: modelString,
		Code:   0, // [RSP+0x5b8]=0 @0xd523ea（与 GetResult Model Usage Code=1 区分——asm 直证）
	})
	created := intid.CreatedInt(c)        // 0xd187e0 @0xd5244a
	requestId := intid.RequestIdString(c) // 0xd17720 @0xd52467
	start := time.Now()                   // 0x4d8300 @0xd52480 → [RSP+0x2b8/0x2b0/0x398]
	var res []byte                        // [RSP+0x3d0]=0 @0xd5249d + XMM15 清零（&res 传给 func1 捕获 +0x48）
	operation := func() error {
		// Reconstruction of FUNC-0xd538c0 (P06-B19) — evidence: analysis.md (E2/E3/E5); R-state: R06
		// repo_result.go:305。backoff.RetryNotify operation 闭包（365 指令/1979B 槽位；经
		// funcval @[RSP+0x5c0] 10 槽 ctx @0xd524ca-0xd52572 传入，RetryNotify 0xd2c960
		// @0xd5258a 以 funcval 间接首调 @0xd525af——主 goroutine 同步执行，StopBackOff 单次）。
		// 闭包捕获布局（父装配坐标→偏移）：+0x00 code=0xd538c0（LEA @0xd524d3）/+0x08 timeout
		// （@0xd524e2）/＋0x10/+0x18 api（@0xd5250a/0xd524fa）/+0x20/+0x28/+0x30 modelParam
		// （@0xd5253a/0xd5251a/0xd52522）/＋0x38/+0x40 c iface（@0xd5254a/0xd52552）/+0x48 &res
		// （LEA [RSP+0x3d0] @0xd52562）——10 槽 80B duffzero 0x474390。
		ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second)             // 0xd53961 CALL 0x53ea60（timeout 捕获 ×1e9 IMUL 内联）；武装标志 [RSP+0x37]=1 @0xd5396e
		req := httplib.NewBeegoRequestWithCtx(ctx, api, "POST")                                                  // 0xd5398d CALL 0xd08240（"POST" 4B @0x10e9ef7）
		req.Body([]byte(modelParam))                                                                             // convTslice @0xd539ac + 0xd539c3 CALL 0xd08580（[]byte 显式转换——RawMessage 定义类型不触 beego Body 的 case []byte 判定，openai 判 10 同口径；asm 0xf293e0 装箱类型直证）
		req.SetTransport(http.DefaultTransport)                                                                  // 全局 [0x22426d0/0x22426d8] → [req+0x58/0x60] @0xd539d6/0xd539f8（写屏障 0x473cc0——http.DefaultTransport 直写，与 openai modelTransport 分叉，头注判 7）
		req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"} // 0xd53a1a Canonical + [1]string 0xf4d800 + mapassign 0x417e60 @0xd53a6e
		req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("sid")] = []string{intid.RequestIdString(c)}    // 0xd53ac0 CALL 0xd17720 + 0xd53af4 Canonical（"sid" 3B @0x10e9ae7）+ mapassign @0xd53b65
		pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "so_model_not_stream"}                         // 0xd53bba/0xd53bd8 newobject（方法值 0xd257c0 + builder 0xff3100）；Module 19B @0x1102823
		req.AddFilters(pb.FilterChain)                                                                           // 内联体：[req+0x88/0x90/0x98] 读 @0xd53c5b-0xd53c6d + growslice 0x4556e0 @0xd53c8d + typedslicecopy 0x418c60 @0xd53ce0 + 写回 @0xd53cef-0xd53d30
		resp, err := req.Response()                                                                              // getResponse 0xd09920 @0xd53d37（Response() 单行包装内联）
		if err != nil {                                                                                          // 0xd53d40 TEST RBX
			cancel()   // 0xd54035 CALL RAX（[RSP+0x138] funcval）
			return err // 0xd54018-0xd54052：err 值直传透传
		}
		if resp.Body == nil { // 0xd53d4d TEST RDX（[resp+0x40]）
			cancel()                                                             // 0xd53ffd CALL RCX
			return fmt.Errorf("body empty:%s", http.StatusText(resp.StatusCode)) // 0xd53f91 StatusText + 0xd53fd8 Errorf（13B 格式串 @0x10fb445）
		}
		if resp.StatusCode != 200 { // 0xd53d5f CMP [resp+0x10],0xc8
			resp.Body.Close()                                                            // 0xd53efc CALL RCX=[Body.tab+0x18]（fun[0]=Close 直调非 defer）
			cancel()                                                                     // 0xd53f72 CALL RCX
			return fmt.Errorf("http code not 200: %s", http.StatusText(resp.StatusCode)) // 0xd53f07 StatusText + 0xd53f4d Errorf（21B @0x1105125）
		}
		defer func() { // FUNC-0xd54080（func1.1，repo_result.go:328，22 指令/96B 槽位——open-coded defer
			// 注册：funcval 槽 [RSP+0x118]={0xd54080, Body.tab, Body.data} @0xd53d84-0xd53dab，
			// 两条 ReadAll 出口内联直调（0xd53e7b/0xd53ec8 CALL RAX）；panic 帧簿记
			// [R14+0x20] 形态（头注判 11）。闭包体：Body.Close itab CALL @0xd540a3。
			resp.Body.Close() // 0xd54097-0xd540a3：捕获 [RDX+8]/[RDX+0x10] → fun[0] CALL
		}() // defer#2 @0xd53db3（标志位 [RSP+0x37]=3）
		podIp := resp.Header.Get("infer_pod_ip") // 0xd53dcb CALL 0x73ebc0（MIMEHeader@resp+0x38；键 12B @0x10f9dd1——fork 特有响应头，与 func1 SSE 侧 Comment 同源面）
		c.Set("infer_pod_ip", podIp)             // convTstring @0xd53dd0 + Set（itab fun@0x170）@0xd53e00
		body, err := io.ReadAll(resp.Body)       // convI2I io.Reader 0xfa5aa0 @0xd53e20 + ReadAll 0x481b20 @0xd53e2d
		res = body                               // 写回父帧 res []byte 三词（捕获 &res +0x48；写屏障 @0xd53e47-0xd53e5f）
		cancel()                                 // 0xd53e8d/0xd53eda CALL RAX（两条 ReadAll 出口统一）
		return err                               // ReadAll err 透传（nil 或读错误，驱动上层 10141/10143 分类）
	}
	err = backoff.RetryNotify(operation, &backoff.StopBackOff{}, nil) // 0xd5258a CALL 0xd2c960（policy itab 0x1afc4e0 @0xd5257c + zerobase @0xd52583；notify=nil @0xd52572 XOR EDI）
	if err != nil {                                                   // 0xd5258f TEST RAX
		msg := err.Error()                                                        // itab fun[0] 间接 @0xd525af
		if strings.Index(msg, http.StatusText(http.StatusTooManyRequests)) >= 0 { // 0xd525c6 StatusText（0x1ad）+ 0xd525e1 Index
			log.Error(c, fmt.Sprintf("%s gpu busy", modelType), msg) // 0xd52640 Sprintf（"%s gpu busy" 11B @0x10f9367）；EDI=2 @0xd52736
			return nil, errors.New(msg), 10143                       // callers @0xd52761；0x279f @0xd527d4
		}
		if strings.Index(msg, "context canceled") < 0 { // 0xd52807 Index（16B @0x10fde88）
			log.Error(c, "get so model not stream error:", msg) // 串头 0x1af4350→30B "get so model not stream error:"；EDI=2 @0xd528c4
		}
		return nil, errors.New(msg), 10141 // callers @0xd528ef；0x279d @0xd52961——默认分类（canceled 静默同码）
	}
	c.Set("model_cost", time.Now().Sub(start).Milliseconds()) // Now @0xd52972 + Sub(start) @0xd5298f + 魔除 + convT64 @0xd529b8；键 10B@0x10f820e；Set @0xd52c3c 区（asm 0xd529ea CALL RDX）
	prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{   // Wrapper @0xd52a0e；CALL 0xcf9c60 @0xd52ac3
		Time:   time.Now().Sub(start), // 二次 Sub @0xd52a09
		Api:    modelType,             // @0xd52a41-0xd52a59
		Module: "Not Stream Res",      // 14B @0x10fc2a1 ELF 直读
		Method: apikeyShort,           // @0xd52a7c-0xd52a94
	})
	response := &so_model_entity.SoModelNotStreamResponse{} // newobject 0x106a120 @0xd52acf
	if err := json.Unmarshal(res, response); err != nil {   // 0xf1d460 @0xd52b04；JNZ @0xd52b0c → 0xd52c25
		log.Error(c, "unmarshal so model not stream response err", err.Error(), string(res)) // 串头 0x1af4360→42B；EDI=3 @0xd52d20
		return nil, errors.New(err.Error()), 10142                                           // Error 二调 @0xd52d39；callers @0xd52d4b；0x279e @0xd52dbe
	}
	if response.InputTokenNum < response.RealPrefixCacheLength { // +0x30 vs +0x58 @0xd52b20
		response.RealPrefixCacheLength = response.InputTokenNum // 钳制 @0xd52b26
	}
	if len(response.Output) == 0 && !util.ContextIsNil(c) { // +0x08 TEST @0xd52b2a + 0xd52b45 CALL 0xd174c0
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd52bf9
			Times:  1.0,
			Api:    modelType,
			Module: "Empty Content", // 13B @0x10fb438
			Method: apikeyShort,
			Code:   0,
		})
	}
	var choices []openai_model_entity.OpenaiNotStreamResponseChoices // 追加式（growslice elem 144B）——nil 起始 @0xd52c15 区四寄存器清零
	for _, out := range response.Output {                            // 0xd52e40 区循环（CMP RAX,R12 JGE 0xd53134）
		elem := openai_model_entity.OpenaiNotStreamResponseChoices{ // 栈 144B duffzero 0x474379 @0xd52e8a（elem 基 @RSP+0x610）
			Message: openai_model_entity.OpenaiMessage{ // 0xd52e9f/0xd52ea6/0xd52eae Role="assistant" 9B @0x10f6ffe；0xd52ebf/0xd52ec6/0xd52ece Content=any{string 0xf3a4c0, out}
				Role:    "assistant",
				Content: out,
			},
		}
		choices = append(choices, elem) // growslice 0x4556e0（0x1042320）@0xd52f0f + wbMove 0x418b20 @0xd52f62 + duffcopy 0x4746c2 @0xd52faa
		if len(out) == 0 {              // 0xd52fc0 TEST RDX
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd53067
				Times:  1.0,
				Api:    modelType,
				Module: "Empty Content", // 13B @0x10fb438
				Method: apikeyShort,
				Code:   0,
			})
		}
		if !utf8.ValidString(out) { // 0xd53080 CALL 0x4857a0；JNZ 0xd52de8 跳过
			prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd5312a
				Times:  1.0,
				Api:    modelType,
				Module: "Error Content", // 13B @0x10fb42b
				Method: apikeyShort,
				Code:   0,
			})
		}
	}
	if modelType == "360GPT_S2_V10_AGENT" || modelType == "360GPT_S2_V10.1_AGENT" || // memequal ×5 @0xd53162/0xd531c0/0xd53216/0xd5326c/0xd532c2（同 func1 五名表）
		modelType == "360gpt-turbo-32k-agent" || modelType == "360gpt-pro-4k-agent" || modelType == "360gpt-pro-8k-agent" {
		if response.Choices != nil && len(response.Choices) > 0 { // 0xd532f3-0xd53303 三判（array/tab/len @+0x40/0x48/0x50）
			choices = response.Choices // 整表替换 @0xd53321-0xd53331（三字组回写）
		}
	}
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // #1 CALL 0xcf9940 @0xd53400；模板 0x1b01f00（"Token Usage NotStream" 21B @0x1105110）
		Times:  float64(response.InputTokenNum), // +0x30 CVTSI2SD @0xd53347
		Api:    modelType,
		Module: "Token Usage NotStream",
		Method: apikeyShort,
		Code:   1, // @0xd533c9
	})
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // #2 CALL 0xcf9940 @0xd534d5
		Times:  float64(response.OutputTokenNum), // +0x38 CVTSI2SD @0xd5341b
		Api:    modelType,
		Module: "Token Usage NotStream",
		Method: apikeyShort,
		Code:   0, // @0xd534a5
	})
	var inputMessage []byte
	if s := intid.ParamMessageOuterString(c); s != "" { // 三调形态 @0xd534ea/0xd5350c/0xd53546（编译器零 CSE，报告未决 2）
		if json.Valid([]byte(s)) { // 0xd53525 CALL 0x52b3a0
			inputMessage = []byte(s) // 0xd53553 stringtoslicebyte @0xd53520 区
		}
	}
	var datasets []byte
	if s := intid.ResponseDatasetsInfoString(c); s != "" { // 双调 @0xd53580/0xd535a2
		datasets = []byte(s) // 0xd535af stringtoslicebyte
	}
	reply := openai_model_entity.OpenaiNotStreamResponse{ // 栈 160B duffzero 0x474374 @0xd5360a + 逐槽装配 @0xd53613-0xd53727
		Choices: choices,                     // +0x00..0x10（@0xd53653-0xd5367b）
		Created: created,                     // +0x18（捕获 @0xd53613）——无响应 Id 拼接/无 resp.Created 透传（asm 全文零 "|" 与 +0x20 resp 读——头注判 6 分叉直证）
		Id:      requestId,                   // +0x20（捕获 @0xd53623-0xd5363b）
		Model:   intid.RequestModelString(c), // 0xd17960 @0xd535e0 → +0x30（@0xd53643-0xd5364b）
		Usage: openai_model_entity.OpenaiNotStreamResponseUsage{ // 头注判 6：asm 五槽装配 @0xd53683-0xd53727——cache 对按交付面字段表落位
			CompletionTokens:      response.OutputTokenNum,                                 // +0x50（@0xd5368b）
			PromptTokens:          response.InputTokenNum,                                  // +0x58（@0xd53697）
			TotalTokens:           response.InputTokenNum + response.OutputTokenNum,        // +0x60（ADD @0xd536a7）
			PromptCacheHitTokens:  response.RealPrefixCacheLength,                          // +0x68（@0xd536b3；键串 prompt_cache_hit_tokens 23B @0x1107aa3 与 S14 c.Set 同串互证）
			PromptCacheMissTokens: response.InputTokenNum - response.RealPrefixCacheLength, // +0x70（SUB @0xd536c3）
		},
		Messages: json.RawMessage(inputMessage), // → +0x78（@0xd536cf-0xd536f7）
		Context:  json.RawMessage(datasets),     // → +0x90（@0xd536ff-0xd53727）；Object 不回填（零值）
	}
	if response.InputTokenNum > 0 { // +0x30 JLE @0xd53733 区
		c.Set("prompt_tokens", response.InputTokenNum) // 键 13B@0x10faed6；convT64 @0xd53733；Set @0xd53765
	}
	if response.OutputTokenNum > 0 { // +0x38 JLE @0xd53767 区
		c.Set("completion_tokens", response.OutputTokenNum) // 键 17B@0x10ff599；convT64 @0xd53773；Set @0xd537a5
	}
	if response.InputTokenNum+response.OutputTokenNum > 0 { // ADD @0xd537b3
		c.Set("total_tokens", response.InputTokenNum+response.OutputTokenNum) // 键 12B@0x10f9d71；convT64 @0xd537b7；Set @0xd537e9
	}
	if response.RealPrefixCacheLength > 0 { // +0x58 JLE @0xd537eb 区
		c.Set("prompt_cache_hit_tokens", response.RealPrefixCacheLength) // 键 23B@0x1107aa3；convT64 @0xd537f7；Set @0xd5382c
	}
	replyJson, _ := json.Marshal(reply) // convT 0x40fac0 @0xd53840 + Marshal 0x521c60 @0xd5384f（err 丢弃）
	return replyJson, nil, 0            // RDI/RSI/R8 全零 @0xd53854-0xd53858（err=nil 码=0）
}

// GetModerationResult 前插入边界（GetResultNotStream 族 decl 序：265/305/328 已落码；
// 本注释仅为登记定位锚，无源码语义）。

// Reconstruction of FUNC-0xd540e0 (P06-B19) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:442。内容审核模型调用（318 指令；判定链头注判 8）：无 GetModelConfig/mod_glm/
// 超时配置表——固定 20s/180s 双超时常量；响应不解析整体 RawMessage 透传。
// errno：0x27b2=10162 @0xd54761（Bytes 错误路径，code.go:76 在案）。
func (r *repo) GetModerationResult(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int) {
	log.NewLogger(c).Info("get moderation result params:", string(modelParam)) // NewLogger @0xd54140；串头 0x1af4370→29B；slicebytetostring @0xd5418f + convTstring @0xd54194；Info EDI=2 @0xd541c8
	domain, path2 := r.getDomain(c, "so_model", modelType)                     // 0xd541f9 CALL 0xd4f380（"so_model" 8B @0x10f5b77）
	api := domain + "/360?model=" + modelType                                  // 0xd54242 concatstring3（"/360?model=" 11B @0x10f9372 ELF 直读）
	if path2 != "" {                                                           // 0xd5424c TEST（getDomain 第二返回值——恒 "" 死路径形态，报告未决 1 如实保留分支）
		api = domain + path2 + "?model=" + modelType // 0xd54285 concatstring4（"?model=" 7B @0x10f4270）
	}
	c.Set("real_model", modelType)                                                                           // 键 10B@0x10f8222；convTstring @0xd542a7；Set @0xd542d9
	log.NewLogger(c).Info("get moderation result api:", api)                                                 // NewLogger @0xd542eb；串头 0x1af4380→26B；Info EDI=2 @0xd54369
	req := httplib.NewBeegoRequestWithCtx(context.Background(), api, "POST")                                 // backgroundCtx itab 0x1b007b0 + zerobase @0xd54370-0xd54377；0xd08240 @0xd54398——无 WithTimeout（超时走 SetTimeout，头注判 8）
	req.Body([]byte(modelParam))                                                                             // convTslice 0x40fdc0 @0xd543c0 + 0xd543d7 CALL 0xd08580（[]byte 显式转换，func1 HTTP op 同口径）
	req.GetRequest().Header[textproto.CanonicalMIMEHeaderKey("Content-Type")] = []string{"application/json"} // req 链 [req+0x10]+0x38 @0xd543e4-0xd543ec + Canonical 0x741300 @0xd54402 + [1]string 0xf4d800 @0xd54420 + mapassign 0x417e60 @0xd54460
	req.SetTimeout(20*time.Second, 180*time.Second)                                                          // 判 8：beego SetTimeout 双字段 setter 内联——常量 0x4a817c800（20s）@0xd544a3 → setting.ConnectTimeout [req+0x38] @0xd544b5 + 0x29e8d60800（180s）@0xd544b9 → ReadWriteTimeout [req+0x40] @0xd544c3（openai 嵌入族判 12b 同口径落码）
	pb := &httplib_filter.PrometheusBuilder{Api: api, Module: "moderation_result_not_stream"}                // newobject 方法值 0xfd9fe0 @0xd544da + builder 0xff3100 @0xd544f8；Module 28B @0x110e873 @0xd54534
	req.AddFilters(pb.FilterChain)                                                                           // 内联体：[req+0x88/0x90/0x98] 读 @0xd54576-0xd54590 + growslice 0x4556e0 @0xd545b3 + typedslicecopy 0x418c60 @0xd54607 + 写回 @0xd5460c-0xd5465d
	rst, err := req.Bytes()                                                                                  // 0xd0a560 @0xd54664
	if err != nil {                                                                                          // 0xd54669 TEST RDI
		log.Error(c, "get moderation result api err", err.Error())           // 串头 0x1af4390→29B；Error 二调 @0xd54698；EDI=2 @0xd54733
		return rst, errors.Wrap(err, "get moderation result api err"), 10162 // Wrap 0xa57240 @0xd54751（msg 29B @0x110fe9d）；0x27b2 @0xd54761——错误时仍回传原始字节（0xd54738/0xd5473d 区装载）
	}
	return rst, nil, 0 // 0xd5477d-0xd54784：RDI/RSI/R8 全零；RAX/RBX/RCX 保持 Bytes 返回的 rst 三词
}
