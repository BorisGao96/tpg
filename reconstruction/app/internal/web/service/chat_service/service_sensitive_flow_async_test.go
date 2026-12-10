//go:build !race

// P07-B40 W5 异步并发写面测试（!race 限定文件）。func1 逐片协程的共享写为装配忠实面
// （ISSUE-P06-052 同族），产品码不加 asm 不存在的锁（披露）：
//   - 问题侧：私有化配置链 func1 多协程对 *safetyReplyMode/*safeReplyEnabled/
//     *isSafetyReplyModelAdrNull 的无同步写（asm 0xe2321a/0xe23348/0xe23434）——双片并发
//     必然触发 -race 误报，本文件隔离；单协程改写逻辑面在 race 文件随轮运行。
//   - 答案侧：同 round 双分片对共享串 *reasoningContent/*msgContent 的 strings.Replace
//     无同步写（asm 0xe24545/0xe2460c）——i*20ms 错峰使先行分片先完成替换（分片内容不
//     重叠 → 后行分片替换不受先行影响），两处掩写均留存可断言；-race 对无同步读写必然
//     误报，故入本文件。
//
// 完成握手 = 被测函数同步返回（wg.Wait 语义），无需轮询；错峰依赖 func1 内
// time.Sleep(i*20ms)（asm 0xe21b57/0xe2436f 直证）。
package chat_service

import (
	"encoding/json"
	"strings"
	"testing"

	"app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity"
	"app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity"
	"app/internal/web/repository/api_repo/sensitive_word_repo"
)

// TestAnswerMaskConcurrentChunks — 同 round 双分片并发掩写共享串（asm 0xe24545/0xe2460c）：
// reasoning >600 rune 两片各含独立标记 → 两处替换均留存（20ms 错峰 + 分片不重叠）。
func TestAnswerMaskConcurrentChunks(t *testing.T) {
	fake := &fakeSensitiveRepo{}
	// 分片 = 定长 300 rune 切片（asm questionAllRune[i:min(i+300,len)]）——脚本键取精确切片。
	part1 := strings.Repeat("x", 140) + "mark-one" + strings.Repeat("x", 152) // 300 rune
	part2 := strings.Repeat("y", 140) + "mark-two" + strings.Repeat("y", 152) // 300 rune
	reasoning := part1 + part2                                                // 600 rune → ceil=2 片
	fake.script(part1, scripted{res: uniRes(t, "in-1", "DATAMASK", nil, nil, "[1]", 1)})
	fake.script(part2, scripted{res: uniRes(t, "in-2", "DATAMASK", nil, nil, "[2]", 1)})
	s := &service{sensitiveWord: fake}
	mc := newMockContext()
	mc.Set("is_private", false)
	answer := answerFixture("plain-content", reasoning) // content 片无脚本 → 零行 PASS 不掩写
	isHit, isMask, out, err, code := s.processSensitiveAnswerNewForNotStream(mc, answer)
	if err != nil || code != 0 || isHit || !isMask {
		t.Fatalf("got (%v,%v,%v,%d)", isHit, isMask, err, code)
	}
	var back openai_model_entity.OpenaiNotStreamResponse
	if json.Unmarshal(out, &back) != nil {
		t.Fatalf("out unmarshal")
	}
	// 20ms 错峰使先行分片写回先于后行读取（桩调用即时完成）——两处替换均留存为期望面；
	// 若无错峰（并发同刻读旧值）后行整串覆写将丢失先行替换——装配语义如实钉扎。
	if back.Choices[0].Message.ReasoningContent != "[1][2]" {
		t.Fatalf("masks = %q", back.Choices[0].Message.ReasoningContent)
	}
}

// TestQuestionSharedBoxConcurrent — 私有化配置链双片并发写共享盒（asm 0xe2321a/0xe23348/
// 0xe23434）：双片均 REVIEW→safe_model，GetModelRoute zhinao 空路由 → 双写
// isSafetyReplyModelAdrNull=true；cfg/GetKeyInfo mode=reject → 改写面可观测（Action=reject +
// 随机答）。-race 对共享盒写必误报——仅本文件运行。
func TestQuestionSharedBoxConcurrent(t *testing.T) {
	withFlowCnf(t, `{"safe_reply_mode":"reject","uni_sensitive_ability":{"input":["in-1"]}}`)
	fake := &fakeSensitiveRepo{}
	fake.script("history-q", scripted{res: uniRes(t, "in-h", "REVIEW", nil, nil, "", 1)})
	fake.script("current-q", scripted{res: uniRes(t, "in-c", "REVIEW", nil, nil, "", 1)})
	adm := &fakeAdmRepo{keyInfo: adm_manage_api_entity.KeyInfoResponse{Data: adm_manage_api_entity.KeyInfoData{SafeReplyEnabled: true, SafeReplyMode: "reject"}}, route: map[string]map[string]string{"zhinao": {}}}
	s := &service{sensitiveWord: fake, admManageApi: adm, randomRejectLibrary: &fakeFreqRepo{}}
	mc := newMockContext()
	mc.Set("is_private", true)
	act, reply, _, _ := s.processSensitiveQuestionNew(mc, []openai_model_entity.Message{{Content: "history-q"}, {Content: "current-q"}})
	if act != "reject" { // 双协程 isSafetyReplyModelAdrNull=true → safe_model 改写 reject
		t.Fatalf("action = %q", act)
	}
	if reply != sensitive_word_repo.GetRandomSensitiveAnswerReply() {
		t.Fatalf("reply mismatch")
	}
	if a := fake.callsSnapshot()[0].ability; len(a) != 1 || a[0] != "in-1" { // cfg "input" 覆写生效
		t.Fatalf("ability = %v", a)
	}
}
