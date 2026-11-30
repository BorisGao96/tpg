// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).Close  (FUNC-0xd30760, entry 0xd30760)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).Close(app/pkg/r3labs/sse.Server * s)
   Golang function info: {@address 021c7a70 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:67
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).Close(8) ???
   Golang signature [from_rtti_method]: func (*Server) Close()
   Golang method in type {@address 01053040 *sse.Server} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Close(app_pkg_r3labs_sse_Server *self)

{
  runtime_hmap *h;
  int iVar1;
  undefined8 *puVar2;
  undefined8 uVar3;
  string ky;
  app_pkg_r3labs_sse_Server *self_spill;
  char *local_90;
  sync_RWMutex *local_88;
  code *local_80;
  sync_RWMutex *psStack_78;
  runtime_hiter local_70;
  code **local_10;
  
  uVar3 = 0;
  while (&local_70.overflow <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_88 = &self->muStreams;
  local_10 = (code **)uVar3;
  sync::sync___RWMutex__Lock(local_88);
  local_80 = app_pkg_r3labs_sse___Server__Close_func1;
  psStack_78 = local_88;
  local_10 = &local_80;
                    /* Unresolved local var: string id@[???] */
  h = self->streams;
  runtime::runtime_duffzero_0047438b(&local_90);
  runtime::runtime_mapiterinit(&map_string__sse_Stream___Map_type,h,&local_70);
  while (local_70.key != (string *)0x0) {
    local_90 = *(char **)local_70.key;
    iVar1 = *(int *)((int)local_70.key + 8);
    puVar2 = runtime::runtime_mapaccess1_faststr
                       (&map_string__sse_Stream___Map_type,self->streams,*(string *)local_70.key);
    app_pkg_r3labs_sse___Stream__close((app_pkg_r3labs_sse_Stream *)*puVar2);
    ky.len = iVar1;
    ky.str = local_90;
    runtime::runtime_mapdelete_faststr(&map_string__sse_Stream___Map_type,self->streams,ky);
    runtime::runtime_mapiternext(&local_70);
  }
  (**local_10)();
  return;
}

