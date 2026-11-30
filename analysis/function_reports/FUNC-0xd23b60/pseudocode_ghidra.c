// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.ContextModelRoute  (FUNC-0xd23b60, entry 0xd23b60)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.ContextModelRoute(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, 
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelRouteResponse
   * ~r0)
   Golang function info: {@address 021c62f8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:502
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/adm_manage_api_repo.ContextModelRoute(struct? {8, 8}) ??? */

app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse *
app/internal/web/repository/api_repo/adm_manage_api_repo::
app_internal_web_repository_api_repo_adm_manage_api_repo_ContextModelRoute
          (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  bool bVar1;
  char extraout_CL;
  undefined1 auVar2 [16];
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  
                    /* Unresolved local var: bool exist@[???]
                       Unresolved local var: interface_{} modelRoute@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (bVar1) {
    return (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse
            *)0x0;
  }
  auVar2 = (*(code *)c.tab[3].fun[0])(c.data,"model_route",0xb);
  if ((extraout_CL == '\0') || (auVar2._0_8_ == (internal_abi_PtrType *)0x0)) {
    return (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse
            *)0x0;
  }
  if (auVar2._0_8_ ==
      &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
       _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse___Pointer_type
     ) {
    return auVar2._8_8_;
  }
  return (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse
          *)0x0;
}

