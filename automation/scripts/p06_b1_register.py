#!/usr/bin/env python3
"""P06-B1 registration: metadata/evidence generation + tracking CSV updates.

Discipline (AGENTS §0/§11, R14+ practice):
- every CSV write goes through a constructor with a pre-append column-count assertion;
- artifact rows carry on-disk sha256/size computed at write time;
- evidence rows reference artifact ids computed in this run (no hand-typed ids).
"""
import csv, hashlib, json, os, subprocess, sys

ROOT = "/home/bas/Projects/tpg"
SESSION = "S-20261126-005"
BATCH = "P06-B1"
TASK = "P06-B1"
MODULE = "MOD-013"
NOW = subprocess.run(["date", "-u", "+%Y-%m-%dT%H:%M:%SZ"], capture_output=True, text=True).stdout.strip()

FUNCS = [
    ("FUNC-0xea3880", "app/internal/web/controller/chat_handler.(*handler).Completions", "0xea3880", "0xea38e1", 26, "func_completions.go:29"),
    ("FUNC-0xea3900", "app/internal/web/controller/chat_handler.(*handler).Completions.func1", "0xea3900", "0xea4164", 381, "func_completions.go:30"),
    ("FUNC-0xea4180", "app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate", "0xea4180", "0xea41e1", 26, "func_completions.go:110"),
    ("FUNC-0xea4200", "app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate.func1", "0xea4200", "0xea4764", 237, "func_completions.go:111"),
    ("FUNC-0xea4780", "app/internal/web/controller/chat_handler.(*handler).CompletionsEval", "0xea4780", "0xea47e1", 26, "func_completions.go:156"),
    ("FUNC-0xea4800", "app/internal/web/controller/chat_handler.(*handler).CompletionsEval.func1", "0xea4800", "0xea4d64", 237, "func_completions.go:157"),
]
ROLE = {f[0]: ("方法值包装器（注册期）" if ".func1" not in f[1] else "请求期控制器闭包") for f in FUNCS}
ART_TYPES = [("disassembly.asm", "DISASSEMBLY", "ASM", "Ghidra 12.2 listing 导出（E2）"),
             ("pseudocode_ghidra.c", "PSEUDOCODE", "C", "Ghidra 12.2 反编译输出（E2，非源码真相）"),
             ("analysis.md", "FUNCTION_ANALYSIS", "MD", "P06-B1 语义分析报告"),
             ("metadata.json", "FUNCTION_REPORT_METADATA", "JSON", "函数报告元数据（边界/来源/输入钉扎/文件哈希）"),
             ("evidence.json", "FUNCTION_EVIDENCE", "JSON", "函数级证据登记")]

def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def read_csv(path):
    with open(path, newline="", encoding="utf-8") as f:
        return list(csv.reader(f))

def write_csv(path, rows):
    with open(path, "w", newline="", encoding="utf-8") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)

def assert_cols(rows, n, name):
    bad = [i for i, r in enumerate(rows) if len(r) != n]
    if bad:
        sys.exit(f"FATAL: {name} rows with wrong column count {n}: {bad[:5]}")

# ---------- 1. artifact id assignment (pure arithmetic) ----------
FUNC_ART = {}
aid = 3  # 001=exporter script, 002=export log
for fid, *_ in FUNCS:
    FUNC_ART[fid] = [f"ART-P06-{aid + k:03d}" for k in range(5)]
    aid += 5
EXPORTER_ART = "ART-P06-001"
REGISTER_SCRIPT_ART = f"ART-P06-{aid:03d}"

# ---------- 2. metadata.json ----------
for fid, name, entry, end, n_instr, dwarf in FUNCS:
    d = os.path.join(ROOT, "analysis/function_reports", fid)
    files = {}
    for fn in ("disassembly.asm", "pseudocode_ghidra.c", "analysis.md"):
        p = os.path.join(d, fn)
        files[fn] = {"size": os.path.getsize(p), "sha256": sha256(p)}
    meta = {
        "function_id": fid,
        "binary_id": "sha256:774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd",
        "function_name": name,
        "entry_va": entry,
        "end_va_exclusive": end,
        "instruction_count": n_instr,
        "address_space": "VA, non-PIE imageBase 0x400000",
        "dwarf_source": dwarf,
        "module_id": MODULE,
        "batch_id": BATCH,
        "session_id": SESSION,
        "role": ROLE[fid],
        "analysis_status": "F06_SEMANTIC_ANALYZED",
        "reconstruction_status": "R01_SOURCE_IDENTIFIED",
        "artifact_ids": {t[0]: i for t, i in zip(ART_TYPES, FUNC_ART[fid])},
        "inputs": {
            "disassembly_db": "v1.2 (frozen P05 input baseline; identity-pinned Ghidra project tpg_app.gpr)",
            "export_tool": "Ghidra 12.2 PUBLIC headless -process app -noanalysis -readOnly, script automation/exporters/ghidra_scripts/P06FunctionExport.java",
            "export_log": "ghidra_proj/export_p06_b1.log",
        },
        "files": files,
        "created_at": NOW,
    }
    with open(os.path.join(d, "metadata.json"), "w", encoding="utf-8") as f:
        json.dump(meta, f, ensure_ascii=False, indent=1)
        f.write("\n")

# ---------- 3. evidence_registry rows (13 cols, ids computed above) ----------
def ev(eid, fid, etype, level, src, loc, arts, claim, conf, notes):
    return [eid, fid, MODULE, etype, level, src, loc, ";".join(arts), claim, conf,
            "VERIFIED", NOW, notes]

fa = FUNC_ART
EVIDENCE = [
    ev("EV-P06-001", "FUNC-0xea3900", "DISASSEMBLY_DECOMPILATION", "E5",
       "analysis/function_reports/FUNC-0xea3900/", "disassembly.asm 381 instr + pseudocode + DB v1.2 call_edges",
       [fa["FUNC-0xea3900"][0], fa["FUNC-0xea3900"][1], fa["FUNC-0xea3900"][2]],
       "Completions.func1 请求期链路：ShouldBindJSON(param)→失败 log.Error(c,err.Error(),c.Mid())+AbortWithStatusJSON(400,OpenaiNotStreamErrorResponse{Error{Code:'1001',Message:codeText[1001]}})；成功 ApiKeyString 掩码≤6→QpsCountLog→chatService.Completions(fun[0]) 按 (RawMessage,error,code) 三元组返回；错误码 10101/10111/10114→429、10104/10105→400、10100/10102/10103/10109/10110 及默认→500、1004/1006/1007/1008→401；非流式 JSON(200,RawMessage)，流式跳过写响应", "A",
       "asm 逐条+反编译+运行时类型/接口元数据三方一致（E5）；类型名解码以 0xfc75a0(OpenaiNotStreamErrorResponse) 标定"),
    ev("EV-P06-002", "FUNC-0xea3900", "BINARY_TYPE_METADATA", "E1",
       "original/app", "itab go:itab.*gin-core.context,...gin-core.Context @0x1b13918 → interfacetype mhdr 73 方法",
       [EXPORTER_ART],
       "gin-core.Context 接口方法序（fun[i]）：fun[2]=AbortWithStatusJSON、fun[23]=JSON、fun[27]=Mid、fun[50]=ShouldBindJSON——控制器用到的 4 个 itab 槽位方法名由接口类型元数据直接解码", "A",
       "nameOff 基址 0xeab000；槽位偏移 0x28/0xd0/0xf0/0x1a8 与 asm 一致"),
    ev("EV-P06-003", "FUNC-0xea3900", "BINARY_TYPE_METADATA", "E1",
       "original/app", "runtime type descriptors: chat_service.CompletionsParam @0x10c59e0 等",
       [fa["FUNC-0xea3900"][3]],
       "请求/响应 schema 从二进制类型元数据全量恢复：CompletionsParam 344B/31 字段（Model string@0, Messages slice@16 json+binding:required, Stream *bool@144 与 asm [param+0x90] 互证等）；OpenaiNotStreamErrorResponse 32B 嵌套 {Error:{Code,Message}}；json.RawMessage @0xf80ec0", "A",
       "structType 字段名以绝对 VA 解码；rtype 名以 0xeab001 基址解码；字段偏移与 asm 访存坐标逐项互证"),
    ev("EV-P06-004", "FUNC-0xea4200", "DISASSEMBLY_DECOMPILATION", "E5",
       "analysis/function_reports/FUNC-0xea4200/", "disassembly.asm 237 instr + rodata @0x10f2500 + 类型元数据",
       [fa["FUNC-0xea4200"][0], fa["FUNC-0xea4200"][1], fa["FUNC-0xea4200"][2]],
       "CompletionsEvaluate.func1：Bind 失败与业务错误一律 HTTP 200 包裹 OpenaiForEvaluateResponse{Status:'failed'(rodata 0x10f2500), Reason:codeText[code]}；成功路径无流式分支直接 JSON(200,RawMessage)；服务方法=chatService fun[2]=CompletionsEvaluate；参数 CompletionsEvaluateParam 208B/20 字段", "A",
       "与 Completions.func1 的差异维度全部有 asm 坐标；'failed' 字符串经 objdump -s 直接读取"),
    ev("EV-P06-005", "FUNC-0xea4800", "DISASSEMBLY_DECOMPILATION", "E5",
       "analysis/function_reports/FUNC-0xea4800/", "disassembly.asm 237 instr + 类型元数据 @0x1042020/@0x10564c0",
       [fa["FUNC-0xea4800"][0], fa["FUNC-0xea4800"][1], fa["FUNC-0xea4800"][2]],
       "CompletionsEval.func1 与 Evaluate 同构但：服务方法=chatService fun[1]=CompletionsEval；参数 CompletionsEvalParam 64B；响应类型 OpenaiForEvalResponse 72B/4 字段（无 Reply）；同样 200 包裹失败信封", "A",
       "接口方法序 Completions<CompletionsEval<CompletionsEvaluate 与 itab 槽位 +0x18/+0x20/+0x28 一致"),
    ev("EV-P06-006", "FUNC-0xea3880", "CALL_GRAPH", "E5",
       "analysis/modules/", "DB v1.2 call_edges: caller 0xea55c0@0xea5806 → 0xea3880；route_registration_evidence.json",
       [fa["FUNC-0xea3880"][0], fa["FUNC-0xea3880"][1], fa["FUNC-0xea3880"][2]],
       "Completions 方法值包装器（newobject {F=0xea3900, X0=h} 返回 HandlerFunc）唯一确定 caller 为 MOD-010 路由注册函数 0xea55c0，与 P05 注册期路由证据（POST /v1/chat/completions 构造闭包）双向印证；Evaluate/Eval 包装器同构（F=0xea4200/0xea4800，闭包结构类型 @0xfd8a60 三者共享）", "A",
       "包装器 26 条指令逐条读；三个 funcval 共享类型佐证源码级方法值模式"),
    ev("EV-P06-007", "FUNC-0xea3900", "DATA_FLOW", "E2",
       "original/app", "rodata 常量块 0x1b01968/0x1b019a8（Completions）、0x1b019e8/0x1b01a28（Evaluate）、0x1b01a68/0x1b01aa8（Eval）",
       [fa["FUNC-0xea3900"][1]],
       "QpsCountLog 参数结构（0x40B）：{count float64=1.0, model string, route string(常量 'Completions'/'CompletionsEvaluate'/'CompletionsEval'), apiKey string(≤6 字符掩码, 错误路径空串), status int=200}；错误路径 model 槽被覆写为 strconv.Itoa(code)", "B",
       "字段名属 go-lego prometheus 包（MOD-040 待补）；本条按栈偏移+常量块内容记录语义位"),
]

# ---------- 4. evidence.json per function ----------
for fid, *_ in FUNCS:
    d = os.path.join(ROOT, "analysis/function_reports", fid)
    evjson = {
        "function_id": fid,
        "session_id": SESSION,
        "batch_id": BATCH,
        "registered_evidence_ids": [r[0] for r in EVIDENCE if r[1] == fid],
        "artifact_ids": {t[0]: i for t, i in zip(ART_TYPES, FUNC_ART[fid])},
        "entries": [
            {"claim": "asm/decompile 导出与 DB v1.2 边界一致（entry/end/instruction_count）",
             "level": "E2", "source": "analysis/disassembly/db + Ghidra 12.2 read-only export",
             "confidence": "A", "verification_status": "VERIFIED"},
            {"claim": "语义结论见 analysis.md（证据坐标逐条给出）",
             "level": "E5", "source": "asm + decompiler + runtime type/interface metadata + DB call_edges",
             "confidence": "A", "verification_status": "VERIFIED"},
        ],
        "created_at": NOW,
    }
    with open(os.path.join(d, "evidence.json"), "w", encoding="utf-8") as f:
        json.dump(evjson, f, ensure_ascii=False, indent=1)
        f.write("\n")

# ---------- 5. artifact_registry rows (16 cols, hashes now computable) ----------
def art(aid_, path, atype, fmt, desc, fid="", rel=""):
    p = os.path.join(ROOT, path)
    return [aid_, TASK, BATCH, fid, MODULE if fid else "", atype, path, fmt,
            os.path.getsize(p), sha256(p), "1", NOW, SESSION, desc, "VERIFIED", rel]

ART_ROWS = [
    art(EXPORTER_ART, "automation/exporters/ghidra_scripts/P06FunctionExport.java", "EXPORT_SCRIPT", "JAVA",
        "P06 每函数 Ghidra 12.2 headless 只读导出器（listing asm + decompiler C）", "", "ART-P04-014"),
    art("ART-P06-002", "ghidra_proj/export_p06_b1.log", "EXPORT_LOG", "TEXT",
        "P06-B1 导出日志：6/6 EXPORT-OK, fail=0（-readOnly 模式）"),
]
for fid, name, entry, end, n_instr, dwarf in FUNCS:
    for (fn, atype, fmt, desc), aid_ in zip(ART_TYPES, FUNC_ART[fid]):
        ART_ROWS.append(art(aid_, f"analysis/function_reports/{fid}/{fn}", atype, fmt, desc, fid))
ART_ROWS.append(art(REGISTER_SCRIPT_ART, "automation/scripts/p06_b1_register.py", "REGISTRATION_SCRIPT", "PYTHON",
    "P06-B1 登记/CSV 构造脚本（列数前置断言）"))

# ---------- 6. CSV updates ----------
fp = read_csv(os.path.join(ROOT, "tracking/csv/function_progress.csv"))
assert_cols(fp, 15, "function_progress")
fmap = {r[0]: i for i, r in enumerate(fp)}
for fid, *_ in FUNCS:
    i = fmap[fid]
    r = fp[i]
    if r[0] != fid:
        sys.exit(f"FATAL: function_progress row mismatch at {fid}")
    r[1] = "F06_SEMANTIC_ANALYZED"
    r[2] = "R01_SOURCE_IDENTIFIED"
    r[9] = "ANALYSIS_VERIFIED"
    r[10] = SESSION
    r[11] = NOW
    r[13] = ";".join(FUNC_ART[fid])
    r[14] = ("P06-B1：asm+伪代码+类型/接口元数据三方一致（E5）；F04/F05 由 DB v1.2 与 Ghidra 反编译达成；"
             "F07 升级与 R02+ 留 P07；未决问题见 analysis.md")
    fp[i] = r
write_csv(os.path.join(ROOT, "tracking/csv/function_progress.csv"), fp)

mt = read_csv(os.path.join(ROOT, "tracking/csv/module_tasks.csv"))
assert_cols(mt, 14, "module_tasks")
icol = {n: i for i, n in enumerate(mt[0])}
for r in mt[1:]:
    if r[0] == MODULE:
        r[icol["analyzed_function_count"]] = "6"
        r[icol["status"]] = "IN_PROGRESS"
        r[icol["notes"]] = (f"{BATCH}/{SESSION}：6/6 函数 F06_SEMANTIC_ANALYZED（3 方法值包装器+3 请求期闭包）；"
                            "P07 重建未开始故 IN_PROGRESS；路由 URL（evaluate/eval 端点）待 MOD-010/MOD-040 注册批次补证")
write_csv(os.path.join(ROOT, "tracking/csv/module_tasks.csv"), mt)

mm = read_csv(os.path.join(ROOT, "tracking/csv/module_master.csv"))
assert_cols(mm, len(mm[0]), "module_master")
mh = {n: i for i, n in enumerate(mm[0])}
if "analyzed_function_count" in mh:
    for r in mm[1:]:
        if r[0] == MODULE:
            r[mh["analyzed_function_count"]] = "6"
    write_csv(os.path.join(ROOT, "tracking/csv/module_master.csv"), mm)
else:
    print("note: module_master has no analyzed_function_count column; skipped")

bt = read_csv(os.path.join(ROOT, "tracking/csv/batch_tasks.csv"))
assert_cols(bt, 16, "batch_tasks")
fids = ";".join(f[0] for f in FUNCS)
bt.append([BATCH, MODULE, "chat_handler HTTP 控制器入口层语义分析", "adaptive_mini_batch_complex_core",
           fids, "6", "MIXED(包装器简单+闭包中复杂)", "", "2", "2", "COMPLETED", SESSION,
           "analysis/disassembly/db v1.2(ART-P04-007..017);analysis/modules/business_call_graph.json(ART-P05-004);tracking/csv/function_master.csv(ART-P02-001);ghidra_proj/tpg_app.gpr",
           f"analysis/function_reports/FUNC-0xea3880..FUNC-0xea4800(ART-P06-001..{REGISTER_SCRIPT_ART});tracking/csv/function_progress.csv",
           "6/6 函数产出 asm+伪代码+analysis.md+metadata+evidence 并三方一致（asm/反编译/类型元数据）；双轨状态 F06+R01 落表",
           "P06 首批次；请求路径自顶向下锚点；middleware/chat_service 大模块留 B2+ 按前缀分子批"])
write_csv(os.path.join(ROOT, "tracking/csv/batch_tasks.csv"), bt)

pt = read_csv(os.path.join(ROOT, "tracking/csv/project_tasks.csv"))
assert_cols(pt, 15, "project_tasks")
pt.append([TASK, "P06", "P06-B1 chat_handler 控制器语义分析（MOD-013, 6 函数）",
           "P06 函数批次语义分析首批次：请求路径自顶向下锚点。产出 6 份函数报告（asm/伪代码/analysis.md/evidence）+ 请求/响应 schema（E1 运行时类型元数据）+ Context 接口方法名（itab 元数据）",
           "P05-R16", "P0_CRITICAL", "COMPLETED", "AI", BATCH,
           "DB v1.2;business_call_graph.json;function_master.csv",
           "analysis/function_reports/FUNC-0xea3880..FUNC-0xea4800;function_progress.csv;module_tasks.csv;batch_tasks.csv;artifact_registry.csv;evidence_registry.csv",
           "6/6 F06_SEMANTIC_ANALYZED 且证据登记完整；批次验收标准=三方一致无未解释指令块",
           NOW, NOW,
           "发现并登记：Context 接口 73 方法名解码（ShouldBindJSON/AbortWithStatusJSON/JSON/Mid）；CompletionsParam 31 字段 schema；错误码→HTTP 映射全表；未决项：MOD-012 codeText、MOD-010/MOD-040 evaluate/eval 注册 URL、go-lego QpsCountLogArg 字段名"])
write_csv(os.path.join(ROOT, "tracking/csv/project_tasks.csv"), pt)

ar = read_csv(os.path.join(ROOT, "tracking/csv/artifact_registry.csv"))
assert_cols(ar, 16, "artifact_registry")
ar.extend(ART_ROWS)
write_csv(os.path.join(ROOT, "tracking/csv/artifact_registry.csv"), ar)

er = read_csv(os.path.join(ROOT, "tracking/csv/evidence_registry.csv"))
assert_cols(er, 13, "evidence_registry")
er.extend(EVIDENCE)
write_csv(os.path.join(ROOT, "tracking/csv/evidence_registry.csv"), er)

print("OK: json+CSV written; artifacts:", len(ART_ROWS), "evidence:", len(EVIDENCE))
for fid, ids in FUNC_ART.items():
    print(fid, ids)
