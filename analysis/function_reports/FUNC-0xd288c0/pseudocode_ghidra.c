// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/freq_limit_info_repo::app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).getDomain  (FUNC-0xd288c0, entry 0xd288c0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).getDomain(app/internal/web/repository/api_repo/freq_limit_info_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string scene, string ~r0)
   Golang function info: {@address 021c6980 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/freq_limit_info_repo/repo_result.go:36
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).getDomain(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*repo) getDomain(???) ???
   Golang method in type {@address 00fdf9c0 *freq_limit_info_repo.repo} */

string app/internal/web/repository/api_repo/freq_limit_info_repo::
       app_internal_web_repository_api_repo_freq_limit_info_repo___repo__getDomain
                 (app_internal_web_repository_api_repo_freq_limit_info_repo_repo *self)

{
  int extraout_RAX;
  string sVar1;
  string sVar2;
  app_internal_web_repository_api_repo_freq_limit_info_repo_repo *self_spill;
  undefined1 auStack_608 [128];
  undefined1 local_588 [384];
  undefined1 local_408 [496];
  uint8 *local_218;
  int local_210;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_588 <= CURRENT_G.stackguard0) {
    self = (app_internal_web_repository_api_repo_freq_limit_info_repo_repo *)
           runtime::runtime_morestack_noctxt(self);
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStack_608);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
                    /* Unresolved local var: string adminApi@[???] */
  if ((extraout_RAX == 0) && (local_210 != 0)) {
    sVar2.len = local_210;
    sVar2.str = local_218;
    return sVar2;
  }
  sVar1.len = 0x15;
  sVar1.str = (uint8 *)"http://127.0.0.1:8448";
  return sVar1;
}

