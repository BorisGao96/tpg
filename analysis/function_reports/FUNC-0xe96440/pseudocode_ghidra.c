// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getWebSearchResult  (FUNC-0xe96440, entry 0xe96440)


/* WARNING: Removing unreachable block (ram,0x00e965d3) */
/* WARNING: Removing unreachable block (ram,0x00e9667a) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).getWebSearchResult(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string query, []string
   searchKeywords, int rstLen, string ~r0)
   Golang function info: {@address 021f5bf0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:275
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).getWebSearchResult(8, struct? {8, 8}, struct? {8,
   8}, struct? {8, 8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   getWebSearchResult(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__getWebSearchResult
                 (app_internal_router_middleware_middleware *self)

{
  string *oldPtr;
  string *oldPtr_00;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  *paVar1;
  char *pcVar2;
  uint oldCap;
  uint oldCap_00;
  char *pcVar3;
  uint newLen;
  uint newLen_00;
  char *in_R11;
  char *pcVar4;
  int iVar5;
  int iVar6;
  internal_abi_Type *piVar7;
  undefined8 uVar8;
  string sVar9;
  string sVar10;
  __string _Var11;
  __rune _Var12;
  multireturn___app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst_error_int_
  mVar13;
  string a1;
  string a0;
  string a0_00;
  __any a;
  string a3;
  app_internal_router_middleware_middleware *self_spill;
  char *pcStack0000000000000048;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffe80;
  string in_stack_fffffffffffffe90;
  __string in_stack_fffffffffffffea0;
  string local_138;
  uint local_128;
  uint local_120;
  int local_118;
  int local_110;
  uint local_108;
  uint local_100;
  int local_f8;
  int local_f0;
  int local_e8;
  int local_e0;
  char *local_d8;
  int32 local_d0 [32];
  int32 *local_50;
  string *local_48;
  uint8 *local_40;
  string *local_38;
  char *local_30;
  char *local_28;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  *local_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
  piVar7 = (internal_abi_Type *)0x0;
  uVar8 = 0;
  pcStack0000000000000048 = in_R11;
                    /* Unresolved local var:
                       []app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultRst
                       result@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string res@[???]
                       Unresolved local var: []string joinRst@[???]
                       Unresolved local var: []string resultUrl@[???] */
  while (&local_100 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  mVar13 = (*((self->searchApi).tab)->GetResult)
                     ((self->searchApi).data,in_stack_fffffffffffffe80,in_stack_fffffffffffffe90,
                      in_stack_fffffffffffffea0);
  local_20 = mVar13.~r0.array;
  if (mVar13.~r1.tab != (error_itab *)0x0) {
    return (string)ZEXT816(0);
  }
  local_118 = mVar13.~r0.len;
  oldCap_00 = 0;
  oldPtr_00 = &local_138;
  newLen = 0;
  oldCap = 0;
  oldPtr = &local_138;
  newLen_00 = 0;
  for (pcVar2 = (char *)0x0; (int)pcVar2 < local_118; pcVar2 = pcVar2 + 1) {
    local_d8 = pcVar2;
    newLen_00 = newLen_00 + 1;
    local_28 = (local_20->Url).str;
    pcVar3 = (local_20->Content).str;
    local_e0 = (local_20->Url).len;
    iVar6 = (local_20->Content).len;
    if (oldCap < newLen_00) {
      local_128 = newLen;
      local_120 = oldCap_00;
      local_e8 = iVar6;
      local_48 = oldPtr_00;
      local_30 = pcVar3;
      _Var11 = runtime::runtime_growslice(oldPtr,newLen_00,oldCap,1,&string___String_type);
      oldCap = _Var11.cap;
      newLen_00 = _Var11.len;
      oldPtr = _Var11.array;
      oldCap_00 = local_120;
      oldPtr_00 = local_48;
      newLen = local_128;
      pcVar3 = local_30;
      iVar6 = local_e8;
    }
    paVar1 = local_20;
    pcVar4 = local_28;
    pcVar2 = local_d8;
    iVar5 = local_e0;
    local_100 = oldCap;
    oldPtr[newLen_00 - 1].len = iVar6;
    oldPtr[newLen_00 - 1].str = pcVar3;
    newLen = newLen + 1;
    if (oldCap_00 < newLen) {
      local_108 = newLen_00;
      local_38 = oldPtr;
      _Var11 = runtime::runtime_growslice(oldPtr_00,newLen,oldCap_00,1,&string___String_type);
      oldCap_00 = _Var11.cap;
      newLen = _Var11.len;
      oldPtr_00 = _Var11.array;
      paVar1 = local_20;
      pcVar2 = local_d8;
      oldCap = local_100;
      oldPtr = local_38;
      newLen_00 = local_108;
      pcVar4 = local_28;
      iVar5 = local_e0;
    }
    oldPtr_00[newLen - 1].len = iVar5;
    oldPtr_00[newLen - 1].str = pcVar4;
    local_20 = paVar1 + 1;
  }
  local_108 = newLen_00;
                    /* Unresolved local var: []int32 tmp@[???] */
  sVar10 = (string)ZEXT816(0);
  local_f8 = 0;
  do {
    if ((int)local_108 <= local_f8) {
      return sVar10;
    }
    local_40 = sVar10.str;
    local_110 = sVar10.len;
    local_138.str = pcStack0000000000000048;
    local_20 = (app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
                *)oldPtr;
    _Var12 = runtime::runtime_stringtoslicerune(&local_d0,*oldPtr);
    local_138.len = _Var12.cap;
    pcVar2 = (char *)_Var12.len;
    local_50 = _Var12.array;
    if ((int)local_138.str < (int)pcVar2) {
      if (0 < local_f8) {
        sVar10.len = local_110;
        sVar10.str = local_40;
        return sVar10;
      }
      if ((int)pcVar2 <= (int)local_138.str) goto LAB_00e96833;
      pcVar3 = local_138.str;
      if ((uint)local_138.len < local_138.str) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAcap(local_138.len,pcVar2,local_138.str);
      }
    }
    else {
LAB_00e96833:
      pcVar3 = pcVar2;
    }
    local_f0 = local_f8 + 1;
    local_d8 = pcVar3;
    sVar9 = strconv::strconv_FormatInt(local_f0,10);
    a1.len = 1;
    a1.str = "[";
    a0.len = local_110;
    a0.str = (char *)local_40;
    a3.len = 1;
    a3.str = "]";
    sVar9 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,sVar9,a3);
    local_110 = sVar9.len;
    local_40 = (uint8 *)sVar9.str;
    _Var12.len = (int)local_d8;
    _Var12.array = local_50;
    _Var12.cap = local_138.len;
    local_18 = piVar7;
    pvStack_10 = (unsafe_Pointer)uVar8;
    sVar9 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,_Var12);
    pvStack_10 = runtime::runtime_convTstring(sVar9);
    local_18 = &string___String_type;
    sVar9.len = 5;
    sVar9.str = "\"%s\"\n";
    a.len = 1;
    a.array = (any *)&local_18;
    a.cap = 1;
    sVar9 = fmt::fmt_Sprintf(sVar9,a);
    a0_00.len = local_110;
    a0_00.str = (char *)local_40;
    sVar10 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,sVar9);
    oldPtr = (string *)((int)local_20 + 0x10);
    pcStack0000000000000048 = local_138.str + -(int)local_d8;
    local_f8 = local_f0;
  } while( true );
}

