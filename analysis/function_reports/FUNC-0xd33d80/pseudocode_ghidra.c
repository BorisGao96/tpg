// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.lookupLocalHosts  (FUNC-0xd33d80, entry 0xd33d80)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.lookupLocalHosts(string host, string ~r0)
   Golang function info: {@address 021c84a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:73
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.lookupLocalHosts(struct? {8, 8}) ??? */

string app/internal/web/repository/api_repo/openai_model_repo::
       app_internal_web_repository_api_repo_openai_model_repo_lookupLocalHosts(string host)

{
  bool bVar1;
  string *psVar2;
  uint uVar3;
  int iVar4;
  int iVar5;
  string *psVar6;
  uint uVar7;
  bool bVar8;
  string sVar9;
  string s;
  __string _Var10;
  __string _Var11;
  multireturn___byte_error_ mVar12;
  string sep;
  string substr;
  undefined1 uStack0000000000000000;
  string host_spill;
  
                    /* Unresolved local var: string hostsPath@[???]
                       Unresolved local var: []uint8 data@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  sVar9.len = 10;
  sVar9.str = "/etc/hosts";
  mVar12 = os::os_ReadFile(sVar9);
  if (mVar12.~r1.tab != (error_itab *)0x0) {
    return (string)ZEXT816(0);
  }
                    /* Unresolved local var: string line@[???] */
  sVar9 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar12.~r0.array,mVar12.~r0.len);
  sep.len = 1;
  sep.str = "\n";
  _Var10 = strings::strings_genSplit(sVar9,sep,0,-1);
  psVar2 = _Var10.array;
  iVar4 = 0;
  do {
    if (_Var10.len <= iVar4) {
      return (string)ZEXT816(0);
    }
                    /* Unresolved local var: []string fields@[???] */
    sVar9 = strings::strings_TrimSpace(*psVar2);
    uVar7 = sVar9.len;
    s.str = sVar9.str;
    if (uVar7 == 0) {
      bVar8 = true;
    }
    else {
      bVar8 = *s.str == '#';
    }
    if (!bVar8) {
      substr.len = 1;
      substr.str = "#";
                    /* Unresolved local var: int idx@[???] */
      uVar3 = strings::strings_Index(sVar9,substr);
      if ((-1 < (int)uVar3) && (bVar8 = uVar7 < uVar3, uVar7 = uVar3, bVar8)) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAlen();
      }
      s.len = uVar7;
      _Var11 = strings::strings_Fields(s);
      if (1 < _Var11.len) {
        psVar6 = (string *)_Var11.array;
        for (iVar5 = 0; psVar6 = psVar6 + 1, iVar5 < _Var11.len + -1; iVar5 = iVar5 + 1) {
          bVar1 = strings::strings_EqualFold((string)*psVar6,(string)host);
          if (bVar1) {
            return *(string *)_Var11.array;
          }
        }
      }
    }
    psVar2 = psVar2 + 1;
    iVar4 = iVar4 + 1;
  } while( true );
}

