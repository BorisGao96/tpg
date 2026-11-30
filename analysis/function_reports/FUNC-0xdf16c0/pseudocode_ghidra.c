// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.getWriter  (FUNC-0xdf16c0, entry 0xdf16c0)


/* DWARF original prototype: void
   app/internal/pkg/kafka_reporter.getWriter(github.com/segmentio/kafka-go.Writer * ~r0)
   Golang function info: {@address 021e7ad8 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/kafka_reporter/reporter.go:18
   Golang stacktrace signature: func app/internal/pkg/kafka_reporter.getWriter() ??? */

github_com_segmentio_kafka_go_Writer *
app/internal/pkg/kafka_reporter::app_internal_pkg_kafka_reporter_getWriter(void)

{
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (app_internal_pkg_kafka_reporter_once.done == 0) {
    sync::sync___Once__doSlow
              ((sync_Once *)&app_internal_pkg_kafka_reporter_once,
               (func__ *)&PTR_app_internal_pkg_kafka_reporter_getWriter_func1_019c1280);
  }
  return app_internal_pkg_kafka_reporter_agentToolsWriter;
}

