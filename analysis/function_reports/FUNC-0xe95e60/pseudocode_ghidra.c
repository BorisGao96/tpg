// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func3  (FUNC-0xe95e60, entry 0xe95e60)


/* WARNING: Removing unreachable block (ram,0x00e95fc0) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func3(void)
   Golang function info: {@address 021f5b10 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:176
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func3() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__updateParamByWebSearch_func3
               (struct___F_uintptr__X0__openai_model_entity_WebSearchStruct__X1____string__X2__middleware_middleware__X3_core_Context__X4_string__X5__chat_service_CompletionsParam__X6_chan_bool__
                *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context *pvVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_WebSearchStruct *paVar2
  ;
  __string *p_Var3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar4;
  void *self;
  app_internal_web_service_chat_service_CompletionsParam *paVar5;
  app_internal_router_middleware_middleware *self_00;
  runtime_hchan *c;
  bool *pbVar6;
  string sVar7;
  app_internal_web_service_chat_service_CompletionsParam aVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  bool bVar10;
  time_Duration tVar11;
  void *self_01;
  time_Time tVar12;
  __string _Var13;
  time_Time self_02;
  undefined1 auStackY_278 [128];
  char *in_stack_fffffffffffffe08;
  int in_stack_fffffffffffffe10;
  interface___ in_stack_fffffffffffffe18;
  undefined1 in_stack_fffffffffffffe28 [312];
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.WebSearchStruct
                       * webSearchCfg@[???]
                       Unresolved local var: []string * &searchKeywords@[???]
                       Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &param@[???]
                       Unresolved local var: chan_bool chSplit@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: string query@[???] */
  while (auStackY_278 + 0x100 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  paVar2 = _context->X0;
  p_Var3 = _context->X1;
  pvVar1 = &_context->X3;
  pvVar4 = pvVar1->tab;
  self = (_context->X3).data;
  ctx = *pvVar1;
  vVar9 = *pvVar1;
  paVar5 = _context->X5;
  self_00 = _context->X2;
  sVar7 = _context->X4;
  c = _context->X6;
  tVar12 = time::time_Now();
  pbVar6 = paVar2->QuerySplit;
  if ((pbVar6 == (bool *)0x0) || (*pbVar6 != false)) {
    in_stack_fffffffffffffe08 = (paVar5->Model).str;
    runtime::runtime_duffcopy_0047461a(auStackY_278 + 0x88,&(paVar5->Model).len);
    aVar8.Model.len = in_stack_fffffffffffffe10;
    aVar8.Model.str = in_stack_fffffffffffffe08;
    aVar8.Messages.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
         in_stack_fffffffffffffe18.tab;
    aVar8.Messages.len = (int)in_stack_fffffffffffffe18.data;
    aVar8.Messages.cap = in_stack_fffffffffffffe28._0_8_;
    aVar8.Functions.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct
          *)in_stack_fffffffffffffe28._8_8_;
    aVar8.Functions.len = in_stack_fffffffffffffe28._16_8_;
    aVar8.Functions.cap = in_stack_fffffffffffffe28._24_8_;
    aVar8.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffe28._32_8_;
    aVar8.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffe28._40_8_;
    aVar8.Tools.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
         in_stack_fffffffffffffe28._48_8_;
    aVar8.Tools.len = in_stack_fffffffffffffe28._56_8_;
    aVar8.Tools.cap = in_stack_fffffffffffffe28._64_8_;
    aVar8.ToolChoice.tab = (interface____itab *)in_stack_fffffffffffffe28._72_8_;
    aVar8.ToolChoice.data = (unsafe_Pointer)in_stack_fffffffffffffe28._80_8_;
    aVar8.Temperature = (float64 *)in_stack_fffffffffffffe28._88_8_;
    aVar8.TopP = (float64 *)in_stack_fffffffffffffe28._96_8_;
    aVar8.N = (int *)in_stack_fffffffffffffe28._104_8_;
    aVar8.Stream = (bool *)in_stack_fffffffffffffe28._112_8_;
    aVar8.Stop = (interface___ *)in_stack_fffffffffffffe28._120_8_;
    aVar8.MaxTokens = (int *)in_stack_fffffffffffffe28._128_8_;
    aVar8.PresencePenalty = (float64 *)in_stack_fffffffffffffe28._136_8_;
    aVar8.FrequencyPenalty = (float64 *)in_stack_fffffffffffffe28._144_8_;
    aVar8.LogitBias = (map_int_int *)in_stack_fffffffffffffe28._152_8_;
    aVar8.Logprobs = (bool *)in_stack_fffffffffffffe28._160_8_;
    aVar8.TopLogprobs = (int *)in_stack_fffffffffffffe28._168_8_;
    aVar8.StreamOptions =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_StreamOptions *
         )in_stack_fffffffffffffe28._176_8_;
    aVar8.Seed = (int *)in_stack_fffffffffffffe28._184_8_;
    aVar8.User = (string *)in_stack_fffffffffffffe28._192_8_;
    aVar8.TraceId.str = (char *)in_stack_fffffffffffffe28._200_8_;
    aVar8.TraceId.len = in_stack_fffffffffffffe28._208_8_;
    aVar8.RepetitionPenalty = (float64 *)in_stack_fffffffffffffe28._216_8_;
    aVar8.TopK = (int *)in_stack_fffffffffffffe28._224_8_;
    aVar8.Beam = (int *)in_stack_fffffffffffffe28._232_8_;
    aVar8.NumBeams = (int *)in_stack_fffffffffffffe28._240_8_;
    aVar8.ContentFilter = (bool *)in_stack_fffffffffffffe28._248_8_;
    aVar8.ContentFilterAzure = (bool *)in_stack_fffffffffffffe28._256_8_;
    aVar8.FallbackThreshold = (float64 *)in_stack_fffffffffffffe28._264_8_;
    aVar8.ExtraBody = (map_string_interface___)in_stack_fffffffffffffe28._272_8_;
    aVar8.App.str = (char *)in_stack_fffffffffffffe28._280_8_;
    aVar8.App.len = in_stack_fffffffffffffe28._288_8_;
    aVar8.Location.str = (char *)in_stack_fffffffffffffe28._296_8_;
    aVar8.Location.len = in_stack_fffffffffffffe28._304_8_;
    _Var13 = app_internal_router_middleware___middleware__GetSearchKeywordsResult
                       (self_00,vVar9,sVar7,aVar8);
    p_Var3->len = _Var13.len;
    p_Var3->cap = _Var13.cap;
    p_Var3->array = _Var13.array;
  }
  bVar10 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)ctx);
  if (!bVar10) {
    self_02 = time::time_Now();
    tVar11 = time::time_Time_Sub((time_Time)self_02,(time_Time)tVar12);
    runtime::runtime_convT64(tVar11 / 1000000);
    sVar7.len = in_stack_fffffffffffffe10;
    sVar7.str = in_stack_fffffffffffffe08;
    (*pvVar4->Set)(self,sVar7,in_stack_fffffffffffffe18);
  }
  runtime::runtime_chansend1(c,&runtime_gcbits__);
  app_internal_router_middleware___middleware__updateParamByWebSearch_func3_1(self_01);
  return;
}

