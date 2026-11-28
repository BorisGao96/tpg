// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByBrowser.func2  (FUNC-0xe890e0, entry 0xe890e0)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByBrowser.func2(void)
   Golang function info: {@address 021f5420 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_browser.go:117
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).updateParamByBrowser.func2() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__updateParamByBrowser_func2
               (struct___F_uintptr__X0_func_int__string___X1_int__X2_string__ *_context)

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
  (*_context->X0->F)((func_int__string_ *)_context->X1,(int)(_context->X2).str,
                     in_stack_ffffffffffffffe0);
  return;
}

