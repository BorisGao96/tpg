// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).GetChatPrompt  (FUNC-0xdf62a0, entry 0xdf62a0)


/* WARNING: Removing unreachable block (ram,0x00df6535) */
/* WARNING: Removing unreachable block (ram,0x00df6356) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).GetChatPrompt(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string query, string ~r0, error ~r1,
   int ~r2)
   Golang function info: {@address 021e8648 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:274
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).GetChatPrompt(8, struct? {8, 8}, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*service) GetChatPrompt(core.Context, string) (string,
   error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_string_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__GetChatPrompt
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  *paVar1;
  github_com_pkg_errors_fundamental *pgVar2;
  int iVar3;
  uint64 uVar4;
  uint uVar5;
  internal_abi_Type *piVar6;
  undefined8 uVar7;
  string val;
  string val_00;
  string format;
  string sVar8;
  string format_00;
  string val_01;
  string format_01;
  string format_02;
  __string _Var9;
  multireturn_string_error_int_ mVar10;
  multireturn_string_error_int_ mVar11;
  multireturn_string_error_int_ mVar12;
  multireturn___app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst_error_int_
  mVar13;
  __any a;
  __any a_00;
  __any a_01;
  __any a_02;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_ffffffffffffff10;
  string in_stack_ffffffffffffff20;
  __string in_stack_ffffffffffffff30;
  string local_b0;
  uint local_a0;
  uint64 local_98;
  uint local_90;
  int local_88;
  int local_80;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  *local_78;
  string *local_70;
  char *local_68;
  char *local_60;
  app_internal_web_repository_api_repo_search_result_repo_search_result_entity_SearchResultRst
  *local_58;
  github_com_pkg_errors_stack *local_50;
  internal_abi_Type *local_48;
  unsafe_Pointer pvStack_40;
  internal_abi_Type *local_38;
  undefined8 *puStack_30;
  internal_abi_Type *local_28;
  unsafe_Pointer pvStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: []string joinRst@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/search_result_repo/search_result_entity.SearchResultRst
                       searchRst@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string rst@[???]
                       Unresolved local var: string tmpPre@[???] */
  piVar6 = (internal_abi_Type *)0x0;
  uVar7 = 0;
  while (&local_70 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  mVar13 = (*((self->searchRepo).tab)->GetResult)
                     ((self->searchRepo).data,in_stack_ffffffffffffff10,in_stack_ffffffffffffff20,
                      in_stack_ffffffffffffff30);
  local_b0.str = mVar13.~r0.len;
  paVar1 = mVar13.~r0.array;
  if (mVar13.~r1.tab != (error_itab *)0x0) {
    mVar11.~r1.tab = mVar13.~r1.tab;
    mVar11.~r0.str = (char *)0x0;
    mVar11.~r0.len = 0;
    mVar11.~r1.data = (unsafe_Pointer)mVar13.~r1.data;
    mVar11.~r2 = mVar13.~r2;
    return mVar11;
  }
  if (local_b0.str == (char *)0x0) {
    local_50 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar2 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar2->msg).len = 0x19;
    (pgVar2->msg).str = &DAT_0110a431;
    pgVar2->stack = (github_com_pkg_errors_stack *)local_50;
    mVar10.~r1.tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    mVar10.~r0.str = (char *)0x0;
    mVar10.~r0.len = 0;
    mVar10.~r2 = 0x278b;
    mVar10.~r1.data = pgVar2;
    return mVar10;
  }
                    /* Unresolved local var: int idx@[???] */
  local_b0.len = 0;
  local_70 = &local_b0;
  uVar5 = 0;
  uVar4 = 0;
  local_78 = paVar1;
  while ((int)uVar4 < (int)local_b0.str) {
    local_60 = (paVar1->Url).str;
    local_80 = (paVar1->Url).len;
    local_68 = (paVar1->Content).str;
    local_88 = (paVar1->Content).len;
    local_90 = uVar5 + 1;
    local_98 = uVar4 + 1;
    local_58 = paVar1;
    local_38 = piVar6;
    puStack_30 = (undefined8 *)uVar7;
    local_28 = piVar6;
    pvStack_20 = (unsafe_Pointer)uVar7;
    local_18 = piVar6;
    pvStack_10 = (unsafe_Pointer)uVar7;
    puStack_30 = runtime::runtime_convT64(local_98);
    local_38 = &int___Int_type;
    val.len = local_88;
    val.str = local_68;
    pvStack_20 = runtime::runtime_convTstring(val);
    local_28 = &string___String_type;
    val_00.len = local_80;
    val_00.str = local_60;
    pvStack_10 = runtime::runtime_convTstring(val_00);
    local_18 = &string___String_type;
    format.len = 0x13;
    format.str = "[%d] \"%s\"\nURL: %s\n\n";
    a.len = 3;
    a.array = (any *)&local_38;
    a.cap = 3;
    sVar8 = fmt::fmt_Sprintf(format,a);
    if ((uint)local_b0.len < local_90) {
      local_80 = sVar8.len;
      local_60 = sVar8.str;
      _Var9 = runtime::runtime_growslice(local_70,local_90,local_b0.len,1,&string___String_type);
      local_b0.len = _Var9.cap;
      uVar5 = _Var9.len;
      local_70 = _Var9.array;
      sVar8.len = local_80;
      sVar8.str = local_60;
    }
    else {
      uVar5 = local_90;
    }
    local_70[uVar5 - 1].len = sVar8.len;
    local_70[uVar5 - 1].str = sVar8.str;
    paVar1 = local_58 + 1;
    uVar4 = local_98;
  }
  sVar8 = (string)ZEXT816(0);
                    /* Unresolved local var: int i@[???] */
  while (0 < (int)uVar5) {
    _Var9.len = uVar5;
    _Var9.array = local_70;
    _Var9.cap = local_b0.len;
    local_a0 = uVar5;
    sVar8 = strings::strings_Join(_Var9,(string)ZEXT816(0));
    local_48 = piVar6;
    pvStack_40 = (unsafe_Pointer)uVar7;
    pvStack_40 = runtime::runtime_convTstring(sVar8);
    local_48 = &string___String_type;
    format_00.len = 2;
    format_00.str = "%s";
    a_00.len = 1;
    a_00.array = (any *)&local_48;
    a_00.cap = 1;
    sVar8 = fmt::fmt_Sprintf(format_00,a_00);
    if (sVar8.len < 0xbb9) break;
    uVar5 = local_a0 - 1;
  }
  iVar3 = sVar8.len;
  if (3000 < iVar3) {
    uVar5 = (local_78->Content).len;
    val_01.len = (uVar5 - iVar3) + 3000;
    if (uVar5 < val_01.len) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceAlen(iVar3,val_01.len,val_01.len);
    }
    local_38 = &int___Int_type;
    puStack_30 = &runtime_gcbits__;
    val_01.str = (local_78->Content).str;
    local_28 = piVar6;
    pvStack_20 = (unsafe_Pointer)uVar7;
    local_18 = piVar6;
    pvStack_10 = (unsafe_Pointer)uVar7;
    pvStack_20 = runtime::runtime_convTstring(val_01);
    local_28 = &string___String_type;
    pvStack_10 = runtime::runtime_convTstring(local_78->Url);
    local_18 = &string___String_type;
    format_01.len = 0x13;
    format_01.str = "[%d] \"%s\"\nURL: %s\n\n";
    a_01.len = 3;
    a_01.array = (any *)&local_38;
    a_01.cap = 3;
    sVar8 = fmt::fmt_Sprintf(format_01,a_01);
    local_48 = piVar6;
    pvStack_40 = (unsafe_Pointer)uVar7;
    pvStack_40 = runtime::runtime_convTstring(sVar8);
    local_48 = &string___String_type;
    format_02.len = 2;
    format_02.str = "%s";
    a_02.len = 1;
    a_02.array = (any *)&local_48;
    a_02.cap = 1;
    sVar8 = fmt::fmt_Sprintf(format_02,a_02);
  }
  mVar12.~r1.tab = (error_itab *)0x0;
  mVar12.~r0 = sVar8;
  mVar12.~r1.data = (unsafe_Pointer)0x0;
  mVar12.~r2 = 0;
  return mVar12;
}

