// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).RemoveStream  (FUNC-0xd30ce0, entry 0xd30ce0)


/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*Server).RemoveStream(app/pkg/r3labs/sse.Server * s, string id)
   Golang function info: {@address 021c7bd0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:95
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).RemoveStream(8, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*Server) RemoveStream(string)
   Golang method in type {@address 01053040 *sse.Server} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__RemoveStream
               (app_pkg_r3labs_sse_Server *self,string param_2)

{
  int *piVar1;
  undefined8 *puVar2;
  undefined8 uVar3;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Server *self_spill;
  string param_2_spill;
  code *local_20;
  sync_RWMutex *psStack_18;
  code **local_10;
  
  uVar3 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_10 = (code **)uVar3;
  sync::sync___RWMutex__Lock(&self->muStreams);
  local_20 = app_pkg_r3labs_sse___Server__RemoveStream_func1;
  local_10 = &local_20;
  psStack_18 = &self->muStreams;
  piVar1 = runtime::runtime_mapaccess1_faststr
                     (&map_string__sse_Stream___Map_type,self->streams,param_2);
  if (*piVar1 != 0) {
    puVar2 = runtime::runtime_mapaccess1_faststr
                       (&map_string__sse_Stream___Map_type,self->streams,param_2);
    app_pkg_r3labs_sse___Stream__close((app_pkg_r3labs_sse_Stream *)*puVar2);
    runtime::runtime_mapdelete_faststr(&map_string__sse_Stream___Map_type,self->streams,param_2);
  }
  (**local_10)();
  return;
}

