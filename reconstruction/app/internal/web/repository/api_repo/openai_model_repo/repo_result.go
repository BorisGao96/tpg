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
//     类型不可引用，暂不入本接口声明——当前声明系 8/9 临时不完整过渡态（R4V 措辞勘误：
//     「全量直证」仅指证据面，声明面不得称全量）；交付该包的波次随批补入第 9 方法，并在
//     全方法齐后补 `var _ Repo = (*repo)(nil)` 编译期断言（本波不预支）。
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
	"bytes" // GetResult bytes.NewBuffer（newobject 0x100a7e0 @0xd34699 直证）
	"context"
	"crypto/tls" // glob..func1（tls.Config newobject 0x10c5320 直证）
	"encoding/json"
	"fmt"       // GetResult Sprintf（0x5001c0 @0xd35666/0xd35906/0xd35a7a 直证）
	"math/rand" // getFreeEndpoint rand.Intn(2) 0x671c20
	"mime/multipart"
	"net"      // hostsFirstDialContext DialContext 0x55e240/SplitHostPort 0x571620；defaultDialer
	"net/http" // glob..func1 Clone 0x7bbaa0/DefaultTransport 0x22426d0
	"os"       // lookupLocalHosts ReadFile 0x4f6520
	"regexp"   // removeImageMarkdown MustCompile 0x61b740
	"strconv"  // GetResult FormatInt 0x48d160 @0xd345cd（基数 10）
	"strings"  // IndexByteString 0x407c80/genSplit 0x511740/TrimSpace/Index/Fields/EqualFold
	"sync"     // GetResult once（newobject sync.Once 0xfe7620 @0xd34160 直证）
	"time"     // defaultDialer 30s 静态初值（ELF 30000000000 直读）

	"github.com/pkg/errors"                // DEP-039 v0.9.1（GetResult fundamental itab 0x1af6520+callers 0xa58220 直证）
	backoff "gopkg.in/cenkalti/backoff.v1" // DEP-076 v1.1.0（GetResult StopBackOff itab 0x1afc4e0 直证）

	"app/internal/pkg/cache"
	"app/internal/pkg/config"
	"app/internal/pkg/intid"
	"app/internal/pkg/log"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core" // DEP-082（仅 Context 类型面）
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"           // getDomain env.active 全局（头注判 5 兜底键）
	"v.src.corp.qihoo.net/soweb/go-lego/prometheus"        // DEP-082（GetResult QpsCountLog 0xcf9940/func1 LatencyLog 0xcf9c60，Wrapper @0x22623b0）
)

// Repo — OpenAI 模型上游服务仓储接口（B37 首波 R4V 勘误：临时不完整声明）。
// 证据面=goresym Types VA 0x1021ac0 Interface Reconstructed+itab @0x1b06ae8 fun[0..9]
// 全量直证（9 业务方法+i()）；声明面仅 8/9——GetEmbeddingResult 待 bert_model_entity
// 交付波次补入第 9 方法，全齐后补 `var _ Repo = (*repo)(nil)` 编译期断言（头注判 1）。
// 本声明系过渡形态，不得据以宣称接口已全量落码。签名面 = 各函数 Ghidra 伪码头 DWARF
// 原型（参数名逐一亲读）；i() 未导出密封标记。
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

// Reconstruction of FUNC-0xd340c0 (P06-B17) — evidence: analysis.md (E2/E3/E5); R-state: R06
// repo_result.go:122。OpenAI 流式对话主入口（1458 指令/8480B 槽位，本模块最大函数；复核 P3 勘误：1450 系报告口径，objdump 实测 1458）：路由解析
// getDomain（空→10100）→ sse 客户端装配（6 个 opts 闭包：Method=POST/四头/Body，连接复用
// modelTransport——TLS 不校验+hosts 优先拨号）→ Zhinaoextra-* 头透传（剥前缀取首值）→
// responsibility 模型 Saas 态覆写 Authorization+改写请求体 model 字段 → 关闭自动重连
// （StopBackOff）、超时取 ConstCfg["openai_model_stream_timeout"]（缺省 600s）→ 订阅流
// （每事件经 func1 中继 replyChan，终态补发 "end"/"ok"）→ 错误分类 429→10101 /
// 400+content_filter→10104 / 400+Message→10105 / 400+不可解析→10102 / 其余→10100。
// errno 映射（asm 五处立即数钉扎）：0x2794=10100（路由缺失/默认）、0x2795=10101、
// 0x2796=10102、0x2798=10104、0x2799=10105；错误对象统一 pkg/errors.fundamental{msg,
// callers()}（itab 0x1af6520）。cancel 在全部 6 个返回点显式调用（0xd3581d/0xd35bdb/
// 0xd35ec6/0xd360ae/0xd360f9/0xd35d7c，无 deferreturn——[RSP+0x207] 编译器武装标志）。
// asm 直读勘误报告面三点：①首片分支含 c.Set("model_first_word_cost",ms)（0xd36517 键
// 21B ELF 直读，报告伪代码未载）；②透传键来源系 strings.TrimPrefix（第二段 memequal
// 0xd34dee+未命中保原键 0xd34e17 JZ 直证——报告面 k[len(prefix):] 形态仅 HasPrefix 下等价）；
// ③GetCnf 双调用（0xd34273 saas 面/0xd35213 超时面，DWARF cfg,err:136 单 err 复用）。
// 闭包谱系：func1（:189，13 字捕获布局见其头注）+func1.1/1.2/1.3（:191/:213/:249，三个
// once.Do 字面量折叠）+ClientRequestMethodPost.func2/ClientRequestHeader.func3..func6/
// ClientRequestBody.func7（decl_file=sse client.go:31/37/43 分叉——符号归属本包、闭包类型
// 声明在被内联的 sse 工厂，沿 B28/B35 折叠先例落 GetResult 体内 opts 字面量；登记照录
// decl_file 事实）。FUNC-0xd409c0（160B GENERATED type:.eq）不在本波、不落源码。
func (r *repo) GetResult(c gin_core.Context, modelType string, modelParam json.RawMessage, replySig chan struct{}, replyChan chan *sse.Event) (error, int) {
	once := &sync.Once{}                                // newobject(sync.Once 0xfe7620) @0xd34160 → [RSP+0x470]（func1/1.1/1.2/1.3 共享）
	scene := "openai_model"                             // 0xd3417b/0xd34180（12B @0x10fa73d ELF 直读）
	if modelType == "360gpt-turbo-32k-responsibility" { // 0xd34175 CMP len,0x1f + 0xd341a0 memequal（31B @0x1112a14）
		scene = "so_model" // 0xd341b1/0xd341b6（8B @0x10f5b77）——scene 为 getDomain 编译期死值（getDomain 头注判 5）
	}
	api := r.getDomain(c, scene, modelType) // :128 @0xd341f9（scene 经 RDI/RSI 传参如实保留）
	if api == "" {                          // 0xd34200 TEST RBX → 0xd34871
		apikeyShort := intid.ApiKeyShortString(c)                                    // 0xd1ad60 @0xd34881
		log.Error(c, "request openai api route not found :", modelType, apikeyShort) // 串头 0x1af5540→36B ELF 直读；EDI=3 @0xd34967
		return errors.New("未找到业务模型路由配置"), 10100                                      // msg 33B@0x1116397；fundamental itab 0x1af6520 + callers @0xd3496c；0x2794 @0xd349d7
	}
	c.Set("dst_url", api)              // 键 7B@0x10f4231；convTstring @0xd34219；Set fun[43]（itab+0x170）@0xd3424b
	cfg, err := config.GetCnf()        // 0xd17160 @0xd34273 + 双 512B duffcopy（0xd3428d/0xd342b0）——GetCnf 调用点 #1（saas 面）
	var saasApikey string              // DWARF saasApikey:134
	var useAscendSafetyReplyModel bool // DWARF :135
	if err == nil {                    // 0xd342b9 TEST RAX；非零双零值（0xd342be-0xd342c5）
		saasApikey = cfg.SaasApikey                               // 副本 0x848 基+0x1a0=416（0xd342c7/0xd342cf）；len==0 归一化 CMOV @0xd342e8/0xd342f1
		useAscendSafetyReplyModel = cfg.UseAscendSafetyReplyModel // 副本+0x1b1=433（MOVZX @0xd342d7）
	}
	paramBytes := modelParam                                                         // 0xd34357 区三字直拷（[RSP+0xc90/c98/ca0] → 0x2a0/0x2a8/0x3c8）
	if useAscendSafetyReplyModel && modelType == "360gpt-turbo-32k-responsibility" { // 0xd34305 TEST DIL；0xd34316 len 0x1f + memequal @0xd34336
		p := &openai_model_entity.OpenaiModelParams{} // newobject 0x10b8300 @0xd34380
		json.Unmarshal(modelParam, p)                 // 0xd343af（err 忽略，报告面如实）
		p.Model = "responsibility"                    // 14B@0x10fc691 @0xd343bc-0xd343df（写屏障慢路 0xd343cd）
		paramBytes, _ = json.Marshal(p)               // convT 0x40fac0 @0xd343e9 + Marshal @0xd343f8（err 忽略）
	}
	log.NewLogger(c).Info("get openai model params:", string(paramBytes)) // NewLogger @0xd34440；串头 0x1af5550→24B；slicebytetostring @0xd3448f；zap Info EDI=2 @0xd344c8
	hdrAuth := "Bearer " + intid.ApiKeyString(c)                          // 0xd1ab20 @0xd34540 + concatstring2 @0xd34559（"Bearer "@0x10f3cdc/7）
	hdrOrg := strconv.FormatInt(int64(intid.RealOrgIdInt(c)), 10)         // 0xd1aee0 @0xd345c3 + FormatInt @0xd345cd（EBX=0xa 基数）
	hdrReqID := intid.RequestIdString(c)                                  // 0xd17720 @0xd34637
	body := bytes.NewBuffer(paramBytes)                                   // newobject(bytes.Buffer 0x100a7e0) @0xd34699 + buf 三字装配 @0xd3469e-0xd346d9
	client := sse.NewClient(api,                                          // :151 @0xd34797；opts[0..5] @0xd346dd-0xd34794（[RSP+0x5c0..0x5f0] 六字 funcval 数组，NewClient 选项循环 CALL RSI @0xd2d0d7 逐项应用）
		// Reconstruction of FUNC-0xd40960 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠，B28/B35 先例）
		// decl_file=sse client.go:31（分叉：符号归属本包、闭包类型声明在被内联工厂 sse.ClientRequestMethodPost——
		// 二进制身份按 binary_id+entry 归本包）。18 指令/96B 槽位；零捕获静态 funcval 0x19c1268（.rodata
		// 直读 8B=0xd40960 自证，ELF 直读）经 opts[0] @0xd34718 LEA 传入。职责：SSE 默认 GET 唯一
		// 运行时覆盖点——Method 改写 POST（[c+0xa0]="POST"@0x10e9ef7/4、len [c+0xa8]=4 @0xd4098d-0xd40994，
		// 指针字写屏障 0x473ca0 @0xd4097e）。同型实例 so_model_repo 侧未覆盖（funcs_full 在案）。
		func(c *sse.Client) { c.Method = "POST" }, // 0xd40960：[RAX+0xa0]/[RAX+0xa8] 双字写
		// Reconstruction of FUNC-0xd36e00 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉，同上机制；命名=Caller.<被内联工厂>.funcN 编译器改名——推断 B，
		// so_model_repo 同型闭包旁证）。33 指令/128B 槽位；捕获 key="Content-Type"（12B@0x10f9b9d）/
		// value="application/json"（16B@0x10fe188）ELF 直读，闭包 ctx @[RSP+0x568..0x588] 装配
		// @0xd344ce-0xd3452e，opts[1] @0xd34727。职责：mapassign_faststr（0xf8c260）写 c.Headers
		// （[c+0x40]）@0xd36e33——request() 逐头 CanonicalMIMEHeaderKey 后 Set（MOD-038 FUNC-0xd2ddc0）。
		func(c *sse.Client) { c.Headers["Content-Type"] = "application/json" }, // 0xd36e00：[RAX+0x40] map + 键值写入
		// Reconstruction of FUNC-0xd36d80 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="Authorization"（13B@0x10fabe4）/
		// value=hdrAuth（concatstring2 0x459480 @0xd34550-0xd34559 产物），ctx @[RSP+0x540..0x560]
		// @0xd3455e-0xd345ab，opts[2] @0xd34737。职责同 func3（mapassign @0xd36db3）。responsibility
		// Saas 态由下方 0xd34f40 mapassign 覆写同键。
		func(c *sse.Client) { c.Headers["Authorization"] = hdrAuth }, // 0xd36d80
		// Reconstruction of FUNC-0xd36d00 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="360GPT-Organization"（19B@0x110200c）/
		// value=hdrOrg（FormatInt 产物），ctx @[RSP+0x518..0x538] @0xd345d2-0xd3462f，opts[3] @0xd34747。
		func(c *sse.Client) { c.Headers["360GPT-Organization"] = hdrOrg }, // 0xd36d00：mapassign @0xd36d33
		// Reconstruction of FUNC-0xd36c80 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:37（分叉）。33 指令/128B；捕获 key="u-request-id"（12B@0x10fa749）/
		// value=hdrReqID（RequestIdString 产物），ctx @[RSP+0x4f0..0x510] @0xd3463c-0xd34689，opts[4] @0xd34757。
		func(c *sse.Client) { c.Headers["u-request-id"] = hdrReqID }, // 0xd36c80：mapassign @0xd36cb3
		// Reconstruction of FUNC-0xd36c20 (P06-B17) — evidence: analysis.md (E2/E5); R-state: R06（折叠）
		// decl_file=sse client.go:43（分叉；工厂=被内联 sse.ClientRequestBody）。19 指令/96B 槽位；
		// 捕获 body *bytes.Buffer 1 字，ctx @[RSP+0x498..0x4b0] @0xd346dd-0xd346f5（ctx[+0x08]=@0xd346f5），
		// opts[5] @0xd34767。职责：c.Body=body（[c+0x98] @0xd36c4c；nil 守卫 TEST byte [RAX],AL
		// @0xd36c2a + 写屏障 0x473cc0）——request() 以 io.Reader 读出 POST 体（MOD-038）。注：
		// SubscribeWithContext.func1 每轮重试以 stream 名重建 Body（client.go:106 fork 特有），本
		// 捕获值与 stream 实参同源（paramBytes），行为一致。
		func(c *sse.Client) { c.Body = body }, // 0xd36c20
	)
	client.Connection = &http.Client{Transport: modelTransport} // newobject(http.Client 0x103e120) @0xd347ab；RoundTripper itab 0x1af7200 + 全局 [0x2262b38] → client+0x58 @0xd347d2/0xd347f9
	if h := c.Header(); h != nil {                              // fun[19]（itab+0xb0）@0xd34814；nil 直落 0xd34cc5
		h2 := h.Clone()        // net/http Header.Clone 编译器全量内联展开（0xd3482d-0xd34cbd：nv 累计循环+makeslice(string,nv,nv) @0xd34a59+makemap(0x1085600,len(h)) @0xd34ad2+copy/sv[:n:n] 共享底层数组——go stdlib header.go Clone 形态逐段吻合，nil 值保持分支 @0xd34c6e）
		for k, v := range h2 { // :159（0xd34cc5-0xd34ea6 mapiterinit/mapiternext）
			if strings.HasPrefix(k, "Zhinaoextra-") && len(v) != 0 { // 前缀 12B@0x10fa755 ELF 直读：两段 memequal 0xd34d96/0xd34dee——第二段为 TrimPrefix 内联（未命中保原键 0xd34e17 JZ 直证）
				client.Headers[strings.TrimPrefix(k, "Zhinaoextra-")] = v[0] // client+0x40 mapassign_faststr @0xd34e67；v[0] 首元素 [RSI]/[RSI+8] @0xd34e43-0xd34e52；k[12:] 切片守卫 panicSliceAlen @0xd36125
			}
		}
	}
	if modelType == "360gpt-turbo-32k-responsibility" && saasApikey != "" { // 0xd34ebd len 0x1f + memequal @0xd34ed1 + 0xd34ee6 TEST saas.len
		client.Headers["Authorization"] = "Bearer " + saasApikey // concatstring2 @0xd34f05（"Bearer "@0x10f3cdc）+ mapassign @0xd34f40——Saas 态覆写 func4 值
	}
	log.NewLogger(c).Info("request openai stream api ", api) // NewLogger @0xd34f8e；串头 0x1af5560→26B；zap Info EDI=2 @0xd35014
	client.ReconnectStrategy = &backoff.StopBackOff{}        // StopBackOff itab 0x1afc4e0 → client+0x18 @0xd35028 + zerobase 0x2298dc0 → client+0x20 @0xd35048（零尺寸值指针装配，关闭 sse 自动重连）
	isFirst := true                                          // [RSP+0x206]=1 @0xd3504c（func1 首片清零——闭包指针捕获）
	sTime := time.Now()                                      // :172 @0xd35054 → [RSP+0x4b8..0x4d0]（func1 指针捕获/回写）
	t2 := time.Now()                                         // @0xd35071 → [RSP+0x2c8/0x2d0/0x420]（订阅耗时基准）
	apikeyShort := intid.ApiKeyShortString(c)                // :174 @0xd350a0
	var modelWordMaxIntervalCost int64                       // :175 [RSP+0x260]=0 @0xd350b5（func1 维护最大片间隔，订阅后回读）
	c.Set("real_model", modelType)                           // 键 10B@0x10f8222；convTstring @0xd350d1；Set @0xd35103
	promptTokens := intid.PromptTokensInt(c)                 // 0xd1a520 @0xd35115
	prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{     // Wrapper 全局 [0x22623b0] @0xd3511a；CALL 0xcf9940 @0xd351e7；64B 模板 0x1b01ec0..0x1b01ef0 duffcopy @0xd35129-0xd3515d
		Times:  float64(promptTokens), // CVTSI2SD @0xd35124 → +0x00 @0xd35165
		Api:    modelType,             // +0x08/+0x10 @0xd35176/0xd35186
		Module: "Token Usage",         // 模板 +0x18/+0x20（0x10f9351/11，ELF 直读——模板四 XMM 直证仅 Module 非零）
		Method: apikeyShort,           // +0x28/+0x30 @0xd35196/0xd351a6
		Code:   1,                     // +0x38 @0xd351ae
	})
	timeout := 600                                  // :178（0x258 @0xd3525e/0xd35291 双落点）
	if cfg2, err2 := config.GetCnf(); err2 == nil { // GetCnf 调用点 #2 @0xd35213 + 双 duffcopy（0xd3522d/0xd35250）；err!=nil 直落 600（0xd3525c）
		if v, ok := cfg2.ConstCfg["openai_model_stream_timeout"]; ok && v > 0 { // :181；ConstCfg@248（副本 0x848+0xf8 @0xd35265）；map[string]int 0xf8c440 + mapaccess2_faststr @0xd35280；键 27B@0x110d680 @0xd3527b；v>0 JG @0xd3528f
			timeout = v
		}
	}
	ctx, cancel := context.WithTimeout(context.Background(), time.Duration(timeout)*time.Second) // :187 @0xd352ab（IMUL 0x3b9aca00 @0xd35296；backgroundCtx 0x1b007b0 + zerobase）；武装标志 [RSP+0x207]=1 @0xd352c8
	handler := func(msg *sse.Event) {
		// Reconstruction of FUNC-0xd361e0 (P06-B17) — evidence: analysis.md (E2/E3/E5); R-state: R06
		// repo_result.go:189。SSE 逐事件处理器闭包（448 指令/2432B 槽位；复核 P3 勘误：440 系报告口径 objdump 实测 448；经 funcval @[RSP+0x690]
		// 13 字 ctx @0xd352d8-0xd353bf 传入 SubscribeWithContext handler 形参，读循环在
		// SubscribeWithContext.func1 select 内同步 CALL RCX @0xd2d752——与 GetResult 同 goroutine，
		// MOD-038 FUNC-0xd2d240）。闭包捕获布局（GetResult 装配坐标→偏移）：+0x00 code=0xd361e0
		// （LEA @0xd352f8）/+0x08 once/@0xd35307/+0x10 replySig/@0xd35317/+0x18 &isFirst（LEA
		// [RSP+0x206] @0xd35327——闭包引用捕获）/+0x20/+0x28 c（@0xd35337/0xd3534f）/+0x30 &sTime（LEA
		// [RSP+0x4b8] @0xd35357）/+0x38/+0x40 modelType（@0xd35377/0xd35367）/+0x48/+0x50
		// apikeyShort（@0xd35397/0xd35387）/+0x58 &modelWordMaxIntervalCost（LEA [RSP+0x260]
		// @0xd353a7）/+0x60 replyChan（@0xd353b7）。msg.Data 为 *sse.Event Data 槽（+0x30/+0x38，
		// MOD-038 Event 布局）。asm 直读勘误报告面：首片分支含 c.Set("model_first_word_cost",
		// ms)（键 21B@0x1105014 @0xd36517，报告伪代码未载——E2 直读补正）。
		if string(msg.Data) == "[DONE]" { // len==6 CMP [RAX+0x38],0x6 @0xd36289 + dword 0x4e4f445b @0xd36298 + word 0x5d45 @0xd362a6（"[DON"/"E]" 立即数）
			once.Do(func() { replySig <- struct{}{} }) // FUNC-0xd36be0（func1.1，repo_result.go:191，13 指令/64B 槽位——折叠：funcval {0xd36be0, replySig} 栈装配 @0xd362b2-0xd362ca，doSlow 0x47f080 @0xd362e3；闭包体 chansend1 0x40a4e0 @0xd36bf7，捕获 chan [RDX+0x8] @0xd36bee）——共享 once 保证 replySig 全生命周期至多一次
			if isFirst {                               // *捕获解引用 CMP byte [R13],0 @0xd362fd
				log.Error(c, "request openai err first done") // 串头 0x1af55a0→29B ELF 直读；EDI=1 @0xd36340——done 先于任何内容片到达的异常路径
			}
			return // @0xd36345
		}
		resp := &openai_model_entity.OpenaiResponse{} // newobject 0x10978a0(160B) @0xd3634e
		json.Unmarshal(msg.Data, resp)                // 0xd36383（err 忽略——不可解析片丢弃）
		if resp.Usage != nil {                        // +0x50 指针 @0xd36390-0xd36394
			if resp.Usage.PromptTokens > 0 { // +0x8 JLE @0xd363a4
				c.Set("prompt_tokens", resp.Usage.PromptTokens) // 键 13B@0x10faed6；int 0xf3a640 @0xd363d5
			}
			if resp.Usage.CompletionTokens > 0 { // +0x0 @0xd363e6
				c.Set("completion_tokens", resp.Usage.CompletionTokens) // 键 17B@0x10ff599 @0xd3641a
			}
			if resp.Usage.TotalTokens > 0 { // +0x10 @0xd3642c
				c.Set("total_tokens", resp.Usage.TotalTokens) // 键 12B@0x10f9d71 @0xd36460
			}
		}
		if len(resp.Choices) == 0 { // +0x8 @0xd3646a
			once.Do(func() { replySig <- struct{}{} }) // FUNC-0xd36ba0（func1.2，repo_result.go:213——折叠：funcval {0xd36ba0, replySig} @0xd36471-0xd36489，doSlow @0xd364ac；体同 func1.1 @0xd36bb7）——空片同样触发完成信号后丢弃
			return                                     // @0xd364b1
		}
		if isFirst { // @0xd364c2 CMP byte 0 → 0xd36649 非首片
			firstCost := time.Now().Sub(sTime).Milliseconds()       // @0xd364cb-0xd36506（Now+Sub+魔除 0x431bde82d7b634db）
			c.Set("model_first_word_cost", firstCost)               // 键 21B@0x1105014 @0xd36517-0xd36535（asm 直读补正报告面缺载——首字延迟落 Context）
			prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // Wrapper @0xd36554；CALL 0xcf9c60 @0xd36603；56B 记录栈装配 @0xd3655b-0xd365d4
				Time:   time.Now().Sub(sTime), // 二次 Sub @0xd3654f（源级重算直证）→ +0x00 @0xd3657f
				Api:    modelType,             // +0x08/+0x10 @0xd36587/0xd3659c
				Module: "First Res",           // 9B@0x10f7058 @0xd365a4-0xd365b3
				Method: apikeyShort,           // +0x28/+0x30 @0xd365bf/0xd365cf
			})
			sTime = time.Now() // @0xd36608-0xd36635（loc 指针写屏障 @0xd36625）——首字基准切换为逐字基准
			isFirst = false    // byte [RDX]=0 @0xd36641
		} else { // @0xd36649
			if modelWordMaxIntervalCost < time.Now().Sub(sTime).Milliseconds() { // CMP [RAX],RDX @0xd36689；JGE 跳过 @0xd3668c——首片不计入最大间隔（func1 报告未决 3）
				modelWordMaxIntervalCost = time.Now().Sub(sTime).Milliseconds() // 重算 @0xd366a6-0xd366ce（源级二次调用直证）
			}
			prometheus.Wrapper.LatencyLog(prometheus.LatencyRecord{ // CALL 0xcf9c60 @0xd367a0；记录装配 @0xd366f5-0xd3676e
				Time:   time.Now().Sub(sTime), // 第三次计算 @0xd366d1-0xd366e9
				Api:    modelType,             // @0xd36721/0xd36736
				Module: "Every Res",           // 9B@0x10f7061 @0xd3673e-0xd3674d
				Method: apikeyShort,           // @0xd36759/0xd36769
			})
			sTime = time.Now() // @0xd367a5-0xd367d2
		}
		if len(resp.Choices) != 0 && resp.Choices[0].FinishReason == "content_filter" { // Choices.len 复判 @0xd367de + [R8+0x68]==0xe + 三段立即数（0x5f746e65746e6f63/0x746c6966/0x7265）@0xd367e8-0xd36816
			c.Set("third_risk", true) // 键 10B@0x10f8218；true 静态 0x2212ac8（.noptrdata 0x01 ELF 直读）；bool 0xf3a500 @0xd36846
		}
		id := intid.RequestIdString(c) // 0xd17720 @0xd36856
		if resp.Id != "" {             // +0x28 len @0xd36867
			id = id + "|" + resp.Id // concatstring3 @0xd3688a（"|"@0x1aede20 1B；reqId/{RDI,RSI}、resp.Id/{R8,R9}）——Id 改写为 requestId|resp.Id
		}
		prometheus.Wrapper.QpsCountLog(prometheus.QPSRecord{ // CALL 0xcf9940 @0xd36961；模板复拷 @0xd368a4-0xd368d8
			Times:  1.0,           // 常量 0x1af0e78 @0xd368e0（ELF 0x3ff0000000000000 直读）
			Api:    modelType,     // +0x08/+0x10 @0xd368f9/0xd36906
			Module: "Token Usage", // 模板 +0x18/+0x20（0x10f9351/11）
			Method: apikeyShort,   // +0x28/+0x30 @0xd3690e/0xd36923
			Code:   0,             // +0x38 [RSP+0x1c0]=0 @0xd3692b（与 GetResult 侧 Code=1 区分）
		})
		model := intid.RequestModelString(c)         // 0xd17960 @0xd36973——Model 取请求模型（非响应 model）
		reply := openai_model_entity.OpenaiResponse{ // 栈 160B duffzero @0xd3698e + 字段装配 @0xd36997-0xd369f3
			Choices: resp.Choices, // +0x00..0x10 @0xd369d8-0xd369f3（[RDX]/[RDX+8]/[RDX+0x10]）
			Created: resp.Created, // +0x18 @0xd369af
			Id:      id,           // +0x20 @0xd369bb-0xd369d0
			Model:   model,        // +0x30 @0xd36997/0xd3699f
		}
		b, _ := json.Marshal(reply)                                // convT 0x40fac0 @0xd36a0a + Marshal @0xd36a19（err 忽略）
		replyChan <- &sse.Event{Event: []byte("message"), Data: b} // "message" 7B 内联 @0xd36a44-0xd36a4a（0x7373656d/0x65676173）；Event 装配 Data{+0x30..0x40}/Event{+0x48..0x58} @0xd36a51-0xd36ad0；chansend1 @0xd36aec
		once.Do(func() { replySig <- struct{}{} })                 // FUNC-0xd36b60（func1.3，repo_result.go:249——折叠：funcval {0xd36b60, replySig} @0xd36af1-0xd36b09，doSlow @0xd36b2c；体同 func1.1 @0xd36b77）——正常 message 发送后的完成信号
	}
	err = client.SubscribeWithContext(ctx, string(paramBytes), handler) // CALL 0xd2d140 @0xd3540b（RAX=client 实参 @0xd353fb）；stream 实参 0xd353e0 stringtoslicebyte（buf [RSP+0x320]）；handler=LEA [RSP+0x690] @0xd353f3——stream/body 同源 paramBytes，client.go:106 fork 特有
	c.Set("model_cost", time.Now().Sub(t2).Milliseconds())              // 键 10B@0x10f820e；Now @0xd35420 + Sub(t2) @0xd35440 + 魔除 + convT64 @0xd35466；Set @0xd354a0
	c.Set("model_interval_cost", modelWordMaxIntervalCost)              // 键 19B@0x1102765；[RSP+0x260] 回读 @0xd354a3 + convT64 @0xd354ab；Set @0xd354e3
	replyChan <- &sse.Event{Event: []byte("end"), Data: []byte("ok")}   // "end"/"ok" 内联字节（0x656e+0x64 / 0x6b6f）@0xd354fa-0xd35517；Event 装配 @0xd35528-0xd35593；chansend1 @0xd355af——终态事件无条件发送
	if err == nil {                                                     // 0xd355c0 TEST err.tab → 0xd360d1
		cancel()      // @0xd360f9
		return nil, 0 // [RSP+0x208]=0 @0xd360da
	}
	msg := err.Error()                                                        // itab fun[0]=Error() 间接 @0xd355d5
	if strings.Index(msg, http.StatusText(http.StatusTooManyRequests)) >= 0 { // 0x1ad @0xd355e7 → StatusText 0x7b6660 @0xd355ec；Index 0x515200 @0xd35607；JL 0xd35841
		log.Error(c, fmt.Sprintf("%s gpu busy", modelType), err.Error()) // 格式串 11B@0x10f9367 ELF 直读；Sprintf @0xd35666；Error 再调 @0xd3568f；EDI=2 @0xd35759
		cancel()                                                         // @0xd3581d
		return errors.New(err.Error()), 10101                            // Error 三调 @0xd35772；callers @0xd35784；0x2795 @0xd357fe——GPU 过载分类
	}
	if strings.Index(err.Error(), http.StatusText(http.StatusBadRequest)) >= 0 { // Error 再调 @0xd35855；0x190 @0xd35867 → StatusText @0xd3586c；Index @0xd35887；JL 0xd35c09
		body := strings.TrimPrefix(err.Error(), fmt.Sprintf("could not connect to stream: %s ", http.StatusText(http.StatusBadRequest))) // Error 再调 @0xd358a9；格式串 32B@0x1114885 @0xd358ea；Sprintf @0xd35906；memequal+切片 @0xd3590b-0xd35985（越界 panicSliceB 守卫 0xd3611c）
		var er openai_model_entity.OpenaiNotStreamErrorResponse                                                                          // newobject 0xfc75a0 @0xd35994
		if err2 := json.Unmarshal([]byte(body), &er); err2 != nil {                                                                      // stringtoslicebyte @0xd359c2 + Unmarshal @0xd359d6（*0xf15560）
			log.Error(c, "unmarshal openai stream response err", err2.Error(), body) // 串头 0x1af5570→36B；err2.Error() @0xd35ef0；EDI=3 @0xd35fd6
			cancel()                                                                 // @0xd360ae
			return errors.New(string([]byte(body))), 10102                           // stringtoslicebyte @0xd35ff3 + slicebytetostring @0xd36000 双转换（源码 []byte 往返直证，语义透明保留）；callers @0xd36015；0x2796 @0xd3608f
		}
		if er.Error.Code == "content_filter" { // len==0xe @0xd359f1 + 三段立即数 @0xd359ff-0xd35a2d（"content_"/"filt"/"er"）
			c.Set("third_risk", true)                                        // 键 10B@0x10f8218；true 静态 0x2212ac8；bool 0xf3a500 @0xd35a64
			log.Error(c, fmt.Sprintf("hit azure content management policy")) // 格式串 35B@0x1118f00；Sprintf @0xd35a7a（零实参）；EDI=1 @0xd35b00
			cancel()                                                         // @0xd35bdb
			return errors.New(string([]byte(body))), 10104                   // 双转换 @0xd35b20/0xd35b2d；callers @0xd35b42；0x2798 @0xd35bbc——内容风控分类
		}
		if er.Error.Message != "" { // [RDX+0x18] Message.len @0xd35bfe
			log.Error(c, "unmarshal openai stream response is error message ", body) // 串头 0x1af5580→50B；EDI=2 @0xd35e28
			cancel()                                                                 // @0xd35ec6
			return errors.New(body), 10105                                           // body 直传（无双转换）；callers @0xd35e2d；0x2799 @0xd35ea7
		}
	}
	log.Error(c, "request openai err:", err.Error()) // 串头 0x1af5590→19B；Error 再调 @0xd35cd1；EDI=2 @0xd35cb8
	cancel()                                         // @0xd35d7c
	return errors.New(err.Error()), 10100            // callers @0xd35ce3；0x2794 @0xd35d5d——默认分类
}

// getFreeEndpoint 前插入边界（GetResult 族 decl 序：122/189/191/213/249 + client.go:31/37/43
// 折叠件已全部落码；本注释仅为登记定位锚，无源码语义）。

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
