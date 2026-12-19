package p10harness

import (
	"bytes"
	"encoding/json"
	"fmt"
	"io"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
)

// Stub — 桩替身基座：httptest 环回服务（127.0.0.1 随机端口）+ 全量请求日志
// （「请求确实到达桩」的断言面）。全部响应为合成数据（§12），形态按真实上游
// 公开/推测形态，不含真实凭据。
type Stub struct {
	Name string
	URL  string

	srv    *httptest.Server
	mu     sync.Mutex
	logs   []Req
	routes []route
}

type Req struct {
	Method string
	Path   string
	Query  string
	Header http.Header
	Body   string
	// RespBody — 本请求桩实际写出的响应体（B4：json.RawMessage 整体透传断言面=
	// 「被驱函数返回了桩写出的字节」）。
	RespBody string
}

type route struct {
	match string
	h     http.HandlerFunc
}

func newStub(name string, routes ...route) *Stub {
	s := &Stub{Name: name, routes: routes}
	// 直连 HandlerFunc（不经 ServeMux：其路径清洗会把双斜杠字面量端点 301 重定向，
	// B3 vector V9.5/V9.6 URL 常量原样 //v1/... 需要原始路径形态）；路由分派在
	// s.serve 内自持（前缀匹配+NotFound 兜底），行为与旧 mux 包装面一致。
	s.srv = httptest.NewServer(http.HandlerFunc(s.serve))
	s.URL = s.srv.URL
	return s
}

func (s *Stub) serve(w http.ResponseWriter, r *http.Request) {
	body, _ := io.ReadAll(r.Body)
	// B5：日志读取耗尽后复位 r.Body——B5 uni 根路由 handler 以 r.ParseForm 解析
	// 表单回显 content（既有 handler 均不读 Body，复位对其零影响）。
	r.Body = io.NopCloser(bytes.NewReader(body))
	rw := &recWriter{ResponseWriter: w}
	key := r.Method + " " + r.URL.Path
	matched := false
	for _, rt := range s.routes {
		if strings.HasPrefix(key, rt.match) {
			rt.h(rw, r)
			matched = true
			break
		}
	}
	if !matched {
		http.NotFound(rw, r)
	}
	s.mu.Lock()
	s.logs = append(s.logs, Req{
		Method:   r.Method,
		Path:     r.URL.Path,
		Query:    r.URL.RawQuery,
		Header:   r.Header.Clone(),
		Body:     string(body),
		RespBody: rw.buf.String(),
	})
	s.mu.Unlock()
}

// recWriter — 响应捕获包装（透传 Header/WriteHeader，Write 旁路记录）。
type recWriter struct {
	http.ResponseWriter
	buf bytes.Buffer
}

func (w *recWriter) Write(b []byte) (int, error) {
	w.buf.Write(b)
	return w.ResponseWriter.Write(b)
}

// Count — "METHOD /path" 前缀命中计数（缝可达断言面）。
func (s *Stub) Count(prefix string) int {
	s.mu.Lock()
	defer s.mu.Unlock()
	n := 0
	for _, r := range s.logs {
		if strings.HasPrefix(r.Method+" "+r.Path, prefix) {
			n++
		}
	}
	return n
}

func (s *Stub) Requests(prefix string) []Req {
	s.mu.Lock()
	defer s.mu.Unlock()
	var out []Req
	for _, r := range s.logs {
		if strings.HasPrefix(r.Method+" "+r.Path, prefix) {
			out = append(out, r)
		}
	}
	return out
}

func (s *Stub) Close() { s.srv.Close() }

func writeJSON(w http.ResponseWriter, v any) {
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(v)
}

// moonshotFileObject — moonshot files API 合成对象形态。
func moonshotFileObject() map[string]any {
	return map[string]any{
		"id":         "file-p10-synthetic-0001",
		"object":     "file",
		"bytes":      64,
		"created_at": 1766100000,
		"filename":   "p10-synthetic.txt",
		"purpose":    "file-extract",
	}
}

// MoonshotStub — A 类：api.moonshot.cn /v1/files 及派生路径（公开 API 形态合成）。
// 经 Guard 重映射到达；禁止真连 api.moonshot.cn（D2 轮换未完成前尤其）。
func MoonshotStub() *Stub {
	return newStub("moonshot",
		route{"GET /v1/files/p10-synthetic-0001/content", func(w http.ResponseWriter, r *http.Request) {
			w.Write([]byte("p10 synthetic file content\n"))
		}},
		route{"DELETE /v1/files/", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{"id": "file-p10-synthetic-0001", "deleted": true, "object": "file"})
		}},
		route{"GET /v1/files/", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, moonshotFileObject())
		}},
		route{"POST /v1/files", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, moonshotFileObject())
		}},
		route{"GET /v1/files", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{"object": "list", "data": []any{moonshotFileObject()}})
		}},
	)
}

// AdmStub — B 类（配置驱动端点）：adm_manage AdminApi + /llmsec/model/*。
// 路由表数据可注入（供 openai GetResultNotStream 生产路由链消费）。
type AdmStub struct {
	*Stub
	mu   sync.Mutex
	data map[string]map[string]string
}

func (a *AdmStub) SetRouteData(d map[string]map[string]string) {
	a.mu.Lock()
	a.data = d
	a.mu.Unlock()
}

func NewAdmStub() *AdmStub {
	a := &AdmStub{data: map[string]map[string]string{}}
	a.Stub = newStub("adm",
		route{"GET /llmsec/model/getModelRoute", func(w http.ResponseWriter, r *http.Request) {
			a.mu.Lock()
			d := a.data
			a.mu.Unlock()
			writeJSON(w, map[string]any{"statusCode": 0, "messages": []any{}, "data": d})
		}},
		route{"GET /llmsec/model/getModelKeyInfo", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{"statusCode": 0, "messages": []any{},
				"data": map[string]any{"key": "p10-synthetic-keyinfo"}})
		}},
		route{"GET /llmsec/model/getModelConfig", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{"statusCode": 0, "messages": []any{}, "data": map[string]any{}})
		}},
		route{"POST /manage_api/pre_report_use", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{"errno": 0, "message": "ok", "data": map[string]any{}})
		}},
		route{"POST /manage_api/report_use", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{"errno": 0, "message": "ok", "data": map[string]any{}})
		}},
	)
	return a
}

// OpenaiCompatStub — openai 路由表目标端替身（chat.completion 合成形态；
// GetResultNotStream 经 modelTransport 直连本桩 127.0.0.1）。
func OpenaiCompatStub() *Stub {
	return newStub("openai-route-target",
		route{"POST /", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{
				"choices": []any{map[string]any{
					"message":       map[string]any{"role": "assistant", "content": "p10-synthetic-reply"},
					"finish_reason": "stop",
					"index":         0,
					"logprobs":      nil,
				}},
				"created": 1766100000,
				"id":      "chatcmpl-p10-synthetic",
				"model":   "p10-synthetic-model",
				"object":  "chat.completion",
				"usage": map[string]any{
					"completion_tokens": 3, "prompt_tokens": 5, "total_tokens": 8,
					"prompt_cache_hit_tokens": 0, "prompt_cache_miss_tokens": 5,
				},
			})
		}},
	)
}

// DatasetsStub — B 类：moderation.rag.qihoo.net（datasets scene=moderation/
// intent_rag_moderation）/v1/datasets/search。
func DatasetsStub() *Stub {
	return newStub("datasets-moderation",
		route{"POST /v1/datasets/search", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{
				"records": []any{map[string]any{
					"segment": map[string]any{
						"content": "p10 synthetic dataset content",
						"answer":  "",
					},
					"score":       0.9,
					"action_type": "",
				}},
			})
		}},
		route{"POST /v1/datasets/", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{
				"segments": []any{map[string]any{
					"content":    "p10 synthetic segment",
					"answer":     "",
					"segment_id": "p10-synthetic-seg",
				}},
			})
		}},
	)
}

// SensitiveUniStub — B 类（配置驱动端点）：sensitive_word 内网分支
// getUniSensitiveDomain 场景端点（dependency_adr_idc 注入）+ /v1/moderations/text。
// suggest 可注入（"pass"=未命中 / 其余大写≠PASS=命中）。B5 扩面：根路由 "POST /"
// 承载私有化 UniSensitive/UniSensitiveImage 直连形态（is_private 下 uniSensPath 拼空串，
// addr=配置域名根路径；Check 族不受影响——其 addr 恒带 /v1/moderations/text 全路径），
// 回显表单 content 为 input（DATAMASK 聚合键=result.Input 生产链）、input_datamask 可注入
// （聚合值=result.Result.InputDatamask）。根路由置于路由表末位：前缀匹配下 "/v1/..." 路由
// 先命中，语义不变。
type SensitiveUniStub struct {
	*Stub
	mu       sync.Mutex
	suggest  string
	datamask string
}

func (u *SensitiveUniStub) SetSuggest(s string) {
	u.mu.Lock()
	u.suggest = s
	u.mu.Unlock()
}

func (u *SensitiveUniStub) SetInputDatamask(s string) {
	u.mu.Lock()
	u.datamask = s
	u.mu.Unlock()
}

func NewSensitiveUniStub() *SensitiveUniStub {
	u := &SensitiveUniStub{suggest: "pass", datamask: ""}
	u.Stub = newStub("sensitive-uni",
		route{"POST /v1/moderations/text", func(w http.ResponseWriter, r *http.Request) {
			u.mu.Lock()
			sg := u.suggest
			u.mu.Unlock()
			writeJSON(w, map[string]any{
				"errno": 0, "errmsg": "", "model": "p10-synthetic-model",
				"request_id": "", "input": "",
				"result": map[string]any{
					"safetyReply": "", "safetyModelReply": "", "suggest": sg,
					"top_level": 0, "labels": []any{}, "hit_words": []any{},
					"input_datamask": "", "evidences": nil,
				},
			})
		}},
		route{"POST /v1/private/intervention/answer", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{
				"errno": 0, "errmsg": "", "input": "",
				"result": map[string]any{"answer": "p10-synthetic-answer"},
			})
		}},
		route{"POST /", func(w http.ResponseWriter, r *http.Request) {
			u.mu.Lock()
			sg := u.suggest
			dm := u.datamask
			u.mu.Unlock()
			_ = r.ParseForm()
			writeJSON(w, map[string]any{
				"errno": 0, "errmsg": "", "model": "p10-synthetic-model",
				"request_id": "", "input": r.FormValue("content"),
				"result": map[string]any{
					"safetyReply": "", "safetyModelReply": "", "suggest": sg,
					"top_level": 0, "labels": []any{}, "hit_words": []any{},
					"input_datamask": dm, "evidences": nil,
				},
			})
		}},
	)
	return u
}

// SensitiveSOStub — B 类：sensitive_word 外部 SO 流程 getSoSensitiveDomain 四内网 IP
// 语义端点 /mod_sensitiveword/Match/。action 可注入（0/1/100 分派面）。
type SensitiveSOStub struct {
	*Stub
	mu     sync.Mutex
	action int
}

func (s *SensitiveSOStub) SetAction(a int) {
	s.mu.Lock()
	s.action = a
	s.mu.Unlock()
}

func NewSensitiveSOStub() *SensitiveSOStub {
	s := &SensitiveSOStub{action: 1}
	s.Stub = newStub("sensitive-so",
		route{"POST /mod_sensitiveword/Match/", func(w http.ResponseWriter, r *http.Request) {
			s.mu.Lock()
			a := s.action
			s.mu.Unlock()
			writeJSON(w, []any{map[string]any{
				"query": "", "action": a, "hit_word": "p10-synthetic-hit",
				"ai_black_status": 0, "so_black_list": nil,
			}})
		}},
	)
	return s
}

// RobotStub — B 类：robot.so.qihoo.net /360home/send_to_group/。
func RobotStub() *Stub {
	return newStub("robot",
		route{"POST /360home/send_to_group/", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{"errno": 0, "message": "ok"})
		}},
	)
}

// VectorStub — B 类：beta.llm.qihoo.net 三常量端点（beego 缺省传输面）。
// 双斜杠路径（V9.5/V9.6 URL 字面量原样 //v1/...）与单斜杠（V9.8）各一路由。
func VectorStub() *Stub {
	return newStub("vector-beta",
		route{"POST //v1/", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{
				"result": []any{map[string]any{
					"content": "p10 synthetic vector content", "score": 0.9,
					"title": "p10-synthetic", "url": "",
					"meta_data": map[string]any{}, "action": nil, "evidence": nil,
				}},
			})
		}},
		route{"POST /v1/", func(w http.ResponseWriter, r *http.Request) {
			writeJSON(w, map[string]any{
				"result": []any{map[string]any{
					"content": "p10 synthetic vector content", "score": 0.9,
					"title": "p10-synthetic", "url": "",
					"meta_data": map[string]any{}, "action": nil, "evidence": nil,
				}},
			})
		}},
	)
}

// AiCloudStub — B 类：ai.zyun.360.cn /v1/verify/image（GetAiCloudImageResult，
// beego 缺省传输面）。suggest_summary/errcode 可注入（PASS/REVIEW=未命中；
// errcode≠0 走 Wrap(nil)=nil 面即勘误 g）。
type AiCloudStub struct {
	*Stub
	mu      sync.Mutex
	summary string
	errcode int
}

func (a *AiCloudStub) SetSuggestSummary(s string) {
	a.mu.Lock()
	a.summary = s
	a.mu.Unlock()
}

func (a *AiCloudStub) SetErrcode(n int) {
	a.mu.Lock()
	a.errcode = n
	a.mu.Unlock()
}

func NewAiCloudStub() *AiCloudStub {
	a := &AiCloudStub{summary: "PASS"}
	a.Stub = newStub("aicloud",
		route{"POST /v1/verify/image", func(w http.ResponseWriter, r *http.Request) {
			a.mu.Lock()
			s := a.summary
			e := a.errcode
			a.mu.Unlock()
			writeJSON(w, map[string]any{
				"errcode": e, "errmsg": "",
				"data": map[string]any{
					"taskid": "p10-synthetic-task", "request_time": 0, "cost": 0.0,
					"body": map[string]any{
						"sid": "p10-synthetic", "image_id": "p10-synthetic", "image": "",
						"suggest_summary":             s,
						"suggest_summary_desc":        "",
						"suggest_business_model":      "",
						"suggest_business_model_desc": "",
						"items":                       []any{}, "matched_item": "",
					},
				},
			})
		}},
	)
	return a
}

// HeaderOnce — 桩侧请求头断言辅助：取该前缀首个请求的指定头值。
func HeaderOnce(s *Stub, prefix, name string) (string, error) {
	rs := s.Requests(prefix)
	if len(rs) == 0 {
		return "", fmt.Errorf("stub %s: no request matched %q", s.Name, prefix)
	}
	return rs[0].Header.Get(name), nil
}
