// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).close.func1  (FUNC-0xd31520, entry 0xd31520)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Stream).close.func1(void)
   Golang function info: {@address 021c7f80 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:92
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).close.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Stream */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__close_func1(_closure *_context)

{
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: app/pkg/r3labs/sse.Stream * str@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  runtime::runtime_closechan(*(runtime_hchan **)(_context[1].F + 0x18));
  return;
}

