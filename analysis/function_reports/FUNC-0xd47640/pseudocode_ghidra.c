// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.GetRandomSensitiveAnswerReply  (FUNC-0xd47640, entry 0xd47640)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.GetRandomSensitiveAnswerReply(string
   ~r0)
   Golang function info: {@address 021c9ee0 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:168
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.GetRandomSensitiveAnswerReply() ??? */

string app/internal/web/repository/api_repo/sensitive_word_repo::
       app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply(void)

{
  int extraout_RAX;
  uint uVar1;
  string sVar2;
  string sVar3;
  undefined1 auStack_618 [128];
  undefined1 local_598 [384];
  uint local_418;
  int local_410;
  undefined1 local_408 [96];
  int local_3a8;
  uint local_3a0;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_598 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStack_618);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: []string randomReply@[???] */
    if (local_3a0 != 0) {
      local_418 = local_3a0;
      local_410 = local_3a8;
      uVar1 = math/rand::math_rand_Intn(local_3a0);
      if (local_418 <= uVar1) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex();
      }
      sVar3.len = *(int *)(local_410 + 8 + uVar1 * 0x10);
      sVar3.str = *(uint8 **)(local_410 + uVar1 * 0x10);
      return sVar3;
    }
  }
  sVar2.len = 0x8d;
  sVar2.str = (uint8 *)s__0113a986;
  return sVar2;
}

