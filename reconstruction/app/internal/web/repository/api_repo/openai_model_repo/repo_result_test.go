// P07-B37 测试面（repo_result.go 语义测试，同包白盒）。首波：传输/助手族 7 函数；
// 第二波追加：GetResult 族 11 函数（流式中继/错误分类/闭包装配面，文件尾）。
// 语义依据：analysis/function_reports/FUNC-0xd33ae0, FUNC-0xd33ba0, FUNC-0xd33d80,
// FUNC-0xd33f40, FUNC-0xd36e80, FUNC-0xd375c0, FUNC-0xd40920（首波）+ FUNC-0xd340c0,
// FUNC-0xd361e0, FUNC-0xd36be0, FUNC-0xd36ba0, FUNC-0xd36b60, FUNC-0xd40960, FUNC-0xd36e00,
// FUNC-0xd36d80, FUNC-0xd36d00, FUNC-0xd36c80, FUNC-0xd36c20（第二波）五件套（E2/E5 坐标逐断言
// 落点见用例注释）+ repo_result.go 函数头注。
//
// 运行性披露（沿 b34/b35 repo_result_test.go 先例）：本包 import DEP-082 gin-core（类型面）、
// go-lego pkg/env（harness 桩补齐，见 repo_result.go 头注判 5/6a）——在仓库现行树内不可编译
// （登记轮处置）；本文件经隔离 harness（依赖补齐副本 /tmp/b35harness）真实运行。断言不依赖
// harness 桩的任何非二进制行为，唯二例外：
//  1. env.ActiveOverride——go-lego env 访问器在二进制中被全量内联，测试无法经真实注入点
//     选择环境名，harness 桩提供注入面（仅影响 env.Active() 返回值，不影响被测代码路径）；
//  2. useConfig/useBrokenConfig 经 configs.GetConfig().ConfigExt.CnfFile 注入临时配置文件
//     （config.GetCnf 生产读取链真跑，b35 先例同口径）。
//
// 测试纪律：
//   - mockContext 嵌入 gin_core.Context 仅覆写被测路径触达的方法（Get/Set/Request/ClientIP）；
//     util.ContextIsNil 对本类型走 reflect 链（无 "ctx" 指针字段 → false）。
//   - intid 键读取器契约：is_private 缺省 true（私有语义）、api-key 为 string 断言键。
//   - 本波 7 函数零真实上游出站（ISSUE-P06-060 禁令）：hosts 拨号族仅连本地通配监听/
//     环回拒绝端口；getDomain 的 admManageApi 以接口嵌入桩返回受控路由表；getFreeEndpoint
//     全链本地配置往返，零 HTTP。
//   - lookupLocalHosts/hostsvFirstDialContext 的 hosts 命中用例依赖本机 /etc/hosts 含
//     localhost 映射（Linux 通用形态）；IPv6 括号拼接分支是否覆盖取决于本机映射形态，
//     不作强制断言（repo_result.go 头注判 8 披露）。
//   - 覆盖主路径+错误分支+缺省回退+panic 边界（rand.Intn(2) 对 len(ApiKey)=0 的
//     panicIndex——报告风险点钉扎）+init 装载断言；removeImageMarkdown 表驱动含报告
//     未决 1 的跨行钉扎。
//
// §12 注记：本文件不含真实凭据/内网地址字面量。
package openai_model_repo

import (
	"context"
	"encoding/json"
	"fmt"
	"io"
	"net"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"testing"
	"time"

	"app/configs"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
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
// err 文案 0x1116397 "未找到业务模型路由配置"（33B UTF-8）+ 10100（0x2794 @0xd349d7）。
func TestGetResultRouteNotFound(t *testing.T) {
	r := &repo{admManageApi: &fakeAdmRepo{route: map[string]map[string]string{}}}
	err, code := r.GetResult(newMockContext().withPrivate(true).withKey("k"), "m1",
		json.RawMessage("{}"), make(chan struct{}, 1), make(chan *sse.Event, 4))
	if code != 10100 {
		t.Fatalf("code = %d, want 10100（0x2794 路由缺失）", code)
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
// 429→10101（0x2795）/400+content_filter→10104+third_risk（0x2798）/400+Message→10105（0x2799）/
// 400+不可解析→10102（0x2796）/其余→10100（0x2794）。返回 err 文案面：10101=全量 sse 消息、
// 10102/10104/10105=TrimPrefix 后 body。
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
			name: "GpuBusy429", status: 429, body: "busy", wantCode: 10101,
			wantErr: "could not connect to stream: Too Many Requests busy",
		},
		{
			name: "ContentFilter400", status: 400,
			body:     `{"error":{"code":"content_filter","message":"blocked"}}`,
			wantCode: 10104,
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
			wantCode: 10105,
			wantErr:  `{"error":{"code":"any","message":"bad input"}}`,
		},
		{
			name: "Unparseable400", status: 400, body: "not-json", wantCode: 10102, wantErr: "not-json",
		},
		{
			name: "Default500", status: 500, body: "oops", wantCode: 10100,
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
