// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getUniSensitiveDomain  (FUNC-0xd47760, entry 0xd47760)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.getUniSensitiveDomain(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string scene, string ~r0)
   Golang function info: {@address 021c9f20 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:179
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.getUniSensitiveDomain(struct? {8, 8},
   struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/sensitive_word_repo::
       app_internal_web_repository_api_repo_sensitive_word_repo_getUniSensitiveDomain
                 (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,string scene)

{
  bool bVar1;
  int extraout_RAX;
  string *psVar2;
  string ky;
  multireturn_unsafe_Pointer_bool_ mVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  string scene_spill;
  undefined1 auStack_610 [128];
  undefined1 local_590 [384];
  runtime_hmap *local_410;
  undefined1 local_408 [264];
  runtime_hmap *local_300;
  undefined1 local_208 [512];
  
  while (local_590 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar1 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool(c);
  if (bVar1) {
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    runtime::runtime_duffzero_004742f8(local_208);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_208,auStack_610);
    runtime::runtime_duffcopy_00474580(local_408,local_208);
    if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string]map[string]string dependency@[???] */
                    /* Unresolved local var: map[string]string val@[???]
                       Unresolved local var: bool ok@[???] */
      mVar3 = runtime::runtime_mapaccess2_faststr
                        (&map_string_map_string_string___Map_type,local_300,(string)scene);
      if (mVar3.~r1 != false) {
        local_410 = *(runtime_hmap **)mVar3.~r0;
        ky = (string)(*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                               (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
        psVar2 = runtime::runtime_mapaccess1_faststr(&map_string_string___Map_type,local_410,ky);
        return *psVar2;
      }
    }
  }
  return (string)ZEXT816(0);
}

