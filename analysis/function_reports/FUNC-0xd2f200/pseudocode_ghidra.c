// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.NewEventStreamReader  (FUNC-0xd2f200, entry 0xd2f200)


/* WARNING: Removing unreachable block (ram,0x00d2f2fe) */
/* WARNING: Removing unreachable block (ram,0x00d2f24b) */
/* WARNING: Removing unreachable block (ram,0x00d2f2d1) */
/* WARNING: Removing unreachable block (ram,0x00d2f335) */
/* DWARF original prototype: void app/pkg/r3labs/sse.NewEventStreamReader(io.Reader eventStream, int
   maxBufferSize, app/pkg/r3labs/sse.EventStreamReader * ~r0)
   Golang function info: {@address 021c77c0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/event.go:35
   Golang stacktrace signature: func app/pkg/r3labs/sse.NewEventStreamReader(struct? {8, 8}, 8) ???
    */

app_pkg_r3labs_sse_EventStreamReader *
app/pkg/r3labs/sse::app_pkg_r3labs_sse_NewEventStreamReader(io_Reader eventStream,int maxBufferSize)

{
  bufio_Scanner *pbVar1;
  app_pkg_r3labs_sse_EventStreamReader *paVar2;
  int len;
  any e;
  any e_00;
  __uint8 _Var3;
  undefined1 uStack0000000000000000;
  io_Reader eventStream_spill;
  int maxBufferSize_spill;
  
                    /* Unresolved local var: bufio.Scanner * scanner@[???]
                       Unresolved local var: int initBufferSize@[???]
                       Unresolved local var: func([]uint8,_bool)_(int,_[]uint8,_error) * *
                       split@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pbVar1 = runtime::runtime_newobject(&bufio::bufio_Scanner___Struct_type.Type);
  (pbVar1->r).tab = (io_Reader_itab *)eventStream.tab;
  (pbVar1->r).data = eventStream.data;
  pbVar1->split = (bufio_SplitFunc *)&PTR_bufio_ScanLines_019bfcd8;
  pbVar1->maxTokenSize = 0x10000;
  if (maxBufferSize < 0) {
    len = 0x1000;
  }
  else if (maxBufferSize < 0x1000) {
    len = maxBufferSize;
  }
  else {
    len = 0x1000;
  }
  _Var3 = runtime::runtime_makeslice(&uint8___Uint8_type,len,len);
  if (pbVar1->scanCalled != false) {
    e_00.data = &gostr_Buffer_called_after_Scan;
    e_00.tab = (interface____itab *)&string___String_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e_00);
  }
  (pbVar1->buf).len = len;
  (pbVar1->buf).cap = len;
  (pbVar1->buf).array = _Var3.array;
  pbVar1->maxTokenSize = maxBufferSize;
  if (pbVar1->scanCalled != false) {
    e.data = &gostr_Split_called_after_Scan;
    e.tab = (interface____itab *)&string___String_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e);
  }
  pbVar1->split = (bufio_SplitFunc *)&PTR_app_pkg_r3labs_sse_NewEventStreamReader_func1_019bfcd0;
  paVar2 = runtime::runtime_newobject(&app_pkg_r3labs_sse_EventStreamReader___Struct_type.Type);
  paVar2->scanner = pbVar1;
  return (app_pkg_r3labs_sse_EventStreamReader *)paVar2;
}

