// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.ReportAgentTools.func1  (FUNC-0xdf17c0, entry 0xdf17c0)


/* DWARF original prototype: void app/internal/pkg/kafka_reporter.ReportAgentTools.func1(void)
   Golang function info: {@address 021e7b78 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/kafka_reporter/reporter.go:30
   Golang stacktrace signature: func app/internal/pkg/kafka_reporter.ReportAgentTools.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void app/internal/pkg/kafka_reporter::app_internal_pkg_kafka_reporter_ReportAgentTools_func1
               (struct___F_uintptr__X0___uint8__ *_context)

{
  uint8 *ptr;
  int n;
  int iVar1;
  go_uber_org_zap_SugaredLogger *pgVar2;
  kafka_Writer *self;
  runtime_itab *prVar3;
  context_CancelFunc *_context_00;
  internal_abi_Type *piVar4;
  string *psVar5;
  string sVar6;
  context_Context parent;
  error eVar7;
  multireturn_context_Context_context_CancelFunc___ mVar8;
  string sVar9;
  __interface___ _Var10;
  __interface___ _Var11;
  __interface___ _Var12;
  string *local_d8;
  unsafe_Pointer local_d0;
  context_Context_itab *local_c8;
  internal_abi_Type *local_c0;
  string *psStack_b8;
  internal_abi_Type *local_b0;
  string *psStack_a8;
  uint8 *local_70;
  int local_68;
  int local_60;
  internal_abi_Type *local_18;
  undefined **ppuStack_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: []uint8 msg@[???]
                       Unresolved local var: context.Context ctx@[???] */
  piVar4 = (internal_abi_Type *)0x0;
  psVar5 = (string *)0x0;
  while (&psStack_b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  ptr = (_context->X0).array;
  n = (_context->X0).len;
  iVar1 = (_context->X0).cap;
  ppuStack_10 = &PTR_app_internal_pkg_kafka_reporter_ReportAgentTools_func1_1_019c1278;
  local_18 = piVar4;
  pgVar2 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
  local_c0 = piVar4;
  psStack_b8 = psVar5;
  sVar6 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,ptr,n);
  psStack_b8 = runtime::runtime_convTstring(sVar6);
  local_c0 = &string___String_type;
  sVar6.len = 0x39;
  sVar6.str = &DAT_0112f172;
  _Var11.len = 1;
  _Var11.array = (interface___ *)&local_c0;
  _Var11.cap = 1;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Infof(pgVar2,sVar6,_Var11);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar8 = context::context_WithTimeout(parent,5000000000);
  local_18 = (internal_abi_Type *)mVar8.~r1;
  local_d0 = mVar8.~r0.data;
  local_c8 = mVar8.~r0.tab;
                    /* Unresolved local var: error err@[???] */
  self = (kafka_Writer *)app_internal_pkg_kafka_reporter_getWriter();
  local_b0 = piVar4;
  psStack_a8 = psVar5;
  runtime::runtime_duffzero_00474379(&local_d8);
  local_70 = ptr;
  local_68 = n;
  local_60 = iVar1;
  eVar7 = github.com/segmentio/kafka-go::github_com_segmentio_kafka_go___Writer__WriteMessages(self)
  ;
  local_d8 = eVar7.data;
  prVar3 = eVar7.tab;
  if (prVar3 == (runtime_itab *)0x0) {
    pgVar2 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    local_c0 = &string___String_type;
    psStack_b8 = &gostr_kafka_write_agent_tools_success;
    _Var10.len = 1;
    _Var10.array = (interface___ *)&local_c0;
    _Var10.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar2,_Var10);
    (*(context_CancelFunc_F *)local_18->Size_)((context_CancelFunc *)local_18->Size_);
    app_internal_pkg_kafka_reporter_ReportAgentTools_func1_1();
    return;
  }
  pgVar2 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
  if (prVar3 == (runtime_itab *)0x0) {
    local_c0 = (internal_abi_Type *)0x0;
  }
  else {
    local_c0 = (internal_abi_Type *)prVar3->_type;
  }
  psStack_b8 = local_d8;
  sVar9.len = 0x26;
  sVar9.str = "kafka write agent_tools failed, err=%v";
  _Var12.len = 1;
  _Var12.array = (interface___ *)&local_c0;
  _Var12.cap = 1;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Errorf(pgVar2,sVar9,_Var12);
  (*(context_CancelFunc_F *)local_18->Size_)(_context_00);
  app_internal_pkg_kafka_reporter_ReportAgentTools_func1_1();
  return;
}

