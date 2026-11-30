// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/log::app/internal/pkg/log.New.func4  (FUNC-0xd1c400, entry 0xd1c400)


/* DWARF original prototype: void app/internal/pkg/log.New.func4(void)
   Golang function info: {@address 021c5438 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/log/log.go:97
   Golang stacktrace signature: [partial] [error] func app/internal/pkg/log.New.func4() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void app/internal/pkg/log::app_internal_pkg_log_New_func4(_closure *_context)

{
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  undefined1 auStack_10 [8];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) &&
     ((CURRENT_G._panic)->argp == &uStack0000000000000008)) {
    (CURRENT_G._panic)->argp = auStack_10;
  }
  sync::sync___Mutex__Unlock((sync_Mutex *)_context[1].F);
  return;
}

