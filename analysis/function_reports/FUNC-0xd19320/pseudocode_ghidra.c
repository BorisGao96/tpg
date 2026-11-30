// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/intid::app/internal/pkg/intid.ProcessWebSearchAndRetrievalCostInt  (FUNC-0xd19320, entry 0xd19320)


/* DWARF original prototype: void
   app/internal/pkg/intid.ProcessWebSearchAndRetrievalCostInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, int ~r0)
   Golang function info: {@address 021c41a8 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/intid/intid.go:491
   Golang stacktrace signature: func
   app/internal/pkg/intid.ProcessWebSearchAndRetrievalCostInt(struct? {8, 8}) ??? */

int app/internal/pkg/intid::app_internal_pkg_intid_ProcessWebSearchAndRetrievalCostInt
              (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  bool bVar1;
  runtime__type *have;
  char extraout_CL;
  undefined1 auVar2 [16];
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  
                    /* Unresolved local var: bool exist@[???]
                       Unresolved local var: interface_{} initTime@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (bVar1) {
    return 0;
  }
  auVar2 = (*(code *)c.tab[3].fun[0])(c.data,"process_web_search_and_retrieval_cost",0x25);
  have = auVar2._0_8_;
  if ((extraout_CL == '\0') || (have == (runtime__type *)0x0)) {
    return 0;
  }
  if (have != &int64___Int64_type) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicdottypeE(have,&int64___Int64_type,&interface______Interface_type.Type);
  }
  return *auVar2._8_8_;
}

