// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getTraceFieldData  (FUNC-0xe19080, entry 0xe19080)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.getTraceFieldData(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string field, string ~r0)
   Golang function info: {@address 021e94a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3309
   Golang stacktrace signature: func app/internal/web/service/chat_service.getTraceFieldData(struct?
   {8, 8}, struct? {8, 8}) ??? */

string app/internal/web/service/chat_service::
       app_internal_web_service_chat_service_getTraceFieldData
                 (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,string field)

{
  char extraout_CL;
  uint8 *puVar1;
  int iVar2;
  undefined1 auVar3 [16];
  string sVar4;
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  string field_spill;
  
                    /* Unresolved local var: bool isExist@[???]
                       Unresolved local var: string rst@[???]
                       Unresolved local var: interface_{} fieldRet@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  auVar3 = (*(code *)c.tab[3].fun[0])(c.data,field.str,field.len);
  if (extraout_CL == '\0') {
    iVar2 = 0;
    puVar1 = (uint8 *)0x0;
  }
  else if (auVar3._0_8_ == &string___String_type) {
    puVar1 = (uint8 *)*auVar3._8_8_;
    iVar2 = auVar3._8_8_[1];
  }
  else {
    iVar2 = 0;
    puVar1 = (uint8 *)0x0;
  }
  sVar4.len = iVar2;
  sVar4.str = puVar1;
  return sVar4;
}

