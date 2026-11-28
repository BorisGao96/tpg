// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getUrlContent  (FUNC-0xe89320, entry 0xe89320)


/* WARNING: Removing unreachable block (ram,0x00e893b7) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).getUrlContent(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string url, int rstLen, string ~r0)
   Golang function info: {@address 021f5510 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_browser.go:159
   Golang stacktrace signature: func app/internal/router/middleware.(*middleware).getUrlContent(8,
   struct? {8, 8}, struct? {8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) getUrlContent(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::app_internal_router_middleware___middleware__getUrlContent
                 (app_internal_router_middleware_middleware *self)

{
  bool bVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint in_R8;
  internal_abi_Type *piVar5;
  undefined8 uVar6;
  string sVar7;
  string sVar8;
  __string _Var9;
  __rune _Var10;
  multireturn_string_error_int_ mVar11;
  string a0;
  __any a;
  __rune a_00;
  app_internal_router_middleware_middleware *self_spill;
  uint uStack0000000000000030;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffef0;
  string in_stack_ffffffffffffff00;
  uint local_d0;
  int local_c8;
  int local_c0;
  uint local_b8;
  int32 local_b0 [8];
  undefined1 local_90 [96];
  char *local_30;
  uint8 *local_28;
  string *local_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
  piVar5 = (internal_abi_Type *)0x0;
  uVar6 = 0;
  uStack0000000000000030 = in_R8;
                    /* Unresolved local var: string result@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string res@[???]
                       Unresolved local var: []string joinRst@[???] */
  while (local_90 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  mVar11 = (*((self->datasets).tab)->Crawl)
                     ((self->datasets).data,in_stack_fffffffffffffef0,in_stack_ffffffffffffff00);
  local_c8 = mVar11.~r0.len;
  local_30 = mVar11.~r0.str;
  if (mVar11.~r1.tab != (error_itab *)0x0) {
    return (string)ZEXT816(0);
  }
  _Var9 = runtime::runtime_growslice(&local_d0,1,0,1,&string___String_type);
  local_20 = _Var9.array;
  local_20->len = local_c8;
  local_20->str = local_30;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: string val@[???] */
  bVar1 = false;
                    /* Unresolved local var: []int32 tmp@[???] */
  sVar8 = (string)ZEXT816(0);
  do {
    local_c0 = sVar8.len;
    local_28 = sVar8.str;
    if (bVar1) {
      return sVar8;
    }
    local_d0 = uStack0000000000000030;
    _Var10 = runtime::runtime_stringtoslicerune((int32 (*) [32])local_b0,*local_20);
    uVar2 = _Var10.cap;
    uVar4 = _Var10.len;
    if ((int)local_d0 < (int)uVar4) {
      uVar3 = local_d0;
      if (uVar2 < local_d0) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAcap(uVar2,uVar4,local_d0);
      }
    }
    else {
      uVar3 = uVar4;
    }
    a_00.len = uVar3;
    a_00.array = _Var10.array;
    a_00.cap = uVar2;
    local_b8 = uVar3;
    local_18 = piVar5;
    pvStack_10 = (unsafe_Pointer)uVar6;
    sVar7 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,a_00);
    pvStack_10 = runtime::runtime_convTstring(sVar7);
    local_18 = &string___String_type;
    sVar7.len = 5;
    sVar7.str = "\"%s\"\n";
    a.len = 1;
    a.array = (any *)&local_18;
    a.cap = 1;
    sVar7 = fmt::fmt_Sprintf(sVar7,a);
    a0.len = local_c0;
    a0.str = (char *)local_28;
    sVar8 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar7);
    local_20 = local_20 + 1;
    uStack0000000000000030 = local_d0 - local_b8;
    bVar1 = true;
  } while( true );
}

