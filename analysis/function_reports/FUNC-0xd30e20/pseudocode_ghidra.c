// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).RemoveStream.func1  (FUNC-0xd30e20, entry 0xd30e20)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).RemoveStream.func1(void)
   Golang function info: {@address 021c7c28 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:97
   Golang stacktrace signature: [partial] [error] func
   app/pkg/r3labs/sse.(*Server).RemoveStream.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Server */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__RemoveStream_func1(_closure *_context)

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
  sync::sync___RWMutex__Unlock((sync_RWMutex *)_context[1].F);
  return;
}

