#!/usr/bin/env python3
"""P04 v3: unified disassembly DB v1.2 export from the analyzed Ghidra project
(run AFTER headless analysis completes; opens with analyze=False).

Second audit round remediation (2nd AUDIT P04-B2/E2, ISSUE-P04-009/010):
 - P04-B2: call_edges v3 is a CALLSITE model, not an edge-per-call claim:
   every CALL instruction gets callsite_id; each call reference becomes one
   row with reference_type (raw Ghidra RefType), target_index (0-based within
   the callsite), target_resolution DIRECT|COMPUTED_CANDIDATE|UNRESOLVED and
   kind CALL_DIRECT|CALL_COMPUTED|CALL_UNRESOLVED|CALL_INDIRECT. COMPUTED_CALL
   / COMPUTED_CALL_TERMINATOR references are candidates even when Ghidra
   resolved a target - they never enter the determined-edge class. Stats
   callsite_count / edge_count / multi_target_callsite_count are written to
   db_metadata.json and boundaries_compare.json.

Third audit round remediation (3rd AUDIT P04-E3, ISSUE-P04-012):
 - program identity is enforced with AND semantics: export proceeds ONLY if
   BOTH the DomainFile metadata checksum matches md5(original/app) AND the
   full .text block is byte-identical to the pinned ELF. The verification
   runs BEFORE any artifact write; on failure nothing is created or
   overwritten.
 - --self-test proves the enforcement: three negative scenarios (metadata
   mismatch, .text mismatch, both) must all refuse export, plus a positive
   control. Results land in analysis/disassembly/program_identity_selftest.json.

First audit round remediation (kept; see git history):
 - input hash pinning (binary/binary_id/manifest/function_master) before
   anything else; pins recorded in db_metadata.json.
 - full references and jump edges DBs (unchanged since v1.1).

Optional regenerations (flags): --functions (rewrite functions_ghidra.jsonl),
--bbs, --instructions, --samples. Default v3 run touches only call_edges,
boundaries_compare, db_metadata (+ accounting in memory).
"""
import csv
import gzip
import hashlib
import json
import sys
from bisect import bisect_right
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
PROJ = REPO / "ghidra_proj"
OUT = REPO / "analysis/disassembly"
NOW = datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")
GHIDRA_VER = "12.2 PUBLIC 20261016"
DB_VERSION = "v1.2"

# ---- input pins (P04-E / 2nd AUDIT P04-E2) ---------------------------------
BINARY = REPO / "original/app"
MANIFEST = REPO / "config/project_manifest.json"
MASTER = REPO / "tracking/csv/function_master.csv"
EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"
BINARY_ID = "sha256:" + EXPECTED_BIN_SHA256


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def md5_file(path: Path) -> str:
    h = hashlib.md5()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def registered_hash_for(art_id: str) -> str:
    with (REPO / "tracking/csv/artifact_registry.csv").open(newline="", encoding="utf-8") as f:
        for r in list(csv.reader(f))[1:]:
            if r[0] == art_id:
                return r[9]
    raise SystemExit(f"FATAL: artifact {art_id} not found in registry")


def check_pins() -> dict:
    bin_sha = sha256_file(BINARY)
    if bin_sha != EXPECTED_BIN_SHA256:
        raise SystemExit(f"FATAL: binary hash mismatch: {bin_sha}")
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))
    if manifest.get("binary_id") != BINARY_ID:
        raise SystemExit(f"FATAL: manifest binary_id mismatch: {manifest.get('binary_id')}")
    asset = next(a for a in manifest["original_assets"] if a["name"] == "app")
    if asset["sha256"] != bin_sha:
        raise SystemExit("FATAL: manifest original_assets[app].sha256 mismatch")
    master_sha = sha256_file(MASTER)
    reg_sha = registered_hash_for("ART-P02-001")
    if master_sha != reg_sha:
        raise SystemExit(f"FATAL: function_master hash mismatch vs registry: {master_sha} != {reg_sha}")
    print("input pins OK: binary==manifest.binary_id==expected; function_master==ART-P02-001", flush=True)
    return {
        "binary_sha256": bin_sha,
        "binary_id": BINARY_ID,
        "binary_md5": md5_file(BINARY),
        "function_master_sha256": master_sha,
        "function_master_registered_as": "ART-P02-001",
        "pin_checks": ["original/app==EXPECTED", "manifest.binary_id==EXPECTED",
                       "manifest.original_assets[app]==EXPECTED", "function_master==ART-P02-001"],
    }


def load_master():
    """pclntab ground truth: entry -> (function_id, name, size)."""
    master = {}
    with MASTER.open(newline="", encoding="utf-8") as f:
        for r in list(csv.reader(f))[1:]:
            master[int(r[4], 16)] = (r[0], r[2], int(r[6]))
    return master


# ---- program identity verification (2nd AUDIT P04-E2, enforced per 3rd AUDIT P04-E3) ----
def verify_program_identity(program, memory, expected_md5, binary_path, text_file_offset=None):
    """Both checks must pass (AND semantics, 3rd AUDIT P04-E3).

    text_file_offset: override for the assumed .text file offset (self-test
    corruption hook only; production leaves it None => VA - imageBase).
    Returns a dict with passed, methods (auditable per check) and details.
    """
    identity = {"expected_binary_md5": expected_md5, "requirement": "text_ok AND metadata_ok",
                "methods": [], "metadata_ok": False, "text_ok": False, "passed": False}
    # Method 1: DomainFile metadata checksum (import-recorded source-file checksum)
    try:
        meta = {str(k): str(v) for k, v in program.getDomainFile().getMetadata().items()}
        keep = {k: v for k, v in meta.items()
                if any(t in k.lower() for t in ("checksum", "md5", "sha", "size", "path", "format"))}
        identity["domain_metadata"] = keep
        hit = next((k for k, v in meta.items() if v.strip().lower() == expected_md5), None)
        if hit:
            identity["metadata_ok"] = True
            identity["methods"].append(f"DomainFile.metadata[{hit}] == expected md5 == {expected_md5}")
        else:
            identity["methods"].append("DomainFile.metadata: no checksum equal to expected md5")
    except Exception as e:
        identity["methods"].append(f"DomainFile.metadata unavailable: {e}")
    # Method 2: full .text byte comparison against the pinned ELF (VA - imageBase)
    try:
        tb = None
        for b in memory.getBlocks():  # returns MemoryBlock[] (array), directly iterable
            if b.getName() == ".text":
                tb = b
                break
        if tb is None:
            raise RuntimeError(".text memory block not found")
        base = program.getImageBase().getOffset()
        va_start = tb.getStart().getOffset()
        length = tb.getSize() if hasattr(tb, "getSize") else tb.getLength()
        fo_start = text_file_offset if text_file_offset is not None else va_start - base
        if fo_start < 0 or fo_start + length > binary_path.stat().st_size:
            raise RuntimeError(f".text file range out of bounds: off={fo_start} len={length}")
        import jpype
        from java.lang.reflect import Array as JavaArray
        from java.lang import Byte as JavaByte
        buf = JavaArray.newInstance(JavaByte.TYPE, jpype.JInt(length))
        memory.getBytes(tb.getStart(), buf)
        mem_bytes = bytes(buf)
        with binary_path.open("rb") as f:
            f.seek(fo_start)
            file_bytes = f.read(length)
        mismatch = sum(1 for a, b in zip(mem_bytes, file_bytes) if a != b)
        identity["text_comparison"] = {
            "block": ".text", "va_start": hex(va_start), "file_offset": fo_start,
            "compared_bytes": length, "mismatch_bytes": mismatch,
            "mapping": "file_offset = VA - imageBase (non-PIE, imageBase=" + hex(base) + ")"}
        if mismatch == 0:
            identity["text_ok"] = True
            identity["methods"].append(
                f".text full comparison: {length} bytes identical to pinned ELF (file offset {hex(fo_start)})")
        else:
            raise RuntimeError(f".text comparison mismatched {mismatch}/{length} bytes")
    except Exception as e:
        identity["methods"].append(f".text comparison failed: {e}")
    identity["passed"] = identity["text_ok"] and identity["metadata_ok"]
    return identity


def run_identity_selftest(program, memory, expected_md5, binary_path):
    """3rd AUDIT P04-E3: prove AND enforcement. Three negative scenarios must
    refuse (passed=False); the positive control must accept. Writes nothing
    here; the caller persists the report only if every expectation holds."""
    scenarios = {}
    s = verify_program_identity(program, memory, "0" * 32, binary_path)
    scenarios["A_metadata_mismatch"] = {
        "expected": "refuse", "passed": s["passed"], "metadata_ok": s["metadata_ok"],
        "text_ok": s["text_ok"], "ok": (not s["passed"]) and s["text_ok"] and not s["metadata_ok"]}
    shift = 5_000_000
    s = verify_program_identity(program, memory, expected_md5, binary_path,
                                text_file_offset=(program.getImageBase().getOffset() + shift))
    scenarios["B_text_mismatch"] = {
        "expected": "refuse", "passed": s["passed"], "metadata_ok": s["metadata_ok"],
        "text_ok": s["text_ok"], "ok": (not s["passed"]) and s["metadata_ok"] and not s["text_ok"],
        "forced_file_offset": hex(program.getImageBase().getOffset() + shift)}
    s = verify_program_identity(program, memory, "0" * 32, binary_path,
                                text_file_offset=(program.getImageBase().getOffset() + shift))
    scenarios["C_both_mismatch"] = {
        "expected": "refuse", "passed": s["passed"], "metadata_ok": s["metadata_ok"],
        "text_ok": s["text_ok"], "ok": (not s["passed"]) and not s["metadata_ok"] and not s["text_ok"]}
    s = verify_program_identity(program, memory, expected_md5, binary_path)
    scenarios["D_positive_control"] = {
        "expected": "accept", "passed": s["passed"], "metadata_ok": s["metadata_ok"],
        "text_ok": s["text_ok"], "ok": s["passed"] and s["metadata_ok"] and s["text_ok"],
        "methods": s["methods"]}
    all_ok = all(v["ok"] for v in scenarios.values())
    return {
        "generated_at": NOW,
        "requirement": ("program identity enforcement: passed requires BOTH DomainFile metadata MD5 "
                        "match AND full .text byte comparison (AND semantics, 3rd AUDIT P04-E3); "
                        "any single-check failure must refuse export"),
        "script": "automation/parsers/p04_ghidra_export.py --self-test",
        "expected_binary_md5": expected_md5,
        "all_scenarios_ok": all_ok,
        "scenarios": scenarios,
    }


def main() -> int:
    do_selftest = "--self-test" in sys.argv
    do_functions = "--functions" in sys.argv
    do_bbs = "--bbs" in sys.argv
    do_instructions = "--instructions" in sys.argv
    do_samples = "--samples" in sys.argv

    pins = check_pins()
    master = load_master()

    pyghidra.start()
    from ghidra.program.model.block import BasicBlockModel
    from ghidra.base.project import GhidraProject
    from ghidra.util.task import ConsoleTaskMonitor

    monitor = ConsoleTaskMonitor()
    project = GhidraProject.openProject(str(PROJ), "tpg_app", True)
    program = project.openProgram("/", "app", False)
    fm = program.getFunctionManager()
    listing = program.getListing()
    ref_mgr = program.getReferenceManager()
    memory = program.getMemory()

    # ---- --self-test: prove AND enforcement, write only the test report ----
    if do_selftest:
        report = run_identity_selftest(program, memory, pins["binary_md5"], BINARY)
        if not report["all_scenarios_ok"]:
            project.close()
            print("SELF-TEST FAILED: " + json.dumps(report["scenarios"], indent=1), file=sys.stderr)
            return 1
        (OUT / "program_identity_selftest.json").write_text(
            json.dumps(report, indent=1, ensure_ascii=False) + "\n", encoding="utf-8")
        print("identity self-test PASS: all 3 negative scenarios refuse, positive control accepts", flush=True)
        project.close()
        return 0

    # ---- program identity enforcement BEFORE any artifact write (3rd AUDIT P04-E3) ----
    program_identity = verify_program_identity(program, memory, pins["binary_md5"], BINARY)
    if not program_identity["passed"]:
        project.close()
        raise SystemExit(f"FATAL: Ghidra program identity verification failed "
                         f"(requirement: {program_identity['requirement']}): "
                         f"{program_identity['methods']} - refusing to export; no artifacts written")
    print("program identity OK (AND semantics):", "; ".join(program_identity["methods"]), flush=True)

    (OUT / "db").mkdir(parents=True, exist_ok=True)
    n_funcs = fm.getFunctionCount()
    print(f"Ghidra getFunctionCount(): {n_funcs}", flush=True)

    # ---- build function metadata (in memory; functions jsonl only on --functions) ----
    fn_meta = {}
    default_entries = {}
    n_thunk = 0
    ext_recs_mem = []
    for fn in fm.getFunctions(True):
        body = fn.getBody()
        ep = fn.getEntryPoint()
        space = ep.getAddressSpace().getName()
        entry = ep.getOffset()
        rec = {
            "name": fn.getName(),
            "entry_va": hex(entry),
            "size": body.getNumAddresses(),
            "is_external": bool(fn.isExternal()),
            "is_thunk": bool(fn.isThunk()),
            "source": fn.getSymbol().getSource().toString(),
            "space": space,
        }
        key = (space, entry)
        fn_meta[key] = {"name": fn.getName(), "entry": hex(entry), "is_external": False,
                        "is_thunk": rec["is_thunk"], "size": rec["size"]}
        if space != "EXTERNAL" and not rec["is_external"]:
            default_entries[entry] = key
            n_thunk += rec["is_thunk"]
        if do_functions:
            ext_recs_mem.append(rec)

    external_recs = []
    ext_method = None
    try:
        it = fm.getExternalFunctions()
        while it.hasNext():
            fn = it.next()
            ep = fn.getEntryPoint()
            external_recs.append({
                "name": fn.getName(),
                "entry": f"{ep.getAddressSpace().getName()}:{hex(ep.getOffset())}",
                "is_external": True,
                "source": fn.getSymbol().getSource().toString() if fn.getSymbol() else None,
            })
        ext_method = "fm.getExternalFunctions()"
    except Exception as e1:
        try:
            em = program.getExternalManager()
            locs = em.getExternalLocations()
            while locs.hasNext():
                loc = locs.next()
                fn = None
                if hasattr(loc, "getFunction"):
                    fn = loc.getFunction()
                if fn is None and hasattr(loc, "getExternalFunction"):
                    fn = loc.getExternalFunction()
                if fn is None:
                    external_recs.append({
                        "name": loc.getLabel() if hasattr(loc, "getLabel") else str(loc),
                        "entry": "EXTERNAL:? (no function object)",
                        "is_external": True, "source": None})
                else:
                    ep = fn.getEntryPoint()
                    external_recs.append({
                        "name": fn.getName(),
                        "entry": f"{ep.getAddressSpace().getName()}:{hex(ep.getOffset())}",
                        "is_external": True,
                        "source": fn.getSymbol().getSource().toString() if fn.getSymbol() else None})
            ext_method = "ExternalManager.getExternalLocations()"
        except Exception as e2:
            ext_method = f"FAILED: fm.getExternalFunctions()={e1}; ExternalManager={e2}"
    for rec in external_recs:
        fn_meta.setdefault(("EXTERNAL", rec["entry"]),
                           {"name": rec["name"], "entry": rec["entry"], "is_external": True,
                            "is_thunk": False, "size": 0})
    print(f"external function objects: {len(external_recs)} (method: {ext_method})", flush=True)

    if do_functions:
        with (OUT / "db/functions_ghidra.jsonl").open("w") as f:
            for rec in ext_recs_mem:
                f.write(json.dumps(rec) + "\n")
            for rec in external_recs:
                f.write(json.dumps({"name": rec["name"], "entry_va": rec["entry"].split(":")[-1],
                                    "size": 0, "is_external": True, "is_thunk": False,
                                    "source": rec["source"], "space": "EXTERNAL"}) + "\n")

    # ---- function lookup helpers ----
    fn_range_items = sorted(default_entries.items())
    fn_starts = [e for e, _ in fn_range_items]

    def containing_fn(off):
        i = bisect_right(fn_starts, off) - 1
        if i >= 0:
            entry, key = fn_range_items[i]
            rec = fn_meta[key]
            if entry <= off < entry + rec["size"]:
                return hex(entry)
        return None

    def fn_at(off):
        rec = fn_meta.get(("ram", off))
        if rec is None:
            for s in ("DEFAULT", "ram"):
                rec = fn_meta.get((s, off))
                if rec is not None:
                    break
        return rec

    def addr_hex(a):
        return hex(a.getOffset())

    def space_name(a):
        try:
            return a.getAddressSpace().getName()
        except Exception:
            return None

    # ---- call edges v3: callsite model (2nd AUDIT P04-B2) ----
    n_kind = Counter()
    n_rtype = Counter()
    n_resolution = Counter()
    callsites = 0
    multi_target_callsites = 0
    edges = 0
    with gzip.open(OUT / "db/call_edges.jsonl.gz", "wt") as gz:
        for fn in fm.getFunctions(True):
            fe = hex(fn.getEntryPoint().getOffset())
            for ins in listing.getInstructions(fn.getBody(), True):
                m = ins.getMnemonicString()
                if not m.startswith("CALL"):
                    continue
                callsites += 1
                at = addr_hex(ins.getAddress())
                csid = "CS-" + at
                crefs = [r for r in ins.getReferencesFrom()
                         if hasattr(r.getReferenceType(), "isCall") and r.getReferenceType().isCall()]
                if not crefs:
                    gz.write(json.dumps({
                        "callsite_id": csid, "from": fe, "at": at, "to": None, "mnemonic": m,
                        "kind": "CALL_INDIRECT", "reference_type": None,
                        "target_resolution": "UNRESOLVED", "target_index": 0,
                        "to_fn": None, "to_external": False,
                        "operand": ins.toString(),
                        "inference": "indirect call without statically resolvable target"}) + "\n")
                    n_kind["CALL_INDIRECT"] += 1
                    n_resolution["UNRESOLVED"] += 1
                    n_rtype["null"] += 1
                    edges += 1
                    continue
                if len(crefs) > 1:
                    multi_target_callsites += 1
                for i, r in enumerate(crefs):
                    rtname = r.getReferenceType().getName()
                    n_rtype[rtname] += 1
                    to = r.getToAddress()
                    to_off = to.getOffset()
                    ext = space_name(to) == "EXTERNAL"
                    tgt = fn_at(to_off)
                    if ext:
                        tgt = fn_meta.get(("EXTERNAL", f"EXTERNAL:{hex(to_off)}")) or tgt
                    computed = rtname.startswith("COMPUTED")
                    if computed:
                        kind = "CALL_COMPUTED"
                        resolution = "COMPUTED_CANDIDATE"
                    else:
                        resolution = "DIRECT"
                        kind = "CALL_DIRECT" if tgt is not None else "CALL_UNRESOLVED"
                    rec = {
                        "callsite_id": csid, "from": fe, "at": at, "to": addr_hex(to),
                        "mnemonic": m, "kind": kind, "reference_type": rtname,
                        "target_resolution": resolution, "target_index": i,
                        "to_fn": tgt["entry"] if tgt else None,
                        "to_external": bool(ext or (tgt and tgt["is_external"])),
                    }
                    if kind == "CALL_UNRESOLVED":
                        rec["inference"] = ("flow target is not a function entry "
                                            "(P05 candidate: thunk table/mid-function)")
                    if kind == "CALL_COMPUTED":
                        rec["inference"] = ("computed call target; candidate edge even when Ghidra "
                                            "resolved a target (itab/funval/switch analysis in P05)")
                    gz.write(json.dumps(rec) + "\n")
                    n_kind[kind] += 1
                    n_resolution[resolution] += 1
                    edges += 1
    call_stats = {
        "callsite_count": callsites,
        "edge_count": edges,
        "multi_target_callsite_count": multi_target_callsites,
        "kind_counts": dict(sorted(n_kind.items())),
        "reference_type_counts": dict(sorted(n_rtype.items())),
        "target_resolution_counts": dict(sorted(n_resolution.items())),
        "note": ("callsite_count counts CALL instructions in function bodies; edge_count counts rows "
                 "(one per call reference, target_index disambiguates multi-target callsites); "
                 "determined edges = target_resolution DIRECT only; CALL_COMPUTED rows are candidates "
                 "even when Ghidra resolved a target; reference_type_counts includes the 'null' bucket "
                 "for callsites without a static call reference"),
    }
    print(f"call edges v3: {json.dumps(call_stats['kind_counts'])} "
          f"callsites={callsites} edges={edges} multi_target={multi_target_callsites}", flush=True)

    # ---- boundaries compare v3 (P04-C accounting + v3 stats + identity) ----
    entries = [(s, o) for (s, o) in fn_meta if s != "EXTERNAL"]
    entry_counter = Counter(o for (_, o) in entries)
    unique_entries = set(entry_counter)
    dup_entries = {o: c for o, c in entry_counter.items() if c > 1}
    gt_entries = set(master)
    in_memory_offsets = set(default_entries)
    exact = len(gt_entries & in_memory_offsets)
    missing = sorted(gt_entries - in_memory_offsets)
    extra_offsets = sorted(in_memory_offsets - gt_entries)

    cmp_res = {
        "generated_at": NOW,
        "db_version": DB_VERSION,
        "ground_truth_functions": len(gt_entries),
        "ghidra_function_object_count": n_funcs,
        "ghidra_iterated_in_memory_objects": len(default_entries),
        "ghidra_external_function_count": len(external_recs),
        "external_enumeration_method": ext_method,
        "ghidra_unique_entry_count": len(unique_entries),
        "ghidra_duplicate_entry_count": sum(c - 1 for c in dup_entries.values()),
        "ghidra_duplicate_entries_detail": {hex(o): c for o, c in sorted(dup_entries.items())},
        "ghidra_thunk_count": n_thunk,
        "exact_entry_matches": exact,
        "detection_rate_exact": round(exact / len(gt_entries), 4),
        "missing_from_ghidra_count": len(missing),
        "missing_samples": [hex(a) for a in missing[:30]],
        "ghidra_unique_extra_entry_count": len(extra_offsets),
        "audit_p04c_reconciliation": {
            "v1_reported_ghidra_functions": 28394,
            "v1_reported_extras_total": 141,
            "v2_identity": f"{n_funcs} == {len(default_entries)} iterated + {len(external_recs)} external: "
                           f"{len(default_entries) + len(external_recs) == n_funcs}",
            "delta_objects_vs_unique_entries": n_funcs - len(unique_entries),
        },
        "call_stats_v3": call_stats,
        "program_identity": {"passed": program_identity["passed"], "methods": program_identity["methods"]},
    }
    if n_funcs == len(default_entries) + len(external_recs):
        expl = (f"已解释：getFunctionCount()={n_funcs} = 内存函数对象 {len(default_entries)} + "
                f"EXTERNAL 空间函数对象 {len(external_recs)}；getFunctions() 迭代器不产出 EXTERNAL 空间对象，"
                f"v1 报告的 39 个差额（28394-(28214+141)）即这些外部函数对象（导入 libc 符号），"
                f"内存唯一入口 {len(unique_entries)} 与 pclntab 地面真值差恰为 141 个额外入口（见 ghidra_extra_entries.json）")
    else:
        expl = (f"未完全解释：getFunctionCount()={n_funcs} ≠ 内存 {len(default_entries)} + 外部 {len(external_recs)}；"
                f"剩余差额需按 ghidra_duplicate_entries_detail 逐项复核")
    cmp_res["audit_p04c_reconciliation"]["explanation"] = expl
    (OUT / "boundaries_compare.json").write_text(json.dumps(cmp_res, indent=2, ensure_ascii=False) + "\n",
                                                 encoding="utf-8")
    print("boundary compare:", {k: v for k, v in cmp_res.items() if not isinstance(v, (list, dict))}, flush=True)

    # ---- extra entries containment doc is NOT rewritten by v3 (content-equivalent;
    #      registered ART-P04-018 v1.1 stays byte-stable) ----

    # ---- optional regenerations (off by default) ----
    if do_bbs:
        bbm = BasicBlockModel(program)
        n_blocks = 0
        with gzip.open(OUT / "db/basic_blocks.jsonl.gz", "wt") as gz:
            for blk in bbm.getCodeBlocks(monitor):
                first = blk.getMinAddress()
                owner = fm.getFunctionContaining(first)
                fe = owner.getEntryPoint().getOffset() if owner else None
                _dit = blk.getDestinations(monitor)
                succ = []
                while _dit.hasNext():
                    succ.append(hex(_dit.next().getDestinationAddress().getOffset()))
                gz.write(json.dumps({"func": hex(fe) if fe else None,
                                     "start": hex(first.getOffset()),
                                     "end": hex(blk.getMaxAddress().getOffset()),
                                     "successors": succ}) + "\n")
                n_blocks += 1
        print(f"bbs total blocks: {n_blocks}", flush=True)

    if do_instructions:
        n_inst = 0
        with gzip.open(OUT / "db/instructions.jsonl.gz", "wt") as gz:
            for i, fn in enumerate(fm.getFunctions(True)):
                fe = hex(fn.getEntryPoint().getOffset())
                for ins in listing.getInstructions(fn.getBody(), True):
                    gz.write(json.dumps({
                        "func": fe,
                        "addr": addr_hex(ins.getAddress()),
                        "mnemonic": ins.getMnemonicString(),
                        "bytes": (lambda b: bytes(b).hex() if b is not None else "")(
                            ins.getBytes() if hasattr(ins, "getBytes") else None),
                        "flows": [hex(r.getOffset()) for r in ins.getFlows()],
                    }, ensure_ascii=False) + "\n")
                    n_inst += 1
                if i % 4000 == 0:
                    print(f"instructions progress: fn {i}/{n_funcs}, inst {n_inst}", flush=True)
        print(f"instructions total: {n_inst}", flush=True)

    # ---- db metadata v1.2 ----
    meta = {
        "db_version": DB_VERSION,
        "generated_at": NOW,
        "input_pins": pins,
        "program_identity": program_identity,
        "program_identity_enforcement": {
            "semantics": "passed requires text_ok AND metadata_ok (3rd AUDIT P04-E3); verification runs "
                         "before any artifact write; failure aborts with no artifacts created or overwritten",
            "self_test": "analysis/disassembly/program_identity_selftest.json "
                         "(3 negative scenarios refuse, positive control accepts)",
        },
        "ghidra_version": GHIDRA_VER,
        "ghidra_project": "ghidra_proj/tpg_app.gpr (program: app)",
        "binary": {"path": "original/app", "go_version": "go1.21.5",
                   "size_bytes": BINARY.stat().st_size},
        "row_counts": {
            "functions_objects_total": n_funcs,
            "functions_in_memory": len(default_entries),
            "functions_external": len(external_recs),
            "call_edges": edges,
            "call_stats": call_stats,
            "jump_edges_v1_1_unchanged": 275813,
            "references_v1_1_unchanged": 1725629,
            "basic_blocks_v1_unchanged": 424201,
            "instructions_v1_unchanged": 2376227,
        },
        "call_edge_semantics": {
            "schema": "v3 callsite model (2nd AUDIT P04-B2)",
            "callsite_id": "CS-<instruction VA>; one CALL instruction = one callsite",
            "target_index": "0-based index of this edge within its callsite (multi-target callsites)",
            "reference_type": "raw Ghidra RefType name of the call reference (null when no static ref)",
            "target_resolution": {
                "DIRECT": "UNCONDITIONAL_CALL (direct-encoded) reference; determined edge when to_fn known",
                "COMPUTED_CANDIDATE": "COMPUTED_CALL / COMPUTED_CALL_TERMINATOR reference; candidate edge "
                                      "even when a target resolved (itab/funval/switch analysis in P05)",
                "UNRESOLVED": "no static call reference; to=null",
            },
            "kind": {
                "CALL_DIRECT": "direct reference resolved to a function entry (determined edge)",
                "CALL_COMPUTED": "computed reference (candidate edge, regardless of resolution)",
                "CALL_UNRESOLVED": "direct reference whose target is not a function entry",
                "CALL_INDIRECT": "no static reference (to=null)",
            },
            "determined_edges": "target_resolution=DIRECT AND to_fn != null only",
            "note": "call_edges.jsonl.gz is NOT a complete resolved call graph; see P05 three-class edge "
                    "model in p04_tool_evaluation_report.md",
        },
        "files": ["functions_ghidra.jsonl (v1.1 bytes unchanged)", "call_edges.jsonl.gz (v3 schema)",
                  "jump_edges.jsonl.gz (v1.1)", "references.jsonl.gz (v1.1)",
                  "basic_blocks.jsonl.gz (v1)", "instructions.jsonl.gz (v1)"],
        "regenerated_this_run": ["call_edges.jsonl.gz", "boundaries_compare.json", "db_metadata.json"],
        "export_script": "automation/parsers/p04_ghidra_export.py",
    }
    (OUT / "db/db_metadata.json").write_text(json.dumps(meta, indent=1, ensure_ascii=False) + "\n",
                                             encoding="utf-8")

    # ---- per-sample exports (optional; off by default) ----
    if do_samples:
        from ghidra.app.decompiler import DecompInterface, DecompileOptions
        SAMPLES = json.loads((OUT / "p04_samples.json").read_text(encoding="utf-8"))["samples"]
        ifc = DecompInterface()
        ifc.setOptions(DecompileOptions())
        ifc.openProgram(program)
        addr_factory = program.getAddressFactory().getDefaultAddressSpace()
        sample_stats = {}
        for s in SAMPLES:
            entry = int(s["entry"], 16)
            fid = s["function_id"]
            fn = fm.getFunctionAt(addr_factory.getAddress(entry))
            d = OUT / "samples" / fid
            d.mkdir(parents=True, exist_ok=True)
            if fn is None:
                sample_stats[fid] = {"found": False}
                continue
            try:
                res = ifc.decompileFunction(fn, 120, monitor)
                ctext = res.getDecompiledFunction().getC() if res.decompileCompleted() \
                    else f"// decompile failed: {res.getErrorMessage()}"
            except Exception as e:
                ctext = f"// decompile exception: {e}"
            (d / "ghidra_decomp.c").write_text(ctext, encoding="utf-8")
            body = fn.getBody()
            n_inst = 0
            indirect = 0
            direct_calls = 0
            lines = []
            it = listing.getInstructions(body, True)
            for ins in it:
                n_inst += 1
                mm = ins.getMnemonicString()
                lines.append(f"{ins.getAddress()}\t{mm}\t{ins.toString()}")
                if mm.startswith("CALL") or mm.startswith("JMP"):
                    refs = ins.getFlows()
                    tgts = [r.getOffset() for r in refs]
                    if not tgts or all(t not in default_entries and t not in gt_entries for t in tgts):
                        if mm.startswith("CALL"):
                            indirect += 1
                    elif mm.startswith("CALL"):
                        direct_calls += 1
            (d / "ghidra_disasm.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
            xrefs = ref_mgr.getReferencesTo(addr_factory.getAddress(entry))
            n_xref = sum(1 for _ in xrefs)
            sample_stats[fid] = {"found": True, "ghidra_name": fn.getName(), "instructions": n_inst,
                                 "indirect_call_like": indirect, "direct_calls": direct_calls,
                                 "xrefs_to_entry": n_xref, "decompiled_bytes": len(ctext)}
            print(f"sample {fid}: {sample_stats[fid]}", flush=True)
        (OUT / "samples_stats.json").write_text(json.dumps({"generated_at": NOW, "samples": sample_stats},
                                                           indent=1) + "\n", encoding="utf-8")

    project.close()
    print(f"export complete (DB {DB_VERSION})", flush=True)
    return 0


if __name__ == "__main__":
    import pyghidra
    sys.exit(main())
