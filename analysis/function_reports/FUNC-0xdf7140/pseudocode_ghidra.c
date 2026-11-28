// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEvaluate.func1  (FUNC-0xdf7140, entry 0xdf7140)


/* WARNING: Removing unreachable block (ram,0x00df76d5) */
/* WARNING: Removing unreachable block (ram,0x00df782f) */
/* WARNING: Removing unreachable block (ram,0x00df72c8) */
/* WARNING: Removing unreachable block (ram,0x00df7282) */
/* WARNING: Removing unreachable block (ram,0x00df74f4) */
/* WARNING: Removing unreachable block (ram,0x00df76b0) */
/* WARNING: Removing unreachable block (ram,0x00df7783) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).CompletionsEvaluate.func1(void)
   Golang function info: {@address 021e86f8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:468
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).CompletionsEvaluate.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__CompletionsEvaluate_func1
               (struct___F_uintptr__X0_core_Context__X1__chat_service_CompletionsEvaluateParam__X2__chat_service_service__X3_string__
                *_context)

{
  bool bVar1;
  uint32 uVar2;
  undefined8 *puVar3;
  void *self;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar4;
  uint8 *puVar5;
  unsafe_Pointer pvVar6;
  app_pkg_r3labs_sse_Event *paVar7;
  void *self_00;
  undefined7 extraout_var;
  void *self_01;
  void *extraout_RAX;
  char *pcVar8;
  char *pcVar9;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
  *paVar10;
  char *pcVar11;
  internal_abi_Type *piVar12;
  runtime_mapextra *prVar13;
  string val;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string val_00;
  any v;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  string sVar15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var16;
  __uint8 _Var17;
  multireturn___byte_error_ mVar18;
  multireturn_string_error_int_ mVar19;
  multireturn_string_string_error_int_ mVar20;
  string sVar21;
  string s;
  string sVar22;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar23;
  __interface___ _Var24;
  undefined1 auStackY_4c0 [128];
  string in_stack_fffffffffffffbc0;
  interface___ in_stack_fffffffffffffbd0;
  undefined1 local_3c0 [120];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message local_348;
  char *local_2d8;
  app_internal_web_service_chat_service_service *local_2d0;
  uint8 *local_2c8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_2c0;
  unsafe_Pointer local_2b8;
  go_uber_org_zap_SugaredLogger *local_2b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_2a8) [1];
  uint8 *local_2a0;
  uint8 *local_288;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
  *local_280;
  app_internal_web_service_chat_service_CompletionsEvaluateParam *local_278;
  internal_abi_Type *local_270;
  runtime_mapextra *prStack_268;
  undefined1 local_260 [12];
  uint32 uStack_254;
  internal_abi_Type *local_250;
  runtime_mapextra *prStack_248;
  internal_abi_Type *local_240;
  runtime_mapextra *prStack_238;
  undefined8 local_230;
  undefined8 local_228;
  internal_abi_Type *local_220;
  unsafe_Pointer local_218;
  undefined1 local_1e0 [32];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_1c0) [1];
  undefined8 local_1b8;
  undefined8 local_1b0;
  int local_1a8;
  uint8 *local_1a0;
  char *local_198;
  char *local_190;
  int local_188;
  undefined1 local_150 [48];
  undefined1 local_120 [272];
  undefined **local_10;
  
  piVar12 = (internal_abi_Type *)0x0;
  prVar13 = (runtime_mapextra *)0x0;
                    /* Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvaluateParam * &param@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: string streamId@[???] */
  while (local_3c0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_278 = _context->X1;
  local_348.FunctionCall.len = (int)(_context->X0).tab;
  local_2b8 = (_context->X0).data;
  local_2d0 = _context->X2;
  local_2d8 = (_context->X3).str;
  local_348.Role.len = (_context->X3).len;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__CompletionsEvaluate_func1_1_019c09b8
  ;
  local_348.Role.str._7_1_ = 1;
  bVar1 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)_context->X0,
                     *local_278->ContentFilter);
  if (bVar1) {
                    /* Unresolved local var: map[string]string sendTypeMap@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messsages@[???]
                       Unresolved local var: string hitStrategy@[???]
                       Unresolved local var: error err@[???] */
    local_260._0_8_ = piVar12;
    unique0x100008a7 = prVar13;
    local_250 = piVar12;
    prStack_248 = prVar13;
    local_240 = piVar12;
    prStack_238 = prVar13;
    runtime::runtime_duffzero_0047434b(local_150);
    local_250 = (internal_abi_Type *)local_120;
    uVar2 = runtime::runtime_fastrand();
    uStack_254 = uVar2;
    sVar15.len = 4;
    sVar15.str = "USER";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_260,sVar15);
    puVar3[1] = 4;
    *puVar3 = "user";
    s.len = 3;
    s.str = "BOT";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_260,s);
    puVar3[1] = 6;
    *puVar3 = &DAT_010f2512;
    paVar10 = (local_278->Messages).array;
    local_348.ToolCallId.len = (local_278->Messages).len;
    pcVar8 = (char *)0x0;
    paVar4 = &local_348;
    pcVar9 = (char *)0x0;
    pcVar11 = (char *)0x0;
    while ((int)pcVar11 < local_348.ToolCallId.len) {
      sVar15 = paVar10->SenderType;
      local_288 = (uint8 *)(paVar10->Text).str;
      local_348.ToolCalls.cap = (paVar10->Text).len;
      local_348.Name.str = pcVar9;
      local_348.Name.len = (int)pcVar8;
      local_348.ToolCallId.str = pcVar11;
      local_2c0 = paVar4;
      local_280 = paVar10;
      runtime::runtime_duffzero_00474386(&local_240);
      puVar3 = runtime::runtime_mapaccess1_faststr
                         (&map_string_string___Map_type,(runtime_hmap *)local_260,sVar15);
      local_348.ToolCalls.len = (int)(local_348.Name.str + 1);
      local_230 = *puVar3;
      local_228 = puVar3[1];
      val.len = local_348.ToolCalls.cap;
      val.str = (char *)local_288;
      local_218 = runtime::runtime_convTstring(val);
      local_220 = &string___String_type;
      if ((uint)local_348.Name.len < (uint)local_348.ToolCalls.len) {
        _Var16 = runtime::runtime_growslice
                           (local_2c0,local_348.ToolCalls.len,local_348.Name.len,1,
                            &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                             .Type);
        pcVar8 = (char *)_Var16.cap;
        pcVar9 = (char *)_Var16.len;
        paVar4 = _Var16.array;
      }
      else {
        paVar4 = local_2c0;
        pcVar8 = (char *)local_348.Name.len;
        pcVar9 = (char *)local_348.ToolCalls.len;
      }
      runtime::runtime_duffcopy_004746de(paVar4 + (int)(pcVar9 + -1),&local_230);
      paVar10 = local_280 + 1;
      pcVar11 = local_348.ToolCallId.str + 1;
    }
    mVar20 = app_internal_web_service_chat_service___service__processSensitiveQuestionNew(local_2d0)
    ;
    local_348.FunctionCall.array = (uint8 *)mVar20.~r3;
    puVar5 = mVar20.~r0.str;
    if (mVar20.~r2.tab != (runtime_itab *)0x0) {
      ctx.data = local_2b8;
      ctx.tab = (runtime_itab *)local_348.FunctionCall.len;
      bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
      self_01 = (void *)CONCAT71(extraout_var,bVar1);
      if (!bVar1) {
        sVar15 = strconv::strconv_FormatInt((int64)local_348.FunctionCall.array,10);
        runtime::runtime_convTstring(sVar15);
        (**(Set **)(local_348.FunctionCall.len + 0x170))
                  (local_2b8,in_stack_fffffffffffffbc0,in_stack_fffffffffffffbd0);
        (**(Set **)(local_348.FunctionCall.len + 0x170))
                  (local_2b8,in_stack_fffffffffffffbc0,in_stack_fffffffffffffbd0);
        _Var17 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           ((int)local_348.FunctionCall.array);
        sVar15 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var17.array,_Var17.len);
        runtime::runtime_convTstring(sVar15);
        (**(Set **)(local_348.FunctionCall.len + 0x170))
                  (local_2b8,in_stack_fffffffffffffbc0,in_stack_fffffffffffffbd0);
        c_01.data = local_2b8;
        c_01.tab = (runtime_itab *)local_348.FunctionCall.len;
        local_2b0 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
        sVar14 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (local_2d0);
        local_270 = piVar12;
        prStack_268 = prVar13;
        prStack_268 = runtime::runtime_convTstring((string)sVar14);
        local_270 = &string___String_type;
        _Var24.len = 1;
        _Var24.array = (interface___ *)&local_270;
        _Var24.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_2b0,_Var24);
        self_01 = extraout_RAX;
      }
      local_348.Role.str._7_1_ = 0;
      app_internal_web_service_chat_service___service__CompletionsEvaluate_func1_1(self_01);
      return;
    }
    if (((mVar20.~r0.len == 6) && (*(sdword *)puVar5 == 0x656a6572)) &&
       (*(short *)(puVar5 + 4) == 0x7463)) {
      c.data = local_2b8;
      c.tab = (runtime_itab *)local_348.FunctionCall.len;
                    /* Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       reply@[???] */
      local_348.ToolCallId.len = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c);
      c_00.data = local_2b8;
      c_00.tab = (runtime_itab *)local_348.FunctionCall.len;
      sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_00);
      local_348.ToolCallId.str = (char *)sVar14.len;
      local_288 = sVar14.str;
      sVar14 = app/internal/web/repository/api_repo/sensitive_word_repo::
               app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                         ();
      local_348.ToolCalls.cap = sVar14.len;
      local_2a0 = sVar14.str;
      runtime::runtime_duffzero_00474374(local_1e0);
      local_190 = (local_278->Model).str;
      local_188 = (local_278->Model).len;
      local_1a8 = local_348.ToolCallId.len;
      local_1a0 = local_288;
      local_198 = local_348.ToolCallId.str;
      local_2a8 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices___Array_type
                              .Type);
      val_00.len = local_348.ToolCalls.cap;
      val_00.str = (char *)local_2a0;
      pvVar6 = runtime::runtime_convTstring(val_00);
      (*local_2a8)[0].Delta.Content.tab = (interface____itab *)&string___String_type;
      (*local_2a8)[0].Delta.Content.data = pvVar6;
      (*local_2a8)[0].FinishReason.len = 0xe;
      (*local_2a8)[0].FinishReason.str = "content_filter";
      local_1c0 = local_2a8;
      local_1b8 = 1;
      local_1b0 = 1;
      pvVar6 = runtime::runtime_convT
                         (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                           .Type,&local_1c0);
      v.data = pvVar6;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
      ;
      mVar18 = encoding/json::encoding_json_Marshal(v);
      local_348.Content.data = mVar18.~r0.cap;
      local_348.Content.tab = mVar18.~r0.len;
      local_2c8 = mVar18.~r0.array;
      paVar7 = runtime::runtime_newobject
                         (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
      (paVar7->Data).len = (int)local_348.Content.tab;
      (paVar7->Data).cap = (int)local_348.Content.data;
      (paVar7->Data).array = local_2c8;
      sVar22.len = local_348.Role.len;
      sVar22.str = local_2d8;
      app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish(local_2d0->es,sVar22,paVar7);
      local_348.Role.str._7_1_ = 0;
      app_internal_web_service_chat_service___service__CompletionsEvaluate_func1_1(self_00);
      return;
    }
    if (((mVar20.~r0.len == 10) && (*(int *)puVar5 == 0x646f6d5f65666173)) &&
       (*(short *)(puVar5 + 8) == 0x6c65)) {
      sVar21.len = 6;
      sVar21.str = "zhinao";
      vVar23.data = local_2b8;
      vVar23.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                   local_348.FunctionCall.len;
      mVar19 = app_internal_web_service_chat_service___service__getModelRedirect
                         (local_2d0,vVar23,sVar21);
      (local_278->Model).len = mVar19.~r0.len;
      (local_278->Model).str = mVar19.~r0.str;
    }
  }
  runtime::runtime_duffcopy_0047468a(auStackY_4c0 + 0x80,local_278);
  app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate(local_2d0);
  local_348.Role.str._7_1_ = 0;
  app_internal_web_service_chat_service___service__CompletionsEvaluate_func1_1(self);
  return;
}

