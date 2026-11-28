// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1  (FUNC-0xdfbbe0, entry 0xdfbbe0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1(void)
   Golang function info: {@address 021e88f8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:652
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1
               (struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2__chat_service_CompletionsEvaluateParam__X3_chan_struct_____X4_chan__sse_Event__
                *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context *pvVar1;
  app_internal_web_service_chat_service_service *self;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar2;
  chan__sse_Event self_00;
  app_internal_web_service_chat_service_CompletionsEvaluateParam *src;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  string sVar4;
  string sVar5;
  string sVar6;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar7;
  string sVar8;
  string sVar9;
  string sVar10;
  string sVar11;
  string sVar12;
  app_internal_web_service_chat_service_CompletionsEvaluateParam aVar13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  char cVar14;
  bool bVar15;
  void *pvVar16;
  undefined7 extraout_var;
  go_uber_org_zap_SugaredLogger *pgVar17;
  void *extraout_RAX;
  undefined7 extraout_var_00;
  void *extraout_RAX_00;
  undefined7 extraout_var_01;
  void *extraout_RAX_01;
  internal_abi_Type *piVar18;
  undefined8 uVar19;
  string sVar20;
  string sVar21;
  multireturn_error_int_ mVar22;
  __uint8 _Var23;
  multireturn_encoding_json_RawMessage_error_int_ mVar24;
  __interface___ _Var25;
  __interface___ _Var26;
  __interface___ _Var27;
  string substr;
  undefined1 auStackY_1f0 [128];
  char *in_stack_fffffffffffffe90;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar28;
  unsafe_Pointer in_stack_fffffffffffffe98;
  string in_stack_fffffffffffffea0;
  encoding_json_RawMessage in_stack_fffffffffffffeb0;
  undefined1 in_stack_fffffffffffffec8 [152];
  undefined1 auStack_9e [126];
  internal_abi_Type *local_20;
  unsafe_Pointer pvStack_18;
  undefined **local_10;
  
  piVar18 = (internal_abi_Type *)0x0;
  uVar19 = 0;
                    /* Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvaluateParam *
                       &params@[???]
                       Unresolved local var: chan_struct_{} replySigOpenai@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanOpenai@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: encoding/json.RawMessage modelParams@[???]
                       Unresolved local var: error err@[???] */
  while (auStack_9e + -0x52 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  self = _context->X0;
  pvVar1 = &_context->X1;
  pvVar2 = pvVar1->tab;
  self_00 = (_context->X1).data;
  c_01 = *pvVar1;
  ctx_00 = *pvVar1;
  c_00 = *pvVar1;
  vVar3 = *pvVar1;
  c = *pvVar1;
  ctx = *pvVar1;
  vVar7 = *pvVar1;
  src = _context->X2;
  pvVar28 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)_context->X4;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1_1_019c09c8
  ;
  runtime::runtime_duffcopy_0047468a(auStackY_1f0 + 0x80,src);
  aVar13.Model.len = (int)in_stack_fffffffffffffe98;
  aVar13.Model.str = in_stack_fffffffffffffe90;
  aVar13.Messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
        *)in_stack_fffffffffffffea0.str;
  aVar13.Messages.len = in_stack_fffffffffffffea0.len;
  aVar13.Messages.cap = (int)in_stack_fffffffffffffeb0.array;
  aVar13.Functions.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct *)
       in_stack_fffffffffffffeb0.len;
  aVar13.Functions.len = in_stack_fffffffffffffeb0.cap;
  aVar13.Functions.cap = in_stack_fffffffffffffec8._0_8_;
  aVar13.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffec8._8_8_;
  aVar13.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffec8._16_8_;
  aVar13.Temperature = (float64 *)in_stack_fffffffffffffec8._24_8_;
  aVar13.TopP = (float64 *)in_stack_fffffffffffffec8._32_8_;
  aVar13.N = (int *)in_stack_fffffffffffffec8._40_8_;
  aVar13.Stream = (bool *)in_stack_fffffffffffffec8._48_8_;
  aVar13.Stop = (interface___ *)in_stack_fffffffffffffec8._56_8_;
  aVar13.MaxTokens = (int *)in_stack_fffffffffffffec8._64_8_;
  aVar13.PresencePenalty = (float64 *)in_stack_fffffffffffffec8._72_8_;
  aVar13.FrequencyPenalty = (float64 *)in_stack_fffffffffffffec8._80_8_;
  aVar13.LogitBias = (map_int_int *)in_stack_fffffffffffffec8._88_8_;
  aVar13.User = (string *)in_stack_fffffffffffffec8._96_8_;
  aVar13.RepetitionPenalty = (float64 *)in_stack_fffffffffffffec8._104_8_;
  aVar13.TopK = (int *)in_stack_fffffffffffffec8._112_8_;
  aVar13.Beam = (int *)in_stack_fffffffffffffec8._120_8_;
  aVar13.NumBeams = (int *)in_stack_fffffffffffffec8._128_8_;
  aVar13.ContentFilter = (bool *)in_stack_fffffffffffffec8._136_8_;
  aVar13.ContentFilterAzure = (bool *)in_stack_fffffffffffffec8._144_8_;
  mVar24 = app_internal_web_service_chat_service___service__getModelParamForEvaluate
                     (self,vVar7,aVar13);
  if (mVar24.~r1.tab != (error_itab *)0x0) {
    bVar15 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)ctx_00);
    pvVar16 = (void *)CONCAT71(extraout_var_01,bVar15);
    if (!bVar15) {
      sVar20 = strconv::strconv_FormatInt(mVar24.~r2,10);
      runtime::runtime_convTstring(sVar20);
      sVar20.len = (int)in_stack_fffffffffffffe98;
      sVar20.str = in_stack_fffffffffffffe90;
      (*pvVar2->Set)(self_00,sVar20,(interface___)in_stack_fffffffffffffea0);
      sVar11.len = (int)in_stack_fffffffffffffe98;
      sVar11.str = in_stack_fffffffffffffe90;
      (*pvVar2->Set)(self_00,sVar11,(interface___)in_stack_fffffffffffffea0);
      _Var23 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar24.~r2);
      sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var23.array,_Var23.len);
      runtime::runtime_convTstring(sVar20);
      sVar12.len = (int)in_stack_fffffffffffffe98;
      sVar12.str = in_stack_fffffffffffffe90;
      (*pvVar2->Set)(self_00,sVar12,(interface___)in_stack_fffffffffffffea0);
      pgVar17 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)c_01);
      sVar21 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_20 = piVar18;
      pvStack_18 = (unsafe_Pointer)uVar19;
      pvStack_18 = runtime::runtime_convTstring((string)sVar21);
      local_20 = &string___String_type;
      _Var27.len = 1;
      _Var27.array = (interface___ *)&local_20;
      _Var27.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar17,_Var27);
      pvVar16 = extraout_RAX_01;
    }
    app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1_1(pvVar16);
    return;
  }
  if ((src->Model).len < 3) {
    cVar14 = '\0';
  }
  else {
    cVar14 = runtime::runtime_memequal((src->Model).str,"gpt",3);
  }
  if (cVar14 == '\0') {
    if (((src->Model).len < 6) ||
       (pvVar16 = (void *)runtime::runtime_memequal((src->Model).str,"360GPT",6),
       (char)pvVar16 == '\0')) {
      substr.len = 6;
      substr.str = "360gpt";
      pvVar16 = (void *)strings::strings_Index(src->Model,substr);
      bVar15 = -1 < (int)pvVar16;
    }
    else {
      bVar15 = true;
    }
    if (bVar15) {
      vVar3.data = in_stack_fffffffffffffe98;
      vVar3.tab = pvVar28;
      mVar22 = (*((self->soModel).tab)->GetResult)
                         ((self->soModel).data,vVar3,in_stack_fffffffffffffea0,
                          in_stack_fffffffffffffeb0,(chan_struct___)pvVar2,self_00);
      pvVar16 = (void *)0x0;
      if (mVar22.~r0.tab != (error_itab *)0x0) {
        bVar15 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                           ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)ctx);
        pvVar16 = (void *)CONCAT71(extraout_var,bVar15);
        if (!bVar15) {
          sVar20 = strconv::strconv_FormatInt(mVar22.~r1,10);
          runtime::runtime_convTstring(sVar20);
          sVar4.len = (int)in_stack_fffffffffffffe98;
          sVar4.str = (char *)pvVar28;
          (*pvVar2->Set)(self_00,sVar4,(interface___)in_stack_fffffffffffffea0);
          sVar5.len = (int)in_stack_fffffffffffffe98;
          sVar5.str = (char *)pvVar28;
          (*pvVar2->Set)(self_00,sVar5,(interface___)in_stack_fffffffffffffea0);
          _Var23 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar22.~r1);
          sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var23.array,_Var23.len)
          ;
          runtime::runtime_convTstring(sVar20);
          sVar6.len = (int)in_stack_fffffffffffffe98;
          sVar6.str = (char *)pvVar28;
          (*pvVar2->Set)(self_00,sVar6,(interface___)in_stack_fffffffffffffea0);
          pgVar17 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger
                              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)c);
          sVar21 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
          local_20 = piVar18;
          pvStack_18 = (unsafe_Pointer)uVar19;
          pvStack_18 = runtime::runtime_convTstring((string)sVar21);
          local_20 = &string___String_type;
          _Var25.len = 1;
          _Var25.array = (interface___ *)&local_20;
          _Var25.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar17,_Var25);
          pvVar16 = extraout_RAX;
        }
        app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1_1
                  (pvVar16);
        return;
      }
    }
  }
  else {
    vVar7.data = in_stack_fffffffffffffe98;
    vVar7.tab = pvVar28;
    mVar22 = (*((self->openaiModel).tab)->GetResult)
                       ((self->openaiModel).data,vVar7,in_stack_fffffffffffffea0,
                        in_stack_fffffffffffffeb0,(chan_struct___)pvVar2,self_00);
    pvVar16 = (void *)0x0;
    if (mVar22.~r0.tab != (error_itab *)0x0) {
      bVar15 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)vVar3);
      pvVar16 = (void *)CONCAT71(extraout_var_00,bVar15);
      if (!bVar15) {
        sVar20 = strconv::strconv_FormatInt(mVar22.~r1,10);
        runtime::runtime_convTstring(sVar20);
        sVar8.len = (int)in_stack_fffffffffffffe98;
        sVar8.str = (char *)pvVar28;
        (*pvVar2->Set)(self_00,sVar8,(interface___)in_stack_fffffffffffffea0);
        sVar9.len = (int)in_stack_fffffffffffffe98;
        sVar9.str = (char *)pvVar28;
        (*pvVar2->Set)(self_00,sVar9,(interface___)in_stack_fffffffffffffea0);
        _Var23 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar22.~r1);
        sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var23.array,_Var23.len);
        runtime::runtime_convTstring(sVar20);
        sVar10.len = (int)in_stack_fffffffffffffe98;
        sVar10.str = (char *)pvVar28;
        (*pvVar2->Set)(self_00,sVar10,(interface___)in_stack_fffffffffffffea0);
        pgVar17 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)c_00);
        sVar21 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
        local_20 = piVar18;
        pvStack_18 = (unsafe_Pointer)uVar19;
        pvStack_18 = runtime::runtime_convTstring((string)sVar21);
        local_20 = &string___String_type;
        _Var26.len = 1;
        _Var26.array = (interface___ *)&local_20;
        _Var26.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar17,_Var26);
        pvVar16 = extraout_RAX_00;
      }
      app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1_1(pvVar16)
      ;
      return;
    }
  }
  app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1_1(pvVar16);
  return;
}

