// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).TryPublish  (FUNC-0xd31040, entry 0xd31040)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).TryPublish(app/pkg/r3labs/sse.Server
   * s, string id, app/pkg/r3labs/sse.Event * event, bool ~r0)
   Golang function info: {@address 021c7d30 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:131
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).TryPublish(8, struct? {8, 8}, 8)
   ???
   Golang signature [from_rtti_method]: func (*Server) TryPublish(string, *sse.Event) bool
   Golang method in type {@address 01053040 *sse.Server} */

bool app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__TryPublish
               (app_pkg_r3labs_sse_Server *self,string param_2,app_pkg_r3labs_sse_Event *param_3)

{
  runtime_hchan *c;
  bool bVar1;
  app_pkg_r3labs_sse_Stream *paVar2;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Server *self_spill;
  string param_2_spill;
  app_pkg_r3labs_sse_Event *param_3_spill;
  app_pkg_r3labs_sse_Event *local_10;
  
                    /* Unresolved local var: app/pkg/r3labs/sse.Stream * stream@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paVar2 = app_pkg_r3labs_sse___Server__getStream(self,param_2);
  if (paVar2 == (app_pkg_r3labs_sse_Stream *)0x0) {
    return false;
  }
  c = paVar2->event;
  local_10 = app_pkg_r3labs_sse___Server__process(self);
  bVar1 = runtime::runtime_selectnbsend(c,&local_10);
  if (bVar1) {
    return true;
  }
  return false;
}

