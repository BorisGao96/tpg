// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func6  (FUNC-0xe05de0, entry 0xe05de0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func6(void)
   Golang function info: {@address 021e8df0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1615
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func6() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionStream_func6
               (struct___F_uintptr__X0__chat_service_service__X1_core_Context__ *_context)

{
  void *self;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       cReq@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  app_internal_web_service_chat_service___service__streamServerRun(_context->X0);
  app_internal_web_service_chat_service___service__doProcessQuestionStream_func6_1(self);
  return;
}

