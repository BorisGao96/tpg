// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRange  (FUNC-0xe64ce0, entry 0xe64ce0)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamRange(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam params,
   app/internal/web/service/chat_service.CompletionsParam ~r0, bool ~r1, string ~r2, error ~r3, int
   ~r4)
   Golang function info: {@address 021f2cf8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:696
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).checkParamRange(???, struct? {???, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) checkParamRange(???)
   ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_ *
app/internal/router/middleware::app_internal_router_middleware___middleware__checkParamRange
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  app_internal_web_service_chat_service_CompletionsParam params;
  char cVar2;
  bool bVar3;
  int iVar4;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar5;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_SuperParamsDataDetail
  *dest;
  int iVar6;
  void *in_RBX;
  undefined8 uVar7;
  undefined8 uVar8;
  string sVar9;
  string sVar10;
  string a1;
  string a1_00;
  string a1_01;
  string a1_02;
  string a1_03;
  string a1_04;
  string a0;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  string a0_04;
  string a2;
  string a2_00;
  string a2_01;
  string a2_02;
  string a2_03;
  string a2_04;
  app_internal_router_middleware_middleware *self_spill;
  undefined8 uStack0000000000000010;
  int in_stack_00000020;
  undefined8 *in_stack_00000058;
  int in_stack_00000060;
  internal_abi_Type *in_stack_00000070;
  string *in_stack_00000078;
  float64 *in_stack_00000080;
  float64 *in_stack_00000088;
  int *in_stack_000000a8;
  float64 *in_stack_000000b0;
  float64 *in_stack_000000b8;
  float64 *in_stack_00000100;
  int *in_stack_00000108;
  int *in_stack_00000118;
  undefined1 uStack0000000000000138;
  undefined8 uStack0000000000000160;
  undefined1 uStack0000000000000168;
  undefined1 auStackY_580 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffb00;
  unsafe_Pointer in_stack_fffffffffffffb08;
  string in_stack_fffffffffffffb10;
  undefined1 in_stack_fffffffffffffb20 [312];
  undefined1 local_378 [16];
  int local_368;
  int local_360;
  double local_358;
  double local_350;
  int local_348;
  double local_340;
  undefined1 local_328 [16];
  int64 local_318;
  int64 local_310;
  double local_308;
  double local_300;
  int64 local_2f8;
  double local_2f0;
  char *local_2d8;
  char *local_2d0;
  char *local_2c8;
  char *local_2c0;
  int *local_2b8;
  int iStack_2b0;
  undefined8 local_2a8;
  undefined8 uStack_2a0;
  undefined8 local_298;
  undefined8 uStack_290;
  undefined1 local_288 [64];
  undefined1 local_248 [80];
  undefined1 local_1f8 [80];
  undefined1 local_1a8 [96];
  undefined1 local_148 [320];
  
                    /* Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  uVar7 = 0;
  uVar8 = 0;
  while (auStackY_580 + 0x100 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  uStack0000000000000160 = uVar7;
  _uStack0000000000000168 = uVar8;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  if ((uStack0000000000000010 < 6) ||
     (cVar2 = runtime::runtime_memequal(self_spill,"360GPT",6), cVar2 == '\0')) {
    sVar9.len = uStack0000000000000010;
    sVar9.str = (char *)self_spill;
    sVar10.len = 6;
    sVar10.str = "360gpt";
    iVar4 = strings::strings_Index(sVar9,sVar10);
    bVar3 = -1 < iVar4;
  }
  else {
    bVar3 = true;
  }
  if (!bVar3) goto LAB_00e6573c;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.SuperParamsDataDetail
                       * &defaultVal@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.SuperParamsDataDetail
                       from@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.SuperParamsDataDetail
                       to@[???] */
  runtime::runtime_duffzero_0047433d(local_148);
  vVar1.data = in_stack_fffffffffffffb08;
  vVar1.tab = in_stack_fffffffffffffb00;
  pmVar5 = (*((self->admManageApi).tab)->GetModelConfig)
                     ((self->admManageApi).data,in_RBX,vVar1,in_stack_fffffffffffffb10);
  runtime::runtime_duffcopy_00474628(local_148,auStackY_580 + 0x80);
  runtime::runtime_duffcopy_00474628(local_288,local_148);
  if (pmVar5 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                 *)0x0) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
            *)0x0;
  }
  runtime::runtime_duffcopy_004746fa(local_328,local_1f8);
  runtime::runtime_duffcopy_004746fa(local_378,local_1a8);
  dest = runtime::runtime_newobject
                   (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                     ::
                     app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_SuperParamsDataDetail___Struct_type
                     .Type);
  runtime::runtime_duffcopy_004746fa(dest,local_248);
  if (in_stack_00000020 == 0) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
            *)&DAT_00000001;
  }
  if (in_stack_000000a8 == (int *)0x0) {
LAB_00e64fe4:
    in_stack_000000a8 = &dest->MaxTokens;
  }
  else {
    if ((*in_stack_000000a8 <= local_318) || (local_368 < *in_stack_000000a8)) {
      sVar9 = strconv::strconv_FormatInt(local_318,10);
      local_2c8 = sVar9.str;
      sVar10 = strconv::strconv_FormatInt(local_368,10);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      a1.len = sVar9.len;
      a1.str = local_2c8;
      a0.len = 0x14;
      a0.str = &DAT_01103520;
      a2.len = 5;
      a2.str = s_<__010eeedb;
      runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,a2,sVar10);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if (in_stack_000000a8 == (int *)0x0) goto LAB_00e64fe4;
  }
  if (in_stack_00000080 == (float64 *)0x0) {
LAB_00e65104:
    in_stack_00000080 = &dest->Temperature;
  }
  else {
    if (((double)*in_stack_00000080 < local_300) || (local_350 < (double)*in_stack_00000080)) {
      sVar9 = strconv::strconv_FormatFloat((float64)local_300,0x66,-1,0x40);
      local_2c0 = sVar9.str;
      sVar10 = strconv::strconv_FormatFloat((float64)local_350,0x66,-1,0x40);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      a1_00.len = sVar9.len;
      a1_00.str = local_2c0;
      a0_00.len = 0x16;
      a0_00.str = &DAT_01105cc2;
      a2_00.len = 5;
      a2_00.str = s_<__010eeedb;
      runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0_00,a1_00,a2_00,sVar10);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if (in_stack_00000080 == (float64 *)0x0) goto LAB_00e65104;
  }
  if (in_stack_00000088 == (float64 *)0x0) {
LAB_00e65224:
    in_stack_00000088 = &dest->TopP;
  }
  else {
    if (((double)*in_stack_00000088 < local_2f0) || (local_340 < (double)*in_stack_00000088)) {
      sVar9 = strconv::strconv_FormatFloat((float64)local_2f0,0x66,-1,0x40);
      local_2c0 = sVar9.str;
      sVar10 = strconv::strconv_FormatFloat((float64)local_340,0x66,-1,0x40);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      a1_01.len = sVar9.len;
      a1_01.str = local_2c0;
      a0_01.len = 0x10;
      a0_01.str = &DAT_010fe1a8;
      a2_01.len = 5;
      a2_01.str = s_<__010eeedb;
      runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0_01,a1_01,a2_01,sVar10);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if (in_stack_00000088 == (float64 *)0x0) goto LAB_00e65224;
  }
  if (in_stack_00000108 == (int *)0x0) {
LAB_00e6532e:
    in_stack_00000108 = &dest->TopK;
  }
  else {
    if ((*in_stack_00000108 < local_2f8) || (local_348 < *in_stack_00000108)) {
      sVar9 = strconv::strconv_FormatInt(local_2f8,10);
      local_2d0 = sVar9.str;
      sVar10 = strconv::strconv_FormatInt(local_348,10);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      a1_02.len = sVar9.len;
      a1_02.str = local_2d0;
      a0_02.len = 0x10;
      a0_02.str = &DAT_010fe1b8;
      a2_02.len = 5;
      a2_02.str = s_<__010eeedb;
      runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0_02,a1_02,a2_02,sVar10);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if (in_stack_00000108 == (int *)0x0) goto LAB_00e6532e;
  }
  if (in_stack_00000100 == (float64 *)0x0) {
LAB_00e65449:
    in_stack_00000100 = &dest->RepetitionPenalty;
  }
  else {
    if (((double)*in_stack_00000100 < local_308) || (local_358 < (double)*in_stack_00000100)) {
      sVar9 = strconv::strconv_FormatFloat((float64)local_308,0x66,-1,0x40);
      local_2c0 = sVar9.str;
      sVar10 = strconv::strconv_FormatFloat((float64)local_358,0x66,-1,0x40);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      a1_03.len = sVar9.len;
      a1_03.str = local_2c0;
      a0_03.len = 0x1d;
      a0_03.str = &DAT_0110f61e;
      a2_03.len = 5;
      a2_03.str = s_<__010eeedb;
      runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0_03,a1_03,a2_03,sVar10);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if (in_stack_00000100 == (float64 *)0x0) goto LAB_00e65449;
  }
  if (in_stack_000000b0 == (float64 *)0x0) {
    in_stack_000000b0 = &dest->PresencePenalty;
  }
  if (in_stack_000000b8 == (float64 *)0x0) {
    in_stack_000000b8 = &dest->FrequencyPenalty;
  }
  if (in_stack_00000118 == (int *)0x0) {
LAB_00e65584:
    in_stack_00000118 = &dest->NumBeams;
  }
  else {
    if ((*in_stack_00000118 < local_310) || (local_360 < *in_stack_00000118)) {
      sVar9 = strconv::strconv_FormatInt(local_310,10);
      local_2d8 = sVar9.str;
      sVar10 = strconv::strconv_FormatInt(local_360,10);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      a1_04.len = sVar9.len;
      a1_04.str = local_2d8;
      a0_04.len = 0x14;
      a0_04.str = &DAT_01103534;
      a2_04.len = 5;
      a2_04.str = s_<__010eeedb;
      runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0_04,a1_04,a2_04,sVar10);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
              *)&DAT_00000001;
    }
    if (in_stack_00000118 == (int *)0x0) goto LAB_00e65584;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       val@[???] */
  for (iVar6 = 0; iVar6 < in_stack_00000060; iVar6 = iVar6 + 1) {
    local_2b8 = (int *)*in_stack_00000058;
    iStack_2b0 = in_stack_00000058[1];
    local_2a8 = in_stack_00000058[2];
    uStack_2a0 = in_stack_00000058[3];
    local_298 = in_stack_00000058[4];
    uStack_290 = in_stack_00000058[5];
    if ((iStack_2b0 == 8) && (*local_2b8 == 0x6e6f6974636e7566)) {
      if (in_stack_00000070 == (internal_abi_Type *)0x0) {
        in_stack_00000070 = &string___String_type;
        in_stack_00000078 = &gostr_auto;
      }
      break;
    }
    in_stack_00000058 = in_stack_00000058 + 6;
  }
  runtime::runtime_duffcopy_0047461a(auStackY_580 + 0x88,&uStack0000000000000010);
  params.Model.len = (int)in_stack_fffffffffffffb08;
  params.Model.str = (uint8 *)self_spill;
  params.Messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       in_stack_fffffffffffffb10.str;
  params.Messages.len = in_stack_fffffffffffffb10.len;
  params.Messages.cap = in_stack_fffffffffffffb20._0_8_;
  params.Functions.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct *)
       in_stack_fffffffffffffb20._8_8_;
  params.Functions.len = in_stack_fffffffffffffb20._16_8_;
  params.Functions.cap = in_stack_fffffffffffffb20._24_8_;
  params.FunctionCall._type = (internal_abi_Type *)in_stack_fffffffffffffb20._32_8_;
  params.FunctionCall.data = (void *)in_stack_fffffffffffffb20._40_8_;
  params.Tools.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
       in_stack_fffffffffffffb20._48_8_;
  params.Tools.len = in_stack_fffffffffffffb20._56_8_;
  params.Tools.cap = in_stack_fffffffffffffb20._64_8_;
  params.ToolChoice._type = (internal_abi_Type *)in_stack_fffffffffffffb20._72_8_;
  params.ToolChoice.data = (void *)in_stack_fffffffffffffb20._80_8_;
  params.Temperature = (float64 *)in_stack_fffffffffffffb20._88_8_;
  params.TopP = (float64 *)in_stack_fffffffffffffb20._96_8_;
  params.N = (int *)in_stack_fffffffffffffb20._104_8_;
  params.Stream = (bool *)in_stack_fffffffffffffb20._112_8_;
  params.Stop = (interface___ *)in_stack_fffffffffffffb20._120_8_;
  params.MaxTokens = (int *)in_stack_fffffffffffffb20._128_8_;
  params.PresencePenalty = (float64 *)in_stack_fffffffffffffb20._136_8_;
  params.FrequencyPenalty = (float64 *)in_stack_fffffffffffffb20._144_8_;
  params.LogitBias = (map_int_int *)in_stack_fffffffffffffb20._152_8_;
  params.Logprobs = (bool *)in_stack_fffffffffffffb20._160_8_;
  params.TopLogprobs = (int *)in_stack_fffffffffffffb20._168_8_;
  params.StreamOptions =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_StreamOptions *)
       in_stack_fffffffffffffb20._176_8_;
  params.Seed = (int *)in_stack_fffffffffffffb20._184_8_;
  params.User = (string *)in_stack_fffffffffffffb20._192_8_;
  params.TraceId.str = (uint8 *)in_stack_fffffffffffffb20._200_8_;
  params.TraceId.len = in_stack_fffffffffffffb20._208_8_;
  params.RepetitionPenalty = (float64 *)in_stack_fffffffffffffb20._216_8_;
  params.TopK = (int *)in_stack_fffffffffffffb20._224_8_;
  params.Beam = (int *)in_stack_fffffffffffffb20._232_8_;
  params.NumBeams = (int *)in_stack_fffffffffffffb20._240_8_;
  params.ContentFilter = (bool *)in_stack_fffffffffffffb20._248_8_;
  params.ContentFilterAzure = (bool *)in_stack_fffffffffffffb20._256_8_;
  params.FallbackThreshold = (float64 *)in_stack_fffffffffffffb20._264_8_;
  params.ExtraBody = (map_string_interface___)in_stack_fffffffffffffb20._272_8_;
  params.App.str = (uint8 *)in_stack_fffffffffffffb20._280_8_;
  params.App.len = in_stack_fffffffffffffb20._288_8_;
  params.Location.str = (uint8 *)in_stack_fffffffffffffb20._296_8_;
  params.Location.len = in_stack_fffffffffffffb20._304_8_;
  bVar3 = app_internal_router_middleware_checkFunctionParamExist(params);
  if (!bVar3) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
            *)&DAT_00000001;
  }
LAB_00e6573c:
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
  return (multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_
          *)0x0;
}

