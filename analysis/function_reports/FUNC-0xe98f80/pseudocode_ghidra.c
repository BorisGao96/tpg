// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration  (FUNC-0xe98f80, entry 0xe98f80)


/* WARNING: Removing unreachable block (ram,0x00e990a5) */
/* WARNING: Removing unreachable block (ram,0x00e98fda) */
/* WARNING: Removing unreachable block (ram,0x00e99102) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, string ~r0)
   Golang function info: {@address 021f5ce8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:498
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration(???, struct? {???,
   ???}) ???
   Golang signature [from_rtti_method]: func (*middleware)
   GetSkillCategoryWithRagModeration(core.Context, chat_service.CompletionsParam) string
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__GetSkillCategoryWithRagModeration
                 (app_internal_router_middleware_middleware *self,
                 v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
                 app_internal_web_service_chat_service_CompletionsParam param_3)

{
  int *dest;
  string sVar1;
  app_internal_web_service_chat_service_CompletionsParam aVar2;
  bool bVar3;
  app_internal_web_service_chat_service_CompletionsParam *paVar4;
  string *psVar5;
  sync_WaitGroup *self_00;
  struct___F_uintptr__X0__sync_WaitGroup__X1__string__X2__middleware_middleware__X3_core_Context__X4__chat_service_CompletionsParam__
  *fn;
  void *self_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar6;
  string sVar7;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 auStackY_230 [128];
  char *pcVar8;
  int in_stack_fffffffffffffe58;
  interface___ in_stack_fffffffffffffe60;
  undefined1 in_stack_fffffffffffffe70 [312];
  
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &param@[???]
                       Unresolved local var: string * &category@[???]
                       Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: string intentByRag@[???] */
  self_01 = param_2.data;
  pvVar6 = param_2.tab;
  while (auStackY_230 + 0x100 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paVar4 = runtime::runtime_newobject
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  (paVar4->Model).str = param_3.Model.str;
  dest = &(paVar4->Model).len;
  runtime::runtime_duffcopy_0047461a(dest,&param_3.Model.len);
  psVar5 = runtime::runtime_newobject(&string___String_type);
  psVar5->str = (char *)0x0;
  self_00 = runtime::runtime_newobject(&sync::sync_WaitGroup___Struct_type.Type);
  sync::sync___WaitGroup__Add(self_00,1);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__sync_WaitGroup__X1__string__X2__middleware_middleware__X3_core_Context__X4__chat_service_CompletionsParam_____Struct_type
                   .Type);
  fn->F = (uintptr)
          app_internal_router_middleware___middleware__GetSkillCategoryWithRagModeration_func1;
  fn->X0 = self_00;
  fn->X1 = psVar5;
  fn->X2 = self;
  (fn->X3).tab = pvVar6;
  (fn->X3).data = self_01;
  fn->X4 = paVar4;
  runtime::runtime_newproc((runtime_funcval *)fn);
  pcVar8 = (paVar4->Model).str;
  runtime::runtime_duffcopy_0047461a(auStackY_230 + 0x88,dest);
  aVar2.Model.len = in_stack_fffffffffffffe58;
  aVar2.Model.str = pcVar8;
  aVar2.Messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       in_stack_fffffffffffffe60.tab;
  aVar2.Messages.len = (int)in_stack_fffffffffffffe60.data;
  aVar2.Messages.cap = in_stack_fffffffffffffe70._0_8_;
  aVar2.Functions.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct *)
       in_stack_fffffffffffffe70._8_8_;
  aVar2.Functions.len = in_stack_fffffffffffffe70._16_8_;
  aVar2.Functions.cap = in_stack_fffffffffffffe70._24_8_;
  aVar2.FunctionCall.tab = (interface____itab *)in_stack_fffffffffffffe70._32_8_;
  aVar2.FunctionCall.data = (unsafe_Pointer)in_stack_fffffffffffffe70._40_8_;
  aVar2.Tools.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
       in_stack_fffffffffffffe70._48_8_;
  aVar2.Tools.len = in_stack_fffffffffffffe70._56_8_;
  aVar2.Tools.cap = in_stack_fffffffffffffe70._64_8_;
  aVar2.ToolChoice.tab = (interface____itab *)in_stack_fffffffffffffe70._72_8_;
  aVar2.ToolChoice.data = (unsafe_Pointer)in_stack_fffffffffffffe70._80_8_;
  aVar2.Temperature = (float64 *)in_stack_fffffffffffffe70._88_8_;
  aVar2.TopP = (float64 *)in_stack_fffffffffffffe70._96_8_;
  aVar2.N = (int *)in_stack_fffffffffffffe70._104_8_;
  aVar2.Stream = (bool *)in_stack_fffffffffffffe70._112_8_;
  aVar2.Stop = (interface___ *)in_stack_fffffffffffffe70._120_8_;
  aVar2.MaxTokens = (int *)in_stack_fffffffffffffe70._128_8_;
  aVar2.PresencePenalty = (float64 *)in_stack_fffffffffffffe70._136_8_;
  aVar2.FrequencyPenalty = (float64 *)in_stack_fffffffffffffe70._144_8_;
  aVar2.LogitBias = (map_int_int *)in_stack_fffffffffffffe70._152_8_;
  aVar2.Logprobs = (bool *)in_stack_fffffffffffffe70._160_8_;
  aVar2.TopLogprobs = (int *)in_stack_fffffffffffffe70._168_8_;
  aVar2.StreamOptions =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_StreamOptions *)
       in_stack_fffffffffffffe70._176_8_;
  aVar2.Seed = (int *)in_stack_fffffffffffffe70._184_8_;
  aVar2.User = (string *)in_stack_fffffffffffffe70._192_8_;
  aVar2.TraceId.str = (char *)in_stack_fffffffffffffe70._200_8_;
  aVar2.TraceId.len = in_stack_fffffffffffffe70._208_8_;
  aVar2.RepetitionPenalty = (float64 *)in_stack_fffffffffffffe70._216_8_;
  aVar2.TopK = (int *)in_stack_fffffffffffffe70._224_8_;
  aVar2.Beam = (int *)in_stack_fffffffffffffe70._232_8_;
  aVar2.NumBeams = (int *)in_stack_fffffffffffffe70._240_8_;
  aVar2.ContentFilter = (bool *)in_stack_fffffffffffffe70._248_8_;
  aVar2.ContentFilterAzure = (bool *)in_stack_fffffffffffffe70._256_8_;
  aVar2.FallbackThreshold = (float64 *)in_stack_fffffffffffffe70._264_8_;
  aVar2.ExtraBody = (map_string_interface___)in_stack_fffffffffffffe70._272_8_;
  aVar2.App.str = (char *)in_stack_fffffffffffffe70._280_8_;
  aVar2.App.len = in_stack_fffffffffffffe70._288_8_;
  aVar2.Location.str = (char *)in_stack_fffffffffffffe70._296_8_;
  aVar2.Location.len = in_stack_fffffffffffffe70._304_8_;
  sVar7 = app_internal_router_middleware___middleware__GetSkillCategoryByRagModeration
                    (self,param_2,aVar2);
  if (sVar7.len != 0) {
    bVar3 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    if (!bVar3) {
      runtime::runtime_convTstring(sVar7);
      sVar1.len = in_stack_fffffffffffffe58;
      sVar1.str = pcVar8;
      (*pvVar6->Set)(self_01,sVar1,in_stack_fffffffffffffe60);
    }
    return sVar7;
  }
  sync::sync___WaitGroup__Wait(self_00);
  if (psVar5->len == 0) {
    return (string)ZEXT816(0);
  }
  bVar3 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar3) {
    runtime::runtime_convTstring(*psVar5);
    sVar7.len = in_stack_fffffffffffffe58;
    sVar7.str = pcVar8;
    (*pvVar6->Set)(self_01,sVar7,in_stack_fffffffffffffe60);
  }
  return *psVar5;
}

