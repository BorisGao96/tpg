// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/kafka_reporter::app/internal/pkg/kafka_reporter.getWriter.func1  (FUNC-0xdf1b20, entry 0xdf1b20)


/* WARNING: Removing unreachable block (ram,0x00df1ba0) */
/* WARNING: Removing unreachable block (ram,0x00df1bd4) */
/* DWARF original prototype: void app/internal/pkg/kafka_reporter.getWriter.func1(void)
   Golang function info: {@address 021e7c10 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/kafka_reporter/reporter.go:19
   Golang stacktrace signature: func app/internal/pkg/kafka_reporter.getWriter.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void app/internal/pkg/kafka_reporter::app_internal_pkg_kafka_reporter_getWriter_func1
               (_closure *_context)

{
  net_Addr nVar1;
  string network;
  __string addresses;
  undefined1 uStack0000000000000000;
  undefined *local_18;
  undefined8 uStack_10;
  
                    /* Unresolved local var: uint8 * ~R0.data@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  uStack_10 = 0xe;
  local_18 = &DAT_010fc6e5;
  network.len = 3;
  network.str = (uint8 *)"tcp";
  addresses.len = 1;
  addresses.array = (string *)&local_18;
  addresses.cap = 1;
  nVar1 = (net_Addr)
          github.com/segmentio/kafka-go::github_com_segmentio_kafka_go_makeNetAddr
                    (network,addresses);
  app_internal_pkg_kafka_reporter_agentToolsWriter =
       (github_com_segmentio_kafka_go_Writer *)
       runtime::runtime_newobject(&github.com/segmentio/kafka-go::kafka_Writer___Struct_type.Type);
  ((kafka_Writer *)app_internal_pkg_kafka_reporter_agentToolsWriter)->Addr = nVar1;
  (((kafka_Writer *)app_internal_pkg_kafka_reporter_agentToolsWriter)->Topic).len = 0x12;
  (((kafka_Writer *)app_internal_pkg_kafka_reporter_agentToolsWriter)->Topic).str = &DAT_01101629;
  ((kafka_Writer *)app_internal_pkg_kafka_reporter_agentToolsWriter)->AllowAutoTopicCreation = true;
  return;
}

