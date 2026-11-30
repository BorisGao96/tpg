// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/intid::app/internal/pkg/intid.InitTime  (FUNC-0xd18a20, entry 0xd18a20)


/* DWARF original prototype: void
   app/internal/pkg/intid.InitTime(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, time.Time
   ~r0)
   Golang function info: {@address 021c3d88 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/intid/intid.go:337
   Golang stacktrace signature: func app/internal/pkg/intid.InitTime(struct? {8, 8}) ??? */

time_Time app/internal/pkg/intid::app_internal_pkg_intid_InitTime
                    (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  bool bVar1;
  internal_abi_StructType *have;
  char extraout_CL;
  undefined1 auVar2 [16];
  time_Time tVar3;
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  
                    /* Unresolved local var: bool exist@[???]
                       Unresolved local var: interface_{} initTime@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (bVar1) {
    tVar3 = time::time_Now();
    return tVar3;
  }
  auVar2 = (*(code *)c.tab[3].fun[0])(c.data,"init_time",9);
  have = auVar2._0_8_;
  if ((extraout_CL == '\0') || (have == (internal_abi_StructType *)0x0)) {
    tVar3 = time::time_Now();
    return tVar3;
  }
  if (have != &time::time_Time___Struct_type) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicdottypeE
              (&have->Type,&time::time_Time___Struct_type.Type,&interface______Interface_type.Type);
  }
  return *auVar2._8_8_;
}

