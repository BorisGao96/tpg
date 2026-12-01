// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.buildPassthrough  (FUNC-0xd48960, entry 0xd48960)


/* WARNING: Removing unreachable block (ram,0x00d489e2) */
/* WARNING: Removing unreachable block (ram,0x00d48a40) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.buildPassthrough(string externalId,
   string appName, string ~r0)
   Golang function info: {@address 021ca010 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:296
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.buildPassthrough(struct? {8, 8}, struct?
   {8, 8}) ??? */

string app/internal/web/repository/api_repo/sensitive_word_repo::
       app_internal_web_repository_api_repo_sensitive_word_repo_buildPassthrough
                 (string externalId,string appName)

{
  runtime_hmap *h;
  undefined8 *puVar1;
  int iVar2;
  int iVar3;
  any v;
  string sVar4;
  multireturn___byte_error_ mVar5;
  string s;
  string s_00;
  undefined1 uStack0000000000000000;
  string externalId_spill;
  string appName_spill;
  
  iVar3 = appName.len;
                    /* Unresolved local var: map[string]string m@[???]
                       Unresolved local var: []uint8 b@[???]
                       Unresolved local var: error err@[???] */
  iVar2 = externalId.len;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((iVar2 == 0) && (iVar3 == 0)) {
    return (string)ZEXT816(0);
  }
  h = runtime::runtime_makemap_small();
  if (iVar2 != 0) {
    s.len = 10;
    s.str = "externalId";
    puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s);
    puVar1[1] = iVar2;
    *puVar1 = externalId.str;
  }
  if (iVar3 != 0) {
    s_00.len = 7;
    s_00.str = "appName";
    puVar1 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)h,s_00);
    puVar1[1] = iVar3;
    *puVar1 = appName.str;
  }
  v.data = h;
  v.tab = (interface____itab *)&map_string_string___Map_type;
  mVar5 = encoding/json::encoding_json_Marshal(v);
  if (mVar5.~r1.tab == (error_itab *)0x0) {
    sVar4 = (string)runtime::runtime_slicebytetostring
                              ((runtime_tmpBuf *)0x0,mVar5.~r0.array,mVar5.~r0.len);
    return sVar4;
  }
  return (string)ZEXT816(0);
}

