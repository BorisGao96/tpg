// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEval  (FUNC-0xe13ac0, entry 0xe13ac0)


/* WARNING: Removing unreachable block (ram,0x00e13c48) */
/* WARNING: Removing unreachable block (ram,0x00e13c02) */
/* WARNING: Removing unreachable block (ram,0x00e13fad) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEval(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsEvalParam params, encoding/json.RawMessage ~r0,
   error ~r1, int ~r2)
   Golang function info: {@address 021e9298 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2689
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStreamForEval(8, struct? {8,
   8}) ???
   Golang signature [from_rtti_method]: func (*service)
   doProcessQuestionNotStreamForEval(core.Context, chat_service.CompletionsEvalParam)
   (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__doProcessQuestionNotStreamForEval
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsEvalParam param_3)

{
  uint32 uVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  internal_abi_Type *piVar6;
  string s;
  string sVar7;
  string sVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar9;
  string sVar10;
  string sVar11;
  string sVar12;
  string sVar13;
  string sVar14;
  string sVar15;
  string sVar16;
  string sVar17;
  string sVar18;
  string sVar19;
  string sVar20;
  string sVar21;
  string sVar22;
  interface___ iVar23;
  interface___ iVar24;
  interface___ iVar25;
  string sVar26;
  interface___ iVar27;
  interface___ iVar28;
  interface___ iVar29;
  interface___ iVar30;
  interface___ iVar31;
  interface___ iVar32;
  interface___ iVar33;
  interface___ iVar34;
  interface___ iVar35;
  interface___ iVar36;
  interface___ iVar37;
  interface___ iVar38;
  interface___ iVar39;
  encoding_json_RawMessage eVar40;
  bool bVar41;
  uint32 uVar44;
  char cVar42;
  bool bVar43;
  undefined8 *puVar45;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar46;
  uint8 *puVar47;
  unsafe_Pointer pvVar48;
  int iVar49;
  go_uber_org_zap_SugaredLogger *self_00;
  int iVar50;
  void *self_01;
  uint8 *puVar51;
  char *pcVar52;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar53;
  uint8 *puVar54;
  undefined8 extraout_R9;
  int iVar55;
  int64 extraout_R10;
  runtime_hmap *h;
  internal_abi_Type *piVar56;
  runtime_mapextra *prVar57;
  any v;
  string sVar58;
  string val;
  string val_00;
  string sVar59;
  string val_01;
  any v_00;
  any v_01;
  string a0;
  string sVar60;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var61;
  __byte data;
  __uint8 _Var62;
  multireturn___byte_error_ mVar63;
  multireturn_string_error_int_ mVar64;
  multireturn_encoding_json_RawMessage_error_int_ mVar65;
  multireturn_encoding_json_RawMessage_error_int_ mVar66;
  multireturn_encoding_json_RawMessage_error_int_ mVar67;
  multireturn_encoding_json_RawMessage_error_int_ mVar68;
  multireturn_encoding_json_RawMessage_error_int_ mVar69;
  multireturn_encoding_json_RawMessage_error_int_ mVar70;
  multireturn_encoding_json_RawMessage_error_int_ mVar71;
  multireturn_string_string_error_int_ mVar72;
  string sVar73;
  any v_02;
  string a0_00;
  __interface___ _Var74;
  __interface___ _Var75;
  __interface___ _Var76;
  __interface___ _Var77;
  __interface___ _Var78;
  __interface___ _Var79;
  __interface___ _Var80;
  __interface___ _Var81;
  string s_00;
  string s_01;
  string substr;
  multireturn_bool_bool_encoding_json_RawMessage_error_int_ mVar82;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar83;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar84;
  unsafe_Pointer pvVar85;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message local_4a8;
  runtime_itab *local_438;
  error_itab *local_430;
  uint8 *local_420;
  int local_418;
  int local_410;
  uint8 *local_408;
  uint8 *local_400;
  uint8 *local_3f8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_3f0;
  char *local_3e8;
  char *local_3e0;
  undefined8 local_3d8;
  void *local_3d0;
  unsafe_Pointer local_3c8;
  char *local_3c0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_3a8;
  go_uber_org_zap_SugaredLogger *local_3a0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_398;
  internal_abi_Type *local_390;
  runtime_mapextra *prStack_388;
  internal_abi_Type *local_380;
  string *psStack_378;
  internal_abi_Type *local_370;
  runtime_mapextra *prStack_368;
  undefined1 local_360 [12];
  uint32 uStack_354;
  internal_abi_Type *local_350;
  runtime_mapextra *prStack_348;
  internal_abi_Type *local_340;
  runtime_mapextra *prStack_338;
  char *local_330;
  int iStack_328;
  runtime_mapextra *prStack_320;
  internal_abi_Type *local_318;
  runtime_mapextra *prStack_310;
  char *local_308;
  undefined8 uStack_300;
  char *local_2f8;
  undefined8 uStack_2f0;
  char *local_2e8;
  undefined8 uStack_2e0;
  runtime_mapextra *prStack_2d8;
  internal_abi_Type *local_2d0;
  runtime_mapextra *prStack_2c8;
  char *local_2c0;
  undefined8 uStack_2b8;
  char *local_2b0;
  undefined8 uStack_2a8;
  char *local_2a0;
  undefined8 uStack_298;
  runtime_mapextra *prStack_290;
  internal_abi_Type *local_288;
  runtime_mapextra *prStack_280;
  char *local_278;
  undefined8 uStack_270;
  char *local_268;
  undefined8 uStack_260;
  runtime_hiter local_258;
  string local_1f8;
  undefined8 local_1e8;
  undefined8 local_1e0;
  undefined1 local_198 [16];
  undefined8 local_188;
  undefined8 local_180;
  undefined8 local_178;
  undefined8 local_170;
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
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvalResponse
                       replySensitive@[???] */
  self_01 = param_2.data;
  pvVar53 = param_2.tab;
  piVar56 = (internal_abi_Type *)0x0;
  prVar57 = (runtime_mapextra *)0x0;
  while (&local_4a8.Name.len <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pvVar83 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)param_3.Model.str;
  pvVar48 = (unsafe_Pointer)param_3.Model.len;
  paVar84 = param_3.Dialogue.array;
  pvVar85 = (unsafe_Pointer)param_3.Dialogue.len;
  mVar65 = app_internal_web_service_chat_service___service__getModelParamForEval
                     (self,param_2,param_3);
  local_4a8.ToolCallId.str = (char *)mVar65.~r2;
  local_4a8.Name.len = mVar65.~r0.cap;
  local_3c8 = mVar65.~r1.data;
  local_430 = mVar65.~r1.tab;
  local_4a8.Name.str = mVar65.~r0.len;
  local_3f8 = mVar65.~r0.array;
  if (local_430 != (error_itab *)0x0) {
    bVar41 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    if (!bVar41) {
      sVar58 = strconv::strconv_FormatInt((int64)local_4a8.ToolCallId.str,10);
      runtime::runtime_convTstring(sVar58);
      sVar58.len = (int)pvVar48;
      sVar58.str = (char *)pvVar83;
      iVar23.data = pvVar85;
      iVar23.tab = (interface____itab *)paVar84;
      (*pvVar53->Set)(self_01,sVar58,iVar23);
      sVar7.len = (int)pvVar48;
      sVar7.str = (char *)pvVar83;
      iVar24.data = pvVar85;
      iVar24.tab = (interface____itab *)paVar84;
      (*pvVar53->Set)(self_01,sVar7,iVar24);
      _Var62 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                         ((int)local_4a8.ToolCallId.str);
      sVar58 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var62.array,_Var62.len);
      runtime::runtime_convTstring(sVar58);
      sVar8.len = (int)pvVar48;
      sVar8.str = (char *)pvVar83;
      iVar25.data = pvVar85;
      iVar25.tab = (interface____itab *)paVar84;
      (*pvVar53->Set)(self_01,sVar8,iVar25);
      local_3a0 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      sVar59 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_390 = piVar56;
      prStack_388 = prVar57;
      prStack_388 = runtime::runtime_convTstring((string)sVar59);
      local_390 = &string___String_type;
      _Var74.len = 1;
      _Var74.array = (interface___ *)&local_390;
      _Var74.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var74);
    }
    mVar65.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           ((int)local_4a8.ToolCallId.str);
    mVar65.~r1.data = local_3c8;
    mVar65.~r1.tab = local_430;
    mVar65.~r2 = (int)local_4a8.ToolCallId.str;
    return mVar65;
  }
  bVar41 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,
                      *param_3.ContentFilter);
  if (bVar41) {
                    /* Unresolved local var: map[string]string sendTypeMap@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messsages@[???]
                       Unresolved local var: string isHit@[???]
                       Unresolved local var: error err@[???] */
    local_360._0_8_ = piVar56;
    unique0x100022cf = prVar57;
    local_350 = piVar56;
    prStack_348 = prVar57;
    local_340 = piVar56;
    prStack_338 = prVar57;
    runtime::runtime_duffzero_0047434b(local_148);
    local_350 = (internal_abi_Type *)local_118;
    uVar44 = runtime::runtime_fastrand();
    uStack_354 = uVar44;
    s_00.len = 4;
    s_00.str = "user";
    puVar45 = runtime::runtime_mapassign_faststr
                        (&map_string_string___Map_type,(runtime_hmap *)local_360,s_00);
    puVar45[1] = 4;
    *puVar45 = "user";
    s_01.len = 5;
    s_01.str = "model";
    puVar45 = runtime::runtime_mapassign_faststr
                        (&map_string_string___Map_type,(runtime_hmap *)local_360,s_01);
    puVar45[1] = 6;
    *puVar45 = &DAT_010f2512;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
    local_410 = param_3.Dialogue.len;
    puVar51 = (uint8 *)0x0;
    paVar46 = &local_4a8;
    puVar54 = (uint8 *)0x0;
    iVar55 = 0;
    while (iVar55 < local_410) {
      local_4a8.FunctionCall.len = (int)puVar51;
      local_418 = iVar55;
      local_3f0 = paVar46;
      local_3a8 = param_3.Dialogue.array;
      runtime::runtime_duffcopy_004746de(&local_1f8,param_3.Dialogue.array);
      runtime::runtime_duffzero_00474386(local_198);
      local_420 = puVar54 + 1;
      puVar45 = runtime::runtime_mapaccess1_faststr
                          (&map_string_string___Map_type,(runtime_hmap *)local_360,local_1f8);
      local_180 = puVar45[1];
      local_188 = *puVar45;
      local_178 = local_1e8;
      local_170 = local_1e0;
      if ((uint)local_4a8.FunctionCall.len < local_420) {
        _Var61 = runtime::runtime_growslice
                           (local_3f0,(int)local_420,local_4a8.FunctionCall.len,1,
                            &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                             .Type);
        puVar51 = (uint8 *)_Var61.cap;
        puVar54 = (uint8 *)_Var61.len;
        paVar46 = _Var61.array;
      }
      else {
        paVar46 = local_3f0;
        puVar51 = (uint8 *)local_4a8.FunctionCall.len;
        puVar54 = local_420;
      }
      runtime::runtime_duffcopy_004746de(paVar46 + (int)(puVar54 + -1),&local_188);
      param_3.Dialogue.array = local_3a8 + 1;
      iVar55 = local_418 + 1;
    }
    mVar72 = app_internal_web_service_chat_service___service__processSensitiveQuestionNew(self);
    local_4a8.ToolCalls.cap = mVar72.~r3;
    local_3d0 = mVar72.~r2.data;
    local_438 = mVar72.~r2.tab;
    puVar47 = mVar72.~r0.str;
    if (local_438 != (runtime_itab *)0x0) {
      bVar41 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (!bVar41) {
        sVar58 = strconv::strconv_FormatInt(local_4a8.ToolCalls.cap,10);
        runtime::runtime_convTstring(sVar58);
        sVar13.len = (int)pvVar48;
        sVar13.str = (char *)pvVar83;
        iVar30.data = pvVar85;
        iVar30.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar13,iVar30);
        sVar14.len = (int)pvVar48;
        sVar14.str = (char *)pvVar83;
        iVar31.data = pvVar85;
        iVar31.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar14,iVar31);
        _Var62 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           (local_4a8.ToolCalls.cap);
        sVar58 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var62.array,_Var62.len);
        runtime::runtime_convTstring(sVar58);
        sVar15.len = (int)pvVar48;
        sVar15.str = (char *)pvVar83;
        iVar32.data = pvVar85;
        iVar32.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar15,iVar32);
        local_3a0 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger
                              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        sVar59 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
        local_390 = piVar56;
        prStack_388 = prVar57;
        prStack_388 = runtime::runtime_convTstring((string)sVar59);
        local_390 = &string___String_type;
        _Var76.len = 1;
        _Var76.array = (interface___ *)&local_390;
        _Var76.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var76);
      }
      mVar68.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                             (local_4a8.ToolCalls.cap);
      mVar68.~r1.data = local_3d0;
      mVar68.~r1.tab = (error_itab *)local_438;
      mVar68.~r2 = local_4a8.ToolCalls.cap;
      return mVar68;
    }
    if (((mVar72.~r0.len == 6) && (*(sdword *)puVar47 == 0x656a6572)) &&
       (*(short *)(puVar47 + 4) == 0x7463)) {
                    /* Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvalResponse
                       replySensitive@[???] */
      local_2a0 = s__0113a986;
      uStack_298 = 0x8d;
      local_278 = "success";
      uStack_270 = 7;
      local_268 = "success";
      uStack_260 = 7;
      prStack_290 = prVar57;
      local_288 = piVar56;
      prStack_280 = prVar57;
      pvVar48 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                            .Type,&local_2a0);
      v.data = pvVar48;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
      ;
      mVar63 = encoding/json::encoding_json_Marshal(v);
      mVar66.~r1.tab = (error_itab *)0x0;
      mVar66.~r1.data = (unsafe_Pointer)0x0;
      mVar66.~r0.array = mVar63.~r0.array;
      mVar66.~r0.len = mVar63.~r0.len;
      mVar66.~r0.cap = mVar63.~r0.cap;
      mVar66.~r2 = 0;
      return mVar66;
    }
    if (((mVar72.~r0.len == 10) && (*(int *)puVar47 == 0x646f6d5f65666173)) &&
       (*(short *)(puVar47 + 8) == 0x6c65)) {
      sVar73.len = 0x1f;
      sVar73.str = "360gpt-turbo-32k-responsibility";
      mVar64 = app_internal_web_service_chat_service___service__getModelRedirect
                         (self,param_2,sVar73);
      param_3.Model.len = mVar64.~r0.len;
      param_3.Model.str = mVar64.~r0.str;
    }
  }
  if ((param_3.Model.len < 6) ||
     (cVar42 = runtime::runtime_memequal(param_3.Model.str,"360GPT",6), cVar42 == '\0')) {
    s.len = param_3.Model.len;
    s.str = param_3.Model.str;
    substr.len = 6;
    substr.str = "360gpt";
    iVar49 = strings::strings_Index(s,substr);
    bVar41 = -1 < iVar49;
  }
  else {
    bVar41 = true;
  }
  if (bVar41) {
    vVar9.data = pvVar48;
    vVar9.tab = pvVar83;
    sVar26.len = (int)pvVar85;
    sVar26.str = (char *)paVar84;
    eVar40.len = (int)param_3.Stream;
    eVar40.array = (uint8 *)param_3.Dialogue.cap;
    eVar40.cap = (int)param_3.MaxTokens;
    mVar65 = (*((self->soModel).tab)->GetResultNotStream)((self->soModel).data,vVar9,sVar26,eVar40);
    local_4a8.ToolCallId.str = (char *)mVar65.~r2;
    local_4a8.Content.data = mVar65.~r0.cap;
    local_3c8 = mVar65.~r1.data;
    local_430 = mVar65.~r1.tab;
    local_4a8.Content.tab = mVar65.~r0.len;
    local_400 = mVar65.~r0.array;
    if (local_430 != (error_itab *)0x0) {
      bVar41 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (!bVar41) {
        sVar58 = strconv::strconv_FormatInt((int64)local_4a8.ToolCallId.str,10);
        runtime::runtime_convTstring(sVar58);
        sVar10.len = (int)pvVar48;
        sVar10.str = (char *)pvVar83;
        iVar27.data = pvVar85;
        iVar27.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar10,iVar27);
        sVar11.len = (int)pvVar48;
        sVar11.str = (char *)pvVar83;
        iVar28.data = pvVar85;
        iVar28.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar11,iVar28);
        _Var62 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           ((int)local_4a8.ToolCallId.str);
        sVar58 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var62.array,_Var62.len);
        runtime::runtime_convTstring(sVar58);
        sVar12.len = (int)pvVar48;
        sVar12.str = (char *)pvVar83;
        iVar29.data = pvVar85;
        iVar29.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar12,iVar29);
        local_3a0 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger
                              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        sVar59 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
        local_390 = piVar56;
        prStack_388 = prVar57;
        prStack_388 = runtime::runtime_convTstring((string)sVar59);
        local_390 = &string___String_type;
        _Var75.len = 1;
        _Var75.array = (interface___ *)&local_390;
        _Var75.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var75);
      }
      mVar67.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                             ((int)local_4a8.ToolCallId.str);
      mVar67.~r1.data = local_3c8;
      mVar67.~r1.tab = local_430;
      mVar67.~r2 = (int)local_4a8.ToolCallId.str;
      return mVar67;
    }
  }
  else {
    local_4a8.Content.data = (unsafe_Pointer)0x0;
    local_4a8.Content.tab = (interface____itab *)0x0;
    local_400 = (uint8 *)0x0;
  }
  local_398 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
  data.len = (int)local_4a8.Content.tab;
  data.array = local_400;
  data.cap = (int)local_4a8.Content.data;
  v_02.data = local_398;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(data,v_02);
  if ((local_398->Choices).len == 0) {
    bVar41 = false;
  }
  else {
    paVar2 = (local_398->Choices).array;
    if ((internal_abi_Type *)(paVar2->Message).Content.tab == &string___String_type) {
      bVar43 = runtime::runtime_efaceeq
                         (&string___String_type,(paVar2->Message).Content.data,&DAT_01af1490);
      bVar41 = !bVar43;
    }
    else {
      bVar41 = true;
    }
  }
  if (!bVar41) {
    a0 = (string)ZEXT816(0);
    goto LAB_00e146a7;
  }
  if ((local_398->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  paVar2 = (local_398->Choices).array;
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
        goto LAB_00e146a7;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      paVar46 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)psVar4->str;
      iVar55 = psVar4->len;
      iVar50 = 0;
      a0 = (string)ZEXT816(0);
      local_410 = iVar55;
      while( true ) {
        if (iVar55 <= iVar50) break;
        piVar5 = (internal_abi_MapType *)(paVar46->Role).str;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          h = (runtime_hmap *)(paVar46->Role).len;
          local_418 = iVar50;
          local_3a8 = paVar46;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h);
              iVar50 = local_418;
              iVar55 = local_410;
              paVar46 = local_3a8;
            }
          }
          else if ((uVar1 == 0x38a195a4) && (piVar5 == &map_string_interface______Map_type)) {
            local_4a8.ToolCalls.array = (uint8 *)a0.len;
            local_3e0 = a0.str;
            runtime::runtime_duffzero_0047438b(&local_278);
            runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_258);
            puVar51 = local_4a8.ToolCalls.array;
            pcVar52 = local_3e0;
            while (a0.len = (int)puVar51, a0.str = pcVar52, local_258.key != (unsafe_Pointer)0x0) {
              piVar6 = *(internal_abi_Type **)local_258.elem;
              if (piVar6 == (internal_abi_Type *)0x0) {
                sVar60.len = (int)puVar51;
                sVar60.str = pcVar52;
              }
              else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                a0_00.len = (int)puVar51;
                a0_00.str = pcVar52;
                sVar60 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0_00,
                                    **(string **)((int)local_258.elem + 8));
              }
              else {
                sVar60.len = (int)puVar51;
                sVar60.str = pcVar52;
              }
              local_420 = (uint8 *)sVar60.len;
              local_3c0 = sVar60.str;
              runtime::runtime_mapiternext(&local_258);
              puVar51 = local_420;
              pcVar52 = local_3c0;
            }
            iVar50 = local_418;
            iVar55 = local_410;
            paVar46 = local_3a8;
          }
        }
        paVar46 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)&paVar46->Content;
        iVar50 = iVar50 + 1;
      }
      goto LAB_00e146a7;
    }
  }
  a0 = (string)ZEXT816(0);
LAB_00e146a7:
  local_4a8.FunctionCall.cap = a0.len;
  local_3e8 = a0.str;
  bVar41 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar41) {
    sVar58 = strconv::strconv_FormatInt(0,10);
    runtime::runtime_convTstring(sVar58);
    sVar16.len = (int)pvVar48;
    sVar16.str = (char *)pvVar83;
    iVar33.data = pvVar85;
    iVar33.tab = (interface____itab *)paVar84;
    (*pvVar53->Set)(self_01,sVar16,iVar33);
    val.len = local_4a8.FunctionCall.cap;
    val.str = local_3e8;
    runtime::runtime_convTstring(val);
    sVar17.len = (int)pvVar48;
    sVar17.str = (char *)pvVar83;
    iVar34.data = pvVar85;
    iVar34.tab = (interface____itab *)paVar84;
    (*pvVar53->Set)(self_01,sVar17,iVar34);
    app_internal_web_service_chat_service___service__getCompletionTokens(self);
  }
  bVar41 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,
                      *param_3.ContentFilter);
  if (bVar41) {
                    /* Unresolved local var: bool isHit@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: error err@[???] */
    mVar82 = app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream
                       (self);
    local_3d8 = CONCAT62((int6)((uint)extraout_R9 >> 0x10),mVar82.~r4._6_2_);
    local_4a8.ToolCallId.len = mVar82._40_8_;
    if (local_4a8.ToolCallId.len != 0) {
      local_4a8.ToolCalls.len = extraout_R10;
      bVar41 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (!bVar41) {
        sVar58 = strconv::strconv_FormatInt(local_4a8.ToolCalls.len,10);
        runtime::runtime_convTstring(sVar58);
        sVar20.len = (int)pvVar48;
        sVar20.str = (char *)pvVar83;
        iVar37.data = pvVar85;
        iVar37.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar20,iVar37);
        sVar21.len = (int)pvVar48;
        sVar21.str = (char *)pvVar83;
        iVar38.data = pvVar85;
        iVar38.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar21,iVar38);
        _Var62 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                           (local_4a8.ToolCalls.len);
        sVar58 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var62.array,_Var62.len);
        runtime::runtime_convTstring(sVar58);
        sVar22.len = (int)pvVar48;
        sVar22.str = (char *)pvVar83;
        iVar39.data = pvVar85;
        iVar39.tab = (interface____itab *)paVar84;
        (*pvVar53->Set)(self_01,sVar22,iVar39);
        local_3a0 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger
                              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        sVar59 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
        local_390 = piVar56;
        prStack_388 = prVar57;
        prStack_388 = runtime::runtime_convTstring((string)sVar59);
        local_390 = &string___String_type;
        _Var81.len = 1;
        _Var81.array = (interface___ *)&local_390;
        _Var81.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var81);
      }
      mVar71.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode
                             (local_4a8.ToolCalls.len);
      mVar71.~r1.data = (unsafe_Pointer)local_3d8;
      mVar71.~r1.tab = (error_itab *)local_4a8.ToolCallId.len;
      mVar71.~r2 = local_4a8.ToolCalls.len;
      return mVar71;
    }
    if (mVar82.~r0 != false) {
                    /* Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvalResponse
                       replySensitive@[???] */
      local_2e8 = s__0113a986;
      uStack_2e0 = 0x8d;
      local_2c0 = "success";
      uStack_2b8 = 7;
      local_2b0 = "success";
      uStack_2a8 = 7;
      sVar19.len = (int)pvVar48;
      sVar19.str = (char *)pvVar83;
      iVar36.data = pvVar85;
      iVar36.tab = (interface____itab *)paVar84;
      prStack_2d8 = prVar57;
      local_2d0 = piVar56;
      prStack_2c8 = prVar57;
      (*pvVar53->Set)(self_01,sVar19,iVar36);
      local_3a0 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      sVar59 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_390 = piVar56;
      prStack_388 = prVar57;
      prStack_388 = runtime::runtime_convTstring((string)sVar59);
      local_390 = &string___String_type;
      _Var79.len = 1;
      _Var79.array = (interface___ *)&local_390;
      _Var79.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var79);
      pvVar48 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                            .Type,&local_2e8);
      v_01.data = pvVar48;
      v_01.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
      ;
      mVar63 = encoding/json::encoding_json_Marshal(v_01);
      local_4a8.Role.len = mVar63.~r0.cap;
      local_4a8.Role.str = mVar63.~r0.len;
      local_408 = mVar63.~r0.array;
      self_00 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      local_380 = &string___String_type;
      psStack_378 = &gostr_completions_eval_response_;
      local_370 = &string___String_type;
      prStack_368 = (runtime_mapextra *)&::gostr_HAN_;
      _Var80.len = 2;
      _Var80.array = (interface___ *)&local_380;
      _Var80.cap = 2;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(self_00,_Var80);
      mVar70.~r0.len = (int)local_4a8.Role.str;
      mVar70.~r0.array = local_408;
      mVar70.~r0.cap = local_4a8.Role.len;
      mVar70.~r1.tab = (error_itab *)0x0;
      mVar70.~r1.data = (unsafe_Pointer)0x0;
      mVar70.~r2 = 0;
      return mVar70;
    }
  }
  bVar41 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar41) {
    val_00.len = local_4a8.FunctionCall.cap;
    val_00.str = local_3e8;
    runtime::runtime_convTstring(val_00);
    sVar18.len = (int)pvVar48;
    sVar18.str = (char *)pvVar83;
    iVar35.data = pvVar85;
    iVar35.tab = (interface____itab *)paVar84;
    (*pvVar53->Set)(self_01,sVar18,iVar35);
    local_3a0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    sVar59 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
    local_390 = piVar56;
    prStack_388 = prVar57;
    prStack_388 = runtime::runtime_convTstring((string)sVar59);
    local_390 = &string___String_type;
    _Var77.len = 1;
    _Var77.array = (interface___ *)&local_390;
    _Var77.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var77);
  }
  local_3a0 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_380 = &string___String_type;
  psStack_378 = &gostr_completions_eval_response_;
  val_01.len = local_4a8.FunctionCall.cap;
  val_01.str = local_3e8;
  local_370 = piVar56;
  prStack_368 = prVar57;
  prStack_368 = runtime::runtime_convTstring(val_01);
  local_370 = &string___String_type;
  _Var78.len = 2;
  _Var78.array = (interface___ *)&local_380;
  _Var78.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var78);
  local_330 = local_3e8;
  iStack_328 = local_4a8.FunctionCall.cap;
  local_308 = "success";
  uStack_300 = 7;
  local_2f8 = "success";
  uStack_2f0 = 7;
  prStack_320 = prVar57;
  local_318 = piVar56;
  prStack_310 = prVar57;
  pvVar48 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                        .Type,&local_330);
  v_00.data = pvVar48;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
  ;
  mVar63 = encoding/json::encoding_json_Marshal(v_00);
  mVar69.~r1.tab = (error_itab *)0x0;
  mVar69.~r1.data = (unsafe_Pointer)0x0;
  mVar69.~r0.array = mVar63.~r0.array;
  mVar69.~r0.len = mVar63.~r0.len;
  mVar69.~r0.cap = mVar63.~r0.cap;
  mVar69.~r2 = 0;
  return mVar69;
}

