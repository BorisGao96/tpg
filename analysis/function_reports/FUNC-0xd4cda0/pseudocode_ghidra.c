// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getShortAnswer  (FUNC-0xd4cda0, entry 0xd4cda0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.getShortAnswer(string word, string ~r0)
   Golang function info: {@address 021ca278 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:597
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.getShortAnswer(struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/sensitive_word_repo::
       app_internal_web_repository_api_repo_sensitive_word_repo_getShortAnswer(string word)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  string *psVar4;
  uint uVar5;
  string s;
  string sVar6;
  string word_spill;
  undefined1 local_88 [16];
  int local_78;
  uint local_70;
  int local_68;
  string *local_60;
  string local_58;
  char *local_48;
  undefined8 local_40;
  undefined *local_38;
  undefined8 local_30;
  char *local_28;
  undefined8 local_20;
  char *local_18;
  undefined8 local_10;
  
                    /* Unresolved local var: int maxIdx@[???]
                       Unresolved local var: string tmp@[DW_OP_reg0(RAX); DW_OP_piece: 8;
                       DW_OP_piece: 8]
                       Unresolved local var: []string quoteArr@[???] */
  uVar3 = word.len;
  s.str = word.str;
  while (&local_18 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((int)uVar3 < 0x10) {
    return word;
  }
  runtime::runtime_duffzero_00474390(local_88);
  local_58.len = 3;
  local_58.str = s__010e9961;
  local_40 = 3;
  local_48 = s__010e9ae1;
  local_30 = 3;
  local_38 = &DAT_010e9be9;
  local_20 = 1;
  local_28 = ",";
  local_10 = 1;
  local_18 = ".";
  local_78 = uVar3 - 0xf;
                    /* Unresolved local var: string val@[???] */
  psVar4 = &local_58;
  iVar1 = 0;
  uVar5 = 0;
  while (iVar1 < 5) {
                    /* Unresolved local var: int idx@[???] */
    s.len = local_78;
    local_70 = uVar5;
    local_68 = iVar1;
    local_60 = psVar4;
    s.str = strings::strings_LastIndex(s,*psVar4);
    psVar4 = local_60 + 1;
    iVar1 = local_68 + 1;
    uVar2 = local_70;
    if ((int)local_70 < (int)s.str) {
      uVar2 = s.str;
    }
    uVar5 = local_70;
    if (s.str != 0xffffffffffffffff) {
      uVar5 = uVar2;
    }
  }
  if ((int)uVar5 < (int)(uVar3 - 0x1e)) {
    uVar5 = uVar3 - 0x1e;
  }
  if (uVar3 < uVar5) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB(uVar5,uVar3,uVar3);
  }
  sVar6.len = uVar3 - uVar5;
  sVar6.str = s.str + (uVar5 & -sVar6.len >> 0x3f);
  return sVar6;
}

