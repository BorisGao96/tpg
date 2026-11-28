// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEval.func1  (FUNC-0xdf82c0, entry 0xdf82c0)


/* WARNING: Removing unreachable block (ram,0x00df8835) */
/* WARNING: Removing unreachable block (ram,0x00df898b) */
/* WARNING: Removing unreachable block (ram,0x00df8428) */
/* WARNING: Removing unreachable block (ram,0x00df83e2) */
/* WARNING: Removing unreachable block (ram,0x00df864d) */
/* WARNING: Removing unreachable block (ram,0x00df8810) */
/* WARNING: Removing unreachable block (ram,0x00df88e0) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).CompletionsEval.func1(void)
   Golang function info: {@address 021e87a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:560
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).CompletionsEval.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__CompletionsEval_func1
               (struct___F_uintptr__X0_core_Context__X1__chat_service_CompletionsEvalParam__X2__chat_service_service__X3_string__
                *_context)

{
  string sVar1;
  string sVar2;
  string sVar3;
  interface___ iVar4;
  interface___ iVar5;
  interface___ iVar6;
  bool bVar7;
  uint32 uVar8;
  undefined8 *puVar9;
  void *self;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar10;
  uint8 *puVar11;
  unsafe_Pointer pvVar12;
  app_pkg_r3labs_sse_Event *paVar13;
  void *self_00;
  undefined7 extraout_var;
  void *self_01;
  void *extraout_RAX;
  uint8 *puVar14;
  uint8 *puVar15;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *src;
  int iVar16;
  internal_abi_Type *piVar17;
  runtime_mapextra *prVar18;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar19;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string val;
  any v;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  string sVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var21;
  __uint8 _Var22;
  multireturn___byte_error_ mVar23;
  multireturn_string_error_int_ mVar24;
  multireturn_string_string_error_int_ mVar25;
  string sVar26;
  string s;
  string sVar27;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar28;
  __interface___ _Var29;
  char *in_stack_fffffffffffffbf0;
  int in_stack_fffffffffffffbf8;
  interface____itab *in_stack_fffffffffffffc00;
  unsafe_Pointer in_stack_fffffffffffffc08;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message local_3a8;
  uint8 *local_338;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_330;
  unsafe_Pointer local_328;
  go_uber_org_zap_SugaredLogger *local_320;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_318) [1];
  uint8 *local_310;
  uint8 *local_308;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_2f0;
  app_internal_web_service_chat_service_CompletionsEvalParam *local_2e8;
  internal_abi_Type *local_2e0;
  runtime_mapextra *prStack_2d8;
  undefined1 local_2d0 [12];
  uint32 uStack_2c4;
  internal_abi_Type *local_2c0;
  runtime_mapextra *prStack_2b8;
  internal_abi_Type *local_2b0;
  runtime_mapextra *prStack_2a8;
  string local_2a0;
  undefined8 local_290;
  undefined8 local_288;
  undefined1 local_240 [16];
  undefined8 local_230;
  undefined8 local_228;
  undefined8 local_220;
  undefined8 local_218;
  undefined1 local_1e0 [32];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_1c0) [1];
  undefined8 local_1b8;
  undefined8 local_1b0;
  int local_1a8;
  uint8 *local_1a0;
  int local_198;
  char *local_190;
  int local_188;
  undefined1 local_150 [48];
  undefined1 local_120 [272];
  undefined **local_10;
  
  piVar17 = (internal_abi_Type *)0x0;
  prVar18 = (runtime_mapextra *)0x0;
                    /* Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvalParam * &param@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: string streamId@[???] */
  while (&local_3a8.Content.data <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_2e8 = _context->X1;
  local_3a8.FunctionCall.len = (int)(_context->X0).tab;
  local_328 = (_context->X0).data;
  local_3a8.ToolCallId.len = (int)_context->X2;
  local_3a8.ToolCallId.str = (_context->X3).str;
  local_3a8.Role.len = (_context->X3).len;
  local_10 = &PTR_app_internal_web_service_chat_service___service__CompletionsEval_func1_1_019c09b0;
  local_3a8.Role.str._7_1_ = 1;
  bVar7 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)_context->X0,
                     *local_2e8->ContentFilter);
  if (bVar7) {
                    /* Unresolved local var: map[string]string sendTypeMap@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messsages@[???]
                       Unresolved local var: string hitStrategy@[???]
                       Unresolved local var: error err@[???] */
    local_2d0._0_8_ = piVar17;
    unique0x100009d6 = prVar18;
    local_2c0 = piVar17;
    prStack_2b8 = prVar18;
    local_2b0 = piVar17;
    prStack_2a8 = prVar18;
    runtime::runtime_duffzero_0047434b(local_150);
    local_2c0 = (internal_abi_Type *)local_120;
    uVar8 = runtime::runtime_fastrand();
    uStack_2c4 = uVar8;
    sVar20.len = 4;
    sVar20.str = "user";
    puVar9 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_2d0,sVar20);
    puVar9[1] = 4;
    *puVar9 = "user";
    s.len = 5;
    s.str = "model";
    puVar9 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_2d0,s);
    puVar9[1] = 6;
    *puVar9 = &DAT_010f2512;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
    src = (local_2e8->Dialogue).array;
    local_3a8.ToolCalls.cap = (local_2e8->Dialogue).len;
    puVar14 = (uint8 *)0x0;
    paVar10 = &local_3a8;
    puVar15 = (uint8 *)0x0;
    iVar16 = 0;
    while (iVar16 < local_3a8.ToolCalls.cap) {
      local_3a8.Name.len = (int)puVar14;
      local_3a8.ToolCalls.len = iVar16;
      local_330 = paVar10;
      local_2f0 = src;
      runtime::runtime_duffcopy_004746de(&local_2a0,src);
      runtime::runtime_duffzero_00474386(local_240);
      local_3a8.ToolCalls.array = puVar15 + 1;
      puVar9 = runtime::runtime_mapaccess1_faststr
                         (&map_string_string___Map_type,(runtime_hmap *)local_2d0,local_2a0);
      local_228 = puVar9[1];
      local_230 = *puVar9;
      local_220 = local_290;
      local_218 = local_288;
      if ((uint)local_3a8.Name.len < local_3a8.ToolCalls.array) {
        _Var21 = runtime::runtime_growslice
                           (local_330,(int)local_3a8.ToolCalls.array,local_3a8.Name.len,1,
                            &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                             .Type);
        puVar14 = (uint8 *)_Var21.cap;
        puVar15 = (uint8 *)_Var21.len;
        paVar10 = _Var21.array;
      }
      else {
        paVar10 = local_330;
        puVar14 = (uint8 *)local_3a8.Name.len;
        puVar15 = local_3a8.ToolCalls.array;
      }
      runtime::runtime_duffcopy_004746de(paVar10 + (int)(puVar15 + -1),&local_230);
      src = local_2f0 + 1;
      iVar16 = local_3a8.ToolCalls.len + 1;
    }
    mVar25 = app_internal_web_service_chat_service___service__processSensitiveQuestionNew
                       ((app_internal_web_service_chat_service_service *)local_3a8.ToolCallId.len);
    local_3a8.FunctionCall.array = (uint8 *)mVar25.~r3;
    puVar11 = mVar25.~r0.str;
    if (mVar25.~r2.tab != (runtime_itab *)0x0) {
      ctx.data = local_328;
      ctx.tab = (runtime_itab *)local_3a8.FunctionCall.len;
      bVar7 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
      self_01 = (void *)CONCAT71(extraout_var,bVar7);
      if (!bVar7) {
        sVar20 = strconv::strconv_FormatInt((int64)local_3a8.FunctionCall.array,10);
        runtime::runtime_convTstring(sVar20);
        sVar1.len = in_stack_fffffffffffffbf8;
        sVar1.str = in_stack_fffffffffffffbf0;
        iVar4.data = in_stack_fffffffffffffc08;
        iVar4.tab = in_stack_fffffffffffffc00;
        (**(Set **)(local_3a8.FunctionCall.len + 0x170))(local_328,sVar1,iVar4);
        sVar2.len = in_stack_fffffffffffffbf8;
        sVar2.str = in_stack_fffffffffffffbf0;
        iVar5.data = in_stack_fffffffffffffc08;
        iVar5.tab = in_stack_fffffffffffffc00;
        (**(Set **)(local_3a8.FunctionCall.len + 0x170))(local_328,sVar2,iVar5);
        _Var22 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           ((int)local_3a8.FunctionCall.array);
        sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var22.array,_Var22.len);
        runtime::runtime_convTstring(sVar20);
        sVar3.len = in_stack_fffffffffffffbf8;
        sVar3.str = in_stack_fffffffffffffbf0;
        iVar6.data = in_stack_fffffffffffffc08;
        iVar6.tab = in_stack_fffffffffffffc00;
        (**(Set **)(local_3a8.FunctionCall.len + 0x170))(local_328,sVar3,iVar6);
        c_01.data = local_328;
        c_01.tab = (runtime_itab *)local_3a8.FunctionCall.len;
        local_320 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
        sVar19 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           ((app_internal_web_service_chat_service_service *)
                            local_3a8.ToolCallId.len);
        local_2e0 = piVar17;
        prStack_2d8 = prVar18;
        prStack_2d8 = runtime::runtime_convTstring((string)sVar19);
        local_2e0 = &string___String_type;
        _Var29.len = 1;
        _Var29.array = (interface___ *)&local_2e0;
        _Var29.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_320,_Var29);
        self_01 = extraout_RAX;
      }
      local_3a8.Role.str._7_1_ = 0;
      app_internal_web_service_chat_service___service__CompletionsEval_func1_1(self_01);
      return;
    }
    if (((mVar25.~r0.len == 6) && (*(sdword *)puVar11 == 0x656a6572)) &&
       (*(short *)(puVar11 + 4) == 0x7463)) {
      c.data = local_328;
      c.tab = (runtime_itab *)local_3a8.FunctionCall.len;
                    /* Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       reply@[???] */
      local_3a8.ToolCalls.cap = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c);
      c_00.data = local_328;
      c_00.tab = (runtime_itab *)local_3a8.FunctionCall.len;
      sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_00);
      local_3a8.ToolCalls.len = sVar19.len;
      local_308 = sVar19.str;
      sVar19 = app/internal/web/repository/api_repo/sensitive_word_repo::
               app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                         ();
      local_3a8.ToolCalls.array = (uint8 *)sVar19.len;
      local_310 = sVar19.str;
      runtime::runtime_duffzero_00474374(local_1e0);
      local_190 = (local_2e8->Model).str;
      local_188 = (local_2e8->Model).len;
      local_1a8 = local_3a8.ToolCalls.cap;
      local_1a0 = local_308;
      local_198 = local_3a8.ToolCalls.len;
      local_318 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices___Array_type
                              .Type);
      val.len = (int)local_3a8.ToolCalls.array;
      val.str = (char *)local_310;
      pvVar12 = runtime::runtime_convTstring(val);
      (*local_318)[0].Delta.Content.tab = (interface____itab *)&string___String_type;
      (*local_318)[0].Delta.Content.data = pvVar12;
      (*local_318)[0].FinishReason.len = 0xe;
      (*local_318)[0].FinishReason.str = "content_filter";
      local_1c0 = local_318;
      local_1b8 = 1;
      local_1b0 = 1;
      pvVar12 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                            .Type,&local_1c0);
      v.data = pvVar12;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
      ;
      mVar23 = encoding/json::encoding_json_Marshal(v);
      local_3a8.Content.data = mVar23.~r0.cap;
      local_3a8.Content.tab = mVar23.~r0.len;
      local_338 = mVar23.~r0.array;
      paVar13 = runtime::runtime_newobject
                          (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
      (paVar13->Data).len = (int)local_3a8.Content.tab;
      (paVar13->Data).cap = (int)local_3a8.Content.data;
      (paVar13->Data).array = local_338;
      sVar27.len = local_3a8.Role.len;
      sVar27.str = local_3a8.ToolCallId.str;
      app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                (*(app_pkg_r3labs_sse_Server **)(local_3a8.ToolCallId.len + 0x10),sVar27,paVar13);
      local_3a8.Role.str._7_1_ = 0;
      app_internal_web_service_chat_service___service__CompletionsEval_func1_1(self_00);
      return;
    }
    if (((mVar25.~r0.len == 10) && (*(int *)puVar11 == 0x646f6d5f65666173)) &&
       (*(short *)(puVar11 + 8) == 0x6c65)) {
      sVar26.len = 0x1f;
      sVar26.str = "360gpt-turbo-32k-responsibility";
      vVar28.data = local_328;
      vVar28.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                   local_3a8.FunctionCall.len;
      mVar24 = app_internal_web_service_chat_service___service__getModelRedirect
                         ((app_internal_web_service_chat_service_service *)local_3a8.ToolCallId.len,
                          vVar28,sVar26);
      (local_2e8->Model).len = mVar24.~r0.len;
      (local_2e8->Model).str = mVar24.~r0.str;
    }
  }
  app_internal_web_service_chat_service___service__doProcessQuestionForEval
            ((app_internal_web_service_chat_service_service *)local_3a8.ToolCallId.len);
  local_3a8.Role.str._7_1_ = 0;
  app_internal_web_service_chat_service___service__CompletionsEval_func1_1(self);
  return;
}

