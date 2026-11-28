// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2  (FUNC-0xe1cf00, entry 0xe1cf00)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2(void)
   Golang function info: {@address 021e9600 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3621
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).getCompletionTraceLogData.func2() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__getCompletionTraceLogData_func2
               (struct___F_uintptr__X0_func_string___X1_string__ *_context)

{
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  undefined1 auStackY_98 [128];
  string in_stack_ffffffffffffffe8;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) &&
     ((CURRENT_G._panic)->argp == &uStack0000000000000008)) {
    (CURRENT_G._panic)->argp = auStackY_98 + 0x80;
  }
  (*_context->X0->F)((func_string_ *)(_context->X1).str,in_stack_ffffffffffffffe8);
  return;
}

