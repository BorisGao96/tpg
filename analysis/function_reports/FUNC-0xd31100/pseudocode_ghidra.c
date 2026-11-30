// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).getStream  (FUNC-0xd31100, entry 0xd31100)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).getStream(app/pkg/r3labs/sse.Server *
   s, string id, app/pkg/r3labs/sse.Stream * ~r0, app/pkg/r3labs/sse.Stream * ~r0)
   Golang function info: {@address 021c7d88 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:145
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).getStream(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*Server) getStream(string) *sse.Stream
   Golang method in type {@address 01053040 *sse.Server} */

app_pkg_r3labs_sse_Stream *
app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__getStream
          (app_pkg_r3labs_sse_Server *self,string param_2)

{
  sync_atomic_Int32 *psVar1;
  sdword sVar2;
  app_pkg_r3labs_sse_Stream *paVar3;
  undefined8 *puVar4;
  undefined8 uVar5;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Server *self_spill;
  string param_2_spill;
  code *local_20;
  sync_RWMutex *psStack_18;
  code **local_10;
  
  uVar5 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  LOCK();
  psVar1 = &(self->muStreams).readerCount;
  sVar2 = psVar1->v;
  psVar1->v = psVar1->v + 1;
  UNLOCK();
  if ((sdword)(sVar2 + 1) < 0) {
    local_10 = (code **)uVar5;
    sync::sync_runtime_SemacquireRWMutexR(&(self->muStreams).readerSem,false,0);
  }
  local_20 = app_pkg_r3labs_sse___Server__getStream_func1;
  psStack_18 = &self->muStreams;
  local_10 = &local_20;
  puVar4 = runtime::runtime_mapaccess1_faststr
                     (&map_string__sse_Stream___Map_type,self->streams,param_2);
  paVar3 = (app_pkg_r3labs_sse_Stream *)*puVar4;
  (**local_10)();
  return paVar3;
}

