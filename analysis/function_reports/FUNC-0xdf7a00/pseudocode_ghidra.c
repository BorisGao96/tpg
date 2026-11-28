// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).CompletionsEval  (FUNC-0xdf7a00, entry 0xdf7a00)


/* WARNING: Removing unreachable block (ram,0x00df7dd0) */
/* WARNING: Removing unreachable block (ram,0x00df7b0c) */
/* WARNING: Removing unreachable block (ram,0x00df7a5a) */
/* WARNING: Removing unreachable block (ram,0x00df7ace) */
/* WARNING: Removing unreachable block (ram,0x00df7d80) */
/* WARNING: Removing unreachable block (ram,0x00df7ea8) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).CompletionsEval(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsEvalParam param, encoding/json.RawMessage ~r0,
   error ~r1, int ~r2)
   Golang function info: {@address 021e8748 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:529
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).CompletionsEval(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*service) CompletionsEval(core.Context,
   chat_service.CompletionsEvalParam) (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__CompletionsEval
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsEvalParam param_3)

{
  string sVar1;
  string sVar2;
  string sVar3;
  string sVar4;
  string sVar5;
  string sVar6;
  string sVar7;
  interface___ iVar8;
  interface___ iVar9;
  interface___ iVar10;
  interface___ iVar11;
  interface___ iVar12;
  interface___ iVar13;
  interface___ iVar14;
  interface___ iVar15;
  bool *pbVar16;
  unsafe_Pointer pvVar17;
  struct___F_uintptr__X0_core_Context__X1__chat_service_CompletionsEvalParam__X2__chat_service_service__X3_string__
  *fn;
  undefined8 *puVar18;
  net_http_ResponseWriter_itab *pnVar19;
  int64 iVar20;
  internal_abi_Type *piVar21;
  undefined8 uVar22;
  any v;
  any v_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar23;
  github_com_gin_gonic_gin_ResponseWriter gVar24;
  string s;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string sVar25;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  __uint8 _Var26;
  multireturn___byte_error_ mVar27;
  multireturn___byte_error_ mVar28;
  multireturn_string_error_int_ mVar29;
  multireturn_string_error_int_ mVar30;
  multireturn_encoding_json_RawMessage_error_int_ mVar31;
  multireturn_encoding_json_RawMessage_error_int_ mVar32;
  multireturn_encoding_json_RawMessage_error_int_ mVar33;
  string s_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar34;
  net_http_ResponseWriter nVar35;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar36;
  __interface___ _Var37;
  __interface___ _Var38;
  __interface___ _Var39;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  char *in_stack_fffffffffffffed8;
  int in_stack_fffffffffffffee0;
  interface____itab *in_stack_fffffffffffffee8;
  unsafe_Pointer in_stack_fffffffffffffef0;
  int local_a8;
  uint8 *local_a0;
  uint8 *local_98;
  uint8 *local_90;
  net_http_Header local_88;
  unsafe_Pointer local_80;
  app_pkg_r3labs_sse_Server *local_78;
  net_http_Request *local_70;
  github_com_gin_gonic_gin_ResponseWriter_itab *local_68;
  string (*local_60) [1];
  char *local_58;
  go_uber_org_zap_SugaredLogger *local_50;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_48;
  app_internal_web_service_chat_service_CompletionsEvalParam *local_40;
  internal_abi_Type *local_38;
  unsafe_Pointer pvStack_30;
  internal_abi_Type *local_28;
  string *psStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvalParam * &param@[???]
                       Unresolved local var: bool * &contentFilter@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: []uint8 messagesJson@[???] */
  vVar34.data = param_2.data;
  piVar21 = (internal_abi_Type *)0x0;
  uVar22 = 0;
  while (&local_a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_48 = param_2.tab;
  local_40 = runtime::runtime_newobject
                       (&app_internal_web_service_chat_service_CompletionsEvalParam___Struct_type.
                         Type);
  (local_40->Model).str = param_3.Model.str;
  (local_40->Model).len = param_3.Model.len;
  (local_40->Dialogue).array = param_3.Dialogue.array;
  (local_40->Dialogue).len = param_3.Dialogue.len;
  (local_40->Dialogue).cap = param_3.Dialogue.cap;
  local_40->Stream = param_3.Stream;
  local_40->MaxTokens = param_3.MaxTokens;
  local_40->ContentFilter = param_3.ContentFilter;
  if (local_40->Stream == (bool *)0x0) {
                    /* Unresolved local var: bool * &stream@[???] */
    pbVar16 = runtime::runtime_newobject(&bool___Bool_type);
    local_40->Stream = pbVar16;
  }
  pbVar16 = runtime::runtime_newobject(&bool___Bool_type);
  *pbVar16 = true;
  local_40->ContentFilter = pbVar16;
  pvVar17 = runtime::runtime_convT
                      (&app_internal_web_service_chat_service_CompletionsEvalParam___Struct_type.
                        Type,local_40);
  v.data = pvVar17;
  v.tab = (interface____itab *)
          &app_internal_web_service_chat_service_CompletionsEvalParam___Struct_type;
  mVar27 = encoding/json::encoding_json_Marshal(v);
  local_98 = mVar27.~r0.array;
  pvVar17 = runtime::runtime_convTslice((__byte)local_40->Dialogue);
  v_00.data = pvVar17;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
  ;
  mVar28 = encoding/json::encoding_json_Marshal(v_00);
  local_90 = mVar28.~r0.array;
  c.data = vVar34.data;
  c.tab = (runtime_itab *)local_48;
  local_50 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
  local_28 = &string___String_type;
  psStack_20 = &gostr_completions_eval_request_params_;
  local_18 = piVar21;
  pvStack_10 = (unsafe_Pointer)uVar22;
  sVar23 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_98,mVar27.~r0.len);
  pvStack_10 = runtime::runtime_convTstring(sVar23);
  local_18 = &string___String_type;
  _Var37.len = 2;
  _Var37.array = (interface___ *)&local_28;
  _Var37.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_50,_Var37);
  sVar23 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_98,mVar27.~r0.len);
  runtime::runtime_convTstring(sVar23);
  sVar23.len = in_stack_fffffffffffffee0;
  sVar23.str = in_stack_fffffffffffffed8;
  iVar8.data = in_stack_fffffffffffffef0;
  iVar8.tab = in_stack_fffffffffffffee8;
  (*local_48->Set)(vVar34.data,sVar23,iVar8);
  sVar23 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_90,mVar28.~r0.len);
  runtime::runtime_convTstring(sVar23);
  sVar1.len = in_stack_fffffffffffffee0;
  sVar1.str = in_stack_fffffffffffffed8;
  iVar9.data = in_stack_fffffffffffffef0;
  iVar9.tab = in_stack_fffffffffffffee8;
  (*local_48->Set)(vVar34.data,sVar1,iVar9);
  if (*local_40->Stream == false) {
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: error err@[???] */
    vVar36.data = vVar34.data;
    vVar36.tab = local_48;
    mVar33 = app_internal_web_service_chat_service___service__doProcessQuestionNotStreamForEval
                       (self,vVar36,*local_40);
    return mVar33;
  }
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: string streamId@[???]
                       Unresolved local var: error err@[???] */
  mVar29 = app_internal_web_service_chat_service___service__getStreamId(self);
  iVar20 = mVar29.~r2;
  local_80 = mVar29.~r1.data;
  local_a0 = mVar29.~r0.str;
  if (mVar29.~r1.tab != (runtime_itab *)0x0) {
    sVar23 = strconv::strconv_FormatInt(iVar20,10);
    runtime::runtime_convTstring(sVar23);
    sVar5.len = in_stack_fffffffffffffee0;
    sVar5.str = in_stack_fffffffffffffed8;
    iVar13.data = in_stack_fffffffffffffef0;
    iVar13.tab = in_stack_fffffffffffffee8;
    (*local_48->Set)(vVar34.data,sVar5,iVar13);
    sVar6.len = in_stack_fffffffffffffee0;
    sVar6.str = in_stack_fffffffffffffed8;
    iVar14.data = in_stack_fffffffffffffef0;
    iVar14.tab = in_stack_fffffffffffffee8;
    (*local_48->Set)(vVar34.data,sVar6,iVar14);
    _Var26 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(iVar20);
    sVar23 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var26.array,_Var26.len);
    runtime::runtime_convTstring(sVar23);
    sVar7.len = in_stack_fffffffffffffee0;
    sVar7.str = in_stack_fffffffffffffed8;
    iVar15.data = in_stack_fffffffffffffef0;
    iVar15.tab = in_stack_fffffffffffffee8;
    (*local_48->Set)(vVar34.data,sVar7,iVar15);
    c_01.data = vVar34.data;
    c_01.tab = (runtime_itab *)local_48;
    local_50 = (go_uber_org_zap_SugaredLogger *)
               app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
    sVar25 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
    local_38 = piVar21;
    pvStack_30 = (unsafe_Pointer)uVar22;
    pvStack_30 = runtime::runtime_convTstring((string)sVar25);
    local_38 = &string___String_type;
    _Var39.len = 1;
    _Var39.array = (interface___ *)&local_38;
    _Var39.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_50,_Var39);
    mVar33.~r1.data = local_80;
    mVar33.~r1.tab = (error_itab *)mVar29.~r1.tab;
    mVar33.~r2 = iVar20;
    mVar33.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar33;
  }
  vVar34.tab = local_48;
  mVar30 = app_internal_web_service_chat_service___service__setStreamParams
                     (self,vVar34,(string)mVar29.~r0);
  iVar20 = mVar30.~r2;
  local_80 = mVar30.~r1.data;
  if (mVar30.~r1.tab == (error_itab *)0x0) {
    fn = runtime::runtime_newobject
                   (&struct___F_uintptr__X0_core_Context__X1__chat_service_CompletionsEvalParam__X2__chat_service_service__X3_string_____Struct_type
                     .Type);
    fn->F = (uintptr)app_internal_web_service_chat_service___service__CompletionsEval_func1;
    (fn->X0).tab = local_48;
    (fn->X0).data = vVar34.data;
    fn->X1 = local_40;
    fn->X2 = self;
    (fn->X3).len = mVar29.~r0.len;
    (fn->X3).str = (char *)local_a0;
    runtime::runtime_newproc((runtime_funcval *)fn);
    gVar24 = (*local_48->ResponseWriter)(vVar34.data);
    local_88 = (*(gVar24.tab)->Header)(gVar24.data);
    s.len = 0x11;
    s.str = &DAT_010ffc2c;
    sVar23 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_a8 = sVar23.len;
    local_58 = sVar23.str;
    local_60 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_60)[0].len = 2;
    (*local_60)[0].str = "no";
    s_00.len = local_a8;
    s_00.str = local_58;
    puVar18 = runtime::runtime_mapassign_faststr
                        (&net/textproto::net_textproto_MIMEHeader___Map_type,local_88,s_00);
    puVar18[1] = 1;
    puVar18[2] = 1;
    *puVar18 = local_60;
    gVar24 = (*local_48->ResponseWriter)(vVar34.data);
    local_58 = gVar24.data;
    local_68 = gVar24.tab;
    local_70 = (*local_48->Request)(vVar34.data);
    local_78 = self->es;
    pnVar19 = (net_http_ResponseWriter_itab *)
              runtime::runtime_convI2I
                        (&net/http::net_http_ResponseWriter___Interface_type,
                         (runtime_itab *)local_68);
    nVar35.data = local_58;
    nVar35.tab = pnVar19;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__ServeHTTP(local_78,nVar35,local_70);
    mVar31.~r1.tab = (error_itab *)0x0;
    mVar31.~r1.data = (unsafe_Pointer)0x0;
    mVar31.~r0.array = (uint8 *)0x0;
    mVar31.~r0.len = 0;
    mVar31.~r0.cap = 0;
    mVar31.~r2 = 0;
    return mVar31;
  }
  sVar23 = strconv::strconv_FormatInt(iVar20,10);
  runtime::runtime_convTstring(sVar23);
  sVar2.len = in_stack_fffffffffffffee0;
  sVar2.str = in_stack_fffffffffffffed8;
  iVar10.data = in_stack_fffffffffffffef0;
  iVar10.tab = in_stack_fffffffffffffee8;
  (*local_48->Set)(vVar34.data,sVar2,iVar10);
  sVar3.len = in_stack_fffffffffffffee0;
  sVar3.str = in_stack_fffffffffffffed8;
  iVar11.data = in_stack_fffffffffffffef0;
  iVar11.tab = in_stack_fffffffffffffee8;
  (*local_48->Set)(vVar34.data,sVar3,iVar11);
  _Var26 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(iVar20);
  sVar23 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var26.array,_Var26.len);
  runtime::runtime_convTstring(sVar23);
  sVar4.len = in_stack_fffffffffffffee0;
  sVar4.str = in_stack_fffffffffffffed8;
  iVar12.data = in_stack_fffffffffffffef0;
  iVar12.tab = in_stack_fffffffffffffee8;
  (*local_48->Set)(vVar34.data,sVar4,iVar12);
  c_00.data = vVar34.data;
  c_00.tab = (runtime_itab *)local_48;
  local_50 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
  sVar25 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
  local_38 = piVar21;
  pvStack_30 = (unsafe_Pointer)uVar22;
  pvStack_30 = runtime::runtime_convTstring((string)sVar25);
  local_38 = &string___String_type;
  _Var38.len = 1;
  _Var38.array = (interface___ *)&local_38;
  _Var38.cap = 1;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_50,_Var38);
  mVar32.~r1.data = local_80;
  mVar32.~r1.tab = mVar30.~r1.tab;
  mVar32.~r2 = iVar20;
  mVar32.~r0 = (encoding_json_RawMessage)ZEXT824(0);
  return mVar32;
}

