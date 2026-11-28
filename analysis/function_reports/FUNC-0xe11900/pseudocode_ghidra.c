// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func3  (FUNC-0xe11900, entry 0xe11900)


/* WARNING: Removing unreachable block (ram,0x00e11ab6) */
/* WARNING: Removing unreachable block (ram,0x00e11a90) */
/* WARNING: Removing unreachable block (ram,0x00e11af6) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func3(void)
   Golang function info: {@address 021e9158 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2496
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func3() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func3
               (struct___F_uintptr__X0__sync_Map__X1_bool__X2__json_RawMessage__X3__error__X4__int__X5__chat_service_service__X6__core_context__X7__chat_service_CompletionsParam__X8__chat_service_ErrorInfoStr__
                *_context)

{
  unsafe_Pointer pvVar1;
  error *self;
  multireturn_encoding_json_RawMessage_error_int_ mVar2;
  interface___ iVar3;
  interface___ iVar4;
  multireturn_interface____bool_ mVar5;
  undefined1 local_1c8 [120];
  undefined1 local_150 [253];
  char local_53;
  char local_52;
  undefined1 local_51;
  app_internal_web_service_chat_service_service *local_50;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_context *local_48;
  error *local_40;
  int *local_38;
  encoding_json_RawMessage *local_30;
  app_internal_web_service_chat_service_CompletionsParam *local_28;
  app_internal_web_service_chat_service_ErrorInfoStr *local_20;
  sync_Map *local_18;
  undefined **local_10;
  
                    /* Unresolved local var: sync.Map * &dispatchMap@[???]
                       Unresolved local var: encoding/json.RawMessage * &reply@[???]
                       Unresolved local var: error * &tmpErrModel@[???]
                       Unresolved local var: int * &tmpErrCodeModel@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.context *
                       c@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &params@[???]
                       Unresolved local var: app/internal/web/service/chat_service.ErrorInfoStr *
                       &errorInfo@[???] */
  while (local_150 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_18 = _context->X0;
  local_38 = _context->X4;
  local_28 = _context->X7;
  local_40 = _context->X3;
  local_48 = _context->X6;
  local_30 = _context->X2;
  local_20 = _context->X8;
  local_50 = _context->X5;
  local_52 = _context->X1;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func3_1_019c09e0
  ;
  local_51 = 1;
  do {
    do {
                    /* Unresolved local var: bool isVectorNotHit@[???]
                       Unresolved local var: bool isRiskQuestionNotHit@[???] */
      time::time_Sleep(10000000);
      iVar3.data = &gostr_2_2;
      iVar3.tab = (interface____itab *)&string___String_type;
      mVar5 = sync::sync___Map__Load(local_18,iVar3);
      local_53 = mVar5.~r1;
      iVar4.data = &gostr_3_3;
      iVar4.tab = (interface____itab *)&string___String_type;
      mVar5 = sync::sync___Map__Load(local_18,iVar4);
    } while (local_52 == '\0');
  } while ((local_53 == '\0') || (mVar5.~r1 == false));
  runtime::runtime_duffcopy_0047461a(local_1c8,&(local_28->Model).len);
  mVar2 = app_internal_web_service_chat_service___service__processModelGenerateNotStream(local_50);
  local_30->len = mVar2.~r0.len;
  local_30->cap = mVar2.~r0.cap;
  local_30->array = mVar2.~r0.array;
  local_40->tab = mVar2.~r1.tab;
  local_40->data = mVar2.~r1.data;
  *local_38 = mVar2.~r2;
  self = local_40;
  if (local_40->tab != (error_itab *)0x0) {
    pvVar1 = local_40->data;
    (local_20->Error).tab = local_40->tab;
    (local_20->Error).data = pvVar1;
    self = (error *)*local_38;
    local_20->ErrorCode = (int)self;
  }
  local_51 = 0;
  app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func3_1(self);
  return;
}

