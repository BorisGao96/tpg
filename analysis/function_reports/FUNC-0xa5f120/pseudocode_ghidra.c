// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Del.func1  (FUNC-0xa5f120, entry 0xa5f120)


/* WARNING: Removing unreachable block (ram,0x00a5f1b4) */
/* WARNING: Removing unreachable block (ram,0x00a5f18d) */
/* WARNING: Removing unreachable block (ram,0x00a5f1e9) */
/* DWARF original prototype: void app/internal/pkg/cache.(*cacheRepo).Del.func1(void)
   Golang function info: {@address 0210f7a0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:226
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Del.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *cacheRepo */

void app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Del_func1(_closure *_context)

{
  _closureF *p_Var1;
  _closureF *p_Var2;
  _closureF *p_Var3;
  int iVar4;
  time_Time t;
  time_Duration tVar5;
  string sVar6;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: app/internal/pkg/cache.option * opt@[???]
                       Unresolved local var: string key@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  p_Var1 = _context[1].F;
  p_Var2 = _context[2].F;
  p_Var3 = _context[3].F;
  t = *(time_Time *)(_context + 4);
  if (*(int *)p_Var1 != 0) {
    sVar6 = v.src.corp.qihoo.net/soweb/go-lego/pkg/time_parse::
            v_src_corp_qihoo_net_soweb_go_lego_pkg_time_parse_CSTLayoutString();
    **(string **)(p_Var1 + 8) = sVar6;
    iVar4 = *(int *)(p_Var1 + 8);
    *(undefined8 *)(iVar4 + 0x18) = 3;
    *(char **)(iVar4 + 0x10) = "del";
    iVar4 = *(int *)(p_Var1 + 8);
    *(_closureF **)(iVar4 + 0x28) = p_Var3;
    *(_closureF **)(iVar4 + 0x20) = p_Var2;
    tVar5 = time::time_Since(t);
                    /* Unresolved local var: time.Duration sec@[???]
                       Unresolved local var: time.Duration nsec@[???] */
    *(double *)(*(int *)(p_Var1 + 8) + 0x48) =
         (double)(tVar5 / 1000000000) + (double)(tVar5 % 1000000000) / 1000000000.0;
    v.src.corp.qihoo.net/soweb/go-lego/pkg/trace::
    v_src_corp_qihoo_net_soweb_go_lego_pkg_trace___Trace__AppendRedis
              (*(v_src_corp_qihoo_net_soweb_go_lego_pkg_trace_Trace **)p_Var1,
               *(v_src_corp_qihoo_net_soweb_go_lego_pkg_trace_Redis **)(p_Var1 + 8));
  }
  return;
}

