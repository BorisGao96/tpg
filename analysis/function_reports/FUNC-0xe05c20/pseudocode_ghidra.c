// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func8  (FUNC-0xe05c20, entry 0xe05c20)


/* WARNING: Removing unreachable block (ram,0x00e05cf9) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func8(void)
   Golang function info: {@address 021e8d60 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1651
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func8() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionStream_func8
               (struct___F_uintptr__X0__error__X1__int__X2__chat_service_service__X3__core_context__X4__sync_Map__X5__chat_service_CompletionsParam__X6_chan_struct_____X7_chan__sse_Event__X8_chan_struct_____
                *_context)

{
  app_internal_web_service_chat_service_service *self;
  error_itab *self_00;
  error_itab *extraout_RAX;
  multireturn_error_int_ mVar1;
  undefined1 local_1b0 [120];
  undefined1 local_138 [271];
  undefined1 local_29;
  chan_struct___ local_28;
  error *local_20;
  int *local_18;
  undefined **local_10;
  
                    /* Unresolved local var: error * &tmpErrSafeModel@[???]
                       Unresolved local var: int * &tmpErrCodeSafeModel@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.context *
                       c@[???]
                       Unresolved local var: sync.Map * &dispatchMap@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &params@[???]
                       Unresolved local var: chan_struct_{} replySigSafe@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanSafe@[???]
                       Unresolved local var: chan_struct_{} replySigSafeError@[???] */
  while (local_138 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_20 = _context->X0;
  self = _context->X2;
  local_18 = _context->X1;
  local_28 = _context->X8;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__doProcessQuestionStream_func8_1_019c0a20
  ;
  local_29 = 1;
  runtime::runtime_duffcopy_0047461a(local_1b0,&(_context->X5->Model).len);
  mVar1 = app_internal_web_service_chat_service___service__processModelGenerate(self);
  self_00 = mVar1.~r0.tab;
  local_20->tab = self_00;
  local_20->data = mVar1.~r0.data;
  *local_18 = mVar1.~r1;
  if (local_20->tab != (error_itab *)0x0) {
    runtime::runtime_chansend1(local_28,&local_29);
    self_00 = extraout_RAX;
  }
  local_29 = 0;
  app_internal_web_service_chat_service___service__doProcessQuestionStream_func8_1(self_00);
  return;
}

