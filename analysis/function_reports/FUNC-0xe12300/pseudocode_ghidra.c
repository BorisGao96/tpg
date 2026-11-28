// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEvaluate  (FUNC-0xe12300, entry 0xe12300)


/* WARNING: Removing unreachable block (ram,0x00e12488) */
/* WARNING: Removing unreachable block (ram,0x00e12442) */
/* WARNING: Removing unreachable block (ram,0x00e127f1) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEvaluate(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsEvaluateParam params, encoding/json.RawMessage
   ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021e9240 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2570
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEvaluate(8, struct?
   {8, 8}) ???
   Golang signature [from_rtti_method]: func (*service)
   doProcessQuestionNotStreamForEvaluate(core.Context, chat_service.CompletionsEvaluateParam)
   (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__doProcessQuestionNotStreamForEvaluate
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsEvaluateParam param_3)

{
  uint32 uVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  internal_abi_Type *piVar6;
  string s;
  app_internal_web_service_chat_service_CompletionsEvaluateParam aVar7;
  bool bVar8;
  uint32 uVar11;
  char cVar9;
  bool bVar10;
  undefined8 *puVar12;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar13;
  uint8 *puVar14;
  unsafe_Pointer pvVar15;
  int iVar16;
  go_uber_org_zap_SugaredLogger *self_00;
  int iVar17;
  void *self_01;
  uint8 *puVar18;
  char *pcVar19;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
  *paVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar21;
  uint8 *puVar22;
  undefined8 extraout_R9;
  int iVar23;
  int64 extraout_R10;
  runtime_hmap *h;
  internal_abi_Type *piVar24;
  runtime_mapextra *prVar25;
  string val;
  any v;
  string sVar26;
  string val_00;
  string val_01;
  string sVar27;
  string val_02;
  any v_00;
  any v_01;
  string a0;
  string sVar28;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var29;
  __byte data;
  __uint8 _Var30;
  multireturn___byte_error_ mVar31;
  multireturn_string_error_int_ mVar32;
  multireturn_encoding_json_RawMessage_error_int_ mVar33;
  multireturn_encoding_json_RawMessage_error_int_ mVar34;
  multireturn_encoding_json_RawMessage_error_int_ mVar35;
  multireturn_encoding_json_RawMessage_error_int_ mVar36;
  multireturn_encoding_json_RawMessage_error_int_ mVar37;
  multireturn_encoding_json_RawMessage_error_int_ mVar38;
  multireturn_encoding_json_RawMessage_error_int_ mVar39;
  multireturn_encoding_json_RawMessage_error_int_ mVar40;
  multireturn_string_string_error_int_ mVar41;
  string sVar42;
  any v_02;
  string a0_00;
  __interface___ _Var43;
  __interface___ _Var44;
  __interface___ _Var45;
  __interface___ _Var46;
  __interface___ _Var47;
  __interface___ _Var48;
  __interface___ _Var49;
  __interface___ _Var50;
  __interface___ _Var51;
  string s_00;
  string substr;
  multireturn_bool_bool_encoding_json_RawMessage_error_int_ mVar52;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 auStackY_5e0 [128];
  string in_stack_fffffffffffffaa0;
  string in_stack_fffffffffffffab0;
  encoding_json_RawMessage in_stack_fffffffffffffac0;
  undefined1 in_stack_fffffffffffffad8 [152];
  undefined1 auStack_48e [22];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message local_478;
  runtime_itab *local_408;
  error_itab *local_400;
  uint8 *local_3e8;
  uint8 *local_3e0;
  int local_3d8;
  int local_3d0;
  uint8 *local_3c8;
  uint8 *local_3c0;
  uint8 *local_3b8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_3b0;
  char *local_3a8;
  char *local_3a0;
  undefined8 local_398;
  void *local_390;
  unsafe_Pointer local_388;
  char *local_370;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
  *local_368;
  go_uber_org_zap_SugaredLogger *local_360;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_358;
  internal_abi_Type *local_350;
  runtime_mapextra *prStack_348;
  internal_abi_Type *local_340;
  string *psStack_338;
  internal_abi_Type *local_330;
  runtime_mapextra *prStack_328;
  undefined1 local_320 [8];
  undefined8 uStack_318;
  internal_abi_Type *local_310;
  runtime_mapextra *prStack_308;
  internal_abi_Type *local_300;
  runtime_mapextra *prStack_2f8;
  internal_abi_Type *local_2f0;
  runtime_mapextra *prStack_2e8;
  char *local_2e0;
  int local_2d8;
  undefined1 local_2c0 [8];
  char *local_2b8;
  undefined8 local_2b0;
  char *local_2a8;
  undefined8 local_2a0;
  internal_abi_Type *local_298;
  runtime_mapextra *prStack_290;
  char *local_288;
  undefined8 local_280;
  undefined1 local_268 [8];
  char *local_260;
  undefined8 local_258;
  char *local_250;
  undefined8 local_248;
  internal_abi_Type *local_240;
  runtime_mapextra *prStack_238;
  char *local_230;
  undefined8 local_228;
  char *local_208;
  undefined8 local_200;
  char *local_1f8;
  undefined8 local_1f0;
  runtime_hiter local_1e8;
  undefined8 local_188;
  undefined8 local_180;
  internal_abi_Type *local_178;
  unsafe_Pointer local_170;
  undefined1 local_148 [48];
  undefined1 local_118 [272];
  
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &response@[???]
                       Unresolved local var: encoding/json.RawMessage reply@[???]
                       Unresolved local var: encoding/json.RawMessage modelParams@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string logInfo@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       replySensitive@[???] */
  self_01 = param_2.data;
  pvVar21 = param_2.tab;
  piVar24 = (internal_abi_Type *)0x0;
  prVar25 = (runtime_mapextra *)0x0;
  while (auStack_48e + -0x52 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffcopy_0047468a(auStackY_5e0 + 0x80,&param_3);
  aVar7.Messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
        *)in_stack_fffffffffffffab0.str;
  aVar7.Messages.len = in_stack_fffffffffffffab0.len;
  aVar7.Model = in_stack_fffffffffffffaa0;
  aVar7.Messages.cap = (int)in_stack_fffffffffffffac0.array;
  aVar7.Functions.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct *)
       in_stack_fffffffffffffac0.len;
  aVar7.Functions.len = in_stack_fffffffffffffac0.cap;
  aVar7.Functions.cap = in_stack_fffffffffffffad8._0_8_;
  aVar7.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffad8._8_8_;
  aVar7.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffad8._16_8_;
  aVar7.Temperature = (float64 *)in_stack_fffffffffffffad8._24_8_;
  aVar7.TopP = (float64 *)in_stack_fffffffffffffad8._32_8_;
  aVar7.N = (int *)in_stack_fffffffffffffad8._40_8_;
  aVar7.Stream = (bool *)in_stack_fffffffffffffad8._48_8_;
  aVar7.Stop = (interface___ *)in_stack_fffffffffffffad8._56_8_;
  aVar7.MaxTokens = (int *)in_stack_fffffffffffffad8._64_8_;
  aVar7.PresencePenalty = (float64 *)in_stack_fffffffffffffad8._72_8_;
  aVar7.FrequencyPenalty = (float64 *)in_stack_fffffffffffffad8._80_8_;
  aVar7.LogitBias = (map_int_int *)in_stack_fffffffffffffad8._88_8_;
  aVar7.User = (string *)in_stack_fffffffffffffad8._96_8_;
  aVar7.RepetitionPenalty = (float64 *)in_stack_fffffffffffffad8._104_8_;
  aVar7.TopK = (int *)in_stack_fffffffffffffad8._112_8_;
  aVar7.Beam = (int *)in_stack_fffffffffffffad8._120_8_;
  aVar7.NumBeams = (int *)in_stack_fffffffffffffad8._128_8_;
  aVar7.ContentFilter = (bool *)in_stack_fffffffffffffad8._136_8_;
  aVar7.ContentFilterAzure = (bool *)in_stack_fffffffffffffad8._144_8_;
  mVar33 = app_internal_web_service_chat_service___service__getModelParamForEvaluate
                     (self,param_2,aVar7);
  local_478.ToolCallId.str = (char *)mVar33.~r2;
  local_478.Name.len = mVar33.~r0.cap;
  local_388 = mVar33.~r1.data;
  local_400 = mVar33.~r1.tab;
  local_478.Name.str = mVar33.~r0.len;
  local_3b8 = mVar33.~r0.array;
  if (local_400 != (error_itab *)0x0) {
    bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    if (!bVar8) {
      sVar26 = strconv::strconv_FormatInt((int64)local_478.ToolCallId.str,10);
      runtime::runtime_convTstring(sVar26);
      (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
      (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
      _Var30 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                         ((int)local_478.ToolCallId.str);
      sVar26 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var30.array,_Var30.len);
      runtime::runtime_convTstring(sVar26);
      (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
      local_360 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      sVar27 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_350 = piVar24;
      prStack_348 = prVar25;
      prStack_348 = runtime::runtime_convTstring((string)sVar27);
      local_350 = &string___String_type;
      _Var43.len = 1;
      _Var43.array = (interface___ *)&local_350;
      _Var43.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var43);
    }
    mVar33.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           ((int)local_478.ToolCallId.str);
    mVar33.~r1.data = local_388;
    mVar33.~r1.tab = local_400;
    mVar33.~r2 = (int)local_478.ToolCallId.str;
    return mVar33;
  }
  bVar8 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,
                     *param_3.ContentFilter);
  if (bVar8) {
                    /* Unresolved local var: map[string]string sendTypeMap@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messsages@[???]
                       Unresolved local var: string isHit@[???]
                       Unresolved local var: error err@[???] */
    local_320 = (undefined1  [8])piVar24;
    uStack_318 = prVar25;
    local_310 = piVar24;
    prStack_308 = prVar25;
    local_300 = piVar24;
    prStack_2f8 = prVar25;
    runtime::runtime_duffzero_0047434b(local_148);
    local_310 = (internal_abi_Type *)local_118;
    uVar11 = runtime::runtime_fastrand();
    uStack_318._4_4_ = uVar11;
    sVar26.len = 4;
    sVar26.str = "USER";
    puVar12 = runtime::runtime_mapassign_faststr
                        (&map_string_string___Map_type,(runtime_hmap *)local_320,sVar26);
    puVar12[1] = 4;
    *puVar12 = "user";
    s_00.len = 3;
    s_00.str = "BOT";
    puVar12 = runtime::runtime_mapassign_faststr
                        (&map_string_string___Map_type,(runtime_hmap *)local_320,s_00);
    puVar12[1] = 6;
    *puVar12 = &DAT_010f2512;
    local_3d0 = param_3.Messages.len;
    puVar18 = (uint8 *)0x0;
    paVar13 = &local_478;
    puVar22 = (uint8 *)0x0;
    iVar23 = 0;
    paVar20 = param_3.Messages.array;
    while (iVar23 < local_3d0) {
      sVar26 = paVar20->SenderType;
      local_370 = (paVar20->Text).str;
      local_3e0 = (uint8 *)(paVar20->Text).len;
      local_478.FunctionCall.array = puVar22;
      local_478.FunctionCall.len = (int)puVar18;
      local_3d8 = iVar23;
      local_3b0 = paVar13;
      local_368 = paVar20;
      runtime::runtime_duffzero_00474386(&local_1e8.bucket);
      puVar12 = runtime::runtime_mapaccess1_faststr
                          (&map_string_string___Map_type,(runtime_hmap *)local_320,sVar26);
      local_3e8 = local_478.FunctionCall.array + 1;
      local_188 = *puVar12;
      local_180 = puVar12[1];
      val.len = (int)local_3e0;
      val.str = local_370;
      local_170 = runtime::runtime_convTstring(val);
      local_178 = &string___String_type;
      if ((uint)local_478.FunctionCall.len < local_3e8) {
        _Var29 = runtime::runtime_growslice
                           (local_3b0,(int)local_3e8,local_478.FunctionCall.len,1,
                            &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                             .Type);
        puVar18 = (uint8 *)_Var29.cap;
        puVar22 = (uint8 *)_Var29.len;
        paVar13 = _Var29.array;
      }
      else {
        paVar13 = local_3b0;
        puVar18 = (uint8 *)local_478.FunctionCall.len;
        puVar22 = local_3e8;
      }
      runtime::runtime_duffcopy_004746de(paVar13 + (int)(puVar22 + -1),&local_188);
      paVar20 = local_368 + 1;
      iVar23 = local_3d8 + 1;
    }
    mVar41 = app_internal_web_service_chat_service___service__processSensitiveQuestionNew(self);
    local_478.ToolCalls.cap = mVar41.~r3;
    local_390 = mVar41.~r2.data;
    local_408 = mVar41.~r2.tab;
    puVar14 = mVar41.~r0.str;
    if (local_408 != (runtime_itab *)0x0) {
      bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (!bVar8) {
        sVar26 = strconv::strconv_FormatInt(local_478.ToolCalls.cap,10);
        runtime::runtime_convTstring(sVar26);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        _Var30 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           (local_478.ToolCalls.cap);
        sVar26 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var30.array,_Var30.len);
        runtime::runtime_convTstring(sVar26);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        local_360 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger
                              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        sVar27 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
        local_350 = piVar24;
        prStack_348 = prVar25;
        prStack_348 = runtime::runtime_convTstring((string)sVar27);
        local_350 = &string___String_type;
        _Var46.len = 1;
        _Var46.array = (interface___ *)&local_350;
        _Var46.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var46);
      }
      mVar37.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                             (local_478.ToolCalls.cap);
      mVar37.~r1.data = local_390;
      mVar37.~r1.tab = (error_itab *)local_408;
      mVar37.~r2 = local_478.ToolCalls.cap;
      return mVar37;
    }
    if (((mVar41.~r0.len == 6) && (*(sdword *)puVar14 == 0x656a6572)) &&
       (*(short *)(puVar14 + 4) == 0x7463)) {
                    /* Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       replySensitive@[???] */
      local_240 = piVar24;
      prStack_238 = prVar25;
      runtime::runtime_duffzero_00474390(local_268);
      local_230 = s__0113a986;
      local_228 = 0x8d;
      local_208 = "success";
      local_200 = 7;
      local_1f8 = "success";
      local_1f0 = 7;
      pvVar15 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                            .Type,&local_240);
      v.data = pvVar15;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
      ;
      mVar31 = encoding/json::encoding_json_Marshal(v);
      mVar34.~r1.tab = (error_itab *)0x0;
      mVar34.~r1.data = (unsafe_Pointer)0x0;
      mVar34.~r0.array = mVar31.~r0.array;
      mVar34.~r0.len = mVar31.~r0.len;
      mVar34.~r0.cap = mVar31.~r0.cap;
      mVar34.~r2 = 0;
      return mVar34;
    }
    if (((mVar41.~r0.len == 10) && (*(int *)puVar14 == 0x646f6d5f65666173)) &&
       (*(short *)(puVar14 + 8) == 0x6c65)) {
      sVar42.len = 0x1f;
      sVar42.str = "360gpt-turbo-32k-responsibility";
      mVar32 = app_internal_web_service_chat_service___service__getModelRedirect
                         (self,param_2,sVar42);
      param_3.Model.len = mVar32.~r0.len;
      param_3.Model.str = mVar32.~r0.str;
    }
  }
  if (param_3.Model.len < 3) {
    cVar9 = '\0';
  }
  else {
    cVar9 = runtime::runtime_memequal(param_3.Model.str,"gpt",3);
  }
  if (cVar9 == '\0') {
    if ((param_3.Model.len < 6) ||
       (cVar9 = runtime::runtime_memequal(param_3.Model.str,"360GPT",6), cVar9 == '\0')) {
      s.len = param_3.Model.len;
      s.str = param_3.Model.str;
      substr.len = 6;
      substr.str = "360gpt";
      iVar16 = strings::strings_Index(s,substr);
      bVar8 = -1 < iVar16;
    }
    else {
      bVar8 = true;
    }
    if (bVar8) {
      mVar33 = (*((self->soModel).tab)->GetResultNotStream)
                         ((self->soModel).data,
                          (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)
                          in_stack_fffffffffffffaa0,in_stack_fffffffffffffab0,
                          in_stack_fffffffffffffac0);
      local_478.ToolCallId.str = (char *)mVar33.~r2;
      local_478.Content.data = mVar33.~r0.cap;
      local_388 = mVar33.~r1.data;
      local_400 = mVar33.~r1.tab;
      local_478.Content.tab = mVar33.~r0.len;
      local_3c0 = mVar33.~r0.array;
      if (local_400 != (error_itab *)0x0) {
        bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        if (!bVar8) {
          sVar26 = strconv::strconv_FormatInt((int64)local_478.ToolCallId.str,10);
          runtime::runtime_convTstring(sVar26);
          (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0)
          ;
          (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0)
          ;
          _Var30 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                             ((int)local_478.ToolCallId.str);
          sVar26 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var30.array,_Var30.len)
          ;
          runtime::runtime_convTstring(sVar26);
          (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0)
          ;
          local_360 = (go_uber_org_zap_SugaredLogger *)
                      app/internal/pkg/log::app_internal_pkg_log_NewLogger
                                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
          sVar27 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
          local_350 = piVar24;
          prStack_348 = prVar25;
          prStack_348 = runtime::runtime_convTstring((string)sVar27);
          local_350 = &string___String_type;
          _Var44.len = 1;
          _Var44.array = (interface___ *)&local_350;
          _Var44.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var44);
        }
        mVar35.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                               ((int)local_478.ToolCallId.str);
        mVar35.~r1.data = local_388;
        mVar35.~r1.tab = local_400;
        mVar35.~r2 = (int)local_478.ToolCallId.str;
        return mVar35;
      }
    }
    else {
      local_478.Content.data = (unsafe_Pointer)0x0;
      local_478.Content.tab = (interface____itab *)0x0;
      local_3c0 = (uint8 *)0x0;
    }
  }
  else {
    mVar33 = (*((self->openaiModel).tab)->GetResultNotStream)
                       ((self->openaiModel).data,
                        (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)
                        in_stack_fffffffffffffaa0,in_stack_fffffffffffffab0,
                        in_stack_fffffffffffffac0);
    local_478.ToolCallId.str = (char *)mVar33.~r2;
    local_478.Content.data = mVar33.~r0.cap;
    local_388 = mVar33.~r1.data;
    local_400 = mVar33.~r1.tab;
    local_478.Content.tab = mVar33.~r0.len;
    local_3c0 = mVar33.~r0.array;
    if (local_400 != (error_itab *)0x0) {
      bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (!bVar8) {
        sVar26 = strconv::strconv_FormatInt((int64)local_478.ToolCallId.str,10);
        runtime::runtime_convTstring(sVar26);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        _Var30 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           ((int)local_478.ToolCallId.str);
        sVar26 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var30.array,_Var30.len);
        runtime::runtime_convTstring(sVar26);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        local_360 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger
                              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        sVar27 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
        local_350 = piVar24;
        prStack_348 = prVar25;
        prStack_348 = runtime::runtime_convTstring((string)sVar27);
        local_350 = &string___String_type;
        _Var45.len = 1;
        _Var45.array = (interface___ *)&local_350;
        _Var45.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var45);
      }
      mVar36.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                             ((int)local_478.ToolCallId.str);
      mVar36.~r1.data = local_388;
      mVar36.~r1.tab = local_400;
      mVar36.~r2 = (int)local_478.ToolCallId.str;
      return mVar36;
    }
  }
  local_358 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
  data.len = (int)local_478.Content.tab;
  data.array = local_3c0;
  data.cap = (int)local_478.Content.data;
  v_02.data = local_358;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(data,v_02);
  if ((local_358->Choices).len == 0) {
    bVar8 = false;
  }
  else {
    paVar2 = (local_358->Choices).array;
    if ((internal_abi_Type *)(paVar2->Message).Content.tab == &string___String_type) {
      bVar10 = runtime::runtime_efaceeq
                         (&string___String_type,(paVar2->Message).Content.data,&DAT_01af1490);
      bVar8 = !bVar10;
    }
    else {
      bVar8 = true;
    }
  }
  if (!bVar8) {
    a0 = (string)ZEXT816(0);
    goto LAB_00e13135;
  }
  if ((local_358->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  paVar2 = (local_358->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (paVar2->Message).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 == (internal_abi_SliceType *)&string___String_type) {
        a0 = *psVar4;
        goto LAB_00e13135;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      paVar20 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
                 *)psVar4->str;
      iVar23 = psVar4->len;
      iVar17 = 0;
      a0 = (string)ZEXT816(0);
      local_3d0 = iVar23;
      while( true ) {
        if (iVar23 <= iVar17) break;
        piVar5 = (internal_abi_MapType *)(paVar20->SenderType).str;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          h = (runtime_hmap *)(paVar20->SenderType).len;
          local_3d8 = iVar17;
          local_368 = paVar20;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h);
              iVar17 = local_3d8;
              iVar23 = local_3d0;
              paVar20 = local_368;
            }
          }
          else if ((uVar1 == 0x38a195a4) && (piVar5 == &map_string_interface______Map_type)) {
            local_478.ToolCalls.array = (uint8 *)a0.len;
            local_3a0 = a0.str;
            runtime::runtime_duffzero_0047438b(&local_208);
            runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_1e8);
            puVar18 = local_478.ToolCalls.array;
            pcVar19 = local_3a0;
            while (a0.len = (int)puVar18, a0.str = pcVar19, local_1e8.key != (unsafe_Pointer)0x0) {
              piVar6 = *(internal_abi_Type **)local_1e8.elem;
              if (piVar6 == (internal_abi_Type *)0x0) {
                sVar28.len = (int)puVar18;
                sVar28.str = pcVar19;
              }
              else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                a0_00.len = (int)puVar18;
                a0_00.str = pcVar19;
                sVar28 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0_00,
                                    **(string **)((int)local_1e8.elem + 8));
              }
              else {
                sVar28.len = (int)puVar18;
                sVar28.str = pcVar19;
              }
              local_3e0 = (uint8 *)sVar28.len;
              local_370 = sVar28.str;
              runtime::runtime_mapiternext(&local_1e8);
              puVar18 = local_3e0;
              pcVar19 = local_370;
            }
            iVar17 = local_3d8;
            iVar23 = local_3d0;
            paVar20 = local_368;
          }
        }
        paVar20 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
                   *)&paVar20->Text;
        iVar17 = iVar17 + 1;
      }
      goto LAB_00e13135;
    }
  }
  a0 = (string)ZEXT816(0);
LAB_00e13135:
  local_478.FunctionCall.cap = a0.len;
  local_3a8 = a0.str;
  bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar8) {
    sVar26 = strconv::strconv_FormatInt(0,10);
    runtime::runtime_convTstring(sVar26);
    (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
    val_00.len = local_478.FunctionCall.cap;
    val_00.str = local_3a8;
    runtime::runtime_convTstring(val_00);
    (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
    app_internal_web_service_chat_service___service__getCompletionTokens(self);
  }
  bVar8 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,
                     *param_3.ContentFilter);
  if (bVar8) {
                    /* Unresolved local var: bool isHit@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: error err@[???] */
    mVar52 = app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream
                       (self);
    local_398 = CONCAT62((int6)((uint)extraout_R9 >> 0x10),mVar52.~r4._6_2_);
    local_478.ToolCallId.len = mVar52._40_8_;
    if (local_478.ToolCallId.len != 0) {
      local_478.ToolCalls.len = extraout_R10;
      bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (!bVar8) {
        sVar26 = strconv::strconv_FormatInt(local_478.ToolCalls.len,10);
        runtime::runtime_convTstring(sVar26);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        _Var30 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           (local_478.ToolCalls.len);
        sVar26 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var30.array,_Var30.len);
        runtime::runtime_convTstring(sVar26);
        (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
        local_360 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger
                              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        sVar27 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
        local_350 = piVar24;
        prStack_348 = prVar25;
        prStack_348 = runtime::runtime_convTstring((string)sVar27);
        local_350 = &string___String_type;
        _Var51.len = 1;
        _Var51.array = (interface___ *)&local_350;
        _Var51.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var51);
      }
      mVar40.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                             (local_478.ToolCalls.len);
      mVar40.~r1.data = (unsafe_Pointer)local_398;
      mVar40.~r1.tab = (error_itab *)local_478.ToolCallId.len;
      mVar40.~r2 = local_478.ToolCalls.len;
      return mVar40;
    }
    if (mVar52.~r0 != false) {
                    /* Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       replySensitive@[???] */
      local_298 = piVar24;
      prStack_290 = prVar25;
      runtime::runtime_duffzero_00474390(local_2c0);
      local_288 = s__0113a986;
      local_280 = 0x8d;
      local_260 = "success";
      local_258 = 7;
      local_250 = "success";
      local_248 = 7;
      (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
      local_360 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      sVar27 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_350 = piVar24;
      prStack_348 = prVar25;
      prStack_348 = runtime::runtime_convTstring((string)sVar27);
      local_350 = &string___String_type;
      _Var49.len = 1;
      _Var49.array = (interface___ *)&local_350;
      _Var49.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var49);
      pvVar15 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                            .Type,&local_298);
      v_01.data = pvVar15;
      v_01.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
      ;
      mVar31 = encoding/json::encoding_json_Marshal(v_01);
      local_478.Role.len = mVar31.~r0.cap;
      local_478.Role.str = mVar31.~r0.len;
      local_3c8 = mVar31.~r0.array;
      self_00 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      local_340 = &string___String_type;
      psStack_338 = &gostr_completions_evaluate_response_;
      local_330 = &string___String_type;
      prStack_328 = (runtime_mapextra *)&::gostr_HAN_;
      _Var50.len = 2;
      _Var50.array = (interface___ *)&local_340;
      _Var50.cap = 2;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(self_00,_Var50);
      mVar39.~r0.len = (int)local_478.Role.str;
      mVar39.~r0.array = local_3c8;
      mVar39.~r0.cap = local_478.Role.len;
      mVar39.~r1.tab = (error_itab *)0x0;
      mVar39.~r1.data = (unsafe_Pointer)0x0;
      mVar39.~r2 = 0;
      return mVar39;
    }
  }
  bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar8) {
    val_01.len = local_478.FunctionCall.cap;
    val_01.str = local_3a8;
    runtime::runtime_convTstring(val_01);
    (*pvVar21->Set)(self_01,in_stack_fffffffffffffaa0,(interface___)in_stack_fffffffffffffab0);
    local_360 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    sVar27 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
    local_350 = piVar24;
    prStack_348 = prVar25;
    prStack_348 = runtime::runtime_convTstring((string)sVar27);
    local_350 = &string___String_type;
    _Var47.len = 1;
    _Var47.array = (interface___ *)&local_350;
    _Var47.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var47);
  }
  local_360 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_340 = &string___String_type;
  psStack_338 = &gostr_completions_evaluate_response_;
  val_02.len = local_478.FunctionCall.cap;
  val_02.str = local_3a8;
  local_330 = piVar24;
  prStack_328 = prVar25;
  prStack_328 = runtime::runtime_convTstring(val_02);
  local_330 = &string___String_type;
  _Var48.len = 2;
  _Var48.array = (interface___ *)&local_340;
  _Var48.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_360,_Var48);
  local_2f0 = piVar24;
  prStack_2e8 = prVar25;
  runtime::runtime_duffzero_00474390(&uStack_318);
  local_2e0 = local_3a8;
  local_2d8 = local_478.FunctionCall.cap;
  local_2b8 = "success";
  local_2b0 = 7;
  local_2a8 = "success";
  local_2a0 = 7;
  pvVar15 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                        .Type,&local_2f0);
  v_00.data = pvVar15;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
  ;
  mVar31 = encoding/json::encoding_json_Marshal(v_00);
  mVar38.~r1.tab = (error_itab *)0x0;
  mVar38.~r1.data = (unsafe_Pointer)0x0;
  mVar38.~r0.array = mVar31.~r0.array;
  mVar38.~r0.len = mVar31.~r0.len;
  mVar38.~r0.cap = mVar31.~r0.cap;
  mVar38.~r2 = 0;
  return mVar38;
}

