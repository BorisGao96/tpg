// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).addSubscriber.func1  (FUNC-0xd31740, entry 0xd31740)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Stream).addSubscriber.func1(void)
   Golang function info: {@address 021c8018 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:123
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).addSubscriber.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Stream */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__addSubscriber_func1
               (struct___F_uintptr__X0_func_string___sse_Subscriber___X1_string__X2__sse_Subscriber__
                *_context)

{
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  undefined1 auStackY_a0 [128];
  string in_stack_ffffffffffffffe0;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) &&
     ((CURRENT_G._panic)->argp == &uStack0000000000000008)) {
    (CURRENT_G._panic)->argp = auStackY_a0 + 0x80;
  }
  (*_context->X0->F)((func_string___sse_Subscriber_ *)(_context->X1).str,in_stack_ffffffffffffffe0,
                     (app_pkg_r3labs_sse_Subscriber *)(_context->X1).len);
  return;
}

