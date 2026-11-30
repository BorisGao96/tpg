// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/intid::app/internal/pkg/intid.ApiKeyShortString  (FUNC-0xd1ad60, entry 0xd1ad60)


/* DWARF original prototype: void
   app/internal/pkg/intid.ApiKeyShortString(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   string ~r0)
   Golang function info: {@address 021c4db0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/intid/intid.go:1050
   Golang stacktrace signature: func app/internal/pkg/intid.ApiKeyShortString(struct? {8, 8}) ??? */

string app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString
                 (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  bool bVar1;
  runtime__type *have;
  char extraout_CL;
  int iVar2;
  undefined1 auVar3 [16];
  string sVar4;
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  
                    /* Unresolved local var: bool exist@[???]
                       Unresolved local var: interface_{} apiKey@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (bVar1) {
    return (string)ZEXT816(0);
  }
  auVar3 = (*(code *)c.tab[3].fun[0])(c.data,"api-key",7);
  have = auVar3._0_8_;
  if ((extraout_CL == '\0') || (have == (runtime__type *)0x0)) {
    return (string)ZEXT816(0);
  }
                    /* Unresolved local var: string apikeyStr@[???] */
  if (have != &string___String_type) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicdottypeE(have,&string___String_type,&interface______Interface_type.Type);
  }
  iVar2 = auVar3._8_8_[1];
  if (0x10 < iVar2) {
    iVar2 = 0x10;
  }
  sVar4.len = iVar2;
  sVar4.str = (uint8 *)*auVar3._8_8_;
  return sVar4;
}

