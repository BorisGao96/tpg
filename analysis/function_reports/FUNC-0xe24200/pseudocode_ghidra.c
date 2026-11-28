// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func2  (FUNC-0xe24200, entry 0xe24200)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func2(void)
   Golang function info: {@address 021e9a38 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4277
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func2()
   ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream_func2
               (struct___F_uintptr__X0_func_int___X1_int__ *_context)

{
  func_int__F *pfVar1;
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  undefined1 auStack_10 [8];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) &&
     ((CURRENT_G._panic)->argp == &uStack0000000000000008)) {
    (CURRENT_G._panic)->argp = auStack_10;
  }
  pfVar1 = _context->X0->F;
  (*pfVar1)((func_int_ *)_context->X1,(int)pfVar1);
  return;
}

