// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/intid::app/internal/pkg/intid.ParamMessageOuterString  (FUNC-0xd17de0, entry 0xd17de0)


/* DWARF original prototype: void
   app/internal/pkg/intid.ParamMessageOuterString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string ~r0)
   Golang function info: {@address 021c3808 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/intid/intid.go:126
   Golang stacktrace signature: func app/internal/pkg/intid.ParamMessageOuterString(struct? {8, 8})
   ??? */

string app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString
                 (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  bool bVar1;
  runtime__type *have;
  char extraout_CL;
  undefined8 uVar2;
  char *pcVar3;
  undefined1 auVar4 [16];
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  
                    /* Unresolved local var: bool exist@[???]
                       Unresolved local var: interface_{} message@[???]
                       Unresolved local var: string key@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (bVar1) {
    return (string)ZEXT816(0);
  }
  bVar1 = app_internal_pkg_intid_IsFlagInnerBool(c);
  uVar2 = 0xe;
  if (bVar1) {
    uVar2 = 8;
  }
  pcVar3 = &DAT_010fbddf;
  if (bVar1) {
    pcVar3 = "messages";
  }
  auVar4 = (*(code *)c.tab[3].fun[0])(c.data,pcVar3,uVar2);
  have = auVar4._0_8_;
  if ((extraout_CL == '\0') || (have == (runtime__type *)0x0)) {
    return (string)ZEXT816(0);
  }
  if (have != &string___String_type) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicdottypeE(have,&string___String_type,&interface______Interface_type.Type);
  }
  return *auVar4._8_8_;
}

