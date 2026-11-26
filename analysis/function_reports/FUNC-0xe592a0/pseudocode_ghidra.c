// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.getCompletionTraceLogData  (FUNC-0xe592a0, entry 0xe592a0)


/* WARNING: Removing unreachable block (ram,0x00e59d54) */
/* WARNING: Removing unreachable block (ram,0x00e59c46) */
/* WARNING: Removing unreachable block (ram,0x00e59be0) */
/* WARNING: Removing unreachable block (ram,0x00e59b6c) */
/* WARNING: Removing unreachable block (ram,0x00e596e8) */
/* WARNING: Removing unreachable block (ram,0x00e594f6) */
/* WARNING: Removing unreachable block (ram,0x00e59423) */
/* WARNING: Removing unreachable block (ram,0x00e596a3) */
/* WARNING: Removing unreachable block (ram,0x00e59b3a) */
/* WARNING: Removing unreachable block (ram,0x00e59ba0) */
/* WARNING: Removing unreachable block (ram,0x00e59c13) */
/* WARNING: Removing unreachable block (ram,0x00e59c79) */
/* WARNING: Removing unreachable block (ram,0x00e5b562) */
/* DWARF original prototype: void
   app/internal/router/middleware.getCompletionTraceLogData(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, int httpCode, int errCode,
   app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
   errRes, string ~r0)
   Golang function info: {@address 021f22b0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_init_param.go:87
   Golang stacktrace signature: func
   app/internal/router/middleware.getCompletionTraceLogData(struct? {8, 8}, 8, 8) ??? */

string app/internal/router/middleware::app_internal_router_middleware_getCompletionTraceLogData
                 (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,int httpCode,int errCode,
                 app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
                 errRes)

{
  undefined8 uVar1;
  undefined1 auVar2 [24];
  runtime_itab *prVar3;
  unsafe_Pointer pvVar4;
  int iVar5;
  int iVar6;
  undefined8 *puVar7;
  char extraout_CL;
  char extraout_CL_00;
  runtime_itab *prVar8;
  undefined1 uVar9;
  void *pvVar10;
  undefined1 uVar11;
  int *piVar12;
  error_itab *extraout_RDI;
  error_itab *peVar13;
  int *piVar14;
  bool bVar15;
  byte bVar16;
  any v;
  io_Reader r;
  runtime_iface rVar17;
  string sVar18;
  string sVar19;
  string sVar20;
  string val;
  undefined1 auVar21 [16];
  string sVar22;
  any v_00;
  string val_00;
  string module;
  multireturn_string_error__conflict2 mVar23;
  multireturn___byte_error_ mVar24;
  string sVar25;
  string a1;
  string a0;
  __interface___ args;
  __interface___ args_00;
  string field;
  string field_00;
  string field_01;
  string field_02;
  string field_03;
  string field_04;
  string field_05;
  string field_06;
  string field_07;
  string field_08;
  string field_09;
  string field_10;
  string field_11;
  string field_12;
  string field_13;
  string field_14;
  string field_15;
  string field_16;
  string field_17;
  string field_18;
  string field_19;
  string field_20;
  string field_21;
  string field_22;
  string field_23;
  string field_24;
  string field_25;
  string field_26;
  string field_27;
  string field_28;
  string field_29;
  string field_30;
  string field_31;
  string field_32;
  string field_33;
  string field_34;
  string field_35;
  string field_36;
  string field_37;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  int httpCode_spill;
  int errCode_spill;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  errRes_spill;
  int local_ab8;
  int local_ab0;
  int local_aa8;
  int local_aa0;
  int local_a98;
  int local_a90;
  int local_a88;
  int local_a80;
  int local_a78;
  int local_a70;
  int local_a68;
  int local_a60;
  int local_a58;
  int local_a50;
  int local_a48;
  int local_a40;
  int local_a38;
  float64 local_a30;
  int local_a28;
  int local_a20;
  int local_a18;
  int local_a10;
  int local_a08;
  int local_a00;
  int local_9f8;
  int local_9f0;
  int local_9e8;
  int local_9e0;
  int local_9d8;
  int local_9d0;
  int local_9c8;
  int local_9c0;
  int local_9b8;
  int local_9b0;
  int local_9a8;
  int local_9a0;
  int local_998;
  int local_990;
  int local_988;
  int local_980;
  int local_978;
  int local_970;
  int local_968;
  int local_960;
  int local_958;
  int local_950;
  int local_948;
  int local_940;
  int local_938;
  int local_930;
  int local_928;
  int local_920;
  int local_918;
  int local_910;
  int local_908;
  int local_900;
  int local_8f8;
  int local_8f0;
  int local_8e8;
  int local_8e0;
  int local_8d8;
  int local_8d0;
  int local_8c8;
  int local_8c0;
  int local_8b8;
  int local_8b0;
  int local_8a8;
  int local_8a0;
  int local_898;
  int local_890;
  int local_888;
  int local_880;
  int local_878;
  int local_870;
  int local_868;
  int local_860;
  int local_858;
  uint64 local_850;
  char *local_848;
  char *local_840;
  char *local_838;
  char *local_830;
  char *local_828;
  undefined8 local_820;
  char *local_818;
  char *local_810;
  uint8 *local_808;
  bytes_Buffer *local_800;
  char *local_7f8;
  uint8 *local_7f0;
  app_internal_web_service_chat_service_entity_SecurityTraceStruct *local_7e8;
  uint8 *local_7e0;
  uint8 *local_7d8;
  uint8 *local_7d0;
  uint8 *local_7c8;
  app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *local_7c0;
  uint8 *local_7b8;
  app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *local_7b0;
  app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *local_7a8;
  app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *local_7a0;
  go_uber_org_zap_Logger *local_798;
  interface___ (*local_790) [2];
  uint8 *local_788;
  uint8 *local_780;
  uint8 *local_778;
  undefined8 local_770;
  uint8 *local_768;
  uint8 *local_760;
  uint8 *local_758;
  uint8 *local_750;
  uint8 *local_748;
  uint8 *local_740;
  uint8 *local_738;
  uint8 *local_730;
  uint8 *local_728;
  uint8 *local_720;
  uint8 *local_718;
  uint8 *local_710;
  uint8 *local_708;
  uint8 *local_700;
  uint8 *local_6f8;
  uint8 *local_6f0;
  uint8 *local_6e8;
  uint8 *local_6e0;
  char *local_6d8;
  uint8 *local_6d0;
  uint8 *local_6c8;
  uint8 *local_6c0;
  uint8 *local_6b8;
  uint8 *local_6b0;
  uint8 *local_6a8;
  uint8 *local_6a0;
  uint8 *local_698;
  uint8 *local_690;
  uint8 *local_688;
  interface___ (*local_680) [2];
  uint8 *local_678;
  int local_670;
  uint8 *local_668;
  app_internal_web_service_chat_service_CompletionsParam *local_660;
  runtime_itab *local_658;
  bytes_Buffer *pbStack_650;
  runtime_itab *local_648;
  bytes_Buffer *pbStack_640;
  int local_638;
  char *pcStack_630;
  int local_628;
  undefined *local_620;
  undefined8 uStack_618;
  char *local_610;
  int iStack_608;
  undefined8 local_600;
  char *pcStack_5f8;
  int local_5f0;
  char *pcStack_5e8;
  int local_5e0;
  string sStack_5d8;
  undefined8 uStack_5c8;
  undefined8 local_5c0;
  char *pcStack_5b8;
  int local_5b0;
  char *pcStack_5a8;
  int local_5a0;
  string sStack_598;
  undefined8 uStack_588;
  undefined8 local_580;
  char *pcStack_578;
  int local_570;
  char *pcStack_568;
  int local_560;
  string sStack_558;
  int iStack_548;
  char *local_540;
  int local_538;
  uint8 *local_530;
  int local_528;
  uint8 *local_520;
  int local_518;
  uint8 *local_500;
  int local_4f8;
  string local_4f0;
  char *local_4e0;
  int local_4d8;
  uint8 *local_4d0;
  int local_4c8;
  uint8 *local_4c0;
  int local_4b8;
  uint8 *local_4b0;
  int local_4a8;
  int local_4a0;
  int local_488;
  int local_480;
  uint8 *local_478;
  int local_470;
  uint8 *local_468;
  int local_460;
  uint8 *local_458;
  int local_450;
  uint8 *local_448;
  int local_440;
  uint8 *local_438;
  int local_430;
  uint8 *local_428;
  int local_420;
  char *local_418;
  int local_410;
  uint8 *local_408;
  int local_400;
  char *local_3f8;
  int local_3f0;
  uint8 *local_3e8;
  int local_3e0;
  uint8 *local_3d8;
  int local_3d0;
  uint8 *local_3c8;
  int local_3c0;
  uint8 *local_3b8;
  int local_3b0;
  uint8 *local_3a8;
  int local_3a0;
  char *local_398;
  int local_390;
  uint8 *local_378;
  int local_370;
  uint8 *local_368;
  int local_360;
  uint8 *local_358;
  int local_350;
  uint8 *local_338;
  int local_330;
  uint8 *local_328;
  int local_320;
  uint8 *local_318;
  int local_310;
  uint8 *local_308;
  int local_300;
  uint8 *local_2f8;
  int local_2f0;
  uint8 *local_2e8;
  int local_2e0;
  app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *local_2d8;
  app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *local_2d0;
  app_internal_web_service_chat_service_entity_SecurityTraceStruct *local_2c8;
  int local_2c0;
  int local_2b8;
  int local_2b0;
  int local_2a8;
  int local_2a0;
  int local_298;
  int local_290;
  int local_288;
  int local_280;
  int local_278;
  int local_270;
  int local_268;
  int local_260;
  int local_258;
  int local_248;
  int local_240;
  int local_238;
  int local_230;
  int local_228;
  int local_220;
  uint8 *local_218;
  int local_210;
  uint8 *local_208;
  int local_200;
  uint8 *local_1f8;
  int local_1f0;
  int local_1e8;
  int local_1e0;
  uint8 *local_1d8;
  int local_1d0;
  uint8 *local_1c8;
  int local_1c0;
  uint8 *local_1b8;
  int local_1b0;
  int local_1a8;
  undefined8 local_1a0;
  undefined8 local_198;
  float64 local_190;
  undefined1 local_188;
  undefined1 local_187;
  int local_180;
  int local_178;
  int local_170;
  undefined8 local_168;
  undefined8 local_160;
  int local_50;
  int local_48;
  uint8 *local_40;
  int local_38;
  uint8 *local_30;
  int local_28;
  uint8 *local_20;
  int local_18;
  
  errRes_spill.Error.Message.len = errRes.Error.Message.len;
  errRes_spill.Error.Message.str = errRes.Error.Message.str;
  errRes_spill.Error.Code.len = errRes.Error.Code.len;
  errRes_spill.Error.Code.str = errRes.Error.Code.str;
  pvVar10 = c.data;
  prVar3 = c.tab;
                    /* Unresolved local var: bool stream@[???]
                       Unresolved local var: bool contentFilter@[???]
                       Unresolved local var: int contentSecurityRiskLevel@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.ContentSecurityTraceStruct *
                       contentSecurity@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.BehaviorSecurityItemTraceStruct
                       * behaviorPreTool@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.BehaviorSecurityItemTraceStruct
                       * behaviorPostTool@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.BehaviorSecurityTraceStruct *
                       behaviorSecurity@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.SecurityTraceStruct *
                       security@[???]
                       Unresolved local var: string hostname@[???]
                       Unresolved local var: []uint8 replyRstJson@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string originalParams@[???]
                       Unresolved local var: string traceId@[???]
                       Unresolved local var: string traceSensitiveInput@[???]
                       Unresolved local var: []uint8 rst@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.CompletionTraceStruct
                       traceData@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  bVar16 = 0;
  while (&local_ab8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_850 = errCode;
  mVar23 = os::os_hostname();
  local_a78 = mVar23.name.len;
  local_7c8 = mVar23.name.str;
  pvVar4 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&errRes_spill);
  v.data = pvVar4;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
  ;
  mVar24 = encoding/json::encoding_json_Marshal(v);
  local_a88 = mVar24.~r0.len;
  local_7d8 = mVar24.~r0.array;
  iVar5 = (*(code *)prVar3[10].inter)(pvVar10,local_a88,prVar3,mVar24.~r1.tab,mVar24.~r1.data);
  if (*(int *)(iVar5 + 0x40) == 0) {
    local_a68 = 0;
    local_a60 = 0;
    local_7b8 = (uint8 *)0x0;
    peVar13 = extraout_RDI;
  }
  else {
    iVar5 = (*(code *)prVar3[10].inter)(pvVar10);
    local_668 = *(uint8 **)(iVar5 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar5 + 0x40));
    r.data = local_668;
    mVar24 = io::io_ReadAll(r);
    peVar13 = mVar24.~r1.tab;
    local_a60 = mVar24.~r0.cap;
    local_a68 = mVar24.~r0.len;
    local_7b8 = mVar24.~r0.array;
  }
  local_670 = (*(code *)prVar3[10].inter)(pvVar10,local_a68,local_a60,peVar13);
  local_800 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_800->buf).len = local_a68;
  (local_800->buf).cap = local_a60;
  (local_800->buf).array = local_7b8;
  rVar17.data = local_800;
  rVar17.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar17 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar17);
  if (rVar17.tab == (runtime_itab *)0x0) {
    local_658 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_650 = local_800;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_658);
    prVar8 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_648 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_640 = local_800;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_648);
    prVar8 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_670 + 0x40) = prVar8;
  *(unsafe_Pointer *)(local_670 + 0x48) = pvVar4;
  sVar18 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_7b8,local_a68);
  local_a80 = sVar18.len;
  local_7d0 = (uint8 *)sVar18.str;
  sVar19.len = 0xf;
  sVar19.str = (uint8 *)"original_params";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,sVar19);
  if (sVar19.len == 0) {
    sVar20.len = local_a80;
    sVar20.str = local_7d0;
  }
  else {
    field.len = 0xf;
    field.str = (uint8 *)"original_params";
    sVar20 = app_internal_router_middleware_getTraceFieldData(c,field);
  }
  local_a80 = sVar20.len;
  local_7d0 = sVar20.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_PathString(c);
  sVar18.len = 0x11;
  sVar18.str = "/chat/completions";
  iVar6 = strings::strings_Index((string)sVar19,sVar18);
  if (iVar6 < 0) {
    local_aa0 = 0;
    local_7f8 = (char *)0x0;
    uVar11 = 1;
    uVar9 = 0;
  }
  else {
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???] */
    local_660 = runtime::runtime_newobject
                          (&app/internal/web/service/chat_service::
                            app_internal_web_service_chat_service_CompletionsParam___Struct_type.
                            Type);
                    /* Unresolved local var: error err@[???] */
    auVar21 = (*(code *)prVar3[0xd]._type)
                        (pvVar10,&app/internal/web/service/chat_service::
                                  _app_internal_web_service_chat_service_CompletionsParam___Pointer_type
                         ,local_660);
    if (auVar21._0_8_ != 0) {
      auVar21 = (**(code **)(auVar21._0_8_ + 0x18))(auVar21._8_8_);
      local_858 = auVar21._8_8_;
      local_668 = auVar21._0_8_;
      auVar21 = (**(code **)&prVar3[7].hash)(pvVar10);
      local_860 = auVar21._8_8_;
      local_678 = auVar21._0_8_;
      local_680 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      sVar22.len = local_858;
      sVar22.str = (char *)local_668;
      pvVar4 = runtime::runtime_convTstring(sVar22);
      (*local_680)[0].tab = (interface____itab *)&string___String_type;
      (*local_680)[0].data = pvVar4;
      val.len = local_860;
      val.str = (char *)local_678;
      pvVar4 = runtime::runtime_convTstring(val);
      (*local_680)[1].tab = (interface____itab *)&string___String_type;
      (*local_680)[1].data = pvVar4;
      args.len = 2;
      args.array = (interface___ *)local_680;
      args.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    }
    if (local_660->Stream == (bool *)0x0) {
      uVar9 = 0;
    }
    else {
      uVar9 = *local_660->Stream;
    }
    if (local_660->ContentFilter == (bool *)0x0) {
      uVar11 = 1;
    }
    else {
      uVar11 = *local_660->ContentFilter;
    }
    local_7f8 = (local_660->TraceId).str;
    local_aa0 = (local_660->TraceId).len;
    pvVar4 = runtime::runtime_convTstring(local_660->TraceId);
    (**(code **)&prVar3[0xb].hash)(pvVar10,"trace_id",8,&string___String_type,pvVar4);
  }
  field_00.len = 0x1b;
  field_00.str = (uint8 *)"content_security_risk_level";
  local_a70 = app_internal_router_middleware_getTraceFieldDataInt(c,field_00);
  field_01.len = 0x11;
  field_01.str = (uint8 *)"sensitive_suggest";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_01);
  local_a98 = sVar19.len;
  local_7f0 = sVar19.str;
  field_02.len = 0xf;
  field_02.str = (uint8 *)"sensitive_input";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_02);
  if ((local_a98 == 4) && (*(sdword *)local_7f0 == 0x53534150)) {
    sVar19 = (string)ZEXT816(0);
  }
  local_aa8 = sVar19.len;
  local_808 = sVar19.str;
  field_03.len = 0xd;
  field_03.str = (uint8 *)"sensitive_pos";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_03);
  if (sVar19.len == 0) {
    field_04.len = 0xe;
    field_04.str = (uint8 *)"sensitive_word";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_04);
    if (sVar19.len == 0) {
      field_05.len = 0x11;
      field_05.str = (uint8 *)"sensitive_suggest";
      sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_05);
      bVar15 = sVar19.len != 0;
    }
    else {
      bVar15 = true;
    }
  }
  else {
    bVar15 = true;
  }
  if (bVar15) {
    bVar15 = true;
  }
  else {
    field_06.len = 0xf;
    field_06.str = (uint8 *)"sensitive_input";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_06);
    if (sVar19.len == 0) {
      field_07.len = 0x14;
      field_07.str = (uint8 *)"sensitive_input_mask";
      sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_07);
      bVar15 = sVar19.len != 0;
    }
    else {
      bVar15 = true;
    }
  }
  if (bVar15) {
    bVar15 = true;
  }
  else {
    field_08.len = 0x12;
    field_08.str = (uint8 *)"sensitive_strategy";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_08);
    if (sVar19.len == 0) {
      field_09.len = 0xf;
      field_09.str = (uint8 *)"sensitive_label";
      sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_09);
      bVar15 = sVar19.len != 0;
    }
    else {
      bVar15 = true;
    }
  }
  if ((bVar15) || (local_a70 != 0)) {
    field_10.len = 0xd;
    field_10.str = (uint8 *)"sensitive_pos";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_10);
    local_858 = sVar19.len;
    local_668 = sVar19.str;
    field_11.len = 0xe;
    field_11.str = (uint8 *)"sensitive_word";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_11);
    local_860 = sVar19.len;
    local_678 = sVar19.str;
    field_12.len = 0x11;
    field_12.str = (uint8 *)"sensitive_suggest";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_12);
    local_868 = sVar19.len;
    local_688 = sVar19.str;
    field_13.len = 0x14;
    field_13.str = (uint8 *)"sensitive_input_mask";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_13);
    local_870 = sVar19.len;
    local_690 = sVar19.str;
    field_14.len = 0x12;
    field_14.str = (uint8 *)"sensitive_strategy";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_14);
    local_878 = sVar19.len;
    local_698 = sVar19.str;
    field_15.len = 0xf;
    field_15.str = (uint8 *)"sensitive_label";
    sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_15);
    local_880 = sVar19.len;
    local_6a0 = sVar19.str;
    local_7c0 = (app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *)
                runtime::runtime_newobject
                          (&app/internal/web/service/chat_service/entity::
                            app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct___Struct_type
                            .Type);
    (local_7c0->SensitivePos).len = local_858;
    (local_7c0->SensitivePos).str = local_668;
    (local_7c0->SensitiveWord).len = local_860;
    (local_7c0->SensitiveWord).str = local_678;
    (local_7c0->SensitiveSuggest).len = local_868;
    (local_7c0->SensitiveSuggest).str = local_688;
    local_7c0->RiskLevel = local_a70;
    (local_7c0->SensitiveInput).len = local_aa8;
    (local_7c0->SensitiveInput).str = local_808;
    (local_7c0->SensitiveInputMask).len = local_870;
    (local_7c0->SensitiveInputMask).str = local_690;
    (local_7c0->SensitiveStrategy).len = local_878;
    (local_7c0->SensitiveStrategy).str = local_698;
    (local_7c0->SensitiveLabel).len = local_880;
    (local_7c0->SensitiveLabel).str = local_6a0;
  }
  else {
    local_7c0 = (app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *)0x0;
  }
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} v@[???] */
  auVar21 = (*(code *)prVar3[3].fun[0])(pvVar10,"behavior_pre_tool",0x11);
  local_7a8 = auVar21._8_8_;
  if (extraout_CL == '\0') {
    local_7a8 = (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)0x0;
  }
  else {
                    /* Unresolved local var: bool ok@[???] */
    if (auVar21._0_8_ !=
        &app/internal/web/service/chat_service/entity::
         _app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct___Pointer_type
       ) {
      local_7a8 = (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)
                  0x0;
    }
  }
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} v@[???] */
  auVar21 = (*(code *)prVar3[3].fun[0])(pvVar10,"behavior_post_tool",0x12);
  local_7a0 = auVar21._8_8_;
  if (extraout_CL_00 == '\0') {
    local_7a0 = (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)0x0;
  }
  else {
                    /* Unresolved local var: bool ok@[???] */
    if (auVar21._0_8_ !=
        &app/internal/web/service/chat_service/entity::
         _app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct___Pointer_type
       ) {
      local_7a0 = (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)
                  0x0;
    }
  }
  if ((local_7a8 ==
       (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)0x0) &&
     (local_7a0 ==
      (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)0x0)) {
    local_7b0 = (app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *)0x0;
  }
  else {
    local_7b0 = (app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *)
                runtime::runtime_newobject
                          (&app/internal/web/service/chat_service/entity::
                            app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct___Struct_type
                            .Type);
    local_7b0->PreTool = local_7a8;
    local_7b0->PostTool = local_7a0;
  }
  local_7e8 = app/internal/web/service/chat_service/entity::
              app_internal_web_service_chat_service_entity_BuildSecurityTrace(local_7c0,local_7b0);
  field_16.len = 6;
  field_16.str = (uint8 *)"params";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_16);
  local_858 = sVar19.len;
  local_668 = sVar19.str;
  field_17.len = 5;
  field_17.str = (uint8 *)"reply";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_17);
  local_860 = sVar19.len;
  local_678 = sVar19.str;
  sVar18 = strconv::strconv_FormatInt(local_850,10);
  local_ab0 = sVar18.len;
  local_810 = sVar18.str;
  field_18.len = 0xd;
  field_18.str = (uint8 *)"sensitive_pos";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_18);
  local_868 = sVar19.len;
  local_688 = sVar19.str;
  field_19.len = 0xe;
  field_19.str = (uint8 *)"sensitive_word";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_19);
  local_870 = sVar19.len;
  local_690 = sVar19.str;
  field_20.len = 0x11;
  field_20.str = (uint8 *)"sensitive_suggest";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_20);
  local_878 = sVar19.len;
  local_698 = sVar19.str;
  field_21.len = 0xd;
  field_21.str = (uint8 *)"prompt_tokens";
  local_880 = app_internal_router_middleware_getTraceFieldDataInt(c,field_21);
  field_22.len = 0x11;
  field_22.str = (uint8 *)"completion_tokens";
  local_888 = app_internal_router_middleware_getTraceFieldDataInt(c,field_22);
  field_23.len = 0xc;
  field_23.str = (uint8 *)"total_tokens";
  local_890 = app_internal_router_middleware_getTraceFieldDataInt(c,field_23);
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c);
  local_898 = sVar19.len;
  local_6a0 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_RealModelString(c);
  local_8a0 = sVar19.len;
  local_6a8 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_PathString(c);
  local_8a8 = sVar19.len;
  local_6b0 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ModelString(c);
  local_8b0 = sVar19.len;
  local_6b8 = sVar19.str;
  field_24.len = 8;
  field_24.str = (uint8 *)"messages";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_24);
  local_8b8 = sVar19.len;
  local_6c0 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c);
  local_8c0 = sVar19.len;
  local_6c8 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_IpString(c);
  local_8c8 = sVar19.len;
  local_6d0 = sVar19.str;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c);
  auVar2._8_8_ = time_Local;
  auVar2._0_8_ = iVar5 + 0xe7791f700;
  auVar2._16_8_ = 0;
  sVar25.len = 0x13;
  sVar25.str = "2006-01-02 15:04:05";
  sVar18 = time::time_Time_Format((time_Time)(auVar2 << 0x40),sVar25);
  local_8d0 = sVar18.len;
  local_6d8 = sVar18.str;
  field_25.len = 4;
  field_25.str = (uint8 *)"user";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_25);
  local_8d8 = sVar19.len;
  local_6e0 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_AppString(c);
  local_8e0 = sVar19.len;
  local_6e8 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ExternalAppString(c);
  local_8e8 = sVar19.len;
  local_6f0 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_AppNameString(c);
  local_8f0 = sVar19.len;
  local_6f8 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_LocationString(c);
  local_8f8 = sVar19.len;
  local_700 = sVar19.str;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c);
  sVar18 = strconv::strconv_FormatInt(iVar5,10);
  local_ab8 = sVar18.len;
  local_818 = sVar18.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c);
  local_900 = sVar19.len;
  local_708 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ParamUserPromptIdString(c);
  local_908 = sVar19.len;
  local_710 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ParamUserPromptTplParamString(c);
  local_910 = sVar19.len;
  local_718 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_OrgId(c);
  local_918 = sVar19.len;
  local_720 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ParamUserPromptIdVersionString(c);
  local_920 = sVar19.len;
  local_728 = sVar19.str;
  field_26.len = 0x14;
  field_26.str = (uint8 *)"sensitive_input_mask";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_26);
  local_928 = sVar19.len;
  local_730 = sVar19.str;
  field_27.len = 0x12;
  field_27.str = (uint8 *)"sensitive_strategy";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_27);
  local_930 = sVar19.len;
  local_738 = sVar19.str;
  field_28.len = 0xf;
  field_28.str = (uint8 *)"sensitive_label";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_28);
  local_938 = sVar19.len;
  local_740 = sVar19.str;
  local_940 = app/internal/pkg/intid::app_internal_pkg_intid_InterfaceFirstWordCostInt(c);
  local_948 = app/internal/pkg/intid::app_internal_pkg_intid_WhitelistCostInt(c);
  local_950 = app/internal/pkg/intid::app_internal_pkg_intid_ProcessPromptCostInt(c);
  local_958 = app/internal/pkg/intid::app_internal_pkg_intid_ProcessWebSearchCostInt(c);
  local_960 = app/internal/pkg/intid::app_internal_pkg_intid_ProcessWebSearchIntentCostInt(c);
  local_968 = app/internal/pkg/intid::app_internal_pkg_intid_ProcessWebSearchSplitWordCostInt(c);
  local_970 = app/internal/pkg/intid::app_internal_pkg_intid_ProcessWebSearchSearchCostInt(c);
  local_978 = app/internal/pkg/intid::app_internal_pkg_intid_ProcessRetrievalCostInt(c);
  local_980 = app/internal/pkg/intid::app_internal_pkg_intid_ProcessWebSearchAndRetrievalCostInt(c);
  local_988 = app/internal/pkg/intid::app_internal_pkg_intid_FreqLimitCostInt(c);
  local_990 = app/internal/pkg/intid::app_internal_pkg_intid_ModelRedirectCostInt(c);
  local_998 = app/internal/pkg/intid::app_internal_pkg_intid_ParamValidateCostInt(c);
  local_9a0 = app/internal/pkg/intid::app_internal_pkg_intid_ModelDispatchCostInt(c);
  local_9a8 = app/internal/pkg/intid::app_internal_pkg_intid_PreReportCostInt(c);
  local_9b0 = app/internal/pkg/intid::app_internal_pkg_intid_VectorCostInt(c);
  local_9b8 = app/internal/pkg/intid::app_internal_pkg_intid_SensitiveInputCostInt(c);
  local_9c0 = app/internal/pkg/intid::app_internal_pkg_intid_ModelFirstWordCostInt(c);
  local_9c8 = app/internal/pkg/intid::app_internal_pkg_intid_ModelIntervalCostInt(c);
  local_9d0 = app/internal/pkg/intid::app_internal_pkg_intid_ModelCostInt(c);
  local_9d8 = app/internal/pkg/intid::app_internal_pkg_intid_InterfaceCostInt(c);
  field_29.len = 0x16;
  field_29.str = (uint8 *)"web_search_auto_intent";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_29);
  local_9e0 = sVar19.len;
  local_748 = sVar19.str;
  field_30.len = 0x1f;
  field_30.str = (uint8 *)"web_search_auto_intent_category";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_30);
  local_9e8 = sVar19.len;
  local_750 = sVar19.str;
  field_31.len = 0x1a;
  field_31.str = (uint8 *)"web_search_search_keywords";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_31);
  local_9f0 = sVar19.len;
  local_758 = sVar19.str;
  local_9f8 = app/internal/pkg/intid::app_internal_pkg_intid_InterfaceFirstWordCostInt(c);
  local_a00 = app/internal/pkg/intid::app_internal_pkg_intid_ModelFirstWordCostInt(c);
  local_a08 = app/internal/pkg/intid::app_internal_pkg_intid_InterfaceCostInt(c);
  local_a10 = app/internal/pkg/intid::app_internal_pkg_intid_ModelCostInt(c);
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionReplyRstSourceString(c);
  local_a18 = sVar19.len;
  local_760 = sVar19.str;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ProxyModelString(c);
  local_a20 = sVar19.len;
  local_768 = sVar19.str;
  local_a28 = app/internal/pkg/intid::app_internal_pkg_intid_DemoteLevelInt(c);
  local_9f8 = local_9f8 - local_a00;
  local_a00 = local_a08 - local_a10;
  auVar21 = (*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                      (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
  local_a08 = auVar21._8_8_;
  local_770 = auVar21._0_8_;
  local_a30 = app/internal/pkg/intid::app_internal_pkg_intid_ModelUsageFloat(c);
  local_a10 = app/internal/pkg/intid::app_internal_pkg_intid_GetModelParamCostInt(c);
  local_a38 = app/internal/pkg/intid::app_internal_pkg_intid_OutputDelayCostInt(c);
  puVar7 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      local_850);
  local_820 = *puVar7;
  uVar1 = puVar7[1];
  field_32.len = 0xb;
  field_32.str = (uint8 *)"current_rpm";
  local_850 = app_internal_router_middleware_getTraceFieldDataInt(c,field_32);
  field_33.len = 0xb;
  field_33.str = (uint8 *)"current_tpm";
  local_a40 = app_internal_router_middleware_getTraceFieldDataInt(c,field_33);
  field_34.len = 0xf;
  field_34.str = (uint8 *)"freq_limit_rule";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_34);
  local_a48 = sVar19.len;
  local_778 = sVar19.str;
  field_35.len = 0x12;
  field_35.str = (uint8 *)"freq_limit_rule_id";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_35);
  local_a50 = sVar19.len;
  local_780 = sVar19.str;
  field_36.len = 0x16;
  field_36.str = (uint8 *)"freq_limit_hit_metrics";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_36);
  local_a58 = sVar19.len;
  local_788 = sVar19.str;
  local_540 = "chat_completion";
  piVar12 = &gostr_chat_completion.len;
  piVar14 = &local_538;
  for (iVar5 = 0xa6; iVar5 != 0; iVar5 = iVar5 + -1) {
    *piVar14 = *piVar12;
    piVar12 = piVar12 + (uint)bVar16 * -2 + 1;
    piVar14 = piVar14 + (uint)bVar16 * -2 + 1;
  }
  local_530 = local_7d0;
  local_528 = local_a80;
  local_520 = local_668;
  local_518 = local_858;
  local_500 = local_678;
  local_4f8 = local_860;
  local_4f0 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_7d8,local_a88);
  local_4e0 = local_810;
  local_4d8 = local_ab0;
  local_4d0 = local_688;
  local_4c8 = local_868;
  local_4c0 = local_690;
  local_4b8 = local_870;
  local_4b0 = local_698;
  local_4a8 = local_878;
  local_4a0 = local_880;
  local_488 = local_888;
  local_480 = local_890;
  local_478 = local_6a0;
  local_470 = local_898;
  local_468 = local_6a8;
  local_460 = local_8a0;
  local_458 = local_6b0;
  local_450 = local_8a8;
  local_448 = local_6b8;
  local_440 = local_8b0;
  local_438 = local_6c0;
  local_430 = local_8b8;
  local_428 = local_6c8;
  local_420 = local_8c0;
  local_418 = local_7f8;
  local_410 = local_aa0;
  local_408 = local_6d0;
  local_400 = local_8c8;
  local_3f8 = local_6d8;
  local_3f0 = local_8d0;
  local_3e8 = local_6e0;
  local_3e0 = local_8d8;
  local_3d8 = local_6e8;
  local_3d0 = local_8e0;
  local_3c8 = local_6f0;
  local_3c0 = local_8e8;
  local_3b8 = local_6f8;
  local_3b0 = local_8f0;
  local_3a8 = local_700;
  local_3a0 = local_8f8;
  local_398 = local_818;
  local_390 = local_ab8;
  local_378 = local_708;
  local_370 = local_900;
  local_368 = local_710;
  local_360 = local_908;
  local_358 = local_718;
  local_350 = local_910;
  local_338 = local_720;
  local_330 = local_918;
  local_328 = local_728;
  local_320 = local_920;
  local_318 = local_808;
  local_310 = local_aa8;
  local_308 = local_730;
  local_300 = local_928;
  local_2f8 = local_738;
  local_2f0 = local_930;
  local_2e8 = local_740;
  local_2e0 = local_938;
  local_2d8 = local_7c0;
  local_2d0 = local_7b0;
  local_2c8 = local_7e8;
  local_2c0 = local_940;
  local_2b8 = local_948;
  local_2b0 = local_950;
  local_2a8 = local_958;
  local_2a0 = local_960;
  local_298 = local_968;
  local_290 = local_970;
  local_288 = local_978;
  local_280 = local_980;
  local_278 = local_988;
  local_270 = local_990;
  local_268 = local_998;
  local_260 = local_9a0;
  local_258 = local_9a8;
  local_248 = local_9b0;
  local_240 = local_9b8;
  local_238 = local_9c0;
  local_230 = local_9c8;
  local_220 = local_9d0;
  local_228 = local_9d8;
  local_218 = local_748;
  local_210 = local_9e0;
  local_208 = local_750;
  local_200 = local_9e8;
  local_1f8 = local_758;
  local_1f0 = local_9f0;
  local_1e8 = local_9f8;
  local_1e0 = local_a00;
  local_1d8 = local_760;
  local_1d0 = local_a18;
  local_1c8 = local_7c8;
  local_1c0 = local_a78;
  local_1b8 = local_768;
  local_1b0 = local_a20;
  local_1a8 = local_a28;
  local_1a0 = local_770;
  local_198 = local_a08;
  local_190 = local_a30;
  local_178 = local_a10;
  local_170 = local_a38;
  local_168 = local_820;
  local_50 = local_850;
  local_48 = local_a40;
  local_40 = local_778;
  local_38 = local_a48;
  local_30 = local_780;
  local_28 = local_a50;
  local_20 = local_788;
  local_18 = local_a58;
  local_188 = uVar9;
  local_187 = uVar11;
  local_180 = httpCode;
  local_160 = uVar1;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c);
  sVar18 = strconv::strconv_FormatInt(iVar5,10);
  local_828 = sVar18.str;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_DemoteLevelInt(c);
  sStack_558 = strconv::strconv_FormatInt(iVar5,10);
  local_580 = 0x3ff0000000000000;
  pcStack_568 = "Completion Code";
  local_560 = 0xf;
  pcStack_578 = local_828;
  local_570 = sVar18.len;
  iStack_548 = httpCode;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c);
  sVar18 = strconv::strconv_FormatInt(iVar5,10);
  local_830 = sVar18.str;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_DemoteLevelInt(c);
  sVar22 = strconv::strconv_FormatInt(iVar5,10);
  local_838 = sVar22.str;
  local_638 = app/internal/pkg/intid::app_internal_pkg_intid_InterfaceFirstWordCostInt(c);
  pcStack_630 = local_830;
  local_620 = &DAT_0110887c;
  uStack_618 = 0x18;
  local_610 = local_838;
  local_628 = sVar18.len;
  iStack_608 = sVar22.len;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  field_37.len = 9;
  field_37.str = (uint8 *)"reply_rst";
  sVar19 = app_internal_router_middleware_getTraceFieldData(c,field_37);
  if (sVar19.len == 0) {
    iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c);
    sVar18 = strconv::strconv_FormatInt(iVar5,10);
    local_840 = sVar18.str;
    iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_DemoteLevelInt(c);
    sStack_598 = strconv::strconv_FormatInt(iVar5,10);
    local_5c0 = 0x3ff0000000000000;
    pcStack_5a8 = "Completion Empty";
    local_5a0 = 0x10;
    pcStack_5b8 = local_840;
    uStack_588 = 1;
    local_5b0 = sVar18.len;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  }
  else {
    iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c);
    sVar18 = strconv::strconv_FormatInt(iVar5,10);
    local_848 = sVar18.str;
    iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_DemoteLevelInt(c);
    sStack_5d8 = strconv::strconv_FormatInt(iVar5,10);
    local_600 = 0x3ff0000000000000;
    pcStack_5e8 = "Completion Empty";
    local_5e0 = 0x10;
    pcStack_5f8 = local_848;
    uStack_5c8 = 0;
    local_5f0 = sVar18.len;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  }
  pvVar4 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service/entity::
                       app_internal_web_service_chat_service_entity_CompletionTraceStruct___Struct_type
                       .Type,&local_540);
  v_00.data = pvVar4;
  v_00.tab = (interface____itab *)
             &app/internal/web/service/chat_service/entity::
              app_internal_web_service_chat_service_entity_CompletionTraceStruct___Struct_type;
  mVar24 = encoding/json::encoding_json_Marshal(v_00);
  local_a90 = mVar24.~r0.len;
  local_7e0 = mVar24.~r0.array;
  if (mVar24.~r1.tab == (error_itab *)0x0) {
    module.len = 0xf;
    module.str = (uint8 *)"chat_completion";
    local_798 = (go_uber_org_zap_Logger *)app/internal/pkg/log::app_internal_pkg_log_New(module);
    sVar18 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_7e0,local_a90);
    go.uber.org/zap::go_uber_org_zap___Logger__Info
              (local_798,sVar18,(__go_uber_org_zap_zapcore_Field)ZEXT824(0));
    a1.len = local_a90;
    a1.str = (char *)local_7e0;
    a0.len = 0x22;
    a0.str = "chat completion service trace log:";
    sVar19 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
    return sVar19;
  }
  sVar18 = (*(mVar24.~r1.tab)->Error)(mVar24.~r1.data);
  local_850 = sVar18.len;
  local_668 = (uint8 *)sVar18.str;
  local_790 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_790)[0].tab = (interface____itab *)&string___String_type;
  (*local_790)[0].data = &gostr_marshal_trace_log_data_err_;
  val_00.len = local_850;
  val_00.str = (char *)local_668;
  pvVar4 = runtime::runtime_convTstring(val_00);
  (*local_790)[1].tab = (interface____itab *)&string___String_type;
  (*local_790)[1].data = pvVar4;
  args_00.len = 2;
  args_00.array = (interface___ *)local_790;
  args_00.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error(c,args_00);
  return (string)ZEXT816(0);
}

