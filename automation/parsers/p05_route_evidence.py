#!/usr/bin/env python3
"""P05-003: route/middleware registration evidence (itab-slot based).

Reconstructs the gin/go-lego route registration performed by
app/internal/router.setWebRouter from mechanically re-checkable facts:

 1. NewHTTPServer struct wiring (objdump-observed stores, cited by address):
    resource+0x00/-0x08 <- gin-core.New(...) return  (router.go:60->84)
    resource+0x38/-0x40 <- middleware.New(...) return (router.go:86)
 2. setWebRouter dispatch sites (objdump-observed):
    - five interface getter calls at itab offsets 0xf0/0x270/0x20/0x108/0x118
      on the middleware.Middleware interface (callsites 0xea56c6..0xea5747)
    - group registration: dispatch itab+0x18 (slot 0) with path literal
      ptr 0x10e8dff len $0x2 (callsite 0xea57d3..0xea57f1, 5 handlers)
    - route registration: dispatch itab+0x50 (slot 7) with path literal
      ptr 0x10ff27a len $0x11 (callsite 0xea5841..0xea5861, 1 handler)
 3. itab fun[] tables read directly from the pinned ELF binary (this script),
    resolving interface identity and method names without slot-order guessing.

Outputs analysis/modules/route_registration_evidence.json. Pinning as in the
other P05 scripts; aborts before any write on mismatch.
"""
import csv
import hashlib
import json
import struct
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
BINARY = ROOT / "original/app"
MANIFEST = ROOT / "config/project_manifest.json"
DB = ROOT / "analysis/disassembly/db"
MASTER = ROOT / "tracking/csv/function_master.csv"
OUT = ROOT / "analysis/modules"

EXPECTED_BIN_SHA256 = "774c220730deda330cc6d42658b5bb8d12f0acf2cf7355813597ceaa82d0e5bd"

ITABS = {
    "go-lego Mux (gin-core.New return)": 0x1AFB838,
    "go-lego RouterGroup (Mux.Group return)": 0x1B05FF8,
    "gin Engine -> gin.IRoutes": 0x1B09090,
    "gin RouterGroup -> gin.IRoutes": 0x1B09120,
    "app middleware.Middleware (middleware.New return)": 0x1B13DE8,
}
DISPATCH = {
    "group_registration": {"itab_offset": 0x18, "path_va": 0x10E8DFF, "path_len": 0x2,
                           "callsite_range": "0xea57cc-0xea57f1", "handler_count": 5},
    "route_registration": {"itab_offset": 0x50, "path_va": 0x10FF27A, "path_len": 0x11,
                           "callsite_range": "0xea583c-0xea5861", "handler_count": 1},
}
MIDDLEWARE_SLOTS = [0xF0, 0x270, 0x20, 0x108, 0x118]  # order of the getter calls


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


def read_string(va: int, length: int, data: bytes) -> str:
    off = va - 0x400000  # non-PIE, imageBase 0x400000, R segments identity-mapped
    return data[off:off + length].decode("utf-8", errors="replace")


def read_itab(va: int, data: bytes, names: dict, max_slots: int = 100):
    off = va - 0x400000
    inter = struct.unpack_from("<Q", data, off)[0]
    typ = struct.unpack_from("<Q", data, off + 8)[0]
    slots = []
    for i in range(max_slots):
        v = struct.unpack_from("<Q", data, off + 24 + 8 * i)[0]
        if v == 0:
            break
        slots.append({"slot": i, "itab_offset": 24 + 8 * i, "code_va": hex(v),
                      "method": names.get(hex(v))})
    return {"itab_va": hex(va), "inter_type_va": hex(inter), "impl_type_va": hex(typ),
            "slot_count": len(slots), "slots": slots}


def main():
    check_pins()
    data = open(BINARY, "rb").read()
    names = {r["entry_address"]: r["function_name"]
             for r in csv.DictReader(open(MASTER, newline="", encoding="utf-8"))}

    itabs = {label: read_itab(va, data, names) for label, va in ITABS.items()}

    mw_itab = itabs["app middleware.Middleware (middleware.New return)"]
    by_off = {s["itab_offset"]: s for s in mw_itab["slots"]}
    chain = []
    for off in MIDDLEWARE_SLOTS:
        s = by_off.get(off)
        chain.append({"itab_offset": hex(off), "slot": s["slot"] if s else None,
                      "middleware_method": s["method"] if s else None,
                      "callsite": "see setWebRouter dispatch record"})
        if s is None or s["method"] is None:
            raise SystemExit(f"FATAL: middleware slot +{hex(off)} unresolved")

    grp = DISPATCH["group_registration"]
    rte = DISPATCH["route_registration"]
    grp_method = next(s["method"] for s in itabs["go-lego Mux (gin-core.New return)"]["slots"]
                      if s["itab_offset"] == grp["itab_offset"])
    rte_method = next(s["method"] for s in itabs["go-lego RouterGroup (Mux.Group return)"]["slots"]
                      if s["itab_offset"] == rte["itab_offset"])
    grp["resolved_method"] = grp_method
    grp["path_literal"] = read_string(grp["path_va"], grp["path_len"], data)
    rte["resolved_method"] = rte_method
    rte["path_literal"] = read_string(rte["path_va"], rte["path_len"], data)

    result = {
        "binary_id": "sha256:" + EXPECTED_BIN_SHA256,
        "input": "pinned ELF (itab fun[] read directly) + DB v1.2 function_master names",
        "method_note": (
            "All dispatch facts below are mechanically re-checkable: itab fun[] "
            "entries are read from the pinned binary at fixed addresses; path "
            "literals are read at (VA, length) pairs whose length immediates were "
            "observed in the objdump instruction stream (cited by callsite range); "
            "the struct wiring facts (gin-core.New/middleware.New into resource "
            "fields 0x00/0x38) were observed in app/internal/router.NewHTTPServer "
            "disassembly (router.go:60/84/86, stores at 0xea52e1/0xea5302 and "
            "0xea5323/0xea5340). Full route table registration for routes.csv "
            "remains P08 work; this artifact is the P05 entry-explanation evidence."),
        "registration_chain": [
            {"step": 1, "what": "main.main -> app/internal/router.NewHTTPServer (determined edge, FUNC-0xea9700 -> FUNC-0xea4e00)"},
            {"step": 2, "what": "NewHTTPServer: resource+0x00/0x08 = gin-core.New(...) return (go-lego Mux interface)",
             "evidence": "stores at 0xea52e1/0xea52fd/0xea5302 (router.go:84)"},
            {"step": 3, "what": "NewHTTPServer: resource+0x38/0x40 = middleware.New(...) return (app middleware.Middleware interface)",
             "evidence": "stores at 0xea5323/0xea5340 (router.go:86)"},
            {"step": 4, "what": "NewHTTPServer: goroutine NewHTTPServer.func1 (newproc 0xea5393, router.go:88) + setWebRouter call 0xea53a0 (router.go:99)"},
            {"step": 5, "what": "setWebRouter: five middleware getter interface calls (middleware.Middleware itab) produce the group handler chain",
             "middleware_chain": chain},
            {"step": 6, "what": "setWebRouter: mux.Group(\"v1\", <5 middlewares>) via Mux itab slot 0", **grp},
            {"step": 7, "what": "setWebRouter: returned RouterGroup .POST(\"/chat/completions\", wrap(handler.Completions(svc))) via RouterGroup itab slot 7", **rte},
            {"step": 8, "what": "chat_handler.(*handler).Completions is called once at registration (0xea5806) as a constructor returning the per-request HandlerFunc closure (allocated 0xea5817 runtime.newobject type 0xf4c8a0)"},
        ],
        "effective_route": {
            "method": "POST",
            "path": "/v1/chat/completions",
            "middleware_order": [c["middleware_method"].rsplit(".", 1)[-1] for c in chain],
            "handler_constructor": "app/internal/web/controller/chat_handler.(*handler).Completions",
            "note": "go-lego wrapHandlers/newContext wraps every handler (see go-lego core.go:298 newContext in (*router).Group.wrapHandlers.func1)",
        },
        "itabs": itabs,
    }
    path = OUT / "route_registration_evidence.json"
    path.write_text(json.dumps(result, ensure_ascii=False, indent=1))
    print("route:", result["effective_route"]["method"], result["effective_route"]["path"])
    print("middleware order:", " -> ".join(result["effective_route"]["middleware_order"]))
    print("written:", path)


if __name__ == "__main__":
    main()
