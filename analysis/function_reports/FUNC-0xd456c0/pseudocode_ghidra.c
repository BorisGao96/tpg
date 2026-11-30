// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/search_result_repo::app/internal/web/repository/api_repo/search_result_repo.trimHtml  (FUNC-0xd456c0, entry 0xd456c0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/search_result_repo.trimHtml(string src, string ~r0)
   Golang function info: {@address 021c9620 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/search_result_repo/repo_result.go:130
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/search_result_repo.trimHtml(struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/search_result_repo::
       app_internal_web_repository_api_repo_search_result_repo_trimHtml(string src)

{
  string sVar1;
  string expr;
  string expr_00;
  string expr_01;
  string expr_02;
  string sVar2;
  multireturn_regexp_Regexp___error_ mVar3;
  string sVar4;
  string sVar5;
  undefined1 uStack0000000000000000;
  string src_spill;
  
                    /* Unresolved local var: regexp.Regexp * re@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  sVar1.len = 0xc;
  sVar1.str = "\\<[\\S\\s]+?\\>";
  mVar3 = regexp::regexp_compile(sVar1,0xd4,false);
  sVar1 = regexp::regexp___Regexp__ReplaceAllStringFunc
                    (mVar3.~r0,(string)src,(func_string__string *)&PTR_strings_ToLower_019c0a88);
  expr.len = 0x19;
  expr.str = "\\<style[\\S\\s]+?\\</style\\>";
  mVar3 = regexp::regexp_compile(expr,0xd4,false);
  sVar1 = regexp::regexp___Regexp__ReplaceAllString(mVar3.~r0,sVar1,(string)ZEXT816(0));
  expr_00.len = 0x1b;
  expr_00.str = "\\<script[\\S\\s]+?\\</script\\>";
  mVar3 = regexp::regexp_compile(expr_00,0xd4,false);
  sVar1 = regexp::regexp___Regexp__ReplaceAllString(mVar3.~r0,sVar1,(string)ZEXT816(0));
  expr_01.len = 0xc;
  expr_01.str = "\\<[\\S\\s]+?\\>";
  mVar3 = regexp::regexp_compile(expr_01,0xd4,false);
  sVar4.len = 1;
  sVar4.str = " ";
  sVar1 = regexp::regexp___Regexp__ReplaceAllString(mVar3.~r0,sVar1,sVar4);
  expr_02.len = 6;
  expr_02.str = "\\s{2,}";
  mVar3 = regexp::regexp_compile(expr_02,0xd4,false);
  sVar5.len = 1;
  sVar5.str = " ";
  sVar1 = regexp::regexp___Regexp__ReplaceAllString(mVar3.~r0,sVar1,sVar5);
  sVar2 = (string)strings::strings_TrimSpace(sVar1);
  return sVar2;
}

