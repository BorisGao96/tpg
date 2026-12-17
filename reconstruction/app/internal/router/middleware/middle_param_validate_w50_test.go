// P07-B44 param_validate 第二波 C 批行为测试（21 核心：images 族 20 核
// w2c_cores_img1/img2/img3 + checkParamForNoFilter 巨核落码后的真实请求经 mux
// 三分支断言）。逐路由至少三支：放行（200+无信封；NoFilter 有规范化回写体断言）、
// 拒绝（400 信封 code=1001+实现文件精确 reason 子串）、绑定失败（{bad→400
// "请检查参数类型和必传参数"）；可行处加错误信封支。
//
// C 批 GetKeyInfo err 路形态逐核不同（实现文件头注直证，本文件逐核按形直测）：
//   - 多数 images 核=落穿（打点+zap 后跳过 safety/白名单，端点段/Range 段/预占段照跑）
//     → invalid fallback+合法 body 仍 200 放行（落穿直证用例）；
//   - ExtractImageFeature=打点+zap 后直返 200 fail-open（无后续段可落穿）；
//   - SamAutoMask err 落穿 output_format 门（body 无 output_format → 门跳过 → 200）；
//   - NoFilter=500 止（func1 标准 400/500 信封，10181 服务异常）——与 images 族
//     落穿形异直证。
//
// 离线边界（asm-anchored 披露）：PreReportUse 私有渠道缺省早退（IsPrivateBool 缺省
// true）→401 族（30104/30103→401/1004/1006）与 PreReportUse err 路离线不可达，asm
// 坐标已钉随 P10；预占核 pass 用例 pid 断言=早退 resp.Data.Pid=0 置键。
// SamAutoMask/ExtractImageFeature 无预占段不加 pid；SamClickMatting ClickFinish=false
// 跳预占直落 200（全家族唯一条件预占）——pid 缺席负断言直证；BoxTextGen 空 Boxes=
// panicIndex 面（原行为保留）——recover 用例（w49 Generations Size-without-x 同形）。
package middleware

import (
	"encoding/json"
	"fmt"
	"net/http"
	"strings"
	"testing"

	"go.uber.org/zap"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// w50NoPid — 断言 Context 不携带 adm_pre_report_use_pid 键（SamClickMatting
// ClickFinish=false 跳预占直落 200 的负向直证）。
func w50NoPid(t *testing.T) {
	t.Helper()
	c, ok := w12Captured.(gin_core.Context)
	if !ok {
		t.Fatal("captured context not available")
	}
	if _, exist := c.Get("adm_pre_report_use_pid"); exist {
		t.Fatal("context key adm_pre_report_use_pid unexpectedly set")
	}
}

// ---------------------------------------------------------------------------
// ExtractImageFeature — FUNC-0xe72c40（六核最小子集；GetKeyInfo err=直返 200 fail-open）
// ---------------------------------------------------------------------------

func TestW50ImagesExtractImageFeature(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesExtractImageFeature() }
	body := `{"model":"m1","imgid":"t1","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
	})
	t.Run("reject-safety-checker", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","imgid":"t1","init_image":"u","safety_checker":true}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数safety_checker") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"nope","imgid":"t1","init_image":"u"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fail-open-200", func(t *testing.T) {
		// 本核特有形态：err 路打点+zap 后直返 200（无后续段可落穿；0xe73419 err RET 与
		// 白名单命中 JL 汇合直证）——invalid fallback+合法 body 仍 200 放行。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fail-open = %d %s", code, raw)
		}
	})
}

// ---------------------------------------------------------------------------
// SamAutoMask — FUNC-0xe744a0（output_format 双值门；无预占段）
// ---------------------------------------------------------------------------

func TestW50ImagesSamAutoMask(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSamAutoMask() }
	body := `{"model":"m1","imgid":"i","sam_step":"s","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
	})
	t.Run("reject-output-format", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","imgid":"i","sam_step":"s","init_image":"u","output_format":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数output_format") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		// err 落穿 output_format 门（0xe74c74→0xe74c79 无返回实证）：safety/白名单整段
		// 被跳过，body 无 output_format → 门跳过 → 200 放行。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
	})
}

// ---------------------------------------------------------------------------
// Ocr — FUNC-0xe76dc0（无端点检；预占段；err 落穿直落预占）
// ---------------------------------------------------------------------------

func TestW50ImagesOcr(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesOcr() }
	body := `{"model":"m1","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"nope","init_image":"u"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		// err 落穿预占段（0xe775b4→0xe775b9 无返回实证）：safety/白名单跳过，预占照跑
		// → Set pid → 200。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// AutoRmWatermark — FUNC-0xe77b00（Ocr 逐段同构，绑定实体异）
// ---------------------------------------------------------------------------

func TestW50ImagesAutoRmWatermark(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesAutoRmWatermark() }
	body := `{"model":"m1","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-safety-checker", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","safety_checker":true}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数safety_checker") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// SR — FUNC-0xe70180（B1 Range 委托 factor[1,4]/apply_type{noface}/src_s3）
// ---------------------------------------------------------------------------

func TestW50ImagesSR(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSR() }
	body := `{"model":"m1","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-range-factor", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","factor":0.5}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "factor参数应>=1且<=4") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		// err 落穿 Range 段（0xe70974→0xe70979 无返回实证，B3 audio 同形）：Range 照跑，
		// 合法 body 过 Range → 预占 → 200。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// Infer — FUNC-0xe71e60（B1 Range 委托 apply_type{human,object}/select_output{matting_only}）
// ---------------------------------------------------------------------------

func TestW50ImagesInfer(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesInfer() }
	body := `{"model":"m1","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-range-apply-type", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","apply_type":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数apply_type") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-range-select-output", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","select_output":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数select_output") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// IDPicture — FUNC-0xe6e440（BgColor[0..1] 逐元素 [0,255]；[2] 未检勘误面不测）
// ---------------------------------------------------------------------------

func TestW50ImagesIDPicture(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesIDPicture() }
	body := `{"model":"m1","init_image":"u","bg_color":[255,255,255],"gradient_color":true,"size":[295,413]}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-bg-color", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","bg_color":[256,0,0],"gradient_color":true,"size":[295,413]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "bg_color参数每个元素值应>=0并且<=255") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		// err 落穿 BgColor 循环入口（0xe6eb19 JMP 无条件实证）：循环照跑，合法 body → 200。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// SimpleDraw — FUNC-0xe79700（B1 助手 apply_type 值串顶建白名单+互斥二选一）
// ---------------------------------------------------------------------------

func TestW50ImagesSimpleDraw(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSimpleDraw() }
	body := `{"model":"m1","apply_type":"text","init_text":"hello"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-apply-type", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","apply_type":"bad","init_text":"hello"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数apply_type") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-init-text-length", func(t *testing.T) {
		// ApplyType=="text" → InitText 解引用无 nil 门（asm 勘误）：51 runes 超界。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		long := strings.Repeat("字", 51)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","apply_type":"text","init_text":"`+long+`"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "init_text中每个字符串长度应>0，<=50") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// Document — FUNC-0xe6d620（Samples [1,10] 无符号融合）
// ---------------------------------------------------------------------------

func TestW50ImagesDocument(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesDocument() }
	body := `{"model":"m1","sector":"s","keyword":"k","content":"c"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-samples", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","sector":"s","keyword":"k","content":"c","samples":11}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "samples参数应>=1且<=10") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// ChangeBg — FUNC-0xe74f60（Size [0,10] 无符号单比较）
// ---------------------------------------------------------------------------

func TestW50ImagesChangeBg(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesChangeBg() }
	body := `{"model":"m1","init_image":"i","init_mask":"m","size":5}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-size", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"i","init_mask":"m","size":11}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "size参数应>=0且<=10") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// Images（Text2Img）— FUNC-0xe66200（B1 Range 委托九段；动态三槽预占家族孤例）
// ---------------------------------------------------------------------------

func TestW50Images(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImages() }
	body := `{"model":"m1","style":"cartoon","prompt":"p"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-range-style", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","style":"bad","prompt":"p"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "style参数指定的风格不支持") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-range-samples", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","style":"cartoon","prompt":"p","samples":5}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "samples参数应>=1，<=4") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// OcrTable — FUNC-0xe78840（apply_type {table,chart} 非 nil 才查）
// ---------------------------------------------------------------------------

func TestW50ImagesOcrTable(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesOcrTable() }
	body := `{"model":"m1","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-apply-type", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","apply_type":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数apply_type") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// PanoramaGen — FUNC-0xe6b7a0（prompt≤500+Width[512,4096]+Model 枚举 Action 闸）
// ---------------------------------------------------------------------------

func TestW50ImagesPanoramaGen(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesPanoramaGen() }
	body := `{"model":"m1","prompt":"p","width":1024}`
	t.Run("pass", func(t *testing.T) {
		// model m1 非三 360CV 枚举 → Action 槽清零仍放行（报告「无枚举检」勘误直证：
		// 枚举闸只影响预占 Action，不构成拒收面）——放行断言即覆盖。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-prompt-500", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		long := strings.Repeat("字", 501)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"`+long+`","width":1024}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "prompt参数最多500个字符") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-width", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"p","width":100}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "width参数应>=512，<=4096") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// InPaint — FUNC-0xe70f60（src_s3 {aimember,zhitu}）
// ---------------------------------------------------------------------------

func TestW50ImagesInPaint(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesInPaint() }
	body := `{"model":"m1","init_image":"i","mask_image":"m"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-src-s3", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"i","mask_image":"m","src_s3":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数src_s3") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// SamClickMatting — FUNC-0xe735a0（output_format 双值门+ClickFinish 条件预占——
// 全家族唯一条件预占：false 直落 200 不预占，pid 缺席负断言直证）
// ---------------------------------------------------------------------------

func TestW50ImagesSamClickMatting(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesSamClickMatting() }
	body := `{"model":"m1","imgid":"i","sam_step":"s","init_image":"u","point_coords":[[1,1]],"point_labels":[1],"boxes":[0,0,1,1],"orig_im_size":[800,800]}`
	t.Run("pass-click-finish-false-skips-prereport", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w50NoPid(t)
	})
	t.Run("pass-click-finish-true", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", `{"model":"m1","imgid":"i","sam_step":"s","init_image":"u","point_coords":[[1,1]],"point_labels":[1],"boxes":[0,0,1,1],"orig_im_size":[800,800],"click_finish":true}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-output-format", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","imgid":"i","sam_step":"s","init_image":"u","point_coords":[[1,1]],"point_labels":[1],"boxes":[0,0,1,1],"orig_im_size":[800,800],"output_format":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数output_format") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		// err 落穿 output_format 段（报告成立 ✓）：无 output_format → 门跳过，
		// ClickFinish=false → 跳预占直落 200（pid 缺席）。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w50NoPid(t)
	})
}

// ---------------------------------------------------------------------------
// AdsPicture — FUNC-0xe6f240（Whratio map[int]bool 六键白名单；无 nil 前置门先建、
// nil 检在后异形——nil 过门直证）
// ---------------------------------------------------------------------------

func TestW50ImagesAdsPicture(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesAdsPicture() }
	body := `{"model":"m1","kw":"k","src":"s"}`
	t.Run("pass-whratio-nil", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-whratio", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","kw":"k","src":"s","whratio":999}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "whratio参数值应为0,161,56,100,178,235中的一个") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// BoxTextGen — FUNC-0xe6c680（四检段+Model 枚举 Action 闸；空 Boxes=panicIndex 面保留）
// ---------------------------------------------------------------------------

func TestW50ImagesBoxTextGen(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesBoxTextGen() }
	body := `{"model":"m1","prompt":"p","boxes":[[0,0,1,1]],"phrases":["p"]}`
	t.Run("pass", func(t *testing.T) {
		// Phrases.len==1 == len(Boxes[0])/4==1 命中；model m1 非三枚举 → Action 清零仍放行。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-boxes-inner-len", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"p","boxes":[[0,0,1]],"phrases":["p"]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "boxes参数应为4个坐标值") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-phrases-boxes-mapping", func(t *testing.T) {
		// len(Phrases)==2 != len(Boxes[0])/4==1（报告双误勘误后 asm 直证语义）。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"p","boxes":[[0,0,1,1]],"phrases":["a","b"]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "boxes的4个坐标值应与phrases参数一一对应") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-samples", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"p","boxes":[[0,0,1,1]],"phrases":["p"],"samples":5}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "samples参数应>=1，<=4") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("panic-empty-boxes", func(t *testing.T) {
		// len(Boxes)==0 无前置门 → Boxes[0] 越界 panic（asm 锚定原行为 0x474060
		// panicIndex 直证；报告「对应检语义置信 B」升 A 面）——recover 断言为忠实性证据。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		panicked := func() (msg string) {
			defer func() { msg = fmt.Sprint(recover()) }()
			w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"p","boxes":[],"phrases":[]}`)
			return ""
		}()
		if panicked == "" {
			t.Fatal("empty boxes did not panic (panicIndex original behavior)")
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// Doodle — FUNC-0xe6a780（prompt≤500 先于 Style 白名单+fu 二次≤4 runes）
// ---------------------------------------------------------------------------

func TestW50ImagesDoodle(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesDoodle() }
	body := `{"model":"m1","prompt":"hello","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-prompt-500", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		long := strings.Repeat("字", 501)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"`+long+`","init_image":"u"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "prompt参数最多500个字符") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-style", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"hello","init_image":"u","style":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "style参数指定的风格不支持") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-fu-prompt-4", func(t *testing.T) {
		// fu 命中 → 二次 countrunes >4 拒（0xe6b0cc-0xe6b109 直证）；报告成立 ✓。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","prompt":"hello","init_image":"u","style":"fu"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "prompt参数最多4个字符") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// Color — FUNC-0xe75d80（ColorType{real,colorful}+ApplyType{noface}+S0→C0 上报映射）
// ---------------------------------------------------------------------------

func TestW50ImagesColor(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesColor() }
	body := `{"model":"m1","init_image":"u"}`
	t.Run("pass", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("pass-s0-c0-mapping", func(t *testing.T) {
		// pre.Model=="360CV_S0_V5" → 预占槽映射 C0（仅上报映射，reply.Model 不回写），
		// 放行断言即覆盖映射路径。
		w49Fallback(t, "360CV_S0_V5")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", `{"model":"360CV_S0_V5","init_image":"u"}`)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("s0 pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-color-type", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","color_type":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数color_type") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-apply-type", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","init_image":"u","apply_type":"bad"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数apply_type") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// StyleTransfer — FUNC-0xe675e0（Style 8 键白名单 value-string 无 nil 门+
// default→pre.Model/pre.Action 覆写+Model 枚举闸）
// ---------------------------------------------------------------------------

func TestW50ImagesStyleTransfer(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForImagesStyleTransfer() }
	body := `{"model":"m1","style":"default","init_image":"u"}`
	t.Run("pass-default-style", func(t *testing.T) {
		// Style=="default" → pre.Model 映射 360CV_S0_V5+pre.Action="AI_iti"（仅预占槽覆写），
		// 放行断言即覆盖；model m1 非三枚举 → Action 闸清零仍放行。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-style", func(t *testing.T) {
		// Style 为 value-string 无 nil 门：缺失/非法均入 8 键白名单 miss。
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"m1","style":"bad","init_image":"u"}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "style参数指定的风格不支持") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "m1")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-fallthrough", func(t *testing.T) {
		// err 落穿按值副本装配入口：Style 白名单照查（无 nil 门），合法 body → 200。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("fallthrough pass = %d %s", code, raw)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
}

// ---------------------------------------------------------------------------
// NoFilter — FUNC-0xe60be0（6688B 巨核；content_filter 出现即拒+白名单=RateLimit+
// checkParamRange 复用+token 双检无 is360 门+PreReportUse 配额预占 err 即停 500+
// 规范化回写；GetKeyInfo err=500 止与 images 族落穿形异直证）
// ---------------------------------------------------------------------------

func TestW50NoFilter(t *testing.T) {
	logger := zap.NewNop()
	h := func(m *middleware) gin_core.HandlerFunc { return m.ParamValidateForNoFilter() }
	body := `{"model":"test-model","messages":[{"role":"user","content":"hi"}]}`
	t.Run("pass-rewrite", func(t *testing.T) {
		// cnf 缺省（prompt 1024/total 2048）+ 规范化回写（Marshal(p) 重装 body）。
		w49Fallback(t, "test-model")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, inner := w48RunHold(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusOK || er.Error.Code != "" {
			t.Fatalf("pass = %d %s", code, inner)
		}
		if !strings.Contains(inner, `"model":"test-model"`) || !strings.Contains(inner, `"messages":[`) {
			t.Fatalf("rewritten body not canonical marshal: %s", inner)
		}
		w49Pid(t, "adm_pre_report_use_pid")
	})
	t.Run("reject-content-filter-present", func(t *testing.T) {
		// content_filter 字段出现即拒（无 ==false 比对，checkParam 差异①）——false 亦拒。
		w49Fallback(t, "test-model")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"test-model","messages":[{"role":"user","content":"hi"}],"content_filter":false}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "非法参数content_filter") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-whitelist", func(t *testing.T) {
		w49Fallback(t, "test-model")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"nope","messages":[{"role":"user","content":"hi"}]}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "model参数对应模型未授权") {
			t.Fatalf("reject = %d %s", code, raw)
		}
	})
	t.Run("reject-token-prompt-budget", func(t *testing.T) {
		// prompt_tokens=3000 > cnf 缺省 promptLimit 1024 → 400（双文案路径无 is360 门，
		// checkParam 差异④直证：非 360 模型亦拒）。
		w49Fallback(t, "test-model")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		pre := func(c gin_core.Context) { c.Set("prompt_tokens", 3000) }
		w := w12Chain(t, logger, tc, []gin_core.HandlerFunc{w46Qid, pre, m.InitParam(), h(m)}, "/w12/echo", body, w12Headers())
		er := &w48ErrRes{}
		_ = json.Unmarshal(w.Body.Bytes(), er)
		if w.Code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "messages参数过长，消耗token长度需低于1024") {
			t.Fatalf("prompt budget = %d %s", w.Code, w.Body.String())
		}
	})
	t.Run("reject-token-total-budget", func(t *testing.T) {
		// max_tokens=3000 → totalLimit 2048 < 0+3000 → 400（同一无门直证，第二文案）。
		w49Fallback(t, "test-model")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{"model":"test-model","messages":[{"role":"user","content":"hi"}],"max_tokens":3000}`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "两者消耗token长度和需低于2048") {
			t.Fatalf("total budget = %d %s", code, raw)
		}
	})
	t.Run("bind-fail", func(t *testing.T) {
		w49Fallback(t, "test-model")
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", `{bad`)
		if code != http.StatusBadRequest || er.Error.Code != "1001" || !strings.Contains(er.Error.Message, "请检查参数类型和必传参数") {
			t.Fatalf("bind-fail = %d %s", code, raw)
		}
	})
	t.Run("getkeyinfo-err-500-stop", func(t *testing.T) {
		// err 即停 500（checkParam 同形；与 images 族落穿形异直证）——func1 标准 500 信封。
		w48InvalidFallback(t)
		tc := newTestCache()
		m := New(logger, tc).(*middleware)
		code, er, raw := w48Run(t, m, tc, h(m), "/w12/echo", body)
		if code != http.StatusInternalServerError || er.Error.Code != "10181" || !strings.Contains(er.Error.Message, "服务异常") {
			t.Fatalf("error envelope = %d %s", code, raw)
		}
	})
}
