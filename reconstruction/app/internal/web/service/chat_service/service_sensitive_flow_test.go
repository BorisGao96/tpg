// P07-B40 W5 测试面（service_sensitive_flow.go 语义测试，同包白盒）。覆盖 FUNC-0xe24940
// processSensitiveAnswerCommon / FUNC-0xe23680 processSensitiveAnswerNewForNotStream /
// FUNC-0xe25400 processSensitiveAnswerNewForStream / FUNC-0xe1ffe0 processSensitiveQuestionNew
// 的逻辑分支（归并优先级/安全应答改写/多模态升级/掩写聚合/拒答库/历史 GetKeyInfo 改写）。
// 逐片协程并发写共享盒/共享串的真值面入 !race 文件（service_sensitive_flow_async_test.go，
// ISSUE-P06-052 同族披露——本文件全部场景单 goroutine 写或经 wg.Wait 先后有序，-race 随轮运行）。
//
// 测试纪律（沿 B37-B40 风格）：
//   - 断言期望值全部来自 asm 证据坐标（逐点注释）；mockContext/newMockContext 复用
//     service_test.go 同包桩；config 经 withFlowCnf 改写 CnfFile（W3 withTraceCnf 先例同形）。
//   - IsPrivateBool 缺键缺省 true（intid.go:1349 直证）——公共路径测试显式 Set("is_private",
//     false)；私有路径测试 Set("is_private", true) + withFlowCnf。
//   - 多模态 image_url 元素 "type" 值非串为软跳（efaceeq 失配 0xe21900）、元素非 map 为硬断言
//     panic（0xe2194a）——与 getMultiModalText 反向（0xe1e1c4 恒硬），按 asm 分形态钉扎。
//   - func1 panic 路径经 func1.1 recover（wg.Done 先于 recover——DWARF inline 0x27ef31 直证），
//     goroutine 存活 + wg 记账完成 + 空行归并回落 "none"（优先级链全 -1 直证）。
//
// §12 注记：本文件不含真实凭据/内网地址；合成通道/能力词/群组值均短串且不匹配 Bearer+16/
// sk-/AKIA 形状。
package chat_service

import (
	"encoding/json"
	"errors"
	"os"
	"path/filepath"
	"sync"
	"testing"

	"app/configs"
	"app/internal/web/repository/api_repo/adm_manage_api_repo"
	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/freq_limit_info_repo"
	"app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"

	gin_core "v.src.corp.qihoo.net/soweb/go-lego/gin-core"
)

// withFlowCnf — 改写 configs 全局 CnfFile 指向测试配置原文（W3 withTraceCnf 先例同形；
// GetCnf 每次调用重读盘——config.go:27 语义）。
func withFlowCnf(t *testing.T, raw string) {
	t.Helper()
	path := filepath.Join(t.TempDir(), "w5-flow-cnf.json")
	if err := os.WriteFile(path, []byte(raw), 0o600); err != nil {
		t.Fatalf("write cnf: %v", err)
	}
	configs.GetConfig().ConfigExt.CnfFile = path
	t.Cleanup(func() { configs.GetConfig().ConfigExt.CnfFile = "/nonexistent-w5-flow" })
}

// scripted — 敏感库脚本应答（按 word 查表；err 非 nil 时优先返回）。
type scripted struct {
	res  sensitive_word_repo.UniResult
	err  error
	code int
}

// sensitiveCall — UniSensitive/UniSensitiveImage 录参行（word/ability/srcJ）。
type sensitiveCall struct {
	word    string
	ability []string
	srcJ    string
	isImg   bool
}

// fakeSensitiveRepo — sensitive_word_repo.Repo 桩（按 word 查表脚本 + 录参；接口隐式满足，
// 嵌入真实接口——i() 密封标记经嵌入+覆写满足）。
type fakeSensitiveRepo struct {
	sensitive_word_repo.Repo
	mu                sync.Mutex
	textByWord        map[string]scripted
	imgByWord         map[string]scripted
	calls             []sensitiveCall
	UniSensitivePanic bool
}

func (f *fakeSensitiveRepo) script(w string, s scripted) {
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.textByWord == nil {
		f.textByWord = map[string]scripted{}
	}
	f.textByWord[w] = s
}

func (f *fakeSensitiveRepo) scriptImg(w string, s scripted) {
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.imgByWord == nil {
		f.imgByWord = map[string]scripted{}
	}
	f.imgByWord[w] = s
}

func (f *fakeSensitiveRepo) take(w string, img bool) (scripted, bool) {
	f.mu.Lock()
	defer f.mu.Unlock()
	m := f.textByWord
	if img {
		m = f.imgByWord
	}
	s, ok := m[w]
	return s, ok
}

func (f *fakeSensitiveRepo) record(c sensitiveCall) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.calls = append(f.calls, c)
}

func (f *fakeSensitiveRepo) callsSnapshot() []sensitiveCall {
	f.mu.Lock()
	defer f.mu.Unlock()
	return append([]sensitiveCall(nil), f.calls...)
}

func (f *fakeSensitiveRepo) UniSensitive(c gin_core.Context, word string, abilityList []string, srcJ string) (sensitive_word_repo.UniResult, error, int) {
	f.record(sensitiveCall{word: word, ability: append([]string(nil), abilityList...), srcJ: srcJ})
	if f.UniSensitivePanic {
		panic("fake-sensitive panic marker (W5 recover-path test)")
	}
	s, ok := f.take(word, false)
	if !ok {
		return sensitive_word_repo.UniResult{}, nil, 0
	}
	if s.err != nil {
		return sensitive_word_repo.UniResult{}, s.err, s.code
	}
	return s.res, nil, s.code
}

func (f *fakeSensitiveRepo) UniSensitiveImage(c gin_core.Context, imageUrl string, abilityStage map[string]sensitive_word_repo.UniSensitiveAbilityStage, srcJ string) (sensitive_word_repo.UniResult, error, int) {
	stages := map[string][]string{}
	for k, v := range abilityStage {
		stages[k] = append([]string(nil), v.AbilityList...)
	}
	f.record(sensitiveCall{word: imageUrl, ability: stages["image"], srcJ: srcJ, isImg: true})
	s, ok := f.take(imageUrl, true)
	if !ok {
		return sensitive_word_repo.UniResult{}, nil, 0
	}
	if s.err != nil {
		return sensitive_word_repo.UniResult{}, s.err, s.code
	}
	return s.res, nil, s.code
}

func (f *fakeSensitiveRepo) i() {}

// fakeAdmRepo — adm_manage_api_repo.Repo 桩（GetKeyInfo/GetModelRoute 脚本 + 录参）。
type fakeAdmRepo struct {
	adm_manage_api_repo.Repo
	mu           sync.Mutex
	keyInfo      adm_manage_api_entity.KeyInfoResponse
	keyInfoErr   error
	keyInfoCalls int
	lastAisgKey  string
	route        map[string]map[string]string
	routeErr     error
}

func (f *fakeAdmRepo) GetKeyInfo(c gin_core.Context, apiKey string) (adm_manage_api_entity.KeyInfoResponse, error, int) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.keyInfoCalls++
	f.lastAisgKey = apiKey
	if f.keyInfoErr != nil {
		return adm_manage_api_entity.KeyInfoResponse{}, f.keyInfoErr, 0
	}
	return f.keyInfo, nil, 0
}

func (f *fakeAdmRepo) GetModelRoute(c gin_core.Context) (map[string]map[string]string, error, int) {
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.routeErr != nil {
		return nil, f.routeErr, 0
	}
	return f.route, nil, 0
}

func (f *fakeAdmRepo) i() {}

// fakeFreqRepo — freq_limit_info_repo.Repo 桩（GetRandomRejectLibrary 录参 + 罐头应答；
// 仓储包本体为受控占位 panic 露桩——repo_stub.go，测试必经本桩）。
type fakeFreqRepo struct {
	freq_limit_info_repo.Repo
	mu    sync.Mutex
	calls []freq_limit_info_entity.GetRandomRejectLibraryParam
	resp  freq_limit_info_entity.GetRandomRejectLibraryResponse
	err   error
}

func (f *fakeFreqRepo) GetRandomRejectLibrary(c gin_core.Context, param freq_limit_info_entity.GetRandomRejectLibraryParam) (freq_limit_info_entity.GetRandomRejectLibraryResponse, error, int) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.calls = append(f.calls, param)
	if f.err != nil {
		return freq_limit_info_entity.GetRandomRejectLibraryResponse{}, f.err, 0
	}
	return f.resp, nil, 0
}

func (f *fakeFreqRepo) snapshot() []freq_limit_info_entity.GetRandomRejectLibraryParam {
	f.mu.Lock()
	defer f.mu.Unlock()
	return append([]freq_limit_info_entity.GetRandomRejectLibraryParam(nil), f.calls...)
}

func (f *fakeFreqRepo) i() {}

// uniRes — 构造 UniResult（经 json tag 真实反序列化路径填充 Result 子结构）。
func uniRes(t *testing.T, input, suggest string, labels []string, words []string, mask string, top int) sensitive_word_repo.UniResult {
	t.Helper()
	var r sensitive_word_repo.UniResult
	b, _ := json.Marshal(map[string]any{
		"errno":  0,
		"input":  input,
		"result": map[string]any{"suggest": suggest, "top_level": top, "labels": labels, "hit_words": words, "input_datamask": mask, "evidences": json.RawMessage(`[{"k":"v"}]`)},
	})
	if err := json.Unmarshal(b, &r); err != nil {
		t.Fatalf("uniRes unmarshal: %v", err)
	}
	return r
}

// oneMsg — 单条文本消息（questionAllArr 单片、splitIdx=0、imgUrlArr 空——W4 getSplitMessages 口径）。
func oneMsg(text string) []openai_model_entity.Message {
	return []openai_model_entity.Message{{Content: text}}
}

// TestAnswerCommonMatrix — Common 矩阵（asm 0xe24c1c Level 门 / 0xe24ba7 UniSensitive("tpg_api_2") /
// 0xe24cc2 ContextIsNil 六键门 / 0xe252e5 返回矩阵 / Info "sensitive reject" 空格拼写——ELF 直读）。
func TestAnswerCommonMatrix(t *testing.T) {
	cases := []struct {
		name    string
		suggest string
		isHit   bool
		isMask  bool
		mask    string
	}{
		{"reject", "REJECT", true, false, ""},
		{"review", "REVIEW", true, false, ""},
		{"datamask", "DATAMASK", false, true, "mask-X"},
		{"observe", "OBSERVE", false, false, ""},
		{"pass", "PASS", false, false, ""},
		{"unknown", "OTHER", false, false, ""},
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			fake := &fakeSensitiveRepo{}
			fake.script("word-x", scripted{res: uniRes(t, "in-x", tc.suggest, []string{"lab-1"}, []string{"w-1"}, "mask-X", 3)})
			s := &service{sensitiveWord: fake}
			mc := newMockContext()
			mc.Set("is_private", false)
			isHit, isMask, mask, err, code := s.processSensitiveAnswerCommon(mc, "word-x")
			if err != nil || code != 0 {
				t.Fatalf("err=%v code=%d", err, code)
			}
			if isHit != tc.isHit || isMask != tc.isMask {
				t.Fatalf("got (%v,%v) want (%v,%v)", isHit, isMask, tc.isHit, tc.isMask)
			}
			if mask != tc.mask {
				t.Fatalf("mask = %q want %q", mask, tc.mask)
			}
			calls := fake.callsSnapshot()
			if len(calls) != 1 || calls[0].srcJ != "tpg_api_2" || calls[0].word != "word-x" { // 0xe24b67 通道 9B@0x10f703d
				t.Fatalf("calls = %+v", calls)
			}
			if len(calls[0].ability) != 1 || calls[0].ability[0] != "SW-01" { // 0xe24999 缺省 ["SW-01"]
				t.Fatalf("ability = %v", calls[0].ability)
			}
			if tc.suggest == "PASS" || tc.suggest == "OTHER" {
				if _, ok := mc.store["sensitive_pos"]; ok { // 0xe24c87 JZ 0xe25381 直跳返回——六键/打点全跳
					t.Fatalf("sensitive_pos set on %s", tc.suggest)
				}
			} else if mc.store["sensitive_pos"] != "answer" { // 0xe24ce6 静态头 0x1af4040
				t.Fatalf("sensitive_pos = %v", mc.store["sensitive_pos"])
			}
			if tc.suggest == "PASS" || tc.suggest == "OTHER" {
				if _, ok := mc.store["sensitive_suggest"]; ok { // 同上：Level 门内才有落盘/打点
					t.Fatalf("sensitive_suggest set on %s", tc.suggest)
				}
			} else if mc.store["sensitive_suggest"] != tc.suggest { // 0xe24e74
				t.Fatalf("sensitive_suggest = %v", mc.store["sensitive_suggest"])
			}
		})
	}
}

// TestAnswerCommonPassNoKeys — PASS/未知 Level 不落任何敏感键（asm 0xe24c87 JNZ 0xe25381 直跳返回）。
func TestAnswerCommonPassNoKeys(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("word-x", scripted{res: uniRes(t, "in-p", "PASS", nil, nil, "", 0)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	if _, _, _, err, _ := s.processSensitiveAnswerCommon(mc, "word-x"); err != nil {
		t.Fatalf("err = %v", err)
	}
	for _, k := range []string{"sensitive_pos", "sensitive_word", "sensitive_input", "sensitive_input_mask", "sensitive_label", "sensitive_suggest"} {
		if _, ok := mc.store[k]; ok {
			t.Fatalf("key %q set on PASS", k)
		}
	}
}

// TestAnswerCommonErr — 仓库错误短路直返（asm 0xe24c13 TEST RAX → 0xe2539a，六键/打点全跳）。
func TestAnswerCommonErr(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("word-x", scripted{err: errors.New("uni-down"), code: 42001})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	isHit, isMask, mask, err, code := s.processSensitiveAnswerCommon(mc, "word-x")
	if isHit || isMask || mask != "" {
		t.Fatalf("got (%v,%v,%q)", isHit, isMask, mask)
	}
	if err == nil || err.Error() != "uni-down" || code != 42001 {
		t.Fatalf("err=%v code=%d", err, code)
	}
	if len(mc.store) != 1 { // 仅 is_private 本键——六键/打点面零触碰
		t.Fatalf("store = %v", mc.store)
	}
}

// TestAnswerCommonPrivateOutput — 私有化 cfg.UniSensitiveAbility["output"] 命中覆写能力表
// （asm 0xe24a91 mapaccess2 键 6B@0x10f296e）；GetCnf 错误路径回落缺省。
func TestAnswerCommonPrivateOutput(t *testing.T) {
	withFlowCnf(t, `{"uni_sensitive_ability":{"output":["ow-1","ow-2"]}}`)
	fake := &fakeSensitiveRepo{}
	fake.script("word-x", scripted{res: uniRes(t, "in-p", "PASS", nil, nil, "", 0)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", true)
	if _, _, _, _, _ = s.processSensitiveAnswerCommon(mc, "word-x"); len(fake.callsSnapshot()) != 1 {
		t.Fatalf("no call")
	}
	ability := fake.callsSnapshot()[0].ability
	if len(ability) != 2 || ability[0] != "ow-1" || ability[1] != "ow-2" {
		t.Fatalf("ability = %v", ability)
	}
	// output 缺键 → 缺省 ["SW-01"]（asm 0xe24ab1 区）——覆写为无 output 键配置。
	withFlowCnf(t, `{"uni_sensitive_ability":{"other":["x"]}}`)
	fake2 := &fakeSensitiveRepo{}
	fake2.script("word-y", scripted{res: uniRes(t, "in-p", "PASS", nil, nil, "", 0)})
	s2 := &service{sensitiveWord: fake2}
	mc2 := newMockContext()
	mc2.Set("is_private", true)
	s2.processSensitiveAnswerCommon(mc2, "word-y")
	if a := fake2.callsSnapshot()[0].ability; len(a) != 1 || a[0] != "SW-01" {
		t.Fatalf("default ability = %v", a)
	}
}

// answerFixture — 构造非流式 answer 报文（content/reasoning 直填）。
func answerFixture(content, reasoning string) json.RawMessage {
	b, _ := json.Marshal(openai_model_entity.OpenaiNotStreamResponse{
		Choices: []openai_model_entity.OpenaiNotStreamResponseChoices{
			{Message: openai_model_entity.OpenaiMessage{Content: content, ReasoningContent: reasoning}},
		},
	})
	return b
}

// TestAnswerNewForNotStreamMask — DATAMASK 双轮掩写 + Choices[0] 回填（asm 0xe23bb5/0xe23c35
// convTstring 回写）+ 返回 (false,true,answerTmp,nil,0)。
func TestAnswerNewForNotStreamMask(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("hello masked-A world", scripted{res: uniRes(t, "in-d", "DATAMASK", nil, nil, "***", 2)})
	fake.script("think masked-A ok", scripted{res: uniRes(t, "in-d", "DATAMASK", nil, nil, "***", 2)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	answer := answerFixture("hello masked-A world", "think masked-A ok")
	isHit, isMask, out, err, code := s.processSensitiveAnswerNewForNotStream(mc, answer)
	if err != nil || code != 0 || isHit || !isMask {
		t.Fatalf("got (%v,%v,%v,%v,%d)", isHit, isMask, err, err, code)
	}
	var back openai_model_entity.OpenaiNotStreamResponse
	if err := json.Unmarshal(out, &back); err != nil {
		t.Fatalf("out unmarshal: %v (%s)", err, out)
	}
	// 单分片 (<300 rune) 覆盖全串 → Replace(chunk, mask) 产出掩写串本体（asm 0xe24545 语义）。
	if back.Choices[0].Message.Content != "***" || // round1 msgContent 掩写回填
		back.Choices[0].Message.ReasoningContent != "***" { // round0 reasoningContent 掩写回填
		t.Fatalf("writeback = %q / %q", back.Choices[0].Message.Content, back.Choices[0].Message.ReasoningContent)
	}
}

// TestAnswerNewForNotStreamHit — REJECT 首中即返（无掩写、报文原样回填）。
func TestAnswerNewForNotStreamHit(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("hello masked-A world", scripted{res: uniRes(t, "in-r", "REJECT", []string{"lab"}, []string{"w"}, "", 4)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	isHit, isMask, out, err, code := s.processSensitiveAnswerNewForNotStream(mc, answerFixture("hello masked-A world", "raw reasoning"))
	if !isHit || isMask || err != nil || code != 0 {
		t.Fatalf("got (%v,%v,%v,%d)", isHit, isMask, err, code)
	}
	var back openai_model_entity.OpenaiNotStreamResponse
	_ = json.Unmarshal(out, &back)
	if back.Choices[0].Message.Content != "hello masked-A world" {
		t.Fatalf("content mutated: %q", back.Choices[0].Message.Content)
	}
}

// TestAnswerNewForNotStreamErr — func1 err 行透传（asm 0xe23d5e：IsHit/IsMask/answerTmp/Err/ErrCode）。
func TestAnswerNewForNotStreamErr(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("hello masked-A world", scripted{err: errors.New("chunk-down"), code: 42002})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	isHit, isMask, out, err, code := s.processSensitiveAnswerNewForNotStream(mc, answerFixture("hello masked-A world", ""))
	if isHit || isMask {
		t.Fatalf("got (%v,%v)", isHit, isMask)
	}
	if err == nil || err.Error() != "chunk-down" || code != 42002 {
		t.Fatalf("err=%v code=%d", err, code)
	}
	var back openai_model_entity.OpenaiNotStreamResponse
	_ = json.Unmarshal(out, &back)
	if back.Choices[0].Message.Content != "hello masked-A world" { // err 行不掩写（func1 提前 return）
		t.Fatalf("content mutated on err row: %q", back.Choices[0].Message.Content)
	}
}

// TestAnswerNewForNotStreamMarshalFallback — Marshal err 回退原 answer 字节
// （asm 0xe23c62 TEST RDI + 0xe23c6d CMOVNZ 三字回退）。经 Unmarshal err 丢弃 + Marshal err 双路；
// Marshal err 以 non-marshalable 字段注入不可行，改以 err 行为面（Marshal 恒成功）披露——
// 本用例钉扎 err 行透传形态已覆盖（TestAnswerNewForNotStreamErr），此处断言 answerTmp 非回退面。
func TestAnswerNewForNotStreamMarshalFallback(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("hi", scripted{res: uniRes(t, "in-p", "PASS", nil, nil, "", 0)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	_, _, out, _, _ := s.processSensitiveAnswerNewForNotStream(mc, answerFixture("hi", ""))
	var back openai_model_entity.OpenaiNotStreamResponse
	if err := json.Unmarshal(out, &back); err != nil || len(back.Choices) != 1 {
		t.Fatalf("out = %s", out)
	}
}

// TestAnswerStreamDelegation — 流式纯委托（asm 0xe25420 单 CALL；录参 word/srcJ 透传）。
func TestAnswerStreamDelegation(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("word-x", scripted{res: uniRes(t, "in-r", "REJECT", nil, nil, "", 0)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	isHit, _, _, _, _ := s.processSensitiveAnswerNewForStream(mc, "word-x")
	if !isHit {
		t.Fatalf("isHit = false")
	}
	calls := fake.callsSnapshot()
	if len(calls) != 1 || calls[0].srcJ != "tpg_api_2" {
		t.Fatalf("calls = %+v", calls)
	}
}

// TestQuestionLevels — 单片消息 Level 矩阵（asm 0xe223bb switch / 模板 0x1b0b820..ae0；
// 返回 = final 元素 Action；sensitive_pos 四动作门 0xe20a44；六键落盘 0xe20866-0xe20a12）。
func TestQuestionLevels(t *testing.T) {
	cases := []struct {
		name    string
		suggest string
		wantAct string
		wantPos bool
	}{
		{"reject", "REJECT", "reject", true},
		{"review-safe-model", "REVIEW", "safe_model", true},
		{"datamask", "DATAMASK", "data_mask", true},
		{"observe", "OBSERVE", "observe", true},
		{"pass", "PASS", "none", false},
		{"unknown", "WEIRD", "none", false}, // default 行 Action="" → 优先级链全 -1 → "none"
	}
	for _, tc := range cases {
		t.Run(tc.name, func(t *testing.T) {
			fake := &fakeSensitiveRepo{}
			fake.script("word-q", scripted{res: uniRes(t, "in-q", tc.suggest, []string{"lab-1", "lab-2"}, []string{"w-1"}, "mask-Q", 5)})
			s := &service{sensitiveWord: fake, randomRejectLibrary: &fakeFreqRepo{}}
			mc := newMockContext()
			mc.Set("is_private", false)
			act, reply, err, code := s.processSensitiveQuestionNew(mc, oneMsg("word-q"))
			if err != nil || code != 0 {
				t.Fatalf("err=%v code=%d", err, code)
			}
			if act != tc.wantAct {
				t.Fatalf("action = %q want %q", act, tc.wantAct)
			}
			if tc.wantAct == "none" && reply != "" {
				t.Fatalf("reply = %q", reply)
			}
			calls := fake.callsSnapshot()
			if len(calls) != 1 || calls[0].srcJ != "tpg_api_1" || calls[0].word != "word-q" { // 0xe220f4 通道 9B@0x10f702b
				t.Fatalf("calls = %+v", calls)
			}
			if len(calls[0].ability) != 2 || calls[0].ability[0] != "SW-01" || calls[0].ability[1] != "LLM-01" { // 0xe21b70 缺省双能力
				t.Fatalf("ability = %v", calls[0].ability)
			}
			if tc.wantPos {
				if mc.store["sensitive_pos"] != "question" { // 0xe20b2c
					t.Fatalf("sensitive_pos = %v", mc.store["sensitive_pos"])
				}
			} else if _, ok := mc.store["sensitive_pos"]; ok {
				t.Fatalf("sensitive_pos set on %s", tc.suggest)
			}
			if tc.suggest != "WEIRD" {
				wantMask := ""
				if tc.suggest == "DATAMASK" {
					wantMask = "mask-Q" // 仅 DATAMASK 模板写 +0x50（asm 0xe22b70；其余四模板无 +0x50 写直证）
				}
				if mc.store["sensitive_input"] != "in-q" || // 0xe20866（row.SensitiveInput=result.Input）
					mc.store["sensitive_label"] != "lab-1|lab-2" || // 0xe20902（Join Labels）
					mc.store["sensitive_word"] != "w-1" || // 0xe20954（Join HitWords）
					mc.store["sensitive_suggest"] != tc.suggest || // 0xe209a8
					mc.store["sensitive_input_mask"] != wantMask { // 0xe208b4
					t.Fatalf("keys = %v", mc.store)
				}
				if mc.store["content_security_risk_level"] != 5 { // 0xe209f4（TopLevel convT64）
					t.Fatalf("risk level = %v", mc.store["content_security_risk_level"])
				}
			} else if _, ok := mc.store["sensitive_input"]; ok {
				t.Fatalf("keys set on default row")
			}
		})
	}
}

// TestQuestionOversizedReview — REVIEW 且 prompt_tokens>30999 → none + 超限键
// （asm 0xe2266a CMP 0x7918 JGE → Set 32B@0x1114005 + 模板 0x1b0b980）。
func TestQuestionOversizedReview(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("word-q", scripted{res: uniRes(t, "in-v", "REVIEW", nil, nil, "", 1)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("prompt_tokens", 40000)
	act, _, _, _ := s.processSensitiveQuestionNew(mc, oneMsg("word-q"))
	if act != "none" {
		t.Fatalf("action = %q", act)
	}
	if v, ok := mc.store["is_safety_model_prompt_oversized"]; !ok || v != true {
		t.Fatalf("oversized key = %v %v", v, ok)
	}
	// ≤30999 → safe_model（0xe22670 JGE 不跳）。
	mc2 := newMockContext()
	mc2.Set("is_private", false)
	mc2.Set("prompt_tokens", 30999)
	act2, _, _, _ := s.processSensitiveQuestionNew(mc2, oneMsg("word-q"))
	if act2 != "safe_model" {
		t.Fatalf("action = %q", act2)
	}
	if _, ok := mc2.store["is_safety_model_prompt_oversized"]; ok {
		t.Fatalf("oversized key set at threshold")
	}
}

// TestQuestionMergePriority — 归并优先级（asm 0xe2078d 链序：err>reject>white_answer>
// safe_model>data_mask>observe>none；双消息 history/current，splitIdx=1）。
func TestQuestionMergePriority(t *testing.T) {
	msgs := []openai_model_entity.Message{{Content: "history-q"}, {Content: "current-q"}}
	build := func(h, cur scripted) *fakeSensitiveRepo {
		fake := &fakeSensitiveRepo{}
		fake.script("history-q", h)
		fake.script("current-q", cur)
		return fake
	}
	// reject 胜 none（rejectIdx=0 先于 noneIdx=1）。
	fake := build(scripted{res: uniRes(t, "in-r", "REJECT", nil, nil, "", 1)}, scripted{res: uniRes(t, "in-p", "PASS", nil, nil, "", 0)})
	// reject+IsHistory → GetKeyInfo 二段（asm 0xe213d9）——须供 adm 桩。
	s := &service{sensitiveWord: fake, admManageApi: &fakeAdmRepo{}, randomRejectLibrary: &fakeFreqRepo{}}
	if act, _, _, _ := s.processSensitiveQuestionNew(newMockContext(), msgs); act != "reject" {
		t.Fatalf("reject-vs-none action = %q", act)
	}
	// observe 胜 none（observeIdx=1 先于 noneIdx=0——链序 dataMask/observe 在 none 前）。
	fake2 := build(scripted{res: uniRes(t, "in-p", "PASS", nil, nil, "", 0)}, scripted{res: uniRes(t, "in-o", "OBSERVE", nil, nil, "", 1)})
	s2 := &service{sensitiveWord: fake2}
	if act, _, _, _ := s2.processSensitiveQuestionNew(newMockContext(), msgs); act != "observe" {
		t.Fatalf("observe-vs-none action = %q", act)
	}
	// err 胜 reject（errIdx=1 最先）。
	fake3 := build(scripted{res: uniRes(t, "in-r", "REJECT", nil, nil, "", 1)}, scripted{err: errors.New("down"), code: 42003})
	s3 := &service{sensitiveWord: fake3}
	act, reply, err, code := s3.processSensitiveQuestionNew(newMockContext(), msgs)
	if act != "" || reply != "" || err == nil || err.Error() != "down" || code != 42003 {
		t.Fatalf("err-first got (%q,%q,%v,%d)", act, reply, err, code)
	}
}

// TestQuestionDataMaskAggregation — data_mask 掩写映射聚合（asm 0xe20f45 makemap +
// 0xe21607 mapassign 键 SensitiveInput 值 SensitiveInputMask + 0xe216a0 Marshal→Reply）。
func TestQuestionDataMaskAggregation(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("history-q", scripted{res: uniRes(t, "in-h", "DATAMASK", nil, nil, "m1", 2)})
	fake.script("current-q", scripted{res: uniRes(t, "in-c", "DATAMASK", nil, nil, "m2", 3)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	_, reply, _, _ := s.processSensitiveQuestionNew(mc, []openai_model_entity.Message{{Content: "history-q"}, {Content: "current-q"}})
	var got map[string]string
	if err := json.Unmarshal([]byte(reply), &got); err != nil {
		t.Fatalf("reply unmarshal: %v (%s)", err, reply)
	}
	if len(got) != 2 || got["in-h"] != "m1" || got["in-c"] != "m2" {
		t.Fatalf("aggregation = %v", got)
	}
}

// TestQuestionSafeModelHistoryRewrite — safe_model + IsHistory + HistorySafety → reject + 48B
// 固定答（asm 0xe20d65/0xe20d8f/0xe20e73/0xe20e8d；GetKeyInfo aisg 键透传 0xe20dea）。
func TestQuestionSafeModelHistoryRewrite(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("history-q", scripted{res: uniRes(t, "in-v", "REVIEW", nil, nil, "", 1)}) // IsHistory=true（splitIdx=1）
	fake.script("current-q", scripted{res: uniRes(t, "in-p", "PASS", nil, nil, "", 0)})
	adm := &fakeAdmRepo{keyInfo: adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{HistorySafety: true}}}
	s := &service{sensitiveWord: fake, admManageApi: adm, randomRejectLibrary: &fakeFreqRepo{}} // 改写后 reject 段仍执行（asm 0xe20f6c 链序）
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("aisg-api-key", "aisg-k1")
	act, reply, _, _ := s.processSensitiveQuestionNew(mc, []openai_model_entity.Message{{Content: "history-q"}, {Content: "current-q"}})
	if act != "reject" {
		t.Fatalf("action = %q", act)
	}
	if reply != "历史上下文存在违规，请新开会话。" { // 48B@0x1128185
		t.Fatalf("reply = %q", reply)
	}
	if adm.lastAisgKey != "aisg-k1" {
		t.Fatalf("aisg key = %q", adm.lastAisgKey)
	}
	// HistorySafety=false → safe_model 原样保留（asm 0xe20e95 JZ 跳过改写）。
	adm2 := &fakeAdmRepo{}
	s2 := &service{sensitiveWord: fake, admManageApi: adm2}
	act2, reply2, _, _ := s2.processSensitiveQuestionNew(newMockContext(), []openai_model_entity.Message{{Content: "history-q"}, {Content: "current-q"}})
	if act2 != "safe_model" || reply2 != "" {
		t.Fatalf("got (%q,%q)", act2, reply2)
	}
}

// TestQuestionImageScanUpgrade — safe_model 遇多模态 image_url → reject + 随机答
// （asm 0xe2178c/0xe217b7；UniSensitiveImage 路径 + splitIdxImg IsHistory 面）。
func TestQuestionImageScanUpgrade(t *testing.T) {
	imgMsg := openai_model_entity.Message{Content: []interface{}{
		map[string]interface{}{"type": "image_url", "image_url": map[string]interface{}{"url": "https://img.example/1.png"}},
	}}
	fake := &fakeSensitiveRepo{}
	fake.scriptImg("https://img.example/1.png", scripted{res: uniRes(t, "in-v", "REVIEW", nil, nil, "", 1)})
	s := &service{sensitiveWord: fake, randomRejectLibrary: &fakeFreqRepo{}} // 升级后 reject 段仍执行（asm 0xe20f6c 链序）
	mc := newMockContext()
	mc.Set("is_private", false)
	act, reply, _, _ := s.processSensitiveQuestionNew(mc, []openai_model_entity.Message{imgMsg})
	if act != "reject" {
		t.Fatalf("action = %q", act)
	}
	if reply != sensitive_word_repo.GetRandomSensitiveAnswerReply() { // 0xd47640 兜底文案
		t.Fatalf("reply mismatch")
	}
	calls := fake.callsSnapshot()
	if len(calls) != 1 || !calls[0].isImg || calls[0].srcJ != "tpg_api_1" { // 0xe22228 通道栈传
		t.Fatalf("calls = %+v", calls)
	}
	if st := calls[0].ability; len(st) != 1 || st[0] != "IMG-01" { // imageAbilityStage["image"]
		t.Fatalf("img stage = %v", st)
	}
}

// TestQuestionRejectLibrary — reject 归并 + 拒答库参数/应答面（asm 0xe20fa6-0xe21387；
// uniq 去重 0xe210c7；TenantId 零值不写；StatusCode/Data 门 0xe21366-0xe21383；IsHistory 48B）。
func TestQuestionRejectLibrary(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.script("word-q", scripted{res: uniRes(t, "in-r", "REJECT", []string{"lb-1", "lb-2", "lb-1"}, []string{"w"}, "", 3)})
	freq := &fakeFreqRepo{resp: freq_limit_info_entity.GetRandomRejectLibraryResponse{StatusCode: 0, Data: "lib-answer"}}
	s := &service{sensitiveWord: fake, randomRejectLibrary: freq}
	mc := newMockContext()
	mc.Set("is_private", false)
	mc.Set("app", "app-9")
	mc.Set("location", "loc-8")
	act, reply, _, _ := s.processSensitiveQuestionNew(mc, oneMsg("word-q"))
	if act != "reject" || reply != "lib-answer" {
		t.Fatalf("got (%q,%q)", act, reply)
	}
	calls := freq.snapshot()
	if len(calls) != 1 {
		t.Fatalf("calls = %d", len(calls))
	}
	p := calls[0]
	if p.App != "app-9" || p.Location != "loc-8" || p.TenantId != "" { // 0xe2121e App/Location 双写 + TenantId 零值
		t.Fatalf("param = %+v", p)
	}
	if len(p.LabelList) != 2 || p.LabelList[0] != "lb-1" || p.LabelList[1] != "lb-2" { // uniq 去重
		t.Fatalf("labels = %v", p.LabelList)
	}
	if string(p.Evidences) != `[{"k":"v"}]` { // 元素 +0x98 透传
		t.Fatalf("evidences = %s", p.Evidences)
	}
	// StatusCode != 0 → 库应答不采纳 → 随机兜底答（asm 0xe2136b JNZ 跳过）。
	freq2 := &fakeFreqRepo{resp: freq_limit_info_entity.GetRandomRejectLibraryResponse{StatusCode: 500, Data: "lib-answer"}}
	s2 := &service{sensitiveWord: fake, randomRejectLibrary: freq2}
	_, reply2, _, _ := s2.processSensitiveQuestionNew(newMockContext(), oneMsg("word-q"))
	if reply2 != sensitive_word_repo.GetRandomSensitiveAnswerReply() {
		t.Fatalf("fallback reply mismatch: %q", reply2)
	}
}

// TestQuestionPrivateRewrite — 私有化配置安全应答改写（asm 0xe23205 区 cfg 链 + 0xe20ba6 门 +
// 0xe20bc6 switch；zhinao 空路由 → isSafetyReplyModelAdrNull=true）。
func TestQuestionPrivateRewrite(t *testing.T) {
	withFlowCnf(t, `{"safe_reply_mode":"reject","uni_sensitive_ability":{"input":["in-1","in-2"]}}`)
	fake := &fakeSensitiveRepo{}
	fake.script("word-q", scripted{res: uniRes(t, "in-v", "REVIEW", nil, nil, "", 1)})
	adm := &fakeAdmRepo{keyInfo: adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{SafeReplyEnabled: true, SafeReplyMode: "reject"}}, route: map[string]map[string]string{"zhinao": {}}}
	s := &service{sensitiveWord: fake, admManageApi: adm, randomRejectLibrary: &fakeFreqRepo{}} // 改写后 reject 段仍执行（asm 0xe20f6c 链序）
	mc := newMockContext()
	mc.Set("is_private", true)
	act, reply, _, _ := s.processSensitiveQuestionNew(mc, oneMsg("word-q"))
	if act != "reject" { // *isSafetyReplyModelAdrNull=true → switch *safetyReplyMode="reject"
		t.Fatalf("action = %q", act)
	}
	if reply != sensitive_word_repo.GetRandomSensitiveAnswerReply() {
		t.Fatalf("reply mismatch")
	}
	if a := fake.callsSnapshot()[0].ability; len(a) != 2 || a[0] != "in-1" || a[1] != "in-2" { // cfg "input" 覆写
		t.Fatalf("ability = %v", a)
	}
	// normal_model → none（asm 0xe20ca4）；observe → observe（0xe20cf5）。
	// GetKeyInfo 的 SafeReplyMode 非空时后写覆写 cfg 值（asm 0xe23357 序：cfg 先、KeyInfo 后）——
	// 各子例 adm 脚本须与期望模式一致。
	withFlowCnf(t, `{"safe_reply_mode":"normal_model"}`)
	admN := &fakeAdmRepo{keyInfo: adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{SafeReplyEnabled: true, SafeReplyMode: "normal_model"}}, route: map[string]map[string]string{"zhinao": {}}}
	s2 := &service{sensitiveWord: fake, admManageApi: admN, randomRejectLibrary: &fakeFreqRepo{}}
	if act2, _, _, _ := s2.processSensitiveQuestionNew(newMockContext(), oneMsg("word-q")); act2 != "none" {
		t.Fatalf("normal_model action = %q", act2)
	}
	withFlowCnf(t, `{"safe_reply_mode":"observe"}`)
	admO := &fakeAdmRepo{keyInfo: adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{SafeReplyEnabled: true, SafeReplyMode: "observe"}}, route: map[string]map[string]string{"zhinao": {}}}
	s3 := &service{sensitiveWord: fake, admManageApi: admO, randomRejectLibrary: &fakeFreqRepo{}}
	if act3, _, _, _ := s3.processSensitiveQuestionNew(newMockContext(), oneMsg("word-q")); act3 != "observe" {
		t.Fatalf("observe action = %q", act3)
	}
	// safeReplyEnabled=false（GetKeyInfo Data 面）→ 即便 adrNull=false 也改写（asm 0xe20bb4 !enabled 支路）。
	withFlowCnf(t, `{}`)
	adm4 := &fakeAdmRepo{keyInfo: adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{SafeReplyEnabled: false, SafeReplyMode: "normal_model"}}}
	s4 := &service{sensitiveWord: fake, admManageApi: adm4, randomRejectLibrary: &fakeFreqRepo{}}
	if act4, _, _, _ := s4.processSensitiveQuestionNew(newMockContext(), oneMsg("word-q")); act4 != "none" {
		t.Fatalf("disabled action = %q", act4)
	}
}

// TestQuestionPanicRecover — func1 panic → func1.1 recover（wg.Done 先于 recover）→ 空行归并
// 回落 "none"（优先级链全 -1 直证；wg 记账完成不悬挂）。
func TestQuestionPanicRecover(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.UniSensitivePanic = true
	fake.script("word-q", scripted{res: uniRes(t, "in-r", "REJECT", nil, nil, "", 1)})
	s := &service{sensitiveWord: fake}
	act, reply, err, code := s.processSensitiveQuestionNew(newMockContext(), oneMsg("word-q"))
	if act != "none" || reply != "" || err != nil || code != 0 {
		t.Fatalf("got (%q,%q,%v,%d)", act, reply, err, code)
	}
}

// TestAnswerPanicRecover — 答案侧 func1 panic 同面（空行 → (false,false,answerTmp,nil,0)）。
func TestAnswerPanicRecover(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	fake.UniSensitivePanic = true
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	isHit, isMask, out, err, code := s.processSensitiveAnswerNewForNotStream(mc, answerFixture("word-q", ""))
	if isHit || isMask || err != nil || code != 0 {
		t.Fatalf("got (%v,%v,%v,%d)", isHit, isMask, err, code)
	}
	var back openai_model_entity.OpenaiNotStreamResponse
	if json.Unmarshal(out, &back) != nil || back.Choices[0].Message.Content != "word-q" {
		t.Fatalf("out = %s", out)
	}
}
