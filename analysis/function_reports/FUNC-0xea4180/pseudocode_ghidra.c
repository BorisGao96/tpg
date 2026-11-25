// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate  (FUNC-0xea4180, entry 0xea4180)


/* WARNING: Removing unreachable block (ram,0x00ea41b9) */
/* DWARF original prototype: void
   app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate(app/internal/web/controller/chat_handler.handler
   * h, v.src.corp.qihoo.net/soweb/go-lego/gin-core.HandlerFunc * * ~r0)
   Golang function info: {@address 021f6be0 "Flags: []"}
   Golang source: /go/src/app/internal/web/controller/chat_handler/func_completions.go:110
   Golang stacktrace signature: func
   app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate(8) ???
   Golang signature [from_rtti_method]: func (*handler) CompletionsEvaluate() core.HandlerFunc
   Golang method in type {@address 00fddee0 *chat_handler.handler} */

v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *
app/internal/web/controller/chat_handler::
app_internal_web_controller_chat_handler___handler__CompletionsEvaluate
          (app_internal_web_controller_chat_handler_handler *self)

{
  struct___F_uintptr__X0__chat_handler_handler__ *psVar1;
  undefined1 uStack0000000000000000;
  app_internal_web_controller_chat_handler_handler *self_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  psVar1 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__chat_handler_handler_____Struct_type.Type);
  psVar1->F = (uintptr)app_internal_web_controller_chat_handler___handler__CompletionsEvaluate_func1
  ;
  psVar1->X0 = self;
  return (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)psVar1;
}

