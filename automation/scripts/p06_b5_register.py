#!/usr/bin/env python3
"""P06-B5 registration: MOD-011 dependency-closure + freq-limit core sub-batch.

Batch scope (AGENTS §8 adaptive mini-batch; checkpoint plan "P06-B4+"):
getMultiModalText / checkFunctionParamExist / (*SlidingWindowLimiter).Limit /
checkApikeyLimitForImagesV2 / checkApikeyLimitForImages — the two B4-identified
dependencies (getMultiModalText from getPromptTokens; checkFunctionParamExist
from checkParamRange with the B4-R1-corrected direction) plus the freq-limit
v2 core trio (Redis Lua sliding window + its two image-rate-limit cores).
4/5 decompiled OK; checkApikeyLimitForImages decompile FAILED (same Ghidra
error class as FUNC-0xe46ea0) — asm-first, recorded honestly.

Discipline (P06-B2-R1/R2/R3 + P06-B3/B4 lineage, unchanged): pre-write
refusal for any generated report file; ONE-SHOT four-record-class guard; one
transactional envelope (final gate INSIDE the envelope; BaseException rollback
restores pre-run bytes and removes only files this run created); --test-rollback
(isolated tree = git archive ef1b3d3… + version-pinned overlay 035/046/THIS
script + export inputs overlay + injected run then clean retry + changeset
equality vs the production tree, ART-P06-036 size/sha exempted); --test-refusal;
all record timestamps == the pinned commit anchor (argv[1]).

ONE-SHOT: four-record-class pre-flight before any write.
Usage: p06_b5_register.py <ANCHOR_ISO8601Z> [--root DIR]
Test modes: --self-test | --test-no-post-envelope-exit | --test-rollback |
            --test-refusal | --inject-final-gate (test-only)
"""
import csv, hashlib, json, os, shutil, subprocess, sys, tempfile
from pathlib import Path

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p06_txn

ROOT = os.environ.get("TPG_ROOT") or str(Path(__file__).resolve().parents[2])
SESSION = "S-20261126-030"
BATCH = "P06-B5"
TASK = "P06-B5"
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
    ("FUNC-0xe646c0", "app/internal/router/middleware.getMultiModalText",
     "0xe646c0", "0xe64ce0", 331, "middle_param_validate.go:643", True,
     "多模态文本提取器（Content string 直取；[]any 分片仅 type==text 取 text 字段拼接）"),
    ("FUNC-0xe65820", "app/internal/router/middleware.checkFunctionParamExist",
     "0xe65820", "0xe659e0", 98, "middle_param_validate.go:801", True,
     "tool_choice 函数存在性校验（B4-R1 修正方向的调用目标：true=通过/false=缺失）"),
    ("FUNC-0xe582e0", "app/internal/router/middleware.(*SlidingWindowLimiter).Limit",
     "0xe582e0", "0xe58580", 133, "middle_freq_limit_v2.go:60", True,
     "Redis Lua 滑动窗口限流执行器（EVAL 509B 脚本：ZREMRANGEBYSCORE+ZCOUNT+ZADD/PEXPIRE）"),
    ("FUNC-0xe58580", "app/internal/router/middleware.(*middleware).checkApikeyLimitForImagesV2",
     "0xe58580", "0xe59280", 524, "middle_freq_limit_v2.go:74", True,
     "图片限流 v2 核心（GetKeyInfo+GetPreReportAction 限流键+Lua 滑动窗 10000/60s+类型自愈 Del+429/1005）"),
    ("FUNC-0xe49ac0", "app/internal/router/middleware.(*middleware).checkApikeyLimitForImages",
     "0xe49ac0", "0xe4ab00", 689, "middle_freq_limit.go:481", False,
     "图片限流 v1 核心（status 三段缓存+双阈值 10000/10000+ImgLimit/ReqLimit Sets+429/1005）"),
]
NEW_DIRS = [f"analysis/function_reports/{f[0]}" for f in FUNCS]
NEW_FILES = [f"analysis/function_reports/{f[0]}/{n}" for f in FUNCS
             for n in ("analysis.md", "metadata.json", "evidence.json")]
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B5 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]
ART_BASE = 151
EV_IDS = [f"EV-P06-{27+i:03d}" for i in range(5)]  # zero-padded (convention)
SCRIPT_REL = "automation/scripts/p06_b5_register.py"
OVERLAY_PINNED = [("automation/scripts/p06_txn.py", "ART-P06-046"),
                  ("automation/validators/p06_validate_registry.py", "ART-P06-035")]
BASE_COMMIT = "ef1b3d32f15459a296daa759fd626b3cea9a792f"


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

_A_646C0 = """# FUNC-0xe646c0 — `middleware.getMultiModalText`（多模态文本提取器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func getMultiModalText(messages []Message) []string` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 331（entry 0xe646c0，body_end(excl) 0xe64ce0，1568B） |
| 调用方 | getPromptTokens（FUNC-0xe64460 @0xe644cd，P06-B4；文本聚合供 rune 计数） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func getMultiModalText(messages []Message) []string {{
    out := make([]string, 0)
    for _, msg := range messages {{
        switch content := msg.Content.(type) {{          // Content any @Message+0x10（B4 已解码 0x70B 结构）
        case string:                                     // hash 0x778cdb8 分派
            out = append(out, content)
        case []any:                                      // hash 0xd99de76 分派
            for _, part := range content {{
                m := part.(map[string]any)               // 强断言（panicdottypeE 0xe64cac）
                if _, ok := m["type"].(string); !ok {{ continue }}   // 键 "type" 4B@0x10ea543；非 string 跳过 0xe64940
                if v, ok := m["text"]; ok {{              // 键 "text" 4B@0x10ea55f @0xe649a0
                    if s, ok := v.(string); ok {{         // hash 0x778cdb8 CMP @0xe649c1
                        out = append(out, s)              // growslice 0xe647b5
                    }}
                }}
            }}
        }}
    }}
    return out
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| Content 分派 | 0xe6472d duffcopy(Message)；slice 型判 0xe6478x（nil→空 slice 出口）；string 型 hash 0x778cdb8 |
| 分片遍历 | []any 循环+map 强断言 panicdottypeE 0xe64cac |
| type 键 | 0xe64922 `LEA RCX,[0x10ea543]`+0xe64929 EDI=4 mapaccess1_faststr；0xe64936-0xe64943 string 型 CMP（0xf3a4c0）非 string 跳过 |
| text 键 | 0xe649a0 `LEA RCX,[0x10ea55f]`+0xe649a7 EDI=4；0xe649c1 hash CMP→append |
| 追加 | 0xe647b5 growslice（string slice，步长 0x10） |

## 未决问题（置信声明）
1. 与 trimMessagesImgBase64（FUNC-0xe449e0）构成多模态消息处理对：后者裁剪 image_url base64 载荷，本函数只提取 type==text 分片文本（image_url 分片被跳过，置信 A）。
2. 纯文本 Content（string 型）直取不加工（置信 A）。

## 证据分级
E1 类型/接口（Message、map/slice/string hash 分派）；E2 asm/伪代码逐坐标；E3 DB 调用边；E5 三方一致。
"""

_A_65820 = """# FUNC-0xe65820 — `middleware.checkFunctionParamExist`（tool_choice 函数存在性校验）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func checkFunctionParamExist(params chat_service.CompletionsParam) bool`（值传参——调用方 checkParamRange @0xe65733 传入） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 98（entry 0xe65820，body_end(excl) 0xe659e0，448B） |
| 调用方 | checkParamRange（FUNC-0xe64ce0 @0xe65733；P06-B4/B4-R1 已记录调用契约与 JZ 方向——本批为该调用目标落地） |

## 语义（伪源码重建；反编译可用，三方一致 E5；与 B4-R1 修正方向严格一致）
```go
func checkFunctionParamExist(params chat_service.CompletionsParam) bool {{
    toolStu := &ToolStruct{{}}                        // newobject 0xe65841；middleware 本地 ToolStruct 型
    if tc, ok := params.ToolChoice.(map[string]any); ok {{
        b, _ := json.Marshal(tc)                       // 0xe65889
        if json.Valid(b) {{                             // 0xe658a0
            json.Unmarshal(b, toolStu)                 // 0xe658c4（ToolChoice map → ToolStruct{{Type string; Function *{{Name string;…}}}}）
            if toolStu.Type == "function" {{            // len==8 + 常量 0x6e6f6974636e7566 @0xe65980 memequal
                for _, t := range params.Tools {{
                    if t.Type == "function" && t.Function.Name == toolStu.Function.Name {{
                        return true                     // 找到 → 校验通过
                    }}
                }}
                return false                            // 遍历尽未找到 → false（调用方据此进错误返回）
            }}
        }}
    }}
    return true                                         // ToolChoice 非 function 型 map → 直通（0xe659xx 尾）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| ToolStruct 分配 | 0xe65841 newobject（middleware.ToolStruct：Type string + Function *{{Name…}}，Ghidra DWARF 名） |
| Marshal/Valid/Unmarshal | 0xe65889 / 0xe658a0 / 0xe658c4 |
| function 常量 | 0xe65980 memequal；len==8 判 + 0x6e6f6974636e7566 |
| 遍历 | params.Tools 步进循环；t.Function.Name vs toolStu.Function.Name memequal → true |
| false 出口 | 遍历尽未命中 → false（B4-R1 修正：调用方 0xe6573a JZ 0xe6578a 即 false 进错误返回） |
| 直通出口 | ToolChoice 非 map[string]any 或 JSON 无效或 Type≠function → true（尾部） |

## 未决问题（置信声明）
1. middleware.ToolStruct（本地型）与 openai_model_entity.ToolStruct（params.Tools 元素型）为两个不同类型（Ghidra DWARF 名区分，置信 A）；字段形状一致（Type + Function.Name）。
2. json.Valid 先行校验失败同样直通 true（置信 A，伪代码短路链）。

## 证据分级
E1/E2/E3/E5 同批惯例。
"""

_A_582E0 = """# FUNC-0xe582e0 — `(*SlidingWindowLimiter).Limit`（Redis Lua 滑动窗口限流执行器）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (l *SlidingWindowLimiter) Limit(ctx context.Context, key string) (bool, error)` |
| 源位 | __SRC__（DWARF；middle_freq_limit_v2.go:60——新源文件首现） |
| 指令数 | 133（entry 0xe582e0，body_end(excl) 0xe58580，672B） |
| 调用方 | checkApikeyLimitForImagesV2（FUNC-0xe58580 @0xe58a80） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
type SlidingWindowLimiter struct {{
    _       // +0x0
    script  *redis.Script      // +0x8
    window  time.Duration      // +0x10（纳秒）
    limit   int64              // +0x18（阈值）
}}

func (l *SlidingWindowLimiter) Limit(ctx, key string) (bool, error) {{
    nowMs := time.Now().UnixMilli 等价（0xe58346 time.Now；wall>>30+0xdd7b17f80 秒 → ×1000+纳秒/1e6 − 0x3883122cd800 毫秒）
    return l.script.Run(ctx, rdb.cmdable, []string{{key}},       // 0xe58520 Script.Run（0x9ad520）
        int64(l.window/1e6), l.limit, nowMs).Bool()              // 0xe58525 Cmd.Bool（0x96e140）
}}
```
Lua 脚本全文（509B @0x113f8d2，checkApikeyLimitForImagesV2 经 redis.NewScript @0xe58996 装载，本批整串提取）：
```lua
-- 限流对象
local key = KEYS[1]
-- 窗口大小
local window = tonumber(ARGV[1])
-- 阈值
local threshold = tonumber(ARGV[2])
local now = tonumber(ARGV[3])
-- 窗口的起始时间
local min = now - window

redis.call('ZREMRANGEBYSCORE', key, '-inf', min)
local cnt = redis.call('ZCOUNT', key, '-inf', '+inf')
if cnt >= threshold then
    return "true"
else
    -- 把 score 和 member 都设置成 now
    redis.call('ZADD', key, now, now)
    redis.call('PEXPIRE', key, window)
    return "false"
end
```
返回语义：**true = cnt≥threshold（超限命中）**；false = 未达阈值（已 ZADD 记本次 + PEXPIRE window）。调用方 V2 以 `false→放行 / true→429` 解释（与 0xe58a80 后 TEST 一致）。

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| 结构字段 | +0x8 script / +0x10 window / +0x18 limit（伪代码 `*(self+0x10)/(self+0x18)`，置信 A） |
| 毫秒时钟 | 0xe58346 time.Now；0xdd7b17f80 常量与 B3/B4 分钟取整同源；0x3883122cd800 纪元修正 |
| EVAL | 0xe58520 Script.Run；KEYS=[key]；ARGV=[window/1e6, limit, nowMs]（0xe58425 convT64 ×3） |
| Bool | 0xe58525 Cmd.Bool（字符串 "true"/"false" → bool） |

## 未决问题（置信声明）
1. ZADD member=score=now 的边界语义：同毫秒并发请求合并为一条 ZSET 条目（Lua 注释「把 score 和 member 都设置成 now」原文直证，置信 A）——精确并发计数粒度为毫秒。
2. +0x0 首字段用途未定（Limit 未引用，置信 B）。

## 证据分级
E1/E2/E3/E5 同批惯例（Lua 全文为本批 ELF 直读新增证据）。
"""

_A_58580 = """# FUNC-0xe58580 — `middleware.(*middleware).checkApikeyLimitForImagesV2`（图片限流 v2 核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForImagesV2(c core.Context, scene string, extra *T) (httpCode int, errCode int, reason string)`（第三参为调用方传入的场景标识串；*T 指针参用途未定，置信 B） |
| 源位 | __SRC__（DWARF） |
| 指令数 | 524（entry 0xe58580，body_end(excl) 0xe59280，3328B） |
| 调用方 | FreqLimitForImages* 闭包族（DB 调用边直证：FreqLimitForImagesChangeBg.func1 @0xe54ba0、FreqLimitForImagesSimpleDraw.func1 @0xe57800 等——调用点传参 `MOV (%rdx),%rdi; 0x8(%rdx),%rsi` 取请求参数结构内字符串） |

## 语义（伪源码重建；反编译可用，三方一致 E5）
```go
func (m *middleware) checkApikeyLimitForImagesV2(c core.Context, scene string, …) (int, int, string) {{
    apiKey := intid.ApiKeyString(c)                                  // 0xe585cb
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)    // fun[0]（0xe58621 区段，栈返回 duffcopy）
    action := ""
    if err != nil {{
        prometheus.QpsCountLog(Wrapper)                              // 0xe586f4
        b, _ := json.Marshal(keyInfo)                                // 0xe58717
        log.NewLogger(c).log("admManageApi GetKeyInfo response", string(b), "model", scene, "err", msg, "errCode", errCode)
        action = "tools_enlarge"                                     // 13B@0x10faee3（错误回退动作名）
    }} else {{
        action = adm_manage_api_repo.GetPreReportAction(c)           // 0xe588da（0xd1de40）
    }}
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)              // 0xe58900/0xe5890a
    limitKey := scene + "_" + admQid + "_" + action                  // concatstring5 0xe58952
    rdb := m.cache.Client()                                          // cache fun[0]
    script := redis.NewScript(luaSource 509B@0x113f8d2)              // 0xe58996
    limiter := SlidingWindowLimiter{{cmdable: rdb, script: script, window: 60000000000, limit: 10000}}   // 60s/10000 @0xe589a4 区段
    allowed, err2 := limiter.Limit(c, limitKey)                      // 0xe58a80 → FUNC-0xe582e0
    if err2 != nil {{
        log.NewLogger(c).log("images limit err", err2, "limitKey:", limitKey)
        t, e := rdb.Type(c, limitKey)                                 // cmdable.Type 0xe58c47（0x97ecc0）
        if e != nil {{ log…("images checking key type error:", e, "keyType:", t) }}
        if t != "none" && t != "zset" {{                              // 0x656e6f6e/0x7465737a 4字节比较 @0xe58exx
            if _, e2 := rdb.Del(c, limitKey); e2 != nil {{ log…("images deleting key error:", e2) }}   // 0xe58ea5（0x97b560）
        }}
    }}
    if !allowed {{ return 200, 0, "" }}                               // Lua 返 false（未达阈值）→ 放行
    // 超限（Lua 返 true）：
    prometheus.QpsCountLog(1.0, "checkApikeyLimitForImages"+intid.ApiKeyNameString(c))   // 0x1109c61 25B 前缀 + concatstring2
    imgType := images_service.GetImageType(c)                        // 0xe590a6（0xd45a00）
    log.NewLogger(c).log(imgType, limitKey, 10000,
        fmt.Sprintf(" images hit minute req limit limitKey:%s imagesPerMin:%d,", limitKey, 10000))   // 57B@0xe59139 区段
    return 429, 1005, "api-key请求图片数超出分钟限制"                  // 0xe5923x（0x1ad/0x3ed；40B@0x111f74f）
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| GetKeyInfo | 0xe585cb ApiKeyString；0xe58621 区段 fun[0] 间接调用 + duffcopy 0xe585eb/0xe5864a |
| action 回退 | 0xe588da GetPreReportAction；错误分支 zap 五参 + "tools_enlarge" 13B@0x10faee3 |
| 限流键 | 0xe58900/0xe5890a AdmQidInt+FormatInt；0xe58952 concatstring5（scene/「_」/admQid/「_」/action） |
| Lua/limiter | 0xe5898a EBX=0x1fd(509B)+0xe5898f `LEA RAX,[0x113f8d2]`+0xe58996 NewScript；window=0xdf8475800(60s)/limit=10000 @0xe5899b-0xe589a4 区段 |
| Limit | 0xe58a80 `CALL 0xe582e0`；返回 bool：false→0xe58exx 放行 (0xc8,0,"") |
| 类型自愈 | 0xe58c47 cmdable.Type；0x656e6f6e("none")/0x7465737a("zset") 4B 比较；0xe58ea5 cmdable.Del |
| 超限返回 | 0xe59139 Sprintf(57B)；0xe5923x (0x1ad,0x3ed,40B@0x111f74f "api-key请求图片数超出分钟限制") |

## 未决问题（置信声明）
1. scene 参数语义 = 调用方闭包从请求参数结构取出的场景/应用标识串（直证寄存器流；具体字段名置信 B）。
2. extra 指针参（R8，调用点 `LEA R8,[RSP+0x60]`）用途未定（置信 B；不参与限流键与判定主链）。
3. GetKeyInfo 错误不中止——action 回退 "tools_enlarge" 后继续限流判定（置信 A，伪代码控制流）。

## 证据分级
E1/E2/E3/E5 同批惯例；Lua 全文为跨函数共享证据（见 FUNC-0xe582e0 报告）。
"""

_A_49AC0 = """# FUNC-0xe49ac0 — `middleware.(*middleware).checkApikeyLimitForImages`（图片限流 v1 核心）

## 身份
| 项 | 值 |
|---|---|
| 签名 | `func (m *middleware) checkApikeyLimitForImages(c core.Context, …) (httpCode int, errCode int, reason string)` |
| 源位 | __SRC__（DWARF） |
| 指令数 | 689（entry 0xe49ac0，body_end(excl) 0xe4ab00，4160B） |
| 调用方 | 图片闭包族（DB 调用边 19 条直呼本函数） |
| 反编译 | **FAILED**：`Low-level Error: Joined varnode does not match size of record`（Ghidra 12.2，与 FUNC-0xe46ea0 同类）；asm-first，导出器标记文件登记 |

## 语义（伪源码重建；全部坐标出自 asm 清单逐行读；骨架与 checkApikeyLimitForEvaluate/B3 同族）
```go
func (m *middleware) checkApikeyLimitForImages(c core.Context, …) (int, int, string) {{
    apiKey := intid.ApiKeyString(c)                                  // 0xe49b13
    keyInfo, err, errCode := m.admManageApi.GetKeyInfo(c, apiKey)    // 0xe49b88 区段（duffzero/duffcopy）
    // GetKeyInfo 错误 → prometheus QpsCountLog ×1 + json.Marshal + NewLogger zap（同 V2 形态）
    admQid := strconv.FormatInt(intid.AdmQidInt(c), 10)              // 0xe49e2c/0xe49e36
    limitKey/flagKey := concatstring4(…, "_", …, "_flag")            // 0xe49e80 ×4；"_flag"5B@0x10eeec7（0xe49e65）
    imgType := images_service.GetImageType(c)                        // 0xe49ef5（×3 处引用）
    now := time.Now()                                                 // 0xe49fd6
    statusKey := concatstring4(model?, "_", admQid, "_status")       // 0xe4a08b；"_status"7B@0x10f3cd5（0xe4a07e）
    v, err2 := m.cache.Get(c, statusKey)                              // 0xe4a0ae `CALL R12`（fun[6] Get）
    reqLeft, imgLeft := 10000, 10000                                  // 0xe4a0b6 R10D=0x2710/0xe4a0c6 ESI=0x2710（Get 成功→默认双 1 万）
    if err2 != nil {{
        parts := strings.Split(v, "_")                                // 0xe4a0e6 genSplit（len≤1/2 → panicIndex 0xe4aa9e/0xe4aa91）
        reqLeft = ParseInt(parts[0]); imgLeft = ParseInt(parts[1])    // 0xe4a118/0xe4a151（base 10 bits 64）
        // 第三段时间戳 → 分钟窗折算（与 B3 ForEvaluate 同形：0xe4a03a R12 常量 -0x5e4dfc14c2e60000）
    }}
    // Sets：c.Set("ImgLimit"…) / c.Set("checkApikeyLimitForImages"…)  // "ImgLimit"8B@0x10f566f（0xe4a313）、
    //   25B@0x1109c61（0xe4a2eb）、"ReqLimit"8B@0x10f5667（0xe4a7c2）——经 0xe4a726 `CALL RDX`（fun[43]@+0x170）
    // 超限判定与 status 回写（concatstring5 0xe4a6ea 三段重建）同 B3 骨架
    // 两条超限文案路径（fmt.Sprintf ×2 @0xe4a50d；" images hit minute req limit reqCountLeft:%d,imageCountLeft:" 57B@0x113a3bb）：
    //   返回 (0x1ad, 0x3ed, "api-key请求图片数超出分钟限制" 40B@0x111f74f)  // 0xe4a5be/0xe4aa65 两处
    // prometheus QpsCountLog ×3（0xe49c54 区段）
    // 放行 (0xc8, 0, "")
}}
```

## 关键证据坐标
| 事实 | 坐标 |
|---|---|
| GetKeyInfo | 0xe49b13/0xe49b52/0xe49bae；0xe49b88 `CALL R9`（fun[0]） |
| 双阈值默认 | 0xe4a0b6 R10D=0x2710(10000)/0xe4a0c6 ESI=0x2710(10000) |
| status 解析 | 0xe4a0e6 genSplit；0xe4a118/0xe4a151 ParseInt；panicIndex 0xe4aa9e/0xe4aa91/0xe4aa8c |
| Sets | 0xe4a313 "ImgLimit"；0xe4a2eb "checkApikeyLimitForImages"；0xe4a7c2 "ReqLimit"；0xe4a726 Set 调用 |
| 文案 | 0xe4a4f1 Sprintf 57B@0x113a3bb；返回 0xe4a5be-0xe4a5dc 与 0xe4aa65-0xe4aa83（(0x1ad,0x3ed,40B@0x111f74f)） |
| status 回写 | 0xe4a6ea concatstring5 |

## 未决问题（置信声明）
1. 反编译失败（同 e46ea0 错误类）；骨架置信 A（双阈值/status 三段/Sets/文案/返回码全部落坐标），折算公式细节置信 B（与 B3 ForEvaluate 同形推断）。
2. v1 与 v2 并存：v1 自管理 status 缓存（本函数），v2 委托 Lua 滑动窗（FUNC-0xe58580/e582e0）——两代实现均活跃（调用边 19 条），替换意图未定（置信 B）。
3. concatstring4 的 limitKey/flagKey 具体组成寄存器级可见但源码名未定（置信 B）。

## 证据分级
E1/E2/E3；E4/E5 以 asm+元数据两方一致为上限（伪代码缺失，见 metadata.decompile_status）。
"""

def build_analysis(fid):
    m = {f[0]: f for f in FUNCS}
    body = {"FUNC-0xe646c0": _A_646C0, "FUNC-0xe65820": _A_65820,
            "FUNC-0xe582e0": _A_582E0, "FUNC-0xe58580": _A_58580,
            "FUNC-0xe49ac0": _A_49AC0}[fid]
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
        "decompile_status": ("OK (Ghidra 12.2)" if f[6] else
         "FAILED: Low-level Error: Joined varnode does not match size of record "
         "(Ghidra 12.2; exporter marker file registered as the pseudocode artifact; "
         "analysis is asm-first E1/E2)"),
        "analysis_status": "F06_SEMANTIC_ANALYZED",
        "reconstruction_status": "R01_SOURCE_IDENTIFIED",
        "artifact_ids": art_ids,
        "inputs": {
            "disassembly_db": "v1.2 (frozen P05 input baseline; identity-pinned Ghidra project tpg_app.gpr)",
            "export_tool": "Ghidra 12.2 PUBLIC headless -process app -noanalysis -readOnly, script automation/exporters/ghidra_scripts/P06FunctionExport.java",
            "export_log": "ghidra_proj/export_p06_b5.log",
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
            {"claim": "asm/decompile 导出与 DB v1.2 边界一致（entry/end/instruction_count）；"
                      "反编译失败的函数（如有）如实登记（导出器标记文件）",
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
                 "P06-B5 登记脚本（MOD-011 依赖闭合+限流核心子批：getMultiModalText/checkFunctionParamExist/"
                 "SlidingWindowLimiter.Limit/checkApikeyLimitForImagesV2/checkApikeyLimitForImages；B4 依赖"
                 "闭合且方向与 B4-R1 修正一致；Lua 滑动窗脚本 509B 全文提取登记；e49ac0 反编译失败如实登记；"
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






def iso_ok(t):
    return t.endswith("Z") and len(t) == 20


def run_test_refusal(T):
    td = tempfile.mkdtemp(prefix="p06b5refusal-")
    try:
        subprocess.run(["git", "archive", BASE_COMMIT], cwd=ROOT, check=True,
                       stdout=open(os.path.join(td, "base.tar"), "wb"))
        subprocess.run(["tar", "-xf", os.path.join(td, "base.tar"), "-C", td], check=True)
        _overlay_test_tree(td)
        sentinel_path = os.path.join(td, "analysis/function_reports/FUNC-0xe646c0/analysis.md")
        os.makedirs(os.path.dirname(sentinel_path), exist_ok=True)
        sentinel = b"P06-B5 REFUSAL-TEST SENTINEL - must remain byte-identical\n"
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
    td = tempfile.mkdtemp(prefix="p06b5rollback-")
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
        sys.exit("usage: p06_b5_register.py <ANCHOR_ISO8601Z>")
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
    # ---- pre-write refusal ----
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


    # ---- evidence registry rows (this batch; zero-padded) ----
    ev_claims = {
        "FUNC-0xe646c0": ("DATA_FLOW", "E5", "original/app",
          "多模态文本提取器：Content string 直取；分片仅 type==text",
          "Message.Content 三型分派（string 直取/[]any 分片/map 强断言 panicdottypeE 0xe64cac）；"
          "type 键 4B@0x10ea543（非 string 跳过 0xe64940）；text 键 4B@0x10ea55f；与 trimMessagesImgBase64 "
          "构成多模态处理对（image_url 分片被跳过）"),
        "FUNC-0xe65820": ("DATA_FLOW", "E5", "original/app",
          "tool_choice 函数存在性校验（B4-R1 修正方向的调用目标）",
          "ToolChoice.(map[string]any)→Marshal→Valid→Unmarshal 到 middleware.ToolStruct→Type==function→"
          "遍历 params.Tools 匹配 Function.Name→true/false；非 function 型 ToolChoice 直通 true；"
          "与 B4-R1 修正（0xe6573a JZ：false=错误返回）严格一致"),
        "FUNC-0xe582e0": ("DATA_FLOW", "E5", "original/app",
          "Redis Lua 滑动窗口限流执行器（EVAL 全文提取）",
          "SlidingWindowLimiter{script@+0x8, window@+0x10, limit@+0x18}；EVAL 509B 脚本 @0x113f8d2"
          "（ZREMRANGEBYSCORE 修剪→ZCOUNT≥threshold 返 true(命中)否则 ZADD now+PEXPIRE 返 false）；"
          "ARGV=[window/1e6, limit, nowMs]；本报告登记 Lua 全文"),
        "FUNC-0xe58580": ("DATA_FLOW", "E5", "original/app",
          "图片限流 v2 核心：GetKeyInfo+GetPreReportAction 限流键+Lua 滑动窗",
          "limitKey=scene_admQid_action（concatstring5）；GetKeyInfo 错误回退 action=tools_enlarge 不中止；"
          "cache.Client→NewScript(509B)→SlidingWindowLimiter{60s,10000}→Limit；err→Type 自愈（非 none/zset→Del）；"
          "超限→QpsCountLog+GetImageType+429/1005（api-key请求图片数超出分钟限制 40B@0x111f74f）"),
        "FUNC-0xe49ac0": ("DATA_FLOW", "E2", "original/app",
          "图片限流 v1 核心：status 三段缓存+双阈值 10000/10000",
          "与 B3 ForEvaluate 同骨架：GetKeyInfo→statusKey(_status) Get→err 走默认 10000/10000（0xe4a0b6/0xe4a0c6）"
          "else Split+ParseInt+分钟折算；Sets ImgLimit/ReqLimit/checkApikeyLimitForImages；两条超限文案→"
          "429/1005（@0x111f74f）；反编译失败如实登记（asm-first，调用边 19 条）"),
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
        r[14] = ("P06-B5：asm+伪代码(4/5；e49ac0 反编译失败如实登记)+类型/接口/常量/Lua ELF 解码一致"
                 "（E5）；B4 依赖闭合（getMultiModalText/checkFunctionParamExist）；R02+ 留 P07")
    assert_cols(new_fp, 15, "function_progress(new)")

    # ---- module_tasks MOD-011 ----
    mti = [i for i, r in enumerate(new_mt) if r and r[0] == MODULE]
    assert len(mti) == 1
    i = mti[0]
    assert new_mt[i][5] == "18", new_mt[i][5]
    new_mt[i][5] = "23"
    new_mt[i][13] = ("P06-B5/S-20261126-030：23/269 函数 F06_SEMANTIC_ANALYZED（B2 前缀族 8+五复杂核心 5+"
                     "已识别依赖 5+依赖闭合与限流核心 5：getMultiModalText/checkFunctionParamExist/Limit/"
                     "checkApikeyLimitForImagesV2/checkApikeyLimitForImages；Lua 脚本全文提取）；"
                     "middle_freq_limit.go 图片闭包族（约 40 对）与 ParamValidate 前缀族留后续子批；"
                     "P07 重建未开始故 IN_PROGRESS")
    assert_cols(new_mt, 14, "module_tasks(new)")

    # ---- batch_tasks P06-B5 ----
    new_bt.append([BATCH, MODULE, "MOD-011 依赖闭合+限流核心子批（B4 调用链闭合+Lua 滑动窗）",
                   "adaptive_mini_batch_dependency_closure",
                   ";".join(fids), 5, "COMPLEX(98-689 指令；4/5 反编译成功；1 失败已登记)",
                   "P06-B4", "1", "1", "COMPLETED", SESSION,
                   "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/metadata/gin_core_interface_methods.json(ART-P06-094);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
                   f"analysis/function_reports/FUNC-0xe49ac0..FUNC-0xe659e0(ART-P06-{ART_BASE}..ART-P06-{ART_BASE + 24});tracking/csv/function_progress.csv",
                   "5/5 asm+4/5 反编译（e49ac0 失败如实登记）；Lua 脚本全文提取（509B）并三方一致；"
                   "B4 两项依赖（getMultiModalText/checkFunctionParamExist）落地且方向与 B4-R1 修正一致；"
                   "双轨状态 F06+R01 落表",
                   "checkpoint 计划『P06-B4+』；middle_freq_limit_v2.go 源文件首现；图片闭包族留后续子批"])
    assert_cols(new_bt, 16, "batch_tasks(new)")

    # ---- project_tasks P06-B5 ----
    new_pt.append([TASK, "P06", "P06-B5 MOD-011 依赖闭合+限流核心语义分析（Lua 滑动窗）",
                   "P06-B4-R1 复审通过后按 checkpoint 计划启动：getMultiModalText/checkFunctionParamExist/"
                   "SlidingWindowLimiter.Limit/checkApikeyLimitForImagesV2/checkApikeyLimitForImages；"
                   "B4 依赖闭合且方向与 B4-R1 修正一致",
                   "P06-B4", "", "COMPLETED", "AI", "",
                   "automation/scripts/p06_b5_register.py;ghidra_proj/export_p06_b5.log",
                   "automation/scripts/p06_b5_register.py;automation/validators/p06_registry_validation.json;analysis/function_reports/FUNC-0xe49ac0..FUNC-0xe659e0;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "5/5 asm+4/5 反编译（e49ac0 失败如实登记）；Lua 509B 全文提取；B4 依赖方向与 B4-R1 修正一致；"
                   "036 v22 快照与本批提交树同步；记录时间==定点提交时间",
                   T, T,
                   f"ART-P06-{ART_BASE}..{ART_BASE + 24} 新登记；{ART_BASE + 25} 登记脚本；EV-P06-027..031；"
                   "function_progress 5 行 F06+R01；ART-P02-002 v8 重登记；module_tasks 23/269；ISSUE 零新增"])
    assert_cols(new_pt, 15, "project_tasks(new)")

    # ---- session_history S-20261126-030 ----
    new_sh.append([SESSION, "2026-11-26",
                   "P06-B5 依赖闭合+限流核心语义分析（Lua 滑动窗提取）",
                   "P06", BATCH, ";".join(fids),
                   "P06-B4-R1 复审通过后按 checkpoint 计划启动：五函数（98-689 指令；4/5 反编译成功）逐函数 "
                   "asm+伪代码精读。语义结论：getMultiModalText=Content 三型分派（string 直取/[]any 分片仅 "
                   "type==text 取 text）；checkFunctionParamExist=ToolChoice map→Marshal/Valid/Unmarshal→"
                   "Type==function→遍历 Tools 匹配 Function.Name→true/false（与 B4-R1 修正方向严格一致）；"
                   "SlidingWindowLimiter.Limit=EVAL 509B Lua 脚本（ZREMRANGEBYSCORE+ZCOUNT≥threshold 返 true "
                   "否则 ZADD+PEXPIRE 返 false；ARGV=[windowMs,limit,nowMs]，脚本全文提取 @0x113f8d2）；"
                   "checkApikeyLimitForImagesV2=GetKeyInfo（错误回退 action=tools_enlarge 不中止）→limitKey="
                   "scene_admQid_action→Lua 限流 10000/60s→Type 自愈 Del→429/1005；checkApikeyLimitForImages="
                   "v1 同骨架 status 三段缓存+双阈值 10000/10000+ImgLimit/ReqLimit Sets+429/1005（反编译失败"
                   "如实登记，调用边 19 条）。middle_freq_limit_v2.go 源文件首现。036 v22 快照在本批最终文件集重生成",
                   "automation/scripts/p06_b5_register.py;ghidra_proj/export_p06_b5.log;analysis/function_reports/FUNC-0xe49ac0..FUNC-0xe659e0;automation/validators/p06_registry_validation.json;tracking/csv/*.csv;tracking/session/session_checkpoint.json;config/project_manifest.json",
                   "0", "0", "ISSUE-P02-001(OPEN);ISSUE-P06-001..039(CLOSED)",
                   f"{ROOT}/tracking/session/session_checkpoint.json",
                   "P06-B5+：MOD-011 剩余前缀族子批（图片闭包族约 40 对/ParamValidate 前缀族等，AGENTS §8 "
                   "自适应子批；纪律沿用）；P05-005 行表回填并行",
                   "复现命令：python3 automation/scripts/p06_b5_register.py --self-test 与 "
                   "--test-no-post-envelope-exit（应 PASS）；--test-refusal 与 --test-rollback（主检出，依赖 "
                   "git 历史，应 PASS）；git archive HEAD 干净副本运行验证器应 PASS；Ghidra 导出命令与日志见 "
                   "ghidra_proj/export_p06_b5.log；本提交以 GIT_*_DATE 定点使记录时间==提交时间；SHA 见 git log"])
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
    new_c["next_session_plan"] = ("P06-B5+：MOD-011 剩余前缀族子批（图片闭包族约 40 对/ParamValidate 前缀族"
     "等，AGENTS §8 自适应子批推进；登记脚本沿用写入前拒绝+回滚验证+拒绝负测纪律；EV 编号零填充惯例延续）；"
     "P05-005 行表回填并行")
    new_c["notes"] = (c.get("notes", "") +
     f" P06-B5（{SESSION}，2026-11-26）：依赖闭合+限流核心子批完成（4/5 反编译成功）——B4 两项依赖落地"
     f"（方向与 B4-R1 修正一致）；Lua 滑动窗脚本全文提取（509B@0x113f8d2）；e49ac0 反编译失败如实登记。")
    new_m["status"] = "P06_IN_PROGRESS"
    new_m["notes"] = (new_m.get("notes", "") +
     f" P06-B5 ({SESSION}): dependency-closure + freq-limit core sub-batch (4/5 decompiled OK). The two "
     f"B4-identified dependencies grounded (directions consistent with the B4-R1 correction); the Redis "
     f"Lua sliding-window script (509B) extracted in full; checkApikeyLimitForImages decompile failure "
     f"recorded honestly (asm-first, 19 call edges).")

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
        assert r[10] == "21", r[10]
        r[8] = str(os.path.getsize(snap_path))
        r[9] = sha256(snap_path)
        r[10] = "22"
        r[11] = T
        r[12] = SESSION
        r[13] = ("VAL-P06-002 验证记录（v20：P06-B4 最终文件集重生成，行数=提交树登记行数，与 036 登记严格同步；"
                 "生成经 p06_txn.snapshot_gate 全字段校验；语义沿革见 035 v3 描述与 ISSUE-P06-014）")
        r[14] = "VERIFIED"
        fp_row = new_ar[byid2["ART-P02-002"]]
        assert fp_row[10] == "7", fp_row[10]
        fp_row[8] = str(os.path.getsize(fp_path))
        fp_row[9] = sha256(fp_path)
        fp_row[10] = "8"
        fp_row[11] = T
        fp_row[12] = SESSION
        fp_row[13] = ("28214 行 F01_DISCOVERED / R00_NOT_STARTED 起表；v8（P06-B5/S-20261126-030）："
                      "5 行依赖闭合与限流核心（getMultiModalText/checkFunctionParamExist/Limit/"
                      "checkApikeyLimitForImagesV2/checkApikeyLimitForImages）升至 F06_SEMANTIC_ANALYZED/"
                      "R01_SOURCE_IDENTIFIED（MOD-011 累计 23 行 F06），sha/size 随写入重算")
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
                _dbg = os.path.join(tempfile.mkdtemp(prefix="b5gate-"), "gate.json")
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
    print("OK P06-B5 records written with anchor", T)


if __name__ == "__main__":
    main()
