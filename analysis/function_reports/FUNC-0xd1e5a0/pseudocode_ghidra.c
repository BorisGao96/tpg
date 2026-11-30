// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.getDomain  (FUNC-0xd1e5a0, entry 0xd1e5a0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.getDomain(string ~r0)
   Golang function info: {@address 021c6058 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:116
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/adm_manage_api_repo.getDomain() ??? */

string app/internal/web/repository/api_repo/adm_manage_api_repo::
       app_internal_web_repository_api_repo_adm_manage_api_repo_getDomain(void)

{
  int extraout_RAX;
  string sVar1;
  string sVar2;
  undefined1 auStack_608 [128];
  undefined1 local_588 [384];
  undefined1 local_408 [496];
  uint8 *local_218;
  int local_210;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_588 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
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

