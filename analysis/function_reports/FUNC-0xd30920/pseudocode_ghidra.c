// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).CreateStream  (FUNC-0xd30920, entry 0xd30920)


/* WARNING: Removing unreachable block (ram,0x00d30b40) */
/* WARNING: Removing unreachable block (ram,0x00d30a95) */
/* WARNING: Removing unreachable block (ram,0x00d30ae8) */
/* WARNING: Removing unreachable block (ram,0x00d30ba5) */
/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*Server).CreateStream(app/pkg/r3labs/sse.Server * s, string id,
   app/pkg/r3labs/sse.Stream * ~r0, app/pkg/r3labs/sse.Stream * ~r0)
   Golang function info: {@address 021c7b20 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:78
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).CreateStream(8, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*Server) CreateStream(string) *sse.Stream
   Golang method in type {@address 01053040 *sse.Server} */

app_pkg_r3labs_sse_Stream *
app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__CreateStream
          (app_pkg_r3labs_sse_Server *self,string param_2)

{
  bool bVar1;
  bool bVar2;
  int size;
  func_string___sse_Subscriber_ *pfVar3;
  func_string___sse_Subscriber_ *pfVar4;
  int *piVar5;
  runtime_hchan *prVar6;
  runtime_hchan *prVar7;
  runtime_hchan *prVar8;
  runtime_hchan *prVar9;
  app_pkg_r3labs_sse_Stream *paVar10;
  undefined8 *puVar11;
  int iVar12;
  int iVar13;
  app_pkg_r3labs_sse_Server *self_spill;
  string param_2_spill;
  code *local_20;
  sync_RWMutex *psStack_18;
  code **local_10;
  
                    /* Unresolved local var: app/pkg/r3labs/sse.Stream * str@[???] */
  iVar12 = 0;
  iVar13 = 0;
  while (&psStack_18 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_10 = (code **)iVar12;
  sync::sync___RWMutex__Lock(&self->muStreams);
  local_20 = app_pkg_r3labs_sse___Server__CreateStream_func1;
  local_10 = &local_20;
  psStack_18 = &self->muStreams;
  piVar5 = runtime::runtime_mapaccess1_faststr
                     (&map_string__sse_Stream___Map_type,self->streams,param_2);
  if (*piVar5 == 0) {
    size = self->BufferSize;
    bVar1 = self->AutoReplay;
    bVar2 = self->AutoStream;
    pfVar3 = self->OnSubscribe;
    pfVar4 = self->OnUnsubscribe;
    prVar6 = runtime::runtime_makechan(&chan__sse_Subscriber___Chan_type,0);
    prVar7 = runtime::runtime_makechan(&chan__sse_Subscriber___Chan_type,0);
    prVar8 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,size);
    prVar9 = runtime::runtime_makechan(&chan_struct______Chan_type,0);
    paVar10 = runtime::runtime_newobject(&app_pkg_r3labs_sse_Stream___Struct_type.Type);
    (paVar10->ID).len = param_2.len;
    (paVar10->ID).str = param_2.str;
    paVar10->AutoReplay = bVar1;
    (paVar10->subscribers).len = iVar12;
    (paVar10->subscribers).cap = iVar13;
    (paVar10->subscribers).array = (app_pkg_r3labs_sse_Subscriber **)&runtime_zerobase;
    paVar10->isAutoStream = bVar2;
    paVar10->register = prVar6;
    paVar10->deregister = prVar7;
    paVar10->event = prVar8;
    paVar10->quit = prVar9;
    (paVar10->Eventlog).len = iVar12;
    (paVar10->Eventlog).cap = iVar13;
    (paVar10->Eventlog).array = (app_pkg_r3labs_sse_Event **)&runtime_zerobase;
    paVar10->OnSubscribe = pfVar3;
    paVar10->OnUnsubscribe = pfVar4;
    app_pkg_r3labs_sse___Stream__run(paVar10);
    puVar11 = runtime::runtime_mapassign_faststr
                        (&map_string__sse_Stream___Map_type,self->streams,param_2);
    *puVar11 = paVar10;
    (**local_10)();
    return paVar10;
  }
  puVar11 = runtime::runtime_mapaccess1_faststr
                      (&map_string__sse_Stream___Map_type,self->streams,param_2);
  paVar10 = (app_pkg_r3labs_sse_Stream *)*puVar11;
  (**local_10)();
  return paVar10;
}

