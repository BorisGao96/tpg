// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func4  (FUNC-0xe05ea0, entry 0xe05ea0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func4(void)
   Golang function info: {@address 021e8e80 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1559
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream.func4() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionStream_func4
               (struct___F_uintptr__X0_core_Context__X1__core_context__ *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_context *pvVar1;
  net_http_Request *pnVar2;
  <_chan_struct___ c;
  uint8 *self;
  go_uber_org_zap_SugaredLogger *pgVar3;
  uint8 *extraout_RAX;
  runtime_itab *prVar4;
  uintptr *self_00;
  int iVar5;
  internal_abi_Type *piVar6;
  undefined8 uVar7;
  string sVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  time_Time tVar9;
  time_Time tVar10;
  __interface___ _Var11;
  __interface___ _Var12;
  internal_abi_Type *local_50;
  string *psStack_48;
  internal_abi_Type *local_40;
  unsafe_Pointer pvStack_38;
  internal_abi_Type *local_30;
  string *psStack_28;
  internal_abi_Type *local_20;
  unsafe_Pointer pvStack_18;
  undefined **local_10;
  
  piVar6 = (internal_abi_Type *)0x0;
  uVar7 = 0;
                    /* Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.context *
                       c@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       cReq@[???] */
  while (&local_40 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  pvVar1 = _context->X1;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__doProcessQuestionStream_func4_1_019c0a00
  ;
  pnVar2 = (*((_context->X0).tab)->Request)((_context->X0).data);
  prVar4 = (runtime_itab *)(pnVar2->ctx).tab;
  if ((context_Context_itab *)prVar4 == (context_Context_itab *)0x0) {
    prVar4 = &context::context_backgroundCtx__implements__context_Context__itab;
    self_00 = &runtime_zerobase;
  }
  else {
    self_00 = (pnVar2->ctx).data;
  }
  c = (*((context_Context_itab *)prVar4)->Done)(self_00);
  runtime::runtime_chanrecv1(c,(unsafe_Pointer)0x0);
  c_00.data = pvVar1;
  c_00.tab = (runtime_itab *)
             &v.src.corp.qihoo.net/soweb/go-lego/gin-core::
              _v_src_corp_qihoo_net_soweb_go_lego_gin_core_context__implements__core_Context__itab;
  sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionReplyRstString(c_00);
  self = sVar8.str;
  if (sVar8.len == 0) {
    c_01.data = pvVar1;
    c_01.tab = (runtime_itab *)
               &v.src.corp.qihoo.net/soweb/go-lego/gin-core::
                _v_src_corp_qihoo_net_soweb_go_lego_gin_core_context__implements__core_Context__itab
    ;
    pgVar3 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
    tVar9 = time::time_Now();
    iVar5 = tVar9.ext;
    if ((int)tVar9.wall < 0) {
      iVar5 = ((tVar9.wall & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    }
    c_02.data = pvVar1;
    c_02.tab = (runtime_itab *)
               &v.src.corp.qihoo.net/soweb/go-lego/gin-core::
                _v_src_corp_qihoo_net_soweb_go_lego_gin_core_context__implements__core_Context__itab
    ;
    tVar10 = app/internal/pkg/intid::app_internal_pkg_intid_InitTime(c_02);
    c_02.data = tVar10.ext;
    if ((int)tVar10.wall < 0) {
      c_02.data = ((tVar10.wall & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    }
    local_30 = &string___String_type;
    psStack_28 = &gostr_wait_cost;
    local_20 = piVar6;
    pvStack_18 = (unsafe_Pointer)uVar7;
    pvStack_18 = runtime::runtime_convT64
                           ((iVar5 * 1000 +
                            (uint)(int)(sdword)((dword)tVar9.wall & 0x3fffffff) / 1000000) -
                            (c_02.data * 1000 +
                            (uint)(int)(sdword)((dword)tVar10.wall & 0x3fffffff) / 1000000));
    local_20 = &int64___Int64_type;
    _Var11.len = 2;
    _Var11.array = (interface___ *)&local_30;
    _Var11.cap = 2;
    pgVar3 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(pgVar3,_Var11);
    c_03.data = pvVar1;
    c_03.tab = (runtime_itab *)
               &v.src.corp.qihoo.net/soweb/go-lego/gin-core::
                _v_src_corp_qihoo_net_soweb_go_lego_gin_core_context__implements__core_Context__itab
    ;
    sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_03);
    local_50 = &string___String_type;
    psStack_48 = &gostr_debug_info_stream_request_cancel;
    local_40 = piVar6;
    pvStack_38 = (unsafe_Pointer)uVar7;
    pvStack_38 = runtime::runtime_convTstring((string)sVar8);
    local_40 = &string___String_type;
    _Var12.len = 2;
    _Var12.array = (interface___ *)&local_50;
    _Var12.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar3,_Var12);
    self = extraout_RAX;
  }
  app_internal_web_service_chat_service___service__doProcessQuestionStream_func4_1(self);
  return;
}

