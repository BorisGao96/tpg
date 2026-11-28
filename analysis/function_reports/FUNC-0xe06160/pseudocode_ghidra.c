// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func3  (FUNC-0xe06160, entry 0xe06160)


/* WARNING: Removing unreachable block (ram,0x00e06300) */
/* WARNING: Removing unreachable block (ram,0x00e06342) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func3(void)
   Golang function info: {@address 021e8ed0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1533
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func3() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionStream_func3
               (struct___F_uintptr__X0__sync_Map__X1_bool__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__chat_service_CompletionsParam__X7_chan_struct_____X8_chan__sse_Event__X9__chat_service_ErrorInfoStr__
                *_context)

{
  unsafe_Pointer pvVar1;
  int *self;
  multireturn_error_int_ mVar2;
  interface___ iVar3;
  interface___ iVar4;
  multireturn_interface____bool_ mVar5;
  undefined1 local_1e0 [120];
  undefined1 local_168 [269];
  char local_5b;
  char local_5a;
  undefined1 local_59;
  app_internal_web_service_chat_service_service *local_58;
  chan_struct___ local_50;
  chan__sse_Event local_48;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_context *local_40;
  error *local_38;
  int *local_30;
  app_internal_web_service_chat_service_CompletionsParam *local_28;
  app_internal_web_service_chat_service_ErrorInfoStr *local_20;
  sync_Map *local_18;
  undefined **local_10;
  
                    /* Unresolved local var: sync.Map * &dispatchMap@[???]
                       Unresolved local var: error * &tmpErrModel@[???]
                       Unresolved local var: int * &tmpErrCodeModel@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.context *
                       c@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &params@[???]
                       Unresolved local var: chan_struct_{} replySig@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChan@[???]
                       Unresolved local var: app/internal/web/service/chat_service.ErrorInfoStr *
                       &errorInfo@[???] */
  while (local_168 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_18 = _context->X0;
  local_58 = _context->X4;
  local_50 = _context->X7;
  local_38 = _context->X2;
  local_28 = _context->X6;
  local_30 = _context->X3;
  local_20 = _context->X9;
  local_40 = _context->X5;
  local_48 = _context->X8;
  local_5a = _context->X1;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__doProcessQuestionStream_func3_1_019c09f8
  ;
  local_59 = 1;
  do {
    do {
                    /* Unresolved local var: bool isVectorNotHit@[???]
                       Unresolved local var: bool isRiskQuestionNotHit@[???] */
      time::time_Sleep(10000000);
      iVar3.data = &gostr_2_2;
      iVar3.tab = (interface____itab *)&string___String_type;
      mVar5 = sync::sync___Map__Load(local_18,iVar3);
      local_5b = mVar5.~r1;
      iVar4.data = &gostr_3_3;
      iVar4.tab = (interface____itab *)&string___String_type;
      mVar5 = sync::sync___Map__Load(local_18,iVar4);
    } while (local_5a == '\0');
  } while ((local_5b == '\0') || (mVar5.~r1 == false));
  runtime::runtime_duffcopy_0047461a(local_1e0,&(local_28->Model).len);
  mVar2 = app_internal_web_service_chat_service___service__processModelGenerate(local_58);
  local_38->tab = mVar2.~r0.tab;
  local_38->data = mVar2.~r0.data;
  *local_30 = mVar2.~r1;
  self = local_30;
  if (local_38->tab != (error_itab *)0x0) {
    pvVar1 = local_38->data;
    (local_20->Error).tab = local_38->tab;
    (local_20->Error).data = pvVar1;
    self = (int *)*local_30;
    local_20->ErrorCode = (int)self;
  }
  local_59 = 0;
  app_internal_web_service_chat_service___service__doProcessQuestionStream_func3_1(self);
  return;
}

