// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.ReportAgentTools  (FUNC-0xdf1720, entry 0xdf1720)


/* WARNING: Removing unreachable block (ram,0x00df1775) */
/* DWARF original prototype: void app/internal/pkg/kafka_reporter.ReportAgentTools([]uint8 msg)
   Golang function info: {@address 021e7b20 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/kafka_reporter/reporter.go:29
   Golang stacktrace signature: func app/internal/pkg/kafka_reporter.ReportAgentTools(struct? {8, 8,
   8}) ??? */

void app/internal/pkg/kafka_reporter::app_internal_pkg_kafka_reporter_ReportAgentTools(__uint8 msg)

{
  struct___F_uintptr__X0___uint8__ *fn;
  undefined1 uStack0000000000000000;
  __uint8 msg_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  fn = runtime::runtime_newobject(&struct___F_uintptr__X0___uint8_____Struct_type.Type);
  fn->F = (uintptr)app_internal_pkg_kafka_reporter_ReportAgentTools_func1;
  (fn->X0).len = msg.len;
  (fn->X0).cap = msg.cap;
  (fn->X0).array = msg.array;
  runtime::runtime_newproc((runtime_funcval *)fn);
  return;
}

