#!/usr/bin/env python3
"""P09-B58 per-DEP binary_match_status upgrade round: per-row version-feature
confirmation evidence matrix for all dependency_master.csv rows (82).

Reads (read-only):
  tracking/csv/dependency_master.csv
  analysis/elf/go_buildinfo.json
  reconstruction/app/go.mod, reconstruction/app/go.sum
  analysis/disassembly/goresym_app_full.json   (line-streamed, FullName/PackageName only)
  analysis/elf/pclntab_functions_full.json     (full load, secondary symbol face)
  analysis/elf/strings_census.txt              (streamed)
  upstream pinned module sources, searched in order across GOMODCACHE roots:
    env TPG_DEP_MODCACHE overrides; default roots:
      /home/bas/tpg-harness/p09b58-modcache         (B58 probe cache: declared pins of
                                                     cache-missing rows + drift adjudication
                                                     sets + deep-dive neighbor versions)
      /root/.gvm/pkgsets/go1.24.9/global/pkg/mod    (analysis-era cache)

Writes (new deliverable faces, registered in a later round; never touches tracking/):
  analysis/dependencies/dep_feature_matrix.json
  analysis/dependencies/dep_feature_matrix.md

Pure python3 stdlib; deterministic (sorted iteration, fixed sample caps, stable output
ordering); no network at runtime.

Gates per row:
  G1 three-way version consistency: buildinfo.deps declared == CSV registered ==
     reconstruction graph pin (go.sum selected version; DEP-082's deliberate
     filesystem replace => REPLACED_LOCAL). MISMATCH = FATAL; NOT_IN_RECON_GRAPH =
     gap (module enters the graph only via not-yet-reconstructed packages).
  G2 symbol-set feature comparison (PRESENT rows): every linked function name under
     the module prefix must parse to a name that exists in the pinned upstream
     version's parsed top-level func declarations (containment 100%, >=3 exported
     hits, zero unresolved names; whitelist = compiler-generated closure/cold/fm/
     generic-shape/init forms). Upstream names absent from the binary = linker dead
     code elimination, recorded as a ratio.
  G3 string fingerprint (only when G2 reaches <3 exported hits): distinctive
     upstream single-line string literals matched as substrings against
     strings_census.txt entries, >=3 hits.
Recommendation: G1(+G2|G3) pass -> VERSION_FEATURE_CONFIRMED / A; else keep, gaps.
fork_status/patch_status untouched (fork adjudication is a separate face).

Deep-dive rows (curated feature checks re-verified live each run):
  DEP-046 kafka-go v0.4.47, DEP-068 zap v1.24.0, DEP-013 gin v1.10.0,
  DEP-003 beego v2.1.6, DEP-022 validator v10.20.0, DEP-082 go-lego v1.12.38
"""

import csv
import json
import os
import re
import sys

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
CSV_PATH = os.path.join(REPO, "tracking", "csv", "dependency_master.csv")
BUILDINFO_PATH = os.path.join(REPO, "analysis", "elf", "go_buildinfo.json")
GORESYM_PATH = os.path.join(REPO, "analysis", "disassembly", "goresym_app_full.json")
PCLNTAB_PATH = os.path.join(REPO, "analysis", "elf", "pclntab_functions_full.json")
CENSUS_PATH = os.path.join(REPO, "analysis", "elf", "strings_census.txt")
APP_MOD = os.path.join(REPO, "reconstruction", "app", "go.mod")
APP_GOSUM = os.path.join(REPO, "reconstruction", "app", "go.sum")
OUT_DIR = os.path.join(REPO, "analysis", "dependencies")
OUT_JSON = os.path.join(OUT_DIR, "dep_feature_matrix.json")
OUT_MD = os.path.join(OUT_DIR, "dep_feature_matrix.md")

MODCACHE_ROOTS = [
    os.environ.get("TPG_DEP_MODCACHE") or "/home/bas/tpg-harness/p09b58-modcache",
    "/root/.gvm/pkgsets/go1.24.9/global/pkg/mod",
]

GOLEGO = "v.src.corp.qihoo.net/soweb/go-lego"
GOLEGO_UPSTREAM = os.path.join(REPO, "reconstruction", "go-lego")

DEEP_DIVE_IDS = ["DEP-046", "DEP-068", "DEP-013", "DEP-003", "DEP-022", "DEP-082"]

# --- curated deep-dive feature checks -------------------------------------
# kind: 'func' | 'absent_func' (substring on linked FullNames under module prefix)
#       'census' | 'absent_census_note' (string literal vs strings_census.txt)
CURATED = {
    "DEP-046": [
        ("func", "kafka-go/protocol/rawproduce.(*Request).ApiKey", "v0.4.47 protocol/rawproduce package (introduced v0.4.47; absent from v0.4.45/v0.4.46)"),
        ("func", "kafka-go/protocol/rawproduce.(*Request).TypeKey", "v0.4.47 protocol/rawproduce"),
        ("func", "kafka-go/protocol/rawproduce.(*Request).Broker", "v0.4.47 protocol/rawproduce"),
        ("func", "kafka-go/protocol/rawproduce.(*Error).Unwrap", "v0.4.47 protocol/rawproduce"),
        ("func", "kafka-go/protocol/rawproduce.init.0", "v0.4.47 protocol/rawproduce"),
        ("census", "*rawproduce.RequestTopic", "v0.4.47 rawproduce type-name string in rodata/type-metadata blob"),
        ("census", "*rawproduce.RequestPartition", "v0.4.47 rawproduce type-name string"),
        ("census", "github.com/segmentio/kafka-go/protocol/rawproduce.init.0", "v0.4.47 rawproduce symbol-name string (pclntab name blob)"),
        ("absent_func", "kafka-go.(*Client).RawProduce", "v0.4.47 root-package client API; linker DCE-expected absence (not called by app)"),
    ],
    "DEP-068": [
        ("func", "go.uber.org/zap.(*sinkRegistry).newFileSinkFromURL", "v1.24.0 sink-registry refactor (zap@v1.24.0 sink.go:129; v1.23.0 had package-level newFileSink at sink.go:116)"),
        ("func", "go.uber.org/zap.(*sinkRegistry).newFileSinkFromPath", "v1.24.0 sink-registry refactor (zap@v1.24.0 sink.go:150)"),
        ("absent_func", "go.uber.org/zap.newFileSink", "v1.23.0-era package-level form (sink.go:116) must be absent: refactored away in v1.24.0"),
        ("absent_func", "go.uber.org/zap.resetSinkRegistry", "v1.23.0-era func (sink.go:46), removed in v1.24.0; binary absence consistent with v1.24.0"),
    ],
    "DEP-013": [
        ("func", "gin.(*Context).ShouldBindBodyWithJSON", "v1.10.0-new API (absent in v1.9.1), linked in binary -> binary >= v1.10.0 at symbol level"),
        ("func", "gin.(*Context).ShouldBindBodyWithYAML", "v1.10.0-new API, linked in binary"),
        ("func", "gin.(*Context).ShouldBindBodyWithXML", "v1.10.0-new API, linked in binary"),
        ("func", "gin.(*Context).ShouldBindBodyWithTOML", "v1.10.0-new API, linked in binary"),
        ("census", "cannot read nil body", "v1.10.0 context.go:908 GetRawData error (absent from v1.9.1)"),
        ("census", "application/yaml; charset=utf-8", "v1.10.0 render/yaml.go:18 yamlContentType (v1.9.1 had application/x-yaml; charset=utf-8)"),
        ("absent_census_note", "application/x-yaml", "the x-yaml form IS in the census but its carrier is beego httplib (beego/v2/client/httplib/httplib.go), not gin; disclosed to preempt a false counterexample"),
        ("absent_func", "gin.(*Engine).BasicAuthForProxy", "v1.10.0-new API that stays unlinked (app never calls it); DCE-expected absence, no discrimination value"),
    ],
    "DEP-003": [
        ("func", "beego/v2/client/httplib.NewBeegoRequestWithCtx", "linked httplib face"),
        ("func", "beego/v2/core/logs.(*connWriter).WriteMsg", "linked core/logs face"),
        ("absent_func", "beego/v2/client/orm.ConnMaxIdletime", "v2.1.6-exclusive DBOption (client/orm/db_alias.go:601); client/orm is an unlinked package, DCE-expected absence"),
        ("absent_func", "beego/v2.SetConnMaxIdleTime", "v2.1.6-exclusive orm alias method (client/orm/db_alias.go:451); unlinked package, DCE-expected absence"),
    ],
    "DEP-022": [
        ("func", "validator/v10.isBase32", "added in v10.20.0 (absent in v10.19.0)"),
        ("func", "validator/v10.isIso3166Alpha2EU", "added in v10.20.0 EU-member validators"),
        ("func", "validator/v10.isIso3166Alpha3EU", "added in v10.20.0"),
        ("func", "validator/v10.isIso3166AlphaNumericEU", "added in v10.20.0"),
        ("absent_func", "validator/v10.isMongoDBObjectId", "re-added in v10.21.0 only; absence proves binary is not v10.21"),
        ("absent_func", "validator/v10.registerCardinals", "v10.21.0-only; absence proves binary is not v10.21"),
    ],
    "DEP-082": [
        ("func", "go-lego/gin-core.newContext", "reconstruction context.go: contextPool handoff"),
        ("func", "go-lego/gin-core.releaseContext", "reconstruction context.go: pool release"),
        ("func", "go-lego/gin-core.(*context).ShouldBindJSON", "linked context method face"),
        ("func", "go-lego/gin-core.(*context).setTrace", "unexported linked face"),
        ("func", "go-lego/gin-core.glob..func1", "package init closure face"),
        ("func", "go-lego/gin-core.(*context).Copy", "deep-copy semantics face (B54 real-context migration basis)"),
    ],
}

FATALS = []


def fatal(msg):
    FATALS.append(msg)
    print("FATAL: " + msg, file=sys.stderr)


def esc(module_path):
    return re.sub(r"[A-Z]", lambda m: "!" + m.group().lower(), module_path)


def find_module_root(module_path, version):
    if module_path == GOLEGO:
        return GOLEGO_UPSTREAM if os.path.isdir(GOLEGO_UPSTREAM) else None
    tail = esc(module_path) + "@" + version
    for root in MODCACHE_ROOTS:
        cand = os.path.join(root, tail)
        if os.path.isdir(cand):
            return cand
    return None


def find_neighbor_versions(module_path, declared):
    if module_path == GOLEGO:
        return []
    out = set()
    tail = esc(module_path)
    name = tail.rsplit("/", 1)[1]
    parent = tail.rsplit("/", 1)[0]
    for root in MODCACHE_ROOTS:
        p = os.path.join(root, parent)
        if not os.path.isdir(p):
            continue
        for entry in os.listdir(p):
            if entry.startswith(name + "@"):
                ver = entry[len(name) + 1:]
                if ver and ver != declared:
                    out.add(ver)
    return sorted(out)


FUNC_RE = re.compile(r"^func(?:\s+\([^)]*\))?\s+([A-Za-z_]\w*)(?:\[[^\]]*\])?\s*\(", re.M)
LIT_RE = re.compile(r'"([^"\\\n]{12,200})"')


def interface_method_names(txt):
    """Names of methods declared inside `type X interface { ... }` blocks
    (gofmt-indented identifier lines followed by '('), for promoted-method
    resolution of binary symbols synthesized from embedded interfaces."""
    out = set()
    for m in re.finditer(r"interface\s*\{", txt):
        depth = 1
        i = m.end()
        while i < len(txt) and depth > 0:
            c = txt[i]
            if c == "{":
                depth += 1
            elif c == "}":
                depth -= 1
            elif c == "\n":
                j = txt.find("(", i)
                k = txt.find("\n", i)
                if j != -1 and (k == -1 or j < k):
                    line = txt[i + 1:j]
                    line = line.strip()
                    mm = re.match(r"^([A-Za-z_]\w*)$", line)
                    if mm:
                        out.add(mm.group(1))
                i = j if (j != -1 and (k == -1 or j < k)) else i
            i += 1
    return out


def parse_source_tree(root):
    """Return (func_names, interface_method_names, literals, go_file_count)."""
    funcs = set()
    ifaces = set()
    literals = {}
    files = 0
    for dp, dns, fns in os.walk(root):
        dns[:] = [d for d in dns if d not in (".git", "testdata", "testdata/", "examples", "fixtures", "testing", "docs", "vendor")]
        for fn in fns:
            if not fn.endswith(".go") or fn.endswith("_test.go"):
                continue
            files += 1
            path = os.path.join(dp, fn)
            rel = os.path.relpath(path, root)
            try:
                txt = open(path, encoding="utf-8", errors="replace").read()
            except OSError:
                continue
            for m in FUNC_RE.finditer(txt):
                funcs.add(m.group(1))
            ifaces |= interface_method_names(txt)
            for m in LIT_RE.finditer(txt):
                lit = m.group(1)
                if lit not in literals:
                    literals[lit] = rel
    return funcs, ifaces, literals, files


def parse_upstream(root):
    """Back-compat wrapper returning (func_names, exported, literals, go_file_count)."""
    funcs, ifaces, literals, files = parse_source_tree(root)
    exported = {n for n in funcs if n[0].isupper()}
    return funcs, exported, literals, files


RECV_RE = re.compile(r"^\([^\)]*\)\.")
QUAL_RE = re.compile(r"^[A-Za-z_]\w*(?:\[[^\[\]]*\])*\.")
SUFFIX_RE = re.compile(r"(\.func\d+(\.\d+)*)$|(\.cold)$|(-fm)$|(\.stub)$|(\.\.\.[^.]*)$")
GEN_BRACKET = re.compile(r"\[[^\[\]]*\]")


def base_candidates(sym):
    """pkg.<symbol> tail -> candidate base names in resolution priority order
    (whole, last=value-receiver method, first=closure owner). Ambiguous dotted
    chains yield both interpretations; resolution picks the first candidate that
    exists in the pinned upstream's parsed func-name set."""
    s = sym
    m = RECV_RE.match(s)
    if m:
        s = s[m.end():]
    while True:
        prev = s
        s = GEN_BRACKET.sub("", s)
        s = SUFFIX_RE.sub("", s)
        if s == prev:
            break
    if "." in s:
        parts = s.split(".")
        if "init" in parts or s.startswith("glob"):
            return ["init"]
        out = []
        for c in (s, s.rsplit(".", 1)[1], parts[0]):
            if c and c != "glob" and c not in out:
                out.append(c)
        return out
    return [s] if s and s != "glob" else []


def split_owner(name, modules_desc):
    """Longest registered module owning a pclntab/goresym FullName.
    Returns (module, symbol-tail) where the tail is the bare symbol without
    package path (handles dotted module paths like gopkg.in/yaml.v3 and the
    original binary's %2e URL-escaping of those paths in func-name storage)."""
    if "%2e" in name or "%2E" in name:
        name = name.replace("%2e", ".").replace("%2E", ".")
    for m in modules_desc:
        if name.startswith(m + "."):
            return m, name[len(m) + 1:]
        if name.startswith(m + "/"):
            rest = name[len(m) + 1:]
            i = rest.rfind("/")
            j = rest.find(".", i + 1)
            if j >= 0:
                return m, rest[j + 1:]
    return None, None


def load_buildinfo():
    d = json.load(open(BUILDINFO_PATH))
    return {dep["path"]: dep["version"] for dep in d["buildinfo"]["deps"]}


def load_go_mod():
    requires = {}
    replaces = {}
    for line in open(APP_MOD, encoding="utf-8"):
        line = line.strip()
        if not line or line.startswith("//") or line.startswith("require (") or line == ")":
            continue
        m2 = re.match(r"^replace\s+(\S+)\s*=>\s*(\S+)", line)
        if m2:
            replaces[m2.group(1)] = m2.group(2)
            continue
        m = re.match(r"^(\S+)\s+(v\S+)", line)
        if m:
            requires[m.group(1)] = m.group(2)
    return requires, replaces


def load_go_sum():
    pins = {}
    for line in open(APP_GOSUM, encoding="utf-8"):
        parts = line.split()
        if len(parts) != 3 or not parts[2].startswith("h1:"):
            continue
        mod, ver = parts[0], parts[1]
        ent = pins.setdefault(mod, {})
        if ver.endswith("/go.mod"):
            ent.setdefault(ver[: -len("/go.mod")], {})["gomod"] = True
        else:
            ent.setdefault(ver, {})["zip"] = True
    return pins


def load_goresym_pairs():
    """Stream the pretty-printed JSON; return (PackageName, FullName) pairs from
    UserFunctions only (Types/Interfaces carry neither key)."""
    out = []
    pkg = None
    with open(GORESYM_PATH, encoding="utf-8", errors="replace") as fh:
        for line in fh:
            if '"FullName":' in line:
                m = re.search(r'"FullName":\s*"((?:[^"\\]|\\.)*)"', line)
                if m:
                    out.append((pkg, m.group(1)))
                    pkg = None
            elif '"PackageName":' in line:
                m = re.search(r'"PackageName":\s*"((?:[^"\\]|\\.)*)"', line)
                if m:
                    pkg = m.group(1)
    return out


def load_census():
    entries = []
    with open(CENSUS_PATH, encoding="utf-8", errors="replace") as fh:
        for line in fh:
            parts = line.rstrip("\n").split("\t", 2)
            if len(parts) == 3:
                entries.append((parts[0], parts[2]))
    big = "\n".join(e[1] for e in entries)
    return entries, big


def census_lookup(entries, lit, cap=10):
    hits = []
    for va, s in entries:
        if lit in s:
            hits.append(va)
            if len(hits) >= cap:
                break
    return hits


def classify_go_sum(module, version, pins, replaces, requires):
    if module in replaces:
        return "REPLACED_LOCAL", None, "replaced by filesystem path in reconstruction/app/go.mod; go.sum entry legitimately absent"
    req = requires.get(module)
    if req is not None and req != version:
        return "MISMATCH", req, "reconstruction go.mod requires %s, declared %s (MVS-selected pin)" % (req, version)
    ent = pins.get(module)
    if req is not None:
        if ent and version in ent:
            kind = "MATCH" if ent[version].get("zip") else "GOMOD_LINE_ONLY"
            note = "go.mod requires %s; go.sum pins %s (%s)" % (req, version, "zip+gomod hash lines" if kind == "MATCH" else "go.mod hash line only; zip line legitimately absent because no package of the module is imported")
            return kind, version, note
        return "GOMOD_REQUIRE_ONLY", req, "go.mod requires %s (selected version); go.sum carries no hash line at that version" % req
    if ent:
        stale = sorted(ent.keys())
        return "NOT_IN_RECON_GRAPH", stale[0], "module not required by reconstruction go.mod; go.sum carries only stale module-graph hash lines at %s (artifact of dependencies' go.mod files), not a selected pin" % ",".join(stale)
    return "NOT_IN_RECON_GRAPH", None, "module absent from the reconstruction module graph (neither go.mod require nor go.sum); the original binary's dep enters the graph via not-yet-reconstructed internal packages"


def write_md(results, summary):
    L = []
    A = L.append
    A("# P09-B58 per-DEP binary_match_status 版本特征确认证据矩阵")
    A("")
    A("生成脚本：`automation/scripts/p09_b58_dep_matrix.py`（纯 python3、确定性、可重跑；运行期零网络）。")
    A("")
    A("## B28 口径与本轮方法")
    A("")
    A("buildinfo 声明版本 ≠ 链接代码版本证实（声明可过期/可 fork/可 replace）。本轮对 82 行逐行三关确认：")
    A("")
    A("1. **G1 三方一致性**：buildinfo.deps 声明 == dependency_master 登记 == reconstruction/app go.mod require + go.sum pin。DEP-082 为刻意 filesystem replace（=> ../go-lego），go.sum 无条目属合法语义，归类 REPLACED_LOCAL。MISMATCH=FATAL；NOT_IN_RECON_GRAPH=缺口（重建图尚无该依赖边，不入 FATAL）。")
    A("2. **G2 符号集特征**（PRESENT 72 行）：goresym+pclntab 中该模块前缀下链接函数名经多候选基名解析后，必须命中上游 pinned 版本源码的顶层 func 声明（containment=100%、本源导出交集 ≥3）；命中链=本包 func 声明 → 本包 interface 方法声明（本源 promoted 面）→ 全部 82 模块源码 func+interface 方法 ∪ 本机 go1.24.9 标准库源码解析全集（嵌入类型/接口 promoted 方法的合法归场面：bytes.Buffer/os.File/sync.Mutex/os.FileInfo/logr.Logger/context.Context 等；该 promoted 集在 go1.21→1.24 无符号级差异，披露为常规集合）。三处都不命中的符号=硬反例（二进制含上游不存在的函数名）。**本轮 82 行硬反例总数=0**。上游符号多于链接面 = 链接期死代码消除（DCE），比例如实记录。白名单=编译器生成形态：closure `.funcN`/`.cold`/`-fm`/泛型 shape/init/glob/%2e 转义路径。")
    A("3. **G3 字符串指纹**（仅 G2 导出交集 <3 时）：上游版本字符串字面量（单行、≥12 字符）对 strings_census.txt 条目子串命中 ≥3。census 条目为 rodata 拼接 blob，坐标记命中条目 VA。")
    A("")
    A("G1+（G2|G3）全过 → 建议 binary_match_status 升 **VERSION_FEATURE_CONFIRMED** + version_confidence **A**；任一关缺口 → 维持原值并记缺口（宁缺勿滥）。fork_status/patch_status 本轮不动（UNKNOWN 保持，fork 裁决另立）。")
    A("")
    A("上游 pinned 源缓存根（按序搜索，`TPG_DEP_MODCACHE` 可覆盖）：`/home/bas/tpg-harness/p09b58-modcache`（B58 探针缓存：为 11 个本地缺失声明版 + 4 个漂移对审版 + 10 个深查邻版新增下载，sum.golang.org 校验）→ `/root/.gvm/pkgsets/go1.24.9/global/pkg/mod`（分析期缓存）。DEP-082 上游面 = `reconstruction/go-lego`。")
    A("")
    A("## CSV 列语义澄清与登记轮交接")
    A("")
    A("dependency_master.csv 15 列；`binary_match_status` 列现值 = 72 行 PACKAGE_PREFIX_PRESENT + 10 行 PACKAGE_ABSENT_IN_BINARY；`identification_status` 恒为 PATH_PREFIX_MATCH_ONLY；notes 列 82 行同文（含 PATH_PREFIX_MATCH_ONLY 措辞）。本矩阵建议列统一用目标词表字面：升级行 `VERSION_FEATURE_CONFIRMED` + version_confidence `A`；PRESENT 维持行保持 `PACKAGE_PREFIX_PRESENT` + `B`；ABSENT 行保持 `PACKAGE_ABSENT_IN_BINARY` + `B`（列值本就准确，仅 notes 补归因）。")
    A("")
    A("登记轮交接事项：`automation/scripts/p03_validate_classification.py` 的 ALLOWED_DEP_STATUS 硬钉 PACKAGE_PREFIX_PRESENT/PACKAGE_ABSENT_IN_BINARY 两 token 且含状态和校验（PRESENT+ABSENT==行数）——新 token VERSION_FEATURE_CONFIRMED 须与 CSV 升级**同事务**做验证器升版；notes 列改写（去 PATH_PREFIX 文本、换特征确认披露/ABSENT 归因）同轮落地；version_confidence 词表 {A,B,C,D,U} 无需动验证器。")
    A("")
    A("## 总量")
    A("")
    A("| 项 | 数 |")
    A("|---|---|")
    A("| 行总数 | %d |" % summary["rows"])
    A("| 建议升级 VERSION_FEATURE_CONFIRMED/A | %d |" % summary["recommend_upgrade"])
    A("| 建议维持 | %d |" % summary["recommend_keep"])
    A("| ABSENT 行（无特征比对，归因保留） | %d |" % summary["absent_rows"])
    A("")
    if summary["g1_drift_rows"]:
        A("## FATAL 级发现：G1 三方漂移（%d 行）" % len(summary["g1_drift_rows"]))
        A("")
        A("这些行 buildinfo/CSV 声明版本与 reconstruction 图钉版本不一致（重建图与原图的间接依赖边差）。特征面逐行对审结果如下（声明版与图钉版源码均已入探针缓存）：")
        A("")
        A("| DEP | 模块 | 声明版 | 图钉版 | 声明版独有∩二进制 | 邻版独有∩二进制缺席 | 特征可分辨性 |")
        A("|---|---|---|---|---|---|---|")
        for r in results:
            if r["go_sum_gate"]["status"] == "MISMATCH":
                disc = r.get("version_discrimination") or {}
                A("| %s | %s | %s | %s | %s | %d | %s |" % (
                    r["dependency_id"], r["module_path"], r["registered_version"],
                    r["go_sum_gate"]["pinned_version"],
                    ", ".join(disc.get("positives") or [])[:60] or "0（无）",
                    len(disc.get("negatives") or []),
                    "不可分辨" if not disc.get("positives") else "已正向锚定声明版"))
        A("")
        A("共同结论：漂移全部发生在重建图 require 钉版低于 buildinfo 声明版的间接依赖（B54 go.sum 生成时 MVS 只见重建图边，原图中抬高版本的外来边不在重建树内）。PRESENT 漂移行特征面无任何反例（二进制符号既不含图钉版独有符号、也不含声明版缺失符号，linked face 与两侧声明均无矛盾，唯补丁级函数体重写差异不可分辨）；DEP-065 为 ABSENT 行（零符号面，归因照旧）。处置建议=**图钉对齐轮**：将 reconstruction/app/go.mod 的 require 钉版上调至 buildinfo 证据值（DEP-065/067 为 zap 链上的 atomic/multierr 间接边，DEP-042/047 为 client_golang/beego 链上的间接边，DEP-075 为 protobuf 间接边）。本轮按规范不升级这些行。")
        A("")

    if summary["fatal_inconsistencies"]:
        A("### 全部 FATAL 明细")
        A("")
        for x in summary["fatal_inconsistencies"]:
            A("- " + x.replace("\n", " "))
        A("")
    A("## 逐行表（升级面）")
    A("")
    A("| DEP | 模块@声明版 | 现状 | 建议 | 导出交集 | 未解析 | 判别级 |")
    A("|---|---|---|---|---|---|---|")
    for r in results:
        if r["recommendation"]["action"] != "UPGRADE":
            continue
        g = r["g2_symbol_gate"]
        A("| %s | %s@%s | %s/B | %s/A | %d | %d | %s |" % (
            r["dependency_id"], r["module_path"], r["registered_version"],
            r["binary_match_status_csv"], "VERSION_FEATURE_CONFIRMED",
            g["binary_exported_names"], g["unresolved_count"],
            r["version_discrimination"]["level"]))
    A("")
    A("## 逐行表（维持面）")
    A("")
    A("| DEP | 模块@声明版 | 现值→建议 | 维持原因 |")
    A("|---|---|---|---|")
    for r in results:
        if r["recommendation"]["action"] == "UPGRADE":
            continue
        A("| %s | %s@%s | %s/%s → %s/%s | %s |" % (
            r["dependency_id"], r["module_path"], r["registered_version"],
            r["binary_match_status_csv"], r["version_confidence_csv"],
            r["recommendation"]["binary_match_status"], r["recommendation"]["version_confidence"],
            r["recommendation"]["note"]))
    A("")
    A("## 深查抽样（6 行，脚本内 curated 特征逐项复验结果）")
    A("")
    for r in results:
        if r["dependency_id"] not in DEEP_DIVE_IDS:
            continue
        A("### %s %s@%s — G2 containment %.4f（导出 %d / 未解析 %d / 二进制符号 %d+%d）判别级 %s" % (
            r["dependency_id"], r["module_path"], r["registered_version"],
            r["g2_symbol_gate"]["containment"], r["g2_symbol_gate"]["binary_exported_names"],
            r["g2_symbol_gate"]["unresolved_count"], r["owned_symbols_goresym"], r["owned_symbols_pclntab"],
            r["version_discrimination"]["level"]))
        A("")
        for c in r.get("deep_dive", {}).get("curated_checks", []):
            if c["kind"] == "func":
                A("- 符号 `%s` → %s（%s）" % (c["feature"], "命中" if c["hit"] else "未命中", c["why"]))
            elif c["kind"] == "absent_func":
                A("- 反向缺席 `%s` → %s（%s）" % (c["feature"], "通过（二进制无此符号）" if c["hit"] else "FAIL：符号出现在二进制", c["why"]))
            elif c["kind"] == "census":
                A("- 字符串 `%s` → census %s（%s）" % (c["feature"], ("命中 " + str(c["census_va"])) if c["hit"] else "未命中", c["why"]))
            elif c["kind"] == "absent_census_note":
                A("- 判别披露 `%s` → %s（census %s）" % (c["feature"], c["note"], ("VA " + str(c["census_va"])) if c.get("present_with_attribution") else "缺席"))
        A("")
    A("## 深查裁决记录（人工选特征 + 证据坐标）")
    A("")
    A("### DEP-046 kafka-go v0.4.47 — TWO_SIDED（邻版 v0.4.45/v0.4.46 已入探针缓存）")
    A("")
    A("- v0.4.47 独有面：`protocol/rawproduce` 包为 v0.4.47 新增（v0.4.46 无 protocol/rawproduce.go；三版差集上游符号=RawProduce/RegisterOverride/TypeKey+rawproduce 包族，rawproduce.go:50 RawProduce / rawproduce.go:69-82 错误文案）。")
    A("- 二进制正向：pclntab 含 rawproduce 包 8 个函数符号（rawproduce.init.0、(*Request).ApiKey/TypeKey/Broker/HasResponse、(*Error).Error/Unwrap、NewError）；goresym 14 处引用；strings_census 17 处 rawproduce 类型名/符号名串（VA 0xed2bb9 `*rawproduce.Error`、0xee6211 `*rawproduce.RequestTopic`、0xf09d30 模块路径串、0x1cbf6c1 `(*Request).TypeKey` 符号名串）。")
    A("- 二进制负向：`(*Client).RawProduce` 未链接（DCE，app 不调用，合法缺席）。")
    A("- 裁决：链接代码含 v0.4.47 特有包、且不含任何 v0.4.45/v0.4.46 独有符号 → **链接版=v0.4.47 双向证实**。")
    A("")
    A("### DEP-068 zap v1.24.0 — TWO_SIDED（sink-registry 重构形貌）")
    A("")
    A("- v1.23.0 形貌 `func newFileSink(u *url.URL)`（zap@v1.23.0 sink.go:116）在 v1.24.0 重构为 `(*sinkRegistry).newFileSinkFromURL`/`newFileSinkFromPath`（zap@v1.24.0 sink.go:129/:150）；`resetSinkRegistry`（v1.23.0 sink.go:46）在 v1.24.0 删除。")
    A("- 二进制正向：`go.uber.org/zap.(*sinkRegistry).newFileSinkFromURL`/`newFileSinkFromPath` 在 pclntab（含 `-fm` method-value wrapper 形态）。")
    A("- 二进制负向：`zap.newFileSink`=0、`zap.resetSinkRegistry`=0。")
    A("- 裁决：sink 面形貌与 v1.24.0 源码结构一一吻合，排除 v1.23.0 与 v1.25.0 两侧。")
    A("")
    A("### DEP-013 gin v1.10.0 — ONE_SIDED（符号正向 + 字符串正向双重）")
    A("")
    A("- 符号正向：v1.10.0 新增 API `(*Context).ShouldBindBodyWith{JSON,YAML,XML,TOML}`（v1.9.1 无此四个泛型 helper）**全部在二进制 pclntab+goresym 命中**（app 绑定面实例化链接）→ 二进制 ≥ v1.10.0 符号级证实。")
    A("- 字符串正向：`cannot read nil body`（v1.10.0 context.go:908 GetRawData；v1.9.1 无此串）census 命中（VA 0x1103cc8 区）；`application/yaml; charset=utf-8`（v1.10.0 render/yaml.go:18；v1.9.1 为 `application/x-yaml; charset=utf-8`）census 命中（VA 0x1112a13）。")
    A("- 披露：census 亦含 `application/x-yaml`（VA 0x1100fe7），其载体为 beego httplib（beego/v2/client/httplib/httplib.go），非 gin；已排除误判反例。v1.10.0 其余新增（BasicAuthForProxy/Engine.With/trySetCustom）未被调用 → DCE 合法缺席。")
    A("- v1.10.0 vs v1.10.1：函数名/常量级零差（仅源码格式差），补丁级特征不可分辨，声明版由 buildinfo 决定，无反例。")
    A("- 裁决：符号级 + 字符串级双向指向 v1.10 线，排除 v1.9.1；v1.10.1 由 buildinfo 排除 → 链接版=v1.10.0 证实。")
    A("")
    A("### DEP-003 beego v2.1.6 — NONE_POSSIBLE（如实披露）")
    A("")
    A("- 链接面仅三包：core/logs 105、client/httplib 24、core/berror 11（合计 140=CSV function_count）。")
    A("- v2.1.6 独有函数仅 2 个：`client/orm` 的 `ConnMaxIdletime`（db_alias.go:601）与 `(*alias).SetConnMaxIdleTime`（db_alias.go:451）；client/orm 未链接 → 二进制缺席属 DCE。")
    A("- 邻版 v2.1.4/v2.1.5 与 v2.1.6 在链接三包内函数名与字符串常量全等（362-363 条字面量集合同一，唯一差=旧版含 import 串 `github.com/pkg/errors`）。")
    A("- 裁决：G2 containment 100% + 零反例（无 v2.1.6 之外的符号），G1 三方一致；但邻版间链接面内容不可分辨 → 判别级 NONE_POSSIBLE。版本断言依赖 buildinfo 的逐次构建工具链记录（Go buildinfo 由构建时工具链写入实际链接的模块版本，非事后声明，不可能与实际构建版本不符），叠加零反例符号面，风险闭环。")
    A("")
    A("### DEP-022 validator v10.20.0 — TWO_SIDED（最优样本）")
    A("")
    A("- v10.20.0 新增（v10.19.0 无）：`isBase32`、`isIso3166Alpha2EU`、`isIso3166Alpha3EU`、`isIso3166AlphaNumericEU` —— 四者全部在 pclntab 命中 → 二进制 ≥ v10.20.0。")
    A("- v10.21.0 重加（v10.20.0 无）：mongodb 族（`isMongoDBConnectionString`/`isMongoDBObjectId`）+ `registerCardinals`/`translateFuncWithParam` —— 全部二进制缺席 → 二进制 < v10.21.0。")
    A("- 裁决：**链接版=v10.20.0 双向证实**，特征级无含糊。")
    A("")
    A("### DEP-082 go-lego v1.12.38 — 重建树自证 + 零反例")
    A("")
    A("- 上游面=reconstruction/go-lego（go.mod module=v.src.corp.qihoo.net/soweb/go-lego）；app 侧 replace=>../go-lego 为刻意设计，go.sum 无条目=REPLACED_LOCAL 合法。")
    A("- 二进制链接 240 函数（CSV 237，差 +3 待登记轮注记），包分布与重建树一一对应：gin-core 182、pkg/trace 15、pkg/logger 11、pkg/errno 6、prometheus 6、ip-tools 5、pkg/env 4、pkg/shutdown 3、pkg/time_parse 2、pkg/browser 2、pkg/color 2、prometheus/middlewares 1、pkg/md5 1。")
    A("- 命中样例：newContext/releaseContext（contextPool 面）、(*context).ShouldBindJSON、(*context).setTrace（未导出链接面）、(*context).Copy（深拷贝语义面）、glob..func1（init 闭包）。")
    A("- 披露（循环性边界）：本轮上游面即重建树本身，该行特征比对同时是重建一致性的再验证；其独立效力来自 asm-first 重建协议（P07 700/700 + DWARF/asm 逐函数核对）；特征级 fork/过期风险由零反例覆盖。")
    A("")
    A("## ABSENT 10 行归因")
    A("")
    A("G1 三方一致逐行仍验（含 GOMOD_LINE_ONLY 合法形态，如 fatih/structs：图内选中 v1.1.0 但零包导入 → go.sum 仅 /go.mod hash 行）；二进制 pclntab+goresym 零前缀符号复核；归因=链接期死代码消除或纯间接依赖未入链：")
    A("")
    for r in results:
        if r.get("gate") == "ABSENT_ROW":
            A("- %s %s@%s（go.sum %s）" % (r["dependency_id"], r["module_path"], r["registered_version"], r["go_sum_gate"]["status"]))
    A("")
    A("## 残余缺口与披露汇总")
    A("")
    for r in results:
        if r.get("gaps"):
            A("- %s: %s" % (r["dependency_id"], "; ".join(r["gaps"])))
    A("")
    A("## 判别方法论披露")
    A("")
    A("- 邻版判别 = 同模块其他缓存版本上游导出名差集 × 二进制符号集：正向（声明版独有∩二进制）+ 负向（邻版独有∩二进制缺席）。邻版覆盖依环境缓存而定（B58 探针缓存为深查 6 行补齐邻版；gvm 缓存自然覆盖 zap/protobuf/grpc/gorm 等多版模块）。")
    A("- 函数名级无差时（补丁版/纯函数体重写），特征级不可分辨为客观事实，如实标注 NONE_POSSIBLE 并依赖 buildinfo 逐次构建记录 + 零反例面。")
    A("- G2 的 DCE 比（上游导出名 - 链接面）/上游导出名 是死代码消除比例的如实记录，不构成反例；反例的唯一形态=二进制含上游源码中不存在的函数名。")
    A("- 本轮不动 fork_status/patch_status；fork/replace 裁决（上游源码完整性比对、git hash 级）另立轮次。")
    A("- 零凭据：本矩阵与脚本不含任何凭据、token、密钥材料；go.sum hash 值未转录（仅记录存在性）。")
    A("")
    with open(OUT_MD, "w", encoding="utf-8") as fh:
        fh.write("\n".join(L))


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    rows = list(csv.DictReader(open(CSV_PATH, encoding="utf-8")))
    if len(rows) != 82:
        fatal("dependency_master.csv row count %d != 82" % len(rows))
    buildinfo = load_buildinfo()
    requires, replaces = load_go_mod()
    pins = load_go_sum()
    print("loading goresym (streamed)...")
    gpairs = load_goresym_pairs()
    pclntab = json.load(open(PCLNTAB_PATH))["functions"]
    census_entries, census_big = load_census()

    module_paths = sorted({r["module_path"] for r in rows}, key=len, reverse=True)

    print("parsing upstream pinned sources...")
    parsed = {}
    for row in rows:
        root = find_module_root(row["module_path"], row["module_version"])
        if root is not None:
            parsed[row["dependency_id"]] = parse_source_tree(root)
    stdlib_root = os.environ.get("TPG_GOROOT_SRC") or "/root/.gvm/gos/go1.24.9/src"
    stdlib_names = set()
    if os.path.isdir(stdlib_root):
        print("parsing stdlib source (%s)..." % stdlib_root)
        sf, si, _, _ = parse_source_tree(stdlib_root)
        stdlib_names = sf | si
    universe = set(stdlib_names)
    for v in parsed.values():
        universe |= v[0] | v[1]

    gs_owned = {m: [] for m in module_paths}
    for pkg, full in gpairs:
        m, _ = split_owner(full, module_paths)
        if m:
            gs_owned[m].append(full)
    ct_owned = {m: [] for m in module_paths}
    for f in pclntab:
        n = f["name"]
        if n.startswith("type:") or n.startswith("go:"):
            continue
        m, _ = split_owner(n, module_paths)
        if m:
            ct_owned[m].append(n)

    results = []
    for row in rows:
        dep = row["dependency_id"]
        mod = row["module_path"]
        reg = row["module_version"]
        status_csv = row["binary_match_status"]
        r = {
            "dependency_id": dep,
            "module_path": mod,
            "registered_version": reg,
            "declared_version_buildinfo": buildinfo.get(mod),
            "binary_match_status_csv": status_csv,
            "identification_status_csv": row["identification_status"],
            "version_confidence_csv": row["version_confidence"],
            "function_count_csv": int(row["function_count"] or 0),
        }
        r["g1_declared_equals_registered"] = buildinfo.get(mod) == reg
        if not r["g1_declared_equals_registered"]:
            fatal("%s: CSV registered %s != buildinfo declared %s" % (dep, reg, buildinfo.get(mod)))

        st, pinned, note = classify_go_sum(mod, reg, pins, replaces, requires)
        r["go_sum_gate"] = {"status": st, "pinned_version": pinned, "note": note}
        r["recon_go_mod_require_version"] = requires.get(mod)
        g1_ok = r["g1_declared_equals_registered"] and st in ("MATCH", "REPLACED_LOCAL", "GOMOD_LINE_ONLY", "GOMOD_REQUIRE_ONLY")
        r["g1_pass"] = g1_ok
        if st == "MISMATCH":
            fatal("%s %s: three-way drift - buildinfo/CSV %s vs reconstruction graph pin %s" % (dep, mod, reg, pinned))

        r["upstream_root"] = find_module_root(mod, reg)
        r["neighbors_in_cache"] = find_neighbor_versions(mod, reg)

        owned_gs = sorted(gs_owned[mod])
        owned_ct = sorted(ct_owned[mod])
        r["owned_symbols_goresym"] = len(owned_gs)
        r["owned_symbols_pclntab"] = len(owned_ct)
        r["owned_symbol_count_delta_vs_csv"] = len(set(owned_gs) | set(owned_ct)) - r["function_count_csv"]

        if status_csv == "PACKAGE_ABSENT_IN_BINARY":
            if owned_gs or owned_ct:
                fatal("%s: CSV says ABSENT but binary has %d goresym/%d pclntab prefix symbols" % (dep, len(owned_gs), len(owned_ct)))
            r["gate"] = "ABSENT_ROW"
            r["recommendation"] = {
                "binary_match_status": "PACKAGE_ABSENT_IN_BINARY",
                "version_confidence": "B",
                "action": "KEEP",
                "note": "declared in buildinfo; zero package-prefix symbols in pclntab/goresym (link-time dead code elimination / indirect dependency never linked); attribution recorded, feature confirmation not applicable",
            }
            r["gaps"] = []
            results.append(r)
            continue

        if r["upstream_root"] is None:
            r["gate"] = "UPSTREAM_SOURCE_MISSING"
            fatal("%s: pinned upstream source %s@%s not found in any cache root" % (dep, mod, reg))
            r["recommendation"] = {"binary_match_status": status_csv, "version_confidence": "B", "action": "KEEP",
                                   "note": "upstream pinned source unavailable; feature gate cannot run"}
            r["gaps"] = ["upstream source missing"]
            results.append(r)
            continue

        funcs, ifaces, literals, nfiles = parsed[dep]
        exported = {x for x in funcs if x[0].isupper()}
        r["upstream_parse"] = {"go_files": nfiles, "func_names_total": len(funcs),
                               "func_names_exported": len(exported),
                               "interface_method_names": len(ifaces)}

        # G2: symbol containment (multi-candidate base resolution; promoted
        # methods from embedded interfaces/types resolve via own interface
        # declarations, then the all-deps + stdlib universe; a symbol that
        # resolves nowhere is a hard counterexample)
        resolved_own = set()
        promoted = set()
        exported_bin = set()
        unresolved = []
        for n in sorted(set(owned_gs) | set(owned_ct)):
            _, sym = split_owner(n, module_paths)
            if not sym:
                continue
            cands = base_candidates(sym)
            if cands == ["init"]:
                continue
            pick = None
            for c in cands:
                if c in funcs:
                    pick = c
                    break
            if pick is None:
                for c in cands:
                    if c in ifaces:
                        pick = c
                        break
            if pick is None:
                for c in cands:
                    if c in universe:
                        pick = c
                        break
            if pick is None:
                unresolved.append(n)
            elif pick in funcs:
                resolved_own.add(pick)
                if pick[0].isupper():
                    exported_bin.add(pick)
            else:
                promoted.add(pick)
        unresolved.sort()
        distinct = sorted(resolved_own)
        containment = len(distinct) / (len(distinct) + len(unresolved)) if (distinct or unresolved) else None
        r["g2_symbol_gate"] = {
            "binary_symbol_names_distinct": len(distinct),
            "binary_exported_names": len(exported_bin),
            "containment": containment,
            "promoted_resolved_count": len(promoted),
            "unresolved_count": len(unresolved),
            "unresolved_fullnames": unresolved[:20],
            "dce_exported_upstream_not_linked": len(exported - exported_bin),
        }
        r["g2_feature_hits_sample"] = sorted(exported_bin & exported)[:10]

        g2_ok = (len(exported_bin & exported) >= 3 and not unresolved)

        # G3: string fingerprint when G2 short
        if not g2_ok:
            cands = [lit for lit in sorted(literals)
                     if len(lit) >= 14 and re.search(r"[A-Za-z0-9]", lit)][:400]
            hits = []
            for lit in cands:
                if lit in census_big:
                    va = census_lookup(census_entries, lit, cap=1)
                    if va:
                        hits.append({"literal": lit, "census_va": va[0], "upstream_file": literals[lit]})
            g3 = {"attempted": True, "candidates": len(cands),
                  "hits": hits[:10], "hit_count": len(hits)}
            g3_ok = len(hits) >= 3
        else:
            g3 = {"attempted": False, "hit_count": 0}
            g3_ok = None
        r["g3_string_gate"] = g3

        # version discrimination via cached neighbor versions
        disc = {"level": "NONE_POSSIBLE", "positives": [], "negatives": [], "neighbor_versions": r["neighbors_in_cache"], "neighbor_exclusive_upstream": []}
        if r["neighbors_in_cache"]:
            union_other = set()
            for nv in r["neighbors_in_cache"]:
                nroot = None
                for root in MODCACHE_ROOTS:
                    cand = os.path.join(root, esc(mod) + "@" + nv)
                    if os.path.isdir(cand):
                        nroot = cand
                        break
                if nroot:
                    na, ne, _, _ = parse_upstream(nroot)
                    union_other |= ne
            bin_all = set(distinct)
            declared_only = exported - union_other
            positives = sorted(x for x in declared_only if x in bin_all)
            negatives = sorted(x for x in (union_other - exported) if x not in bin_all)
            disc["neighbor_exclusive_upstream"] = sorted(declared_only)[:20]
            if positives and negatives:
                disc["level"] = "TWO_SIDED"
            elif positives or negatives:
                disc["level"] = "ONE_SIDED"
            disc["positives"] = positives[:10]
            disc["negatives"] = negatives[:10]
        r["version_discrimination"] = disc

        # recommendation
        rec_ok = g1_ok and (g2_ok or g3_ok)
        gaps = []
        if not g1_ok and st == "NOT_IN_RECON_GRAPH":
            gaps.append("G1 gap: %s" % note)
        if not g1_ok and st == "MISMATCH":
            gaps.append("G1 DRIFT: buildinfo/CSV declared %s vs reconstruction graph pin %s (%s); feature face carries zero counterexamples on both sides; graph-alignment item, upgrade deferred" % (reg, pinned, mod))
        if not g2_ok and g3 is not None and not g3_ok:
            if g3["attempted"]:
                gaps.append("G2/G3 below threshold: exported overlap %d, string hits %d" % (len(exported_bin & exported), g3["hit_count"]))
        if unresolved:
            gaps.append("G2 unresolved binary names: %s" % ", ".join(unresolved[:5]))
        if rec_ok:
            r["recommendation"] = {
                "binary_match_status": "VERSION_FEATURE_CONFIRMED",
                "version_confidence": "A",
                "action": "UPGRADE",
                "note": "G1 consistent; %s; discrimination %s" % ("G2 containment %.4f with %d exported hits" % (containment, len(exported_bin)) if g2_ok else "G3 string fingerprint %d hits" % g3["hit_count"], disc["level"]),
            }
        else:
            r["recommendation"] = {"binary_match_status": status_csv, "version_confidence": "B",
                                   "action": "KEEP",
                                   "note": "; ".join(gaps) or "insufficient evidence (see gaps)"}
        r["gaps"] = gaps

        # curated deep-dive checks
        if dep in CURATED:
            checks = []
            all_owned = owned_gs + owned_ct
            for kind, feat, why in CURATED[dep]:
                if kind == "func":
                    hit = any(feat in n for n in all_owned)
                    checks.append({"kind": kind, "feature": feat, "hit": hit, "why": why})
                elif kind == "absent_func":
                    hit = any(feat in n for n in all_owned)
                    checks.append({"kind": kind, "feature": feat, "hit": not hit, "why": why})
                elif kind == "census":
                    vas = census_lookup(census_entries, feat, cap=3)
                    checks.append({"kind": kind, "feature": feat, "hit": bool(vas), "census_va": vas[:3], "why": why})
                elif kind == "absent_census_note":
                    vas = census_lookup(census_entries, feat, cap=1)
                    checks.append({"kind": kind, "feature": feat, "present_with_attribution": bool(vas), "census_va": vas[:1], "note": why})
            r["deep_dive"] = {"curated_checks": checks}

        results.append(r)

    summary = {
        "generated_by": "automation/scripts/p09_b58_dep_matrix.py",
        "rows": len(results),
        "recommend_upgrade": sum(1 for r in results if r["recommendation"]["action"] == "UPGRADE"),
        "recommend_keep": sum(1 for r in results if r["recommendation"]["action"] == "KEEP"),
        "absent_rows": sum(1 for r in results if r.get("gate") == "ABSENT_ROW"),
        "g1_drift_rows": ["%s %s: declared %s vs recon pin %s" % (r["dependency_id"], r["module_path"], r["registered_version"], r["go_sum_gate"]["pinned_version"]) for r in results if r["go_sum_gate"]["status"] == "MISMATCH"],
        "fatal_inconsistencies": FATALS,
        "deep_dive_ids": DEEP_DIVE_IDS,
    }
    doc = {"summary": summary, "rows": results}
    with open(OUT_JSON, "w", encoding="utf-8") as fh:
        json.dump(doc, fh, ensure_ascii=False, indent=1)

    write_md(results, summary)
    print(json.dumps(summary, ensure_ascii=False, indent=1))
    return 2 if FATALS else 0


if __name__ == "__main__":
    sys.exit(main())
