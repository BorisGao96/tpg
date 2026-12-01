// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service/entity::app/internal/web/service/chat_service/entity.normalizeSecurityAction  (FUNC-0xd323a0, entry 0xd323a0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service/entity.normalizeSecurityAction(string action, string ~r0)
   Golang function info: {@address 021c8250 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/entity/param.go:268
   Golang stacktrace signature: func
   app/internal/web/service/chat_service/entity.normalizeSecurityAction(struct? {8, 8}) ??? */

string app/internal/web/service/chat_service/entity::
       app_internal_web_service_chat_service_entity_normalizeSecurityAction(string action)

{
  string s;
  string sVar1;
  undefined1 uStack0000000000000000;
  string action_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  s = strings::strings_TrimSpace((string)action);
  sVar1 = (string)strings::strings_ToUpper(s);
  return sVar1;
}

