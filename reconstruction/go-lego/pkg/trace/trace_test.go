package trace

import (
	"encoding/json"
	"regexp"
	"sync"
	"testing"
	"time"
)

// New 正向两路（0xa5cb60）：空串 → crypto/rand 10B 手写 hex 循环 →
// 20 位小写十六进制；非空 → 透传。
var idRe = regexp.MustCompile(`^[0-9a-f]{20}$`)

func TestNewGeneratedIDShape(t *testing.T) {
	a := New("")
	if !idRe.MatchString(a.ID()) {
		t.Fatalf("generated ID = %q, want 20 lowercase hex chars", a.ID())
	}
}

func TestNewPassthrough(t *testing.T) {
	if got := New("my-trace-id").ID(); got != "my-trace-id" {
		t.Fatalf("New passthrough = %q", got)
	}
}

// ID/WithRequest/WithResponse（0xa5ccc0/0xa5cce0/0xa5cd40）：字段面 + 回链。
func TestIDAndWithFamily(t *testing.T) {
	tr := New("")
	req := &Request{TTL: "1", Method: "GET", DecodedURL: "/x", Header: map[string]string{"a": "b"}}
	resp := &Response{HttpCode: 200}
	if r := tr.WithRequest(req); r != tr {
		t.Fatal("WithRequest must return receiver")
	}
	if r := tr.WithResponse(resp); r != tr {
		t.Fatal("WithResponse must return receiver")
	}
	if tr.Request != req || tr.Response != resp {
		t.Fatal("With family must store fields")
	}
	if tr.ID() != tr.Identifier || !idRe.MatchString(tr.Identifier) {
		t.Fatal("ID face wrong")
	}
}

// Append 族真实调用语义表：nil 入参先于锁早退——持锁状态下调用 nil 追加
// 必须立即返回（若实现先 Lock 即死锁，2s 超时判负）——0xa5cda0 形态
// （test rbx / je 早退在 lock cmpxchg 之前）的行为面钉扎。
func TestAppendNilBeforeLock(t *testing.T) {
	cases := []struct {
		name string
		call func(*Trace) *Trace
	}{
		{"AppendDialog", func(t *Trace) *Trace { return t.AppendDialog(nil) }},
		{"AppendDebug", func(t *Trace) *Trace { return t.AppendDebug(nil) }},
		{"AppendSQL", func(t *Trace) *Trace { return t.AppendSQL(nil) }},
		{"AppendRedis", func(t *Trace) *Trace { return t.AppendRedis(nil) }},
		{"AppendGRPC", func(t *Trace) *Trace { return t.AppendGRPC(nil) }},
	}
	for _, c := range cases {
		tr := New("")
		tr.mux.Lock()
		done := make(chan *Trace, 1)
		go func() { done <- c.call(tr) }()
		select {
		case r := <-done:
			if r != tr {
				t.Fatalf("%s(nil) must return receiver", c.name)
			}
		case <-time.After(2 * time.Second):
			t.Fatalf("%s(nil) blocked on lock: nil-guard must precede Lock", c.name)
		}
		tr.mux.Unlock()
		if len(tr.ThirdPartyRequests)+len(tr.Debugs)+len(tr.SQLs)+len(tr.Redis)+len(tr.GRPCs) != 0 {
			t.Fatalf("%s(nil) must not append", c.name)
		}
	}
}

// Append 族正向 + 回链：逐族追加、返回接收者、落对应切片。
func TestAppendFamily(t *testing.T) {
	tr := New("")
	dialog := &Dialog{Request: &Request{DecodedURL: "/third"}}
	if r := tr.AppendDialog(dialog); r != tr {
		t.Fatal("AppendDialog must return receiver")
	}
	tr.AppendDebug(&Debug{Key: "k", Value: 1, CostSeconds: 0.5})
	tr.AppendSQL(&SQL{Timestamp: "ts", SQL: "SELECT 1", Rows: 3})
	tr.AppendRedis(&Redis{Timestamp: "ts", Handle: "del", Key: "k1"})
	tr.AppendGRPC(&Grpc{Timestamp: "ts", Addr: "a", Method: "m"})
	if len(tr.ThirdPartyRequests) != 1 || tr.ThirdPartyRequests[0] != dialog {
		t.Fatal("ThirdPartyRequests append wrong")
	}
	if len(tr.Debugs) != 1 || tr.Debugs[0].Key != "k" {
		t.Fatal("Debugs append wrong")
	}
	if len(tr.SQLs) != 1 || tr.SQLs[0].Rows != 3 {
		t.Fatal("SQLs append wrong")
	}
	if len(tr.Redis) != 1 || tr.Redis[0].Handle != "del" {
		t.Fatal("Redis append wrong")
	}
	if len(tr.GRPCs) != 1 || tr.GRPCs[0].Addr != "a" {
		t.Fatal("GRPCs append wrong")
	}
}

// Append 族并发面：8 goroutine × 各族追加，-race 验证 mux.Lock/defer Unlock
// 形态；终态计数钉扎。
func TestAppendConcurrentRace(t *testing.T) {
	tr := New("")
	var wg sync.WaitGroup
	const per = 50
	for g := 0; g < 8; g++ {
		wg.Add(1)
		go func(g int) {
			defer wg.Done()
			_ = g
			for i := 0; i < per; i++ {
				tr.AppendDialog(&Dialog{})
				tr.AppendDebug(&Debug{})
				tr.AppendSQL(&SQL{})
				tr.AppendRedis(&Redis{})
				tr.AppendGRPC(&Grpc{})
			}
		}(g)
	}
	wg.Wait()
	total := 8 * per
	if len(tr.ThirdPartyRequests) != total || len(tr.Debugs) != total ||
		len(tr.SQLs) != total || len(tr.Redis) != total || len(tr.GRPCs) != total {
		t.Fatalf("counts = %d/%d/%d/%d/%d, want %d each",
			len(tr.ThirdPartyRequests), len(tr.Debugs), len(tr.SQLs),
			len(tr.Redis), len(tr.GRPCs), total)
	}
}

// GENERATED type:.eq 再生锚：Request/Response/Debug/SQL/Redis 值相等 + map
// 键往返（真实触发 eq 的运行路径；接口字段取可比较动态值）。
func TestEqTraceTypes(t *testing.T) {
	if (Request{TTL: "a", Method: "GET", DecodedURL: "/x", Header: "h", Body: "b"}) !=
		(Request{TTL: "a", Method: "GET", DecodedURL: "/x", Header: "h", Body: "b"}) {
		t.Fatal("equal-content Request values must be ==")
	}
	if (Request{Header: "h"}) == (Request{Header: "other"}) {
		t.Fatal("iface field mutation must break equality")
	}
	m := map[Request]int{}
	k := Request{TTL: "t", Method: "M", DecodedURL: "D", Header: "h", Body: "b"}
	m[k] = 1
	if m[Request{TTL: "t", Method: "M", DecodedURL: "D", Header: "h", Body: "b"}] != 1 {
		t.Fatal("equal-content map key must hit")
	}
	if (Response{BusinessCode: 1}) == (Response{BusinessCode: 2}) {
		t.Fatal("Response int field mutation must break equality")
	}
	if (Debug{Key: "a"}) == (Debug{Key: "b"}) {
		t.Fatal("Debug key mutation must break equality")
	}
	if (SQL{Rows: 1}) != (SQL{Rows: 1}) {
		t.Fatal("equal-content SQL values must be ==")
	}
	sm := map[SQL]bool{{Timestamp: "x", Stack: "s", SQL: "q", Rows: 2, CostSeconds: 1.5}: true}
	if !sm[SQL{Timestamp: "x", Stack: "s", SQL: "q", Rows: 2, CostSeconds: 1.5}] {
		t.Fatal("SQL map key must hit")
	}
	rm := map[Redis]bool{{Timestamp: "x", Handle: "del", Key: "k", Value: "v", TTL: 60, CostSeconds: 0.1}: true}
	if !rm[Redis{Timestamp: "x", Handle: "del", Key: "k", Value: "v", TTL: 60, CostSeconds: 0.1}] {
		t.Fatal("Redis map key must hit (float bits equality)")
	}
	if (Redis{TTL: 60}) == (Redis{TTL: 61}) {
		t.Fatal("Redis TTL mutation must break equality")
	}
}

// json tag 面（ELF structType tag 逐串亲读的行为面）：Request 五键全出；
// Response omitempty 二字段零值省略、其余恒出；Redis Value/TTL 零值省略。
func TestJSONTagFaces(t *testing.T) {
	b, _ := json.Marshal(Request{TTL: "1", Method: "GET", DecodedURL: "/x", Header: "h", Body: "b"})
	if string(b) != `{"ttl":"1","method":"GET","decoded_url":"/x","header":"h","body":"b"}` {
		t.Fatalf("Request JSON = %s", b)
	}
	b, _ = json.Marshal(Response{})
	want := `{"header":null,"body":null,"http_code":0,"http_code_msg":"","cost_seconds":0}`
	if string(b) != want {
		t.Fatalf("Response zero JSON = %s want %s", b, want)
	}
	b, _ = json.Marshal(Redis{Timestamp: "ts", Handle: "del", Key: "k"})
	want = `{"timestamp":"ts","handle":"del","key":"k","cost_seconds":0}`
	if string(b) != want {
		t.Fatalf("Redis zero JSON = %s want %s", b, want)
	}
	b, _ = json.Marshal(Grpc{Timestamp: "ts", Code: "E1"})
	want = `{"timestamp":"ts","addr":"","method":"","meta":null,"request":null,"response":null,"cost_seconds":0,"err_code":"E1"}`
	if string(b) != want {
		t.Fatalf("Grpc JSON = %s want %s", b, want)
	}
}

// Trace 整体序列化验证（外审建议随轮补）：全字段装配 → json.Marshal 逐字节
// 钉扎——trace_id 顶层键 + 九切片/字段键序 + omitempty 面（err_code/err_message
// 仅 Grpc 非零出键）一次性覆盖。
func TestTraceWholeSerialization(t *testing.T) {
	tr := &Trace{
		Identifier:         "tid-1",
		Request:            &Request{TTL: "1", Method: "GET", DecodedURL: "/x", Header: "h", Body: "b"},
		Response:           &Response{HttpCode: 200, BusinessCode: 0, CostSeconds: 0.5},
		ThirdPartyRequests: []*Dialog{{Request: &Request{DecodedURL: "/third"}, Success: true}},
		Debugs:             []*Debug{{Key: "k", Value: 1}},
		SQLs:               []*SQL{{Timestamp: "ts", SQL: "SELECT 1", Rows: 3}},
		Redis:              []*Redis{{Timestamp: "ts", Handle: "del", Key: "k1", CostSeconds: 0.1}},
		GRPCs:              []*Grpc{{Timestamp: "ts", Addr: "a", Method: "m", Code: "E1"}},
		Success:            true,
		CostSeconds:        1.25,
	}
	b, err := json.Marshal(tr)
	if err != nil {
		t.Fatalf("marshal: %v", err)
	}
	want := `{"trace_id":"tid-1","request":{"ttl":"1","method":"GET","decoded_url":"/x","header":"h","body":"b"},` +
		`"response":{"header":null,"body":null,"http_code":200,"http_code_msg":"","cost_seconds":0.5},` +
		`"third_party_requests":[{"request":{"ttl":"","method":"","decoded_url":"/third","header":null,"body":null},"responses":null,"success":true,"cost_seconds":0}],` +
		`"debugs":[{"key":"k","value":1,"cost_seconds":0}],` +
		`"sqls":[{"timestamp":"ts","stack":"","sql":"SELECT 1","rows_affected":3,"cost_seconds":0}],` +
		`"redis":[{"timestamp":"ts","handle":"del","key":"k1","cost_seconds":0.1}],` +
		`"grpc":[{"timestamp":"ts","addr":"a","method":"m","meta":null,"request":null,"response":null,"cost_seconds":0,"err_code":"E1"}],` +
		`"success":true,"cost_seconds":1.25}`
	if string(b) != want {
		t.Fatalf("whole Trace JSON mismatch:\n got %s\nwant %s", b, want)
	}
}
