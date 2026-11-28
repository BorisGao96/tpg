// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.getTraceFieldDataInt  (FUNC-0xe5b740, entry 0xe5b740)


/* DWARF original prototype: void
   app/internal/router/middleware.getTraceFieldDataInt(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string field, int ~r0)
   Golang function info: {@address 021f2360 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_init_param.go:277
   Golang stacktrace signature: func app/internal/router/middleware.getTraceFieldDataInt(struct? {8,
   8}, struct? {8, 8}) ??? */

int app/internal/router/middleware::app_internal_router_middleware_getTraceFieldDataInt
              (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,string field)

{
  char extraout_CL;
  int iVar1;
  undefined1 auVar2 [16];
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  string field_spill;
  
                    /* Unresolved local var: int rst@[???]
                       Unresolved local var: bool isExist@[???]
                       Unresolved local var: interface_{} fieldRet@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  auVar2 = (*(code *)c.tab[3].fun[0])(c.data,field.str,field.len);
  if (extraout_CL == '\0') {
    iVar1 = 0;
  }
  else if (auVar2._0_8_ == &int___Int_type) {
    iVar1 = *auVar2._8_8_;
  }
  else {
    iVar1 = 0;
  }
  return iVar1;
}

