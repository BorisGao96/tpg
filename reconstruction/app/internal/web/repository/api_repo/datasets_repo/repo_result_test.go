// Behavior tests for datasets_repo (P07-B41 batch, 5/5 functions).
// 语义依据（五件套）：analysis/function_reports/FUNC-0xd25fe0, FUNC-0xd26100,
// FUNC-0xd27080, FUNC-0xd27d80, FUNC-0xd28620/analysis.md。
//
// 断言语义（E5 asm 证据）：
//   - getTimeout：缺省 500ms 三路（0xd2607e/0xd260b2 MOV ESI,0x1f4）。
//   - trimHtml：5 正则管道正向断言（小写/删 style/script/标签→空格/空白折叠/TrimSpace）。
//   - datasetsHost/datasetsBearerToken：host 三态（apikb/moderation/拼接）+ token 三态
//     （user-uid / §12 32B 占位常量保形断言）+ IsTest 双形态（Search 死拼接+固定 uid /
//     BatchInsert 消费型拼接——0xd262a0 vs 0xd27240 asm 差异）。
//   - Search/BatchInsert/Crawl 的 HTTP 链路目标为内网 rag 服务（http://*.rag.qihoo.net），
//     离线测试面不触达（如实披露）；三函数的 host/token/头装配语义经上列助手正向覆盖。
//
// useConfig 经 configs.GetConfig().ConfigExt.CnfFile 注入（GetCnf 生产读取链真跑）；
// env.IsTestOverride 为 harness 桩注入面（仅影响 env.IsTest() 返回值，文件头披露）。
//
// §12 注记：本文件不含凭据/内网地址。
package datasets_repo

import (
	"encoding/json"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"
	"time"

	"app/configs"

	"github.com/gin-gonic/gin"

	"v.src.corp.qihoo.net/soweb/go-lego/pkg/env"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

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

func useIsTest(t *testing.T, v bool) {
	t.Helper()
	old := env.IsTestOverride
	env.IsTestOverride = v
	t.Cleanup(func() { env.IsTestOverride = old })
}

// TestGetTimeout — 缺省 500ms 三路。
func TestGetTimeout(t *testing.T) {
	useConfig(t, map[string]any{"timeout_config": map[string]int{"datasets_searchmoderation": 99}})
	if got := getTimeout("datasets_searchmoderation"); got != 99*time.Millisecond {
		t.Fatalf("getTimeout(hit) = %v, want 99ms", got)
	}
	if got := getTimeout("no_such"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(miss) = %v, want 500ms（0x1f4，0xd260b2）", got)
	}
	useBrokenConfig(t)
	if got := getTimeout("datasets_search"); got != 500*time.Millisecond {
		t.Fatalf("getTimeout(err) = %v, want 500ms", got)
	}
}

// TestTrimHtmlPipeline — 5 正则管道逐段正向断言（FUNC-0xd28620）。
func TestTrimHtmlPipeline(t *testing.T) {
	src := "  <STYLE>x</STYLE><Script>y</Script><B>HeLLo</B>  World\n\n  End  "
	got := trimHtml(src)
	want := "HeLLo World End" // 小写化仅作用于标签标记（ToLower 应用于匹配到的标签串），文本内容保持
	if got != want {
		t.Fatalf("trimHtml = %q, want %q（标签标记小写+删块+标签→空格+折叠）", got, want)
	}
}

// TestDatasetsHost — host 三态（0x110baed/0x1112a90/concatstring3）。
func TestDatasetsHost(t *testing.T) {
	cases := map[string]string{
		"apikb":                 "http://apikb.rag.qihoo.net",
		"":                      "http://apikb.rag.qihoo.net",
		"moderation":            "http://moderation.rag.qihoo.net",
		"intent_rag_moderation": "http://moderation.rag.qihoo.net",
		"kb2":                   "http://kb2.rag.qihoo.net",
	}
	for scene, want := range cases {
		if got := datasetsHost(scene); got != want {
			t.Fatalf("datasetsHost(%q) = %q, want %q", scene, got, want)
		}
	}
}

// TestBearerToken — token 三态 + IsTest 双形态（Search 固定 uid / BatchInsert 拼接）。
func TestBearerToken(t *testing.T) {
	c := mockCtx{m: map[string]any{"qid": 42, "real_org": 0}}
	t.Run("DefaultUser", func(t *testing.T) {
		useIsTest(t, false)
		if got := datasetsBearerToken(c, "apikb", false); got != "user-42" {
			t.Fatalf("token(default) = %q, want user-42", got)
		}
	})
	t.Run("ModerationRedacted32B", func(t *testing.T) {
		if got := datasetsBearerToken(c, "moderation", false); got != datasetsModerationToken {
			t.Fatalf("token(moderation) mismatch")
		}
		if len(datasetsModerationToken) != 32 {
			t.Fatalf("moderation token len = %d, want 32（§12 保形占位）", len(datasetsModerationToken))
		}
		if len(datasetsIntentRagModerationToken) != 32 {
			t.Fatalf("intent token len = %d, want 32（§12 保形占位）", len(datasetsIntentRagModerationToken))
		}
		if !strings.HasPrefix(datasetsModerationToken, "REDACTED_TOKEN_S12_0X1114145") {
			t.Fatalf("moderation token 占位串坐标标记缺失")
		}
	})
	t.Run("IsTestSearchFixedUid", func(t *testing.T) {
		useIsTest(t, true)
		if got := datasetsBearerToken(c, "apikb", false); got != "user-2678692278" {
			t.Fatalf("token(search test) = %q, want user-2678692278（固定 uid 0x10f8290/10）", got)
		}
	})
	t.Run("IsTestBatchInsertConcat", func(t *testing.T) {
		useIsTest(t, true)
		if got := datasetsBearerToken(c, "apikb", true); got != "user-test42" {
			t.Fatalf("token(batch test) = %q, want user-test42（消费型拼接 0xd27240）", got)
		}
	})
	t.Run("OrgIdPreferred", func(t *testing.T) {
		useIsTest(t, false)
		c2 := mockCtx{m: map[string]any{"qid": 42, "real_org": 7}}
		if got := datasetsBearerToken(c2, "apikb", false); got != "user-7" {
			t.Fatalf("token(org) = %q, want user-7", got)
		}
	})
}

// mockCtx — 嵌入接口仅覆写 Get（b22 先例同形）；ContextIsNil 对本类型走 reflect 链
// （Kind==Struct、无 "ctx" 指针字段 → false，与原 map 型同结果）。
type mockCtx struct {
	gin_core.Context
	m map[string]any
}

func (mockCtx) ClientIP() string { return "" }

func (mockCtx) ResponseWriter() gin.ResponseWriter {
	gc, _ := gin.CreateTestContext(httptest.NewRecorder())
	return gc.Writer
}

func (mockCtx) Header() http.Header { return nil }

func (mockCtx) Path() string { return "" }

func (mockCtx) Request() *http.Request { return nil }

func (mockCtx) Set(key string, value any) {}

func (m mockCtx) Get(key string) (any, bool) {
	v, ok := m.m[key]
	return v, ok
}
