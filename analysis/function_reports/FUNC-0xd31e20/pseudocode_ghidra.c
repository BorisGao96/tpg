// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).run.func1.1  (FUNC-0xd31e20, entry 0xd31e20)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Stream).run.func1.1(void)
   Golang function info: {@address 021c80b0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:69
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).run.func1.1() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*Stream)
   run.func1.1(???) ???
   Golang method in type *Stream */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__run_func1_1(void *self)

{
  int unaff_RDX;
  undefined1 uStack0000000000000000;
  void *self_spill;
  undefined1 auStack_20 [24];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack(self);
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) && ((CURRENT_G._panic)->argp == &self_spill)) {
    (CURRENT_G._panic)->argp = auStack_20;
  }
  (*(code *)**(undefined8 **)(unaff_RDX + 8))
            (*(undefined8 *)(unaff_RDX + 0x10),*(undefined8 *)(unaff_RDX + 0x18),
             *(undefined8 *)(unaff_RDX + 0x20));
  return;
}

