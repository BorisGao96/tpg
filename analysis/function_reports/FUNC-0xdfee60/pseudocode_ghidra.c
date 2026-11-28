// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEval.func1  (FUNC-0xdfee60, entry 0xdfee60)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEval.func1(void)
   Golang function info: {@address 021e89a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:812
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEval.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionForEval_func1
               (struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2_chat_service_CompletionsEvalParam__X3_chan_struct_____X4_chan__sse_Event__
                *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string sVar3;
  string sVar4;
  string sVar5;
  string sVar6;
  string sVar7;
  string sVar8;
  interface___ iVar9;
  interface___ iVar10;
  interface___ iVar11;
  interface___ iVar12;
  interface___ iVar13;
  interface___ iVar14;
  encoding_json_RawMessage eVar15;
  bool bVar16;
  void *pvVar17;
  void *extraout_RAX;
  void *extraout_RAX_00;
  internal_abi_Type *piVar18;
  undefined8 uVar19;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  string sVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar21;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  multireturn_error_int_ mVar22;
  __uint8 _Var23;
  multireturn_encoding_json_RawMessage_error_int_ mVar24;
  __interface___ _Var25;
  __interface___ _Var26;
  string substr;
  char *pcVar27;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar28;
  unsafe_Pointer pvVar29;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar30;
  unsafe_Pointer pvVar31;
  int iVar32;
  bool *pbVar33;
  int *piVar34;
  app_internal_web_service_chat_service_service *local_58;
  chan_struct___ local_50;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_48;
  uint8 *local_40;
  chan__sse_Event local_38;
  go_uber_org_zap_SugaredLogger *local_30;
  internal_abi_Type *local_20;
  unsafe_Pointer pvStack_18;
  undefined **local_10;
  
  piVar18 = (internal_abi_Type *)0x0;
  uVar19 = 0;
                    /* Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: chan_struct_{} replySigOpenai@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanOpenai@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: encoding/json.RawMessage modelParams@[???]
                       Unresolved local var: error err@[???] */
  while (&local_58 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_58 = _context->X0;
  pvVar1 = (_context->X1).tab;
  local_38 = (_context->X1).data;
  local_48 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)_context->X4;
  local_50 = _context->X3;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__doProcessQuestionForEval_func1_1_019c09c0
  ;
  pcVar27 = (_context->X2).Model.str;
  pvVar29 = (unsafe_Pointer)(_context->X2).Model.len;
  paVar30 = (_context->X2).Dialogue.array;
  pvVar31 = (unsafe_Pointer)(_context->X2).Dialogue.len;
  iVar32 = (_context->X2).Dialogue.cap;
  pbVar33 = (_context->X2).Stream;
  piVar34 = (_context->X2).MaxTokens;
  mVar24 = app_internal_web_service_chat_service___service__getModelParamForEval
                     (local_58,_context->X1,_context->X2);
  local_40 = mVar24.~r0.array;
  if (mVar24.~r1.tab != (error_itab *)0x0) {
    ctx_00.data = local_38;
    ctx_00.tab = (runtime_itab *)pvVar1;
    bVar16 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00);
    pvVar17 = (void *)CONCAT71(ctx_00.tab._1_7_,bVar16);
    if (!bVar16) {
      sVar20 = strconv::strconv_FormatInt(mVar24.~r2,10);
      runtime::runtime_convTstring(sVar20);
      sVar20.len = (int)pvVar29;
      sVar20.str = pcVar27;
      iVar12.data = pvVar31;
      iVar12.tab = (interface____itab *)paVar30;
      (*pvVar1->Set)(local_38,sVar20,iVar12);
      sVar6.len = (int)pvVar29;
      sVar6.str = pcVar27;
      iVar13.data = pvVar31;
      iVar13.tab = (interface____itab *)paVar30;
      (*pvVar1->Set)(local_38,sVar6,iVar13);
      _Var23 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar24.~r2);
      sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var23.array,_Var23.len);
      runtime::runtime_convTstring(sVar20);
      sVar7.len = (int)pvVar29;
      sVar7.str = pcVar27;
      iVar14.data = pvVar31;
      iVar14.tab = (interface____itab *)paVar30;
      (*pvVar1->Set)(local_38,sVar7,iVar14);
      c_00.data = local_38;
      c_00.tab = (runtime_itab *)pvVar1;
      local_30 = (go_uber_org_zap_SugaredLogger *)
                 app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
      sVar21 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(local_58);
      local_20 = piVar18;
      pvStack_18 = (unsafe_Pointer)uVar19;
      pvStack_18 = runtime::runtime_convTstring((string)sVar21);
      local_20 = &string___String_type;
      _Var26.len = 1;
      _Var26.array = (interface___ *)&local_20;
      _Var26.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_30,_Var26);
      pvVar17 = extraout_RAX_00;
    }
    app_internal_web_service_chat_service___service__doProcessQuestionForEval_func1_1(pvVar17);
    return;
  }
  if (((_context->X2).Model.len < 6) ||
     (pvVar17 = (void *)runtime::runtime_memequal
                                  ((_context->X2).Model.str,"360GPT",6,0,mVar24.~r1.data),
     (char)pvVar17 == '\0')) {
    substr.len = 6;
    substr.str = "360gpt";
    pvVar17 = (void *)strings::strings_Index((_context->X2).Model,substr);
    bVar16 = -1 < (int)pvVar17;
  }
  else {
    bVar16 = true;
  }
  if (bVar16) {
    vVar2.data = pvVar29;
    vVar2.tab = local_48;
    sVar8.len = (int)pvVar31;
    sVar8.str = (char *)paVar30;
    eVar15.len = (int)pbVar33;
    eVar15.array = (uint8 *)iVar32;
    eVar15.cap = (int)piVar34;
    pvVar28 = local_48;
    mVar22 = (*((local_58->soModel).tab)->GetResult)
                       ((local_58->soModel).data,vVar2,sVar8,eVar15,(chan_struct___)pvVar1,local_38)
    ;
    pvVar17 = (void *)0x0;
    if (mVar22.~r0.tab != (error_itab *)0x0) {
      ctx.data = local_38;
      ctx.tab = (runtime_itab *)pvVar1;
      bVar16 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
      pvVar17 = (void *)CONCAT71(ctx.tab._1_7_,bVar16);
      if (!bVar16) {
        sVar20 = strconv::strconv_FormatInt(mVar22.~r1,10);
        runtime::runtime_convTstring(sVar20);
        sVar3.len = (int)pvVar29;
        sVar3.str = (char *)pvVar28;
        iVar9.data = pvVar31;
        iVar9.tab = (interface____itab *)paVar30;
        (*pvVar1->Set)(local_38,sVar3,iVar9);
        sVar4.len = (int)pvVar29;
        sVar4.str = (char *)pvVar28;
        iVar10.data = pvVar31;
        iVar10.tab = (interface____itab *)paVar30;
        (*pvVar1->Set)(local_38,sVar4,iVar10);
        _Var23 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar22.~r1);
        sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var23.array,_Var23.len);
        runtime::runtime_convTstring(sVar20);
        sVar5.len = (int)pvVar29;
        sVar5.str = (char *)pvVar28;
        iVar11.data = pvVar31;
        iVar11.tab = (interface____itab *)paVar30;
        (*pvVar1->Set)(local_38,sVar5,iVar11);
        c.data = local_38;
        c.tab = (runtime_itab *)pvVar1;
        local_30 = (go_uber_org_zap_SugaredLogger *)
                   app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
        sVar21 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (local_58);
        local_20 = piVar18;
        pvStack_18 = (unsafe_Pointer)uVar19;
        pvStack_18 = runtime::runtime_convTstring((string)sVar21);
        local_20 = &string___String_type;
        _Var25.len = 1;
        _Var25.array = (interface___ *)&local_20;
        _Var25.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_30,_Var25);
        pvVar17 = extraout_RAX;
      }
      app_internal_web_service_chat_service___service__doProcessQuestionForEval_func1_1(pvVar17);
      return;
    }
  }
  app_internal_web_service_chat_service___service__doProcessQuestionForEval_func1_1(pvVar17);
  return;
}

