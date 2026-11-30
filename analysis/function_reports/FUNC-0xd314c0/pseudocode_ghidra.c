// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).close  (FUNC-0xd314c0, entry 0xd314c0)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Stream).close(app/pkg/r3labs/sse.Stream *
   str)
   Golang function info: {@address 021c7f28 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:91
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).close(8) ???
   Golang signature [from_rtti_method]: func (*Stream) close()
   Golang method in type {@address 01038060 *sse.Stream} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__close(app_pkg_r3labs_sse_Stream *self)

{
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Stream *self_spill;
  func__ local_18;
  app_pkg_r3labs_sse_Stream *paStack_10;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_18.F = app_pkg_r3labs_sse___Stream__close_func1;
  if ((self->quitOnce).done == 0) {
    paStack_10 = self;
    sync::sync___Once__doSlow(&self->quitOnce,&local_18);
  }
  return;
}

