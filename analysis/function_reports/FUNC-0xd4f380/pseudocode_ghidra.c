// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.getDomain  (FUNC-0xd4f380, entry 0xd4f380)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_repo.getDomain(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string scene, string modelType, string ~r0, string ~r1)
   Golang function info: {@address 021ca520 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:64
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_repo.getDomain(struct? {8, 8}, struct? {8, 8},
   struct? {8, 8}) ??? */

multireturn_string_string_
app/internal/web/repository/api_repo/so_model_repo::
app_internal_web_repository_api_repo_so_model_repo_getDomain
          (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,string scene,string modelType)

{
  bool bVar1;
  int extraout_RAX;
  int extraout_RAX_00;
  unsafe_Pointer pvVar2;
  string *psVar3;
  string sVar4;
  multireturn_string_string_ mVar5;
  multireturn_string_string_ mVar6;
  multireturn_string_string_ mVar7;
  multireturn_string_string_ mVar8;
  multireturn_unsafe_Pointer_bool_ mVar9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  string scene_spill;
  string modelType_spill;
  undefined1 auStack_840 [128];
  undefined1 local_7c0 [384];
  uint8 local_640 [32];
  runtime_hmap *local_620;
  runtime_hmap *local_618;
  runtime_hmap *local_610;
  undefined1 local_608 [160];
  uint8 *local_568;
  int local_560;
  runtime_hmap *local_540;
  undefined1 local_408 [264];
  runtime_hmap *local_300;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_7c0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool(c);
  if (bVar1) {
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    runtime::runtime_duffzero_004742f8(local_208);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_208,auStack_840);
    runtime::runtime_duffcopy_00474580(local_408,local_208);
    if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string]map[string]string dependency@[???] */
      local_610 = local_300;
                    /* Unresolved local var: map[string]string val@[???]
                       Unresolved local var: bool ok@[???] */
      sVar4.len = 1;
      sVar4.str = "_";
      sVar4 = runtime::runtime_concatstring3(&local_640,(string)scene,sVar4,(string)modelType);
      mVar9 = runtime::runtime_mapaccess2_faststr
                        (&map_string_map_string_string___Map_type,local_610,sVar4);
      if (mVar9.~r1 != false) {
        local_620 = *(runtime_hmap **)mVar9.~r0;
        sVar4 = (string)(*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                                  (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
        psVar3 = runtime::runtime_mapaccess1_faststr(&map_string_string___Map_type,local_620,sVar4);
        mVar8.~r1 = (string)ZEXT816(0);
        mVar8.~r0 = *psVar3;
        return mVar8;
      }
    }
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStack_840);
  runtime::runtime_duffcopy_00474580(local_608,local_208);
  if (extraout_RAX_00 == 0) {
                    /* Unresolved local var: map[string]string proxyAdr@[???] */
    local_618 = local_540;
    sVar4 = (string)(*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                              (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
    pvVar2 = runtime::runtime_mapaccess1_faststr(&map_string_string___Map_type,local_618,sVar4);
    if (*(int *)((int)pvVar2 + 8) != 0) {
      sVar4 = (string)(*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                                (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
      psVar3 = runtime::runtime_mapaccess1_faststr(&map_string_string___Map_type,local_618,sVar4);
      mVar7.~r1 = (string)ZEXT816(0);
      mVar7.~r0 = *psVar3;
      return mVar7;
    }
    if (local_560 != 0) {
      mVar6.~r0.len = local_560;
      mVar6.~r0.str = local_568;
      mVar6.~r1 = (string)ZEXT816(0);
      return mVar6;
    }
  }
  mVar5.~r1 = (string)ZEXT816(0);
  mVar5.~r0 = (string)ZEXT816(0);
  return mVar5;
}

