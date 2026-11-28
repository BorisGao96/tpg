// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1  (FUNC-0xe99300, entry 0xe99300)


/* WARNING: Removing unreachable block (ram,0x00e993ed) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1(void)
   Golang function info: {@address 021f5d38 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:502
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__GetSkillCategoryWithRagModeration_func1
               (struct___F_uintptr__X0__sync_WaitGroup__X1__string__X2__middleware_middleware__X3_core_Context__X4__chat_service_CompletionsParam__
                *_context)

{
  app_internal_router_middleware_middleware *self;
  string *psVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  app_internal_web_service_chat_service_CompletionsParam aVar3;
  void *self_00;
  string sVar4;
  undefined1 auStackY_228 [128];
  char *pcVar5;
  undefined1 in_stack_fffffffffffffe60 [336];
  code *local_28;
  sync_WaitGroup *psStack_20;
  undefined **local_18;
  code **ppcStack_10;
  
                    /* Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: string * &category@[???]
                       Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &param@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???] */
  while (auStackY_228 + 0x100 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  psStack_20 = _context->X0;
  self = _context->X2;
  vVar2 = _context->X3;
  psVar1 = _context->X1;
  local_18 = &
             PTR_app_internal_router_middleware___middleware__GetSkillCategoryWithRagModeration_func1_1_019bfc70
  ;
  local_28 = app_internal_router_middleware___middleware__GetSkillCategoryWithRagModeration_func1_2;
  ppcStack_10 = &local_28;
  pcVar5 = (_context->X4->Model).str;
  runtime::runtime_duffcopy_0047461a(auStackY_228 + 0x88,&(_context->X4->Model).len);
  aVar3.Model.len = in_stack_fffffffffffffe60._0_8_;
  aVar3.Messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       in_stack_fffffffffffffe60._8_8_;
  aVar3.Messages.len = in_stack_fffffffffffffe60._16_8_;
  aVar3.Messages.cap = in_stack_fffffffffffffe60._24_8_;
  aVar3.Functions.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct *)
       in_stack_fffffffffffffe60._32_8_;
  aVar3.Functions.len = in_stack_fffffffffffffe60._40_8_;
  aVar3.Functions.cap = in_stack_fffffffffffffe60._48_8_;
  aVar3.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffe60._56_8_;
  aVar3.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffe60._64_8_;
  aVar3.Tools.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
       in_stack_fffffffffffffe60._72_8_;
  aVar3.Tools.len = in_stack_fffffffffffffe60._80_8_;
  aVar3.Tools.cap = in_stack_fffffffffffffe60._88_8_;
  aVar3.ToolChoice.tab = (interface____itab *)in_stack_fffffffffffffe60._96_8_;
  aVar3.ToolChoice.data = (unsafe_Pointer)in_stack_fffffffffffffe60._104_8_;
  aVar3.Temperature = (float64 *)in_stack_fffffffffffffe60._112_8_;
  aVar3.TopP = (float64 *)in_stack_fffffffffffffe60._120_8_;
  aVar3.N = (int *)in_stack_fffffffffffffe60._128_8_;
  aVar3.Stream = (bool *)in_stack_fffffffffffffe60._136_8_;
  aVar3.Stop = (interface___ *)in_stack_fffffffffffffe60._144_8_;
  aVar3.MaxTokens = (int *)in_stack_fffffffffffffe60._152_8_;
  aVar3.PresencePenalty = (float64 *)in_stack_fffffffffffffe60._160_8_;
  aVar3.FrequencyPenalty = (float64 *)in_stack_fffffffffffffe60._168_8_;
  aVar3.LogitBias = (map_int_int *)in_stack_fffffffffffffe60._176_8_;
  aVar3.Logprobs = (bool *)in_stack_fffffffffffffe60._184_8_;
  aVar3.TopLogprobs = (int *)in_stack_fffffffffffffe60._192_8_;
  aVar3.StreamOptions =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_StreamOptions *)
       in_stack_fffffffffffffe60._200_8_;
  aVar3.Seed = (int *)in_stack_fffffffffffffe60._208_8_;
  aVar3.User = (string *)in_stack_fffffffffffffe60._216_8_;
  aVar3.TraceId.str = (char *)in_stack_fffffffffffffe60._224_8_;
  aVar3.TraceId.len = in_stack_fffffffffffffe60._232_8_;
  aVar3.RepetitionPenalty = (float64 *)in_stack_fffffffffffffe60._240_8_;
  aVar3.TopK = (int *)in_stack_fffffffffffffe60._248_8_;
  aVar3.Beam = (int *)in_stack_fffffffffffffe60._256_8_;
  aVar3.NumBeams = (int *)in_stack_fffffffffffffe60._264_8_;
  aVar3.ContentFilter = (bool *)in_stack_fffffffffffffe60._272_8_;
  aVar3.ContentFilterAzure = (bool *)in_stack_fffffffffffffe60._280_8_;
  aVar3.FallbackThreshold = (float64 *)in_stack_fffffffffffffe60._288_8_;
  aVar3.ExtraBody = (map_string_interface___)in_stack_fffffffffffffe60._296_8_;
  aVar3.App.str = (char *)in_stack_fffffffffffffe60._304_8_;
  aVar3.App.len = in_stack_fffffffffffffe60._312_8_;
  aVar3.Location.str = (char *)in_stack_fffffffffffffe60._320_8_;
  aVar3.Location.len = in_stack_fffffffffffffe60._328_8_;
  aVar3.Model.str = pcVar5;
  sVar4 = app_internal_router_middleware___middleware__GetSkillCategoryResult(self,vVar2,aVar3);
  *psVar1 = sVar4;
  self_00 = (void *)(**ppcStack_10)();
  app_internal_router_middleware___middleware__GetSkillCategoryWithRagModeration_func1_1(self_00);
  return;
}

