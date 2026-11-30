// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run.func2  (FUNC-0xd31460, entry 0xd31460)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Stream).run.func2(void)
   Golang function info: {@address 021c7ee8 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:51
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).run.func2() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Stream */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__run_func2
               (struct___F_uintptr__X0_func__sse_Stream___X1__sse_Stream__ *_context)

{
  func__sse_Stream__F *pfVar1;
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
  pfVar1 = _context->X0->F;
  (*pfVar1)((func__sse_Stream_ *)_context->X1,(app_pkg_r3labs_sse_Stream *)pfVar1);
  return;
}

