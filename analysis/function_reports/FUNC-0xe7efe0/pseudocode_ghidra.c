// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamRangeForCreateAssistant  (FUNC-0xe7efe0, entry 0xe7efe0)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamRangeForCreateAssistant(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/assistants_service/entity.CreateAssistantParam params,
   app/internal/web/service/assistants_service/entity.CreateAssistantParam ~r0,
   app/internal/web/service/assistants_service/entity.CreateAssistantParam ~r0, bool ~r1, string
   ~r2, error ~r3, int ~r4)
   Golang function info: {@address 021f4820 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3473
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamRangeForCreateAssistant(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamRangeForCreateAssistant(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
* app/internal/router/middleware::
  app_internal_router_middleware___middleware__checkParamRangeForCreateAssistant
            (app_internal_router_middleware_middleware *self)

{
  string sVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  char cVar3;
  int iVar4;
  float64 *pfVar5;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar6;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_SuperParamsDataDetail
  *dest;
  unsafe_Pointer in_RCX;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  bool bVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  string sVar10;
  string a1;
  string a1_00;
  string a0;
  string a0_00;
  string substr;
  string a2;
  string a2_00;
  app_internal_router_middleware_middleware *self_spill;
  int in_stack_00000010;
  string *in_stack_00000018;
  string *in_stack_00000020;
  string *in_stack_00000028;
  float64 *in_stack_00000030;
  double *in_stack_00000038;
  app_internal_router_middleware_middleware *paStack0000000000000060;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000068;
  unsafe_Pointer pvStack0000000000000070;
  undefined1 auStackY_558 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffb28;
  string in_stack_fffffffffffffb38;
  undefined1 local_458 [232];
  int local_370;
  undefined1 local_368 [40];
  double local_340;
  double local_330;
  undefined1 local_318 [40];
  double local_2f0;
  double local_2e0;
  char *local_2c8;
  app_internal_router_middleware_middleware *local_2c0;
  undefined8 uStack_2b8;
  undefined8 local_2b0;
  undefined8 local_2a8;
  undefined8 uStack_2a0;
  float64 *local_298;
  undefined8 uStack_290;
  undefined1 local_288 [64];
  undefined1 local_248 [80];
  undefined1 local_1f8 [80];
  undefined1 local_1a8 [96];
  undefined1 local_148 [320];
  
  uVar8 = 0;
  uVar9 = 0;
  paStack0000000000000060 = self;
  pvStack0000000000000070 = in_RCX;
  pvStack0000000000000068 = in_RBX;
  while (local_458 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_2c0 = (app_internal_router_middleware_middleware *)uVar8;
  uStack_2b8 = uVar8;
  local_2b0 = uVar9;
  local_2a8 = uVar8;
  uStack_2a0 = uVar9;
  local_298 = (float64 *)uVar8;
  uStack_290 = uVar9;
  if ((in_stack_00000018 != (string *)0x0) &&
     (iVar4 = runtime::runtime_countrunes(*in_stack_00000018), 0x100 < iVar4)) {
    return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if ((in_stack_00000020 != (string *)0x0) &&
     (iVar4 = runtime::runtime_countrunes(*in_stack_00000020), 0x200 < iVar4)) {
    return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if ((in_stack_00000028 != (string *)0x0) &&
     (iVar4 = runtime::runtime_countrunes(*in_stack_00000028), 0x3e800 < iVar4)) {
    return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
            *)self_spill;
  }
  if ((in_stack_00000010 < 6) ||
     (cVar3 = runtime::runtime_memequal(self_spill,"360GPT",6), cVar3 == '\0')) {
    sVar10.len = in_stack_00000010;
    sVar10.str = (char *)self_spill;
    substr.len = 6;
    substr.str = "360gpt";
    iVar4 = strings::strings_Index(sVar10,substr);
    bVar7 = -1 < iVar4;
  }
  else {
    bVar7 = true;
  }
  if (bVar7) {
    sVar1.len = in_stack_00000010;
    sVar1.str = (char *)self_spill;
    vVar2.data = pvStack0000000000000070;
    vVar2.tab = pvStack0000000000000068;
    app_internal_router_middleware___middleware__getModelRedirect
              (paStack0000000000000060,vVar2,sVar1);
    runtime::runtime_duffzero_0047433d(local_148);
    pmVar6 = (*((paStack0000000000000060->admManageApi).tab)->GetModelConfig)
                       ((paStack0000000000000060->admManageApi).data,pvStack0000000000000068,
                        in_stack_fffffffffffffb28,in_stack_fffffffffffffb38);
    runtime::runtime_duffcopy_00474628(local_148,auStackY_558 + 0x80);
    runtime::runtime_duffcopy_00474628(local_288,local_148);
    if (pmVar6 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                   *)0x0) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    runtime::runtime_duffcopy_004746fa(local_318,local_1f8);
    runtime::runtime_duffcopy_004746fa(local_368,local_1a8);
    dest = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                       ::
                       app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_SuperParamsDataDetail___Struct_type
                       .Type);
    runtime::runtime_duffcopy_004746fa(dest,local_248);
    if (in_stack_00000030 != (float64 *)0x0) {
      if (((double)*in_stack_00000030 < local_2f0) || (local_340 < (double)*in_stack_00000030)) {
        sVar10 = strconv::strconv_FormatFloat((float64)local_2f0,0x66,-1,0x40);
        local_370 = sVar10.len;
        local_2c8 = sVar10.str;
        sVar10 = strconv::strconv_FormatFloat((float64)local_340,0x66,-1,0x40);
        local_2c0 = self_spill;
        a1.len = local_370;
        a1.str = local_2c8;
        a0.len = 0x16;
        a0.str = &DAT_01105cc2;
        a2.len = 5;
        a2.str = s_<__010eeedb;
        runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,a2,sVar10);
        return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
                *)local_2c0;
      }
      if (in_stack_00000030 != (float64 *)0x0) goto LAB_00e7f652;
    }
    in_stack_00000030 = &dest->Temperature;
LAB_00e7f652:
    if (in_stack_00000038 == (double *)0x0) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    if ((local_2e0 <= *in_stack_00000038) && (*in_stack_00000038 <= local_330)) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    sVar10 = strconv::strconv_FormatFloat((float64)local_2e0,0x66,-1,0x40);
    local_370 = sVar10.len;
    local_2c8 = sVar10.str;
    sVar10 = strconv::strconv_FormatFloat((float64)local_330,0x66,-1,0x40);
    local_2c0 = self_spill;
    local_298 = in_stack_00000030;
    a1_00.len = local_370;
    a1_00.str = local_2c8;
    a0_00.len = 0x10;
    a0_00.str = &DAT_010fe1a8;
    a2_00.len = 5;
    a2_00.str = s_<__010eeedb;
    runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0_00,a1_00,a2_00,sVar10);
    return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
            *)local_2c0;
  }
  if (in_stack_00000030 != (float64 *)0x0) {
    if (((double)*in_stack_00000030 < 0.0) || (2.0 < (double)*in_stack_00000030)) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    if (in_stack_00000030 != (float64 *)0x0) goto LAB_00e7f268;
  }
                    /* Unresolved local var: float64 * &temperature@[???] */
  pfVar5 = runtime::runtime_newobject(&float64___Float64_type);
  *pfVar5 = 1.0;
LAB_00e7f268:
  if (in_stack_00000038 != (double *)0x0) {
    if ((*in_stack_00000038 <= 0.0) || (1.0 < *in_stack_00000038)) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
    if (in_stack_00000038 != (double *)0x0) {
      return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
              *)self_spill;
    }
  }
                    /* Unresolved local var: float64 * &topP@[???] */
  pfVar5 = runtime::runtime_newobject(&float64___Float64_type);
  *pfVar5 = 1.0;
  return (multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
          *)self_spill;
}

