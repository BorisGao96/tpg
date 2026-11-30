// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).StreamExists  (FUNC-0xd30e80, entry 0xd30e80)


/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*Server).StreamExists(app/pkg/r3labs/sse.Server * s, string id, bool ~r0)
   Golang function info: {@address 021c7c80 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:106
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).StreamExists(8, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*Server) StreamExists(string) bool
   Golang method in type {@address 01053040 *sse.Server} */

bool app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__StreamExists
               (app_pkg_r3labs_sse_Server *self,string param_2)

{
  app_pkg_r3labs_sse_Stream *paVar1;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Server *self_spill;
  string param_2_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paVar1 = app_pkg_r3labs_sse___Server__getStream(self,param_2);
  return paVar1 != (app_pkg_r3labs_sse_Stream *)0x0;
}

