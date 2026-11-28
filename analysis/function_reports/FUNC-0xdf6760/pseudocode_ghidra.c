// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEvaluate  (FUNC-0xdf6760, entry 0xdf6760)


/* WARNING: Removing unreachable block (ram,0x00df6c09) */
/* WARNING: Removing unreachable block (ram,0x00df6aed) */
/* WARNING: Removing unreachable block (ram,0x00df6864) */
/* WARNING: Removing unreachable block (ram,0x00df67b6) */
/* WARNING: Removing unreachable block (ram,0x00df6819) */
/* WARNING: Removing unreachable block (ram,0x00df68b5) */
/* WARNING: Removing unreachable block (ram,0x00df6bb6) */
/* WARNING: Removing unreachable block (ram,0x00df6ce8) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).CompletionsEvaluate(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsEvaluateParam param, encoding/json.RawMessage
   ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021e86a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:427
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).CompletionsEvaluate(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*service) CompletionsEvaluate(core.Context,
   chat_service.CompletionsEvaluateParam) (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__CompletionsEvaluate
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsEvaluateParam param_3)

{
  app_pkg_r3labs_sse_Server *self_00;
  app_internal_web_service_chat_service_CompletionsEvaluateParam aVar1;
  app_internal_web_service_chat_service_CompletionsEvaluateParam *dest;
  bool *pbVar2;
  unsafe_Pointer pvVar3;
  go_uber_org_zap_SugaredLogger *pgVar4;
  struct___F_uintptr__X0_core_Context__X1__chat_service_CompletionsEvaluateParam__X2__chat_service_service__X3_string__
  *fn;
  net_http_Header h;
  string (*pasVar5) [1];
  undefined8 *puVar6;
  net_http_Request *pnVar7;
  net_http_ResponseWriter_itab *pnVar8;
  void *self_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar9;
  internal_abi_Type *piVar10;
  undefined8 uVar11;
  any v;
  any v_00;
  string sVar12;
  github_com_gin_gonic_gin_ResponseWriter gVar13;
  string sVar14;
  __uint8 _Var15;
  multireturn___byte_error_ mVar16;
  multireturn___byte_error_ mVar17;
  multireturn_string_error_int_ mVar18;
  multireturn_string_error_int_ mVar19;
  multireturn_encoding_json_RawMessage_error_int_ mVar20;
  multireturn_encoding_json_RawMessage_error_int_ mVar21;
  multireturn_encoding_json_RawMessage_error_int_ mVar22;
  net_http_ResponseWriter nVar23;
  __interface___ _Var24;
  __interface___ _Var25;
  __interface___ _Var26;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 auStackY_230 [128];
  string in_stack_fffffffffffffe50;
  interface___ in_stack_fffffffffffffe60;
  undefined1 in_stack_fffffffffffffe70 [176];
  undefined1 auStack_de [166];
  internal_abi_Type *local_38;
  unsafe_Pointer pvStack_30;
  internal_abi_Type *local_28;
  string *psStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvaluateParam * &param@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: []uint8 messageJson@[???] */
  self_01 = param_2.data;
  pvVar9 = param_2.tab;
  piVar10 = (internal_abi_Type *)0x0;
  uVar11 = 0;
  while (auStack_de + -0x52 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  dest = runtime::runtime_newobject
                   (&app_internal_web_service_chat_service_CompletionsEvaluateParam___Struct_type.
                     Type);
  runtime::runtime_duffcopy_0047468a(dest,&param_3);
  if (dest->Stream == (bool *)0x0) {
                    /* Unresolved local var: bool * &stream@[???] */
    pbVar2 = runtime::runtime_newobject(&bool___Bool_type);
    dest->Stream = pbVar2;
  }
  if (dest->ContentFilter == (bool *)0x0) {
                    /* Unresolved local var: bool * &contentFilter@[???] */
    pbVar2 = runtime::runtime_newobject(&bool___Bool_type);
    *pbVar2 = true;
    dest->ContentFilter = pbVar2;
  }
  if (dest->ContentFilterAzure == (bool *)0x0) {
                    /* Unresolved local var: bool * &contentFilterAzure@[???] */
    pbVar2 = runtime::runtime_newobject(&bool___Bool_type);
    *pbVar2 = true;
    dest->ContentFilterAzure = pbVar2;
  }
  if (dest->ContentFilterAzure != (bool *)0x0) {
    (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
  }
  pvVar3 = runtime::runtime_convT
                     (&app_internal_web_service_chat_service_CompletionsEvaluateParam___Struct_type.
                       Type,dest);
  v.data = pvVar3;
  v.tab = (interface____itab *)
          &app_internal_web_service_chat_service_CompletionsEvaluateParam___Struct_type;
  mVar16 = encoding/json::encoding_json_Marshal(v);
  pvVar3 = runtime::runtime_convTslice((__byte)dest->Messages);
  v_00.data = pvVar3;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate___Slice_type
  ;
  mVar17 = encoding/json::encoding_json_Marshal(v_00);
  pgVar4 = (go_uber_org_zap_SugaredLogger *)
           app/internal/pkg/log::app_internal_pkg_log_NewLogger
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_28 = &string___String_type;
  psStack_20 = &gostr_completions_evaluate_request_par;
  local_18 = piVar10;
  pvStack_10 = (unsafe_Pointer)uVar11;
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar16.~r0.array,mVar16.~r0.len)
  ;
  pvStack_10 = runtime::runtime_convTstring(sVar12);
  local_18 = &string___String_type;
  _Var24.len = 2;
  _Var24.array = (interface___ *)&local_28;
  _Var24.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar4,_Var24);
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar16.~r0.array,mVar16.~r0.len)
  ;
  runtime::runtime_convTstring(sVar12);
  (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar17.~r0.array,mVar17.~r0.len)
  ;
  runtime::runtime_convTstring(sVar12);
  (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
  (dest->Model).len = 0xc;
  (dest->Model).str = "360GPT_S2_V9";
  if (*dest->Stream == false) {
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: error err@[???] */
    runtime::runtime_duffcopy_0047468a(auStackY_230 + 0x80,dest);
    aVar1.Messages.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
          *)in_stack_fffffffffffffe60.tab;
    aVar1.Messages.len = (int)in_stack_fffffffffffffe60.data;
    aVar1.Model = in_stack_fffffffffffffe50;
    aVar1.Messages.cap = in_stack_fffffffffffffe70._0_8_;
    aVar1.Functions.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct
          *)in_stack_fffffffffffffe70._8_8_;
    aVar1.Functions.len = in_stack_fffffffffffffe70._16_8_;
    aVar1.Functions.cap = in_stack_fffffffffffffe70._24_8_;
    aVar1.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffe70._32_8_;
    aVar1.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffe70._40_8_;
    aVar1.Temperature = (float64 *)in_stack_fffffffffffffe70._48_8_;
    aVar1.TopP = (float64 *)in_stack_fffffffffffffe70._56_8_;
    aVar1.N = (int *)in_stack_fffffffffffffe70._64_8_;
    aVar1.Stream = (bool *)in_stack_fffffffffffffe70._72_8_;
    aVar1.Stop = (interface___ *)in_stack_fffffffffffffe70._80_8_;
    aVar1.MaxTokens = (int *)in_stack_fffffffffffffe70._88_8_;
    aVar1.PresencePenalty = (float64 *)in_stack_fffffffffffffe70._96_8_;
    aVar1.FrequencyPenalty = (float64 *)in_stack_fffffffffffffe70._104_8_;
    aVar1.LogitBias = (map_int_int *)in_stack_fffffffffffffe70._112_8_;
    aVar1.User = (string *)in_stack_fffffffffffffe70._120_8_;
    aVar1.RepetitionPenalty = (float64 *)in_stack_fffffffffffffe70._128_8_;
    aVar1.TopK = (int *)in_stack_fffffffffffffe70._136_8_;
    aVar1.Beam = (int *)in_stack_fffffffffffffe70._144_8_;
    aVar1.NumBeams = (int *)in_stack_fffffffffffffe70._152_8_;
    aVar1.ContentFilter = (bool *)in_stack_fffffffffffffe70._160_8_;
    aVar1.ContentFilterAzure = (bool *)in_stack_fffffffffffffe70._168_8_;
    mVar22 = app_internal_web_service_chat_service___service__doProcessQuestionNotStreamForEvaluate
                       (self,param_2,aVar1);
    return mVar22;
  }
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: string streamId@[???]
                       Unresolved local var: error err@[???] */
  mVar18 = app_internal_web_service_chat_service___service__getStreamId(self);
  if (mVar18.~r1.tab != (runtime_itab *)0x0) {
    sVar12 = strconv::strconv_FormatInt(mVar18.~r2,10);
    runtime::runtime_convTstring(sVar12);
    (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
    (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
    _Var15 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar18.~r2);
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var15.array,_Var15.len);
    runtime::runtime_convTstring(sVar12);
    (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
    pgVar4 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    sVar14 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
    local_38 = piVar10;
    pvStack_30 = (unsafe_Pointer)uVar11;
    pvStack_30 = runtime::runtime_convTstring((string)sVar14);
    local_38 = &string___String_type;
    _Var26.len = 1;
    _Var26.array = (interface___ *)&local_38;
    _Var26.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar4,_Var26);
    mVar22.~r1.tab = (error_itab *)mVar18.~r1.tab;
    mVar22.~r1.data = (unsafe_Pointer)mVar18.~r1.data;
    mVar22.~r2 = mVar18.~r2;
    mVar22.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar22;
  }
  mVar19 = app_internal_web_service_chat_service___service__setStreamParams
                     (self,param_2,(string)mVar18.~r0);
  if (mVar19.~r1.tab == (error_itab *)0x0) {
    fn = runtime::runtime_newobject
                   (&struct___F_uintptr__X0_core_Context__X1__chat_service_CompletionsEvaluateParam__X2__chat_service_service__X3_string_____Struct_type
                     .Type);
    fn->F = (uintptr)app_internal_web_service_chat_service___service__CompletionsEvaluate_func1;
    (fn->X0).tab = pvVar9;
    (fn->X0).data = self_01;
    fn->X1 = dest;
    fn->X2 = self;
    (fn->X3).len = mVar18.~r0.len;
    (fn->X3).str = (char *)mVar18.~r0.str;
    runtime::runtime_newproc((runtime_funcval *)fn);
    gVar13 = (*pvVar9->ResponseWriter)(self_01);
    h = (*(gVar13.tab)->Header)(gVar13.data);
    sVar12.len = 0x11;
    sVar12.str = &DAT_010ffc2c;
    sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar12);
    pasVar5 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*pasVar5)[0].len = 2;
    (*pasVar5)[0].str = "no";
    puVar6 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,h,sVar12);
    puVar6[1] = 1;
    puVar6[2] = 1;
    *puVar6 = pasVar5;
    gVar13 = (*pvVar9->ResponseWriter)(self_01);
    pnVar7 = (*pvVar9->Request)(self_01);
    self_00 = self->es;
    pnVar8 = (net_http_ResponseWriter_itab *)
             runtime::runtime_convI2I
                       (&net/http::net_http_ResponseWriter___Interface_type,
                        (runtime_itab *)gVar13.tab);
    nVar23.data = gVar13.data;
    nVar23.tab = pnVar8;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__ServeHTTP(self_00,nVar23,pnVar7);
    mVar20.~r1.tab = (error_itab *)0x0;
    mVar20.~r1.data = (unsafe_Pointer)0x0;
    mVar20.~r0.array = (uint8 *)0x0;
    mVar20.~r0.len = 0;
    mVar20.~r0.cap = 0;
    mVar20.~r2 = 0;
    return mVar20;
  }
  sVar12 = strconv::strconv_FormatInt(mVar19.~r2,10);
  runtime::runtime_convTstring(sVar12);
  (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
  (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
  _Var15 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar19.~r2);
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var15.array,_Var15.len);
  runtime::runtime_convTstring(sVar12);
  (*pvVar9->Set)(self_01,in_stack_fffffffffffffe50,in_stack_fffffffffffffe60);
  pgVar4 = (go_uber_org_zap_SugaredLogger *)
           app/internal/pkg/log::app_internal_pkg_log_NewLogger
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  sVar14 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
  local_38 = piVar10;
  pvStack_30 = (unsafe_Pointer)uVar11;
  pvStack_30 = runtime::runtime_convTstring((string)sVar14);
  local_38 = &string___String_type;
  _Var25.len = 1;
  _Var25.array = (interface___ *)&local_38;
  _Var25.cap = 1;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar4,_Var25);
  mVar21.~r1.tab = (error_itab *)mVar19.~r1.tab;
  mVar21.~r1.data = (unsafe_Pointer)mVar19.~r1.data;
  mVar21.~r2 = mVar19.~r2;
  mVar21.~r0 = (encoding_json_RawMessage)ZEXT824(0);
  return mVar21;
}

