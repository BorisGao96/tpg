package p10harness

// P10-B5 阶段 4 收口批（ISSUE-P06-058 归属确认：getDomain scene 形参编译期死值 /
// GetModelRoute 键空间与调用点意图映射）。语义锚=openai_model_repo/repo_result.go
// getDomain 头注判 5（asm 0xd33f52-0xd33f6b 仅 spill RAX/RBX/RCX/R8/R9，第 3 参 scene
// RDI/RSI 全程零读取；mapaccess2 键=第 4 参 modelType）与四调用点坐标（GetResult
// 0xd341f9 / GetResultNotStream 0xd377ed / GetEmbeddingResult 0xd3b1f6 /
// GetImagesGenerationsResult 0xd3bd51）。驱动面=缝① 配置注入（admin_api→adm 桩路由表，
// GetModelRoute 生产链真跑）——路由表数据即「键空间」的可注入自由面：实测键空间=上游
// 响应 Data 顶层键（配置驱动开放集），四调用点消费对象恒为 modelType 形参，scene 静态
// 串零作用。全程零真实外呼：路由表值全部指向本 harness 环回桩；modelTransport 面
// （GetResult/GetResultNotStream/GetImagesGenerationsResult）护栏不可见（B1 头注披露），
// unshare 命名空间兜底。
//
// 桩隔离纪律：GetModelRoute 本地双缓存按 aisg-api-key 键（ModelRouteFallback sync.Map）
// 且兜底重解析无条件覆写——每个场景独立 aisg-api-key（p10-aisg-b5-*），杜绝跨场景回灌。

import (
	"encoding/json"
	"net/http"
	"strings"
	"testing"

	"app/pkg/r3labs/sse"

	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/openai_model_repo"
)

// TestP10B5_I058_SceneKeysInertMiss — 分叉定性主证：路由表**恰好注入两个调用点意图键**
// （"openai_model"/"so_model"，各含 prod 值→环回桩），四调用点以 ∉ 键空间的 modelType
// 调用——若 scene 静态串是实际路由键则全部命中；实测四调用点全部落路由缺失/必败错误面，
// 且 adm getModelRoute 逐调用真跑（5 次）而桩零命中：scene 意图键零消费。
//   - GetResult（0xd340c0）miss→10132「未找到业务模型路由配置」（0xd349d7）
//   - GetResultNotStream（0xd376c0）miss→10132（0xd384ec）
//   - GetEmbeddingResult（0xd3aea0）miss→10208「openai embeddings api err」（getDomain
//     空串→相对路径 /v1/embeddings→beego Bytes 必败）
//   - GetImagesGenerationsResult（0xd3bba0）miss→10702「get openai images generations
//     error:」（同上相对路径形态）
//   - responsibility 分支：GetResultNotStream 以 "360gpt-turbo-32k-responsibility" 调用
//     （prefix 选中 "so_model"——即便场景串**本身就是表内键**，路由仍按 modelType 键 miss）。
func TestP10B5_I058_SceneKeysInertMiss(t *testing.T) {
	emb := newStub("b5-miss-emb", route{"POST /v1/embeddings", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, map[string]any{"data": []any{}, "object": "list"})
	}})
	defer emb.Close()
	img := newStub("b5-miss-img", route{"POST /v1/images/generations", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, map[string]any{"p10": "miss-should-never-arrive"})
	}})
	defer img.Close()
	adm := NewAdmStub()
	defer adm.Close()
	// 两个意图键在场且值均为活环回桩——scene 若被消费即命中。
	adm.SetRouteData(map[string]map[string]string{
		"openai_model": {"prod": emb.URL},
		"so_model":     {"prod": emb.URL},
	})
	restoreCnf, err := InjectExtConfig(map[string]any{
		"admin_api": adm.URL,
		"openai_resource": map[string]any{
			"p10-m-miss-emb": []any{map[string]any{
				"channel": "oneapi", "organization_id": "org-p10-miss-emb",
				"api_key": []any{"k0-p10-miss-emb", "k1-p10-miss-emb"},
			}},
			"p10-m-miss-img": []any{map[string]any{
				"channel": "oneapi", "organization_id": "org-p10-miss-img",
				"api_key": []any{"k0-p10-miss-img", "k1-p10-miss-img"},
			}},
		},
	})
	if err != nil {
		t.Fatalf("inject config: %v", err)
	}
	defer restoreCnf()

	repo := openai_model_repo.New(nil, adm_manage_api_repo.New(nil))

	errS, codeS := repo.GetResult(NewCtx().With("aisg-api-key", "p10-aisg-b5-miss-st"),
		"p10-m-miss-stream", json.RawMessage(`{"model":"p10-m-miss-stream"}`),
		make(chan struct{}, 2), make(chan *sse.Event, 8))
	if errS == nil || codeS != 10132 {
		t.Fatalf("GetResult err=%v code=%d, want 10132（scene 意图键在场仍 miss）", errS, codeS)
	}
	if !strings.Contains(errS.Error(), "未找到业务模型路由配置") {
		t.Fatalf("GetResult wrap = %q, want the 33B route-missing text", errS.Error())
	}

	_, errN, codeN := repo.GetResultNotStream(NewCtx().With("aisg-api-key", "p10-aisg-b5-miss-ns"),
		"p10-m-miss-notstream", json.RawMessage(`{"model":"p10-m-miss-notstream"}`))
	if errN == nil || codeN != 10132 {
		t.Fatalf("GetResultNotStream err=%v code=%d, want 10132", errN, codeN)
	}

	// responsibility 分支：prefix 选中 "so_model"（表内键）而路由仍 miss——scene 串被选中
	// 但从不被消费的直接证据。
	_, errR, codeR := repo.GetResultNotStream(NewCtx().With("aisg-api-key", "p10-aisg-b5-miss-resp"),
		"360gpt-turbo-32k-responsibility", json.RawMessage(`{"model":"360gpt-turbo-32k-responsibility"}`))
	if errR == nil || codeR != 10132 {
		t.Fatalf("responsibility GetResultNotStream err=%v code=%d, want 10132（so_model 键在场仍按 modelType miss）", errR, codeR)
	}

	_, errE, codeE := repo.GetEmbeddingResult(NewCtx().With("aisg-api-key", "p10-aisg-b5-miss-emb"),
		"p10-m-miss-emb", []any{"p10 synthetic input"})
	if errE == nil || codeE != 10208 {
		t.Fatalf("GetEmbeddingResult err=%v code=%d, want 10208（getDomain 空→相对路径必败）", errE, codeE)
	}
	if !strings.Contains(errE.Error(), "openai embeddings api err") {
		t.Fatalf("embeddings wrap = %q, want the 25B asm wrap text", errE.Error())
	}

	_, errI, codeI := repo.GetImagesGenerationsResult(NewCtx().With("aisg-api-key", "p10-aisg-b5-miss-img"),
		"p10-m-miss-img", json.RawMessage(`{"model":"p10-m-miss-img"}`))
	if errI == nil || codeI != 10702 {
		t.Fatalf("GetImagesGenerationsResult err=%v code=%d, want 10702", errI, codeI)
	}
	if !strings.Contains(errI.Error(), "get openai images generations error:") {
		t.Fatalf("images wrap = %q, want the 36B asm wrap text", errI.Error())
	}

	if n := adm.Count("GET /llmsec/model/getModelRoute"); n != 5 {
		t.Fatalf("adm getModelRoute hits = %d, want 5（四调用点+responsibility 逐调用生产链真跑）", n)
	}
	if n := emb.Count("POST /v1/embeddings"); n != 0 {
		t.Fatalf("embeddings stub hits = %d, want 0（miss 面零出站）", n)
	}
	if n := img.Count("POST /v1/images/generations"); n != 0 {
		t.Fatalf("images stub hits = %d, want 0（miss 面零出站）", n)
	}
}

// TestP10B5_I058_ModelTypeKeyHit — 键空间命中面：路由表键=modelType 形参值时调用点命中
// （scene 串在场与否无影响）；内层键双面=val[api-key] 命中优先、否则 val[env.Active()]
// （QIHOO_IDC=prod→"prod"）兜底、双缺则路由缺失。
func TestP10B5_I058_ModelTypeKeyHit(t *testing.T) {
	emb := newStub("b5-hit-emb", route{"POST /v1/embeddings", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, map[string]any{
			"data":   []any{map[string]any{"embedding": []any{0.25, 0.5}, "index": 0, "object": "p10-embed"}},
			"model":  "p10-synthetic-emb-model",
			"object": "list",
			"usage":  map[string]any{"prompt_tokens": 1, "total_tokens": 2},
		})
	}})
	defer emb.Close()
	img := newStub("b5-hit-img", route{"POST /v1/images/generations", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, map[string]any{"p10": "hit-img-passthrough-marker"})
	}})
	defer img.Close()
	adm := NewAdmStub()
	defer adm.Close()
	restoreCnf, err := InjectExtConfig(map[string]any{
		"admin_api": adm.URL,
		"openai_resource": map[string]any{
			"p10-m-hit-emb-a": []any{map[string]any{
				"channel": "oneapi", "organization_id": "org-emb-a",
				"api_key": []any{"k0-emb-a", "k1-emb-a"},
			}},
			"p10-m-hit-emb-b": []any{map[string]any{
				"channel": "oneapi", "organization_id": "org-emb-b",
				"api_key": []any{"k0-emb-b", "k1-emb-b"},
			}},
			"p10-m-hit-emb-c": []any{map[string]any{
				"channel": "oneapi", "organization_id": "org-emb-c",
				"api_key": []any{"k0-emb-c", "k1-emb-c"},
			}},
			"p10-m-hit-img": []any{map[string]any{
				"channel": "oneapi", "organization_id": "org-hit-img",
				"api_key": []any{"k0-hit-img", "k1-hit-img"},
			}},
		},
	})
	if err != nil {
		t.Fatalf("inject config: %v", err)
	}
	defer restoreCnf()

	repo := openai_model_repo.New(nil, adm_manage_api_repo.New(nil))

	// (a) env 兜底命中：内层仅 "prod" 键（=env.Active()），ctx 无 api-key。
	adm.SetRouteData(map[string]map[string]string{"p10-m-hit-emb-a": {"prod": emb.URL}})
	respA, errA, codeA := repo.GetEmbeddingResult(NewCtx().With("aisg-api-key", "p10-aisg-b5-hit-a"),
		"p10-m-hit-emb-a", []any{"p10 synthetic input"})
	if errA != nil || codeA != 0 {
		t.Fatalf("emb env-fallback hit err=%v code=%d（val[prod] 兜底命中）", errA, codeA)
	}
	if respA.Model != "p10-synthetic-emb-model" || len(respA.Data) != 1 || respA.Data[0].Embedding[0] != 0.25 {
		t.Fatalf("emb env-fallback resp = %+v（合成嵌入解析面）", respA)
	}
	if n := emb.Count("POST /v1/embeddings"); n != 1 {
		t.Fatalf("emb stub hits after (a) = %d, want 1", n)
	}

	// (b) api-key 命中：内层仅 api-key 键（"prod" 缺席）——api-key 键优先消费且单独可命中。
	adm.SetRouteData(map[string]map[string]string{"p10-m-hit-emb-b": {"key-p10-emb": emb.URL}})
	respB, errB, codeB := repo.GetEmbeddingResult(NewCtx().With("aisg-api-key", "p10-aisg-b5-hit-b").
		With("api-key", "key-p10-emb"), "p10-m-hit-emb-b", []any{"p10 synthetic input"})
	if errB != nil || codeB != 0 {
		t.Fatalf("emb api-key hit err=%v code=%d（val[api-key] 首选命中）", errB, codeB)
	}
	if respB.Model != "p10-synthetic-emb-model" {
		t.Fatalf("emb api-key resp = %+v", respB)
	}
	if n := emb.Count("POST /v1/embeddings"); n != 2 {
		t.Fatalf("emb stub hits after (b) = %d, want 2", n)
	}
	authB := emb.Requests("POST /v1/embeddings")[1].Header.Get("Authorization")
	keyB := strings.TrimPrefix(authB, "Bearer ")
	if keyB != "k0-emb-b" && keyB != "k1-emb-b" {
		t.Fatalf("emb (b) Authorization = %q, want one of the two injected channel keys"+
			"（出站凭据源=getFreeEndpoint/OpenaiResource，与内层路由键 api-key 分属两维——"+
			"路由命中本身即 val[api-key] 消费的证据）", authB)
	}

	// (c) 双缺 miss：内层仅未消费的 api-key 键且 ctx 无 api-key→env "prod" 亦缺→路由缺失
	// （内层键选择面反证：键=api-key/env 两维，与外层 modelType/scene 无关）。
	adm.SetRouteData(map[string]map[string]string{"p10-m-hit-emb-c": {"key-p10-emb-c": emb.URL}})
	_, errC, codeC := repo.GetEmbeddingResult(NewCtx().With("aisg-api-key", "p10-aisg-b5-hit-c"),
		"p10-m-hit-emb-c", []any{"p10 synthetic input"})
	if errC == nil || codeC != 10208 {
		t.Fatalf("emb inner-miss err=%v code=%d, want 10208（内层双缺→空串路由缺失）", errC, codeC)
	}
	if n := emb.Count("POST /v1/embeddings"); n != 2 {
		t.Fatalf("emb stub hits after (c) = %d, want 2（miss 零出站）", n)
	}

	// (d) images 命中：键=modelType，值→环回桩（modelTransport 面，护栏不可见+unshare 兜底）。
	adm.SetRouteData(map[string]map[string]string{"p10-m-hit-img": {"prod": img.URL}})
	rawD, errD, codeD := repo.GetImagesGenerationsResult(NewCtx().With("aisg-api-key", "p10-aisg-b5-hit-d"),
		"p10-m-hit-img", json.RawMessage(`{"model":"p10-m-hit-img","prompt":"p10 synthetic"}`))
	if errD != nil || codeD != 0 {
		t.Fatalf("images hit err=%v code=%d", errD, codeD)
	}
	if !strings.Contains(string(rawD), "hit-img-passthrough-marker") {
		t.Fatalf("images resp = %s, want the stub-written passthrough marker", string(rawD))
	}
	if n := img.Count("POST /v1/images/generations"); n != 1 {
		t.Fatalf("images stub hits = %d, want 1", n)
	}
	body := img.Requests("POST /v1/images/generations")[0].Body
	if !strings.Contains(body, `"p10 synthetic"`) {
		t.Fatalf("images req body = %s, want the caller modelParam passthrough", body)
	}
}

// TestP10B5_I058_StreamHit — GetResult（0xd340c0，调用点 #1）modelType 键命中面：
// SSE 客户端按路由表值直连环回桩（modelTransport 面），流式事件回灌 replyChan、
// [DONE]/message 触发 replySig（once）、终态 end 事件无条件发送、出站头=生产四头装配。
func TestP10B5_I058_StreamHit(t *testing.T) {
	sseStub := newStub("b5-hit-sse", route{"POST /", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "text/event-stream")
		w.Write([]byte("data: {\"id\":\"chatcmpl-p10-st\",\"choices\":[{\"index\":0,\"delta\":{\"content\":\"p10-synthetic-stream-chunk\"},\"finish_reason\":\"\"}]}\n\n"))
		w.Write([]byte("data: [DONE]\n\n"))
	}})
	defer sseStub.Close()
	adm := NewAdmStub()
	defer adm.Close()
	adm.SetRouteData(map[string]map[string]string{"p10-m-hit-st": {"prod": sseStub.URL}})
	restoreCnf, err := InjectExtConfig(map[string]any{"admin_api": adm.URL})
	if err != nil {
		t.Fatalf("inject config: %v", err)
	}
	defer restoreCnf()

	repo := openai_model_repo.New(nil, adm_manage_api_repo.New(nil))
	sig := make(chan struct{}, 2)
	ch := make(chan *sse.Event, 8)
	ctx := NewCtx().With("aisg-api-key", "p10-aisg-b5-hit-st").
		With("api-key", "key-p10-st").With("request_id", "p10-st-req-1")
	errS, codeS := repo.GetResult(ctx,
		"p10-m-hit-st", json.RawMessage(`{"model":"p10-m-hit-st","messages":[]}`), sig, ch)
	if errS != nil || codeS != 0 {
		t.Fatalf("GetResult hit err=%v code=%d（modelType 键命中→SSE 全链）", errS, codeS)
	}
	if n := sseStub.Count("POST /"); n != 1 {
		t.Fatalf("sse stub hits = %d, want 1", n)
	}
	dst, ok := ctx.Get("dst_url")
	if !ok || dst != sseStub.URL {
		t.Fatalf("dst_url = %v ok=%v, want the resolved route value（c.Set 生产链）", dst, ok)
	}
	var gotChunk, gotEnd bool
	for i := 0; i < 8; i++ {
		select {
		case ev := <-ch:
			if string(ev.Event) == "message" && strings.Contains(string(ev.Data), "p10-synthetic-stream-chunk") {
				gotChunk = true
			}
			if string(ev.Event) == "end" {
				gotEnd = true
			}
		default:
		}
	}
	if !gotChunk || !gotEnd {
		t.Fatalf("stream events chunk=%v end=%v（message 回灌+终态 end 无条件发送）", gotChunk, gotEnd)
	}
	select {
	case <-sig:
	default:
		t.Fatal("replySig empty（[DONE]/message once 信号面）")
	}
	reqs := sseStub.Requests("POST /")
	if reqs[0].Header.Get("Authorization") != "Bearer key-p10-st" {
		t.Fatalf("sse Authorization = %q, want Bearer key-p10-st（生产四头装配）", reqs[0].Header.Get("Authorization"))
	}
	if reqs[0].Header.Get("u-request-id") != "p10-st-req-1" {
		t.Fatalf("sse u-request-id = %q", reqs[0].Header.Get("u-request-id"))
	}
}
