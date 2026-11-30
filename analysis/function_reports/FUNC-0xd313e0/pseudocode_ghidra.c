// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run  (FUNC-0xd313e0, entry 0xd313e0)


/* WARNING: Removing unreachable block (ram,0x00d31424) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*Stream).run(app/pkg/r3labs/sse.Stream * str)
   Golang function info: {@address 021c7e90 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:50
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).run(8) ???
   Golang signature [from_rtti_method]: func (*Stream) run()
   Golang method in type {@address 01038060 *sse.Stream} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__run(app_pkg_r3labs_sse_Stream *self)

{
  struct___F_uintptr__X0_func__sse_Stream___X1__sse_Stream__ *fn;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Stream *self_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0_func__sse_Stream___X1__sse_Stream_____Struct_type.Type);
  fn->F = (uintptr)app_pkg_r3labs_sse___Stream__run_func2;
  fn->X0 = (func__sse_Stream_ *)&PTR_app_pkg_r3labs_sse___Stream__run_func1_019bfcc8;
  fn->X1 = self;
  runtime::runtime_newproc((runtime_funcval *)fn);
  return;
}

