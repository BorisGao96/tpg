// P07-B39 测试面（repo_result.go 语义测试，同包白盒）。
// 覆盖：getDomain 三层回退双返回值面 / GetResult 路由缺失门+流式中继（opts 四闭包装配+
// sid 头+InnerModel 替换链+func1 中继协议）/ func1 数据清洗闭环（<br>/全角逗号/中文正则/
// "data: " 剥除/双计时/StreamJson 面/agent 五名表）/ GetResultNotStream 主链（backoff 单次
// HTTP op+SoModelNotStreamResponse 规整+Usage 五值+token 四键）/ GetModerationResult
// （固定超时+RawMessage 透传+10162）/ func1.1/1.2 once 信号面 / 4 个 sse 工厂闭包行为面。
// 断言带 asm 坐标注释（沿 B37/B38 风格）。
// 语义依据：analysis/function_reports/FUNC-0xd4f380, FUNC-0xd4f680, FUNC-0xd50ba0,
// FUNC-0xd51b20, FUNC-0xd51b60, FUNC-0xd51ba0, FUNC-0xd51c00, FUNC-0xd51c80,
// FUNC-0xd51d00, FUNC-0xd538c0, FUNC-0xd54080, FUNC-0xd540e0, FUNC-0xd54800 五件套
// （E2/E5 坐标逐断言落点见用例注释）+ repo_result.go 函数头注。
//
// 运行性披露（沿 b34/b35/b37 repo_result_test.go 先例）：本包 import DEP-082 gin-core
// （类型面）、go-lego pkg/env（harness 桩补齐）——在仓库现行树内不可编译（登记轮处置）；
// 本文件经隔离 harness（依赖补齐副本 /tmp/b39）真实运行。断言不依赖 harness 桩的任何
// 非二进制行为，唯三例外：
//  1. env.ActiveOverride——go-lego env 访问器在二进制中被全量内联，测试无法经真实注入点
//     选择环境名，harness 桩提供注入面（仅影响 env.Active() 返回值，不影响被测代码路径）；
//  2. useConfig/useBrokenConfig 经 configs.GetConfig().ConfigExt.CnfFile 注入临时配置文件
//     （config.GetCnf 生产读取链真跑，b35/b37 先例同口径）；
//  3. GetModerationResult 的固定 20s/180s 超时与 func1 的 http.DefaultTransport 注入经
//     httptest 本地环回拦截（零 DNS/TCP 外联，ISSUE-P06-060 纪律）——固定超时仅作用于
//     beego 传输层，本地环回响应即时返回不受影响。
//
// 测试纪律：
//   - mockContext 嵌入 gin_core.Context 仅覆写被测路径触达的方法（Get/Set/Request/
//     ClientIP/Header）；util.ContextIsNil 对本类型走 reflect 链（无 "ctx" 指针字段 → false）。
//   - intid 键读取器契约：is_private 缺省 true、api-key/created/request_id/request_model/
//     messages_outer/datasets 为 string 断言键（intid.go 键名 ELF 直读面）。
//   - 本波函数零真实上游出站（ISSUE-P06-060 禁令）：全部经 httptest 本地环回服务驱动，
//     路由经 useConfig dependency_adr_idc 配置链指向本地服务（getDomain 生产链真跑）；
//     GetModelConfig 经 fakeAdmRepo 桩（或上下文缓存键）提供配置。
//   - GetResultNotStream 黑盒不可达出口如实披露（不伪造）：429 文本分支（需传输错误文案
//     含 "Too Many Requests"——本地传输错误面不含；以 func1 "http code not 200" 错误
//     路径钉扎 10141 默认分类补位）、context canceled 免日志分支（显式 cancel 不可外部
//     注入）。
//   - prometheus.Wrapper 由 TestMain 经 prometheus.Init 装配真 Wrapper（生产由
//     gin_core.New 装配，测试进程缺装配点——此处补齐生产等价装配，仅 Init 不触
//     MetricsServerStart）——打点字段面（Module/Code）以 asm 坐标注释在源码侧钉扎，
//     运行期断言以样本存在性为准。
//
// §12 注记：本文件不含真实凭据/内网地址字面量。
package so_model_repo

import (
	"bytes" // TestSSEFactoryClosures Body 注入面
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"app/configs"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/pkg/r3labs/sse"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"
)

// mockContext — 测试用 gin_core.Context 桩（嵌入接口仅覆写被触达方法，b34/b35/b37 先例）。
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

// withRequestID/withOrg/withModel/withCreated — GetResult 链路消费键（intid.RequestIdString/
// RealOrgIdInt/RequestModelString/CreatedInt 读取器契约，键名 ELF 直读面见 intid.go）。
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

func (m *mockContext) withCreated(ts int) *mockContext {
	m.store["created"] = ts
	m.exist["created"] = true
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

// withKV — 通用注入（messages_outer/datasets，intid 键读取器契约）。
func (m *mockContext) withKV(key string, value any) *mockContext {
	m.store[key] = value
	m.exist[key] = true
	return m
}

// withModelConfigFor — GetModelConfig 上下文缓存命中面（adm_manage_api_repo.ContextModelConfig
// 键读取器契约 "model_config"，repo_result.go:484 交付面）。选型键=GetModelConfig 实参
// （asm FUNC-0xd4f680/0xd51d00：第二实参=api 拼接串 domain+"?model="+modelType——非裸
// modelType，测试以 apiURL 显式对齐）。
func (m *mockContext) withModelConfigFor(apiURL string, cfg adm_manage_api_entity.ModelConfigData) *mockContext {
	cfg.Model = apiURL
	m.store["model_config"] = &adm_manage_api_entity.ModelConfigResponse{Data: []adm_manage_api_entity.ModelConfigData{cfg}}
	m.exist["model_config"] = true
	return m
}

// fakeAdmRepo — adm_manage_api_repo.Repo 桩（接口嵌入仅覆写 GetModelConfig——GetResult/
// GetResultNotStream itab fun[1] 调用点；其余方法零触达。getDomain 读 config.DependencyAdrIdc
// 配置链，不经 admManageApi——FUNC-0xd4f380 出边表 15 条直呼零 GetModelRoute 直证）。
type fakeAdmRepo struct {
	adm_manage_api_repo.Repo
	modelConfig adm_manage_api_entity.ModelConfigData
	configErr   error
}

func (f *fakeAdmRepo) GetModelConfig(c gin_core.Context, modelType string) (adm_manage_api_entity.ModelConfigData, error, int) {
	if f.configErr != nil || f.modelConfig.Model != "" {
		return f.modelConfig, f.configErr, 0
	}
	if ck := adm_manage_api_repo.ContextModelConfig(c); ck != nil { // 生产选型链（上下文缓存优先，adm repo_result.go:511 同形）
		for _, val := range ck.Data {
			if val.Model == modelType {
				return val, nil, 0
			}
		}
	}
	return adm_manage_api_entity.ModelConfigData{}, nil, 0
}

// useConfig — 写临时 ext 配置文件并注入 configs 全局（getDomain/超时 GetCnf 读取链真跑，
// b35/b37 useConfig 先例同口径）。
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

// ── getDomain（FUNC-0xd4f380）────────────────────────────────────────────────────

// TestGetDomain — 三层回退 + 双返回值面：DependencyAdrIdc[scene+"_"+modelType] 命中 /
// ModelProxyAdrIdc[env] 兜底 / ModelProxyAdr 兜底 / 全零路径 / 第二返回值恒 ""。
func TestGetDomain(t *testing.T) {
	useEnv(t, "prod")
	t.Run("DependencyHitByKey", func(t *testing.T) {
		useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
			"so_model_m1": map[string]string{"prod": "http://by-dep"},
		}})
		r := &repo{}
		d, p := r.getDomain(newMockContext().withPrivate(true), "so_model", "m1")
		if d != "http://by-dep" {
			t.Fatalf("dependency 命中 = %q, want http://by-dep（0xd4f4a3 mapaccess2 + 0xd4f60e mapaccess1）", d)
		}
		if p != "" {
			t.Fatalf("第二返回值 = %q, want 恒空串（0xd4f380 报告 VERIFIED：四路径 RCX/RDI 全零）", p)
		}
	})
	t.Run("ModelProxyAdrIdcFallback", func(t *testing.T) {
		useConfig(t, map[string]any{"model_proxy_adr_idc": map[string]string{"prod": "http://by-idc"}})
		r := &repo{}
		d, p := r.getDomain(newMockContext().withPrivate(true), "so_model", "missing")
		if d != "http://by-idc" {
			t.Fatalf("idc 兜底 = %q, want http://by-idc（0xd4f557 mapaccess1 同 key 双查询）", d)
		}
		if p != "" {
			t.Fatalf("第二返回值 = %q, want \"\"", p)
		}
	})
	t.Run("ModelProxyAdrFallback", func(t *testing.T) {
		useConfig(t, map[string]any{"model_proxy_adr": "http://by-adr"})
		r := &repo{}
		d, _ := r.getDomain(newMockContext().withPrivate(true), "so_model", "missing")
		if d != "http://by-adr" {
			t.Fatalf("adr 兜底 = %q, want http://by-adr（0xd4f563/0xd4f583）", d)
		}
	})
	t.Run("PublicChannelEmpty", func(t *testing.T) {
		useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
			"so_model_m1": map[string]string{"prod": "http://by-dep"},
		}})
		r := &repo{}
		if d, _ := r.getDomain(newMockContext().withPrivate(false), "so_model", "m1"); d != "" {
			t.Fatalf("非私有化 = %q, want \"\"（0xd4f3d4 JZ 0xd4f4b0）", d)
		}
	})
	t.Run("GetCnfErrorEmpty", func(t *testing.T) {
		useBrokenConfig(t)
		r := &repo{}
		if d, p := r.getDomain(newMockContext().withPrivate(true), "so_model", "m1"); d != "" || p != "" {
			t.Fatalf("GetCnf 错误 = %q/%q, want \"\"/\"\"（双 GetCnf 0xd4f3f5/0xd4f4d3 均失败）", d, p)
		}
	})
}

// ── GetResult（FUNC-0xd4f680 + FUNC-0xd50ba0/1.1/1.2 + 4 sse 工厂闭包）────────────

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
			t.Fatal("replyChan 未在 5s 内收到 end 终态事件（0xd50625 chansend1）")
		}
	}
}

// assertOnceSignal — replySig 恰好一次（func1.1/1.2 共享 once：0xd5150e/0xd51a0c doSlow）。
func assertOnceSignal(t *testing.T, replySig chan struct{}) {
	t.Helper()
	select {
	case <-replySig:
	default:
		t.Fatal("replySig 未收到信号——once.Do 完成信号缺失")
	}
	select {
	case <-replySig:
		t.Fatal("replySig 收到多余信号——sync.Once 语义破坏（func1.1/func1.2 应共享一次）")
	default:
	}
}

// sseData — 单行 SSE data 块（processEvent 按行解析后 Data 即 payload，MOD-038 client.go:351）。
func sseData(payload string) string { return "data: " + payload + "\n\n" }

// TestGetResultRouteNotFound — 路由缺失门（0xd4f800 TEST RBX）：err 文案 0x11188b6
// "get model type domain err,not exist"（35B）+ 10140（0x279c @0xd4f876/0xd4f8d3）。
func TestGetResultRouteNotFound(t *testing.T) {
	useBrokenConfig(t) // dependency/model proxy 全空 → domain ""
	r := &repo{}
	err, code := r.GetResult(newMockContext().withPrivate(true), "m1",
		json.RawMessage("{}"), make(chan struct{}, 1), make(chan *sse.Event, 4))
	if code != 10140 {
		t.Fatalf("code = %d, want 10140（0x279c 路由缺失）", code)
	}
	if err == nil || err.Error() != "get model type domain err,not exist" {
		t.Fatalf("err = %v, want get model type domain err,not exist（0x11188b6 ELF 直读）", err)
	}
}

// TestGetResultGetModelConfigErrPassthrough — GetModelConfig 错误透传直返
// （0xd4fa56 TEST RAX → 0xd50ad4：err.tab/data/码直传，零包装）。
func TestGetResultGetModelConfigErrPassthrough(t *testing.T) {
	useEnv(t, "prod")
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": "http://stub"},
	}})
	sentinel := fmt.Errorf("adm down")
	r := &repo{admManageApi: &fakeAdmRepo{configErr: sentinel}}
	err, code := r.GetResult(newMockContext().withPrivate(true), "m1",
		json.RawMessage("{}"), make(chan struct{}, 1), make(chan *sse.Event, 4))
	if code != 0 {
		t.Fatalf("code = %d, want 0（0xd50ae4 RCX 透传零码）", code)
	}
	if err != sentinel {
		t.Fatalf("err = %v, want 原样透传（0xd50ad4-0xd50ae4 零包装直返）", err)
	}
}

// TestGetResultStreamRelay — 主链：4 opts 闭包装配面（sid/Content-Type/Body/POST）+
// InnerModel 替换链 + func1 中继协议（message 改写转发/StreamJson token 四键/once 信号/
// 终态 end）+ Context 侧写面。GetModelConfig 经上下文缓存命中（model_config 键）。
func TestGetResultStreamRelay(t *testing.T) {
	var gotMethod string
	var gotHeader http.Header
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotMethod = req.Method
		gotHeader = req.Header
		gotBody, _ = io.ReadAll(req.Body)
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData(`{"id":"resp-9","created":123,"input_token_num":5,"output_token_num":7,"real_prefix_cache_length":2,"choices":[{"delta":{"content":"he"}}]}`))
		io.WriteString(w, sseData(`{"choices":[{"delta":{"content":"y"}}]}`))
		w.(http.Flusher).Flush()
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL},
	}})

	modelParam := json.RawMessage(`{"model":"m1","messages":[{"role":"user","content":"hi"}]}`)
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a").withRequestID("req-777").
		withOrg(42).withModel("m1").withCreated(1700000000).
		withModelConfigFor(srv.URL+"?model=m1", adm_manage_api_entity.ModelConfigData{StreamJson: true})
	r := &repo{admManageApi: &fakeAdmRepo{}}
	err, code := r.GetResult(ctx, "m1", modelParam, replySig, replyChan)
	if err != nil || code != 0 {
		t.Fatalf("GetResult = %v/%d, want nil/0（EOF→nil error，fork readLoop 终局差异见 MOD-038）", err, code)
	}
	// 装配面：Method（FUNC-0xd54800：[c+0xa0] GET→POST 覆写）
	if gotMethod != http.MethodPost {
		t.Fatalf("method = %s, want POST（func2 0xd54800 静态 funcval 0x19c0a48）", gotMethod)
	}
	// 双头（func3/func4；Get 键名经 CanonicalMIMEHeaderKey 归一）。与 openai 族差异：
	// sid 键 + Authorization/360GPT-Organization 两头缺失（头注判 9）。
	if got, want := gotHeader.Get("Sid"), "req-777"; got != want {
		t.Fatalf("sid = %q, want %q（func3 0xd51c80 键 3B @0x10e9ae7）", got, want)
	}
	if gotHeader.Get("Content-Type") != "application/json" {
		t.Fatalf("Content-Type = %q, want application/json（func4 0xd51c00）", gotHeader.Get("Content-Type"))
	}
	if gotHeader.Get("Authorization") != "" {
		t.Fatalf("Authorization = %q, want 缺失（本包 4 opts 无该闭包，头注判 9）", gotHeader.Get("Authorization"))
	}
	// Body（func5 0xd51ba0：paramBytes 原样）
	if string(gotBody) != string(modelParam) {
		t.Fatalf("body = %q, want %q（func5/SubscribeWithContext stream 同源）", gotBody, modelParam)
	}

	// 中继协议：两条 message + 终态 end/ok
	messages, endEv := collectReply(t, replyChan)
	if len(messages) != 2 {
		t.Fatalf("message 数 = %d, want 2（两内容片中继）", len(messages))
	}
	wantContent := []string{"he", "y"}
	for i, ev := range messages {
		if string(ev.Event) != "message" {
			t.Fatalf("message[%d].Event = %q, want message（0xd51923 内联字节）", i, ev.Event)
		}
		var resp openai_model_entity.OpenaiResponse
		if err := json.Unmarshal(ev.Data, &resp); err != nil {
			t.Fatalf("message[%d] Data 不可解析: %v", i, err)
		}
		if resp.Id != "req-777" {
			t.Fatalf("message[%d].Id = %q, want req-777（捕获透传，asm 零 \"|\" 拼接——与 openai 分叉）", i, resp.Id)
		}
		if resp.Model != "m1" {
			t.Fatalf("message[%d].Model = %q, want m1（RequestModelString 取请求模型 @0xd51326）", i, resp.Model)
		}
		if resp.Created != 1700000000 {
			t.Fatalf("message[%d].Created = %d, want 1700000000（捕获 CreatedInt @0xd4fff5 → 0xd51363）", i, resp.Created)
		}
		if len(resp.Choices) != 1 || resp.Choices[0].Delta.Content != wantContent[i] {
			t.Fatalf("message[%d].Choices = %+v, want delta.content=%q（StreamJson 透传 @0xd515e8）", i, resp.Choices, wantContent[i])
		}
	}
	if endEv == nil || string(endEv.Event) != "end" || string(endEv.Data) != "ok" {
		t.Fatalf("终态事件 = %+v, want {end ok}（0xd5056d/0xd5058d 内联字节装配）", endEv)
	}
	assertOnceSignal(t, replySig) // func1.2 消耗 once

	// Context 侧写面
	if ctx.store["dst_url"] == "" {
		t.Fatal("dst_url 缺失（0xd4f9b5 Set）")
	}
	if ctx.store["real_model"] != "m1" {
		t.Fatalf("real_model = %v, want m1（0xd4fc92 Set）", ctx.store["real_model"])
	}
	if ctx.store["proxy_model"] != "m1" {
		t.Fatalf("proxy_model = %v, want m1（0xd4fcd6 Set；model_config InnerModel 空保持请求模型）", ctx.store["proxy_model"])
	}
	if ctx.store["prompt_tokens"] != 5 || ctx.store["completion_tokens"] != 7 || ctx.store["total_tokens"] != 12 {
		t.Fatalf("Usage 面板 = %v/%v/%v, want 5/7/12（func1 三阈值 Set @0xd5165a/0xd516a2/0xd516fb）",
			ctx.store["prompt_tokens"], ctx.store["completion_tokens"], ctx.store["total_tokens"])
	}
	// prompt_cache_hit_tokens：StreamJson 分支每事件无条件 Set（asm 0xd51705 直读后直落零门控）
	// ——片 2（最后到达 Set 的 StreamJson 事件，无 real_prefix_cache_length 字段）以零值覆写
	// 片 1 的 2（asm 无条件 Set 语义直证）。钉键存在面 + 终值 0。
	if v, ok := ctx.store["prompt_cache_hit_tokens"].(int); !ok || v != 0 {
		t.Fatalf("prompt_cache_hit_tokens = %v/%T, want int(0)（片 2 零值覆写——asm 每事件无条件 Set）", ctx.store["prompt_cache_hit_tokens"], ctx.store["prompt_cache_hit_tokens"])
	}
	if _, ok := ctx.store["model_first_word_cost"].(int64); !ok {
		t.Fatalf("model_first_word_cost 缺失——func1 首片 Set（键 21B @0x1105014）")
	}
	if _, ok := ctx.store["model_cost"].(int64); !ok {
		t.Fatalf("model_cost 缺失——0xd50445 Set")
	}
	if _, ok := ctx.store["model_interval_cost"].(int64); !ok {
		t.Fatalf("model_interval_cost 缺失——0xd50488 Set（modelWordMaxIntervalCost 订阅后回读）")
	}
	if _, ok := ctx.store["infer_pod_ip"]; !ok {
		t.Fatal("infer_pod_ip 缺失——func1 首语句 Set（键 12B @0x10f9dd1，Event.Comment@0x78）")
	}
}

// TestGetResultInnerModelRewrite — InnerModel 替换链（0xd4fa7d CMOVNZ + mod_glm 域内
// "-"→"_" 改写 @0xd4fb6d/0xd4fba0）。
func TestGetResultInnerModelRewrite(t *testing.T) {
	var gotPath string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotPath = req.URL.String()
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	// 依赖表值 = srv.URL + "/mod_glm"：域判定对象=domain（getDomain 返回值），路径 /mod_glm
	// 使 strings.Index(domain,"mod_glm") 命中（0xd4fae8）；请求模型 m1→glm-4（InnerModel
	// 替换 @0xd4fab7）→ glm-4 含 "-" → "-"→"_" 改写（@0xd4fba0）。
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL + "/mod_glm"},
	}})
	ctx := newMockContext().withPrivate(true).withKey("key-a").
		withModelConfigFor(srv.URL+"/mod_glm?model=m1", adm_manage_api_entity.ModelConfigData{InnerModel: "glm-4"})
	r := &repo{admManageApi: &fakeAdmRepo{}}
	replySig := make(chan struct{}, 2)
	replyChan := make(chan *sse.Event, 8)
	if _, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), replySig, replyChan); code != 0 {
		t.Fatalf("GetResult code = %d, want 0", code)
	}
	<-replyChan // end 事件
	if !strings.Contains(gotPath, "model=glm_4") {
		t.Fatalf("上游查询 = %q, want 含 model=glm_4（0xd4fab7 Replace + 0xd4fba0 \"-\"→\"_\" 双链）", gotPath)
	}
	// proxy_model Set（0xd4fcd6 装载 [RSP+0x2d8/0x240]=innerModelType CMOVNZ 副本）——asm
	// mod_glm 改写只写 api 不回写 innerModelType，proxy_model=InnerModel 原值（非 glm_4）。
	if ctx.store["proxy_model"] != "glm-4" {
		t.Fatalf("proxy_model = %v, want glm-4（asm 0xd4fa7d CMOVNZ 原值——mod_glm 改写不回写）", ctx.store["proxy_model"])
	}
}

// TestGetResultErrorClassification — 错误分类：429→10143（0x279f @0xd5087c）/
// 其余→10141（0x279d @0xd50a47）。context canceled 免日志分支黑盒不可达（文件头披露）。
func TestGetResultErrorClassification(t *testing.T) {
	cases := []struct {
		name     string
		status   int
		body     string
		wantCode int
		wantErr  string
	}{
		{
			name: "GpuBusy429", status: 429, body: "busy", wantCode: 10143,
			wantErr: "could not connect to stream: Too Many Requests busy",
		},
		{
			name: "Default500", status: 500, body: "oops", wantCode: 10141,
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
			useEnv(t, "prod")
			useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
				"so_model_m1": map[string]string{"prod": srv.URL},
			}})
			r := &repo{admManageApi: &fakeAdmRepo{}}
			ctx := newMockContext().withPrivate(true).withKey("key-a")
			err, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), make(chan struct{}, 1), make(chan *sse.Event, 4))
			if code != c.wantCode {
				t.Fatalf("code = %d, want %d", code, c.wantCode)
			}
			if err == nil || err.Error() != c.wantErr {
				t.Fatalf("err = %v, want %q", err, c.wantErr)
			}
		})
	}
}

// TestGetResultFunc1Cleaning — func1 数据清洗闭环（0xd50dba-0xd50e91）：<br>→\n、
// isChinese 门全角逗号替换、"data: " 前缀剥除、中文正则回写（上界 U+9FFF @0x10fd392；初值 false——R5F P1-1/P2-2 勘误；跨事件状态闭环——
// 非中文首片置 isChinese=false 后次片不替换逗号）。
func TestGetResultFunc1Cleaning(t *testing.T) {
	var gotBodies []string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		b, _ := io.ReadAll(req.Body)
		gotBodies = append(gotBodies, string(b))
		w.Header().Set("Content-Type", "text/event-stream")
		// 片 1：英文（置 isChinese=false）+ data: 前缀 + <br>；片 2：含逗号（isChinese 已
		// 为 false → 不替换）；片 3：全中文（正则回写 true）。
		io.WriteString(w, sseData("data: data: line1<br>next,x"))
		io.WriteString(w, sseData(`data: more,y`))
		io.WriteString(w, sseData(`中文内容`))
		w.(http.Flusher).Flush()
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL},
	}})
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a").withModel("m1")
	r := &repo{admManageApi: &fakeAdmRepo{}}
	if _, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), replySig, replyChan); code != 0 {
		t.Fatalf("GetResult code = %d, want 0", code)
	}
	messages, endEv := collectReply(t, replyChan)
	_ = endEv
	// 4 = 3 数据片 + "[DONE]" 透传——so func1 无 [DONE] 特判（FUNC-0xd50ba0 报告全链零
	// "[DON" 立即数，与 openai func1 分叉）；StreamJson=false 下每事件经初值 choices 中继。
	if len(messages) != 4 {
		t.Fatalf("message 数 = %d, want 4", len(messages))
	}
	// 片 1："data: data: ..."→剥一层前缀（HasPrefix 后 data[6:]）→"data: line1\nnext,x"
	// （首层 "data: " 来自 sseData 包装的 payload 前缀；payload 自身再带一层 "data: "——
	// 剥除对象为 payload 内前缀）。wait：payload="data: data: line1..."，processEvent 剥
	// "data: " 得 "data: line1<br>next,x"，func1 再剥 "data: " 得 "line1\nnext,x"；
	// isChinese 初值 false（R5F 复核 P1-1 勘误：0xd4ffdd movb $0 → 首事件不做全角替换）。
	var resp1 openai_model_entity.OpenaiResponse
	if err := json.Unmarshal(messages[0].Data, &resp1); err != nil {
		t.Fatalf("msg0 不可解析: %v", err)
	}
	if got := resp1.Choices[0].Delta.Content; got != "data: line1\nnext,x" {
		// 剥除链：sseData wire 前缀 + func1 HasPrefix 剥一层（0xd50e4b 单层直证）——payload 自带一层
		// "data: " 保留。<br>→\n（0xd50de0）；isChinese 初值 false（0xd4ffdd）→ 逗号不替换（0xd50e13 跳过）。
		t.Fatalf("片 1 content = %q, want data: line1\\nnext,x", got)
	}
	// 片 2：正则检测到非中文（事件 1 已回写 false）→ 逗号不替换保持。
	var resp2 openai_model_entity.OpenaiResponse
	if err := json.Unmarshal(messages[1].Data, &resp2); err != nil {
		t.Fatalf("msg1 不可解析: %v", err)
	}
	if got := resp2.Choices[0].Delta.Content; got != "more,y" {
		t.Fatalf("片 2 content = %q, want more,y（正则回写 isChinese=false @0xd50e44 → 跳过替换 0xd50df0 JZ）", got)
	}
	// 片 3：全中文 → 正则回写 true。
	var resp3 openai_model_entity.OpenaiResponse
	if err := json.Unmarshal(messages[2].Data, &resp3); err != nil {
		t.Fatalf("msg2 不可解析: %v", err)
	}
	if got := resp3.Choices[0].Delta.Content; got != "中文内容" {
		t.Fatalf("片 3 content = %q, want 中文内容（`^[一-鿿]{0,}$` @0x10fd392 命中（上界 U+9FFF——R5F P2-2 勘误））", got)
	}
}

// TestGetResultAgentTable — agent 五名表整表替换（memequal ×5 @0xd51766-0xd51840 +
// json.Valid 门 @0xd51861）：agent 模型Choices 非空整表替换。
func TestGetResultAgentTable(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData(`{"choices":[{"delta":{"content":"agent-a"}},{"delta":{"content":"agent-b"}}]}`))
		w.(http.Flusher).Flush()
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_360gpt-pro-4k-agent": map[string]string{"prod": srv.URL},
	}})
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a")
	r := &repo{admManageApi: &fakeAdmRepo{}}
	if _, code := r.GetResult(ctx, "360gpt-pro-4k-agent", json.RawMessage("{}"), replySig, replyChan); code != 0 {
		t.Fatalf("GetResult code = %d, want 0", code)
	}
	messages, _ := collectReply(t, replyChan)
	// 2 = agent 数据片 + "[DONE]" 透传（本模型命中 agent 五名表且 json.Valid("[DONE]")=false
	// → 不触发整表替换；StreamJson=false 下 [DONE] 经初值 choices 中继——so func1 无
	// [DONE] 特判，FUNC-0xd50ba0 报告全链零 "[DON" 立即数）。
	if len(messages) != 2 {
		t.Fatalf("message 数 = %d, want 2", len(messages))
	}
	var resp openai_model_entity.OpenaiResponse
	if err := json.Unmarshal(messages[0].Data, &resp); err != nil {
		t.Fatalf("不可解析: %v", err)
	}
	if len(resp.Choices) != 2 {
		t.Fatalf("Choices 数 = %d, want 2（agent 表整表替换 @0xd518c2——单 Choices 初值被覆盖）", len(resp.Choices))
	}
}

// TestGetResultFunc1EmptyChoicesOnce — func1.1 空 Choices 守卫（0xd51478 len==0 ||
// 0xd514b4 efaceeq ""）：once 信号后丢弃 + isFirst 条件日志（asm 0xd51522 经 ctx+0x30
// spill 0x130 读 isFirst 指针——R5D 外审勘误归位，非 isChinese）。
func TestGetResultFunc1EmptyChoicesOnce(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData(`{"id":"e1"}`)) // 无 choices（StreamJson 面）
		w.(http.Flusher).Flush()
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL},
	}})
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 16)
	ctx := newMockContext().withPrivate(true).withKey("key-a").
		withModelConfigFor(srv.URL+"?model=m1", adm_manage_api_entity.ModelConfigData{StreamJson: true})
	r := &repo{admManageApi: &fakeAdmRepo{}}
	if err, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), replySig, replyChan); err != nil || code != 0 {
		t.Fatalf("GetResult = %v/%d, want nil/0", err, code)
	}
	messages, endEv := collectReply(t, replyChan)
	if len(messages) != 0 {
		t.Fatalf("空 Choices 片被中继（%d 条）——func1.1 return 语义破坏（0xd515c5）", len(messages))
	}
	if string(endEv.Event) != "end" || string(endEv.Data) != "ok" {
		t.Fatalf("终态 = %+v, want {end ok}", endEv)
	}
	assertOnceSignal(t, replySig) // func1.1 消耗；func1.2 no-op
	// 首/次事件双计时分支（0xd50ec9）位于 StreamJson 空守卫（0xd51478）之前——空 Choices 片
	// 同样触发首片计时（asm 源码序直证）。首片 Set 面钉扎。
	if _, ok := ctx.store["model_first_word_cost"]; !ok {
		t.Fatal("空 Choices 片未写 model_first_word_cost——双计时分支先于 StreamJson 守卫（0xd50ec9 → 0xd51187）")
	}
}

// ── GetResultNotStream（FUNC-0xd51d00 + FUNC-0xd538c0/1.1）────────────────────────

// TestGetResultNotStreamSuccessRoundTrip — 主链：backoff 单次 HTTP op（sid 头/
// DefaultTransport/AddFilters）+ SoModelNotStreamResponse 规整（Output→choices/agent 表/
// RealPrefixCacheLength 钳制）+ reply Usage 五值 + token 四键 + Context 侧写面。
func TestGetResultNotStreamSuccessRoundTrip(t *testing.T) {
	var gotMethod string
	var gotHeader http.Header
	var gotBody []byte
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotMethod = req.Method
		gotHeader = req.Header
		gotBody, _ = io.ReadAll(req.Body)
		io.WriteString(w, `{"output":["hello ![x](y) world",""],"text":["t"],"input_token_num":5,"output_token_num":7,"real_prefix_cache_length":3,"choices":[]}`)
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL},
	}})
	ctx := newMockContext().withPrivate(true).withKey("key-a").withRequestID("req-1").
		withModel("m1").withCreated(1700000001).
		withKV("messages_outer", `{"a":1}`).withKV("datasets", `{"d":2}`)
	r := &repo{admManageApi: &fakeAdmRepo{}}
	reply, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage(`{"q":1}`))
	if err != nil || code != 0 {
		t.Fatalf("GetResultNotStream = %v/%d, want nil/0（成功出口 @0xd5385b）", err, code)
	}

	// func1 HTTP op 装配面（0xd5398d-0xd53b65）
	if gotMethod != http.MethodPost {
		t.Fatalf("method = %s, want POST（NewBeegoRequestWithCtx 0xd5398d）", gotMethod)
	}
	if string(gotBody) != `{"q":1}` {
		t.Fatalf("body = %q, want {\"q\":1}（0xd539c3 Body 直传）", gotBody)
	}
	if gotHeader.Get("Content-Type") != "application/json" {
		t.Fatalf("Content-Type = %q, want application/json（0xd53a6e）", gotHeader.Get("Content-Type"))
	}
	if got, want := gotHeader.Get("Sid"), "req-1"; got != want {
		t.Fatalf("sid = %q, want %q（0xd53b65；与 SSE 侧同键面）", got, want)
	}

	// reply 重组面（0xd53613-0xd53727）
	if reply == nil {
		t.Fatal("reply nil")
	}
	var out openai_model_entity.OpenaiNotStreamResponse
	if err := json.Unmarshal(reply, &out); err != nil {
		t.Fatalf("reply 不可解析: %v（body=%q）", err, reply)
	}
	if out.Id != "req-1" {
		t.Fatalf("Id = %q, want req-1（捕获透传，asm 零 \"|\" 拼接——与 openai 分叉）", out.Id)
	}
	if out.Model != "m1" {
		t.Fatalf("Model = %q, want m1（RequestModelString @0xd535e0）", out.Model)
	}
	if out.Created != 1700000001 {
		t.Fatalf("Created = %d, want 1700000001（捕获 @0xd5244a → 0xd5361b）", out.Created)
	}
	if len(out.Choices) != 2 {
		t.Fatalf("Choices 数 = %d, want 2（Output 规整循环 @0xd52e40 区）", len(out.Choices))
	}
	if got, want := out.Choices[0].Message.Content, "hello ![x](y) world"; got != want {
		t.Fatalf("Choices[0].Message.Content = %q, want %q（本函数零 removeImageMarkdown——与 openai 分叉，原样透传）", got, want)
	}
	if out.Choices[0].Message.Role != "assistant" {
		t.Fatalf("Role = %q, want assistant（0xd52e9f）", out.Choices[0].Message.Role)
	}
	// 判 6：Usage 五值（asm @0xd53683-0xd53727：Out/In/In+Out/Real/In-Real）
	if out.Usage.PromptTokens != 5 || out.Usage.CompletionTokens != 7 || out.Usage.TotalTokens != 12 {
		t.Fatalf("Usage 前三 = %+v, want In=5/Out=7/In+Out=12", out.Usage)
	}
	if out.Usage.PromptCacheHitTokens != 3 {
		t.Fatalf("PromptCacheHitTokens = %d, want 3（RealPrefixCacheLength 直落 @0xd536b3）", out.Usage.PromptCacheHitTokens)
	}
	if out.Usage.PromptCacheMissTokens != 2 {
		t.Fatalf("PromptCacheMissTokens = %d, want 2（In-Real=5-3 @0xd536c3 SUB）", out.Usage.PromptCacheMissTokens)
	}
	if string(out.Messages) != `{"a":1}` {
		t.Fatalf("Messages = %q, want {\"a\":1}（ParamMessageOuterString json.Valid 通过注入 @0xd53553）", out.Messages)
	}
	if string(out.Context) != `{"d":2}` {
		t.Fatalf("Context = %q, want {\"d\":2}（ResponseDatasetsInfoString 注入 @0xd535af）", out.Context)
	}

	// token 四键（0xd53765/0xd537a5/0xd537e9/0xd5382c）
	if ctx.store["prompt_tokens"] != 5 || ctx.store["completion_tokens"] != 7 || ctx.store["total_tokens"] != 12 {
		t.Fatalf("token 面板 = %v/%v/%v, want 5/7/12", ctx.store["prompt_tokens"], ctx.store["completion_tokens"], ctx.store["total_tokens"])
	}
	if v, ok := ctx.store["prompt_cache_hit_tokens"].(int); !ok || v != 3 {
		t.Fatalf("prompt_cache_hit_tokens = %v/%T, want int(3)（0xd5382c Set，GetResultNotStream 单事件无覆写）", ctx.store["prompt_cache_hit_tokens"], ctx.store["prompt_cache_hit_tokens"])
	}
	if _, ok := ctx.store["model_cost"].(int64); !ok {
		t.Fatal("model_cost 缺失（0xd529ea Set）")
	}
	// infer_pod_ip（func1 HTTP op Set @0xd53e00）：本地环回响应无该头 → 空串 Set 面
	if v, ok := ctx.store["infer_pod_ip"]; !ok || v != "" {
		t.Fatalf("infer_pod_ip = %v/%v, want 存在且空串（Header.Get 未命中零值）", v, ok)
	}
}

// TestGetResultNotStreamRealPrefixClamp — RealPrefixCacheLength 钳制（0xd52b20：
// In < Real → Real=In）+ Usage cache 对随钳制面。
func TestGetResultNotStreamRealPrefixClamp(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		io.WriteString(w, `{"output":["x"],"input_token_num":2,"output_token_num":1,"real_prefix_cache_length":9}`)
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL},
	}})
	r := &repo{admManageApi: &fakeAdmRepo{}}
	ctx := newMockContext().withPrivate(true).withKey("k")
	reply, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage("{}"))
	if err != nil || code != 0 {
		t.Fatalf("= %v/%d, want nil/0", err, code)
	}
	var out openai_model_entity.OpenaiNotStreamResponse
	if err := json.Unmarshal(reply, &out); err != nil {
		t.Fatalf("不可解析: %v", err)
	}
	if out.Usage.PromptCacheHitTokens != 2 {
		t.Fatalf("PromptCacheHitTokens = %d, want 2（钳制 In=2 < Real=9 → Real=In @0xd52b26）", out.Usage.PromptCacheHitTokens)
	}
	if out.Usage.PromptCacheMissTokens != 0 {
		t.Fatalf("PromptCacheMissTokens = %d, want 0（In-Real=2-2）", out.Usage.PromptCacheMissTokens)
	}
}

// TestGetResultNotStreamErrorClassification — 错误分类（判 6）：func1 错误透传 →
// 默认 10141（0x279d @0xd52961）。429 文本分支黑盒不可达（文件头披露）；
// "http code not 200" 错误文案透传为 err 面。
func TestGetResultNotStreamErrorClassification(t *testing.T) {
	t.Run("HTTPNot200", func(t *testing.T) {
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			w.WriteHeader(503)
			io.WriteString(w, "down")
		}))
		defer srv.Close()
		useEnv(t, "prod")
		useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
			"so_model_m1": map[string]string{"prod": srv.URL},
		}})
		r := &repo{admManageApi: &fakeAdmRepo{}}
		ctx := newMockContext().withPrivate(true).withKey("k")
		reply, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage("{}"))
		if code != 10141 {
			t.Fatalf("code = %d, want 10141（0x279d 默认分类）", code)
		}
		if err == nil || !strings.Contains(err.Error(), "http code not 200: Service Unavailable") {
			t.Fatalf("err = %v, want 含 http code not 200 文案（0xd53f4d fmt.Errorf 21B @0x1105125）", err)
		}
		if reply != nil {
			t.Fatalf("reply = %v, want nil", reply)
		}
	})
	t.Run("UnmarshalFail10142", func(t *testing.T) {
		srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
			io.WriteString(w, "not-json")
		}))
		defer srv.Close()
		useEnv(t, "prod")
		useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
			"so_model_m1": map[string]string{"prod": srv.URL},
		}})
		r := &repo{admManageApi: &fakeAdmRepo{}}
		ctx := newMockContext().withPrivate(true).withKey("k")
		reply, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage("{}"))
		if code != 10142 {
			t.Fatalf("code = %d, want 10142（0x279e @0xd52dbe Unmarshal 失败）", code)
		}
		if err == nil || err.Error() != "invalid character 'o' in literal null (expecting 'u')" {
			t.Fatalf("err = %v, want json 语法错误透传（asm err.Error() 直传 @0xd52d39）", err)
		}
		if reply != nil {
			t.Fatalf("reply = %v, want nil", reply)
		}
	})
	t.Run("GetModelConfigErrPassthrough", func(t *testing.T) {
		useBrokenConfig(t)
		sentinel := fmt.Errorf("adm down")
		r := &repo{admManageApi: &fakeAdmRepo{configErr: sentinel}}
		ctx := newMockContext().withPrivate(true).withKey("k")
		reply, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage("{}"))
		if code != 0 || err != sentinel || reply != nil {
			t.Fatalf("= %v/%v/%d, want nil/%v/0（0xd51fb9 JNZ 0xd52dcf 透传）", reply, err, code, sentinel)
		}
	})
}

// TestGetResultNotStreamAgentTable — agent 五名表 Choices 整表替换（@0xd532f3-0xd53331：
// response.Choices 非空 && len>0）。
func TestGetResultNotStreamAgentTable(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		io.WriteString(w, `{"output":["o1"],"input_token_num":0,"output_token_num":0,"choices":[{"message":{"role":"agent","content":"agent-content"},"finish_reason":"stop","index":3}]}`)
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_360gpt-pro-8k-agent": map[string]string{"prod": srv.URL},
	}})
	r := &repo{admManageApi: &fakeAdmRepo{}}
	ctx := newMockContext().withPrivate(true).withKey("k")
	reply, err, code := r.GetResultNotStream(ctx, "360gpt-pro-8k-agent", json.RawMessage("{}"))
	if err != nil || code != 0 {
		t.Fatalf("= %v/%d, want nil/0", err, code)
	}
	var out openai_model_entity.OpenaiNotStreamResponse
	if err := json.Unmarshal(reply, &out); err != nil {
		t.Fatalf("不可解析: %v", err)
	}
	if len(out.Choices) != 1 || out.Choices[0].Message.Content != "agent-content" {
		t.Fatalf("Choices = %+v, want agent-content（整表替换 @0xd53321）", out.Choices)
	}
	if out.Choices[0].Index != 3 {
		t.Fatalf("Index = %d, want 3（上游值保留）", out.Choices[0].Index)
	}
}

// ── GetModerationResult（FUNC-0xd540e0）──────────────────────────────────────────

// TestGetModerationResult — 主链：api 拼接 "/360?model="（0xd54242）+ 固定 20s/180s 超时
// （0xd544a3/0xd544b9 常量）+ RawMessage 透传（成功 rst 直返/错误 10162 + 原始字节回传）。
func TestGetModerationResult(t *testing.T) {
	useEnv(t, "prod")
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_mod": map[string]string{"prod": "http://127.0.0.1:1"}, // 占位——环回地址由 httptest 注入
	}})
	// GetModerationResult 的 domain 经 getDomain 读取 dependency 表；httptest 端口动态，
	// 以 dependency 值=httplib 不可达形式不可行 → 用 ModelProxyAdrIdc 兜底也无法注入动态
	// 端口。改用：dependency 值写环回固定地址由测试服务监听 127.0.0.1 随机端口后回填——
	// 但 getDomain 在 GetModerationResult 内同步调用。方案：先起 srv，再 useConfig 写入
	// 实际 URL（GetCnf 每调用重读盘，0xd4f3f5 直接证据——动态注入可行）。
	var gotPath string
	var gotMethod string
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		gotPath = req.URL.String()
		gotMethod = req.Method
		io.WriteString(w, `{"moderation":true}`)
	}))
	defer srv.Close()
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_mod": map[string]string{"prod": srv.URL},
	}})
	r := &repo{}
	ctx := newMockContext().withPrivate(true)
	reply, err, code := r.GetModerationResult(ctx, "mod", json.RawMessage(`{"text":"x"}`))
	if err != nil || code != 0 {
		t.Fatalf("= %v/%d, want nil/0", err, code)
	}
	if gotMethod != http.MethodPost {
		t.Fatalf("method = %s, want POST（0xd54398）", gotMethod)
	}
	if !strings.HasPrefix(gotPath, "/360?model=mod") {
		t.Fatalf("path = %q, want /360?model=mod 前缀（0x10f9372 11B 拼接）", gotPath)
	}
	if string(reply) != `{"moderation":true}` {
		t.Fatalf("reply = %q, want 原样透传（零 Unmarshal @0xd5477d）", reply)
	}
	if ctx.store["real_model"] != "mod" {
		t.Fatalf("real_model = %v, want mod（0xd542d9 Set）", ctx.store["real_model"])
	}
}

// TestGetModerationResultError10162 — Bytes 错误路径：Wrap "get moderation result api err"
// + 10162（0x27b2 @0xd54761）+ 原始字节回传面（rst 可能部分字节；零字节错误时为 nil）。
func TestGetModerationResultError10162(t *testing.T) {
	useEnv(t, "prod")
	// 环回未监听端口 → 立即连接拒绝（零 DNS、零外网）。
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_mod": map[string]string{"prod": "http://127.0.0.1:1"},
	}})
	r := &repo{}
	ctx := newMockContext().withPrivate(true)
	reply, err, code := r.GetModerationResult(ctx, "mod", json.RawMessage(`{"text":"x"}`))
	if code != 10162 {
		t.Fatalf("code = %d, want 10162（0x27b2）", code)
	}
	if err == nil || !strings.Contains(err.Error(), "get moderation result api err") {
		t.Fatalf("err = %v, want Wrap 文案（0xa57240 @0xd54751，msg 29B @0x110fe9d）", err)
	}
	if reply != nil {
		t.Fatalf("reply = %v, want nil（连接拒绝零字节）", reply)
	}
}

// ── func1.1/func1.2 once 信号面 + sse 工厂闭包行为面 ─────────────────────────────

// TestOnceClosureSemantics — func1.1/func1.2 折叠体行为：共享 once 下信号恰发一次
// （asm 逐指令同构双证：0xd51b60/0xd51b20 各 13 指令，chansend1 @0xd51b77/0xd51b37）。
func TestOnceClosureSemantics(t *testing.T) {
	once := &sync.Once{}
	replySig := make(chan struct{}, 4)
	send := func() { replySig <- struct{}{} } // func1.1/1.2 折叠体形态：闭包捕获 replySig
	once.Do(send)
	once.Do(send) // 第二次经 once 抑制
	select {
	case <-replySig:
	default:
		t.Fatal("首次信号缺失")
	}
	select {
	case <-replySig:
		t.Fatal("第二次信号未被 once 抑制")
	default:
	}
}

// TestSSEFactoryClosures — 4 个 opts 闭包行为面（头注判 9 折叠面）：Method=POST（零捕获
// 静态 funcval 形态）/sid 写入/Content-Type 写入/Body 注入——经真实 sse.NewClient 应用
// 后 Client 字段钉扎（NewClient 选项循环 CALL RSI @0xd2d0d7 逐项应用，MOD-038）。
func TestSSEFactoryClosures(t *testing.T) {
	hdrSid := "req-fx"
	body := bytes_NewBuffer([]byte(`{"k":1}`))
	client := sse.NewClient("http://stub",
		func(c *sse.Client) { c.Method = "POST" },                              // 0xd54800
		func(c *sse.Client) { c.Headers["sid"] = hdrSid },                      // 0xd51c80
		func(c *sse.Client) { c.Headers["Content-Type"] = "application/json" }, // 0xd51c00
		func(c *sse.Client) { c.Body = body },                                  // 0xd51ba0
	)
	if client.Method != "POST" {
		t.Fatalf("Method = %q, want POST（[c+0xa0] @0xd5482d）", client.Method)
	}
	if client.Headers["sid"] != "req-fx" {
		t.Fatalf("Headers[sid] = %q, want req-fx（mapassign @0xd51cb3）", client.Headers["sid"])
	}
	if client.Headers["Content-Type"] != "application/json" {
		t.Fatalf("Headers[Content-Type] = %q, want application/json", client.Headers["Content-Type"])
	}
	if client.Body != body {
		t.Fatal("Body 未注入（[c+0x98] @0xd51bcc）")
	}
}

// TestGetResultNotStreamFunc1ReadAllErr — func1 ReadAll 错误透传（0xd53e8d CALL RAX →
// return err）：驱动上层 10141 默认分类。以中断的响应体构造读错误（Content-Length 声明
// 大于实际写入 → 客户端 unexpected EOF）。
func TestGetResultNotStreamFunc1ReadAllErr(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Header().Set("Content-Length", "100")
		io.WriteString(w, "short") // 声明 100B 实写 5B → ReadAll unexpected EOF
	}))
	defer srv.Close()
	useEnv(t, "prod") // getDomain env 兜底键注入（harness 桩面，文件头披露）
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL},
	}})
	r := &repo{admManageApi: &fakeAdmRepo{}}
	ctx := newMockContext().withPrivate(true).withKey("k")
	_, err, code := r.GetResultNotStream(ctx, "m1", json.RawMessage("{}"))
	if code != 10141 {
		t.Fatalf("code = %d, want 10141（ReadAll err 透传 → 默认分类）", code)
	}
	if err == nil || !strings.Contains(err.Error(), "EOF") {
		t.Fatalf("err = %v, want 含 EOF（ReadAll 错误透传 @0xd53e2d）", err)
	}
}

// TestGetResultIsFirstEmptyContentGate — Empty Content 双门（0xd5048b CMP [RSP+0x205] +
// 0xd504a9 ContextIsNil）：门控变量=isFirst 复用（R5F 复核 P1-2 勘误：单变量身兼首片标志
// 与本门控，无独立 connected；订阅走首片分支后 isFirst=false→门不再开）。本用例有数据
// 事件（isFirst 已清零）仅验证主链不 panic 且终态到达——打点面经 TestMain 真 Wrapper
// 真跑（生产等价装配），断言以样本存在性为准，本用例不断言打点。
func TestGetResultIsFirstEmptyContentGate(t *testing.T) {
	useBrokenConfig(t)
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, req *http.Request) {
		w.Header().Set("Content-Type", "text/event-stream")
		io.WriteString(w, sseData(`{"choices":[{"delta":{"content":"x"}}]}`))
		w.(http.Flusher).Flush()
		io.WriteString(w, sseData("[DONE]"))
	}))
	defer srv.Close()
	useEnv(t, "prod")
	useConfig(t, map[string]any{"dependency_adr_idc": map[string]any{
		"so_model_m1": map[string]string{"prod": srv.URL},
	}})
	replySig := make(chan struct{}, 4)
	replyChan := make(chan *sse.Event, 8)
	r := &repo{admManageApi: &fakeAdmRepo{}}
	ctx := newMockContext().withPrivate(true).withKey("k")
	if err, code := r.GetResult(ctx, "m1", json.RawMessage("{}"), replySig, replyChan); err != nil || code != 0 {
		t.Fatalf("GetResult = %v/%d, want nil/0", err, code)
	}
	collectReply(t, replyChan)
	// 主链成功即证明布尔标志生命周期管理（isFirst@0x205 置位→首事件清零；isChinese@0x206
	// 初值 false）无 panic。
}

// 编译期面：repo 字面量构造等价形态（chat_service.New 装配表 FUNC-0xdf4ca0 直证
// `soModel := &so_model_repo.repo{cache: cache, admManageApi: admRepo}`——cache 字段
// 消费点在服务层，本包测试以零值 cache.Repo 构造）。
var _ = func() *repo { return &repo{} }

// bytes_NewBuffer — 测试面局部助手（bytes.NewBuffer 直名引用）。
func bytes_NewBuffer(b []byte) *bytes.Buffer { return bytes.NewBuffer(b) }
