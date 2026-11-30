// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.removeImageMarkdown  (FUNC-0xd375c0, entry 0xd375c0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.removeImageMarkdown(string input, string
   ~r0)
   Golang function info: {@address 021c88d0 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:338
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.removeImageMarkdown(struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/openai_model_repo::
       app_internal_web_repository_api_repo_openai_model_repo_removeImageMarkdown(string input)

{
  regexp_Regexp *self;
  int iVar1;
  bool bVar2;
  string str;
  string sVar3;
  undefined1 uStack0000000000000000;
  string input_spill;
  
                    /* Unresolved local var: regexp.Regexp * re@[???]
                       Unresolved local var: string pattern@[???]
                       Unresolved local var: string result@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  str.len = 0xf;
  str.str = "!\\[.*?\\]\\(.*?\\)";
  self = regexp::regexp_MustCompile(str);
  sVar3 = (string)regexp::regexp___Regexp__ReplaceAllString(self,(string)input,(string)ZEXT816(0));
  sVar3.len = sVar3.len;
  sVar3.str = sVar3.str;
  if ((int)sVar3.len < 2) {
    bVar2 = false;
  }
  else {
    bVar2 = *(short *)sVar3.str == 0x5b21;
  }
  if (bVar2) {
    if (sVar3.len < 2) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(2,sVar3.len,sVar3.len);
    }
    sVar3.len = sVar3.len - 2;
    sVar3.str = sVar3.str + ((dword)((int)-(sVar3.len - 2) >> 0x3f) & 2);
  }
  iVar1 = sVar3.len;
  sVar3.str = sVar3.str;
  if (iVar1 == 0) {
    bVar2 = false;
  }
  else {
    bVar2 = *sVar3.str == 0x21;
  }
  if (bVar2) {
    if (iVar1 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(1,0,0);
    }
    sVar3.len = iVar1 + -1;
    sVar3.str = sVar3.str + ((dword)(-(iVar1 + -1) >> 0x3f) & 1);
  }
  return sVar3;
}

