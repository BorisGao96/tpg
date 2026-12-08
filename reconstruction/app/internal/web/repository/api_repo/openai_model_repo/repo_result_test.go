// P07-B37 首波交付轮测试面（repo_result.go 传输/助手族 7 函数语义测试，同包白盒）。
// 语义依据：analysis/function_reports/FUNC-0xd33ae0, FUNC-0xd33ba0, FUNC-0xd33d80,
// FUNC-0xd33f40, FUNC-0xd36e80, FUNC-0xd375c0, FUNC-0xd40920 五件套（E2/E5 坐标逐断言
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
	"net"
	"net/http"
	"os"
	"path/filepath"
	"testing"
	"time"

	"app/configs"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
)

// mockContext — 测试用 gin_core.Context 桩（嵌入接口仅覆写被触达方法，b34/b35 先例）。
type mockContext struct {
	gin_core.Context
	store map[string]any
	exist map[string]bool
}

func newMockContext() *mockContext {
	return &mockContext{store: map[string]any{}, exist: map[string]bool{}}
}

func (m *mockContext) Get(key string) (any, bool) { return m.store[key], m.exist[key] }

func (m *mockContext) Set(key string, value any) {}

func (m *mockContext) Request() *http.Request { return &http.Request{Header: http.Header{}} }

func (m *mockContext) ClientIP() string { return "127.0.0.1" }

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
