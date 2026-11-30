// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventLog).Clear  (FUNC-0xd2f840, entry 0xd2f840)


/* WARNING: Removing unreachable block (ram,0x00d2f858) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*EventLog).Clear(app/pkg/r3labs/sse.EventLog *
   e)
   Golang function info: {@address 021c7920 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/event_log.go:27
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*EventLog).Clear(8) ???
   Golang signature [from_rtti_method]: func (*EventLog) Clear()
   Golang method in type {@address 00fddda0 *sse.EventLog} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___EventLog__Clear(app_pkg_r3labs_sse_EventLog *self)

{
  int iVar1;
  int iVar2;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_EventLog *self_spill;
  
  iVar1 = 0;
  iVar2 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  self->len = iVar1;
  self->cap = iVar2;
  self->array = (app_pkg_r3labs_sse_Event **)0x0;
  return;
}

