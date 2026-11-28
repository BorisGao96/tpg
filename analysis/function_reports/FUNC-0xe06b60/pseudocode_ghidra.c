// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).streamInit  (FUNC-0xe06b60, entry 0xe06b60)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).streamInit(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021e8fb8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1688
   Golang stacktrace signature: func app/internal/web/service/chat_service.(*service).streamInit(8,
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service) streamInit(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_string_error_int_
app/internal/web/service/chat_service::app_internal_web_service_chat_service___service__streamInit
          (app_internal_web_service_chat_service_service *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  go_uber_org_zap_SugaredLogger *pgVar2;
  unsafe_Pointer in_RCX;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  internal_abi_Type *piVar3;
  undefined8 uVar4;
  string sVar5;
  string sVar6;
  __uint8 _Var7;
  multireturn_string_error_int_ mVar8;
  multireturn_string_error_int_ mVar9;
  multireturn_string_error_int_ mVar10;
  multireturn_string_error_int_ mVar11;
  multireturn_string_error_int_ mVar12;
  __interface___ _Var13;
  __interface___ _Var14;
  undefined1 uStack0000000000000000;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000010;
  unsafe_Pointer pvStack0000000000000018;
  string in_stack_ffffffffffffff88;
  interface___ in_stack_ffffffffffffff98;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
  piVar3 = (internal_abi_Type *)0x0;
  uVar4 = 0;
  pvStack0000000000000018 = in_RCX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: string streamId@[???]
                       Unresolved local var: error err@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  mVar8 = app_internal_web_service_chat_service___service__getStreamId(self);
  mVar12.~r1.tab = mVar8.~r1.tab;
  if (mVar12.~r1.tab != (runtime_itab *)0x0) {
    sVar5 = strconv::strconv_FormatInt(mVar8.~r2,10);
    runtime::runtime_convTstring(sVar5);
    (*pvStack0000000000000010->Set)
              (pvStack0000000000000018,in_stack_ffffffffffffff88,in_stack_ffffffffffffff98);
    (*pvStack0000000000000010->Set)
              (pvStack0000000000000018,in_stack_ffffffffffffff88,in_stack_ffffffffffffff98);
    _Var7 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar8.~r2);
    sVar5 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var7.array,_Var7.len);
    runtime::runtime_convTstring(sVar5);
    (*pvStack0000000000000010->Set)
              (pvStack0000000000000018,in_stack_ffffffffffffff88,in_stack_ffffffffffffff98);
    c_00.data = pvStack0000000000000018;
    c_00.tab = (runtime_itab *)pvStack0000000000000010;
    pgVar2 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
    sVar6 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
    local_18 = piVar3;
    pvStack_10 = (unsafe_Pointer)uVar4;
    pvStack_10 = runtime::runtime_convTstring((string)sVar6);
    local_18 = &string___String_type;
    _Var14.len = 1;
    _Var14.array = (interface___ *)&local_18;
    _Var14.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar2,_Var14);
    mVar12.~r0.str = (uint8 *)0x0;
    mVar12.~r0.len = 0;
    mVar12.~r1.data = (void *)mVar8.~r1.data;
    mVar12.~r2 = mVar8.~r2;
    return mVar12;
  }
  vVar1.data = pvStack0000000000000018;
  vVar1.tab = pvStack0000000000000010;
  mVar9 = app_internal_web_service_chat_service___service__setStreamParams
                    (self,vVar1,(string)mVar8.~r0);
  mVar10.~r1.tab = mVar9.~r1.tab;
  if (mVar10.~r1.tab == (error_itab *)0x0) {
    mVar11.~r1.tab = (runtime_itab *)0x0;
    mVar11.~r0 = mVar8.~r0;
    mVar11.~r1.data = (void *)0x0;
    mVar11.~r2 = 0;
    return mVar11;
  }
  sVar5 = strconv::strconv_FormatInt(mVar9.~r2,10);
  runtime::runtime_convTstring(sVar5);
  (*pvStack0000000000000010->Set)
            (pvStack0000000000000018,in_stack_ffffffffffffff88,in_stack_ffffffffffffff98);
  (*pvStack0000000000000010->Set)
            (pvStack0000000000000018,in_stack_ffffffffffffff88,in_stack_ffffffffffffff98);
  _Var7 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(mVar9.~r2);
  sVar5 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var7.array,_Var7.len);
  runtime::runtime_convTstring(sVar5);
  (*pvStack0000000000000010->Set)
            (pvStack0000000000000018,in_stack_ffffffffffffff88,in_stack_ffffffffffffff98);
  c.data = pvStack0000000000000018;
  c.tab = (runtime_itab *)pvStack0000000000000010;
  pgVar2 = (go_uber_org_zap_SugaredLogger *)app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
  sVar6 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
  local_18 = piVar3;
  pvStack_10 = (unsafe_Pointer)uVar4;
  pvStack_10 = runtime::runtime_convTstring((string)sVar6);
  local_18 = &string___String_type;
  _Var13.len = 1;
  _Var13.array = (interface___ *)&local_18;
  _Var13.cap = 1;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar2,_Var13);
  mVar10.~r0.str = (uint8 *)0x0;
  mVar10.~r0.len = 0;
  mVar10.~r1.data = (void *)mVar9.~r1.data;
  mVar10.~r2 = mVar9.~r2;
  return mVar10;
}

