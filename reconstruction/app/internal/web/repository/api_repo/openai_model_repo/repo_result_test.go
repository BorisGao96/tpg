// P07-B37 测试面（repo_result.go 语义测试，同包白盒）。首波：传输/助手族 7 函数；
// 第二波追加：GetResult 族 11 函数（流式中继/错误分类/闭包装配面，文件尾）；
// 第三波追加：GetResultNotStream 双函数（非流式主路径/错误 11 出口/Content 三岔清洗）+
// UploadFile 三函数（multipart 往返/凭据脱敏面/http.DefaultTransport 注入面）；
// 第四波追加（文件尾）：bert_model_entity 前置（独立包 types_test.go）+ GetEmbeddingResult/
// GetImagesGenerationsResult 双函数（嵌入往返/错误三岔/modelTransport TLS 鉴别面/429 文本
// 注入面）+ 文件族四方法（裸 http 四路 GET/DELETE 往返/错误码族 10806..10817/copy-paste
// 遗留串钉扎/defer Close 计数面）。
// 语义依据：analysis/function_reports/FUNC-0xd33ae0, FUNC-0xd33ba0, FUNC-0xd33d80,
// FUNC-0xd33f40, FUNC-0xd36e80, FUNC-0xd375c0, FUNC-0xd40920（首波）+ FUNC-0xd340c0,
// FUNC-0xd361e0, FUNC-0xd36be0, FUNC-0xd36ba0, FUNC-0xd36b60, FUNC-0xd40960, FUNC-0xd36e00,
// FUNC-0xd36d80, FUNC-0xd36d00, FUNC-0xd36c80, FUNC-0xd36c20（第二波）+ FUNC-0xd376c0,
// FUNC-0xd3ae40, FUNC-0xd3c860, FUNC-0xd3d900, FUNC-0xd3d8a0（第三波）五件套（E2/E5 坐标
// 逐断言落点见用例注释）+ repo_result.go 函数头注。
//
// 运行性披露（沿 b34/b35 repo_result_test.go 先例）：本包 import DEP-082 gin-core（类型面）、
// go-lego pkg/env（harness 桩补齐，见 repo_result.go 头注判 5/6a）——在仓库现行树内不可编译
// （登记轮处置）；本文件经隔离 harness（依赖补齐副本 /tmp/b37w3）真实运行。断言不依赖
// harness 桩的任何非二进制行为，唯三例外：
//  1. env.ActiveOverride——go-lego env 访问器在二进制中被全量内联，测试无法经真实注入点
//     选择环境名，harness 桩提供注入面（仅影响 env.Active() 返回值，不影响被测代码路径）；
//  2. useConfig/useBrokenConfig 经 configs.GetConfig().ConfigExt.CnfFile 注入临时配置文件
//     （config.GetCnf 生产读取链真跑，b35 先例同口径）；
//  3. useTransport 经 http.DefaultTransport 包级全局注入 RoundTripper——UploadFile 的
//     new(http.Client) Transport 零值即读取该全局（生产同面读取点），注入使 Moonshot 硬编码
//     端点（https://api.moonshot.cn/v1/files，常量不可注入）在本地面板被拦截，零 DNS/TCP
//     外联（ISSUE-P06-060 纪律）；生产代码路径零改动。
//
// 测试纪律：
//   - mockContext 嵌入 gin_core.Context 仅覆写被测路径触达的方法（Get/Set/Request/ClientIP）；
//     util.ContextIsNil 对本类型走 reflect 链（无 "ctx" 指针字段 → false）。
//   - intid 键读取器契约：is_private 缺省 true（私有语义）、api-key 为 string 断言键。
//   - 本波函数零真实上游出站（ISSUE-P06-060 禁令）：GetResultNotStream 经 fakeAdmRepo 把
//     路由指向 httptest 本地环回；UploadFile 经判 3 注入面拦截；零 api.moonshot.cn 出站。
//   - lookupLocalHosts/hostsvFirstDialContext 的 hosts 命中用例依赖本机 /etc/hosts 含
//     localhost 映射（Linux 通用形态）；IPv6 括号拼接分支是否覆盖取决于本机映射形态，
//     不作强制断言（repo_result.go 头注判 8 披露）。
//   - 覆盖主路径+错误分支+缺省回退+panic 边界（rand.Intn(2) 对 len(ApiKey)=0 的
//     panicIndex——报告风险点钉扎）+init 装载断言；removeImageMarkdown 表驱动含报告
//     未决 1 的跨行钉扎。
//   - GetResultNotStream 黑盒不可达出口如实披露（不伪造）：S9 429 文本分支（需传输错误
//     文案含 "Too Many Requests"——本地传输错误面不含）、context canceled 免日志分支
//     （显式 cancel 不可外部注入）、resp.Body==nil 分支（http.Client 对真实响应恒装配
//     非零 Body）——三者语义面以 S12 Code=="429"/读体错误/Body 判空邻近出口钉扎补位。
//
// §12 注记：本文件不含真实凭据/内网地址字面量；moonshotAuthorization 断言仅钉长度与前缀
// 形状（58B/"Bearer " 前缀），真实值不落盘。
package openai_model_repo

import (
	"bytes" // UploadFile multipart 往返体解析
	"context"
	"encoding/json"
	"fmt"
	"io"
	"mime"           // Content-Type boundary 解析（multipart 往返断言）
	"mime/multipart" // UploadFile 表单回读
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings" // Wrap 前缀/传输错误包含断言
	"testing"
	"time"

	"app/configs"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/bert_model_repo/bert_model_entity" // 第四波：GetEmbeddingResult 断言面
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
)

// mockContext — 测试用 gin_core.Context 桩（嵌入接口仅覆写被触达方法，b34/b35 先例）。
// B37 第二波增补：Set 记录值面（GetResult/func1 以 c.Set 落 dst_url/real_model/model_cost/
// model_interval_cost/prompt_tokens 等，断言消费）；Header()（itab fun[19]——GetResult
// Zhinaoextra-* 透传读取点）返回受控 http.Header。
type mockContext struct {
	gin_core.Context
	store  map[string]any
	exist  map[string]bool
	header http.Header
}

func newMockContext() *mockContext {
	return &mockContext{store: map[string]any{}, exist: map[string]bool{}}
}

func (m *mockContext) Get(key string) (any, bool) { return m.store[key], m.exist[key] }

func (m *mockContext) Set(key string, value any) { m.store[key] = value }

func (m *mockContext) Request() *http.Request { return &http.Request{Header: http.Header{}} }

func (m *mockContext) ClientIP() string { return "127.0.0.1" }

func (m *mockContext) Header() http.Header {
	if m.header == nil {
		return http.Header{}
	}
	return m.header
}

// withRequestID/withOrg/withModel — GetResult 链路消费键（intid.RequestIdString/
// RealOrgIdInt/RequestModelString 读取器契约，键名 ELF 直读面见 intid.go）。
func (m *mockContext) withRequestID(id string) *mockContext {
	m.store["request_id"] = id
	m.exist["request_id"] = true
	return m
}

func (m *mockContext) withOrg(org int) *mockContext {
	m.store["real_org"] = org
	m.exist["real_org"] = true
	return m
}

func (m *mockContext) withModel(name string) *mockContext {
	m.store["request_model"] = name
	m.exist["request_model"] = true
	return m
}

// withPrivate — 注入 is_private（intid 缺省 true，显式覆盖公共渠道用例）。
func (m *mockContext) withPrivate(private bool) *mockContext {
	m.store["is_private"] = private
	m.exist["is_private"] = true
	return m
}

// withKey — 注入 api-key（intid.ApiKeyString 读取键，getDomain 组内域名命中用）。
func (m *mockContext) withKey(key string) *mockContext {
	m.store["api-key"] = key
	m.exist["api-key"] = true
	return m
}

// fakeAdmRepo — adm_manage_api_repo.Repo 桩（接口嵌入仅覆写 GetModelRoute——getDomain
// itab fun[2] 调用点；其余方法零触达）。
type fakeAdmRepo struct {
	adm_manage_api_repo.Repo
	route map[string]map[string]string
	err   error
}

func (f *fakeAdmRepo) GetModelRoute(c gin_core.Context) (map[string]map[string]string, error, int) {
	return f.route, f.err, 0
}

// useConfig — 写临时 ext 配置文件并注入 configs 全局（getFreeEndpoint GetCnf→OpenaiResource
// 读取链真跑，b35 useConfig 先例同口径）。
func useConfig(t *testing.T, doc map[string]any) {
	t.Helper()
	b, err := json.Marshal(doc)
	if err != nil {
		t.Fatalf("marshal config: %v", err)
	}
	p := filepath.Join(t.TempDir(), "ext_cnf.json")
	if err := os.WriteFile(p, b, 0o600); err != nil {
		t.Fatalf("write config: %v", err)
	}
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = p
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

func useBrokenConfig(t *testing.T) {
	t.Helper()
	old := configs.GetConfig().ConfigExt.CnfFile
	configs.GetConfig().ConfigExt.CnfFile = filepath.Join(t.TempDir(), "missing.json")
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = old })
}

// useEnv — 注入 env.ActiveOverride（harness 桩注入面，披露见文件头）。
func useEnv(t *testing.T, envName string) {
	t.Helper()
	old := env.ActiveOverride
	env.ActiveOverride = envName
	t.Cleanup(func() { env.ActiveOverride = old })
}

// TestModelTransportAssembly — FUNC-0xd40920/FUNC-0xd33ae0：init 装载断言（克隆+TLS 关校验
// +DialContext 注入）。Clone 保留缺省字段以 MaxIdleConns 钉扎（DefaultTransport=100）。
func TestModelTransportAssembly(t *testing.T) {
	if modelTransport == nil {
		t.Fatal("modelTransport nil — init 装载缺失")
	}
	if &http.DefaultTransport != nil && modelTransport == http.DefaultTransport {
		t.Fatal("modelTransport 未克隆 DefaultTransport")
	}
	if modelTransport.TLSClientConfig == nil || !modelTransport.TLSClientConfig.InsecureSkipVerify {
		t.Fatalf("TLSClientConfig = %+v, want InsecureSkipVerify=true（0xd33b25 [RAX+0xa0]=1）",
			modelTransport.TLSClientConfig)
	}
	if modelTransport.DialContext == nil {
		t.Fatal("DialContext nil — hostsFirstDialContext funcval 0x19c1270 未注入（0xd33b6c）")
	}
	d := http.DefaultTransport.(*http.Transport)
	if modelTransport.MaxIdleConns != d.MaxIdleConns {
		t.Fatalf("MaxIdleConns = %d, want Clone 保留 %d", modelTransport.MaxIdleConns, d.MaxIdleConns)
	}
}

// TestDefaultDialerStaticInit — 包级 defaultDialer 静态初值钉扎（ELF @0x2253840 直读：
// Timeout@+0x00=30000000000 + KeepAlive@+0x40=30000000000 + FallbackDelay@+0x38=0，头注判 3——
// 勘误报告推断 B 的正面断言；字段身份按二进制自身 DWARF，复核 P1 勘误后三重钉扎）。
func TestDefaultDialerStaticInit(t *testing.T) {
	if defaultDialer == nil {
		t.Fatal("defaultDialer nil")
	}
	if defaultDialer.Timeout != 30*time.Second {
		t.Fatalf("Timeout = %v, want 30s（ELF +0x00=30000000000）", defaultDialer.Timeout)
	}
	if defaultDialer.KeepAlive != 30*time.Second {
		t.Fatalf("KeepAlive = %v, want 30s（ELF +0x40=30000000000，DWARF 字段身份复核 P1 勘误）", defaultDialer.KeepAlive)
	}
	if defaultDialer.FallbackDelay != 0 {
		t.Fatalf("FallbackDelay = %v, want 0（ELF +0x38=0，DWARF 布局全量钉扎）", defaultDialer.FallbackDelay)
	}
}

// TestRemoveImageMarkdown — FUNC-0xd375c0 表驱动：正则删除/双图非贪婪/残留 "!["/"!"/空串/
// 跨行不匹配（报告未决 1 钉扎：".*?" 不越 \n）。
func TestRemoveImageMarkdown(t *testing.T) {
	cases := []struct {
		in, want string
	}{
		{"", ""},
		{"plain text", "plain text"},
		{"![alt](http://x/y.png)", ""},
		{"hello ![a](u) world", "hello  world"},
		{"![a](x)![b](y)", ""},     // 非贪婪双图全删
		{"![", ""},                 // 残留 "![" 前缀（0x5b21 分支）
		{"![trunc", "trunc"},       // 截断输入：正则未命中→前缀切除
		{"!abc", "abc"},            // 残留 "!" 前缀（0x21 分支）
		{"!", ""},                  // 单字节残留
		{"![a](x\ny)", "a](x\ny)"}, // 跨行不匹配（. 不匹配 \n）→ 仅 "![" 前缀切除
	}
	for i, c := range cases {
		if got := removeImageMarkdown(c.in); got != c.want {
			t.Fatalf("case %d removeImageMarkdown(%q) = %q, want %q", i, c.in, got, c.want)
		}
	}
}

// TestLookupLocalHosts — FUNC-0xd33d80：命中返回首列 / EqualFold 大小写不敏感 /
// 未命中空串（依赖本机 /etc/hosts 含 localhost——文件头披露）。
func TestLookupLocalHosts(t *testing.T) {
	if got := lookupLocalHosts("localhost"); got == "" {
		t.Fatal("lookupLocalHosts(localhost) = \"\", want 本机 /etc/hosts 命中（fields[0]）")
	}
	if got := lookupLocalHosts("LOCALHOST"); got == "" {
		t.Fatal("lookupLocalHosts(LOCALHOST) = \"\", want EqualFold 命中（0xd33efa）")
	}
	if got := lookupLocalHosts("no-such-host-0d3f.invalid"); got != "" {
		t.Fatalf("lookupLocalHosts(未列主机) = %q, want \"\"", got)
	}
}

// TestHostsFirstDialContext — FUNC-0xd33ba0：SplitHostPort 错误直拨路径 / hosts 命中改写
// 成功拨号（本地通配监听，零真实上游）/ 未命中环回拒绝。
func TestHostsFirstDialContext(t *testing.T) {
	t.Run("SplitHostPortErrDirectDial", func(t *testing.T) {
		// 0xd33bed JNZ 0xd33ceb：无端口地址解析失败 → defaultDialer 直拨原地址（地址缺失端口
		// 在拨号器内同样报错，零网络出站）。
		conn, err := hostsFirstDialContext(context.Background(), "tcp", "no-port-here")
		if err == nil {
			conn.Close()
			t.Fatal("SplitHostPort 错误路径未透传错误")
		}
	})
	t.Run("HostsHitRewriteDial", func(t *testing.T) {
		// hosts 命中改写（localhost→本机映射 IP，IPv6 时走方括号拼接分支）+ defaultDialer
		// 直连本地通配监听（0xd33cae/0xd33ce0）。
		ln, err := net.Listen("tcp", ":0") // 通配：任意本机映射 IP 皆可达
		if err != nil {
			t.Fatalf("listen: %v", err)
		}
		defer ln.Close()
		port := ln.Addr().(*net.TCPAddr).Port
		conn, err := hostsFirstDialContext(context.Background(), "tcp", fmt.Sprintf("localhost:%d", port))
		if err != nil {
			t.Fatalf("hosts 命中拨号 = %v, want 本地成功", err)
		}
		conn.Close()
	})
	t.Run("MissKeepsAddrRefused", func(t *testing.T) {
		// 0xd33c05 TEST RBX 空串路径：环回未监听端口（127.0.0.2:1）保持原地址直连 → 立即拒绝，
		// 零 DNS、零外网。
		if conn, err := hostsFirstDialContext(context.Background(), "tcp", "127.0.0.2:1"); err == nil {
			conn.Close()
			t.Fatal("环回未监听端口拨号意外成功")
		}
	})
}

// TestGetDomain — FUNC-0xd33f40：非私有化门 "" / api-key 组内命中 / 键空 env.Active() 兜底 /
// modelType 未命中 "" / GetModelRoute 错误 ""。
func TestGetDomain(t *testing.T) {
	useEnv(t, "prod")
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		"m1": {"key-a": "http://by-key", "prod": "http://by-env"},
	}}}
	if got := r.getDomain(newMockContext().withPrivate(false), "scene-dead", "m1"); got != "" {
		t.Fatalf("非私有化 = %q, want \"\"（0xd33f78 JZ 直落）", got)
	}
	if got := r.getDomain(newMockContext().withPrivate(true).withKey("key-a"), "scene-dead", "m1"); got != "http://by-key" {
		t.Fatalf("api-key 命中 = %q, want http://by-key（0xd33fd5/0xd34019）", got)
	}
	if got := r.getDomain(newMockContext().withPrivate(true).withKey("key-z"), "scene-dead", "m1"); got != "http://by-env" {
		t.Fatalf("键空 env 兜底 = %q, want http://by-env（0xd3402e env.active 路径）", got)
	}
	if got := r.getDomain(newMockContext().withPrivate(true).withKey("key-a"), "scene-dead", "missing-model"); got != "" {
		t.Fatalf("modelType 未命中 = %q, want \"\"（0xd33fb5 ok=false）", got)
	}
	rErr := &repo{admManageApi: &fakeAdmRepo{err: fmt.Errorf("adm down")}}
	if got := rErr.getDomain(newMockContext().withPrivate(true).withKey("key-a"), "scene-dead", "m1"); got != "" {
		t.Fatalf("GetModelRoute 错误 = %q, want \"\"（0xd33f9a）", got)
	}
}

// TestGetFreeEndpoint — FUNC-0xd36e80：modelType 命中（oneapi 过滤+OrganizationId 去重+
// ApiKey 随机成员）/ "default" 缺省键回退 / GetCnf 错误三零串 / len(ApiKey)=0 panicIndex
// 边界钉扎（报告风险点）。
func TestGetFreeEndpoint(t *testing.T) {
	t.Run("HitAndOneapiFilter", func(t *testing.T) {
		useConfig(t, map[string]any{"openai_resource": map[string]any{
			"m1": []any{
				map[string]any{"channel": "oneapi", "api_base": "http://api1",
					"api_key": []any{"k0", "k1"}, "organization_id": "org-1"},
				map[string]any{"channel": "other", "api_base": "http://excluded",
					"api_key": []any{"e0"}, "organization_id": "org-x"},
				map[string]any{"channel": "oneapi", "api_base": "http://dup-base",
					"api_key": []any{"d0", "d1"}, "organization_id": "org-1"},
				map[string]any{"channel": "oneapi", "api_base": "http://api2",
					"api_key": []any{"x0", "x1"}, "organization_id": "org-2"},
			},
		}})
		r := &repo{}
		channel, apiBase, apiKey := r.getFreeEndpoint(newMockContext(), "m1", 0)
		if channel != "oneapi" {
			t.Fatalf("channel = %q, want oneapi（0x10f2da6 memequal 过滤）", channel)
		}
		// 去重后仅 org-1（覆写为 http://dup-base）与 org-2（http://api2）两候选；org-x 被
		// oneapi 过滤排除（http://excluded 不在集合）。
		switch apiBase {
		case "http://dup-base":
			if apiKey != "d0" && apiKey != "d1" {
				t.Fatalf("org-1 键 = %q, want d0/d1", apiKey)
			}
		case "http://api2":
			if apiKey != "x0" && apiKey != "x1" {
				t.Fatalf("org-2 键 = %q, want x0/x1", apiKey)
			}
		default:
			t.Fatalf("apiBase = %q, want dup-base/api2（oneapi 过滤+去重）", apiBase)
		}
	})
	t.Run("DefaultKeyFallback", func(t *testing.T) {
		useConfig(t, map[string]any{"openai_resource": map[string]any{
			"m1":      []any{map[string]any{"channel": "other", "api_key": []any{}, "organization_id": "o"}},
			"default": []any{map[string]any{"channel": "oneapi", "api_base": "http://def-base", "api_key": []any{"def0", "def1"}, "organization_id": "org-def"}},
		}})
		r := &repo{}
		channel, apiBase, apiKey := r.getFreeEndpoint(newMockContext(), "missing-model", 0)
		if channel != "oneapi" || apiBase != "http://def-base" {
			t.Fatalf("缺省键回退 = %q/%q, want oneapi/http://def-base（0xd37016 \"default\" mapaccess1）", channel, apiBase)
		}
		if apiKey != "def0" && apiKey != "def1" {
			t.Fatalf("缺省键 = %q, want def0/def1", apiKey)
		}
	})
	t.Run("GetCnfErrorThreeZeroStrings", func(t *testing.T) {
		useBrokenConfig(t)
		r := &repo{}
		channel, apiBase, apiKey := r.getFreeEndpoint(newMockContext(), "m1", 0)
		if channel != "" || apiBase != "" || apiKey != "" {
			t.Fatalf("GetCnf 错误 = %q/%q/%q, want 三零串（0xd37305-0xd37312）", channel, apiBase, apiKey)
		}
	})
	t.Run("EmptyApiKeySlicePanics", func(t *testing.T) {
		// len(ApiKey)=0 时 rand.Intn(2) 任意索引越界 → panicIndex（0xd37528 JNC 0xd3756b，
		// 报告风险点/P10 候选钉扎）。无 oneapi 入选 → random 零值 → 恒 panic（确定性）。
		useConfig(t, map[string]any{"openai_resource": map[string]any{
			"m1": []any{map[string]any{"channel": "other", "api_key": []any{}, "organization_id": "o"}},
		}})
		r := &repo{}
		defer func() {
			if recover() == nil {
				t.Fatal("len(ApiKey)=0 未 panic——与 0xd37528 边界检查不符")
			}
		}()
		r.getFreeEndpoint(newMockContext(), "m1", 0)
	})
}

// ── P07-B37 第二波测试面（GetResult 族：FUNC-0xd340c0 主入口 + FUNC-0xd361e0 func1 中继闭包
//    + func1.1/1.2/1.3 once 信号闭包 + client.go:31/37/43 折叠件 func2..func7）──────────────
//
// 出站纪律（ISSUE-P06-060）：全部经 httptest 本地环回服务（127.0.0.1 随机端口）驱动，零真实
// 上游出站；路由经 fakeAdmRepo.GetModelRoute 指向本地服务（getDomain 生产链真跑）。
// 装配形态说明：任务面所述「FilterChain 装配形态」经 asm 复核不存在于本函数——
// FUNC-0xd340c0 全部 1450 指令零 httplib/AddFilters/NewBeegoRequest 调用边（disassembly.asm
// grep 空集），GetResult 客户端装配面为 r3labs/sse NewClient 六 opts 闭包 +
// Connection=modelTransport + Header.Clone 内联展开；beego httplib/httplib_filter 为
// sensitive_word_repo（B35 已测）及 GetResultNotStream（后续波）消费面。本套件按 asm 事实
// 断言 sse 装配形态（Method=POST/四头/Body/透传/覆写）。
// 流式 vs 非流式分叉：本波钉扎流式分叉（GetResult），非流式分叉属 FUNC-0xd376c0 后续波。
//
// 并发面：func1 经 SubscribeWithContext select 循环与 GetResult 同 goroutine 同步调用
// （MOD-038 FUNC-0xd2d240 CALL RCX @0xd2d752），mockContext 仅被该 goroutine 触达，-race 下
// 无跨 goroutine 读写；读循环 goroutine 仅经 eventChan/errorChan 通信（channel happens-before）。

// collectReply — replyChan 抽取至 end 终态（带超时防挂；end 为 GetResult 无条件终态事件）。
func collectReply(t *testing.T, replyChan chan *sse.Event) (messages []*sse.Event, end *sse.Event) {
	t.Helper()
	for {
		select {
		case ev := <-replyChan:
			if string(ev.Event) == "end" {
				return messages, ev
			}
			messages = append(messages, ev)
		case <-time.After(5 * time.Second):
			t.Fatal("replyChan 未在 5s 内收到 end 终态事件（0xd355af chansend1）")
		}
	}
}

// assertOnceSignal — replySig 恰好一次（once 三分支共享：0xd362e3/0xd364ac/0xd36b2c）。
func assertOnceSignal(t *testing.T, replySig chan struct{}) {
	t.Helper()
	select {
	case <-replySig:
	default:
		t.Fatal("replySig 未收到信号——once.Do 完成信号缺失")
	}
	select {
	case <-replySig:
		t.Fatal("replySig 收到多余信号——sync.Once 语义破坏（func1.1/1.2/1.3 应共享一次）")
	default:
	}
}

// sseData — 单行 SSE data 块（processEvent 按行解析后 Data 即 payload，MOD-038 client.go:351）。
func sseData(payload string) string { return "data: " + payload + "\n\n" }

// TestGetResultRouteNotFound — FUNC-0xd340c0 路由缺失门（0xd34200 TEST RBX → 0xd34871 错误块）：
// err 文案 0x1116397 "未找到业务模型路由配置"（33B UTF-8）+ 10132（0x2794 @0xd349d7；R4W 勘误：
// 初版 10100 系报告面十六进制换算误差，0x2794=10132）。
func TestGetResultRouteNotFound(t *testing.T) {
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{}}}
	err, code := r.GetResult(newMockContext().withPrivate(true).withKey("k"), "m1",
		json.RawMessage("{}"), make(chan struct{}, 1), make(chan *sse.Event, 4))
	if code != 10132 {
		t.Fatalf("code = %d, want 10132（0x2794 路由缺失）", code)
	}
	if err == nil || err.Error() != "未找到业务模型路由配置" {
		t.Fatalf("err = %v, want 未找到业务模型路由配置（0x1116397 ELF 直读）", err)
	}
}

// TestGetResultStreamRelay — FUNC-0xd340c0/FUNC-0xd361e0 主链：sse 客户端装配面（func2..func7）
// + Zhinaoextra 透传 + func1 中继协议（message 改写转发/Usage 面板/once 信号/终态 end）+
// Context 侧写面 + GetCnf 错误分支缺省行为（useBrokenConfig：saas 面/超时面双 err 路径）。
func TestGetResultStreamRelay(t *testing.T) {
	useBrokenConfig(t) // GetCnf 两处调用（0xd34273/0xd35213）均走 err 缺省：saasApikey=""、timeout=600
	var gotMethod string
	var gotHeader http.Header
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotMethod = req.Method
		gotHeader = req.Header
		gotBody, _ = io.ReadAll(req.Body)
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData(`{"id":"resp-9","created":123,"choices":[{"delta":{"content":"he"}}]}`))
		io.WriteString(w, sseData(`{"id":"resp-9","created":123,"choices":[{"delta":{"content":"y"}}],"usage":{"prompt_tokens":5,"completion_tokens":7,"total_tokens":12}}`))
		w.(http.Flusher).Flush()
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()

	modelParam := json.RawMessage(`{"model":"m1","messages":[{"role":"user","content":"hi"}],"stream":true}`)
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a").withRequestID("req-777").withOrg(42).withModel("m1")
	ctx.header = http.Header{
		"Zhinaoextra-Trace": []string{"v9"},
		"X-Ignored":         []string{"no"},
	}
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		"m1": {"key-a": srv.URL},
	}}}
	err, code := r.GetResult(ctx, "m1", modelParam, replySig, replyChan)
	if err != nil || code != 0 {
		t.Fatalf("GetResult = %v/%d, want nil/0（EOF→nil error，fork readLoop 终局差异见 MOD-038）", err, code)
	}

	// 装配面：Method（FUNC-0xd40960：[c+0xa0] GET→POST 覆写）
	if gotMethod != http.MethodPost {
		t.Fatalf("method = %s, want POST（func2 0xd40960）", gotMethod)
	}
	// 四头（func3/func4/func5/func6；Get 键名经 CanonicalMIMEHeaderKey 归一）
	if gotHeader.Get("Content-Type") != "application/json" {
		t.Fatalf("Content-Type = %q, want application/json（func3 0xd36e00）", gotHeader.Get("Content-Type"))
	}
	if got, want := gotHeader.Get("Authorization"), "Bearer key-a"; got != want {
		t.Fatalf("Authorization = %q, want %q（func4 0xd36d80；useBrokenConfig 下 saas 覆写不触发）", got, want)
	}
	if got, want := gotHeader.Get("360GPT-Organization"), "42"; got != want {
		t.Fatalf("360GPT-Organization = %q, want %q（func5 0xd36d00 FormatInt）", got, want)
	}
	if got, want := gotHeader.Get("u-request-id"), "req-777"; got != want {
		t.Fatalf("u-request-id = %q, want %q（func6 0xd36c80）", got, want)
	}
	// Body（func7 0xd36c20：paramBytes 原样）
	if string(gotBody) != string(modelParam) {
		t.Fatalf("body = %q, want %q（func7/SubscribeWithContext stream 同源）", gotBody, modelParam)
	}
	// Zhinaoextra 透传（0xd34d77-0xd34e67）：剥前缀取首值；非前缀键不透传
	if got, want := gotHeader.Get("Trace"), "v9"; got != want {
		t.Fatalf("Trace = %q, want %q（Zhinaoextra-TrimPrefix 透传）", got, want)
	}
	if gotHeader.Get("X-Ignored") != "" {
		t.Fatalf("X-Ignored = %q, want 不透传（非 Zhinaoextra- 前缀 0xd34dc5 JZ 跳过）", gotHeader.Get("X-Ignored"))
	}

	// 中继协议：两条 message + 终态 end/ok
	messages, endEv := collectReply(t, replyChan)
	if len(messages) != 2 {
		t.Fatalf("message 数 = %d, want 2（两内容片中继）", len(messages))
	}
	wantContent := []string{"he", "y"}
	for i, ev := range messages {
		if string(ev.Event) != "message" {
			t.Fatalf("message[%d].Event = %q, want message（0xd36a44 内联字节）", i, ev.Event)
		}
		var resp openai_model_entity.OpenaiResponse
		if err := json.Unmarshal(ev.Data, &resp); err != nil {
			t.Fatalf("message[%d] Data 不可解析: %v", i, err)
		}
		if resp.Id != "req-777|resp-9" {
			t.Fatalf("message[%d].Id = %q, want req-777|resp-9（func1 concatstring3 改写 @0xd3688a）", i, resp.Id)
		}
		if resp.Model != "m1" {
			t.Fatalf("message[%d].Model = %q, want m1（RequestModelString 取请求模型 @0xd36973）", i, resp.Model)
		}
		if resp.Created != 123 {
			t.Fatalf("message[%d].Created = %d, want 123（Choices/Created 保留 @0xd369af）", i, resp.Created)
		}
		if len(resp.Choices) != 1 || resp.Choices[0].Delta.Content != wantContent[i] {
			t.Fatalf("message[%d].Choices = %+v, want delta.content=%q（原样保留）", i, resp.Choices, wantContent[i])
		}
	}
	if endEv == nil || string(endEv.Event) != "end" || string(endEv.Data) != "ok" {
		t.Fatalf("终态事件 = %+v, want {end ok}（0xd354fa-0xd35593 内联字节装配）", endEv)
	}
	assertOnceSignal(t, replySig) // func1.3 消耗 once；[DONE] 分支 func1.1 no-op

	// Context 侧写面
	if ctx.store["dst_url"] != srv.URL {
		t.Fatalf("dst_url = %v, want %v（0xd3424b Set）", ctx.store["dst_url"], srv.URL)
	}
	if ctx.store["real_model"] != "m1" {
		t.Fatalf("real_model = %v, want m1（0xd35103 Set）", ctx.store["real_model"])
	}
	if ctx.store["prompt_tokens"] != 5 || ctx.store["completion_tokens"] != 7 || ctx.store["total_tokens"] != 12 {
		t.Fatalf("Usage 面板 = %v/%v/%v, want 5/7/12（func1 三阈值 Set @0xd363d5/0xd3641a/0xd36460）",
			ctx.store["prompt_tokens"], ctx.store["completion_tokens"], ctx.store["total_tokens"])
	}
	if _, ok := ctx.store["model_first_word_cost"].(int64); !ok {
		t.Fatalf("model_first_word_cost 缺失——func1 首片 Set（0xd36517 键 21B，asm 直读补正报告面缺载）")
	}
	if _, ok := ctx.store["model_cost"].(int64); !ok {
		t.Fatalf("model_cost 缺失——0xd354a0 Set")
	}
	if _, ok := ctx.store["model_interval_cost"].(int64); !ok {
		t.Fatalf("model_interval_cost 缺失——0xd354e3 Set（modelWordMaxIntervalCost 订阅后回读）")
	}
}

// TestGetResultStreamEmptyChoicesOnce — func1.2 空 Choices 分支（0xd3646a → once 信号后丢弃）：
// 空片不中继；随后 [DONE] 的 func1.1 被 once 抑制（信号恰一次）；无首片故无 first_word_cost。
func TestGetResultStreamEmptyChoicesOnce(t *testing.T) {
	useBrokenConfig(t)
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData(`{"id":"e1"}`)) // 无 choices
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a").withModel("m1")
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		"m1": {"key-a": srv.URL},
	}}}
	if err, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), replySig, replyChan); err != nil || code != 0 {
		t.Fatalf("GetResult = %v/%d, want nil/0", err, code)
	}
	messages, endEv := collectReply(t, replyChan)
	if len(messages) != 0 {
		t.Fatalf("空 Choices 片被中继（%d 条）——func1.2 return 语义破坏（0xd364b1）", len(messages))
	}
	if string(endEv.Event) != "end" || string(endEv.Data) != "ok" {
		t.Fatalf("终态 = %+v, want {end ok}", endEv)
	}
	assertOnceSignal(t, replySig) // func1.2 消耗；func1.1/func1.3 no-op
	if _, ok := ctx.store["model_first_word_cost"]; ok {
		t.Fatal("无内容片却写入 model_first_word_cost——isFirst 分支条件破坏（0xd364c5）")
	}
	if _, ok := ctx.store["prompt_tokens"]; ok {
		t.Fatal("无 Usage 片却写入 prompt_tokens——Usage 判空分支破坏（0xd36394）")
	}
}

// TestGetResultErrorClassification — FUNC-0xd340c0 错误分类五岔（err→errno 映射逐面钉扎）：
// 429→10133（0x2795）/400+content_filter→10136+third_risk（0x2798）/400+Message→10137（0x2799）/
// 400+不可解析→10134（0x2796）/其余→10132（0x2794）。返回 err 文案面：10133=全量 sse 消息、
// 10134/10136/10137=TrimPrefix 后 body。（R4W 勘误：初版 1010x 系报告面十六进制换算误差，
// 0x2794 族=10132 族——调用方 FUNC-0xe034e0 以 10133→429 特判交叉印证。）
func TestGetResultErrorClassification(t *testing.T) {
	cases := []struct {
		name       string
		status     int
		body       string
		wantCode   int
		wantErr    string
		extraCheck func(t *testing.T, ctx *mockContext)
	}{
		{
			name: "GpuBusy429", status: 429, body: "busy", wantCode: 10133,
			wantErr: "could not connect to stream: Too Many Requests busy",
		},
		{
			name: "ContentFilter400", status: 400,
			body:     `{"error":{"code":"content_filter","message":"blocked"}}`,
			wantCode: 10136,
			wantErr:  `{"error":{"code":"content_filter","message":"blocked"}}`,
			extraCheck: func(t *testing.T, ctx *mockContext) {
				if ctx.store["third_risk"] != true {
					t.Fatalf("third_risk = %v, want true（0xd35a64 Set bool 静态 0x2212ac8）", ctx.store["third_risk"])
				}
			},
		},
		{
			name: "ErrorMessage400", status: 400,
			body:     `{"error":{"code":"any","message":"bad input"}}`,
			wantCode: 10137,
			wantErr:  `{"error":{"code":"any","message":"bad input"}}`,
		},
		{
			name: "Unparseable400", status: 400, body: "not-json", wantCode: 10134, wantErr: "not-json",
		},
		{
			name: "Default500", status: 500, body: "oops", wantCode: 10132,
			wantErr: "could not connect to stream: Internal Server Error oops",
		},
	}
	for _, c := range cases {
		t.Run(c.name, func(t *testing.T) {
			srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
				w.WriteHeader(c.status)
				io.WriteString(w, c.body)
			}))
			defer srv.Close()
			r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
				"m1": {"key-a": srv.URL},
			}}}
			ctx := newMockContext().withPrivate(true).withKey("key-a")
			err, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), make(chan struct{}, 1), make(chan *sse.Event, 4))
			if code != c.wantCode {
				t.Fatalf("code = %d, want %d", code, c.wantCode)
			}
			if err == nil || err.Error() != c.wantErr {
				t.Fatalf("err = %v, want %q", err, c.wantErr)
			}
			if c.extraCheck != nil {
				c.extraCheck(t, ctx)
			}
		})
	}
}

// TestGetResultResponsibilityRewrite — responsibility 模型 Saas 态双改写（GetCnf 正常分支）：
// 请求体 model 字段改写 "responsibility"（0xd343bc-0xd343df）+ Authorization 覆写为
// "Bearer "+SaasApikey（0xd34ef1-0xd34f40，覆盖 func4 捕获值）；scene 取 so_model（死参，无观测面）。
func TestGetResultResponsibilityRewrite(t *testing.T) {
	useConfig(t, map[string]any{
		"saas_apikey":                   "saas-test-key",
		"use_ascend_safety_reply_model": true,
	})
	var gotHeader http.Header
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotHeader = req.Header
		gotBody, _ = io.ReadAll(req.Body)
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	respModel := "360gpt-turbo-32k-responsibility"
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		respModel: {"key-a": srv.URL},
	}}}
	modelParam := json.RawMessage(`{"model":"360gpt-turbo-32k-responsibility","messages":[],"stream":true}`)
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a").withModel(respModel)
	if err, code := r.GetResult(ctx, respModel, modelParam, replySig, replyChan); err != nil || code != 0 {
		t.Fatalf("GetResult = %v/%d, want nil/0", err, code)
	}
	if got, want := gotHeader.Get("Authorization"), "Bearer saas-test-key"; got != want {
		t.Fatalf("Authorization = %q, want %q（Saas 覆写 func4 值 @0xd34f40）", got, want)
	}
	var p openai_model_entity.OpenaiModelParams
	if err := json.Unmarshal(gotBody, &p); err != nil {
		t.Fatalf("重写体不可解析: %v（body=%q）", err, gotBody)
	}
	if p.Model != "responsibility" {
		t.Fatalf("body.model = %q, want responsibility（ascend 安全答复改写 @0xd343bc）", p.Model)
	}
	if _, ok := ctx.store["dst_url"]; !ok {
		t.Fatal("dst_url 缺失——路由写 Context 面缺失")
	}
	messages, endEv := collectReply(t, replyChan)
	if len(messages) != 0 || string(endEv.Event) != "end" {
		t.Fatalf("仅 [DONE] 流 = %d message/%+v, want 0/{end ok}", len(messages), endEv)
	}
	assertOnceSignal(t, replySig) // func1.1（[DONE] 分支）消耗——isFirst 原值 true 时的 first-done 日志路径无观测面（log.Error 副作用不落盘）
}

// TestGetResultClientHeaderNilTolerant — c.Header() 为 nil map 时透传循环跳过（0xd34816 TEST
// RAX → 0xd34cc5 直落），流照常中继（hiter 对 nil map 零迭代）。
func TestGetResultClientHeaderNilTolerant(t *testing.T) {
	useBrokenConfig(t)
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		"m1": {"key-a": srv.URL},
	}}}
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a")
	ctx.header = nil // 显式 nil：mockContext.Header 兜底空 map（fun[19] 非 nil 返回），透传循环空转
	if err, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), replySig, replyChan); err != nil || code != 0 {
		t.Fatalf("GetResult = %v/%d, want nil/0", err, code)
	}
	messages, endEv := collectReply(t, replyChan)
	if len(messages) != 0 || string(endEv.Event) != "end" {
		t.Fatalf("终局 = %d message/%+v, want 0/{end ok}", len(messages), endEv)
	}
	assertOnceSignal(t, replySig)
}

// ── P07-B37 第三波测试面（GetResultNotStream 双函数 + UploadFile 三函数）──────────────────
//
// 出站纪律（ISSUE-P06-060）：GetResultNotStream 经 fakeAdmRepo 路由至 httptest 本地环回
// （beego getResponse 生产链真跑，modelTransport/hostsFirstDialContext 与 wave-2 同面）；
// UploadFile 端点硬编码 api.moonshot.cn 不可注入，经 http.DefaultTransport 全局注入拦截
// （文件头披露 3）。错误码族按 asm 直读 10132 族钉扎（repo_result.go 头注判 10f——
// wave-1 GetResult 已交付码值分叉留主会话裁定，本套件不代断言其正误）。

// withKV — 第三波消费键通用注入（messages_outer/datasets，intid 键读取器契约）。
func (m *mockContext) withKV(key string, value any) *mockContext {
	m.store[key] = value
	m.exist[key] = true
	return m
}

// TestGetResultNotStreamRouteNotFound — FUNC-0xd376c0 路由缺失门（0xd377f2 TEST RBX →
// 0xd38371）：err 文案 0x1116397 "未找到业务模型路由配置" + 10132（0x2794 @0xd384ec，
// 头注判 10f）。零 HTTP 出站（错误闸在请求构造前）。
func TestGetResultNotStreamRouteNotFound(t *testing.T) {
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{}}}
	reply, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("k"), "m1", json.RawMessage("{}"))
	if code != 10132 {
		t.Fatalf("code = %d, want 10132（0x2794 路由缺失，判 10f）", code)
	}
	if err == nil || err.Error() != "未找到业务模型路由配置" {
		t.Fatalf("err = %v, want 未找到业务模型路由配置（0x1116397 ELF 直读）", err)
	}
	if reply != nil {
		t.Fatalf("reply = %v, want nil（0xd384c0 双零串返回槽）", reply)
	}
}

// TestGetResultNotStreamSuccessRoundTrip — FUNC-0xd376c0 主链（S1-S8+S11+S13+S14）：
// beego POST 装配面（判 10b/10c/10d）+ Content string 清洗 + reply 重组面（判 10h：
// Usage cache 对零回填、Id 拼接、Messages/Context 注入）+ Context 侧写面。
func TestGetResultNotStreamSuccessRoundTrip(t *testing.T) {
	useBrokenConfig(t) // GetCnf err 路径：saasApiKey=""/useSaes=false/timeout=600（0xd379d8 区直落）——saes 覆写不触发
	var gotMethod string
	var gotHeader http.Header
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotMethod = req.Method
		gotHeader = req.Header
		gotBody, _ = io.ReadAll(req.Body)
		w.Header().Set("Channel-Id", "ch-9") // S12 default 分支读取面（成功路径不触达）
		io.WriteString(w, `{"choices":[{"message":{"role":"assistant","content":"hello ![x](y) world"},"finish_reason":"stop","index":0,"logprobs":null}],"created":123,"id":"resp-1","model":"upstream-m","object":"chat.completion","usage":{"completion_tokens":7,"prompt_tokens":5,"total_tokens":12,"prompt_cache_hit_tokens":99,"prompt_cache_miss_tokens":3}}`)
	}))
	defer srv.Close()
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		"m1": {"key-a": srv.URL},
	}}}
	modelParam := json.RawMessage(`{"model":"m1","messages":[{"role":"user","content":"hi"}],"stream":false}`)
	ctx := newMockContext().withPrivate(true).withKey("key-a").withRequestID("req-1").withOrg(42).withModel("m1").
		withKV("messages_outer", `{"a":1}`).withKV("datasets", `{"d":2}`)
	ctx.header = http.Header{
		"Zhinaoextra-Trace": []string{"v1", "v2"}, // 透传仅取首值 vv[0]（0xd3897e）
		"X-Ignored":         []string{"no"},
	}
	reply, err, code := r.GetResultNotStream(ctx, "m1", modelParam)
	if err != nil || code != 0 {
		t.Fatalf("GetResultNotStream = %v/%d, want nil/0（成功出口 @0xd3ab1b）", err, code)
	}

	// 装配面：POST + body 原样透传（client.Body 0xd08580）+ 四头（判 10d）
	if gotMethod != http.MethodPost {
		t.Fatalf("method = %s, want POST（NewBeegoRequestWithCtx 0xd37ca9）", gotMethod)
	}
	if string(gotBody) != string(modelParam) {
		t.Fatalf("body = %q, want %q（非 responsibility 原样透传 @0xd37b77）", gotBody, modelParam)
	}
	if gotHeader.Get("Content-Type") != "application/json" {
		t.Fatalf("Content-Type = %q, want application/json（0xd37d33 Canonical+mapassign）", gotHeader.Get("Content-Type"))
	}
	if got, want := gotHeader.Get("Authorization"), "Bearer key-a"; got != want {
		t.Fatalf("Authorization = %q, want %q（0xd37df2 concatstring2；useBrokenConfig 下 saes 覆写不触发）", got, want)
	}
	if got, want := gotHeader.Get("360GPT-Organization"), "42"; got != want {
		t.Fatalf("360GPT-Organization = %q, want %q（0xd37f12 FormatInt）", got, want)
	}
	if got, want := gotHeader.Get("u-request-id"), "req-1"; got != want {
		t.Fatalf("u-request-id = %q, want %q（0xd3802a）", got, want)
	}
	// Zhinaoextra 透传（判 10d）：剥前缀取首值；非前缀键不透传
	if got, want := gotHeader.Get("Trace"), "v1"; got != want {
		t.Fatalf("Trace = %q, want %q（vv[0] 首值 0xd3897e；第二值 v2 不透传）", got, want)
	}
	if gotHeader.Get("X-Ignored") != "" {
		t.Fatalf("X-Ignored = %q, want 不透传（HasPrefix 未命中 0xd38905 JZ）", gotHeader.Get("X-Ignored"))
	}

	// reply 重组面
	if reply == nil {
		t.Fatal("reply nil")
	}
	var out openai_model_entity.OpenaiNotStreamResponse
	if err := json.Unmarshal(reply, &out); err != nil {
		t.Fatalf("reply 不可解析: %v（body=%q）", err, reply)
	}
	if out.Id != "req-1|resp-1" {
		t.Fatalf("Id = %q, want req-1|resp-1（concatstring3 @0xd3a8b4）", out.Id)
	}
	if out.Model != "m1" {
		t.Fatalf("Model = %q, want m1（RequestModelString 取请求模型 @0xd3a8d9）", out.Model)
	}
	if out.Created != 123 {
		t.Fatalf("Created = %d, want 123（+0x18 透传 @0xd3a91b）", out.Created)
	}
	if out.Object != "" {
		t.Fatalf("Object = %q, want 零值（重组不回填 @0xd3a913-0xd3aa03 零写入）", out.Object)
	}
	if len(out.Choices) != 1 {
		t.Fatalf("Choices 数 = %d, want 1（append 式清洗循环 @0xd3a442）", len(out.Choices))
	}
	if got, want := out.Choices[0].Message.Content, "hello  world"; got != want {
		t.Fatalf("Content = %q, want %q（string 三岔 @0xd3a2ba + removeImageMarkdown @0xd3a2eb）", got, want)
	}
	if out.Choices[0].Message.Role != "assistant" || out.Choices[0].FinishReason != "stop" || out.Choices[0].Index != 0 {
		t.Fatalf("Choices[0] 其余字段 = %+v, want 直拷保留（0xd3a326-0xd3a43a 逐槽）", out.Choices[0])
	}
	// 判 10h：Usage 三字段回填 + cache 对零值（asm 0xd3a987-0xd3a9a3 仅 24B 拷贝）
	if out.Usage.PromptTokens != 5 || out.Usage.CompletionTokens != 7 || out.Usage.TotalTokens != 12 {
		t.Fatalf("Usage = %+v, want 5/7/12（三字段装配）", out.Usage)
	}
	if out.Usage.PromptCacheHitTokens != 0 || out.Usage.PromptCacheMissTokens != 0 {
		t.Fatalf("Usage cache 对 = %d/%d, want 0/0（asm 零回填直证，判 10h 勘误报告面 Usage 整体拷贝）",
			out.Usage.PromptCacheHitTokens, out.Usage.PromptCacheMissTokens)
	}
	if string(out.Messages) != `{"a":1}` {
		t.Fatalf("Messages = %q, want {\"a\":1}（ParamMessageOuterString json.Valid 通过注入 @0xd3a7f8）", out.Messages)
	}
	if string(out.Context) != `{"d":2}` {
		t.Fatalf("Context = %q, want {\"d\":2}（ResponseDatasetsInfoString 注入 @0xd3a854）", out.Context)
	}

	// Context 侧写面
	if ctx.store["dst_url"] != srv.URL {
		t.Fatalf("dst_url = %v, want %v（0xd3783d Set）", ctx.store["dst_url"], srv.URL)
	}
	if ctx.store["real_model"] != "m1" {
		t.Fatalf("real_model = %v, want m1（0xd3795d Set）", ctx.store["real_model"])
	}
	if ctx.store["prompt_tokens"] != 5 || ctx.store["completion_tokens"] != 7 || ctx.store["total_tokens"] != 12 {
		t.Fatalf("Usage 面板 = %v/%v/%v, want 5/7/12（三 JLE 门 Set @0xd3aa14/0xd3aa59/0xd3aaa0）",
			ctx.store["prompt_tokens"], ctx.store["completion_tokens"], ctx.store["total_tokens"])
	}
	if _, ok := ctx.store["model_cost"].(int64); !ok {
		t.Fatalf("model_cost = %v, want int64（0xd38ed2 Set）", ctx.store["model_cost"])
	}
	if _, ok := ctx.store["third_risk"]; ok {
		t.Fatalf("third_risk = %v, want 未置（FinishReason=stop 不命中 0xd3a513）", ctx.store["third_risk"])
	}
}

// TestGetResultNotStreamContentUnionTypes — S13 Content iface 三岔/内层循环（0xd3a25a-0xd3ad54）：
// []interface{} 元素 string 直拼 / map[string]interface{} 仅 string 值拼接 / 其余类型跳过
// （comma-ok 语义 0xd3ad07-0xd3ad1b，非 panic）。
func TestGetResultNotStreamContentUnionTypes(t *testing.T) {
	useBrokenConfig(t)
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		// content = ["a", {"k1":"b","k2":123,"k3":["nested"]}, 456, {"only-map"}]
		// 期望 input = "a" + "b"（唯一 string 值）→ removeImageMarkdown 原样 "ab"；单 map 元素
		// 无 string 值贡献空段。456/嵌套数组跳过（hash 未命中 0xd3ac33 JNZ→0xd3ac9c）。
		io.WriteString(w, `{"choices":[{"message":{"role":"a","content":["a",{"k1":"b","k2":123,"k3":["nested"]},456,{"x":1}]},"finish_reason":"stop"}],"created":1,"id":"u","usage":{"prompt_tokens":0}}`)
	}))
	defer srv.Close()
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
	reply, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
	if err != nil || code != 0 {
		t.Fatalf("GetResultNotStream = %v/%d, want nil/0", err, code)
	}
	var out openai_model_entity.OpenaiNotStreamResponse
	if err := json.Unmarshal(reply, &out); err != nil {
		t.Fatalf("reply 不可解析: %v", err)
	}
	if got, want := out.Choices[0].Message.Content, "ab"; got != want {
		t.Fatalf("Content = %q, want %q（[]interface{} 拼接+map string 值+非 string 跳过）", got, want)
	}
}

// TestGetResultNotStreamErrorClassification — FUNC-0xd376c0 错误 11 出口黑盒可达面（判 10f）：
// 发送失败默认 10132 / Wrap 10134 / 二次 Unmarshal 10134 / 上游 Code=429→10133 /
// content_filter→10136+third_risk / 空 Message→10135 / Message 非空→10137 / 读体错误 10132。
// 黑盒不可达出口（S9 429 文本/canceled 免日志/Body nil）见文件头披露。
func TestGetResultNotStreamErrorClassification(t *testing.T) {
	t.Run("SendErrDefault10132", func(t *testing.T) {
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {}))
		srv.Close() // 端口释放：dial 拒绝（传输错误文案不含 429 文本/canceled——S9 默认岔）
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
		if code != 10132 {
			t.Fatalf("code = %d, want 10132（0x2794 @0xd3a17c 默认分类）", code)
		}
		if err == nil || !strings.Contains(err.Error(), "connection refused") {
			t.Fatalf("err = %v, want 含 connection refused（errors.New(err.Error()) 透传）", err)
		}
	})
	t.Run("UnmarshalWrap10134", func(t *testing.T) {
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			io.WriteString(w, "not-json")
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
		if code != 10134 {
			t.Fatalf("code = %d, want 10134（0x2796 @0xd39baa Wrap 分支）", code)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "unmarshal openai not stream response err: ") {
			t.Fatalf("err = %v, want Wrap 前缀（0xa57240 @0xd39b80；40B @0x11201ef）", err)
		}
	})
	t.Run("SecondUnmarshalFail10134", func(t *testing.T) {
		// 首次 Unmarshal 成功（error 字段被忽略）且 Choices 空，二次 Unmarshal 失败
		// （error 为数组）→ errors.New(body 原文) 10134（0xd3921b）。
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			io.WriteString(w, `{"choices":[],"error":[]}`)
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
		if code != 10134 {
			t.Fatalf("code = %d, want 10134（0x2796 @0xd3921b）", code)
		}
		if err == nil || err.Error() != `{"choices":[],"error":[]}` {
			t.Fatalf("err = %v, want body 原文（errors.New(string(body)) 双转换 @0xd39109/0xd39177）", err)
		}
	})
	t.Run("UpstreamCode429Pin", func(t *testing.T) {
		// 判 10g：Code=="429" 比较系运行时 FormatInt(0x1ad,10)——10133 @0xd39a12。
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			io.WriteString(w, `{"error":{"code":"429"}}`)
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
		if code != 10133 {
			t.Fatalf("code = %d, want 10133（0x2795 @0xd39a12 上游业务码分类）", code)
		}
		if err == nil || err.Error() != `{"error":{"code":"429"}}` {
			t.Fatalf("err = %v, want body 原文", err)
		}
	})
	t.Run("ContentFilter10136", func(t *testing.T) {
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			io.WriteString(w, `{"error":{"code":"content_filter","message":"blocked"}}`)
		}))
		defer srv.Close()
		ctx := newMockContext().withPrivate(true).withKey("key-a")
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage("{}"))
		if code != 10136 {
			t.Fatalf("code = %d, want 10136（0x2798 @0xd39471 内容风控）", code)
		}
		if ctx.store["third_risk"] != true {
			t.Fatalf("third_risk = %v, want true（0xd39317 Set 静态 0x2212ac8）", ctx.store["third_risk"])
		}
		if err == nil || err.Error() != `{"error":{"code":"content_filter","message":"blocked"}}` {
			t.Fatalf("err = %v, want body 原文", err)
		}
	})
	t.Run("EmptyMessage10135", func(t *testing.T) {
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			io.WriteString(w, `{"error":{"code":"x"}}`)
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
		if code != 10135 {
			t.Fatalf("code = %d, want 10135（0x2797 @0xd39831 空 Message）", code)
		}
		if err == nil || err.Error() != `{"error":{"code":"x"}}` {
			t.Fatalf("err = %v, want body 原文", err)
		}
	})
	t.Run("MessageWithChannel10137", func(t *testing.T) {
		// default 岔（0xd394c9-0xd396a7）：Channel-Id 响应头读取（0xd394e1）仅入日志，
		// code/err 不可观测——路径触达性由 code 钉扎（0x2799 @0xd3969b）。
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			w.Header().Set("Channel-Id", "ch-1")
			io.WriteString(w, `{"error":{"code":"x","message":"m"}}`)
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
		if code != 10137 {
			t.Fatalf("code = %d, want 10137（0x2799 @0xd3969b Message 非空）", code)
		}
		if err == nil || err.Error() != `{"error":{"code":"x","message":"m"}}` {
			t.Fatalf("err = %v, want body 原文", err)
		}
	})
	t.Run("ReadBodyErr10132", func(t *testing.T) {
		// Content-Length 谎报 + 提前断流 → io.ReadAll unexpected EOF（0xd38c92 TEST RDI 岔）。
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			w.Header().Set("Content-Length", "100")
			io.WriteString(w, "hi")
			panic(http.ErrAbortHandler) // 断连：服务端 panic 走 ErrAbortHandler 静默断开
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a"), "m1", json.RawMessage("{}"))
		if code != 10132 {
			t.Fatalf("code = %d, want 10132（0x2794 @0xd38df1 读体错误）", code)
		}
		if err == nil || !strings.Contains(err.Error(), "EOF") {
			t.Fatalf("err = %v, want 含 EOF（errors.New(err.Error()) @0xd38d4c）", err)
		}
	})
}

// TestGetResultNotStreamResponsibilityAndSaes — S4 改写门（useSaes 门控 0xd37a60）与 S7 saes
// 覆写门（无 useSaes 门控 0xd38a73-0xd38aa9，判 10e 勘误）分叉钉扎。
func TestGetResultNotStreamResponsibilityAndSaes(t *testing.T) {
	respModel := "360gpt-turbo-32k-responsibility"
	t.Run("RewriteAndOverwrite", func(t *testing.T) {
		useConfig(t, map[string]any{
			"saas_apikey":                   "saas-test-key",
			"use_ascend_safety_reply_model": true,
		})
		var gotHeader http.Header
		var gotBody []byte
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			gotHeader = req.Header
			gotBody, _ = io.ReadAll(req.Body)
			io.WriteString(w, `{"choices":[{"message":{"role":"a","content":"ok"},"finish_reason":"stop"}],"created":1,"id":"r","usage":{}}`)
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
			respModel: {"key-a": srv.URL},
		}}}
		modelParam := json.RawMessage(`{"model":"360gpt-turbo-32k-responsibility","messages":[],"stream":false}`)
		_, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a").withModel(respModel), respModel, modelParam)
		if err != nil || code != 0 {
			t.Fatalf("GetResultNotStream = %v/%d, want nil/0", err, code)
		}
		if got, want := gotHeader.Get("Authorization"), "Bearer saas-test-key"; got != want {
			t.Fatalf("Authorization = %q, want %q（S7 覆写 @0xd38ac5）", got, want)
		}
		var p openai_model_entity.OpenaiModelParams
		if err := json.Unmarshal(gotBody, &p); err != nil {
			t.Fatalf("重写体不可解析: %v（body=%q）", err, gotBody)
		}
		if p.Model != "responsibility" {
			t.Fatalf("body.model = %q, want responsibility（S4 改写 @0xd37b38）", p.Model)
		}
	})
	t.Run("SaesOverwriteWithoutUseSaes", func(t *testing.T) {
		// 判 10e asm 裁定钉扎：SaasApikey 非空 + useSaes=false + responsibility 模型 →
		// Authorization 仍覆写（S7 双条件无 useSaes）；S4 请求体不重写（useSaes 门控）。
		useConfig(t, map[string]any{
			"saas_apikey":                   "saas-test-key",
			"use_ascend_safety_reply_model": false,
		})
		var gotHeader http.Header
		var gotBody []byte
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			gotHeader = req.Header
			gotBody, _ = io.ReadAll(req.Body)
			io.WriteString(w, `{"choices":[{"message":{"role":"a","content":"ok"},"finish_reason":"stop"}],"created":1,"id":"r","usage":{}}`)
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
			respModel: {"key-a": srv.URL},
		}}}
		modelParam := json.RawMessage(`{"model":"360gpt-turbo-32k-responsibility","messages":[],"stream":false}`)
		if _, err, code := r.GetResultNotStream(newMockContext().withPrivate(true).withKey("key-a").withModel(respModel), respModel, modelParam); err != nil || code != 0 {
			t.Fatalf("GetResultNotStream = %v/%d, want nil/0", err, code)
		}
		if got, want := gotHeader.Get("Authorization"), "Bearer saas-test-key"; got != want {
			t.Fatalf("Authorization = %q, want %q（判 10e：S7 无 useSaes 门控——报告面勘误行为钉扎）", got, want)
		}
		if !strings.Contains(string(gotBody), `"model":"360gpt-turbo-32k-responsibility"`) {
			t.Fatalf("body = %q, want model 未重写（S4 useSaes=false 门控 @0xd37a63 JZ）", gotBody)
		}
	})
}

// TestGetResultNotStreamTokenGates — Usage 零值三 JLE 门（0xd3aa12/0xd3aa57/0xd3aa9c）：
// 全零 usage 不落 prompt/completion/total_tokens 键。
func TestGetResultNotStreamTokenGates(t *testing.T) {
	useBrokenConfig(t)
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		io.WriteString(w, `{"choices":[{"message":{"role":"a","content":"ok"},"finish_reason":"stop"}],"created":1,"id":"r","usage":{"prompt_tokens":0,"completion_tokens":0,"total_tokens":0}}`)
	}))
	defer srv.Close()
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m1": {"key-a": srv.URL}}}}
	ctx := newMockContext().withPrivate(true).withKey("key-a")
	if _, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage("{}")); err != nil || code != 0 {
		t.Fatalf("GetResultNotStream = %v/%d, want nil/0", err, code)
	}
	for _, key := range []string{"prompt_tokens", "completion_tokens", "total_tokens"} {
		if _, ok := ctx.store[key]; ok {
			t.Fatalf("%s 已写入, want 零值门跳过（JLE 0xd3aa12）", key)
		}
	}
}

// roundTripFunc / failFile / strFile — UploadFile 测试注入面（文件头披露 3）：new(http.Client)
// Transport 零值读取 http.DefaultTransport 全局（生产同面），注入拦截硬编码 Moonshot 端点，
// 零外联；failFile 实现 multipart.File 四方法，Read 恒错误（CopyBuffer 错误岔驱动）；
// strFile 为 *strings.Reader 的 multipart.File 适配（补 Close）。
type roundTripFunc func(req *http.Request) (*http.Response, error)

func (f roundTripFunc) RoundTrip(req *http.Request) (*http.Response, error) { return f(req) }

type failFile struct{ err error }

func (f *failFile) Read([]byte) (int, error)          { return 0, f.err }
func (f *failFile) ReadAt([]byte, int64) (int, error) { return 0, f.err }
func (f *failFile) Seek(int64, int) (int64, error)    { return 0, f.err }
func (f *failFile) Close() error                      { return nil }

type strFile struct{ *strings.Reader }

func (f *strFile) Close() error { return nil }

func useTransport(t *testing.T, rt http.RoundTripper) {
	t.Helper()
	old := http.DefaultTransport
	http.DefaultTransport = rt
	t.Cleanup(func() { http.DefaultTransport = old })
}

// TestMoonshotAuthorizationRedaction — §12 脱敏常量保形钉扎：58B（=0x3a @0x112fa40）+
// "Bearer " 前缀形状（真实值不落盘，长度/前缀可测——敏感词包 checkKeyVal 先例口径）。
func TestMoonshotAuthorizationRedaction(t *testing.T) {
	if len(moonshotAuthorization) != 58 {
		t.Fatalf("moonshotAuthorization len = %d, want 58（0x3a @0xd3cf6a 立即数 MOV qword [..+8],0x3a）", len(moonshotAuthorization))
	}
	if !strings.HasPrefix(moonshotAuthorization, "Bearer ") {
		t.Fatalf("moonshotAuthorization = %q, want \"Bearer \" 前缀保形（ELF 前 12B 直读形状）", moonshotAuthorization)
	}
	if strings.Contains(moonshotAuthorization, "sk-") {
		t.Fatal("moonshotAuthorization 含 sk- 形体——§12 红线（真实值不得落盘）")
	}
}

// TestUploadFileMultipartRoundTrip — FUNC-0xd3c860 主链（判 11a-11d）：DefaultTransport 注入
// 拦截请求面（method/URL/Authorization/Content-Type boundary/multipart 表单 purpose=file-extract
// + file 字段内容与基名）+ 200 分支读体返回（0xd3d670）。
func TestUploadFileMultipartRoundTrip(t *testing.T) {
	var gotReq *http.Request
	var gotBody []byte
	useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
		gotReq = req
		gotBody, _ = io.ReadAll(req.Body)
		resp := &http.Response{
			StatusCode: 200,
			Header:     http.Header{"X-Probe": []string{"1"}},
			Body:       io.NopCloser(strings.NewReader(`{"id":"file-123","filename":"data.csv"}`)),
			Request:    req,
		}
		return resp, nil
	}))
	fileHeader := &multipart.FileHeader{Filename: "/tmp/upload/data.csv"}
	fileInfo := &strFile{strings.NewReader("col1,col2\nv1,v2\n")}
	r := &repo{}
	reply, err, code := r.UploadFile(newMockContext(), "chat", fileInfo, fileHeader) // purpose 形参死值（判 11b），传 "chat" 佐证不入请求体
	if err != nil || code != 0 {
		t.Fatalf("UploadFile = %v/%d, want nil/0（200 分支 0xd3d670）", err, code)
	}
	if string(reply) != `{"id":"file-123","filename":"data.csv"}` {
		t.Fatalf("reply = %q, want 响应体原样（RawMessage 返回 @0xd3d670-0xd3d680）", reply)
	}
	if gotReq == nil {
		t.Fatal("上游请求未被拦截——DefaultTransport 注入面失效")
	}
	if gotReq.Method != http.MethodPost {
		t.Fatalf("method = %s, want POST（NewRequestWithContext 0xd3cd4a）", gotReq.Method)
	}
	if got, want := gotReq.URL.String(), "https://api.moonshot.cn/v1/files"; got != want {
		t.Fatalf("URL = %q, want %q（32B @0x11148a5 ELF 直读）", got, want)
	}
	if got, want := gotReq.Header.Get("Authorization"), moonshotAuthorization; got != want {
		t.Fatalf("Authorization = %q, want 脱敏常量原值（Header.Add @0xd3cf29）", got)
	}
	ct := gotReq.Header.Get("Content-Type")
	mediaType, params, err := mime.ParseMediaType(ct)
	if err != nil || mediaType != "multipart/form-data" {
		t.Fatalf("Content-Type = %q, want multipart/form-data（Header.Set + FormDataContentType @0xd3cfa0）", ct)
	}
	if params["boundary"] == "" {
		t.Fatalf("boundary 缺失（randomBoundary 0x746c80）")
	}
	form, err := multipart.NewReader(bytes.NewReader(gotBody), params["boundary"]).ReadForm(1 << 20)
	if err != nil {
		t.Fatalf("multipart 回读失败: %v", err)
	}
	if got := form.Value["purpose"]; len(got) != 1 || got[0] != "file-extract" {
		t.Fatalf("purpose 字段 = %v, want [file-extract]（WriteField @0xd3ca19 硬编码；入参 purpose 死值不入体）", got)
	}
	files := form.File["file"]
	if len(files) != 1 {
		t.Fatalf("file 字段数 = %d, want 1（CreateFormFile @0xd3ca4c）", len(files))
	}
	if files[0].Filename != "data.csv" {
		t.Fatalf("filename = %q, want data.csv（filepath.Base @0xd3ca2d 剥目录）", files[0].Filename)
	}
	fh, err := files[0].Open()
	if err != nil {
		t.Fatalf("file 打开失败: %v", err)
	}
	content, err := io.ReadAll(fh)
	if err != nil {
		t.Fatalf("file 读取失败: %v", err)
	}
	if string(content) != "col1,col2\nv1,v2\n" {
		t.Fatalf("file 内容 = %q, want CopyBuffer 直拷原文（0x481180 @0xd3ca98）", content)
	}
}

// TestUploadFileErrorBranches — FUNC-0xd3c860 错误码族（判 11e/11f 勘误串头钉扎）：
// Do 错误 10804（do request error 串）/读体错误 10805（get response error 串，200 分支）/
// 非 200 10805（not-200 52B 含尾空格文案）/CopyBuffer 错误 10801（零 HTTP 触达证明）。
func TestUploadFileErrorBranches(t *testing.T) {
	t.Run("DoError10804", func(t *testing.T) {
		useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
			return nil, fmt.Errorf("boom")
		}))
		r := &repo{}
		_, err, code := r.UploadFile(newMockContext(), "", &strFile{strings.NewReader("x")}, &multipart.FileHeader{Filename: "f.txt"})
		if code != 10804 {
			t.Fatalf("code = %d, want 10804（0x2a34 @0xd3d801）", code)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "file upload request upload interface do request error: ") {
			t.Fatalf("err = %v, want Wrap 前缀（53B @0x112c299，判 11e 勘误串面）", err)
		}
	})
	t.Run("ReadBodyErr10805", func(t *testing.T) {
		useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
			return &http.Response{StatusCode: 200, Body: io.NopCloser(&failFile{err: fmt.Errorf("broken")}), Request: req}, nil
		}))
		r := &repo{}
		_, err, code := r.UploadFile(newMockContext(), "", &strFile{strings.NewReader("x")}, &multipart.FileHeader{Filename: "f.txt"})
		if code != 10805 {
			t.Fatalf("code = %d, want 10805（0x2a35 @0xd3d62c 200 分支读体错误）", code)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "file upload request upload interface get response error: ") {
			t.Fatalf("err = %v, want Wrap 前缀（55B @0x112dcd6，判 11e 勘误串面）", err)
		}
	})
	t.Run("Non200ReadBody10805", func(t *testing.T) {
		useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
			return &http.Response{StatusCode: 429, Body: io.NopCloser(strings.NewReader("rate limited")), Request: req}, nil
		}))
		r := &repo{}
		_, err, code := r.UploadFile(newMockContext(), "", &strFile{strings.NewReader("x")}, &multipart.FileHeader{Filename: "f.txt"})
		if code != 10805 {
			t.Fatalf("code = %d, want 10805（0x2a35 @0xd3d420 非 200 分支）", code)
		}
		if err == nil || err.Error() != "file retrieve request upload interface code not 200 " {
			t.Fatalf("err = %q, want 52B 含尾空格文案（0x112b8eb fundamental，同址复用 log/fundamental）", err)
		}
	})
	t.Run("CopyBufferErr10801ZeroHTTP", func(t *testing.T) {
		useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
			t.Fatal("CopyBuffer 错误路径不应触达 HTTP（0xd3cb9a 返回先于 client 构造）")
			return nil, nil
		}))
		r := &repo{}
		_, err, code := r.UploadFile(newMockContext(), "", &failFile{err: fmt.Errorf("disk sad")}, &multipart.FileHeader{Filename: "f.txt"})
		if code != 10801 {
			t.Fatalf("code = %d, want 10801（0x2a31 @0xd3cb9a）", code)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "copy file info to part2 error: ") {
			t.Fatalf("err = %v, want Wrap 前缀（29B @0x11105dd）", err)
		}
	})
}

// ── P07-B37 第四波测试面（bert_model_entity 前置见独立包 types_test.go；本块：嵌入/图片
//    双函数 + 文件族四方法 + Repo 第 9 方法/var _ Repo 收口面）──────────────────────────
//
// 出站纪律（ISSUE-P06-060）不变：嵌入族经 fakeAdmRepo 路由指向 httptest 本地环回（beego
// 缺省传输直跑）；图片族 SetTransport(modelTransport) 面（判 12d）经 NewTLSServer 自签证书
// 鉴别钉扎（缺省传输 x509 拒绝/modelTransport InsecureSkipVerify 放行——二选一可观测）；
// 429 文本分支经 modelTransport.DialContext 白盒注入（错误文案含 "Too Many Requests"——
// 生产全局字段临时改写+恢复，无跨 goroutine）；文件族经 useTransport 拦截 http.DefaultTransport
// （new(http.Client) 零值 Transport 生产同面读取点，UploadFile 先例）。零真实上游出站。

// errText — 错误文本安全解引用。
func errText(err error) string {
	if err == nil {
		return ""
	}
	return err.Error()
}

// TestGetEmbeddingResultRoundTrip — FUNC-0xd3aea0 主链：Repo 接口第 9 方法派发（var _ Repo
// 编译期断言成立后的 itab fun[1] 面）+ 请求装配（POST/EmbeddingsBertParam Marshal 体/双头）+
// 响应 Unmarshal 值返回（判 12h：三错误路径外唯一 *response 回填出口）。
func TestGetEmbeddingResultRoundTrip(t *testing.T) {
	useConfig(t, map[string]any{"openai_resource": map[string]any{
		"emb-model": []any{map[string]any{"channel": "oneapi", "api_base": "http://logbase-only",
			"api_key": []any{"k0", "k1"}, "organization_id": "org-1"}}, // rand.Intn(2) len≥2（判 6⑤ panic 面回避）
	}})
	var gotMethod string
	var gotHeader http.Header
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotMethod = req.Method
		gotHeader = req.Header
		gotBody, _ = io.ReadAll(req.Body)
		io.WriteString(w, `{"data":[{"embedding":[0.5,0.25],"index":3,"object":"embedding"}],"model":"emb-model","object":"list","usage":{"prompt_tokens":2,"total_tokens":2}}`)
	}))
	defer srv.Close()
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		"emb-model": {"key-a": srv.URL},
	}}}
	var rr Repo = r // 接口派发面（GetEmbeddingResult=itab fun[1]，var _ Repo 编译断言的运行对应）
	input := []string{"hello", "world"}
	resp, err, code := rr.GetEmbeddingResult(newMockContext().withPrivate(true).withKey("key-a"), "emb-model", input)
	if err != nil || code != 0 {
		t.Fatalf("GetEmbeddingResult = %v/%d, want nil/0（成功出口 72B 值返回）", err, code)
	}
	// 请求装配面
	if gotMethod != http.MethodPost {
		t.Fatalf("method = %s, want POST（NewBeegoRequestWithCtx 0xd3b310，context.Background 直入无 WithTimeout）", gotMethod)
	}
	var param bert_model_entity.EmbeddingsBertParam
	if err := json.Unmarshal(gotBody, &param); err != nil {
		t.Fatalf("请求体不可解析: %v（body=%q）", err, gotBody)
	}
	if param.Model != "emb-model" || len(param.Input.([]interface{})) != 2 {
		t.Fatalf("请求体 = %q, want EmbeddingsBertParam{model,input} tag 形态（Marshal @0xd3afb6）", gotBody)
	}
	if gotHeader.Get("Content-Type") != "application/json" {
		t.Fatalf("Content-Type = %q, want application/json（0xd3b3cb mapassign，双头止）", gotHeader.Get("Content-Type"))
	}
	if got := gotHeader.Get("Authorization"); got != "Bearer k0" && got != "Bearer k1" {
		t.Fatalf("Authorization = %q, want Bearer k0/k1（getFreeEndpoint ApiKey 随机键 @0xd3b428）", got)
	}
	if gotHeader.Get("360GPT-Organization") != "" || gotHeader.Get("u-request-id") != "" {
		t.Fatalf("额外头存在——嵌入族双头止（判 12d：asm 仅两 mapassign 区）")
	}
	// 响应值返回面（Unmarshal @0xd3b8d7 → *response 解引用）
	if resp.Model != "emb-model" || resp.Object != "list" {
		t.Fatalf("resp.Model/Object = %q/%q, want emb-model/list", resp.Model, resp.Object)
	}
	if len(resp.Data) != 1 || resp.Data[0].Index != 3 || resp.Data[0].Object != "embedding" ||
		len(resp.Data[0].Embedding) != 2 || resp.Data[0].Embedding[0] != 0.5 {
		t.Fatalf("resp.Data = %+v, want 单元素嵌入向量直读", resp.Data)
	}
	if resp.Usage.PromptTokens != 2 || resp.Usage.TotalTokens != 2 {
		t.Fatalf("resp.Usage = %+v, want 2/2", resp.Usage)
	}
}

// TestGetEmbeddingResultErrorBranches — FUNC-0xd3aea0 错误三岔（判 12h，asm 亲手换算码面）：
// Marshal 错 10207（0x27df @0xd3b136）/Bytes 错 10208（0x27e0 @0xd3b8a0）/Unmarshal 错 10209
// （0x27e1 @0xd3ba76，errors.New fundamental 内联）；三路径均回零值 *response（newobject
// @0xd3af39 未回填直证）。
func TestGetEmbeddingResultErrorBranches(t *testing.T) {
	t.Run("MarshalErr10207", func(t *testing.T) {
		useBrokenConfig(t) // marshal 前于 getFreeEndpoint——零配置触达证明（错误路径零 HTTP）
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{}}}
		resp, err, code := r.GetEmbeddingResult(newMockContext().withPrivate(true).withKey("k"), "m", make(chan int)) // chan 不可 JSON 化
		if code != 10207 {
			t.Fatalf("code = %d, want 10207（0x27df @0xd3b136 Marshal 分支）", code)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "post openai embeddings marshal param err: ") {
			t.Fatalf("err = %v, want Wrap 前缀（40B @0x1120217）", err)
		}
		if resp.Data != nil || resp.Model != "" || resp.Object != "" || resp.Usage != (bert_model_entity.OpenaiEmbeddingsUsage{}) {
			t.Fatalf("resp = %+v, want 零值 *response（三错误路径 newobject 未回填）", resp)
		}
	})
	t.Run("SendErr10208", func(t *testing.T) {
		useConfig(t, map[string]any{"openai_resource": map[string]any{
			"m": []any{map[string]any{"channel": "oneapi", "api_base": "b", "api_key": []any{"k0", "k1"}, "organization_id": "o"}},
		}})
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {}))
		srv.Close() // 端口释放：dial 拒绝
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m": {"key-a": srv.URL}}}}
		resp, err, code := r.GetEmbeddingResult(newMockContext().withPrivate(true).withKey("key-a"), "m", "x")
		if code != 10208 {
			t.Fatalf("code = %d, want 10208（0x27e0 @0xd3b8a0 Bytes 分支）", code)
		}
		if err == nil || !strings.Contains(err.Error(), "connection refused") {
			t.Fatalf("err = %v, want 含 connection refused（Wrap @0xd3b800）", err)
		}
		if resp.Data != nil || resp.Model != "" || resp.Object != "" || resp.Usage != (bert_model_entity.OpenaiEmbeddingsUsage{}) {
			t.Fatalf("resp = %+v, want 零值", resp)
		}
	})
	t.Run("UnmarshalErr10209", func(t *testing.T) {
		useConfig(t, map[string]any{"openai_resource": map[string]any{
			"m": []any{map[string]any{"channel": "oneapi", "api_base": "b", "api_key": []any{"k0", "k1"}, "organization_id": "o"}},
		}})
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			io.WriteString(w, "not-json")
		}))
		defer srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"m": {"key-a": srv.URL}}}}
		resp, err, code := r.GetEmbeddingResult(newMockContext().withPrivate(true).withKey("key-a"), "m", "x")
		if code != 10209 {
			t.Fatalf("code = %d, want 10209（0x27e1 @0xd3ba76 Unmarshal 分支）", code)
		}
		if err == nil || err.Error() != "unmarshal openai embeddings response err" {
			t.Fatalf("err = %v, want fundamental msg 原文（40B @0x112023f）", err)
		}
		if resp.Data != nil || resp.Model != "" || resp.Object != "" || resp.Usage != (bert_model_entity.OpenaiEmbeddingsUsage{}) {
			t.Fatalf("resp = %+v, want 零值", resp)
		}
	})
}

// TestGetImagesGenerationsResultRoundTrip — FUNC-0xd3bba0 主链（判 12a/12d/12e）：POST +
// modelParam 原样 RawMessage 透传（零 Unmarshal，判 12）+ SetTransport(modelTransport)
// TLS 鉴别面（NewTLSServer 自签证书：缺省传输 x509 拒绝 / modelTransport InsecureSkipVerify
// 放行——SetTransport 装配的二值可观测证明）+ defer cancel 成功出口形态。
func TestGetImagesGenerationsResultRoundTrip(t *testing.T) {
	useConfig(t, map[string]any{
		"openai_resource": map[string]any{
			"img-model": []any{map[string]any{"channel": "oneapi", "api_base": "http://logbase-only",
				"api_key": []any{"k0", "k1"}, "organization_id": "org-1"}},
		},
		"const_cfg": map[string]any{"openai_model_images_generations_timeout": 5}, // ConstCfg 可配超时读取面（0xd3bee0 mapaccess2 + JG 门）
	})
	var gotMethod string
	var gotHeader http.Header
	var gotBody []byte
	srv := httptest.NewTLSServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotMethod = req.Method
		gotHeader = req.Header
		gotBody, _ = io.ReadAll(req.Body)
		io.WriteString(w, `{"created":1700000000,"data":[{"url":"https://img.invalid/1.png"}]}`)
	}))
	defer srv.Close()
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{
		"img-model": {"key-a": srv.URL},
	}}}
	modelParam := json.RawMessage(`{"model":"img-model","prompt":"a cat","n":1}`)
	reply, err, code := r.GetImagesGenerationsResult(newMockContext().withPrivate(true).withKey("key-a"), "img-model", modelParam)
	if err != nil || code != 0 {
		t.Fatalf("GetImagesGenerationsResult = %v/%d, want nil/0（成功出口 RawMessage 原样透传；若 x509 错误则 SetTransport 未装配）", err, code)
	}
	if string(reply) != `{"created":1700000000,"data":[{"url":"https://img.invalid/1.png"}]}` {
		t.Fatalf("reply = %q, want 响应体原样（Bytes→RawMessage 零解析透传）", reply)
	}
	if gotMethod != http.MethodPost {
		t.Fatalf("method = %s, want POST（0xd3bf40，WithTimeout ctx 传入）", gotMethod)
	}
	if string(gotBody) != string(modelParam) {
		t.Fatalf("body = %q, want 原样（[]byte 显式转换装箱 @0xd3bf6a）", gotBody)
	}
	if gotHeader.Get("Content-Type") != "application/json" {
		t.Fatalf("Content-Type = %q, want application/json", gotHeader.Get("Content-Type"))
	}
	if got := gotHeader.Get("Authorization"); got != "Bearer k0" && got != "Bearer k1" {
		t.Fatalf("Authorization = %q, want Bearer k0/k1（getFreeEndpoint ApiKey @0xd3c0a0）", got)
	}
}

// TestGetImagesGenerationsResultErrorClassification — FUNC-0xd3bba0 错误两岔（判 12e/12f）：
// 429 文本 → 10701（"%s gpu busy" 双 Sprintf Wrap 面）/默认 → 10702。
func TestGetImagesGenerationsResultErrorClassification(t *testing.T) {
	t.Run("TooManyRequestsText10701", func(t *testing.T) {
		useBrokenConfig(t)                    // getFreeEndpoint GetCnf 错误早退三零串（len(ApiKey) panic 面回避——判 6⑤ 风险与本岔无关）
		oldDial := modelTransport.DialContext // 白盒注入（生产全局字段临时改写+恢复）：错误文案注入 429 文本——本地传输错误面不可自然产生
		modelTransport.DialContext = func(ctx context.Context, network, addr string) (net.Conn, error) {
			return nil, fmt.Errorf("dial probe: Too Many Requests")
		}
		t.Cleanup(func() { modelTransport.DialContext = oldDial })
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"img-m": {"key-a": "http://probe.invalid"}}}}
		reply, err, code := r.GetImagesGenerationsResult(newMockContext().withPrivate(true).withKey("key-a"), "img-m", json.RawMessage("{}"))
		if code != 10701 {
			t.Fatalf("code = %d, want 10701（0x29cd @0xd3c591 429 文本分类）", code)
		}
		if reply != nil {
			t.Fatalf("reply = %v, want nil", reply)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "img-m gpu busy: ") {
			t.Fatalf("err = %v, want \"%%s gpu busy\" Wrap msg（双 Sprintf 调用 #2 @0xd3c54c，判 12f）", err)
		}
	})
	t.Run("Default10702", func(t *testing.T) {
		useBrokenConfig(t) // 同上：getFreeEndpoint 早退，本岔只钉传输错误分类
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {}))
		srv.Close()
		r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{"img-m": {"key-a": srv.URL}}}}
		reply, err, code := r.GetImagesGenerationsResult(newMockContext().withPrivate(true).withKey("key-a"), "img-m", json.RawMessage("{}"))
		if code != 10702 {
			t.Fatalf("code = %d, want 10702（0x29ce @0xd3c6eb 默认分类）", code)
		}
		if reply != nil {
			t.Fatalf("reply = %v, want nil", reply)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "get openai images generations error: ") {
			t.Fatalf("err = %v, want Wrap 前缀（35B @0x1118f23）", err)
		}
		if !strings.Contains(errText(err), "connection refused") {
			t.Fatalf("err = %v, want 含 connection refused", err)
		}
	})
}

// countCloser — defer res.Body.Close() 计数面（文件族两分支 defer 折叠的运行对应证明）。
type countCloser struct {
	io.ReadCloser
	n *int
}

func (c countCloser) Close() error { *c.n++; return c.ReadCloser.Close() }

// TestFileFamilyRoundTrip — ListFiles/RetrieveFile/DeleteFile/RetrieveFileContent 主链（判 13a）：
// 裸 net/http 装配面（method/URL/Authorization=脱敏常量/无请求体）+ 200 分支 RawMessage 透传 +
// defer Close 计数（open-coded defer 两分支运行对应）。
func TestFileFamilyRoundTrip(t *testing.T) {
	tests := []struct {
		name   string
		call   func(r *repo) (json.RawMessage, error, int)
		method string
		path   string
	}{
		{"ListFiles", func(r *repo) (json.RawMessage, error, int) { return r.ListFiles(newMockContext(), "file-extract") }, http.MethodGet, "https://api.moonshot.cn/v1/files"},
		{"RetrieveFile", func(r *repo) (json.RawMessage, error, int) { return r.RetrieveFile(newMockContext(), "file-123") }, http.MethodGet, "https://api.moonshot.cn/v1/files/file-123"},
		{"DeleteFile", func(r *repo) (json.RawMessage, error, int) { return r.DeleteFile(newMockContext(), "file-123") }, http.MethodDelete, "https://api.moonshot.cn/v1/files/file-123"},
		{"RetrieveFileContent", func(r *repo) (json.RawMessage, error, int) {
			return r.RetrieveFileContent(newMockContext(), "file-123")
		}, http.MethodGet, "https://api.moonshot.cn/v1/files/file-123/content"},
	}
	for _, tc := range tests {
		t.Run(tc.name, func(t *testing.T) {
			var gotMethod, gotURL string
			var gotHeader http.Header
			var gotBodyNil bool
			closes := 0
			useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
				gotMethod = req.Method
				gotURL = req.URL.String()
				gotHeader = req.Header
				gotBodyNil = req.Body == nil // GET/DELETE 无请求体（NewRequestWithContext body=nil）
				resp := &http.Response{
					StatusCode: 200,
					Header:     http.Header{"X-Probe": []string{"1"}},
					Body:       countCloser{io.NopCloser(strings.NewReader(`{"ok":true}`)), &closes},
					Request:    req,
				}
				return resp, nil
			}))
			r := &repo{}
			reply, err, code := tc.call(r)
			if err != nil || code != 0 {
				t.Fatalf("%s = %v/%d, want nil/0（200 分支透传出口）", tc.name, err, code)
			}
			if string(reply) != `{"ok":true}` {
				t.Fatalf("reply = %q, want 响应体原样（不解析 RawMessage 透传）", reply)
			}
			if gotMethod != tc.method {
				t.Fatalf("method = %s, want %s", gotMethod, tc.method)
			}
			if gotURL != tc.path {
				t.Fatalf("URL = %q, want %q（fileId 拼接、/content 三段拼接判 13a）", gotURL, tc.path)
			}
			if got, want := gotHeader.Get("Authorization"), moonshotAuthorization; got != want {
				t.Fatalf("Authorization = %q, want 脱敏常量原值（判 13c Header.Add 五调用点共享 0x112fa40）", got)
			}
			if !gotBodyNil {
				t.Fatal("body = 非 nil, want 空（GET/DELETE 无请求体）")
			}
			if closes != 1 {
				t.Fatalf("Body.Close 次数 = %d, want 1（defer 折叠运行对应）", closes)
			}
		})
	}
}

// TestFileFamilyErrorBranches — 文件族错误码族全量钉扎（判 13b/13e）：Do 错 10807/10809/10813/
// 10816（wrap 49B/57B/53B/65B）；200 分支读体错 10808/10811/10814/10817；非 200 同码四函数
// + fundamental 原文（46B/54B/50B/62B 含尾空格）；RetrieveFileContent 非 200 分支读体错
// wrap 复用 RetrieveFile 49B retrieve 族串（copy-paste 遗留判 13e）。NewRequest 错误出口
// 黑盒不可达（URL/方法均编译期合法字面量）——沿第三波披露口径不伪造。
func TestFileFamilyErrorBranches(t *testing.T) {
	type famCase struct {
		name      string
		call      func(r *repo) (json.RawMessage, error, int)
		doCode    int
		doPrefix  string
		bodyCode  int
		not200Str string
	}
	cases := []famCase{
		{"ListFiles", func(r *repo) (json.RawMessage, error, int) { return r.ListFiles(newMockContext(), "file-extract") },
			10807, "file list request list interface do request error: ", 10808, "file list request list interface code not 200 "},
		{"RetrieveFile", func(r *repo) (json.RawMessage, error, int) { return r.RetrieveFile(newMockContext(), "f") },
			10809, "file retrieve request retrieve interface do request error: ", 10811, "file retrieve request retrieve interface code not 200 "},
		{"DeleteFile", func(r *repo) (json.RawMessage, error, int) { return r.DeleteFile(newMockContext(), "f") },
			10813, "file delete request delete interface do request error: ", 10814, "file delete request delete interface code not 200 "},
		{"RetrieveFileContent", func(r *repo) (json.RawMessage, error, int) { return r.RetrieveFileContent(newMockContext(), "f") },
			10816, "file retrieve content request retrieve interface do request error: ", 10817, "file retrieve content request retrieve interface code not 200 "},
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			t.Run("DoError", func(t *testing.T) {
				useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
					return nil, fmt.Errorf("boom")
				}))
				r := &repo{}
				reply, err, code := tc.call(r)
				if code != tc.doCode {
					t.Fatalf("code = %d, want %d", code, tc.doCode)
				}
				if reply != nil {
					t.Fatalf("reply = %v, want nil", reply)
				}
				if err == nil || !strings.HasPrefix(err.Error(), tc.doPrefix) {
					t.Fatalf("err = %v, want Wrap 前缀 %q", err, tc.doPrefix)
				}
			})
			t.Run("ReadBodyErr200Branch", func(t *testing.T) {
				useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
					return &http.Response{StatusCode: 200, Body: io.NopCloser(&failFile{err: fmt.Errorf("broken")}), Request: req}, nil
				}))
				r := &repo{}
				reply, err, code := tc.call(r)
				if code != tc.bodyCode {
					t.Fatalf("code = %d, want %d（200 分支 ReadAll 错）", code, tc.bodyCode)
				}
				if reply != nil {
					t.Fatalf("reply = %v, want nil", reply)
				}
				if err == nil || !strings.Contains(err.Error(), "broken") {
					t.Fatalf("err = %v, want Wrap 含原始错误", err)
				}
			})
			t.Run("Not200", func(t *testing.T) {
				useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
					return &http.Response{StatusCode: 429, Body: io.NopCloser(strings.NewReader("rate limited")), Request: req}, nil
				}))
				r := &repo{}
				reply, err, code := tc.call(r)
				if reply != nil {
					t.Fatalf("reply = %v, want nil", reply)
				}
				if code != tc.bodyCode {
					t.Fatalf("code = %d, want %d（非 200 分支与读体错同码）", code, tc.bodyCode)
				}
				if err == nil || err.Error() != tc.not200Str {
					t.Fatalf("err = %q, want fundamental 原文 %q（含尾空格，log/fundamental 同址复用判 13e）", errText(err), tc.not200Str)
				}
			})
		})
	}
	t.Run("RetrieveFileContentLegacyWrap", func(t *testing.T) {
		// 判 13e：非 200 分支 ReadAll 错 wrap 复用 RetrieveFile 49B retrieve 族串（不含
		// "content"——@0x11294b2 copy-paste 遗留 ELF 直读），与 200 分支 57B content 族串分叉。
		useTransport(t, roundTripFunc(func(req *http.Request) (*http.Response, error) {
			return &http.Response{StatusCode: 500, Body: io.NopCloser(&failFile{err: fmt.Errorf("broken")}), Request: req}, nil
		}))
		r := &repo{}
		_, err, code := r.RetrieveFileContent(newMockContext(), "f")
		if code != 10817 {
			t.Fatalf("code = %d, want 10817", code)
		}
		if err == nil || !strings.HasPrefix(err.Error(), "file retrieve request retrieve get response error: ") {
			t.Fatalf("err = %v, want retrieve 族 49B 遗留 wrap 前缀（无 content）", err)
		}
		if strings.Contains(errText(err), "content request retrieve get response") {
			t.Fatalf("err = %v, 不应含 content 族串（遗留串钉扎）", err)
		}
	})
}
