// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessSensitiveInputReject  (FUNC-0xe00e00, entry 0xe00e00)


/* WARNING: Removing unreachable block (ram,0x00e01122) */
/* WARNING: Removing unreachable block (ram,0x00e010eb) */
/* WARNING: Removing unreachable block (ram,0x00e014b0) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessSensitiveInputReject(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string streamId,
   app/internal/web/service/chat_service.CompletionsParam param, string rstContent)
   Golang function info: {@address 021e8ae8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1115
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).doProcessSensitiveInputReject(???, struct? {???,
   ???}, struct? {???, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   doProcessSensitiveInputReject(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessSensitiveInputReject
               (app_internal_web_service_chat_service_service *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_16;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_17;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_18;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_19;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_21;
  string sVar1;
  string s;
  string val;
  string s_00;
  string val_00;
  bool bVar2;
  bool bVar3;
  int iVar4;
  int iVar5;
  unsafe_Pointer pvVar6;
  app_pkg_r3labs_sse_Event *paVar7;
  void *in_RCX;
  runtime_itab *in_RBX;
  int iVar8;
  int in_RSI;
  char *in_RDI;
  char *in_R8;
  int in_R9;
  internal_abi_Type *piVar9;
  undefined8 uVar10;
  string sVar11;
  any v;
  string sVar12;
  string val_01;
  __rune _Var13;
  __byte _Var14;
  multireturn___byte_error_ mVar15;
  __interface___ _Var16;
  app_internal_web_service_chat_service_service *self_spill;
  app_internal_web_service_chat_service_service *paStack0000000000000160;
  runtime_itab *prStack0000000000000168;
  void *pvStack0000000000000170;
  char *pcStack0000000000000178;
  int iStack0000000000000180;
  char *pcStack0000000000000188;
  int iStack0000000000000190;
  int local_1e8;
  int local_1e0;
  int local_1d8;
  int local_1d0;
  int local_1c8;
  int local_1c0;
  int local_1b8;
  int local_1b0;
  int local_1a8;
  int local_1a0;
  uint8 local_198 [32];
  int32 local_178 [32];
  uint8 *local_f8;
  uint8 *local_f0;
  char *local_e8;
  uint8 *local_e0;
  go_uber_org_zap_SugaredLogger *local_d8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_d0) [1];
  uint8 *local_c8;
  uint8 *local_c0;
  internal_abi_Type *local_b8;
  unsafe_Pointer pvStack_b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_a8) [1];
  undefined8 local_a0;
  undefined8 local_98;
  int local_90;
  uint8 *local_88;
  int local_80;
  uint8 *local_78;
  int local_70;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
  *local_58;
  uint8 *local_50;
  int local_48;
  int local_40;
  uint8 *local_38;
  int local_30;
  int local_28;
  
  piVar9 = (internal_abi_Type *)0x0;
  uVar10 = 0;
  paStack0000000000000160 = self;
  pvStack0000000000000170 = in_RCX;
  prStack0000000000000168 = in_RBX;
  iStack0000000000000180 = in_RSI;
  pcStack0000000000000178 = in_RDI;
  pcStack0000000000000188 = in_R8;
  iStack0000000000000190 = in_R9;
                    /* Unresolved local var: string httpRes@[???] */
  while (&local_1e8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  app_internal_web_service_chat_service___service__getCompletionTokens(paStack0000000000000160);
  iVar4 = math/rand::math_rand_Intn(2000);
  time::time_Sleep(iVar4 * 1000000);
                    /* Unresolved local var: int idx@[???] */
  sVar12.len = iStack0000000000000190;
  sVar12.str = pcStack0000000000000188;
  _Var13 = runtime::runtime_stringtoslicerune(&local_178,sVar12);
  if (_Var13.len == 0) {
    iVar5 = 0;
    local_e8 = (char *)0x0;
  }
  else {
                    /* Unresolved local var: string valStr@[DW_OP_reg8(R8); DW_OP_piece: 8;
                       DW_OP_reg9(R9); DW_OP_piece: 8]
                       Unresolved local var: string finishReason@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       replyCustom@[???] */
    runtime::runtime_intstring((uint8 (*) [4])0x0,(int)*_Var13.array);
    s.len = iStack0000000000000190;
    s.str = pcStack0000000000000188;
    local_1a0 = runtime::runtime_countrunes(s);
    c.data = pvStack0000000000000170;
    c.tab = prStack0000000000000168;
    sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c);
    local_1a8 = sVar11.len;
    local_c0 = sVar11.str;
    c_00.data = pvStack0000000000000170;
    c_00.tab = prStack0000000000000168;
    local_1b0 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_00);
    c_01.data = pvStack0000000000000170;
    c_01.tab = prStack0000000000000168;
    sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_01);
    local_1b8 = sVar11.len;
    local_c8 = sVar11.str;
    c_02.data = pvStack0000000000000170;
    c_02.tab = prStack0000000000000168;
    local_1c0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_02);
    c_03.data = pvStack0000000000000170;
    c_03.tab = prStack0000000000000168;
    local_1c8 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_03);
    c_04.data = pvStack0000000000000170;
    c_04.tab = prStack0000000000000168;
    local_1d0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_04);
    c_05.data = pvStack0000000000000170;
    c_05.tab = prStack0000000000000168;
    local_1d8 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_05);
    c_06.data = pvStack0000000000000170;
    c_06.tab = prStack0000000000000168;
    local_1e0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_06);
    c_07.data = pvStack0000000000000170;
    c_07.tab = prStack0000000000000168;
    local_1e8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_07);
    c_08.data = pvStack0000000000000170;
    c_08.tab = prStack0000000000000168;
    iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_08);
    runtime::runtime_duffzero_00474374(&local_c8);
    local_78 = local_c0;
    local_70 = local_1a8;
    local_90 = local_1b0;
    local_88 = local_c8;
    local_80 = local_1b8;
    local_d0 = runtime::runtime_newobject
                         (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices___Array_type
                           .Type);
    val.len = iStack0000000000000190;
    val.str = pcStack0000000000000188;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_d0)[0].Delta.Content.tab = (interface____itab *)&string___String_type;
    local_1a8 = local_1d0 + local_1d8;
    local_1b0 = local_1e8 - iVar5;
    (*local_d0)[0].Delta.Content.data = pvVar6;
    (*local_d0)[0].FinishReason.len = 0xe;
    iVar5 = local_1a0 + -1;
    (*local_d0)[0].FinishReason.str = "content_filter";
    local_a8 = local_d0;
    local_a0 = 1;
    local_98 = 1;
    local_58 = runtime::runtime_newobject
                         (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                           .Type);
    local_58->PromptTokens = local_1c0;
    local_58->CompletionTokens = local_1c8;
    local_58->TotalTokens = local_1a8;
    local_58->PromptCacheHitTokens = local_1e0;
    local_58->PromptCacheMissTokens = local_1b0;
    s_00.len = iStack0000000000000190;
    s_00.str = pcStack0000000000000188;
    iVar4 = runtime::runtime_countrunes(s_00);
    if (iVar4 + -1 == iVar5) {
      c_09.data = pvStack0000000000000170;
      c_09.tab = prStack0000000000000168;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???] */
      sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_09);
      if (sVar11.len == 0) {
        iVar4 = 0;
        iVar8 = 0;
        local_f0 = (uint8 *)0x0;
      }
      else {
        c_10.data = pvStack0000000000000170;
        c_10.tab = prStack0000000000000168;
        sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_10);
        _Var14 = runtime::runtime_stringtoslicebyte(&local_198,(string)sVar11);
        bVar2 = encoding/json::encoding_json_Valid(_Var14);
        if (bVar2) {
          c_11.data = pvStack0000000000000170;
          c_11.tab = prStack0000000000000168;
          sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_11);
          _Var14 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar11);
          iVar4 = _Var14.cap;
          iVar8 = _Var14.len;
          local_f0 = _Var14.array;
        }
        else {
          iVar4 = 0;
          iVar8 = 0;
          local_f0 = (uint8 *)0x0;
        }
      }
      c_12.data = pvStack0000000000000170;
      c_12.tab = prStack0000000000000168;
      sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_12);
      if (sVar11.len == 0) {
        local_30 = 0;
        local_28 = 0;
        local_e0 = (uint8 *)0x0;
      }
      else {
        c_13.data = pvStack0000000000000170;
        c_13.tab = prStack0000000000000168;
        sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_13);
        _Var14 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar11);
        local_28 = _Var14.cap;
        local_30 = _Var14.len;
        local_e0 = _Var14.array;
      }
      c_14.data = pvStack0000000000000170;
      c_14.tab = prStack0000000000000168;
      local_1a0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_14);
      c_15.data = pvStack0000000000000170;
      c_15.tab = prStack0000000000000168;
      local_1a8 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_15);
      c_16.data = pvStack0000000000000170;
      c_16.tab = prStack0000000000000168;
      local_1b0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_16);
      c_17.data = pvStack0000000000000170;
      c_17.tab = prStack0000000000000168;
      local_1b8 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_17);
      c_18.data = pvStack0000000000000170;
      c_18.tab = prStack0000000000000168;
      local_1c0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_18);
      c_19.data = pvStack0000000000000170;
      c_19.tab = prStack0000000000000168;
      local_1c8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_19);
      c_20.data = pvStack0000000000000170;
      c_20.tab = prStack0000000000000168;
      local_1d0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_20);
      local_58 = runtime::runtime_newobject
                           (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                             .Type);
      local_58->PromptTokens = local_1a0;
      local_58->CompletionTokens = local_1a8;
      local_58->TotalTokens = local_1b0 + local_1b8;
      local_58->PromptCacheHitTokens = local_1c0;
      local_58->PromptCacheMissTokens = local_1c8 - local_1d0;
      local_50 = local_f0;
      local_38 = local_e0;
      local_48 = iVar8;
      local_40 = iVar4;
    }
    pvVar6 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                         .Type,&local_a8);
    v.data = pvVar6;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
    ;
    mVar15 = encoding/json::encoding_json_Marshal(v);
    local_f8 = mVar15.~r0.array;
    paVar7 = runtime::runtime_newobject
                       (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    (paVar7->Data).len = mVar15.~r0.len;
    (paVar7->Data).cap = mVar15.~r0.cap;
    (paVar7->Data).array = local_f8;
    sVar1.len = iStack0000000000000180;
    sVar1.str = pcStack0000000000000178;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
              (paStack0000000000000160->es,sVar1,paVar7);
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_f8,mVar15.~r0.len);
    sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)ZEXT816(0),sVar12);
    iVar5 = sVar12.len;
    local_e8 = sVar12.str;
    iVar4 = math/rand::math_rand_Intn(100);
    time::time_Sleep(iVar4 * 1000000);
  }
  ctx.data = pvStack0000000000000170;
  ctx.tab = prStack0000000000000168;
  bVar3 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar3) {
    sVar12 = strconv::strconv_FormatInt(0,10);
    pvVar6 = runtime::runtime_convTstring(sVar12);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"status",6,&string___String_type,pvVar6);
    val_00.len = iStack0000000000000190;
    val_00.str = pcStack0000000000000188;
    pvVar6 = runtime::runtime_convTstring(val_00);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar6);
    val_01.len = iVar5;
    val_01.str = local_e8;
    pvVar6 = runtime::runtime_convTstring(val_01);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar6);
    c_21.data = pvStack0000000000000170;
    c_21.tab = prStack0000000000000168;
    local_d8 = (go_uber_org_zap_SugaredLogger *)
               app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_21);
    sVar11 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                       (paStack0000000000000160);
    local_b8 = piVar9;
    pvStack_b0 = (unsafe_Pointer)uVar10;
    pvStack_b0 = runtime::runtime_convTstring((string)sVar11);
    local_b8 = &string___String_type;
    _Var16.len = 1;
    _Var16.array = (interface___ *)&local_b8;
    _Var16.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_d8,_Var16);
  }
  iVar4 = math/rand::math_rand_Intn(100);
  time::time_Sleep(iVar4 * 1000000);
  return;
}

