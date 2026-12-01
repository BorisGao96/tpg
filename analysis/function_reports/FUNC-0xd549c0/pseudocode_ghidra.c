// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_tokenize_repo::app/internal/web/repository/api_repo/so_model_tokenize_repo.getTimeout  (FUNC-0xd549c0, entry 0xd549c0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_tokenize_repo.getTimeout(string scene,
   time.Duration ~r0)
   Golang function info: {@address 021caa50 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result.go:38
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_tokenize_repo.getTimeout(struct? {8, 8}) ??? */

time_Duration
app/internal/web/repository/api_repo/so_model_tokenize_repo::
app_internal_web_repository_api_repo_so_model_tokenize_repo_getTimeout(string scene)

{
  int extraout_RAX;
  int iVar1;
  multireturn_unsafe_Pointer_bool_ mVar2;
  string scene_spill;
  undefined1 auStack_608 [128];
  undefined1 local_588 [384];
  undefined1 local_408 [192];
  runtime_hmap *local_348;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: int timeout@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_588 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStack_608);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string]int timeoutCfg@[???] */
                    /* Unresolved local var: int val@[???]
                       Unresolved local var: bool ok@[???] */
    mVar2 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_348,(string)scene);
    iVar1 = 500;
    if (mVar2.~r1 != false) {
      iVar1 = *(int *)mVar2.~r0;
    }
  }
  else {
    iVar1 = 500;
  }
  return iVar1 * 1000000;
}

