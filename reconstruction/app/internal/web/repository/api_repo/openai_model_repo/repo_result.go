// Reconstruction of app/internal/web/repository/api_repo/openai_model_repo
// — MOD-022（P07-B37 首波实施轮，传输/助手族 7 函数 + Repo 接口/repo 载体包骨架类型面，
// repos 业务层放量批第四例）。深度 R02..R06：真实源码实现 + 包级真实行为测试（repo_result_test.go）。
// 本波后续波次将在同一文件续建（函数-波次规划见文件尾注释块）。
//
// 语义依据（P06-B17 五件套，逐函数坐标见各函数头注释）：
//
//	analysis/function_reports/FUNC-0xd33ae0, FUNC-0xd33ba0, FUNC-0xd33d80, FUNC-0xd33f40,
//	FUNC-0xd36e80, FUNC-0xd375c0, FUNC-0xd40920/
//	    {analysis.md, disassembly.asm, metadata.json, evidence.json, pseudocode_ghidra.c}
//
// 函数序（DWARF decl 行号序，与原源文件布局一致）：glob..func1:50 / init:57 /
// hostsFirstDialContext:62 / lookupLocalHosts:73 / getDomain:107 / GetResult:122 /
// getFreeEndpoint:288 / removeImageMarkdown:338 / GetResultNotStream:350 /
// GetEmbeddingResult:525 / GetImagesGenerationsResult:561 / UploadFile:598 / ListFiles:651 /
// RetrieveFile:690 / DeleteFile:727 / RetrieveFileContent:764（含各闭包 decl 行见尾注释块）。
//
// ── 关键判定（报告逐条落实+ELF 直读勘误）─────────────────────────────────────────
//
//  1. Repo 接口方法集全量直证：goresym Types VA 0x1021ac0 Interface Reconstructed（9 业务方法
//     + i()）+ go:itab.*repo,Repo @0x1b06ae8（ELF .rodata 直读：inter=0x1021ac0/type=0x1076700，
//     fun[0..8]=DeleteFile/GetEmbeddingResult/GetImagesGenerationsResult/GetResult/
//     GetResultNotStream/ListFiles/RetrieveFile/RetrieveFileContent/UploadFile 字母序逐项，
//     fun[9]=0x4101a0 runtime.unreachableMethod=i() 空方法链接器置换——源码落 i()，与 B35
//     sensitive_word_repo 同形）。方法签名参数名 = 各函数 Ghidra 伪码头 DWARF 原型直读
//     （fileId/purpose/modelType/modelParam/replySig/replyChan/fileInfo/fileHeader）。
//     缩口披露：GetEmbeddingResult（0xd3aea0，(c,model,input)→bert_model_entity.
//     OpenaiEmbeddingsResponse，DWARF 原型 ：525 直证）因 bert_model_entity 包未交付、签名面
//     类型不可引用，暂不入本接口声明；交付该包的波次随批补入第 9 方法，并在全方法齐后补
//     `var _ Repo = (*repo)(nil)` 编译期断言（本波不预支）。
//
//  2. repo 载体双字段：goresym Types VA 0xff2f20 Struct（cache cache.Repo @0x00 /
//     admManageApi adm_manage_api_repo.Repo @0x10）；getDomain asm [r+0x10]/[r+0x18] 接口双字
//     读取互证（0xd33f7f/0xd33f83）。admManageApi 类型跨包接口含未导出 i()，赋值方需实现
//     adm 全方法集（adm_manage_api_repo 已交付面）。构造函数不在 37 函数内亦无独立符号（nm
//     穷举）：注册期构造被编译器整体内联（B35 判 3 同形缺口），如实登记不编造；测试以包内
//     字面量 &repo{} 构造（等价形态）。
//
//  3. defaultDialer ELF 静态直读（勘误报告推断 B）：nm -S 直证包级符号 @0x2242168 尺寸 8B
//     （指针形态 *net.Dialer），指向 .data 静态结构 @0x2253840——Timeout@+0x00=30000000000
//     （30s）、KeepAlive@+0x40=30000000000（30s），FallbackDelay@+0x38=0，其余字段全零
//     （ELF 字节直读）。字段身份以二进制自身 DWARF 为权威（debug/dwarf 提取 net.Dialer
//     112B：FallbackDelay@+0x38、KeepAlive@+0x40、mptcpStatus@+0x68，go1.21.5 相符）。
//     即 var defaultDialer = &net.Dialer{Timeout: 30s, KeepAlive: 30s} 静态合成初始化：
//     零代码路径（init 仅 16 指令只写 modelTransport 互证），链接器落 .data。
//     报告面「初值应为零值 Dialer——推断 B，未逐字段核验」按 ELF 直读修正；
//     复核 P1 勘误：初版将 +0x40 的 30s 误判作 FallbackDelay（按非二进制源的字段序推断），
//     KeepAlive 才是 +0x40 字段——已按 DWARF 修正落码与测试。
//
//  4. init（FUNC-0xd40920）/glob..func1（FUNC-0xd33ae0）= 包级 var 装配对：源码形态
//     `var modelTransport = func() *http.Transport {...}()`——编译器将闭包编为 glob..func1
//     （decl :50）、将赋值编入 init（decl :57，合并 init 体恰为 CALL 闭包+写屏障存全局 16 指令，
//     0xd4092a/0xd4094b）。显式空 init() 与纯 var 装配在 asm 上不可区分（合并后体相同），
//     源码按 var 装配落码（MOD-008 log.go:79 init/包级 var 载体拆分形态先例），不编造空 init。
//     闭包语义三方一致（asm+伪代码+ELF funcval）：Clone DefaultTransport（itab 断言 0x1af7200，
//     失败 panicdottypeI 0xd33b8a）→ tls.Config{InsecureSkipVerify:true}（newobject 0x10c5320，
//     [t+0xa0]=1）→ DialContext=hostsFirstDialContext（静态 funcval 0x19c1270 ELF .rodata 直读
//     内容=0xd33ba0，无捕获）。产物 modelTransport @0x2262b38（nm B）由 GetResult @0xd347b0
//     每请求读取（后续波次消费点）。
//
//  5. getDomain scene 死参（E2 直接观察，报告未决 1 如实落码）：入口仅 spill RAX/RBX/RCX/R8/R9
//     （0xd33f52-0xd33f6b），第 3 参 scene（RDI/RSI）全程零读取；路由外层键=第 4 参 modelType
//     （mapaccess2 键 [RSP+0x60/0x68]）。四个调用点传入的 scene 静态串（openai_model/so_model）
//     在编译产物中被丢弃——源码意图（按 scene 分组）与编译行为（按 modelType 键）分叉，函数
//     签名按 DWARF 原型保留 scene 形参，登记 issue 跟踪（P09 数据映射确认 GetModelRoute 键空间）。
//     intid.ApiKeyString 双调用点（0xd33fd5/0xd34002）+ mapaccess1 双查找——编译器未缓存，
//     源码逐点调用形态如实保留（UniSensitive AppString 双调用点同形先例）。
//
//  6. getFreeEndpoint（1856B，本波最复杂）：①JSON 往返借局部 rateLimitCfg
//     map[string]struct{ApiUrl string `json:"api_url"`}（匿名结构 tag 由 Ghidra 类型名直证
//     `struct_{_ApiUrl_string_"json:\"api_url\""_}`），map 为调用栈局部（内联 makemap+fastrand
//     hash0 实证），非跨调用缓存；②配置源 GetCnf().OpenaiResource[modelType] 缺省 "default"
//     键（configs.OpenaiResourceCfg 112B 与 openai_model_entity.ApiKeyBaseUrl 112B 逐字段同
//     布局同 JSON tag——Marshal 产物可被 []ApiKeyBaseUrl 反序列化，E5 双源）；③oneapi 渠道过滤
//     （len==6 CMP 先行+memequal）按 OrganizationId mapassign_faststr 去重（runtime.wbMove 112B 静态类型特化——复核 P3 符名勘误）；④
//     选择循环 mapiterinit 后单元素直落（无 mapiternext、无回跳——break 编译形态），选中值
//     ApiBase 空回退 OrganizationId；⑤rand.Intn(2) 在选中渠道 ApiKey 切片随机取一条——
//     len(ApiKey)<2 时 panicIndex（0xd37528 JNC 0xd3756b）：len=0 恒 panic、len=1 五成概率
//     （报告风险点/P10 候选，测试以 recover 钉扎 len=0 恒 panic 面）；⑥maxToken 第 4 参全程
//     未消费（E2：R8 无 spill/读取）——预留参数如实保留。Quota/Tpm/Rpm/ContentFilter 字段
//     随 JSON 往返携带但零消费——"空闲度" 判定未实现，仅随机选键（报告未决 2 如实登记）。
//
//  7. lookupLocalHosts：/etc/hosts 路径串 ELF 直读（0x10f7fb6/10）；逐行 Split("\n")（genSplit
//     sepSave=0 n=-1 形态）→ TrimSpace → 空行/首字节 '#'(0x23) 跳过 → Index("#") 行内注释
//     截断（越界 panicSliceAlen 为编译器守卫，静态不可达）→ Fields → 字段数>1 时对除首列外
//     全别名 EqualFold 匹配，命中返回首列（IP）。大小写不敏感=hosts 语义。
//
//  8. hostsFirstDialContext：SplitHostPort 错误→defaultDialer 直拨原地址（0xd33bed JNZ
//     0xd33ceb）；hosts 命中改写 addr：IndexByte(ip,':')<0（0x3a 立即数）→ concatstring3(ip,
//     ":",port)，含冒号（IPv6 字面量）→ concatstring4("[",ip,"]:",port)（"["@0x1aedc68 1B、
//     "]:"@0x10e8e3f 2B，ELF 直读）。defaultDialer.DialContext 方法值调用（0x55e240）两处
//     （0xd33ce0 命中/改写路径、0xd33d20 错误路径）。
//
//  9. removeImageMarkdown：正则模式 ELF 直读 `!\[.*?\]\(.*?\)`（0x10fd824/15）；每次调用
//     重新 MustCompile（非包级缓存正则——功能正确、重复编译开销，性能观察如实登记）；替换串
//     零串；三段清洗=完整图片语法删除 + 残留 "![" 两字节前缀（0x5b21 小端立即数，len>=2 先行）
//     切除 + 残留 "!"（0x21）单字节前缀切除；panicSliceB 两处为编译器下标守卫（len 已先判，
//     静态不可达）。GetResultNotStream @0xd3a2eb 唯一入边（后续波次消费点）。
//
// ── §12 注记：本文件无凭据形字面量、无内网地址字面量。"/etc/hosts" 为系统配置路径非内网
// 端点；"oneapi"/"default" 为渠道/路由键业务字面量；正则/日志文案全量 ELF 直读入源。
//
// 依赖：app/internal/pkg/{cache,config,intid,log}、app/internal/web/repository/api_repo/
// {adm_manage_api_repo,openai_model_repo/openai_model_entity}、app/pkg/r3labs/sse（Repo 签名
// 面，MOD-038 已交付）、gin-core（DEP-082 类型面）、go-lego pkg/env（B35 判 6a 同机制）、
// 标准库 net/net-http/crypto-tls/encoding-json/math-rand/mime-multipart/os/regexp/strings/time。
// go.mod/go.sum 零改动；不新增任何第三方依赖。
package openai_model_repo

import (
	"context"
	"crypto/tls" // glob..func1（tls.Config newobject 0x10c5320 直证）
	"encoding/json"
	"math/rand" // getFreeEndpoint rand.Intn(2) 0x671c20
	"mime/multipart"
	"net"      // hostsFirstDialContext DialContext 0x55e240/SplitHostPort 0x571620；defaultDialer
	"net/http" // glob..func1 Clone 0x7bbaa0/DefaultTransport 0x22426d0
	"os"       // lookupLocalHosts ReadFile 0x4f6520
	"regexp"   // removeImageMarkdown MustCompile 0x61b740
	"strings"  // IndexByteString 0x407c80/genSplit 0x511740/TrimSpace/Index/Fields/EqualFold
	"time"     // defaultDialer 30s 静态初值（ELF 30000000000 直读）

	"app/internal/pkg/cache"
	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"           // getDomain env.active 全局（头注判 5 兜底键）
)

// Repo — OpenAI 模型上游服务仓储接口（goresym Types VA 0x1021ac0 Interface Reconstructed
// 全量直证；itab @0x1b06ae8 fun[0..9] 字母序逐项+fun[9]=unreachableMethod）。
// 签名面 = 各函数 Ghidra 伪码头 DWARF 原型（参数名逐一亲读）。GetEmbeddingResult 缩口披露
// 见头注判 1（bert_model_entity 未交付，交付批补入）；i() 未导出密封标记。
type Repo interface {
	DeleteFile(c gin_core.Context, fileId string) (json.RawMessage, error, int)
	GetImagesGenerationsResult(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)
	GetResult(c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int)
	GetResultNotStream(c gin_core.Context, modelType string, modelParam json.RawMessage) (json.RawMessage, error, int)
	ListFiles(c gin_core.Context, purpose string) (json.RawMessage, error, int)
	RetrieveFile(c gin_core.Context, fileId string) (json.RawMessage, error, int)
	RetrieveFileContent(c gin_core.Context, fileId string) (json.RawMessage, error, int)
	UploadFile(c gin_core.Context, purpose string, fileInfo multipart.File, fileHeader *multipart.FileHeader) (json.RawMessage, error, int)
	i()
}

// repo — Repo 唯一实现（goresym Types VA 0xff2f20：cache.Repo @0x00 + adm_manage_api_repo.
// Repo @0x10，getDomain asm [r+0x10]/[r+0x18] 互证）。构造点缺口见头注判 2。
type repo struct {
	cache        cache.Repo
	admManageApi adm_manage_api_repo.Repo
}

// i() — 接口密封标记（itab fun[9]=runtime.unreachableMethod 0x4101a0：空方法从未被调用，
// 链接器置换直证；与 B35/B34 先例同形）。
func (r *repo) i() {}

// defaultDialer — hostsFirstDialContext 直拨器（nm -S @0x2242168 8B 指针 → .data 静态结构
// @0x2253840：Timeout@+0x00=30s + KeepAlive@+0x40=30s，FallbackDelay@+0x38=0，其余全零——
// 头注判 3 ELF 直读+二进制自身 DWARF 字段身份勘误报告推断 B；复核 P1 勘误详见头注）。
var defaultDialer = &net.Dialer{
	Timeout:   30 * time.Second, // +0x00 = 30000000000（ELF 直读）
	KeepAlive: 30 * time.Second, // +0x40 = 30000000000（ELF 直读；DWARF 字段身份，复核 P1 勘误）
}

// modelTransport — OpenAI 模型出站共享 RoundTripper（nm B @0x2262b38）：克隆 DefaultTransport
// 并关闭 TLS 证书校验（内网/私有化自签场景）+ 注入 hosts 优先拨号。Reconstruction of
// FUNC-0xd33ae0 (P06-B17) — evidence: analysis.md (E1/E5); R-state: R06，repo_result.go:50
// （包级 var 初始化闭包 glob..func1，无捕获，funcval 0x19c1270 静态直读）。init
// （FUNC-0xd40920，repo_result.go:57）为编译器生成的本 var 装配（CALL 0xd33ae0 @0xd4092a +
// 写屏障存 0x2262b38 @0xd4094b，头注判 4）。
var modelTransport = func() *http.Transport {
	t := http.DefaultTransport.(*http.Transport).Clone()      // 0xd33af2 断言（itab 0x1af7200）+ 0xd33b0c CALL Clone；失败 0xd33b8a panicdottypeI
	t.TLSClientConfig = &tls.Config{InsecureSkipVerify: true} // 0xd33b16 LEA 0x10c5320 + 0xd33b20 newobject + 0xd33b25 MOV byte [RAX+0xa0],0x1
	t.DialContext = hostsFirstDialContext                     // 0xd33b65 funcval 0x19c1270 → 0xd33b6c MOV [RCX+0x80]
	return t
}()

// Reconstruction of FUNC-0xd33ba0 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06
// repo_result.go:62。/etc/hosts 优先拨号（93 指令）：modelTransport.DialContext 注入体——
// host:port 形目标先查本地 hosts 映射，命中改写为映射 IP（IPv6 加方括号）后直连，未命中/
// 解析失败保持原地址直连。私有化部署把模型域名固定到内网 IP 的地址改写层。
func hostsFirstDialContext(ctx context.Context, network string, addr string) (net.Conn, error) {
	host, port, err := net.SplitHostPort(addr) // 0xd33be5 CALL 0x571620
	if err != nil {                            // 0xd33bea TEST RSI(err.tab)；0xd33bed JNZ 0xd33ceb
		return defaultDialer.DialContext(ctx, network, addr) // 0xd33ceb 装载原三参 + 0xd33d20 CALL 0x55e240
	}
	if ip := lookupLocalHosts(host); ip != "" { // 0xd33c00 CALL 0xd33d80；0xd33c05 TEST RBX(len)——空串保持原 addr（0xd33c0a 区回载）
		if strings.IndexByte(ip, ':') < 0 { // 0xd33c37 CALL 0x407c80（':' 0x3a @0xd33c32）；0xd33c49 CMP [RSP+0x18],0
			addr = ip + ":" + port // 0xd33c87 区 → 0xd33ca9 concatstring3(nil,ip,":"@0x1aedc30,port)
		} else {
			addr = "[" + ip + "]:" + port // 0xd33c51 区 → 0xd33c80 concatstring4(nil,"["@0x1aedc68,ip,"]:"@0x10e8e3f,port)
		}
	}
	return defaultDialer.DialContext(ctx, network, addr) // 0xd33cae MOV RDX,[0x2242168] + 0xd33ce0 CALL 0x55e240
}

// Reconstruction of FUNC-0xd33d80 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06
// repo_result.go:73。/etc/hosts 本地映射解析（113 指令）：逐行解析跳过空行/注释行、按 # 截断
// 行内注释，字段数≥2 时对除首列外所有别名 EqualFold 匹配，命中返回首列 IP，否则空串。
func lookupLocalHosts(host string) string {
	data, err := os.ReadFile("/etc/hosts") // 0xd33da3 LEA 0x10f7fb6/10（ELF 直读）+ 0xd33daf CALL 0x4f6520
	if err != nil {                        // 0xd33db4 TEST RDI；0xd33db7 JNZ 0xd33dee
		return "" // 0xd33dee 双零串
	}
	for _, line := range strings.Split(string(data), "\n") { // 0xd33dc1 slicebytetostring + 0xd33de0 genSplit（sep "\n"@0x1aed8f8、sepSave=0、n=-1）
		s := strings.TrimSpace(line) // 0xd33e2b CALL 0x514780
		if s == "" || s[0] == '#' {  // 0xd33e30 TEST RBX(len==0) / 0xd33e3c CMP byte [RAX],0x23
			continue // 0xd33e44 JNZ 0xd33df8 下一行
		}
		if idx := strings.Index(s, "#"); idx >= 0 { // 0xd33e50 LEA 0x1aede18 + 0xd33e60 CALL 0x515200；0xd33e65 TEST RAX
			s = s[:idx] // 0xd33e6a-0xd33e7e 守卫（越界 0xd33f16 → 0xd33f19 panicSliceAlen）
		}
		fields := strings.Fields(s) // 0xd33e86 CALL 0x511a00
		if len(fields) > 1 {        // 0xd33e8b CMP RBX,2；JL 下一行
			for i := 1; i < len(fields); i++ { // 0xd33ed0 CMP RCX,RSI(=len-1 归一)；0xd33ed3 JGE 外层
				if strings.EqualFold(fields[i], host) { // 0xd33efa CALL 0x514f80（fields[i]=RAX/RBX、host=RCX/RDI）
					return fields[0] // 0xd33f04-0xd33f10 首列返回
				}
			}
		}
	}
	return "" // 0xd33eab 外层耗尽
}

// Reconstruction of FUNC-0xd33f40 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06
// repo_result.go:107。模型路由域解析·私有化门（92 指令）：非私有化/GetModelRoute 错误/
// dependency[modelType] 未命中一律空串；命中组内先按请求 api-key 取域名（空则退回环境名
// env.Active() 键）。scene 第 3 参编译期死值（头注判 5——按 DWARF 原型保留，asm RDI/RSI 零读取）。
func (r *repo) getDomain(c gin_core.Context, scene string, modelType string) string {
	if intid.IsPrivateBool(c) { // 0xd33f71 CALL 0xd1a0a0；0xd33f78 JZ 0xd33fb9 → ""
		dependency, err, _ := r.admManageApi.GetModelRoute(c) // 0xd33f7f/0xd33f83 [r+0x10]/[r+0x18] iface 双字；0xd33f87 MOV RDX,[RSI+0x28]=itab fun[2]；0xd33f95 CALL RDX
		if err == nil {                                       // 0xd33f97 TEST RBX(err.tab)；0xd33f9a JNZ 0xd33fb9
			if val, ok := dependency[modelType]; ok { // 0xd33fb0 mapaccess2_faststr（map[string]map[string]string 0xf8c5c0）键=[RSP+0x60/0x68]=第 4 参 modelType（scene 死参——头注判 5）
				if val[intid.ApiKeyString(c)] != "" { // 0xd33fd5 CALL 0xd1ab20（调用点 #1）+ 0xd33fec mapaccess1_faststr（0xf8c260）；0xd33ff1 CMP [RAX+8],0（v.len）
					return val[intid.ApiKeyString(c)] // 0xd34002 CALL 0xd1ab20（调用点 #2——编译器未缓存，逐点形态）+ 0xd34019 mapaccess1
				}
				return val[env.Active()] // 0xd3402e/0xd34035 env.active 全局 [0x2263160/0x2263168] + 0xd3403c [itab+0x28]=fun[2]；0xd34054 mapaccess1
			}
		}
	}
	return "" // 0xd33fb9 双零串（非私有化/错误/未命中三路汇入）
}

// Reconstruction of FUNC-0xd36e80 (P06-B17) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:288。oneapi 渠道端点/密钥选择器（339 指令，头注判 6 全链）：GetCnf.
// OpenaiResource[modelType]（缺省 "default" 键）→ 经局部 rateLimitCfg JSON 往返为
// []ApiKeyBaseUrl → Channel=="oneapi" 过滤 + OrganizationId 去重 → map 遍历取单元素
// （break 编译形态）→ ApiBase 空回退 OrganizationId → rand.Intn(2) 随机取 ApiKey 一条。
// 返回 (Channel, ApiBase, ApiKey[idx])；maxToken 未消费（头注判 6⑥）。
func (r *repo) getFreeEndpoint(c gin_core.Context, modelType string, maxToken int) (string, string, string) {
	rateLimitCfg := map[string]struct {
		ApiUrl string `json:"api_url"` // 匿名结构 tag：Ghidra 类型名 struct_{_ApiUrl_string_"json:\"api_url\""_} 直证
	}{} // 0xd36ebd-0xd36f07 内联 makemap：XMM15 清零 hmap@RSP+0x278 + duffzero 48B 桶@RSP+0x428 + 0xd36f07 fastrand
	cfgContent, err := config.GetCnf() // 0xd36f33 CALL 0xd17160 + 双 512B duffcopy（0xd36f4d/0xd36f70）
	if err != nil {                    // 0xd36f79 TEST RAX(err.tab)；0xd36f7c JZ
		log.Error(c, "model openai resource config read fail") // 0xd36f85 newobject [1]eface 0xf4c840 + 0xd36f94 串头 0x1af55b0→0x111d900/38 + 0xd36fc0 CALL（EDI=RSI=1）
	} else {
		val, ok := cfgContent.OpenaiResource[modelType] // 0xd36fda 类型 0xf8c320（map[string][]configs.OpenaiResourceCfg）+ 0xd36ff1 mapaccess2_faststr 键=modelType
		if !ok {
			val = cfgContent.OpenaiResource["default"] // 0xd37016 "default"@0x10f3cb9/7 + 0xd37022 mapaccess1_faststr
		}
		tmp, err := json.Marshal(val) // 0xd37040 convTslice 0x40fdc0 + 类型 0xf26560 + 0xd3704f CALL 0x521c60
		if err != nil {               // 0xd37054 TEST RDI
			log.Error(c, "model openai resource config read fail:"+modelType) // 0xd37071 0x111f01c/0x27 + 0xd3708f concatstring2 + 0xd370e3 CALL（EDI=RSI=1）
		} else {
			rateLimitCfg[modelType] = struct {
				ApiUrl string `json:"api_url"`
			}{ApiUrl: string(tmp)} // 0xd370f2 slicebytetostring + 0xd37126 mapassign_faststr（类型 0xf96dc0）[RAX+8]=len
		}
	}
	apiKeyBaseUrl := []openai_model_entity.ApiKeyBaseUrl{}                 // 0xd3716d newobject 0xf303c0 + 0xd3717a zerobase@0x2298dc0（非 nil 空切片）
	apiUrl := rateLimitCfg[modelType].ApiUrl                               // 0xd371a3 mapaccess1_faststr（0xf96dc0）
	if err := json.Unmarshal([]byte(apiUrl), &apiKeyBaseUrl); err != nil { // 0xd371b1 stringtoslicebyte 0x4599c0 + 0xd371c5 CALL 0x51b400（iface 数据 0xf30400）
		log.Error(c, "unmarshal api key base url err", err.Error()) // 0xd37259 itab+0x18 Error() + 0xd37290 串头 0x1af55c0→0x1111bd1/30 + 0xd37300 CALL（EDI=2）
		return "", "", ""                                           // 0xd37305-0xd37312 三零串
	}
	apiKeyBaseUrlMap := map[string]openai_model_entity.ApiKeyBaseUrl{} // 0xd371ee STOSQ.REP 1040B 桶@RSP+0x968（DWARF noalg bucket 印证）+ 0xd37210 fastrand
	for _, val := range apiKeyBaseUrl {                                // 0xd3723b 切片头装载；0xd3731e ADD RBX,0x70（112B 步长）
		if len(val.Channel) == 6 && val.Channel == "oneapi" { // 0xd37353 CMP len,6 先行 + 0xd37376 "oneapi"@0x10f2da6 + 0xd37382 memequal 0x407780
			apiKeyBaseUrlMap[val.OrganizationId] = val // 0xd373a8 键=OrganizationId@+0x60（[RSP+0x3d8/0x3e0]）+ 0xd373c7 mapassign_faststr（0xf96d60，复核 P3 符名勘误）+ 0xd373f1 runtime.wbMove（类型 0x107e740，112B 去重覆写）
		}
	}
	var random openai_model_entity.ApiKeyBaseUrl
	for _, val := range apiKeyBaseUrlMap { // 0xd3746f mapiterinit 0x4141c0（唯一动态表项）；0xd37474 iter.key 判空跳过
		if val.ApiBase == "" { // 0xd374b3 CMP [RSP+0x320],0（ApiBase.len@+0x18 槽）
			val.ApiBase = val.OrganizationId // 0xd374be OrganizationId@+0x60（[RSP+0x368/0x370]）→ ApiBase（[RSP+0x318/0x320]）
		}
		random = val // 0xd374de duffcopy 112B（0x4746de）[RSP+0x308] → [RSP+0x3e8]
		break        // 无 mapiternext、无回跳（后向边删除——单元素遍历即出）
	}
	idx := rand.Intn(2)                                       // 0xd37513 MOV EAX,2 + 0xd37518 CALL 0x671c20
	return random.Channel, random.ApiBase, random.ApiKey[idx] // 0xd37525 CMP RAX,RCX(ApiKey.len@RSP+0x410)；0xd37528 JNC 0xd3756b panicIndex（len<2 边界——头注判 6⑤）；0xd3752a-0xd3755f SHL 4 装配三串
}

// Reconstruction of FUNC-0xd375c0 (P06-B17) — evidence: analysis.md (E1/E2/E5); R-state: R06
// repo_result.go:338。响应后处理：剥离 markdown 图片语法（67 指令，头注判 9）。唯一入边
// GetResultNotStream @0xd3a2eb（后续波次）。GetImagesGenerationsResult 负责出图请求，本函数
// 负责文本响应的图片语法清理（互补关系拼接在 GetResultNotStream 报告确认）。
func removeImageMarkdown(input string) string {
	re := regexp.MustCompile(`!\[.*?\]\(.*?\)`) // 0xd375dc LEA 0x10fd824/15（ELF 直读）+ 0xd375e8 CALL 0x61b740（每调用重编译——头注判 9）
	result := re.ReplaceAllString(input, "")    // 0xd37600 CALL 0x61c2c0（替换串零串 0xd375f7/0xd375f9）
	if len(result) >= 2 && result[:2] == "![" { // 0xd37606 CMP RBX,2 + 0xd3760c CMP word [RAX],0x5b21（小端 "!["）+ 0xd37618 TEST DL
		result = result[2:] // 0xd37620 区切除；越界守卫 0xd37624 JC 0xd3767e → 0xd37686 panicSliceB
	}
	if len(result) >= 1 && result[0] == '!' { // 0xd37640 TEST RBX + 0xd37645 CMP byte [RAX],0x21
		result = result[1:] // 0xd37653 区切除；越界守卫 0xd37657 JC 0xd37672 → 0xd37679 panicSliceB
	}
	return result
}

// ── 函数-波次规划（MOD-022 其余 30 函数，37 业务分母余量；沿 B35 指针包装零结论登记风格，
// 仅列清单不下结论；后续波次在同一文件按 DWARF decl 序续建）─────────────────────────────
//
// GetResult 族（SSE 流式，11 函数）：
//	FUNC-0xd340c0 (*repo).GetResult            8480B  repo_result.go:122
//	FUNC-0xd361e0 (*repo).GetResult.func1      2432B  repo_result.go:189
//	FUNC-0xd36be0 (*repo).GetResult.func1.1      64B  repo_result.go:191
//	FUNC-0xd36ba0 (*repo).GetResult.func1.2      64B  repo_result.go:213
//	FUNC-0xd36b60 (*repo).GetResult.func1.3      64B  repo_result.go:249
//	FUNC-0xd36e00 (*repo).GetResult.ClientRequestHeader.func3   128B  sse client.go:37
//	FUNC-0xd36d80 (*repo).GetResult.ClientRequestHeader.func4   128B  sse client.go:37
//	FUNC-0xd36d00 (*repo).GetResult.ClientRequestHeader.func5   128B  sse client.go:37
//	FUNC-0xd36c80 (*repo).GetResult.ClientRequestHeader.func6   128B  sse client.go:37
//	FUNC-0xd36c20 (*repo).GetResult.ClientRequestBody.func7      96B  sse client.go:43
//	FUNC-0xd40960 (*repo).GetResult.ClientRequestMethodPost.func2 96B sse client.go:31（复核 P2 勘误：64B 系笔误，function_master/nm -S 均为 96B 槽位/78B 实体）
// 非流式（2 函数）：
//	FUNC-0xd376c0 (*repo).GetResultNotStream   14208B  repo_result.go:350
//	FUNC-0xd3ae40 (*repo).GetResultNotStream.func1  96B
// 嵌入/图片（2 函数；GetEmbeddingResult 前置 bert_model_entity 包交付，随批补入 Repo 接口
// 第 9 方法并补 `var _ Repo` 断言——头注判 1）：
//	FUNC-0xd3aea0 (*repo).GetEmbeddingResult    3328B  repo_result.go:525
//	FUNC-0xd3bba0 (*repo).GetImagesGenerationsResult 3264B  repo_result.go:561
// 文件族（15 函数）：
//	FUNC-0xd3c860 (*repo).UploadFile            4160B  repo_result.go:598
//	FUNC-0xd3d900 (*repo).UploadFile.func1         96B
//	FUNC-0xd3d8a0 (*repo).UploadFile.func2         96B
//	FUNC-0xd3d960 (*repo).ListFiles             2816B  repo_result.go:651
//	FUNC-0xd3e4c0 (*repo).ListFiles.func1          96B
//	FUNC-0xd3e460 (*repo).ListFiles.func2          96B
//	FUNC-0xd3e520 (*repo).RetrieveFile          2880B  repo_result.go:690
//	FUNC-0xd3f0c0 (*repo).RetrieveFile.func1       96B
//	FUNC-0xd3f060 (*repo).RetrieveFile.func2       96B
//	FUNC-0xd3f120 (*repo).DeleteFile            2880B  repo_result.go:727
//	FUNC-0xd3fcc0 (*repo).DeleteFile.func1         96B
//	FUNC-0xd3fc60 (*repo).DeleteFile.func2         96B
//	FUNC-0xd3fd20 (*repo).RetrieveFileContent   2880B  repo_result.go:764
//	FUNC-0xd408c0 (*repo).RetrieveFileContent.func1 96B
//	FUNC-0xd40860 (*repo).RetrieveFileContent.func2 96B
// 另：FUNC-0xd409c0 GENERATED type:.eq 等式包装（P03 分类范围外，不入业务分母不落源码，
// 沿 MOD-011/MOD-015 先例）。
