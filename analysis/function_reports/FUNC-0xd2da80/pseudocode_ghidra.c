// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).startReadLoop.func1  (FUNC-0xd2da80, entry 0xd2da80)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Client).startReadLoop.func1(void)
   Golang function info: {@address 021c7660 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:237
   Golang stacktrace signature: [partial] [error] func
   app/pkg/r3labs/sse.(*Client).startReadLoop.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Client */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__startReadLoop_func1
               (struct___F_uintptr__X0__sse_Client__X1__sse_EventStreamReader__X2_chan__sse_Event__X3_chan_error__
                *_context)

{
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  undefined1 auStack_28 [32];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) &&
     ((CURRENT_G._panic)->argp == &uStack0000000000000008)) {
    (CURRENT_G._panic)->argp = auStack_28;
  }
  app_pkg_r3labs_sse___Client__readLoop(_context->X0);
  return;
}

