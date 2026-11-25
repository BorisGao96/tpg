#!/usr/bin/env python3
"""P05-002: build tracking/csv/module_master.csv from P05 call-graph evidence.

One row per PROJECT_BUSINESS package_path in the (pinned) function_master —
the canonical packaging view validated in P03 — plus one VENDOR_PKG row for
the vendored go-lego framework (DEP-082). Note: app_packages_inventory.json
(ART-P03-004) lists 40 packages because it groups by DWARF source file, which
splits the 10 main.go functions into 'app' (5, file view) and 'main' (5);
function_master package_path merges them as 'main'. This divergence is
recorded in the module_master row for 'main' and in the P05 report.

Per-module evidence columns come from the P05 determined call graph:
 - cross-package determined caller/callee package lists (coupling)
 - entry_function_ids: functions of this package called from other business
   packages (determined), plus known framework entry points.

Layer assignment is a documented static mapping (bootstrap/router/controller/
service/repository/infra) derived from the package_call_matrix coupling.

Aborts before any write on pin mismatch. Overwrites only module_master.csv
and module_tasks.csv (both P05-owned).
"""
import csv
import hashlib
import json
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BINARY = ROOT / "original/app"
MANIFEST = ROOT / "config/project_manifest.json"
DB = ROOT / "analysis/disassembly/db"
MASTER = ROOT / "tracking/csv/function_master.csv"
GRAPH = ROOT / "analysis/modules/business_call_graph.json"
OUT_MASTER = ROOT / "tracking/csv/module_master.csv"
OUT_TASKS = ROOT / "tracking/csv/module_tasks.csv"

EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

LAYER = {
    "main": "L0_BOOTSTRAP",
    "app/configs": "L0_BOOTSTRAP",
    "app/docs": "L0_BOOTSTRAP",
    "app/internal/router": "L1_ROUTER",
    "app/internal/router/middleware": "L1_ROUTER",
    "app/internal/pkg/httplib_filter": "L1_ROUTER",
    "app/internal/web/controller/chat_handler": "L2_CONTROLLER",
    "app/internal/web/code": "L3_SERVICE",
    "app/pkg/r3labs/sse": "L5_INFRA_PKG",
}
GOLEGO_DEP = "DEP-082"

MASTER_HEADER = ["module_id", "module_name", "module_kind", "layer", "module_description",
                 "function_count", "source_files_count", "entry_function_ids",
                 "determined_caller_packages", "determined_callee_packages",
                 "priority", "status", "predecessor_module_ids", "artifact_paths",
                 "acceptance_criteria", "notes"]

TASKS_HEADER = ["module_id", "module_name", "module_description", "entry_function_ids",
                "related_function_count", "analyzed_function_count",
                "reconstructed_function_count", "integrated_function_count", "priority",
                "status", "predecessor_module_ids", "artifact_paths", "acceptance_criteria",
                "notes"]


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def check_pins():
    if sha256_file(BINARY) != EXPECTED_BIN_SHA256:
        raise SystemExit("FATAL: binary pin mismatch")
    if json.loads(MANIFEST.read_text())["binary_id"] != "sha256:" + EXPECTED_BIN_SHA256:
        raise SystemExit("FATAL: manifest pin mismatch")
    meta = json.loads((DB / "db_metadata.json").read_text())
    if meta["db_version"] != "v1.2":
        raise SystemExit("FATAL: not the frozen DB v1.2 baseline")
    if sha256_file(MASTER) != meta["input_pins"]["function_master_sha256"]:
        raise SystemExit("FATAL: function_master pin mismatch")
    print("input pins OK")


def infer_layer(pkg: str) -> str:
    if pkg in LAYER:
        return LAYER[pkg]
    if "/api_repo/" in pkg:
        return "L4_REPOSITORY"
    if "/service/" in pkg:
        return "L3_SERVICE"
    if "/pkg/" in pkg:
        return "L5_INFRA_PKG"
    raise SystemExit(f"FATAL: no layer rule for {pkg}")


def main():
    check_pins()
    rows = list(csv.DictReader(open(MASTER, newline="", encoding="utf-8")))
    biz = [r for r in rows if r["code_category"] == "PROJECT_BUSINESS"]
    by_pkg = defaultdict(list)
    for r in biz:
        by_pkg[r["package_path"]].append(r)

    g = json.load(open(GRAPH))
    callers = defaultdict(set)   # pkg -> set(other biz pkgs calling in, determined)
    callees = defaultdict(set)   # pkg -> set(other biz pkgs called, determined)
    entry_ids = defaultdict(set) # pkg -> functions called from other biz pkgs
    for e in g["edges"]:
        if e["from_pkg"] != e["to_pkg"]:
            callees[e["from_pkg"]].add(e["to_pkg"])
            callers[e["to_pkg"]].add(e["from_pkg"])
            entry_ids[e["to_pkg"]].add(e["to"])

    # known framework entry points (from route_registration_evidence.json work)
    extra_entries = {
        "main": ["FUNC-0xea9700"],  # main.main
        "app/internal/router": ["FUNC-0xea4e00", "FUNC-0xea55c0"],  # NewHTTPServer, setWebRouter
        "app/internal/web/controller/chat_handler": ["FUNC-0xea5806-ctor"],  # placeholder fixed below
    }
    # resolve chat_handler.Completions constructor id from master
    compl = [r["function_id"] for r in by_pkg.get("app/internal/web/controller/chat_handler", [])
             if r["function_name"].endswith("(*handler).Completions")]
    if compl:
        extra_entries["app/internal/web/controller/chat_handler"] = compl

    pkgs = sorted(by_pkg)
    out = []
    for i, pkg in enumerate(pkgs, start=1):
        fns = by_pkg[pkg]
        srcs = sorted({r["source_file"] for r in fns if r["source_file"]
                       and not r["source_file"].startswith("<")})
        entries = sorted(entry_ids.get(pkg, set()) | set(extra_entries.get(pkg, [])))
        layer = infer_layer(pkg)
        desc = {
            "L0_BOOTSTRAP": "启动/配置装载",
            "L1_ROUTER": "路由注册/中间件链",
            "L2_CONTROLLER": "HTTP 控制器",
            "L3_SERVICE": "业务服务层",
            "L4_REPOSITORY": "上游 API 仓库层",
            "L5_INFRA_PKG": "基础设施支持包",
        }[layer]
        if pkg == "main":
            note = ("module_id anchors main.go bootstrap; master package_path 'main' merges "
                    "inventory views 'app'(5, source-file) + 'main'(5, no-file); 4 generic "
                    "sync/atomic.Pointer[net/http.response] instances attributed PROJECT_BUSINESS "
                    "(instantiated in main.go code)")
        elif pkg == "app/pkg/r3labs/sse":
            note = "vendored-fork-style SSE library under app/pkg (business-tree location, 40 fns)"
        else:
            note = ""
        out.append({
            "module_id": f"MOD-{i:03d}",
            "module_name": pkg,
            "module_kind": "MAIN_ENTRY" if pkg == "main" else "BUSINESS_PKG",
            "layer": layer,
            "module_description": desc,
            "function_count": len(fns),
            "source_files_count": len(srcs),
            "entry_function_ids": ";".join(entries),
            "determined_caller_packages": ";".join(sorted(callers.get(pkg, set()))),
            "determined_callee_packages": ";".join(sorted(callees.get(pkg, set()))),
            "priority": "P0_CRITICAL" if layer in ("L0_BOOTSTRAP", "L1_ROUTER", "L2_CONTROLLER")
                        or pkg == "app/internal/web/service/chat_service" else "P1_HIGH",
            "status": "READY",
            "predecessor_module_ids": "",
            "artifact_paths": "analysis/modules/call_graph_determined.jsonl.gz;analysis/modules/business_call_graph.json;analysis/modules/package_call_matrix.json;analysis/modules/route_registration_evidence.json",
            "acceptance_criteria": "P06 语义分析批次完成或明确阻塞原因；P07 可重建或受控占位",
            "notes": note,
        })

    # vendor go-lego row
    golego_fns = sum(1 for r in rows if r["package_path"].startswith("v.src.corp.qihoo.net/"))
    out.append({
        "module_id": f"MOD-{len(out)+1:03d}",
        "module_name": "v.src.corp.qihoo.net/soweb/go-lego",
        "module_kind": "VENDOR_PKG",
        "layer": "VENDOR_FRAMEWORK",
        "module_description": "vendor 内部框架（gin 封装/日志/trace/prometheus），版本 v1.12.38",
        "function_count": golego_fns,
        "source_files_count": "",
        "entry_function_ids": "go-lego gin-core.New;(*router).Group;(*router).POST;newContext(见 route_registration_evidence.json)",
        "determined_caller_packages": ";".join(sorted({p for p in callers | callees} & set(pkgs))),
        "determined_callee_packages": "",
        "priority": "P1_HIGH",
        "status": "READY",
        "predecessor_module_ids": "",
        "artifact_paths": "analysis/modules/route_registration_evidence.json",
        "acceptance_criteria": "按 AGENTS §5 仅版本/匹配级识别，不做业务级逐函数恢复",
        "notes": f"THIRD_PARTY {GOLEGO_DEP} vendor 模式；框架行为按接口 itab 证据使用，不计入业务恢复率分母",
    })

    with open(OUT_MASTER, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=MASTER_HEADER)
        w.writeheader()
        for r in out:
            w.writerow(r)

    with open(OUT_TASKS, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=TASKS_HEADER)
        w.writeheader()
        for r in out:
            w.writerow({
                "module_id": r["module_id"], "module_name": r["module_name"],
                "module_description": r["module_description"],
                "entry_function_ids": r["entry_function_ids"],
                "related_function_count": r["function_count"],
                "analyzed_function_count": 0, "reconstructed_function_count": 0,
                "integrated_function_count": 0, "priority": r["priority"],
                "status": "NOT_STARTED",
                "predecessor_module_ids": "",
                "artifact_paths": "", "acceptance_criteria": r["acceptance_criteria"],
                "notes": r["notes"],
            })

    print(f"module_master rows: {len(out)} ({len(pkgs)} business + 1 vendor)")
    print("business function coverage:", sum(1 for r in out if r['module_kind']=='BUSINESS_PKG' or r['module_kind']=='MAIN_ENTRY'),
          "modules /", sum(int(r['function_count']) for r in out if r['module_kind']!='VENDOR_PKG'), "functions")


if __name__ == "__main__":
    main()
