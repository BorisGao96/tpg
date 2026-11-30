// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.ReportAgentTools.func1.1  (FUNC-0xdf1a40, entry 0xdf1a40)


/* DWARF original prototype: void app/internal/pkg/kafka_reporter.ReportAgentTools.func1.1(void)
   Golang function info: {@address 021e7bc8 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/kafka_reporter/reporter.go:31
   Golang stacktrace signature: func app/internal/pkg/kafka_reporter.ReportAgentTools.func1.1() ???
    */

void app/internal/pkg/kafka_reporter::app_internal_pkg_kafka_reporter_ReportAgentTools_func1_1(void)

{
  go_uber_org_zap_SugaredLogger *self;
  undefined8 uVar1;
  undefined8 uVar2;
  string val;
  __uint8 _Var3;
  __interface___ _Var4;
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  internal_abi_Type *local_38;
  string *psStack_30;
  any local_28;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
  uVar1 = 0;
  uVar2 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: interface_{} err@[???] */
  local_28 = runtime::runtime_gorecover((uintptr)&uStack0000000000000008);
  if (local_28.tab != (interface____itab *)0x0) {
    self = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    _Var3 = runtime/debug::runtime_debug_Stack();
    local_38 = &string___String_type;
    psStack_30 = &gostr_panic_recover__err_;
    local_18 = (internal_abi_Type *)uVar1;
    pvStack_10 = (unsafe_Pointer)uVar2;
    val = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var3.array,_Var3.len);
    pvStack_10 = runtime::runtime_convTstring(val);
    local_18 = &string___String_type;
    _Var4.len = 3;
    _Var4.array = (interface___ *)&local_38;
    _Var4.cap = 3;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(self,_Var4);
  }
  return;
}

