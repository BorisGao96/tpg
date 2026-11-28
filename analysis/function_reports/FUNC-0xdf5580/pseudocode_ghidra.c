// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).Completions  (FUNC-0xdf5580, entry 0xdf5580)


/* WARNING: Removing unreachable block (ram,0x00df58aa) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).Completions(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, encoding/json.RawMessage ~r0, error
   ~r1, int ~r2)
   Golang function info: {@address 021e8558 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:176
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).Completions(???, struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*service) Completions(core.Context,
   chat_service.CompletionsParam) (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::app_internal_web_service_chat_service___service__Completions
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsParam param_3)

{
  __byte val;
  string sVar1;
  string sVar2;
  string sVar3;
  string sVar4;
  string sVar5;
  string sVar6;
  string sVar7;
  app_internal_web_service_chat_service_CompletionsParam aVar8;
  app_internal_web_service_chat_service_CompletionsParam aVar9;
  net_http_Request *req;
  unsafe_Pointer pvVar10;
  app_internal_web_service_chat_service_CompletionsParam *v;
  go_uber_org_zap_SugaredLogger *self_00;
  void *self_01;
  int iVar11;
  char *pcVar12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  string sVar16;
  any v_00;
  any v_01;
  any v_02;
  any v_03;
  string sVar17;
  string val_00;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var18;
  multireturn___byte_error_ mVar19;
  multireturn___byte_error_ mVar20;
  multireturn___byte_error_ mVar21;
  multireturn_encoding_json_RawMessage_error_int_ mVar22;
  any v_04;
  __interface___ _Var23;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 auStackY_2a8 [128];
  char *in_stack_fffffffffffffdd8;
  int in_stack_fffffffffffffde0;
  interface___ in_stack_fffffffffffffde8;
  undefined1 in_stack_fffffffffffffdf8 [312];
  internal_abi_Type *local_48;
  string *psStack_40;
  internal_abi_Type *local_38;
  unsafe_Pointer pvStack_30;
  internal_abi_SliceType *local_28;
  unsafe_Pointer pvStack_20;
  string local_18;
  
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &tmpParam@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: []uint8 paramTmpJson@[???]
                       Unresolved local var: []uint8 messagesTmpJson@[???]
                       Unresolved local var: string userVal@[???] */
  self_01 = param_2.data;
  pvVar13 = param_2.tab;
  uVar14 = 0;
  uVar15 = 0;
  while (auStackY_2a8 + 0x100 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (param_3.Stream == (bool *)0x0) {
                    /* Unresolved local var: bool * &stream@[???] */
    param_3.Stream = runtime::runtime_newobject(&bool___Bool_type);
  }
  if (param_3.ContentFilter == (bool *)0x0) {
                    /* Unresolved local var: bool * &contentFilter@[???] */
    param_3.ContentFilter = runtime::runtime_newobject(&bool___Bool_type);
    *param_3.ContentFilter = true;
  }
  if (param_3.ContentFilterAzure == (bool *)0x0) {
                    /* Unresolved local var: bool * &contentFilterAzure@[???] */
    param_3.ContentFilterAzure = runtime::runtime_newobject(&bool___Bool_type);
    *param_3.ContentFilterAzure = true;
  }
  if (param_3.FallbackThreshold == (float64 *)0x0) {
                    /* Unresolved local var: float64 * &tmp@[???] */
    param_3.FallbackThreshold = runtime::runtime_newobject(&float64___Float64_type);
    *param_3.FallbackThreshold = 1.0;
  }
  if (param_3.ContentFilterAzure != (bool *)0x0) {
    sVar17.len = in_stack_fffffffffffffde0;
    sVar17.str = in_stack_fffffffffffffdd8;
    (*pvVar13->Set)(self_01,sVar17,in_stack_fffffffffffffde8);
  }
  if (param_3.Tools.len != 0) {
                    /* Unresolved local var: []uint8 reportJson@[???]
                       Unresolved local var: error reportErr@[???] */
    req = (net_http_Request *)(*pvVar13->Request)(self_01);
    sVar16 = app_internal_web_service_chat_service_buildPlatformURL(req);
    val.len = param_3.Tools.len;
    val.array = (uint8 *)param_3.Tools.array;
    val.cap = param_3.Tools.cap;
    pvStack_20 = runtime::runtime_convTslice(val);
    local_28 = &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct___Slice_type
    ;
    local_18 = sVar16;
    pvVar10 = runtime::runtime_convT
                        (&app_internal_web_service_chat_service_agentToolsReportPayload___Struct_type
                          .Type,&local_28);
    v_00.data = pvVar10;
    v_00.tab = (interface____itab *)
               &app_internal_web_service_chat_service_agentToolsReportPayload___Struct_type;
    mVar19 = encoding/json::encoding_json_Marshal(v_00);
    if (mVar19.~r1.tab == (error_itab *)0x0) {
      app/internal/pkg/kafka_reporter::app_internal_pkg_kafka_reporter_ReportAgentTools
                ((__uint8)mVar19.~r0);
    }
  }
  app_internal_web_service_chat_service___service__reportToolCallMessages(self);
  pvVar10 = runtime::runtime_convT
                      (&app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                       &param_3);
  v_01.data = pvVar10;
  v_01.tab = (interface____itab *)
             &app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar19 = encoding/json::encoding_json_Marshal(v_01);
  v = runtime::runtime_newobject
                (&app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  v_04.data = v;
  v_04.tab = (interface____itab *)
             &_app_internal_web_service_chat_service_CompletionsParam___Pointer_type;
  encoding/json::encoding_json_Unmarshal(mVar19.~r0,v_04);
  _Var18.array = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                  *)(v->Messages).array;
  _Var18.len = (v->Messages).len;
  _Var18.cap = (v->Messages).cap;
  _Var18 = app_internal_web_service_chat_service_trimMessagesImgBase64(_Var18);
  (v->Messages).len = _Var18.len;
  (v->Messages).cap = _Var18.cap;
  (v->Messages).array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       _Var18.array;
  pvVar10 = runtime::runtime_convT
                      (&app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,v)
  ;
  v_02.data = pvVar10;
  v_02.tab = (interface____itab *)
             &app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar20 = encoding/json::encoding_json_Marshal(v_02);
  pvVar10 = runtime::runtime_convTslice((__byte)v->Messages);
  v_03.data = pvVar10;
  v_03.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
  ;
  mVar21 = encoding/json::encoding_json_Marshal(v_03);
  if (param_3.User == (string *)0x0) {
    iVar11 = 0;
    pcVar12 = (char *)0x0;
  }
  else {
    pcVar12 = (param_3.User)->str;
    iVar11 = (param_3.User)->len;
  }
  self_00 = (go_uber_org_zap_SugaredLogger *)
            app/internal/pkg/log::app_internal_pkg_log_NewLogger
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_48 = &string___String_type;
  psStack_40 = &gostr_completions_request_params_;
  local_38 = (internal_abi_Type *)uVar14;
  pvStack_30 = (unsafe_Pointer)uVar15;
  sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar19.~r0.array,mVar19.~r0.len)
  ;
  pvStack_30 = runtime::runtime_convTstring(sVar17);
  local_38 = &string___String_type;
  _Var23.len = 2;
  _Var23.array = (interface___ *)&local_48;
  _Var23.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(self_00,_Var23);
  sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar20.~r0.array,mVar20.~r0.len)
  ;
  runtime::runtime_convTstring(sVar17);
  sVar1.len = in_stack_fffffffffffffde0;
  sVar1.str = in_stack_fffffffffffffdd8;
  (*pvVar13->Set)(self_01,sVar1,in_stack_fffffffffffffde8);
  sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar21.~r0.array,mVar21.~r0.len)
  ;
  runtime::runtime_convTstring(sVar17);
  sVar2.len = in_stack_fffffffffffffde0;
  sVar2.str = in_stack_fffffffffffffdd8;
  (*pvVar13->Set)(self_01,sVar2,in_stack_fffffffffffffde8);
  sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar21.~r0.array,mVar21.~r0.len)
  ;
  runtime::runtime_convTstring(sVar17);
  sVar3.len = in_stack_fffffffffffffde0;
  sVar3.str = in_stack_fffffffffffffdd8;
  (*pvVar13->Set)(self_01,sVar3,in_stack_fffffffffffffde8);
  val_00.len = iVar11;
  val_00.str = pcVar12;
  runtime::runtime_convTstring(val_00);
  sVar4.len = in_stack_fffffffffffffde0;
  sVar4.str = in_stack_fffffffffffffdd8;
  (*pvVar13->Set)(self_01,sVar4,in_stack_fffffffffffffde8);
  runtime::runtime_convTstring(param_3.TraceId);
  sVar5.len = in_stack_fffffffffffffde0;
  sVar5.str = in_stack_fffffffffffffdd8;
  (*pvVar13->Set)(self_01,sVar5,in_stack_fffffffffffffde8);
  if (param_3.ContentFilter != (bool *)0x0) {
    sVar6.len = in_stack_fffffffffffffde0;
    sVar6.str = in_stack_fffffffffffffdd8;
    (*pvVar13->Set)(self_01,sVar6,in_stack_fffffffffffffde8);
  }
  if (param_3.Stream != (bool *)0x0) {
    sVar7.len = in_stack_fffffffffffffde0;
    sVar7.str = in_stack_fffffffffffffdd8;
    (*pvVar13->Set)(self_01,sVar7,in_stack_fffffffffffffde8);
  }
  if (*param_3.Stream == false) {
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???] */
    pcVar12 = param_3.Model.str;
    runtime::runtime_duffcopy_0047461a(auStackY_2a8 + 0x88,&param_3.Model.len);
    aVar9.Model.len = in_stack_fffffffffffffde0;
    aVar9.Model.str = pcVar12;
    aVar9.Messages.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
         in_stack_fffffffffffffde8.tab;
    aVar9.Messages.len = (int)in_stack_fffffffffffffde8.data;
    aVar9.Messages.cap = in_stack_fffffffffffffdf8._0_8_;
    aVar9.Functions.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct
          *)in_stack_fffffffffffffdf8._8_8_;
    aVar9.Functions.len = in_stack_fffffffffffffdf8._16_8_;
    aVar9.Functions.cap = in_stack_fffffffffffffdf8._24_8_;
    aVar9.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffdf8._32_8_;
    aVar9.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffdf8._40_8_;
    aVar9.Tools.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
         in_stack_fffffffffffffdf8._48_8_;
    aVar9.Tools.len = in_stack_fffffffffffffdf8._56_8_;
    aVar9.Tools.cap = in_stack_fffffffffffffdf8._64_8_;
    aVar9.ToolChoice.tab = (interface____itab *)in_stack_fffffffffffffdf8._72_8_;
    aVar9.ToolChoice.data = (unsafe_Pointer)in_stack_fffffffffffffdf8._80_8_;
    aVar9.Temperature = (float64 *)in_stack_fffffffffffffdf8._88_8_;
    aVar9.TopP = (float64 *)in_stack_fffffffffffffdf8._96_8_;
    aVar9.N = (int *)in_stack_fffffffffffffdf8._104_8_;
    aVar9.Stream = (bool *)in_stack_fffffffffffffdf8._112_8_;
    aVar9.Stop = (interface___ *)in_stack_fffffffffffffdf8._120_8_;
    aVar9.MaxTokens = (int *)in_stack_fffffffffffffdf8._128_8_;
    aVar9.PresencePenalty = (float64 *)in_stack_fffffffffffffdf8._136_8_;
    aVar9.FrequencyPenalty = (float64 *)in_stack_fffffffffffffdf8._144_8_;
    aVar9.LogitBias = (map_int_int *)in_stack_fffffffffffffdf8._152_8_;
    aVar9.Logprobs = (bool *)in_stack_fffffffffffffdf8._160_8_;
    aVar9.TopLogprobs = (int *)in_stack_fffffffffffffdf8._168_8_;
    aVar9.StreamOptions =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_StreamOptions *
         )in_stack_fffffffffffffdf8._176_8_;
    aVar9.Seed = (int *)in_stack_fffffffffffffdf8._184_8_;
    aVar9.User = (string *)in_stack_fffffffffffffdf8._192_8_;
    aVar9.TraceId.str = (char *)in_stack_fffffffffffffdf8._200_8_;
    aVar9.TraceId.len = in_stack_fffffffffffffdf8._208_8_;
    aVar9.RepetitionPenalty = (float64 *)in_stack_fffffffffffffdf8._216_8_;
    aVar9.TopK = (int *)in_stack_fffffffffffffdf8._224_8_;
    aVar9.Beam = (int *)in_stack_fffffffffffffdf8._232_8_;
    aVar9.NumBeams = (int *)in_stack_fffffffffffffdf8._240_8_;
    aVar9.ContentFilter = (bool *)in_stack_fffffffffffffdf8._248_8_;
    aVar9.ContentFilterAzure = (bool *)in_stack_fffffffffffffdf8._256_8_;
    aVar9.FallbackThreshold = (float64 *)in_stack_fffffffffffffdf8._264_8_;
    aVar9.ExtraBody = (map_string_interface___)in_stack_fffffffffffffdf8._272_8_;
    aVar9.App.str = (char *)in_stack_fffffffffffffdf8._280_8_;
    aVar9.App.len = in_stack_fffffffffffffdf8._288_8_;
    aVar9.Location.str = (char *)in_stack_fffffffffffffdf8._296_8_;
    aVar9.Location.len = in_stack_fffffffffffffdf8._304_8_;
    mVar22 = app_internal_web_service_chat_service___service__doProcessQuestionNotStream
                       (self,param_2,aVar9);
    return mVar22;
  }
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: error err@[???] */
  pcVar12 = param_3.Model.str;
  runtime::runtime_duffcopy_0047461a(auStackY_2a8 + 0x88,&param_3.Model.len);
  aVar8.Model.len = in_stack_fffffffffffffde0;
  aVar8.Model.str = pcVar12;
  aVar8.Messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       in_stack_fffffffffffffde8.tab;
  aVar8.Messages.len = (int)in_stack_fffffffffffffde8.data;
  aVar8.Messages.cap = in_stack_fffffffffffffdf8._0_8_;
  aVar8.Functions.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct *)
       in_stack_fffffffffffffdf8._8_8_;
  aVar8.Functions.len = in_stack_fffffffffffffdf8._16_8_;
  aVar8.Functions.cap = in_stack_fffffffffffffdf8._24_8_;
  aVar8.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffdf8._32_8_;
  aVar8.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffdf8._40_8_;
  aVar8.Tools.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
       in_stack_fffffffffffffdf8._48_8_;
  aVar8.Tools.len = in_stack_fffffffffffffdf8._56_8_;
  aVar8.Tools.cap = in_stack_fffffffffffffdf8._64_8_;
  aVar8.ToolChoice.tab = (interface____itab *)in_stack_fffffffffffffdf8._72_8_;
  aVar8.ToolChoice.data = (unsafe_Pointer)in_stack_fffffffffffffdf8._80_8_;
  aVar8.Temperature = (float64 *)in_stack_fffffffffffffdf8._88_8_;
  aVar8.TopP = (float64 *)in_stack_fffffffffffffdf8._96_8_;
  aVar8.N = (int *)in_stack_fffffffffffffdf8._104_8_;
  aVar8.Stream = (bool *)in_stack_fffffffffffffdf8._112_8_;
  aVar8.Stop = (interface___ *)in_stack_fffffffffffffdf8._120_8_;
  aVar8.MaxTokens = (int *)in_stack_fffffffffffffdf8._128_8_;
  aVar8.PresencePenalty = (float64 *)in_stack_fffffffffffffdf8._136_8_;
  aVar8.FrequencyPenalty = (float64 *)in_stack_fffffffffffffdf8._144_8_;
  aVar8.LogitBias = (map_int_int *)in_stack_fffffffffffffdf8._152_8_;
  aVar8.Logprobs = (bool *)in_stack_fffffffffffffdf8._160_8_;
  aVar8.TopLogprobs = (int *)in_stack_fffffffffffffdf8._168_8_;
  aVar8.StreamOptions =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_StreamOptions *)
       in_stack_fffffffffffffdf8._176_8_;
  aVar8.Seed = (int *)in_stack_fffffffffffffdf8._184_8_;
  aVar8.User = (string *)in_stack_fffffffffffffdf8._192_8_;
  aVar8.TraceId.str = (char *)in_stack_fffffffffffffdf8._200_8_;
  aVar8.TraceId.len = in_stack_fffffffffffffdf8._208_8_;
  aVar8.RepetitionPenalty = (float64 *)in_stack_fffffffffffffdf8._216_8_;
  aVar8.TopK = (int *)in_stack_fffffffffffffdf8._224_8_;
  aVar8.Beam = (int *)in_stack_fffffffffffffdf8._232_8_;
  aVar8.NumBeams = (int *)in_stack_fffffffffffffdf8._240_8_;
  aVar8.ContentFilter = (bool *)in_stack_fffffffffffffdf8._248_8_;
  aVar8.ContentFilterAzure = (bool *)in_stack_fffffffffffffdf8._256_8_;
  aVar8.FallbackThreshold = (float64 *)in_stack_fffffffffffffdf8._264_8_;
  aVar8.ExtraBody = (map_string_interface___)in_stack_fffffffffffffdf8._272_8_;
  aVar8.App.str = (char *)in_stack_fffffffffffffdf8._280_8_;
  aVar8.App.len = in_stack_fffffffffffffdf8._288_8_;
  aVar8.Location.str = (char *)in_stack_fffffffffffffdf8._296_8_;
  aVar8.Location.len = in_stack_fffffffffffffdf8._304_8_;
  mVar22 = app_internal_web_service_chat_service___service__doProcessQuestionStream
                     (self,param_2,aVar8);
  return mVar22;
}

