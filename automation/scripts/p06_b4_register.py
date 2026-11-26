#!/usr/bin/env python3
"""P06-B4 registration: MOD-011 identified-dependency functions sub-batch
(completes the P06-B3 call chains) + EV id convention fix (P06-B3-R1 finding).

Batch scope (AGENTS §8 adaptive mini-batch; checkpoint plan "P06-B3+"):
freqLimitFunc / checkParamRange / getPromptTokens / resolveAppMetadata /
trimMessagesImgBase64 — the five dependency functions identified by the
P06-B3 analyses (freqLimitFunc contract from checkApikeyLimit; checkParamRange
from checkParam/checkParamForNoFilter; getPromptTokens from three B3 cores;
resolveAppMetadata from checkApikeyLimit; trimMessagesImgBase64 from
checkApikeyLimit). All 5/5 decompiled OK (Ghidra 12.2).

R1 finding (P06-B3 external review, non-blocking): the five evidence rows
added by P06-B3 used unpadded ids EV-P06-17..21 while every prior row and all
record references use the zero-padded convention (EV-P06-001..016). Fixed
HERE (the next registration, per the review's "下一次登记时顺手修正"):
- evidence_registry.csv rows renamed EV-P06-17..21 -> EV-P06-017..021;
- the five P06-B3 evidence.json files updated accordingly and re-registered
  (version 2, sha/size recomputed — registered-artifact discipline);
- the P06-B3 task/session records that wrote "EV-P06-017..021" become exact
  references; future ids continue zero-padded (EV-P06-022..026 in this batch).

Discipline (P06-B2-R1/R2/R3 + P06-B3 lineage, unchanged):
- pre-write refusal for any generated report file; ONE-SHOT four-record-class
  guard; one transactional envelope (report files + tracking CSVs + snapshot +
  snapshot gate + final gate INSIDE the envelope; BaseException rollback
  restores pre-run bytes and removes only files this run created);
- --test-rollback: isolated tree = git archive 7e5c957e15dce43a950cb125fcbf
  273e20bff68d + version-pinned overlay (validator ART-P06-035 / txn
  ART-P06-046 / THIS script ART-P06-149 — executor bytes must equal the
  registered bytes, R16) + export inputs overlay + --inject-final-gate run
  then clean retry + changeset equality vs the production tree (root/path
  normalization; ART-P06-036 size/sha exempted with snapshot content equality
  asserted separately);
- --test-refusal: sentinel planted in the isolated tree -> refusal, sentinel
  bytes unchanged, TOUCHED untouched;
- all record timestamps == the pinned commit anchor (argv[1]).

ONE-SHOT: four-record-class pre-flight before any write.
Usage: p06_b4_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-rollback |
            --test-refusal | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261126-028"
BATCH = "P06-B4"
TASK = "P06-B4"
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
           "config/project_manifest.json",
           # R1 finding: the five P06-B3 evidence.json files are modified here
           "analysis/function_reports/FUNC-0xe45320/evidence.json",
           "analysis/function_reports/FUNC-0xe46ea0/evidence.json",
           "analysis/function_reports/FUNC-0xe592a0/evidence.json",
           "analysis/function_reports/FUNC-0xe5f600/evidence.json",
           "analysis/function_reports/FUNC-0xe60be0/evidence.json"]
FUNCS = [
    ("FUNC-0xe46680", "app/internal/router/middleware.(*middleware).freqLimitFunc",
     "0xe46680", "0xe46ea0", 382, "middle_freq_limit.go:196", True,
     "分钟窗限流执行器（ZIncrBy rpm/tpm 计数+60s Expire+超限回滚+429/1005 双文案+hit_metrics）"),
    ("FUNC-0xe64ce0", "app/internal/router/middleware.(*middleware).checkParamRange",
     "0xe64ce0", "0xe65820", 552, "middle_param_validate.go:696", True,
     "参数范围校验（360GPT 系六项范围对照 ModelConfig 默认表+默认值回填+tool_choice auto 兜底+function 存在性）"),
    ("FUNC-0xe64460", "app/internal/router/middleware.(*middleware).getPromptTokens",
     "0xe64460", "0xe646c0", 114, "middle_param_validate.go:554", True,
     "私有链路 prompt token 计数（IsPrivate 门+多模态文本聚合 rune 计数+prompt/total_tokens Set+zap）"),
    ("FUNC-0xe44160", "app/internal/router/middleware.resolveAppMetadata",
     "0xe44160", "0xe44300", 102, "app_info.go:15", True,
     "应用元数据解析（llmsec.cache.app_info: 缓存+appInfo JSON 解码+AppId/ExternalId/AppName 三元组回退）"),
    ("FUNC-0xe449e0", "app/internal/router/middleware.trimMessagesImgBase64",
     "0xe449e0", "0xe45320", 495, "middle_freq_limit.go:63", True,
     "多模态图片 base64 载荷裁剪（data:image/ 检测+;base64, 分割+url 截断就地回写）"),
]
NEW_DIRS = [f"analysis/function_reports/{f[0]}" for f in FUNCS]
NEW_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
             for n in ("analysis.md", "metadata.json", "evidence.json")]
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B4 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]
ART_BASE = 124
EV_IDS = [f"EV-P06-{22+i:03d}" for i in range(5)]  # zero-padded (convention)
# R1 finding: ids to rename inside evidence_registry.csv + P06-B3 evidence.json
EV_FIX = {f"EV-P06-{17+i}": f"EV-P06-{17+i:03d}" for i in range(5)}
B3_EVIDENCE = [f"analysis/function_reports/{f[0]}/evidence.json"
               for f in FUNCS[:0]]  # placeholder, real list below
R1_FIXED_FILES = ["analysis/function_reports/FUNC-0xe45320/evidence.json",
                  "analysis/function_reports/FUNC-0xe46ea0/evidence.json",
                  "analysis/function_reports/FUNC-0xe592a0/evidence.json",
                  "analysis/function_reports/FUNC-0xe5f600/evidence.json",
                  "analysis/function_reports/FUNC-0xe60be0/evidence.json"]
R1_FIXED_ARTS = ["ART-P06-102", "ART-P06-107", "ART-P06-112", "ART-P06-117",
                 "ART-P06-122"]
SCRIPT_REL = "automation/scripts/p06_b4_register.py"
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "7e5c957e15dce43a950cb125fcbf273e20bff68d"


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
_HEADER = """// disassembly.asm — Ghidra 12.2 listing export (headless, read-only)
// function: app/internal/router/middleware::{name}
// function_id: {fid}
"""

_A_46680 = """# FUNC-0xe46680 — `middleware.(*middleware).freqLimitFunc`（分钟窗限流执行器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) freqLimitFunc(c core.Context, key, model string, totalTokens int, rpm int, tpm int, reqMsg string, reqLimit int, tokMsg string, tokLimit int) (httpCode int, errCode int, reason string)` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 382（entry 0xe46680，body_end(excl) 0xe46ea0，2080B） |
| 调用方 | checkApikeyLimit（FUNC-0xe45320 @0xe46637 尾委托，P06-B3 已记录 11 参契约；本批逐寄存器复核一致） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) freqLimitFunc(c core.Context, key, model string, totalTokens,
        rpm, tpm int, reqMsg string, reqLimit int, tokMsg string, tokLimit int) (int, int, string) {{
    rpmKey := "freq_limit_new_" + key + "_rpm"                    // concatstring2 ×12
    rpmCur, _ := m.cache.ZIncrBy(rpmKey, 1.0, member)             // fun[17]@itab+0xa0
    if ttl, err := m.cache.TTL(rpmKey); err == nil && ttl == -1 {{ // fun[13]@itab+0x80
        m.cache.Expire(rpmKey, 60000000000)                       // 60s 分钟窗（0xe467ee）
    }}
    tpmKey := "freq_limit_new_" + key + "_tpm"
    tpmCur, _ := m.cache.ZIncrBy(tpmKey, float64(totalTokens), member)
    if ttl, err := m.cache.TTL(tpmKey); err == nil && ttl == -1 {{
        m.cache.Expire(tpmKey, 60000000000)                       // 0xe46960
    }}
    c.Set("current_rpm", int(rpmCur)); c.Set("current_tpm", int(tpmCur))   // fun[43]
    if rpm < int(rpmCur) || tpm < int(tpmCur) {{
        m.cache.ZIncrBy(rpmKey, -1.0, member)                     // 回滚本次计数
        m.cache.ZIncrBy(tpmKey, -float64(totalTokens), member)
        if rpm < int(rpmCur) {{
            c.Set("freq_limit_hit_metrics", "rpm")
            log.NewLogger(c).log(fmt.Sprintf("hit minute req limit new %d %d", int(rpmCur), rpm))
            return 429, 1005, reqMsg                              // 0xe46e3x（0x1ad/0x3ed；reqMsg=栈参）
        }}
        if tpm < int(tpmCur) {{
            c.Set("freq_limit_hit_metrics", "tpm")
            log.NewLogger(c).log(fmt.Sprintf("hit minute token limit new %d %d", int(tpmCur), tpm))
            return 429, 1005, tokMsg
        }}
    }}
    return 200, 0, ""
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 键构建 | 0xe466f0 起 concatstring2(0x459480) ×12；前缀 "freq_limit_new_" 15B；后缀 "_rpm"/"_tpm" 4B |
| ZIncrBy | 0xe46735 `MOV R8,[R8+0xa0]`（fun[17]）；0xe4675a `CALL R8`（rpm +1.0）；0xe46876/0xe468a6（tpm +float64(totalTokens)）；回滚 0xe46aad/0xe46b38（-1.0 / -totalTokens） |
| TTL/Expire | 0xe467a6/0xe468f2 TTL（fun[13]@+0x80）；`ttl==-1` 判（伪代码 `~r0 == -1`）；0xe467ee/0xe46960 `MOV RDI,0xdf8475800`（60s）→ Expire |
| current Sets | 0xe469c5/0xe46a20 区段 Set(fun[43])，键 "current_rpm"/"current_tpm" 11B（0xe4685x LEA），convT64 装箱 |
| 超限判定/回滚 | 伪代码 `rpm < rpmCur || tpm < tpmCur`；asm 0xe469xx-0xe46axx |
| hit_metrics | 0xe46axx-0xe46b0x Set("freq_limit_hit_metrics" 22B，值 "rpm"/"tpm" 常量 gostr） |
| 拒绝返回 | 0xe46be3 NewLogger；0xe46c60 Sprintf("hit minute req limit new %d %d" 0x1e=30B / "hit minute token limit new %d %d" 0x20=32B)；0xe46cb4 zap；返回 (0x1ad,0x3ed, reqMsg/tokMsg 栈参 0xe46e3x) |
| 放行 | (0xc8, 0, "") 尾段 |

## 未决问题（置信声明）
1. ZIncrBy 的 ZSet member 串（第三参）来源在寄存器级可见但源码名未定（置信 B；形状：按 (rpmKey/tpmKey, member) 分桶计数）。
2. key 语义 = checkApikeyLimit 构造的限流键（RealOrgIdStr 或六段拼接，见 FUNC-0xe45320 报告）。
3. reqLimit/tokLimit 参数在本函数内未参与判定（判定用 rpm/tpm 两个 int 栈/寄存器参数——与调用方 B3 的 R11=rpm/[RSP]=tpm 对应；reqLimit/tokLimit 仅入日志语义预留，置信 B）。

## 证据分级
E1 类型/接口（cache.Repo fun[13]/fun[17]/fun[12] 槽位）；E2 asm/伪代码逐坐标；E3 DB 调用边（B3 已登记委托边）；E5 三方一致。
"""

_A_64CE0 = """# FUNC-0xe64ce0 — `middleware.(*middleware).checkParamRange`（参数范围校验）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkParamRange(c core.Context, p *CompletionsParam 展开参数) (*CompletionsParam, bool, string, error, int)` —— 入参为 CompletionsParam 全字段展开（调用方 duffcopy 传参），返回（回填默认值后的 CompletionsParam 栈返回, 越界 bool, 动态 reason, err, errCode） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 552（entry 0xe64ce0，body_end(excl) 0xe65820，2880B） |
| 调用方 | checkParam（FUNC-0xe5f600 @0xe5fdd1）、checkParamForNoFilter（FUNC-0xe60be0）——B3 已记录调用契约 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkParamRange(c, p...) (*CompletionsParam, bool, string, error, int) {{
    is360 := strings.HasPrefix(p.Model, "360GPT") || strings.Index(p.Model, "360gpt") >= 0   // 0xe64d60/0xe64d8c
    if is360 {{
        mc, err, errCode := m.admManageApi.GetModelConfig(c, p.Model)   // fun[1]（0xe64dee）
        if err != nil {{ return nil, false, "", err, errCode }}          // 0xe64e6a duffcopy 栈返回
        dest := mc.SuperParamsDataDetail 默认表                          // newobject 0xe64ea0 + duffcopy 链
        if p.MaxTokens != nil && (*p.MaxTokens <= min || max < *p.MaxTokens) {{
            return nil, true, "max_tokens参数应>" + itoa(min) + "，<=" + itoa(max), nil, 0   // concatstring4 0xe64fc4；返回 (…,1,reason,nil,0) 0xe64fd6
        }}
        if p.Temperature != nil && 越界 {{ "temperature参数应>="+FormatFloat(min,"f",-1,64)+"，<="+… }}   // 0xe6504a FormatFloat
        if p.TopP != nil && 越界       {{ "top_p参数应>="+… }}
        if p.TopK != nil && 越界       {{ "top_k参数应>="+… }}
        if p.RepetitionPenalty != nil && 越界 {{ "repetition_penalty参数应>="+… }}
        _ = p.PresencePenalty; _ = p.FrequencyPenalty          // 仅默认值回填，无范围校验
        if p.NumBeams != nil && 越界   {{ "num_beams参数应>="+… }}
    }}
    // tools 扫描：tools[i].FunctionCall=="function"（0x6e6f6974636e7566）且 ToolChoice==nil → ToolChoice="auto" 装箱
    params := CompletionsParam{{ 全字段来自入参 + 上述默认回填 }}      // 栈上重建
    if checkFunctionParamExist(params) {{                             // 0xe65733 → 0xe65820
        return &params, true, "tool_choice指定的function在tools参数里不存在", nil, 0   // 0xe657bd（54B@0x112c8a4）
    }}
    return &params, false, "", nil, 0                                 // 0xe65773（0xe6578a bad 同型）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 360GPT 判定 | 0xe64d60 memequal("360GPT")；0xe64d8c strings.Index("360gpt") |
| GetModelConfig | 0xe64dee 间接调用（fun[1]）；duffcopy 栈返回 0xe64e0a/0xe64e6a |
| 默认表 | 0xe64ea0 newobject(SuperParamsDataDetail)；0xe64f8a duffcopy ×11 默认回填 |
| 六项范围 | MaxTokens 0xe64f27 FormatInt+0xe64fc4 concatstring4；Temperature/TopP/TopK/RepetitionPenalty/NumBeams 0xe6504a FormatFloat("f",-1,64)+concatstring4 ×6；分隔 "，<=" 5B@0x10eeedb；文案前缀 20/22/16/16/29/20B @0x1103520/0x1105cc2/0x10fe1a8/0x10fe1b8/0x110f61e/0x1103534 |
| bad 返回 | 0xe64fd6 `MOV EAX,1`（越界 bool=1），reason=(RBX,RCX)，err=nil，errCode=0 |
| tools 扫描 | 伪代码 tools 循环区段：FunctionCall=="function" 判（8B 常量比较）→ ToolChoice="auto" 装箱 |
| function 存在性 | 0xe65733 `CALL 0xe65820`（checkFunctionParamExist）；0xe65738 TEST AL；bad 0xe657bd（EAX=1，reason 54B@0x112c8a4 "tool_choice指定的function在tools参数里不存在"） |
| 放行/参数回填 | 0xe6573c-0xe65773 params 栈重建 + (false,"",nil,0)；0xe6578a-0xe657dc 同型 bad |

## 未决问题（置信声明）
1. `checkFunctionParamExist`（FUNC-0xe65820）本批只记录调用契约与固定 reason（其内部留后续子批）。
2. SuperParamsDataDetail 六项 min/max 的数值语义 = adm_manage_api_entity 默认表（Ghidra DWARF 名，置信 B；数值由 GetModelConfig 运行时提供）。
3. PresencePenalty/FrequencyPenalty 仅默认回填无范围校验（伪代码两处 `== nil → dest 默认` 直通，置信 A）。
4. 非 360GPT 模型跳过全部范围校验与 function 存在性检查（goto 0xe6573c，置信 A）。

## 证据分级
E1 类型/接口（ModelConfigData/SuperParamsDataDetail、CompletionsParam 全字段）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_64460 = """# FUNC-0xe64460 — `middleware.(*middleware).getPromptTokens`（私有链路 prompt token 计数）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) getPromptTokens(c core.Context, model string, messages []Message, functions []FunctionStruct) int` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 114（entry 0xe64460，body_end(excl) 0xe646c0，608B） |
| 调用方 | checkApikeyLimit @0xe46361、checkApikeyLimitForEvaluate @0xe47a87（P06-B3）；第三处调用点见 DB 调用边 |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) getPromptTokens(c core.Context, model string,
        messages []Message, functions []FunctionStruct) int {{
    tokens := 0
    if intid.IsPrivateBool(c) {{                        // 0xe644a8 → 0xd1a0a0
        texts := getMultiModalText(messages)            // 0xe644cd → 0xe646c0
        tokens = utf8.RuneCountInString(strings.Join(texts, ""))   // 0xe644d6 Join + 0xe644e0 countrunes
    }}
    c.Set("prompt_tokens", tokens)                       // fun[43]（0xe6451c 区段）
    c.Set("total_tokens", tokens)
    log.NewLogger(c).log("get request tokenize:", tokens)          // 0xe64567/0xe645e3（convT64 装箱）
    log.NewLogger(c).log(…tokens…)                        // 第二条 zap（format 渲染不全，同 B2 zap 注记）
    return tokens
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 私有门 | 0xe644a8 `CALL 0xd1a0a0`（IsPrivateBool） |
| 聚合计数 | 0xe644cd `CALL 0xe646c0`（getMultiModalText）；0xe644d6 strings.Join(0x511f40)；0xe644e0 runtime.countrunes(0x468f20) |
| Sets | 0xe6451c 区段 Set ×2（"prompt_tokens" 13B/"total_tokens" 12B，convT64 装箱 0xe644ea） |
| 日志 | 0xe64567/0xe645e3 NewLogger+zap ×2（gostr "get_request_tokenize_"；第二条 format Ghidra 渲染不全，置信 B） |
| 返回 | tokens（RAX）；model/functions 参数在反编译流中未使用（私有计数仅依赖 messages 文本——置信 A） |

## 未决问题（置信声明）
1. 公开链路 tokens=0 仍 Set(prompt_tokens/total_tokens=0)——真实计费计数在下游（p1/openai tokenize 仓库链，后续批次）。
2. 第二条 zap 日志的完整格式串未定（置信 B）。

## 证据分级
E1/E2/E3/E5 同批惯例（asm 114 条全量+伪代码+DB 调用边）。
"""

_A_44160 = """# FUNC-0xe44160 — `middleware.resolveAppMetadata`（应用元数据解析）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func resolveAppMetadata(r appInfoGetter, rawApp string) (app, externalApp, appName string)` |
| 源位 | __SRC__（DWARF；app_info.go:15——本批 DWARF 源文件首现） |
| 指令数 | 102（entry 0xe44160，body_end(excl) 0xe44300，416B） |
| 调用方 | checkApikeyLimit @0xe459e7（P06-B3；以 m.cache 经 convI2I(appInfoGetter) 传入） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func resolveAppMetadata(r appInfoGetter, rawApp string) (app, externalApp, appName string) {{
    if r == nil || rawApp == "" {{ return rawApp, "", "" }}
    v, err := r.Get("llmsec.cache.app_info:" + rawApp)   // fun[0]（0xe441d9）；键前缀 22B@0x1105c54 + concatstring2 0xe441c0
    if err != nil || v == "" {{ return rawApp, "", "" }}
    info := &appInfo{{}}                                  // newobject 0xe44215
    if json.Unmarshal([]byte(v), info) != nil {{ return rawApp, "", "" }}   // 0xe4422b stringtoslicebyte + 0xe44240
    app := rawApp
    if info.AppId != "" {{ app = info.AppId }}
    return app, info.ExternalId, info.AppName
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 缓存键 | 0xe441c0 concatstring2（前缀 "llmsec.cache.app_info:" 22B@0x1105c54）+0xe441d9 `CALL RDX`（appInfoGetter fun[0]=Get；cache.Repo itab 经 convI2I 窄化——B3 已证） |
| JSON 解码 | 0xe44215 newobject(appInfo)；0xe4422b stringtoslicebyte；0xe44240 json.Unmarshal(0x51b400) |
| 三元组 | 伪代码尾部：app=AppId‖rawApp；externalApp=ExternalId；appName=AppName（三路 nil/空回退 rawApp,"",""） |
| 失败路径 | 接口 nil/键空/Get err/值空/Unmarshal err 五路均 (rawApp,"","") |

## 未决问题（置信声明）
1. `appInfo` 结构三字段（AppId/ExternalId/AppName，string）由伪代码字段访问直接可证；完整 struct rtype 命名留类型清单批次。
2. appInfoGetter 接口方法集（fun[0]=Get）与 cache.Repo 的 itab 窄化关系已在 P06-B3 报告登记。

## 证据分级
E1/E2/E3/E5 同批惯例。
"""

_A_449E0 = """# FUNC-0xe449e0 — `middleware.trimMessagesImgBase64`（多模态图片 base64 载荷裁剪）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func trimMessagesImgBase64(messages []Message) []Message`（就地修改并返回） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 495（entry 0xe449e0，body_end(excl) 0xe45320，2368B） |
| 调用方 | checkApikeyLimit @0xe45420（P06-B3：http_req Set 前裁剪，防日志/上下文携带完整 base64） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func trimMessagesImgBase64(messages []Message) []Message {{
    for i := range messages {{
        content := messages[i].Content.([]any)          // 强断言，失败 panicdottypeE（0xe452e8）
        for j := range content {{
            m := content[j].(map[string]any)             // 强断言
            if m["type"] == "image_url" {{               // efaceeq 0xe44bf7；键 "type" 4B@0x10ea543
                if imageUrl := m["image_url"].(map[string]any); ok {{   // 键 "image_url" 9B@0x10f692c
                    u := flattenString(imageUrl["url"])  // 键 "url" 3B@0x10e98fe；string 或 []any(string/map) 递归拼接
                    if strings.Index(u, "data:image/") >= 0 {{              // 0xe44cfa；常量 11B@0x10f8cea
                        u2 := flattenString(imageUrl["url"])
                        parts := strings.Split(u2, ";base64,")               // 0xe44dc3 genSplit；8B@0x10f5637
                        if len(parts) == 2 {{
                            imageUrl["url"] = parts[0] + ";base64,"          // 0xe44de7 concatstring2 + 0xe44e14 mapassign——丢弃 base64 载荷
                            m["image_url"] = imageUrl
                        }}
                    }}
                }}
            }}
            content[j] = m
        }}
        messages[i].Content = content             // convTslice 0xe44ae4 重装箱
    }}
    return messages
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Content 强断言 | 0xe44bd1 mapaccess("type")+0xe44bf7 efaceeq；panicdottypeE 0xe452e8 |
| url 平铺 | 伪代码 url 平铺循环区段（string 直接拼/[]any 元素 string 拼/map 值 string 拼——三型 hash 分派 0x778cdb8(*string)/0xd99de76([]any)/0x38a195a4(map)） |
| base64 检测 | 0xe44cfa strings.Index("data:image/" 11B@0x10f8cea) |
| 载荷截断 | 0xe44dc3 genSplit(";base64," 8B@0x10f5637)；len==2 判；0xe44de7 concatstring2(parts[0]+";base64,")；0xe44e14 mapassign_faststr 回写 url/image_url |
| 重装箱 | 0xe44ae4 convTslice；Content 回写 messages[i] |

## 未决问题（置信声明）
1. Message 结构（0x1068120，0x70B）：Role string@0x0 / Content any@0x10 / Name string@0x20 / FunctionCall slice@0x30 / ToolCalls slice@0x48 / ToolCallId string@0x60（本批 rtype 解码，置信 A）。
2. flattenString 的精确 Go 形态（strings.Builder vs concat 循环）未命名；行为（三型拼接）已证。

## 证据分级
E1 类型/接口（Message 6 字段、map/slice hash 分派）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""


def build_analysis(fid):
    m = {f[0]: f for f in FUNCS}
    body = {"FUNC-0xe46680": _A_46680, "FUNC-0xe64ce0": _A_64CE0,
            "FUNC-0xe64460": _A_64460, "FUNC-0xe44160": _A_44160,
            "FUNC-0xe449e0": _A_449E0}[fid]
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
        "decompile_status": "OK (Ghidra 12.2)",
        "analysis_status": "F06_SEMANTIC_ANALYZED",
        "reconstruction_status": "R01_SOURCE_IDENTIFIED",
        "artifact_ids": art_ids,
        "inputs": {
            "disassembly_db": "v1.2 (frozen P05 input baseline; identity-pinned Ghidra project tpg_app.gpr)",
            "export_tool": "Ghidra 12.2 PUBLIC headless -process app -noanalysis -readOnly, script automation/exporters/ghidra_scripts/P06FunctionExport.java",
            "export_log": "ghidra_proj/export_p06_b4.log",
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
            {"claim": "asm/decompile 导出与 DB v1.2 边界一致（entry/end/instruction_count）",
             "level": "E2", "source": "analysis/disassembly/db + Ghidra 12.2 read-only export",
             "confidence": "A", "verification_status": "VERIFIED"},
            {"claim": "语义结论见 analysis.md（证据坐标逐条给出）；接口/结构体/常量由 ELF 运行时元数据解码互证"
                      "（Context 槽位表 ART-P06-094 沿革）；与 P06-B3 已记录调用契约逐寄存器复核一致",
             "level": "E5", "source": "asm + decompiler + runtime type/interface metadata + DB call_edges + gopclntab",
             "confidence": "A", "verification_status": "VERIFIED"},
        ],
        "created_at": T,
    }
    return (json.dumps(ev, ensure_ascii=False, indent=2) + "\n").encode("utf-8")


def art_id(fi, i):
    return f"ART-P06-{ART_BASE + fi * 5 + i}"


def build_art_rows(T):
    rows = []
    for fi, (fid, name, entry, end, ninstr, src, dcok, role) in enumerate(FUNCS):
        d = f"analysis/function_reports/{fid}"
        descs = {t[0]: t[3] for t in ART_TYPES}
        for i, (n, typ, fmt, _d) in enumerate(ART_TYPES):
            rows.append((art_id(fi, i), fid, d + "/" + n, typ, fmt, descs[n]))
    rows.append((art_id(len(FUNCS), 0), "", SCRIPT_REL, "REGISTRATION_SCRIPT", "PYTHON",
                 "P06-B4 登记脚本（MOD-011 已识别依赖五函数子批：B3 调用链闭合 freqLimitFunc/checkParamRange/"
                 "getPromptTokens/resolveAppMetadata/trimMessagesImgBase64；含 P06-B3 复审 EV 编号一致性修正"
                 "（evidence_registry EV-P06-17..21→017..021 + 五个 P06-B3 evidence.json 引用修正并重登记 v2）；"
                 "登记纪律=写入前拒绝+回滚验证+拒绝负测；生产事务载体：最终门禁在包络内+包络外零验证器；"
                 "自带双形状自测/结构自检/四类预检守卫）"))
    return rows


def append_art_rows(new_ar, T):
    for aid, fid, path, typ, fmt, desc in build_art_rows(T):
        p = f"{ROOT}/{path}"
        new_ar.append([aid, TASK, BATCH, fid, MODULE, typ, path, fmt,
                       str(os.path.getsize(p)), sha256(p),
                       "1", T, SESSION, desc, "VERIFIED",
                       "ART-P06-035;ART-P06-046" if fid == "" else ""])


def fix_r1_evidence_ids(new_ev, report_blobs):
    """R1 finding: rename EV-P06-17..21 -> EV-P06-017..021 in the evidence
    registry rows and the five P06-B3 evidence.json files (re-registered v2)."""
    fixed_rows = 0
    for r in new_ev:
        if r and r[0] in EV_FIX:
            r[0] = EV_FIX[r[0]]
            fixed_rows += 1
    assert fixed_rows == 5, fixed_rows
    for rel in R1_FIXED_FILES:
        blob = open(f"{ROOT}/{rel}", "rb").read()
        text = blob.decode("utf-8")
        for old, new in EV_FIX.items():
            text = text.replace(f'"{old}"', f'"{new}"')
        report_blobs[rel] = text.encode("utf-8")


def re_register_r1_files(new_ar, T):
    """Update the registry rows of the five fixed P06-B3 evidence.json
    artifacts (version 2, sha/size recomputed — registered-artifact rule)."""
    byid = {r[0]: i for i, r in enumerate(new_ar)}
    for k, rel in enumerate(R1_FIXED_FILES):
        aid = R1_FIXED_ARTS[k]
        r = new_ar[byid[aid]]
        assert r[6] == rel and r[10] == "1", (aid, r[6], r[10])
        p = f"{ROOT}/{rel}"
        r[8] = str(os.path.getsize(p))
        r[9] = sha256(p)
        r[10] = "2"
        r[11] = T
        r[12] = SESSION
        r[13] = (r[13] + "；v2（P06-B4/S-20261126-028）：registered_evidence_ids 的 EV 编号统一为"
                 "零填充惯例（EV-P06-17→EV-P06-017 等，复审 P06-B3 一致性发现），sha/size 随写入重算")
        r[14] = "VERIFIED"


def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b4refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, "analysis/function_reports/FUNC-0xe46680/analysis.md")
        os.makedirs(os.path.dirname(sentinel_path), exist_ok=True)
        sentinel = b"P06-B4 REFUSAL-TEST SENTINEL - must remain byte-identical\n"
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
    td = tempfile.mkdtemp(prefix="p06b4rollback-")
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
        r1 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td, "--inject-final-gate"],
                            capture_output=True, text=True, cwd=td)
        assert r1.returncode != 0, "ROLLBACK-TEST FAIL: injected run exited 0"
        for x in TOUCHED:
            now = open(os.path.join(td, x), "rb").read()
            assert now == base[x], f"ROLLBACK-TEST FAIL: {x} not restored byte-identically"
        for rel in NEW_FILES:
            assert not os.path.exists(os.path.join(td, rel)), \
                f"ROLLBACK-TEST FAIL: generated file not removed: {rel}"
        for x, n in base_counts.items():
            assert len(open(os.path.join(td, x), "rb").read().splitlines()) == n, \
                f"ROLLBACK-TEST FAIL: row count changed: {x}"
        r2 = subprocess.run([sys.executable, "-I", os.path.join(td, SCRIPT_REL), T,
                             "--root", td], capture_output=True, text=True, cwd=td)
        assert r2.returncode == 0, f"ROLLBACK-TEST FAIL: retry failed: {r2.stderr[-600:]}"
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
        sys.exit("usage: p06_b4_register.py <ANCHOR_ISO8601Z>")
    T = positional[0]
    assert iso_ok(T), T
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
    # ---- pre-write refusal + R1-fix preconditions ----
    _existing = [p for p in NEW_FILES if os.path.exists(f"{ROOT}/{p}")]
    if _existing:
        sys.exit("PRE-WRITE REFUSAL: generated report file(s) already exist (rollback can "
                 "only remove files this run created): " + "; ".join(_existing))
    _ev0 = {r[0] for r in read_csv(f"{ROOT}/tracking/csv/evidence_registry.csv")[1:]}
    _missing_ev = [o for o in EV_FIX if o not in _ev0]
    if _missing_ev:
        sys.exit("R1-FIX GUARD: unpadded evidence rows not found: " + "; ".join(_missing_ev))
    _pad_ev = [EV_FIX[o] for o in EV_FIX if EV_FIX[o] in _ev0]
    if _pad_ev:
        sys.exit("R1-FIX GUARD: padded evidence rows already exist: " + "; ".join(_pad_ev))
    _ar00 = {r[0]: r for r in _ar0[1:]}
    for k, aid in enumerate(R1_FIXED_ARTS):
        r = _ar00.get(aid)
        if r is None or r[6] != R1_FIXED_FILES[k] or r[10] != "1":
            sys.exit(f"R1-FIX GUARD: registry row {aid} precondition failed")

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
    report_blobs = {}
    fids = [f[0] for f in FUNCS]
    for fi, fid in enumerate(fids):
        d = f"analysis/function_reports/{fid}"
        art_ids = {n: art_id(fi, i) for i, n in
                   enumerate(("disassembly.asm", "pseudocode_ghidra.c",
                              "analysis.md", "metadata.json", "evidence.json"))}
        analysis_bytes = (_HEADER.format(
            name=[x[1] for x in FUNCS if x[0] == fid][0].split(".")[-1],
            fid=fid).encode("utf-8") + build_analysis(fid).encode("utf-8"))
        for n in ("disassembly.asm", "pseudocode_ghidra.c"):
            report_blobs[f"{d}/{n}"] = open(f"{ROOT}/{d}/{n}", "rb").read()
        report_blobs[f"{d}/analysis.md"] = analysis_bytes
        report_blobs[f"{d}/metadata.json"] = build_metadata(fid, T, art_ids, analysis_bytes)
        report_blobs[f"{d}/evidence.json"] = build_evidence(fid, T, art_ids, EV_IDS[fi])

    # ---- R1 finding: EV id fix in registry rows + P06-B3 evidence.json ----
    fix_r1_evidence_ids(new_ev, report_blobs)
    assert_cols(new_ev, 13, "evidence_registry(new)")

    # ---- evidence registry rows (this batch; zero-padded) ----
    ev_claims = {
        "FUNC-0xe46680": ("DATA_FLOW", "E5", "original/app",
          "分钟窗限流执行器：ZIncrBy rpm/tpm+60s Expire+超限回滚+429/1005",
          "freq_limit_new_<key>_rpm/_tpm 双 ZSet 计数（+1/+totalTokens，member 置信 B）；TTL==-1 → Expire 60s"
          "（0xdf8475800 @0xe467ee/0xe46960）；current_rpm/current_tpm Sets；超限回滚 -1/-totalTokens；"
          "freq_limit_hit_metrics=rpm/tpm；429/1005 + reqMsg/tokMsg 栈参返回；B3 委托契约逐寄存器复核一致"),
        "FUNC-0xe64ce0": ("DATA_FLOW", "E5", "original/app",
          "参数范围校验：360GPT 系六项范围+默认回填+function 存在性",
          "仅 360GPT 系启用范围校验（非 360GPT goto 直通 0xe6573c）；GetModelConfig→SuperParamsDataDetail 默认表；"
          "max_tokens/temperature/top_p/top_k/repetition_penalty/num_beams 六项越界即 (1, prefix+min+，<=+max)；"
          "presence/frequency penalty 仅默认回填；tools FunctionCall==function→ToolChoice=auto 兜底；"
          "checkFunctionParamExist→(1, tool_choice指定的function在tools参数里不存在 54B@0x112c8a4)"),
        "FUNC-0xe64460": ("DATA_FLOW", "E5", "original/app",
          "私有链路 token 计数：IsPrivate 门+多模态文本 rune 计数",
          "IsPrivateBool 私有门（公开链路 tokens=0 仍 Set prompt_tokens/total_tokens）；getMultiModalText+Join+"
          "countrunes；两条 zap 日志；model/functions 参数反编译流未使用"),
        "FUNC-0xe44160": ("DATA_FLOW", "E5", "original/app",
          "应用元数据解析：llmsec.cache.app_info: 缓存+appInfo JSON",
          "五路失败回退 (rawApp,\"\",\")；缓存键前缀 22B@0x1105c54；appInfo{AppId,ExternalId,AppName} JSON 解码；"
          "app=AppId‖rawApp；appInfoGetter=cache.Repo itab convI2I 窄化（B3 已证）"),
        "FUNC-0xe449e0": ("DATA_FLOW", "E5", "original/app",
          "多模态图片 base64 载荷裁剪：data:image/ 检测+;base64, 截断",
          "Content.([]any)+map 强断言（panicdottypeE 0xe452e8）；type==image_url→image_url.url 平铺（三型 hash 分派）→"
          "Index(data:image/ 11B@0x10f8cea)→Split(;base64, 8B@0x10f5637) len==2→url=parts[0]+;base64,（载荷丢弃）"
          "就地回写+convTslice 重装箱；Message 6 字段解码（0x1068120, 0x70B）"),
    }
    for fi, fid in enumerate(fids):
        typ, lvl, srcf, claim, detail = ev_claims[fid]
        new_ev.append([EV_IDS[fi], fid, MODULE, typ, lvl, srcf,
                       f"analysis/function_reports/{fid}/ (asm 逐坐标+analysis.md)",
                       ";".join(art_id(fi, i) for i in range(5)),
                       f"{claim}：{detail}", "A", "VERIFIED", T,
                       "B3 调用链闭合（freqLimitFunc 契约见 FUNC-0xe45320 报告未决项 1、checkParamRange 见 "
                       "FUNC-0xe5f600 未决项 1——本批双双落地）；EV 编号沿用零填充惯例"])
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
        r[14] = ("P06-B4：asm+伪代码+类型/接口/常量 ELF 解码一致（E5）；B3 调用链闭合"
                 "（freqLimitFunc/checkParamRange 契约落地）；R02+ 留 P07")
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "13", new_mt[i][5]
    new_mt[i][5] = "18"
    new_mt[i][13] = ("P06-B4/S-20261126-028：18/269 函数 F06_SEMANTIC_ANALYZED（B2 前缀族 8+五复杂核心 5+"
                     "已识别依赖 5：freqLimitFunc/checkParamRange/getPromptTokens/resolveAppMetadata/"
                     "trimMessagesImgBase64；B3 调用链闭合）；MOD-011 剩余前缀族函数（约 251）留后续子批；"
                     "P07 重建未开始故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B4 ----
    new_bt.append([BATCH, MODULE, "MOD-011 已识别依赖函数子批（B3 调用链闭合）",
                   "adaptive_mini_batch_dependency_closure",
                   ";".join(fids), 5, "MIXED(102-552 指令；5/5 反编译成功)",
                   "P06-B3", "1", "1", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe44160..FUNC-0xe65820(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 24});tracking/csv/function_progress.csv",
                   "5/5 函数产出 asm+反编译+analysis.md+metadata+evidence 并三方一致；B3 两项调用契约"
                   "（freqLimitFunc/checkParamRange）落地；EV 编号一致性修正（P06-B3 复审发现）随本登记闭环；"
                   "双轨状态 F06+R01 落表",
                   "checkpoint 计划『P06-B3+ 已识别依赖优先』；P06-B3 复审 EV-P06-17..21 编号统一并入本登记"
                   "（evidence_registry 行名+5 个 evidence.json 引用+5 行登记 v2）"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B4 ----
    new_pt.append([TASK, "P06", "P06-B4 MOD-011 已识别依赖函数语义分析（B3 调用链闭合）",
                   "P06-B3 复审有条件通过后按 checkpoint 计划启动：freqLimitFunc/checkParamRange/"
                   "getPromptTokens/resolveAppMetadata/trimMessagesImgBase64 五依赖函数；EV 编号一致性"
                   "修正随本登记闭环",
                   "P06-B3", "", "COMPLETED", "AI", "",
                   "automation/scripts/p06_b4_register.py;ghidra_proj/export_p06_b4.log",
                   "automation/scripts/p06_b4_register.py;automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe44160..FUNC-0xe65820;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "5/5 asm+5/5 反编译；B3 契约逐寄存器复核一致；EV-P06-17..21→017..021 统一（registry 行名+"
                   "5 个 evidence.json+登记 v2）；036 v20 快照与本批提交树同步；记录时间==定点提交时间",
                   T, T,
                   f"ART-P06-{ART_BASE}..{ART_BASE + 24} 新登记；{ART_BASE + 25} 登记脚本；EV-P06-022..026 新登记；"
                   "EV-P06-017..021 编号修正；R1_FIXED 5 行 v2 重登记；function_progress 5 行 F06+R01；"
                   "ART-P02-002 v7 重登记；module_tasks 18/269；ISSUE 零新增"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261126-028 ----
    new_sh.append([SESSION, "2026-11-26",
                   "P06-B4 已识别依赖函数语义分析（B3 调用链闭合+EV 编号修正）",
                   "P06", BATCH, ";".join(fids),
                   "P06-B3 复审有条件通过（一项非阻塞 EV 编号一致性发现）后按 checkpoint 计划启动：五依赖函数"
                   "（102-552 指令，5/5 反编译成功）逐函数 asm+伪代码精读。语义结论：freqLimitFunc=ZIncrBy "
                   "rpm/tpm 双计数+60s Expire+超限回滚+429/1005+freq_limit_hit_metrics（B3 委托契约落地）；"
                   "checkParamRange=仅 360GPT 系六项范围对照 ModelConfig 默认表+presence/frequency 默认回填+"
                   "tool_choice auto 兜底+checkFunctionParamExist 固定文案（B3 调用契约落地）；getPromptTokens="
                   "IsPrivate 门+多模态文本 rune 计数+prompt/total_tokens Sets；resolveAppMetadata=llmsec.cache."
                   "app_info: 缓存+appInfo JSON 三元组；trimMessagesImgBase64=data:image/ 检测+;base64, 截断"
                   "（载荷丢弃，Message 6 字段解码）。EV 编号修正随本登记闭环（registry 行名 017..021+五个 "
                   "P06-B3 evidence.json 引用+其登记行 v2）。036 v20 快照在本批最终文件集重生成",
                   "automation/scripts/p06_b4_register.py;ghidra_proj/export_p06_b4.log;analysis/function_reports/FUNC-0xe44160..FUNC-0xe65820;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0", "ISSUE-P02-001(OPEN);ISSUE-P06-001..038(CLOSED)",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B4+：MOD-011 剩余前缀族函数子批（约 251 个，FreqLimit*/ParamValidate* 及其余中间件前缀，"
                   "按 AGENTS §8 自适应子批推进）；checkFunctionParamRunge 下游 checkFunctionParamExist 等新识别"
                   "依赖顺延；P05-005 行表回填并行",
                   "复现命令：python3 automation/scripts/p06_b4_register.py --self-test 与 "
                   "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 "
                   "git 历史，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b4.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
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
    new_c["next_session_plan"] = ("P06-B4+：MOD-011 剩余前缀族函数子批（约 251 个，FreqLimit*/ParamValidate* "
     "及其余中间件前缀，按 AGENTS §8 自适应子批推进；登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；EV 编号"
     "零填充惯例延续）；P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B4（{SESSION}，2026-11-26）：已识别依赖五函数子批完成（5/5 反编译成功）——B3 两项调用契约"
     f"（freqLimitFunc/checkParamRange）落地；P06-B3 复审 EV 编号一致性发现随本登记闭环（017..021 统一）。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B4 ({SESSION}): five identified-dependency functions analyzed (5/5 decompiled OK), closing the "
     f"P06-B3 call chains (freqLimitFunc/checkParamRange contracts recorded by P06-B3 now grounded). The "
     f"P06-B3 review's EV id consistency finding is fixed in this registration: registry rows renamed to "
     f"EV-P06-017..021, the five P06-B3 evidence.json references updated and re-registered as version 2.")

    # ============ Transaction: phases 2+3+final gate inside one envelope ============
    reg_path = f"{ROOT}/{REG}"
    snap_path = f"{ROOT}/{SNAP}"
    states = p06_txn.save_states([f"{ROOT}/{x}" for x in TOUCHED])
    created = []
    try:
        # ---- Phase 2: write report files + R1-fixed evidence.json + registry + gate ----
        for rel, blob in report_blobs.items():
            p = f"{ROOT}/{rel}"
            if not os.path.exists(p):
                created.append(p)
            p06_txn.atomic_write(p, blob)
        new_ar = [row[:] for row in ar]
        append_art_rows(new_ar, T)  # sizes/sha computed post-write
        re_register_r1_files(new_ar, T)
        assert len(new_ar) - 1 == final_rows, (len(new_ar) - 1, final_rows)
        p06_txn.atomic_write(reg_path, p06_txn.rows_to_bytes(new_ar))
        proc = subprocess.run([sys.executable, "-I", f"{ROOT}/automation/validators/p06_validate_registry.py",
                               "--json-out", snap_path, "--executed-at", T],
                              check=False, capture_output=True, text=True)
        p06_txn.snapshot_gate(proc.returncode, snap_path, final_rows, T)

        # ---- Phase 3: commit remaining tracking files ----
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
        assert r[10] == "19", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "20"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v20：P06-B4 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "6", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "7"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v7（P06-B4/S-20261126-028）："
                      "5 行已识别依赖（freqLimitFunc/checkParamRange/getPromptTokens/resolveAppMetadata/"
                      "trimMessagesImgBase64）升至 F06_SEMANTIC_ANALYZED/R01_SOURCE_IDENTIFIED"
                      "（MOD-011 累计 18 行 F06），sha/size 随写入重算")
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b4gate-"), "gate.json")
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
    print("OK P06-B4 records written with anchor", T)


if __name__ == "__main__":
    main()
