// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByModelDispatch  (FUNC-0xe5cba0, entry 0xe5cba0)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByModelDispatch(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param,
   app/internal/web/service/chat_service.CompletionsParam ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021f2570 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_model_dispatch.go:62
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).updateParamByModelDispatch(???, struct? {???, ???})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   updateParamByModelDispatch(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *
app/internal/router/middleware::
app_internal_router_middleware___middleware__updateParamByModelDispatch
          (app_internal_router_middleware_middleware *self)

{
  string s;
  string sVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  string sVar4;
  char cVar5;
  int extraout_RAX;
  int iVar6;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar7;
  unsafe_Pointer in_RCX;
  undefined8 *puVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  int iVar9;
  bool bVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  string sVar13;
  string sVar14;
  string substr;
  multireturn_unsafe_Pointer_bool_ mVar15;
  app_internal_router_middleware_middleware *self_spill;
  undefined8 uStack0000000000000010;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_00000030;
  unsafe_Pointer in_stack_00000038;
  char *in_stack_00000040;
  int *in_stack_000000a8;
  undefined1 uStack0000000000000138;
  app_internal_router_middleware_middleware *paStack0000000000000160;
  undefined1 uStack0000000000000168;
  undefined1 auStackY_9a8 [128];
  int in_stack_fffffffffffff6f0;
  undefined1 local_8a8 [391];
  char local_721;
  int local_720;
  int local_718;
  int local_710;
  int local_708;
  int local_700;
  int local_6f8;
  int local_6f0;
  int local_6e8;
  int local_6e0;
  undefined8 local_6a0;
  undefined8 local_698;
  undefined8 *local_690;
  undefined1 local_688 [224];
  undefined1 local_5a8 [96];
  undefined1 local_548 [320];
  undefined1 local_408 [184];
  runtime_hmap *local_350;
  undefined8 *local_338;
  int local_330;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: bool flagPingCe@[???]
                       Unresolved local var: bool flagOuter@[???]
                       Unresolved local var: bool flagOuterDisable@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  uVar11 = 0;
  uVar12 = 0;
  while (local_8a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paStack0000000000000160 = (app_internal_router_middleware_middleware *)uVar11;
  _uStack0000000000000168 = uVar12;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_9a8 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  sVar13.len = uStack0000000000000010;
  sVar13.str = (char *)self_spill;
  if (((((uStack0000000000000010 != 10) ||
        (self_spill->logger != (go_uber_org_zap_Logger *)0x702d747067303633)) ||
       (*(short *)&(self_spill->cache).tab != 0x6f72)) &&
      (((uStack0000000000000010 != 0xc ||
        (self_spill->logger != (go_uber_org_zap_Logger *)0x742d747067303633)) ||
       (*(sdword *)&(self_spill->cache).tab != 0x6f627275)))) &&
     (((uStack0000000000000010 != 0xb ||
       (self_spill->logger != (go_uber_org_zap_Logger *)0x2d32747067303633)) ||
      ((*(short *)&(self_spill->cache).tab != 0x7270 ||
       (*(char *)((int)&(self_spill->cache).tab + 2) != 'o')))))) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  }
  if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string][]string dispatchMap@[???]
                       Unresolved local var: []string outerDisableArr@[???] */
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: []string val@[???] */
    mVar15 = runtime::runtime_mapaccess2_faststr(&map_string___string___Map_type,local_350,sVar13);
    if (mVar15.~r1 == false) {
      local_721 = '\0';
    }
    else {
      puVar8 = *(undefined8 **)mVar15.~r0;
      local_710 = *(int *)((int)mVar15.~r0 + 8);
      local_721 = '\0';
                    /* Unresolved local var: string val2@[???] */
      iVar9 = 0;
      while (iVar9 < local_710) {
        local_720 = puVar8[1];
        local_6a0 = *puVar8;
        c_00.data = in_RCX;
        c_00.tab = (runtime_itab *)in_RBX;
        local_6f8 = iVar9;
        local_690 = puVar8;
        sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_00);
        if ((sVar14.len == local_720) &&
           (cVar5 = runtime::runtime_memequal(local_6a0,sVar14.str,sVar14.len), cVar5 != '\0')) {
          local_721 = '\x01';
        }
        puVar8 = local_690 + 2;
        iVar9 = local_6f8 + 1;
      }
    }
    local_700 = local_330;
                    /* Unresolved local var: string val@[???] */
    iVar9 = 0;
    while (cVar5 = local_721, iVar9 < local_700) {
      local_718 = local_338[1];
      local_698 = *local_338;
      c.data = in_RCX;
      c.tab = (runtime_itab *)in_RBX;
      local_6f8 = iVar9;
      local_690 = local_338;
      iVar9 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c);
      sVar13 = strconv::strconv_FormatInt(iVar9,10);
      if (sVar13.len == local_718) {
        runtime::runtime_memequal(local_698,sVar13.str);
      }
      local_338 = local_690 + 2;
      iVar9 = local_6f8 + 1;
    }
  }
  else {
    cVar5 = '\0';
  }
  if (cVar5 == '\0') {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  }
  if ((uStack0000000000000010 < 6) ||
     (cVar5 = runtime::runtime_memequal(self_spill,"360GPT",6), cVar5 == '\0')) {
    s.len = uStack0000000000000010;
    s.str = (char *)self_spill;
    substr.len = 6;
    substr.str = "360gpt";
    iVar6 = strings::strings_Index(s,substr);
    bVar10 = -1 < iVar6;
  }
  else {
    bVar10 = true;
  }
  if (bVar10) {
                    /* Unresolved local var: int tokens@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string realModel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.SuperParamsDataDetail
                       to@[???] */
    local_708 = app_internal_router_middleware___middleware__getPromptTokens(self);
    sVar1.len = uStack0000000000000010;
    sVar1.str = (char *)self_spill;
    vVar2.data = in_RCX;
    vVar2.tab = in_RBX;
    app_internal_router_middleware___middleware__getModelRedirect(self,vVar2,sVar1);
    runtime::runtime_duffzero_0047433d(local_548);
    vVar3.data = in_stack_00000038;
    vVar3.tab = in_stack_00000030;
    sVar4.len = in_stack_fffffffffffff6f0;
    sVar4.str = in_stack_00000040;
    pmVar7 = (*((self->admManageApi).tab)->GetModelConfig)
                       ((self->admManageApi).data,in_RBX,vVar3,sVar4);
    runtime::runtime_duffcopy_00474628(local_548,auStackY_9a8 + 0x80);
    runtime::runtime_duffcopy_00474628(local_688,local_548);
    if (pmVar7 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                   *)0x0) {
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
    }
    runtime::runtime_duffcopy_004746fa(&local_6f0,local_5a8);
    if ((local_6f0 < local_708) ||
       ((in_stack_000000a8 != (int *)0x0 &&
        ((local_6e0 < *in_stack_000000a8 ||
         ((in_stack_000000a8 != (int *)0x0 && (local_6e8 < local_708 + *in_stack_000000a8)))))))) {
      self_spill = (app_internal_router_middleware_middleware *)&DAT_01104a56;
      uStack0000000000000010 = 0x15;
    }
  }
  paStack0000000000000160 = self_spill;
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
  return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
}

