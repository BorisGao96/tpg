// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).replaceToolsQueryValue  (FUNC-0xe8e1e0, entry 0xe8e1e0)


/* WARNING: Removing unreachable block (ram,0x00e8e5b3) */
/* WARNING: Removing unreachable block (ram,0x00e8e4c5) */
/* WARNING: Removing unreachable block (ram,0x00e8e3f0) */
/* WARNING: Removing unreachable block (ram,0x00e8e4f7) */
/* WARNING: Removing unreachable block (ram,0x00e8e5e5) */
/* WARNING: Removing unreachable block (ram,0x00e8e304) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).replaceToolsQueryValue(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct tools,
   map[string]string promptParamsMap,
   []app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateMessage
   messageTpl,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct ~r0, int
   ~r1)
   Golang function info: {@address 021f56c0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_prompt.go:317
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).replaceToolsQueryValue(8, struct? {8, 8}, struct?
   {8, 8, 8}, 8, struct? {8, 8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   replaceToolsQueryValue(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_int_
 app/internal/router/middleware::app_internal_router_middleware___middleware__replaceToolsQueryValue
           (app_internal_router_middleware_middleware *self)

{
  int *piVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  interface___ (*paiVar2) [3];
  unsafe_Pointer pvVar3;
  void *in_RCX;
  runtime_itab *in_RBX;
  int in_RSI;
  undefined8 *in_RDI;
  undefined8 *puVar4;
  undefined8 in_R8;
  unsafe_Pointer in_R9;
  int iVar5;
  string sVar6;
  multireturn___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_int_
  mVar7;
  multireturn___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_int_
  mVar8;
  multireturn___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_int_
  mVar9;
  __interface___ args;
  __interface___ args_00;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000028;
  void *pvStack0000000000000030;
  undefined8 *puStack0000000000000038;
  int iStack0000000000000040;
  undefined8 uStack0000000000000048;
  unsafe_Pointer pvStack0000000000000050;
  undefined8 local_28;
  int iStack_20;
  int local_18;
  undefined8 uStack_10;
  
  pvStack0000000000000030 = in_RCX;
  prStack0000000000000028 = in_RBX;
  pvStack0000000000000050 = in_R9;
  while (puStack0000000000000038 = in_RDI, iStack0000000000000040 = in_RSI,
        uStack0000000000000048 = in_R8, &local_28 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
    in_RSI = iStack0000000000000040;
    in_RDI = puStack0000000000000038;
    in_R8 = uStack0000000000000048;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       val@[???] */
  iVar5 = 0;
  puVar4 = in_RDI;
  do {
    if (in_RSI <= iVar5) {
      mVar9.~r0.len = in_RSI;
      mVar9.~r0.array =
           (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
           in_RDI;
      mVar9.~r0.cap = in_R8;
      mVar9.~r1 = 0;
      return mVar9;
    }
    piVar1 = (int *)*puVar4;
    local_28 = puVar4[2];
    iStack_20 = puVar4[3];
    local_18 = puVar4[4];
    uStack_10 = puVar4[5];
    if (((puVar4[1] == 10) && (*piVar1 == 0x726165735f626577)) && ((short)piVar1[1] == 0x6863)) {
      if (iStack_20 != 0) {
                    /* Unresolved local var: string tmp@[???] */
        sVar6 = app_internal_router_middleware___middleware__getToolsQueryValue(self);
        if (sVar6.len == 0) {
          paiVar2 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
          (*paiVar2)[0].tab = (interface____itab *)&string___String_type;
          (*paiVar2)[0].data = &gostr_prompt_template_params_miss_tool;
          pvVar3 = runtime::runtime_convTstring(*(string *)(iStack_20 + 0x10));
          (*paiVar2)[1].tab = (interface____itab *)&string___String_type;
          (*paiVar2)[1].data = pvVar3;
          (*paiVar2)[2].tab = (interface____itab *)&map_string_string___Map_type;
          (*paiVar2)[2].data = pvStack0000000000000050;
          c.data = pvStack0000000000000030;
          c.tab = prStack0000000000000028;
          args.len = 3;
          args.array = (interface___ *)paiVar2;
          args.cap = 3;
          app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
          mVar7.~r0.len = iStack0000000000000040;
          mVar7.~r0.array =
               (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct
                *)puStack0000000000000038;
          mVar7.~r1 = 0x2780;
          mVar7.~r0.cap = uStack0000000000000048;
          return mVar7;
        }
        *(string *)(iStack_20 + 0x10) = sVar6;
        in_RDI = puStack0000000000000038;
        in_RSI = iStack0000000000000040;
        in_R8 = uStack0000000000000048;
      }
    }
    else if (((puVar4[1] == 9) && (*piVar1 == 0x6176656972746572)) &&
            (((char)piVar1[1] == 'l' && (local_18 != 0)))) {
                    /* Unresolved local var: string tmp@[???] */
      sVar6 = app_internal_router_middleware___middleware__getToolsQueryValue(self);
      if (sVar6.len == 0) {
        paiVar2 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
        (*paiVar2)[0].tab = (interface____itab *)&string___String_type;
        (*paiVar2)[0].data = &gostr_prompt_template_params_miss_tool;
        pvVar3 = runtime::runtime_convTstring(*(string *)(local_18 + 0x20));
        (*paiVar2)[1].tab = (interface____itab *)&string___String_type;
        (*paiVar2)[1].data = pvVar3;
        (*paiVar2)[2].tab = (interface____itab *)&map_string_string___Map_type;
        (*paiVar2)[2].data = pvStack0000000000000050;
        c_00.data = pvStack0000000000000030;
        c_00.tab = prStack0000000000000028;
        args_00.len = 3;
        args_00.array = (interface___ *)paiVar2;
        args_00.cap = 3;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args_00);
        mVar8.~r0.len = iStack0000000000000040;
        mVar8.~r0.array =
             (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct
              *)puStack0000000000000038;
        mVar8.~r1 = 0x2780;
        mVar8.~r0.cap = uStack0000000000000048;
        return mVar8;
      }
      *(string *)(local_18 + 0x20) = sVar6;
      in_RDI = puStack0000000000000038;
      in_RSI = iStack0000000000000040;
      in_R8 = uStack0000000000000048;
    }
    puVar4 = puVar4 + 6;
    iVar5 = iVar5 + 1;
  } while( true );
}

