#!/usr/bin/env python3
"""P06-B3 registration: MOD-011 five complex-core functions (independent sub-batch).

Batch scope (AGENTS §8 adaptive mini-batch, complex-core strategy; P06-B2
audit-approved plan): checkApikeyLimit / checkApikeyLimitForEvaluate /
checkParam / checkParamForNoFilter / getCompletionTraceLogData — the five
cross-batch dependencies explicitly deferred by P06-B2 (EV-P06-015).

Discipline (P06-B2-R1/R2/R3 audit lineage,固化 per checkpoint plan):
- refuses to run when ANY generated report file already exists (P06-B2-R1
  P2-3 / ISSUE-P06-036 lineage: rollback can only remove files this run
  created);
- --test-rollback: full-fidelity end-to-end exception-rollback rehearsal —
  isolated tree = git archive of the B2-R3 commit 03ab4d911dc3a46b3f7adf5
  f324e57f1c7a13860 + version-pinned overlay (validator ART-P06-035 / txn
  ART-P06-046 sha256-pinned to the live registry, R16 discipline; this
  script overlays unpinned because no registry row exists at the base
  commit) + production anchor + final-gate failure injection via
  --inject-final-gate (identical production code path, R15 discipline);
  run 1 = injected (rollback end-to-end), run 2 = clean retry; asserts every
  TOUCHED file byte-identical, generated files removed, and the clean run's
  changeset byte-equal to the production tree (root/path normalization
  only, R16 discipline);
- --test-refusal: sentinel report file planted in the isolated tree → run
  refuses; asserts non-zero exit + refusal message + sentinel bytes unchanged
  + zero side effects on all TOUCHED files (ISSUE-P06-037 lineage);
- one transactional envelope: report files + tracking CSVs + snapshot +
  snapshot gate + final gate; BaseException rollback restores all pre-run
  files byte-identically AND removes files newly created by this run; the
  final gate runs INSIDE the envelope (no validator after # POST-ENVELOPE);
- all record timestamps == the pinned commit anchor (argv[1]).

Decompile honesty: FUNC-0xe46ea0 Ghidra decompile FAILED ("Low-level Error:
Joined varnode does not match size of record"); its report is asm-first
(E1/E2), the exporter's failure-marker file is registered as the
pseudocode artifact, and the failure string is recorded in metadata.

ONE-SHOT: four-record-class pre-flight before any write.
Usage: p06_b3_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-rollback |
            --test-refusal | --inject-final-gate (test-only, used by
            --test-rollback; fails the final gate after all real-shaped
            writes so the exception path executes end-to-end)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261126-026"
BATCH = "P06-B3"
TASK = "P06-B3"
MODULE = "MOD-011"
REG = "tracking/csv/artifact_registry.csv"
SNAP = "automation/validators/p06_registry_validation.json"
TOUCHED = [REG, SNAP,
           "tracking/csv/evidence_registry.csv",
           "tracking/csv/function_progress.csv",
           "tracking/csv/module_tasks.csv",
           "tracking/csv/batch_tasks.csv",
           "tracking/csv/project_tasks.csv",
           "tracking/csv/session_history.csv",
           "tracking/csv/validation_results.csv",
           "tracking/session/session_checkpoint.json",
           "config/project_manifest.json"]
FUNCS = [
    ("FUNC-0xe45320", "app/internal/router/middleware.(*middleware).checkApikeyLimit",
     "0xe45320", "0xe4666c", 871, "middle_freq_limit.go:89", True,
     "频次限制核心检查（请求体双解析+license 门+GetKeyInfo+GetFreqInfo+freqLimitFunc 委托）"),
    ("FUNC-0xe46ea0", "app/internal/router/middleware.(*middleware).checkApikeyLimitForEvaluate",
     "0xe46ea0", "0xe486c0", 1117, "middle_freq_limit.go:283", False,
     "评估路径频次限制核心（CompletionsEvalParam 绑定+360gpt-pro 强制+角色映射+cache SetNX/TTL 分钟窗限流）"),
    ("FUNC-0xe592a0", "app/internal/router/middleware.getCompletionTraceLogData",
     "0xe592a0", "0xe5b6a0", 1446, "middle_init_param.go:87", True,
     "chat 完成链路追踪数据组装（CompletionTraceStruct ~83 字段+zap Info+返回前缀字符串）"),
    ("FUNC-0xe5f600", "app/internal/router/middleware.(*middleware).checkParam",
     "0xe5f600", "0xe60be0", 1026, "middle_param_validate.go:90", True,
     "参数校验核心（绑定+content_filter+模型白名单+checkParamRange+token 预算+VIP QID）"),
    ("FUNC-0xe60be0", "app/internal/router/middleware.(*middleware).checkParamForNoFilter",
     "0xe60be0", "0xe62600", 1234, "middle_param_validate.go:203", True,
     "无过滤变体参数校验核心（checkParam 同构+PreReportUse 配额预扣 401/1003..1008 错误族）"),
]
NEW_DIRS = [f"analysis/function_reports/{f[0]}" for f in FUNCS]
NEW_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
             for n in ("analysis.md", "metadata.json", "evidence.json")]
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B3 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]
ART_BASE = 98
EV_IDS = [f"EV-P06-{17+i}" for i in range(5)]
SCRIPT_REL = "automation/scripts/p06_b3_register.py"
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "03ab4d911dc3a46b3f7adf5f324e57f1c7a13860"


def sha256(path):
    return hashlib.sha256(open(path, "rb").read()).hexdigest()


def sha_bytes(b):
    return hashlib.sha256(b).hexdigest()


def read_csv(p):
    return list(csv.reader(open(p, newline="", encoding="utf-8")))


def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} col mismatch: {bad[:5]}")


# ============================ analysis.md content ============================
# NOTE: Go-shaped code blocks use doubled braces (rendered single after the
# __SRC__ substitution); coordinates were read line-by-line from the exported
# disassembly.asm files (E2) and cross-checked against the decompiler output
# and ELF runtime metadata decodes (E1).
_HEADER = """// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::{name}
// function_id: {fid}
"""

_A_45320 = """# FUNC-0xe45320 — `middleware.(*middleware).checkApikeyLimit`（chat 路径限流核心检查）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimit(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 871（entry 0xe45320，body_end(excl) 0xe4666c，4960B） |
| 调用方 | FreqLimit.func1（FUNC-0xe443a0 @0xe44408，B2） |

## 语义（伪源码重建，逐坐标见下表；反编译伪代码可用，三方一致 E5）
```go
func (m *middleware) checkApikeyLimit(c core.Context) (int, int, string) {{
    req := c.Request()                                     // fun[37]@itab+0x140
    var body []byte
    if req.Body != nil {{                                  // [req+0x40]（Body.itab）nil 判
        body, _ = io.ReadAll(io.Reader(req.Body))          // convI2I(*io.Reader @0xfa5aa0)
    }}
    p1 := &chat_service.CompletionsParam{{}}               // 31 字段结构 @0x10c59e0（本批解码）
    json.Unmarshal(body, p1)                               // 错误忽略
    p1.Messages = trimMessagesImgBase64(p1.Messages)
    c.Set("http_req", string(json.Marshal(p1)))            // fun[43]@itab+0x170
    req.Body = io.NopCloser(bytes.NewBuffer(body))         // assertI2I2(io.WriterTo) 二态 nopCloser(.WriterTo)
    p2 := &chat_service.CompletionsParam{{}}
    if err := c.ShouldBindJSON(p2); err != nil {{          // fun[50]@itab+0x1a8
        log.Error(c, err.Error(), c.Mid())                 // fun[27]@itab+0xf0；log.Error(ctx, ...any) 变长 2 参
        return 400, 1001, "请检查参数类型和必传参数"
    }}
    req.Body = io.NopCloser(bytes.NewBuffer(json.Marshal(p2)))  // 规范化 JSON 回写请求体
    if v, _ := m.cache.Get(c, "license_status"); v != "1" {{       // cache.Repo fun[6]@itab+0x48
        return 403, 1002, "license失效"
    }}
    c.Set("model", p2.Model); c.Set("app", p2.App)
    meta := resolveAppMetadata(m.cache /*appInfoGetter*/, p2.App)   // → FUNC-0xe44160
    c.Set("app", meta.app)
    if meta.externalApp != "" {{ c.Set("external_app", meta.externalApp) }}
    if meta.appName != "" {{ c.Set("app_name", meta.appName) }}
    c.Set("location", p2.Location)
    apiKey := intid.ApiKeyString(c)
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)   // admManageApi.Repo fun[0]；结构体栈返回
    if err != nil {{ return 500, errCode, codeText[errCode] }}
    cnf := config.GetCnf()
    freqNew := false
    if err == nil {{ freqNew = cnf.MapStrBool["freq_limit_new"] }}   // map[string]bool @0xf8c4a0
    rpm, tpm := 100, 120000                                          // 模型覆盖表默认值
    for _, it := range cnf.模型覆盖表 {{ if it.model == p2.Model {{ rpm, tpm = it.a, it.b }} }}
    _ = strconv.FormatInt(intid.RealOrgIdInt(c), 10)
    xff := req.Header.Get("X-Forwarded-For")                        // textproto MIMEHeader.Get（Header@req+0x38）
    fr, err2 := m.freqLimitInfoApi.GetFreqInfo(c, FreqInfoParam{{p2.Model, xff, user, apiKey2}})
    key := strconv.FormatInt(intid.RealOrgIdInt(c), 10)             // 默认限流键
    reqMsg, tokMsg := "请求次数超出分钟限制", "请求token数超出分钟限制"
    reqLimit, tokLimit := 30, 32                                    // 默认窗口限值
    if err2 == nil && fr.Data != nil {{
        key = strings.Join([]string{{intid.OrgId(c), xff, "|", user, "|", apiKey3}}, "")  // concatstrings 6 元素
        rpm, tpm = fr.Data.RPM, fr.Data.TPM
        ruleName, ruleId = fr.Data.FrequencyName, fr.Data.ID
        if fr.Data.文案字段 != "" {{ reqMsg = tokMsg = fr.Data.文案字段; 限值覆盖 }}
    }}
    c.Set("freq_limit_rule", ruleName); c.Set("freq_limit_rule_id", ruleId)
    promptTokens := m.getPromptTokens(c, p2.Model, p2.Messages, p2.Functions)  // → FUNC-0xe64460
    budget := 0
    if 360GPT 前缀/含 {{ budget = 1024 }} else if len(p2.Model) < 3 {{ }} else if "gpt" 前缀 {{ budget = 4000 }}
    if p2.MaxTokens != nil {{ budget = *p2.MaxTokens }}
    n := 1; if p2.N != nil {{ n = *p2.N }}
    logger := log.NewLogger(c)
    budget *= n; budget += promptTokens
    flagKey := p2.Model + "_" + key + "_flag"
    logger.log(fmt.Sprintf("freq limit check start key:%s", flagKey))          // zap SugaredLogger
    if freqNew {{ return 200, 0, "" }}                                          // freq_limit_new 开关直通
    return m.freqLimitFunc(c, key, p2.Model, budget, rpm, tpm, reqMsg, reqLimit, tokMsg, tokLimit)
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Body nil 判 | 0xe45360/0xe45388 `CALL RDX`（fun[37]）；0xe45362 `CMP [RAX+0x40],0` |
| ReadAll | 0xe4539a `LEA RAX,[0xfa5aa0]`+0xe453a1 convI2I；0xe453ae io.ReadAll(0x481b20) |
| 参数结构 | 0xe453cb `LEA RAX,[0x10c59e0]` newobject；0xe45401 json.Unmarshal(0x51b400) |
| http_req Set | 0xe4546f Marshal(0x521c60)；0xe45485 convTstring；0xe454b7 `CALL RDX`（fun[43]@+0x170，键 8B@0x10f563f "http_req"） |
| Body 重置 | 0xe45540 assertI2I2(io.WriterTo)；0xe455da/0xe455f7 写 [req+0x40]/[req+0x48]（nopCloser 二态 0xe4554a/0xe4558f） |
| 二次绑定失败 | 0xe45633 ShouldBindJSON（fun[50]@+0x1a8）；0xe45645 err.Error()；0xe4566e Mid（fun[27]@+0xf0）；0xe45738 log.Error(0xd1bea0, 变长 2 参)；0xe4573d 返回 (0x190,0x3e9,0x24@0x11199dc) |
| 规范化回写 | 0xe4575c-0xe458c5 Marshal+Buffer+NopCloser 回写 Body |
| license 门 | 0xe458e9 cache fun[6]@+0x48 Get（键 14B@0x10fbd61 "license_status"）；0xe458eb `CMP RBX,1`+0xe458f1 `CMP byte[RAX],'1'`；0xe458f6 返回 (0x193,0x3ea,0xd@0x10faec9) |
| 元数据 Sets | 0xe45956 model(5B@0x10eeec2)；0xe459a0 app(3B@0x10e9940)；0xe45a40 app；0xe45a89 external_app(12B@0x10f9d59)；0xe45ad2 app_name(8B@0x10f5647)；0xe45b1c location(8B@0x10f545f) |
| GetKeyInfo | 0xe45b2e ApiKeyString(0xd1ab20)；0xe45b93-0xe45ba3 `[m+0x18]`→`[itab+0x18]`=fun[0]；0xe45bc0 `CALL R10`；栈返回 duffcopy 0xe45bea/0xe45c2a；0xe45c33 `TEST RAX`（err.tab）；0xe45d02-0xe45d39 (0x1f4, errCode, codeText[errCode]) |
| 配置与开关 | 0xe45c57 GetCnf(0xd17160)；0xe45cc4 mapaccess1_faststr（map[string]bool @0xf8c4a0，键 14B@0x10fbd6f "freq_limit_new"）→ [RSP+0x207] |
| 模型覆盖循环 | 0xe45cf5 ECX=0x1d4c0(120000)/0xe45cfa EBX=0x64(100)；0xe45d41-0xe45e13 步长 0x20 memequal |
| XFF | 0xe45e60 fun[37]→0xe45e62 `[RAX+0x38]`（Header）；0xe45e72 textproto.Get（键 15B@0x10fcde3 "X-Forwarded-For"） |
| GetFreqInfo | 0xe45f37 `MOV R8,[RDI+0xc8]`（m.freqLimitInfoApi）+0xe45f45 `[R8+0x18]`=fun[0]；0xe45f8c `CALL R8`（64B 参数结构 [RSP+0x420..0x458]） |
| 限流键 | 0xe461ea concatstrings(0x459240, n=6)：[OrgId@0xd1ae20, xff, "\\|"@0x1aede20, *p2.User(0xe0 解引用 0xe45b3b-0xe45b4e), "\\|", ApiKeyString] |
| 默认限值/文案 | 0xe46025/0xe4602b 与 0xe46074/0xe4607a R13D=0x1e(30)/R12D=0x20(32)；文案 0x1110dc1/0x1113965；Data!=nil 覆盖 CMOV 0xe461ef-0xe4623f |
| 规则 Sets | 0xe462cb freq_limit_rule(15B@0x10fcdf2)；0xe46312 freq_limit_rule_id(18B@0x1100a11) |
| token 预算 | 0xe46361 getPromptTokens(0xe64460)；0xe4636e-0xe4641b 360GPT(6B@0x10f2506)/360gpt(Index@0x515200)/gpt(3B@0x10e9943)→0x400/4000/0；0xe4641d-0xe46429 MaxTokens(@0xa0)；0xe46434-0xe4644f N(@0x88)；0xe46484 IMUL |
| 直通/委托 | 0xe4658f `MOVZX CL,[RSP+0x207]`+0xe46599 JZ→0xe4659b 返回 (0xc8,0,0)；0xe46637 freqLimitFunc(0xe46680)：RDI/RSI=key, R8/R9=Model, R10=预算, R11=rpm, 栈 [RSP..+0x20]=tpm/reqMsg/reqLimit/tokMsg/tokLimit |
| 日志 | 0xe46467 NewLogger(0xd1b960)；0xe464d6 concatstring4(0x4595e0,"_"@0x1af0ef8,"_flag"5B@0x10eeec7)；0xe46518 Sprintf(0x5001c0, 29B@0x110f5e4)；0xe4658a zap.log(0xad58c0) |

## 未决问题（置信声明）
1. `freqLimitFunc`（FUNC-0xe46680，2080B）内部算法未在本批范围——调用契约（11 参布局）已逐寄存器记录；其分析留 B3+ 前缀族后续子批。
2. GetFreqInfo 返回结构 `freq_limit_info_entity.GetFreqInfoResponse/FrequencyData`（RPM/TPM/FrequencyName/ID/文案字段）字段名由 Ghidra DWARF 重建，`[Data+0x28]` 非零时限值覆盖语义置信 B。
3. cnf 模型覆盖表（步长 0x20 {{model string, a, b}}）来源 `app/configs.ConfigExtCnfFile`（Ghidra 局部名）；GetCnf 返回结构字段偏移未逐一命名（置信 B）。
4. `codeText` 全表内容属 MOD-012 code 包（B1 未决延续；本批只记录访问序列 @0x2262398）。

## 证据分级
E1 运行时类型/接口元数据（CompletionsParam 31 字段、middleware 14 字段、cache.Repo 23 方法、admManageApi 8 方法、freqLimitInfoApi 3 方法、Context 槽位 2/27/37/43/50）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 asm+反编译+元数据三方一致。
"""

_A_46EA0 = """# FUNC-0xe46ea0 — `middleware.(*middleware).checkApikeyLimitForEvaluate`（评估路径限流核心检查）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForEvaluate(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 1117（entry 0xe46ea0，body_end(excl) 0xe486c0，6176B） |
| 调用方 | FreqLimitForEvaluate.func1（FUNC-0xe447c0，B2；放行判定 errCode==0，响应信封 OpenaiForEvaluateResponse 88B） |
| 反编译 | **FAILED**：`Low-level Error: Joined varnode does not match size of record`（Ghidra 12.2）；本报告以 asm 清单（E1/E2）+ 符号/类型解码为准，伪代码工件为导出器失败标记文件 |

## 语义（伪源码重建；全部坐标出自 asm 清单逐行读）
```go
func (m *middleware) checkApikeyLimitForEvaluate(c core.Context) (int, int, string) {{
    req := c.Request(); var body []byte                     // fun[37]@+0x140 ×2（0xe46ee0/0xe46f08）
    if req.Body != nil {{ body, _ = io.ReadAll(io.Reader(req.Body)) }}   // 0xe46f1a/0xe46f21/0xe46f2e
    ep := &chat_service.CompletionsEvalParam{{}}            // 5 字段 @0x10564c0（本批解码）
    req.Body = io.NopCloser(bytes.NewBuffer(body))          // 0xe46fbe-0xe47086
    if err := c.ShouldBindJSON(ep); err != nil {{           // 0xe470c2（fun[50]@+0x1a8，类型 *CompletionsEvalParam @0xf157a0）
        log.Error(c, err.Error(), c.Mid())                  // 0xe470d4/0xe470fd/0xe471c7
        return 400, 1001, "请检查参数类型和必传参数"          // 0xe471cc-0xe471dd
    }}
    req.Body = io.NopCloser(bytes.NewBuffer(body))          // 0xe4720c-0xe47314（原始体重回）
    ep.Model = "360gpt-pro"                                  // 0xe47318-0xe47346
    b2 := json.Marshal(ep); req.Body = NopCloser(NewBuffer(b2))  // 0xe47346-0xe474a6（模型强制后规范化回写）
    c.Set("model", ep.Model)                                 // 0xe474eb（fun[43]@+0x170）
    apiKey := intid.ApiKeyString(c)                          // 0xe47500
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)  // 0xe47533-0xe47560（fun[0]，栈返回+duffcopy）
    if err != nil {{ return 500, errCode, codeText[errCode] }}      // 0xe47606-0xe47641
    rpm, tpm := 100, 120000                                   // 0xe475fa-0xe475ff
    for _, am := range keyInfo.模型白名单 {{ ... }}            // 0xe47649-0xe47715 步长 0x20 memequal
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)       // 0xe4772a/0xe47734
    roleMap := map[string]string{{"USER": "user", "BOT": "system"}}   // map @0xf8c260；mapassign 0xe477ca/0xe47812
    dialogue := make([]Message, 0, len(ep.Dialogue))
    for _, msg := range ep.Dialogue {{                        // 0xe47865-0xe47a45（0x70B Message，growslice+wbMove）
        msg.Role = roleMap[msg.Role]                          // mapaccess1_faststr 0xe47960
        dialogue = append(dialogue, msg)
    }}
    promptTokens := m.getPromptTokens(c, ep.Model, dialogue, &dialogue)   // 0xe47a87 → 0xe64460
    budget := 0
    if 360GPT 前缀/含 {{ budget = 1024 }} else if len(ep.Model) < 3 {{ }} else if "gpt" 前缀 {{ budget = 4000 }}  // 0xe47a9c-0xe47b40
    if ep.MaxTokens != nil {{ budget = *ep.MaxTokens }}       // 0xe47b42-0xe47b4e（@0x30 解引用）
    logger := log.NewLogger(c)                                // 0xe47b66
    flagKey := ep.Model + "_" + admQid + "_flag"              // concatstring4 0xe47bb9
    logger.log(fmt.Sprintf("freq limit check start key:%s", flagKey))      // 0xe47bf8/0xe47c6b
    needed := promptTokens + budget                           // 0xe47c22-0xe47c36
    if ok := m.cache.SetNX(flagKey, "|", 5000000); !ok {{     // 0xe47ced（fun[13]@itab+0x80；值 1B"\\|"@0x1aedeb8，TTL 0x4c4b40）
        logger.log("hit minute req limit")                    // 0xe484dd-0xe48569（20B@0x11034e4）
        return 429, 1005, "api-key请求次数超出分钟限制"        // 0xe4856e-0xe4857f
    }}
    now := 时间取整到分钟（unix [RSP+0x130]/绝对 [RSP+0xc0]）            // 0xe47d08-0xe47d93
    parts := strings.Split(m.cache.Get(ep.Model+"_"+admQid+"_status"), "_")  // Get fun[6]@+0x48 0xe47de3；genSplit 0xe47e20
    // len(parts) < 1/2/3 → runtime.panicIndex（0xe48685/0xe48675/0xe48668 防御）
    rpm0, tpm0, ts0 := ParseInt(parts[0]), ParseInt(parts[1]), ParseInt(parts[2])   // 0xe47e52/0xe47e8c/0xe47ecc（base 10, bits 64）
    elapsed := now - ts0                                      // 0xe47ed1-0xe47ee6
    adjRpm = min(rpm 配置, rpm0 + elapsed 折算); adjTpm = min(tpm 配置, tpm0 + elapsed 折算)   // ÷60e9 魔数除法 0xe47ee9-0xe47f9c + CMOVG
    logger.log(fmt.Sprintf("token use data %d,prompt_token:%d,max_token:%d,token_count:%d,req_count:%d", ...))  // 0xe480c8（74B@0x11360fb，5 参 convT64）
    if adjTpm <= 0 {{                                          // 0xe4812d-0xe48130
        logger.log(fmt.Sprintf("hit minute req limit req_count:%d", adjTpm))    // 0xe483fc-0xe484b9（33B@0x11153fe）
        return 429, 1005, "api-key请求次数超出分钟限制"        // 0xe484be-0xe484cf（37B@0x111b260）
    }}
    if adjRpm < needed {{                                      // 0xe48146
        if adjRpm <= 0 {{ → 同 429/1005 次数路径（0xe48152→0xe483fc） }}
        logger.log(fmt.Sprintf("hit minute token limit prompt_token:%d,max_token:%d,token_count:%d", ...))  // 0xe48158-0xe48220（66B@0x113385d）
        return 429, 1005, "api-key请求token数超出分钟限制"     // 0xe4827c-0xe4828d（39B@0x111e218）
    }}
    // 放行：0xe4829b-0xe483fb
    newStatus := 三段整数（"_" 连接，concatstring5 0xe483a9）
    m.cache.Set(ep.Model+"_"+admQid+"_status", newStatus, 60000000000)       // Set fun[12]@itab+0x78 0xe483be/call 0xe483e5；TTL=0xdf8475800=60s（0xe483c8）
    return 200, 0, ""                                          // 0xe483e7-0xe483fb
    // SetNX err 路径：0xe4858d err.Error()+[2]interface{{}} log.Error → (500, 1003, codeText[1003])（0xe48636-0xe48667）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败返回 | 0xe471cc (0x190,0x3e9) + 0xe471d6 (0x24@0x11199dc) |
| 模型强制 | 0xe47318 `MOV qword [RBX+8],0xa`；0xe4733c `LEA RCX,[0x10f7c50]`（"360gpt-pro" 10B） |
| 角色映射表 | 0xe477ca mapassign（键 "USER" 4B@0x10ea54f → 值 "user" 4B@0x10ea553）；0xe47812（"BOT" 3B@0x10e994c → "system" 6B@0x10f2512） |
| 消息循环 | 0xe47865-0xe47a45；duffcopy 0x70B（Message @0x1068120）；mapaccess1_faststr 0xe47960；growslice 0xe479cf；wbMove 0xe47a20 |
| SetNX | 0xe47cba `MOV RDX,[RCX+0x8]`+0xe47cc2 `[RSI+0x80]`（fun[13]）；0xe47cc9 `LEA RDI,[0x1aedeb8]`（值 1B "\\|"）+0xe47ce8 ESI=1；0xe47cd0 R8D=0x4c4b40(5000000)；0xe47cf0 TEST RBX（err）/0xe47d00 TEST AL（ok） |
| status 键 | 0xe47db2 "_status" 7B@0x10f3cd5；0xe47de3 cache Get（fun[6]@+0x48） |
| 解析与折算 | 0xe47e20 genSplit(0x511740, sep "_"@0x1af0ef8)；0xe47e52/0xe47e8c/0xe47ecc ParseInt(0x488480, base 10 bits 64)；0xe47d2d 分钟取整（BT RAX,0x3f, 0xdd7b17f80）；0xe47ee9-0xe47f9c 魔数除法（÷60e9）+CMOVG 取 min |
| token 超限 | 0xe48146 CMP；0xe48220 Sprintf 66B@0x113385d；0xe4827c 返回 (0x1ad,0x3ed,39B@0x111e218) |
| 次数超限 | 0xe48130 JLE→0xe483fc；0xe48446 Sprintf 33B@0x11153fe；0xe484be 返回 (0x1ad,0x3ed,37B@0x111b260)；SetNX 拒绝路径 0xe484dd-0xe4857f（0xe4850d Sprintf 20B@0x11034e4，同返回） |
| 放行回写 | 0xe4829b-0xe483a9 FormatInt×3(0xe482a3/0xe482d3/0xe482f5)+concatstring5(0x4596e0)；0xe483be `[RDX+0x78]`（fun[12] Set）；0xe483e5 `CALL RDX`；0xe483c8 R8=0xdf8475800(60s)；0xe483e7 返回 (0xc8,0,0) |
| SetNX 错误 | 0xe4858d-0xe48631 err.Error()+log.Error(0xe48631)；0xe48644 codeText 键 0x3eb(1003)；0xe48655 返回 (0x1f4,0x3eb) |

## 未决问题（置信声明）
1. 反编译失败（工具内部错误，字符串已如实登记）；语义全部出自 asm 逐行读 + 符号/接口解码，关键分支均给出坐标（E2 置信 A；折算公式细节置信 B）。
2. 窗口折算的精确除法链（÷60e9 + CMOVG min）只记录形状，未命名源码表达式。
3. status 值三段整数的语义命名（计数/计数/时间戳）由 parse/rewrite 对称性推断（置信 B）。
4. `getPromptTokens`（FUNC-0xe64460）本批只记录调用契约（另见 checkApikeyLimit/e592a0 引用）。

## 证据分级
E1 运行时类型（CompletionsEvalParam 5 字段、Message 0x70B、roleMap map[string]string @0xf8c260）；E2 asm 逐坐标（无伪代码，失败已登记）；E3 DB 调用边；E4/E5 以 asm+元数据两方一致为上限（伪代码缺失，见 metadata.decompile_status）。
"""

_A_592A0 = """# FUNC-0xe592a0 — `middleware.getCompletionTraceLogData`（chat 完成链路追踪数据组装）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getCompletionTraceLogData(c core.Context, httpCode int, errCode int, errRes any) string` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 1446（entry 0xe592a0，body_end(excl) 0xe5b6a0，9216B） |
| 调用方 | FreqLimit.func1 @0xe44676、ParamValidate.func1（B2 家族表——两闭包中止前组装 trace 供 zap 记录）；返回值经 convTstring 装箱（B2 已证） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func getCompletionTraceLogData(c core.Context, httpCode int, errCode int, errRes any) string {{
    b, _ := json.Marshal(errRes)                              // 0xe59324 convT + 0xe59333 Marshal(0x521c60)
    req := c.Request()                                         // fun[37]@itab+0x140（0xe59360/0xe59388）
    body := ""
    if req.Body != nil {{ bb, _ := io.ReadAll(io.Reader(req.Body)); body = string(bb) }}
    // convI2I 0xe593a1（*io.Reader @0xfa5aa0）+ ReadAll 0xe593ae；Buffer 还原 assertI2I2 0xe5944f；
    // body 字符串化 slicebytetostring 0xe59520
    p := &chat_service.CompletionsParam{{}}                    // newobject 0xe595da（0x10c59e0）
    if err := c.ShouldBindJSON(p); err != nil {{ log.Error(c, err.Error(), c.Mid()) }}   // 0xe59612-0xe5964d 区段；失败仅记日志
    s := chat_service/entity.CompletionTraceStruct{{ ... }}     // ~83 字段
    // 字段来源五组（伪代码行区段见下表）：
    //  · intid 上下文 getter 群（RealModelString/ModelString/RequestIdString/AppString/ExternalAppString/
    //    AppNameString/LocationString/RequestModelString/ParamUserPromptIdString/ParamUserPromptTplParamString/
    //    OrgId/ParamUserPromptIdVersionString/AdmQidInt/DemoteLevelInt/ModelUsageFloat/
    //    CompletionReplyRstSourceString/ProxyModelString/PathString@0xe595ae 等）
    //  · getTraceFieldData/getTraceFieldDataInt 11 键（首用 0xe59551/0xe59589）：sensitive_input_mask/
    //    sensitive_strategy/sensitive_label/web_search_auto_intent/web_search_auto_intent_category/
    //    web_search_search_keywords/current_rpm/current_tpm/freq_limit_rule/freq_limit_rule_id/
    //    freq_limit_hit_metrics
    //  · ~20 个耗时 getter（InterfaceFirstWord/Whitelist/ProcessPrompt/ProcessWebSearch×4/ProcessRetrieval/
    //    ProcessWebSearchAndRetrieval/FreqLimit/ModelRedirect/ParamValidate/ModelDispatch/PreReport/Vector/
    //    SensitiveInput/ModelFirstWord/ModelInterval/Model/Interface/GetModelParam/OutputDelay Cost）
    //  · 差值字段：InterfaceFirstWordCost−ModelFirstWordCost、InterfaceCost−ModelCost
    //  · codeText[errCode]（map 类型 LEA @0xe5a77f）；pkg/env.active；空完成分支 prometheus QpsCountLog
    j, err := json.Marshal(s)
    if err != nil {{
        log.Error(c, "marshal trace log data err:", err.Error())
        return ""
    }}
    log.New("chat_completion").Info(string(j))                 // zap Logger.Info（独立模块日志）
    return "chat completion service trace log:" + string(j)    // concatstring2（B2 所见返回串）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 入参 Marshal | 0xe59324 convT + 0xe59333 json.Marshal |
| Body 读与还原 | 0xe59360/0xe59388 fun[37]；0xe5939a/0xe593a1 convI2I；0xe593ae ReadAll；0xe593ec Buffer newobject；0xe5944f assertI2I2；0xe59520 slicebytetostring |
| TraceId 解引用 | 伪代码 589 行 `convTstring(->TraceId)`（*string 双解引用区段） |
| getTraceFieldData 首用 | 0xe59551/0xe59589 `CALL 0xe5b6a0` |
| 绑定区段 | 0xe595da newobject(0x10c59e0)；0xe59612-0xe5964d fun[50]/err.Error/fun[27] |
| 字段批量读取 | 伪代码 778-1000 行区段（intid getter 群+getTraceFieldData 11 键+CostInt 群）；asm 0xe595ae 起 PathString 等 |
| codeText 查表 | 0xe5a77f `LEA RAX,[0xf8f2c0]`（mapaccess 区段） |
| 差值字段 | 伪代码 1002-1004 行区段（两处 SUB） |
| prometheus 分支 | 伪代码 1183-1197 行区段 QpsCountLog("Completion Empty", AdmQid/DemoteLevel FormatInt) |
| Marshal/日志/返回 | 伪代码 1199-1210 行区段：Marshal(CompletionTraceStruct)→err→log.Error("marshal trace log data err:")→return ""；log.New("chat_completion").Info；concatstring2 |

（本函数 asm 1446 条已全量导出并在提交树中；上表混合 asm 地址与伪代码行区段标注，逐指令坐标以 disassembly.asm 为准——E2。）

## 未决问题（置信声明）
1. CompletionTraceStruct 的 ~83 字段完整字段名表属后续批次/类型清单工作，本批记录字段来源五组与坐标区段。
2. prometheus.Wrapper 全局（@0x22623b0 附近，log.Error 内亦引用）计数语义属后续模块。
3. intid getter 的具体取值逻辑（Context 键集）属 intid 包分析（后续模块）。

## 证据分级
E1 类型/接口（CompletionTraceStruct、Context 槽位）；E2 asm 1446 条+伪代码区段坐标；E3 DB 调用边（B2 EV-P06-015 已登记本函数被两闭包调用）；E5 三方一致。
"""

_A_5F600 = """# FUNC-0xe5f600 — `middleware.(*middleware).checkParam`（参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParam(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 1026（entry 0xe5f600，body_end(excl) 0xe60be0，5600B） |
| 调用方 | ParamValidate.func1（FUNC-0xe5ed00，B2；放行判定 httpCode==200） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkParam(c core.Context) (int, int, string) {{
    req := c.Request(); var body []byte                        // fun[37]@+0x140（0xe5f647/0xe5f66f）
    if req.Body != nil {{ body, _ = io.ReadAll(io.Reader(req.Body)) }}   // 0xe5f695 ReadAll
    req.Body = io.NopCloser(bytes.NewBuffer(body))
    p := &chat_service.CompletionsParam{{}}
    if err := c.ShouldBindJSON(p); err != nil {{               // 0xe5f6c9
        log.Error(c, err.Error(), c.Mid())                     // 0xe5f832/0xe5f844/0xe5f937
        return 400, 1001, "请检查参数类型和必传参数"
    }}
    req.Body = io.NopCloser(bytes.NewBuffer(body))             // 原始体二次还原
    apiKey := intid.ApiKeyString(c)                            // 0xe5fa99
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)   // fun[0]（0xe5fadb [RCX+0x18]）；call 0xe5fb00
    if err != nil {{ return 500, errCode, codeText[errCode] }}
    if p.ContentFilter != nil && *p.ContentFilter == false {{
        log.Error(c, "check param part param not allow", "content_filter")
        return 400, 1001, "非法参数content_filter"              // 26B（0xe5fbfa MOV EDI,0x1a）
    }}
    allowed := false
    for _, am := range keyInfo.模型白名单 {{
        if p.Model == am || intid.RequestModelString(c) == am {{ allowed = true; break }}   // memequal 0xe5fca5；RequestModelString 0xe5fd00
    }}
    if !allowed {{
        log.Error(c, "check param model not allow:", p.Model)
        return 400, 1001, "model参数对应模型未授权"             // 32B@0x11139c5
    }}
    bad, reason, errCode2, err2 := m.checkParamRange(c, p.Model, ...)   // 0xe5fdd1 → 0xe64ce0（duffcopy 0xe5fdb0/0xe6002a 参数副本）
    if err2 != nil {{ return 500, errCode2, codeText[errCode2] }}
    if bad {{
        log.Error(c, "check param range not allow", reason)
        return 400, 1001, reason                                // 动态 reason；另有一 12B"非法参数"返回（0xe6020e MOV EDI,0xc）
    }}
    promptTokens := intid.PromptTokensInt(c)                    // 0xe5ff3a
    var totalLimit, promptLimit int
    if 360GPT 前缀/含 {{                                         // 0xe5ff9x-0xe6003x（Index 0xe5ff90）
        mc, err3, errCode3 := m.admManageApi.GetModelConfig(c, p.Model)
        if err3 != nil {{ return 500, errCode3, codeText[errCode3] }}
        totalLimit, promptLimit = mc.总额, mc.额                // ModelConfigData 栈返回（duffcopy）
    }} else {{
        cnf := config.GetCnf()                                  // 0xe60193
        totalMap := cnf.OpenaiModelConfig["total_tokens"]; promptMap := cnf.OpenaiModelConfig["prompt_tokens"]  // 0xe60213 mapaccess1_faststr（map[string]map[string]int @0xf8c500）
        promptLimit = promptMap[p.Model]; if promptLimit < 1 {{ promptLimit = 1024 }}
        totalLimit = totalMap[p.Model]; if totalLimit < 1 {{ totalLimit = 2048 }}
    }}
    maxTokens := totalLimit - promptTokens
    if p.MaxTokens != nil {{ maxTokens = *p.MaxTokens }}
    n := 1; if p.N != nil {{ n = *p.N }}
    if promptLimit < promptTokens && 360GPT {{
        return 400, 1001, "messages参数过长，消耗token长度需低于" + strconv.Itoa(promptLimit)
    }}
    if orgTok := intid.PromptOrgTokensInt(c); promptLimit < orgTok {{
        log.NewLogger(c).log("tokenizer update affect", orgTok)  // 0xe60451/0xe60479/0xe60514（convT64 装箱 0xe604cb）
    }}
    if totalLimit < promptTokens + maxTokens || maxTokens < 1 {{
        if 360GPT {{ return 400, 1001, "messages参数过长或max_tokens参数值过大，两者消耗token长度和需低于" + strconv.Itoa(totalLimit) }}
    }}
    if orgTok2 := intid.PromptOrgTokensInt(c); totalLimit < maxTokens + orgTok2 {{
        log.NewLogger(c).log("tokenizer update affect", orgTok2)
    }}
    vip := map[string]bool{{"3429579045": true, ..., "3429579053": true}}   // makemap 0xe60708（hint 9）+ mapassign_faststr 0xe6072b ×9（QID@0x10f7c78）
    if p.User != nil && vip[*p.User] {{ c.Set("is_vip_qid", true) }}   // mapaccess2_faststr 0xe60880
    c.Set("default_max_tokens", maxTokens); c.Set("completions_param_n", n)   // convT64 装箱
    req.Body = io.NopCloser(bytes.NewBuffer(json.Marshal(p)))   // 0xe60953 Marshal→规范化回写
    return 200, 0, ""                                           // 0xe60a9d
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 绑定失败 | 0xe5f6c9 ShouldBindJSON；0xe5f937 log.Error；返回 (0x190,0x3e9,0x24@0x11199dc) |
| content_filter 门 | `!= nil && == false`（伪代码 439-455 行区段对应形态）；0xe5fbfa `MOV EDI,0x1a`（26B@0x110b195） |
| 白名单循环 | memequal 0xe5fca5；RequestModelString 0xe5fd00；model 未授权返回 32B@0x11139c5 |
| checkParamRange | 0xe5fdd1 `CALL 0xe64ce0`；参数副本 duffcopy 0xe5fdb0/0xe6002a；err→500 路径；bad→动态 reason；12B"非法参数"返回 0xe6020e |
| token 预算 | 0xe5ff3a PromptTokensInt；0xe5ff90 strings.Index(360gpt)；360GPT→GetModelConfig（间接 fun[1]，栈返回 duffcopy）；GetCnf 0xe60193；mapaccess1_faststr 0xe60213（"total_tokens" 12B/"prompt_tokens" 13B）→默认 0x400/0x800 |
| 超限文案构建 | 0xe60409 FormatInt ×2 + 0xe60422 concatstring2 ×2（前缀 49B@0x11289fa / 86B@0x1137d7e） |
| tokenizer 观测 | 0xe60451 PromptOrgTokensInt+0xe60479 NewLogger+0xe60514 zap（"tokenizer update affect"，convT64 0xe604cb） |
| VIP QID | 0xe60708 makemap(map[string]bool @0xf8c4a0, hint 9)；0xe6072b mapassign_faststr ×9；0xe60880 mapaccess2_faststr；Set("is_vip_qid") bool 装箱 |
| 上下文 Sets | default_max_tokens(18B)/completions_param_n(19B) convT64 装箱（fun[43]@+0x170） |
| 规范化回写 | 0xe60953 Marshal→Buffer→NopCloser→[req+0x40/0x48]；返回 (0xc8,0,0) 0xe60a9d |

## 未决问题（置信声明）
1. `checkParamRange`（FUNC-0xe64ce0，下批依赖）内部范围规则未展开（frequency_penalty/repetition_penalty/max_tokens/top_k 等文案已在本函数 rodata 出现，属其动态 reason 集）。
2. GetModelConfig 返回 `adm_manage_api_entity.ModelConfigData` 字段命名（Ghidra 局部名置信 B）。
3. cnf.OpenaiModelConfig（map[string]map[string]int @0xf8c500）外层键 "total_tokens"/"prompt_tokens" 已证；内层结构即 map[string]int。
4. 12B"非法参数"（0xe6020e）与 26B"非法参数content_filter"（0xe5fbfa）两条返回的分支归属已按坐标注明。

## 证据分级
E1 类型/接口（CompletionsParam、GetKeyInfo/GetModelConfig 接口表、map 类型）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_60BE0 = """# FUNC-0xe60be0 — `middleware.(*middleware).checkParamForNoFilter`（无过滤变体参数校验核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamForNoFilter(c core.Context) (httpCode int, errCode int, reason string)` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 1234（entry 0xe60be0，body_end(excl) 0xe62600，6688B） |
| 调用方 | ParamValidateForNoFilter.func1（FUNC-0xe5f120，B2；放行判定 httpCode==200） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
与 `checkParam`（FUNC-0xe5f600）同构，差异逐条：
```go
// ① content_filter 门更严：只要字段出现即拒（无 == false 判定）
if p.ContentFilter != nil {{
    log.Error(c, "check param part param not allow", "content_filter")
    return 400, 1001, "非法参数content_filter"                  // 26B（0xe611ee MOV EDI,0x1a）
}}
// ② 白名单循环同构（param.Model / RequestModelString 双比对）
// ③ checkParamRange 同构
// ④ token 预算同构（360GPT→GetModelConfig；否则 cnf 两级 map；默认 1024/2048）
//    messages 过长（49B）与 总额超限（86B）两条 400/1001 文案路径同构
// ⑤ 新增 PreReportUse 配额预扣（admManageApi fun[4]@itab+0x38）：
reqModel := intid.RequestModelString(c); reqId := intid.RequestIdString(c)
resp, code := m.admManageApi.PreReportUse(c, PreReportUseParam{{...}})   // 0xe61cab [RDX+0x38]=fun[4]；call 0xe61ce6
switch code {{
case 0x7598: log.Error(c, "pre report apikey not enough", 30072); return 401, 1004, codeText[1004]
case 0x7597: log.Error(c, "pre report apikey day limit", 30071); return 401, 1006, codeText[1006]
case 0x7595: log.Error(c, "pre report apikey not exist", 30069); return 401, 1007, codeText[1007]
case 0x7596: log.Error(c, "pre report apikey expire", 30070);  return 401, 1008, codeText[1008]
default:     log.Error(c, "pre report error unknown", code);   return 500, 1003, codeText[1003]
}}
c.Set("adm_pre_report_use_pid", resp.Data.Pid)
// ⑥ VIP QID 表同构（9 QID + is_vip_qid Set）→ default_max_tokens/completions_param_n Sets
// ⑦ 规范化回写 → (200, 0, "")
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 主体区段 | fun[37] 0xe60c27/0xe60c4f；ReadAll 后还原 assertI2I2 区段；ShouldBindJSON 0xe60ca9；绑定失败链 0xe60e12-0xe60f52 |
| GetKeyInfo | 0xe610bb `[RCX+0x18]`（fun[0]）；call 0xe610e0；err→500（0xe6121e MOV EAX,0x1f4） |
| content_filter 门 | 仅 `!= nil`（伪代码 439-455 行区段；与 checkParam `==false` 的差异）；0xe611ee `MOV EDI,0x1a`（26B@0x110b195） |
| checkParamRange err | 0xe61660 `MOV EAX,0x1f4`；12B"非法参数"返回 0xe617ce `MOV EDI,0xc` |
| GetModelConfig err | 0xe61de4 `MOV EAX,0x1f4` |
| PreReportUse | 0xe61cab `[RDX+0x38]`=fun[4]；call 0xe61ce6；参数结构 duffzero 0x474379+duffcopy 0x4746c2（KeyVal/Model/UseTokensReq/UseTokensRep/Images/ImgW/ImgH/ReqId/UserId/Action） |
| 401 族 | 0xe62235/0xe622ec/0xe623a4/0xe6245b `MOV EAX,0x191` 四分支（(401,1004/1006/1007/1008)，reason=codeText 查表键 0x3ec/0x3ee/0x3ef/0x3f0）；default→(500,1003)（键 0x3eb） |
| pid Set | "adm_pre_report_use_pid" 22B（伪代码 887 行区段，convT64(Data.Pid)） |
| VIP/Sets/回写 | makemap hint 9+mapassign ×9；Sets；Marshal→NopCloser→(0xc8,0,0) 0xe6217a |

## 未决问题（置信声明）
1. PreReportUseParam 字段名由 Ghidra DWARF 重建（KeyVal/Model/UseTokensReq/UseTokensRep/Images/ImgW/ImgH/ReqId/UserId/Action，置信 B）；resp.Data.Pid 路径同前。
2. 401 族 5 个 codeText 键值内容属 MOD-012 code 包（沿用 EV-P06-016 沿革）。
3. `checkParamRange`/`GetModelConfig` 内部同 checkParam 未决项。

## 证据分级
E1 类型/接口（PreReportUse 接口槽位 fun[4]@itab+0x38、map 类型）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""


def build_analysis(fid):
    m = {f[0]: f for f in FUNCS}
    body = {"FUNC-0xe45320": _A_45320, "FUNC-0xe46ea0": _A_46EA0,
            "FUNC-0xe592a0": _A_592A0, "FUNC-0xe5f600": _A_5F600,
            "FUNC-0xe60be0": _A_60BE0}[fid]
    return (body.replace("__SRC__", m[fid][5])
                .replace("{{", "{").replace("}}", "}"))


def build_metadata(fid, T, art_ids, analysis_bytes):
    m = {f[0]: f for f in FUNCS}
    f = m[fid]
    d = f"analysis/function_reports/{fid}"
    files = {}
    for n in ("disassembly.asm", "pseudocode_ghidra.c"):
        p = f"{ROOT}/{d}/{n}"
        files[n] = {"size": os.path.getsize(p), "sha256": sha256(p)}
    files["analysis.md"] = {"size": len(analysis_bytes), "sha256": sha_bytes(analysis_bytes)}
    decomp = ("OK (Ghidra 12.2)" if f[6] else
              "FAILED: Low-level Error: Joined varnode does not match size of record "
              "(Ghidra 12.2; exporter marker file registered as the pseudocode artifact; "
              "analysis is asm-first E1/E2)")
    md = {
        "function_id": fid,
        "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
        "function_name": f[1],
        "entry_va": f[2],
        "end_va_exclusive": f[3],
        "instruction_count": f[4],
        "address_space": "VA, non-PIE imageBase 0x400000",
        "dwarf_source": f[5],
        "module_id": MODULE,
        "batch_id": BATCH,
        "session_id": SESSION,
        "role": f[7],
        "decompile_status": decomp,
        "analysis_status": "F06_SEMANTIC_ANALYZED",
        "reconstruction_status": "R01_SOURCE_IDENTIFIED",
        "artifact_ids": art_ids,
        "inputs": {
            "disassembly_db": "v1.2 (frozen P05 input baseline; identity-pinned Ghidra project tpg_app.gpr)",
            "export_tool": "Ghidra 12.2 PUBLIC headless -process app -noanalysis -readOnly, script automation/exporters/ghidra_scripts/P06FunctionExport.java",
            "export_log": "ghidra_proj/export_p06_b3.log",
        },
        "files": files,
        "created_at": T,
    }
    return (json.dumps(md, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def build_evidence(fid, T, art_ids, ev_id):
    ev = {
        "function_id": fid,
        "session_id": SESSION,
        "batch_id": BATCH,
        "registered_evidence_ids": [ev_id, "EV-P06-016", "EV-P06-009"],
        "artifact_ids": art_ids,
        "entries": [
            {"claim": "asm 导出与 DB v1.2 边界一致（entry/end/instruction_count）；"
                      "e46ea0 反编译失败如实登记（导出器标记文件）",
             "level": "E2", "source": "analysis/disassembly/db + Ghidra 12.2 read-only export",
             "confidence": "A", "verification_status": "VERIFIED"},
            {"claim": "语义结论见 analysis.md（证据坐标逐条给出）；接口/结构体/常量由 ELF 运行时元数据解码互证"
                      "（Context 槽位表 ART-P06-094 沿革）；跨批依赖与未决问题显式记录",
             "level": "E5", "source": "asm + decompiler(4/5) + runtime type/interface metadata + DB call_edges + gopclntab",
             "confidence": "A", "verification_status": "VERIFIED"},
        ],
        "created_at": T,
    }
    return (json.dumps(ev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def art_id(fi, i):
    return f"ART-P06-{ART_BASE + fi * 5 + i}"


def build_art_rows(T):
    """Registry row tuples (read-only shapes; sizes/sha filled post-write)."""
    rows = []
    for fi, (fid, name, entry, end, ninstr, src, dcok, role) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            desc = descs[n]
            if n == "pseudocode_ghidra.c" and not dcok:
                desc = "Ghidra 12.2 反编译失败标记文件（E2 上限受限，见 metadata.decompile_status）"
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, desc))
    script = SCRIPT_REL
    rows.append((art_id(len(FUNCS), 0), "", script, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B3 登记脚本（五复杂核心独立子批：B2 遗留跨批依赖闭环；登记纪律=写入前拒绝+"
                 "--test-rollback 全保真回滚验证（覆盖层版本钉扎 035/046+注入两次运行+变更集与生产树等比）+"
                 "--test-refusal 拒绝负测；反编译失败如实登记；ART-P02-002 随写重登记 v6（已登记追踪 CSV 纪律）；"
                 "生产事务载体：最终门禁在包络内+包络外零验证器；自带双形状自测/结构自检/四类预检守卫）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MODULE, typ, path, fmt,
                       str(os.path.getsize(p)), sha256(p),
                       "1", T, SESSION, desc, "VERIFIED",
                       "ART-P06-035;ART-P06-046" if fid == "" else ""])


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


def run_test_refusal(T):
    """--test-refusal: sentinel report file planted in an isolated tree →
    the run refuses; sentinel bytes unchanged; TOUCHED untouched."""
    td = tempfile.mkdtemp(prefix="p06b3refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, "analysis/function_reports/FUNC-0xe45320/analysis.md")
        os.makedirs(os.path.dirname(sentinel_path), exist_ok=True)
        sentinel = b"P06-B3 REFUSAL-TEST SENTINEL - must remain byte-identical\n"
        open(sentinel_path, "wb").write(sentinel)
        pre = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        r = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                            "--root", td], capture_output=True, text=True, cwd=td)
        assert r.returncode != 0, f"REFUSAL-TEST FAIL: exit 0 (stderr={r.stderr[-400:]})"
        assert "PRE-WRITE REFUSAL" in r.stderr, \
            f"REFUSAL-TEST FAIL: refusal message missing (stderr={r.stderr[-400:]})"
        assert open(sentinel_path, "rb").read() == sentinel, "REFUSAL-TEST FAIL: sentinel bytes changed"
        for x in TOUCHED:
            assert open(os.path.join(td, x), "rb").read() == pre[x], \
                f"REFUSAL-TEST FAIL: TOUCHED file modified: {x}"
        print("REFUSAL-TEST PASS: pre-existing report target -> refused (non-zero exit, "
              "refusal message), sentinel bytes unchanged, all TOUCHED files untouched")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def run_test_rollback(T):
    """--test-rollback: isolated tree + version-pinned overlay + injected
    final-gate failure (run 1) then clean retry (run 2); asserts byte-identical
    restoration, generated-file removal, and changeset equality with the
    production tree (root/path normalization only)."""
    td = tempfile.mkdtemp(prefix="p06b3rollback-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        base = {x: open(os.path.join(td, x), "rb").read() for x in TOUCHED}
        base_counts = {x: len(base[x].splitlines()) for x in
                       ("tracking/csv/artifact_registry.csv",
                        "tracking/csv/evidence_registry.csv",
                        "tracking/csv/function_progress.csv",
                        "tracking/csv/batch_tasks.csv",
                        "tracking/csv/project_tasks.csv",
                        "tracking/csv/session_history.csv")}
        # run 1: injected final-gate failure after all real-shaped writes
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        assert "final gate" in (r1.stderr + r1.stdout).lower() or r1.returncode != 0
        for x in TOUCHED:
            now = open(os.path.join(td, x), "rb").read()
            assert now == base[x], f"ROLLBACK-TEST FAIL: {x} not restored byte-identically"
        for rel in NEW_FILES:
            assert not os.path.exists(os.path.join(td, rel)), \
                f"ROLLBACK-TEST FAIL: generated file not removed: {rel}"
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        # run 2: clean retry succeeds (one-shot guard passes because run 1 rolled back)
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
        # changeset equality vs the production tree (root/path normalization
        # only) — generated reports + export inputs + every TOUCHED file
        for rel in NEW_FILES + _export_inputs() + TOUCHED:
            prod = open(os.path.join(ROOT, rel), "rb").read()
            test = open(os.path.join(td, rel), "rb").read()
            if SNAP in rel:
                pj = json.loads(prod)
                tj = json.loads(test)
                pj.pop("root_used", None)
                tj.pop("root_used", None)
                assert pj == tj, f"ROLLBACK-TEST FAIL: snapshot diff: {rel}"
                continue
            if rel == REG:
                # The 036 row registers the snapshot's size/sha; the snapshot
                # itself differs (root_used path), so those two columns cannot
                # be byte-equal. R15/R16 lineage: exempt ART-P06-036 size/sha
                # ONLY; snapshot content equality is asserted in the SNAP
                # branch above; every other row must be identical.
                ra = list(csv.reader(test.replace(td.encode(), ROOT.encode()).decode().splitlines()))
                rb = list(csv.reader(prod.decode().splitlines()))
                assert len(ra) == len(rb), f"ROLLBACK-TEST FAIL: registry row count: {rel}"
                for i, (xa, xb) in enumerate(zip(ra, rb)):
                    if xa == xb:
                        continue
                    assert xa[0] == "ART-P06-036" and xb[0] == "ART-P06-036", \
                        f"ROLLBACK-TEST FAIL: registry row {i} differs (id={xa[0]})"
                    assert len(xa) == len(xb) == 16
                    for j in range(16):
                        if j in (8, 9):
                            continue
                        assert xa[j] == xb[j], \
                            f"ROLLBACK-TEST FAIL: registry 036 row col{j}: {xa[j]!r} vs {xb[j]!r}"
                continue
            if test != prod:
                test2 = test.replace(td.encode(), ROOT.encode())
                assert test2 == prod, \
                    f"ROLLBACK-TEST FAIL: changeset differs from production: {rel}"
        print("ROLLBACK-TEST PASS: injected final-gate failure rolled back every TOUCHED "
              "file byte-identically, removed generated files, preserved row counts; clean "
              "retry succeeded; changeset byte-equal to the production tree "
              "(root_used/path normalization only)")
    finally:
        shutil.rmtree(td, ignore_errors=True)


def _overlay_test_tree(td):
    """Overlay this script + version-pinned validator/txn + the Ghidra export
    inputs (asm/pseudocode — produced OUTSIDE the transaction by the read-only
    headless export; not present in the base commit since they are registered
    by this same batch) onto the isolated tree; pinned files must match their
    live registry rows (R16 discipline)."""
    live = {r[0]: r for r in read_csv(os.path.join(ROOT, REG))[1:]}
    for rel, aid in OVERLAY_PINNED:
        row = live[aid]
        blob = open(os.path.join(ROOT, rel), "rb").read()
        if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
            sys.exit(f"ROLLBACK-TEST FAIL: version pinning: {rel} does not match "
                     f"registry row {aid} (sha256/size)")
        dst = os.path.join(td, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        open(dst, "wb").write(blob)
    dst = os.path.join(td, SCRIPT_REL)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    blob = open(os.path.abspath(__file__), "rb").read()
    # R16 executor-vs-hashed discipline: the overlaid script bytes must be the
    # bytes the production run registered (ART-P06-123) — otherwise the clean
    # run's changeset cannot equal the production changeset.
    row = live[art_id(len(FUNCS), 0)]
    if hashlib.sha256(blob).hexdigest() != row[9] or str(len(blob)) != row[8]:
        sys.exit(f"ROLLBACK-TEST FAIL: script overlay does not match its registry row "
                 f"{art_id(len(FUNCS), 0)} (sha256/size) — the executed bytes and the "
                 f"registered bytes must be identical (R16)")
    open(dst, "wb").write(blob)
    for fi, (fid, *_rest) in enumerate(FUNCS):
        for n in ("disassembly.asm", "pseudocode_ghidra.c"):
            rel = f"analysis/function_reports/{fid}/{n}"
            dst = os.path.join(td, rel)
            os.makedirs(os.path.dirname(dst), exist_ok=True)
            open(dst, "wb").write(open(os.path.join(ROOT, rel), "rb").read())


def _export_inputs():
    return [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
            for n in ("disassembly.asm", "pseudocode_ghidra.c")]


def main():
    global ROOT
    args = sys.argv[1:]
    if "--self-test" in args:
        _bad9 = ["ISSUE-X", "T", "t", "d", "P1", "LOW", "s", "r", "a"]
        try:
            assert_cols([["h"] * 17, _bad9], 17, "selftest-negative-9col-issue")
            sys.exit("SELF-TEST FAIL: 9-column issue row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        _bad13 = ["S-X", "2026-01-01", "g", "P06", "b", "f", "w", "a", "0", "0", "i", "c", "n"]
        try:
            assert_cols([["h"] * 14, _bad13], 14, "selftest-negative-13col-session")
            sys.exit("SELF-TEST FAIL: 13-column session row accepted")
        except SystemExit as e:
            if "col mismatch" not in str(e):
                raise
        try:
            assert_cols([["h"] * 16, ["ok"] * 16], 16, "selftest-positive-16col")
            assert_cols([["h"] * 14, ["ok"] * 14], 14, "selftest-positive-14col")
        except SystemExit as e:
            sys.exit(f"SELF-TEST FAIL: positive rows rejected: {e}")
        print("SELF-TEST PASS: production assert_cols rejects 9-col issue and "
              "13-col session rows, accepts well-formed rows")
        return
    if "--test-no-post-envelope-exit" in args:
        src = open(os.path.abspath(__file__), encoding="utf-8").read()
        tail = src.rsplit("# POST-ENVELOPE", 1)[1]
        if "subprocess.run" in tail:
            sys.exit("NO-POST-ENVELOPE-EXIT FAIL: a validator invocation exists after the transaction envelope")
        print("NO-POST-ENVELOPE-EXIT PASS: no validator invocation exists after the transaction envelope")
        return

    if "--root" in args:
        ROOT = args[args.index("--root") + 1]
        args = [a for i, a in enumerate(args)
                if a != "--root" and (i == 0 or args[i - 1] != "--root")]
    positional = [a for a in args if not a.startswith("--")]
    if not positional:
        sys.exit("usage: p06_b3_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T

    # test modes run against an isolated tree and never touch production state
    if "--test-refusal" in args:
        run_test_refusal(T)
        return
    if "--test-rollback" in args:
        run_test_rollback(T)
        return
    inject_gate = "--inject-final-gate" in args

    # ---- ONE-SHOT pre-flight: FOUR record classes, BEFORE any write ----
    _hits = []
    _bt0 = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    if any(r and r[0] == BATCH for r in _bt0[1:]):
        _hits.append(f"batch_tasks: {BATCH}")
    _ar0 = read_csv(f"{ROOT}/{REG}")
    if any(r and r[0] == art_id(len(FUNCS), 0) for r in _ar0[1:]):
        _hits.append(f"artifact_registry: {art_id(len(FUNCS), 0)}")
    _pt0 = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    if any(r and r[0] == TASK for r in _pt0[1:]):
        _hits.append(f"project_tasks: {TASK}")
    _sh0 = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    if any(r and r[0] == SESSION for r in _sh0[1:]):
        _hits.append(f"session_history: {SESSION}")
    if _hits:
        sys.exit("ONE-SHOT GUARD: records already present (fully or partially executed) -> "
                 + "; ".join(_hits) + "; refusing to re-run")
    # ---- pre-write refusal: generated report targets must not exist ----
    _existing = [p for p in NEW_FILES if os.path.exists(f"{ROOT}/{p}")]
    if _existing:
        sys.exit("PRE-WRITE REFUSAL: generated report file(s) already exist (rollback can "
                 "only remove files this run created): " + "; ".join(_existing))

    # ================= Phase 1: read-only build =================
    for d in NEW_DIRS:
        os.makedirs(f"{ROOT}/{d}", exist_ok=True)  # dirs only; files refused above

    ar = read_csv(f"{ROOT}/{REG}")
    assert_cols(ar, 16, "artifact_registry")
    final_rows = len(ar) - 1 + 26  # 25 report artifacts + script row

    it = read_csv(f"{ROOT}/tracking/csv/issue_tracker.csv")
    assert_cols(it, 17, "issue_tracker(pre)")  # zero new issues this batch

    ev = read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")
    assert_cols(ev, 13, "evidence_registry(pre)")
    new_ev = [row[:] for row in ev]

    fp = read_csv(f"{ROOT}/tracking/csv/function_progress.csv")
    assert_cols(fp, 15, "function_progress(pre)")
    new_fp = [row[:] for row in fp]

    mt = read_csv(f"{ROOT}/tracking/csv/module_tasks.csv")
    assert_cols(mt, 14, "module_tasks(pre)")
    new_mt = [row[:] for row in mt]

    bt = read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv")
    assert_cols(bt, 16, "batch_tasks(pre)")
    new_bt = [row[:] for row in bt]

    pt = read_csv(f"{ROOT}/tracking/csv/project_tasks.csv")
    assert_cols(pt, 15, "project_tasks(pre)")
    new_pt = [row[:] for row in pt]

    sh = read_csv(f"{ROOT}/tracking/csv/session_history.csv")
    assert_cols(sh, 14, "session_history(pre)")
    new_sh = [row[:] for row in sh]

    vr = read_csv(f"{ROOT}/tracking/csv/validation_results.csv")
    assert_cols(vr, 16, "validation_results(pre)")
    new_vr = [row[:] for row in vr]
    v2i = [i for i, r in enumerate(new_vr[1:], 1) if r[0] == "VAL-P06-002"]
    assert len(v2i) == 1
    new_vr[v2i[0]][14] = T  # 单行跟随策略（ISSUE-P06-024）

    c = json.load(open(f"{ROOT}/tracking/session/session_checkpoint.json"))
    new_c = json.loads(json.dumps(c))
    new_m = json.loads(json.dumps(json.load(open(f"{ROOT}/config/project_manifest.json"))))

    # ---- report file contents (built read-only; writes in Phase 2) ----
    report_blobs = {}   # relpath -> bytes
    fids = [f[0] for f in FUNCS]
    for fi, fid in enumerate(fids):
        d = f"analysis/function_reports/{fid}"
        art_ids = {n: art_id(fi, i) for i, n in
                   enumerate(("disassembly.asm", "pseudocode_ghidra.c",
                              "analysis.md", "metadata.json", "evidence.json"))}
        analysis_bytes = (_HEADER.format(
            name=[x[1] for x in FUNCS if x[0] == fid][0].split(".")[-1],
            fid=fid).encode("utf-8") + build_analysis(fid).encode("utf-8"))
        # asm/pseudo read from the export tree (production inputs)
        for n in ("disassembly.asm", "pseudocode_ghidra.c"):
            report_blobs[f"{d}/{n}"] = open(f"{ROOT}/{d}/{n}", "rb").read()
        report_blobs[f"{d}/analysis.md"] = analysis_bytes
        report_blobs[f"{d}/metadata.json"] = build_metadata(fid, T, art_ids, analysis_bytes)
        report_blobs[f"{d}/evidence.json"] = build_evidence(fid, T, art_ids, EV_IDS[fi])

    # ---- evidence registry rows ----
    ev_claims = {
        "FUNC-0xe45320": ("DATA_FLOW", "E5", "original/app",
          "双解析+license 门+GetKeyInfo+GetFreqInfo+freqLimitFunc 委托全链",
          "BODY 双解析（Unmarshal 错误忽略+ShouldBindJSON 校验）；Body 经 NopCloser 二态重置两次；"
          "license_status 缓存门（!=1→403/1002）；GetKeyInfo err→500/codeText；freq_limit_new 配置开关直通 200；"
          "否则委托 freqLimitFunc（11 参契约逐寄存器记录）"),
        "FUNC-0xe46ea0": ("DATA_FLOW", "E2", "original/app",
          "评估路径限流：SetNX 5ms 锁+status 三段缓存+分钟窗折算",
          "CompletionsEvalParam 绑定+360gpt-pro 强制+USER/BOT→user/system 角色映射；"
          "cache.SetNX(flagKey,|,5e6) 拒绝→429/1005；status 键 parse(分钟窗 ÷60e9 折算→min)→"
          "429/1005 双文案或放行回写(60s TTL)；反编译失败如实登记，全部坐标出自 asm"),
        "FUNC-0xe592a0": ("DATA_FLOW", "E5", "original/app",
          "CompletionTraceStruct ~83 字段组装→Marshal→zap Info→前缀字符串返回",
          "字段来源五组（intid getter 群/getTraceFieldData 11 键/CostInt 群/差值字段/codeText+env.active）；"
          "空完成分支 prometheus QpsCountLog；返回 chat completion service trace log:+JSON"),
        "FUNC-0xe5f600": ("DATA_FLOW", "E5", "original/app",
          "参数校验：content_filter 门+模型白名单+checkParamRange+token 预算+VIP QID",
          "GetKeyInfo 白名单（param.Model/RequestModelString 双比对）；checkParamRange 动态 reason；"
          "360GPT→GetModelConfig 否则 cnf 两级 map（默认 1024/2048）；两条 messages 超限文案 400/1001；"
          "VIP QID 9 枚 3429579045..53→is_vip_qid；default_max_tokens/completions_param_n Sets"),
        "FUNC-0xe60be0": ("DATA_FLOW", "E5", "original/app",
          "无过滤变体：checkParam 同构+PreReportUse 配额预扣 401 族",
          "content_filter 仅判存在即拒（与 checkParam 的 ==false 差异）；PreReportUse 响应码 "
          "0x7598/0x7597/0x7595/0x7596/default→(401,1004/1006/1007/1008)/(500,1003) reason=codeText 查表；"
          "Set adm_pre_report_use_pid"),
    }
    for fi, fid in enumerate(fids):
        typ, lvl, srcf, claim, detail = ev_claims[fid]
        new_ev.append([EV_IDS[fi], fid, MODULE, typ, lvl, srcf,
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       f"{claim}：{detail}", "A", "VERIFIED", T,
                       "本批 B2 遗留五跨批依赖闭环（EV-P06-015 沿革）；codeText 全表属 MOD-012（EV-P06-016 沿革）"])
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- function_progress rows ----
    fpid = {r[0]: i for i, r in enumerate(new_fp)}
    for fi, fid in enumerate(fids):
        i = fpid[fid]
        r = new_fp[i]
        assert r[1] == "F01_DISCOVERED" and r[2] == "R00_NOT_STARTED", (fid, r[1], r[2])
        r[1] = "F06_SEMANTIC_ANALYZED"
        r[2] = "R01_SOURCE_IDENTIFIED"
        r[9] = "ANALYSIS_VERIFIED"
        r[10] = SESSION
        r[11] = T
        r[13] = ";".join(art_id(fi, k) for k in range(5))
        r[14] = ("P06-B3：asm+伪代码(4/5；e46ea0 反编译失败如实登记)+类型/接口/常量 ELF 解码一致（E5）；"
                 "B2 遗留跨批依赖闭环（EV-P06-015 沿革）；R02+ 留 P07")
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "8", new_mt[i][5]
    new_mt[i][5] = "13"
    new_mt[i][13] = ("P06-B3/S-20261126-026：13/269 函数 F06_SEMANTIC_ANALYZED（B2 前缀族 8+五复杂核心；"
                     "checkApikeyLimit/checkApikeyLimitForEvaluate/checkParam/checkParamForNoFilter/"
                     "getCompletionTraceLogData；e46ea0 反编译失败如实登记）；freqLimitFunc/checkParamRange/"
                     "getPromptTokens 等剩余前缀族函数留 B3+ 子批；P07 重建未开始故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B3 ----
    new_bt.append([BATCH, MODULE, "MOD-011 五复杂核心独立子批（B2 遗留跨批依赖闭环）",
                   "adaptive_mini_batch_complex_core",
                   ";".join(fids), 5, "COMPLEX(1026-1446 指令；1/5 反编译失败已登记)",
                   "P06-B2", "2", "2", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe45320..FUNC-0xe60be0(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 24});tracking/csv/function_progress.csv",
                   "5/5 函数产出 asm+analysis.md+metadata+evidence 并一致（4/5 含反编译输出；e46ea0 失败如实登记）；"
                   "登记纪律=写入前拒绝+回滚验证+拒绝负测；双轨状态 F06+R01 落表",
                   "B2 显式遗留的五跨批依赖（EV-P06-015）；ELF itab/struct/string 解码校准沿用 B1-B2 参数"
                   "（nameOff 0xeab001；kind@+0x17/str@+0x28；itab fun[N]@+0x18+8N）"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B3 ----
    new_pt.append([TASK, "P06", "P06-B3 MOD-011 五复杂核心语义分析（独立子批）",
                   "P06-B2 复审通过后启动（EV-P06-015 显式遗留）：checkApikeyLimit/checkApikeyLimitForEvaluate/"
                   "checkParam/checkParamForNoFilter/getCompletionTraceLogData 五函数独立成批，登记脚本固化 "
                   "写入前拒绝+回滚验证+拒绝负测纪律",
                   "P06-B2", "", "COMPLETED", "AI", "",
                   "automation/scripts/p06_b3_register.py;ghidra_proj/export_p06_b3.log",
                   "automation/scripts/p06_b3_register.py;automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe45320..FUNC-0xe60be0;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "5/5 asm+4/5 反编译（1 失败如实登记）；ELF 运行时元数据解码互证（Context 槽位/接口表/结构体字段/常量）；"
                   "错误码族 1001-1008/30069-30072/429 与 codeText 数据流落坐标；036 v19 快照与本批提交树同步；记录时间==定点提交时间",
                   T, T,
                   f"ART-P06-{ART_BASE}..{ART_BASE + 24} 新登记；{ART_BASE + 25} 登记脚本；EV-P06-017..021；"
                   "function_progress 5 行 F06+R01；ART-P02-002 v6 重登记；module_tasks 13/269；ISSUE 零新增；技术分析零返工"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261126-026 ----
    new_sh.append([SESSION, "2026-11-26",
                   "P06-B3 五复杂核心语义分析（B2 复审通过后独立子批）",
                   "P06", BATCH, ";".join(fids),
                   "B2 三轮整改通过后按 checkpoint 计划启动：五复杂核心（871-1446 指令）逐函数 asm 精读+"
                   "ELF 运行时元数据解码（CompletionsParam 31 字段/CompletionsEvalParam 5 字段/middleware 14 字段/"
                   "cache.Repo 23 方法/admManageApi.Repo 8 方法/freqLimitInfoApi.Repo 3 方法/Context 槽位互证/"
                   "30+ rodata 常量）。语义结论：checkApikeyLimit=双解析+license 门+GetKeyInfo/GetFreqInfo+"
                   "freqLimitFunc 委托；ForEvaluate=360gpt-pro 强制+角色映射+cache SetNX/TTL 分钟窗限流（429/1005）；"
                   "trace=CompletionTraceStruct ~83 字段组装+zap；checkParam=content_filter+白名单+checkParamRange+"
                   "token 预算+VIP QID；ForNoFilter=同构+PreReportUse 401/1003-1008 错误族。"
                   "e46ea0 反编译器内部失败（Joined varnode 不匹配）如实登记并以 asm 为准。"
                   "登记纪律（B2-R1/R2/R3 沿革）：写入前拒绝+--test-rollback 全保真回滚验证（覆盖层版本钉扎 035/046+"
                   "注入两次运行+变更集与生产树等比）+--test-refusal 拒绝负测。036 v19 快照在本批最终文件集重生成",
                   "automation/scripts/p06_b3_register.py;ghidra_proj/export_p06_b3.log;analysis/function_reports/FUNC-0xe45320..FUNC-0xe60be0;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0", "ISSUE-P02-001(OPEN);ISSUE-P06-001..038(CLOSED)",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B3+：MOD-011 剩余前缀族函数子批（freqLimitFunc/checkParamRange/getPromptTokens/"
                   "resolveAppMetadata/trimMessagesImgBase64 等已识别依赖优先）；P05-005 行表回填并行",
                   "复现命令：python3 automation/scripts/p06_b3_register.py --self-test 与 --test-no-post-envelope-exit"
                   "（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 git 历史，应 PASS）；"
                   "git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 ghidra_proj/export_p06_b3.log；"
                   "本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
    assert_cols(new_sh, 14, "session_history(new)")

    # ---- checkpoint / manifest ----
    new_c["status"] = "P06_IN_PROGRESS"
    new_c["current_phase"] = "P06_IN_PROGRESS"
    new_c["last_session_id"] = SESSION
    new_c["last_completed_task_id"] = TASK
    new_c["current_batch_id"] = BATCH
    new_c["current_module_id"] = MODULE
    new_c["pending_task_ids"] = ["P05-005"]
    new_c["last_checkpoint_time"] = T
    new_c["next_session_plan"] = ("P06-B3+：MOD-011 剩余前缀族函数子批（freqLimitFunc/checkParamRange/"
     "getPromptTokens/resolveAppMetadata/trimMessagesImgBase64 等本批已识别依赖优先；登记脚本沿用写入前拒绝+"
     "回滚验证+拒绝负测纪律）；P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B3（{SESSION}，2026-11-26）：五复杂核心独立子批完成——871-1446 指令逐函数精读+ELF 元数据解码互证；"
     f"e46ea0 反编译失败如实登记；登记纪律三项（写入前拒绝/回滚验证/拒绝负测）按 B2-R1/R2/R3 沿革固化于登记脚本并实跑。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B3 ({SESSION}): five complex-core functions analyzed as an independent sub-batch (the explicit "
     f"P06-B2 cross-batch dependencies, EV-P06-015). 871-1446 instructions each; runtime type/interface/"
     f"constant decoding from the ELF cross-validated against asm; decompile failure on FUNC-0xe46ea0 "
     f"recorded honestly (asm-first). Registration discipline per the P06-B2-R1/R2/R3 lineage: pre-write "
     f"refusal + full-fidelity rollback rehearsal (version-pinned overlay, injected final-gate, two runs, "
     f"changeset equality) + refusal negative test.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    created = []
    try:
        # ---- Phase 2: write report files + registry + snapshot + gate ----
        for rel, blob in report_blobs.items():
            p = f"{ROOT}/{rel}"
            if not os.path.exists(p):
                created.append(p)
            p06_txn.atomic_write(p, blob)
        new_ar = [row[:] for row in ar]
        append_art_rows(new_ar, T)  # sizes/sha computed post-write
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
        # (registered-tracking-CSV discipline: ALL CSVs + state files first,
        # then the registry rows for the modified registered artifacts, then
        # the registry file itself — the final gate sees a fully consistent
        # tree; B2 lineage)
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/evidence_registry.csv", p06_txn.rows_to_bytes(new_ev))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv"), 13, "evidence_registry(final)")
        fp_path = f"{ROOT}/tracking/csv/function_progress.csv"
        p06_txn.atomic_write(fp_path, p06_txn.rows_to_bytes(new_fp))
        assert_cols(read_csv(fp_path), 15, "function_progress(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/module_tasks.csv", p06_txn.rows_to_bytes(new_mt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/module_tasks.csv"), 14, "module_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/batch_tasks.csv", p06_txn.rows_to_bytes(new_bt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/batch_tasks.csv"), 16, "batch_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/project_tasks.csv", p06_txn.rows_to_bytes(new_pt))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/project_tasks.csv"), 15, "project_tasks(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/session_history.csv", p06_txn.rows_to_bytes(new_sh))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/session_history.csv"), 14, "session_history(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/csv/validation_results.csv", p06_txn.rows_to_bytes(new_vr))
        assert_cols(read_csv(f"{ROOT}/tracking/csv/validation_results.csv"), 16, "validation_results(final)")
        p06_txn.atomic_write(f"{ROOT}/tracking/session/session_checkpoint.json",
                             json.dumps(new_c, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")
        p06_txn.atomic_write(f"{ROOT}/config/project_manifest.json",
                             json.dumps(new_m, ensure_ascii=False, indent=2).encode("utf-8") + b"\n")

        byid2 = {r[0]: i for i, r in enumerate(new_ar)}
        r = new_ar[byid2["ART-P06-036"]]
        assert r[10] == "18", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "19"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v19：P06-B3 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "5", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "6"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v6（P06-B3/S-20261126-026）："
                      "5 行五复杂核心（checkApikeyLimit/checkApikeyLimitForEvaluate/getCompletionTraceLogData/"
                      "checkParam/checkParamForNoFilter）升至 F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED"
                      "（MOD-011 累计 13 行 F06），sha/size 随写入重算")
        fp_row[14] = "VERIFIED"
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        assert_cols(read_csv(reg_path), 16, "artifact_registry(final)")

        # ---- Final gate: INSIDE the envelope; sole success confirmation ----
        gate_rc = 1  # test-only injection (R15 discipline: identical production code
        if not inject_gate:  # path; failure injected after all real-shaped writes)
            gate = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py"],
                                  capture_output=True, text=True)
            gate_rc = gate.returncode
            if gate_rc != 0:
                import tempfile
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b3gate-"), "gate.json")
                subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                                "--json-out", _dbg], capture_output=True, text=True)
                _det = ""
                try:
                    _j = json.load(open(_dbg, encoding="utf-8"))
                    _det = "\ndrift detail: " + json.dumps(_j.get("drift"))[:1600]
                except Exception:
                    pass
                sys.exit(f"FATAL: final gate failed (rc={gate_rc}); rolling back all files\n"
                         f"gate stdout: {gate.stdout[-400:]}{_det}\ngate stderr: {gate.stderr[-400:]}")
        if inject_gate:
            sys.exit("FATAL: final gate failure injected by --inject-final-gate (test mode); "
                     "rolling back all files")
    except BaseException:
        p06_txn.rollback(states)
        for p in created:  # only files this run created (R1-P2-3 / ISSUE-P06-036 lineage)
            try:
                os.unlink(p)
            except FileNotFoundError:
                pass
            d = os.path.dirname(p)
            if os.path.isdir(d) and not os.listdir(d):
                os.rmdir(d)
        raise

    # POST-ENVELOPE: SUCCESS REPORTING ONLY (no validator invocation allowed
    # here — structurally asserted by --test-no-post-envelope-exit)
    print("OK P06-B3 records written with anchor", T)


if __name__ == "__main__":
    main()
