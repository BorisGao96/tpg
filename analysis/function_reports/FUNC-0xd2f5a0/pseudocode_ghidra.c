// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventStreamReader).ReadEvent  (FUNC-0xd2f5a0, entry 0xd2f5a0)


/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*EventStreamReader).ReadEvent(app/pkg/r3labs/sse.EventStreamReader * e,
   []uint8 ~r0, error ~r1)
   Golang function info: {@address 021c7870 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/event.go:102
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*EventStreamReader).ReadEvent(8) ???
   Golang signature [from_rtti_method]: func (*EventStreamReader) ReadEvent() ([]uint8, error)
   Golang method in type {@address 00f81640 *sse.EventStreamReader} */

multireturn___uint8_error_
app/pkg/r3labs/sse::app_pkg_r3labs_sse___EventStreamReader__ReadEvent
          (app_pkg_r3labs_sse_EventStreamReader *self)

{
  bufio_Scanner *pbVar1;
  bool bVar2;
  unsafe_Pointer x;
  error_itab *peVar3;
  multireturn___uint8_error_ mVar4;
  multireturn___uint8_error_ mVar5;
  multireturn___uint8_error_ mVar6;
  multireturn___uint8_error_ mVar7;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_EventStreamReader *self_spill;
  
                    /* Unresolved local var: uint8 * ~R0.data@[???]
                       Unresolved local var: uintptr ~R0.itab@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  bVar2 = bufio::bufio___Scanner__Scan(self->scanner);
  if (bVar2) {
                    /* Unresolved local var: []uint8 event@[???] */
    mVar7.~r1 = (error)ZEXT816(0);
    mVar7.~r0 = self->scanner->token;
    return mVar7;
  }
                    /* Unresolved local var: error err@[???] */
  pbVar1 = self->scanner;
  peVar3 = (pbVar1->err).tab;
  if (((error_itab *)io_EOF.tab == peVar3) &&
     (bVar2 = runtime::runtime_ifaceeq((runtime_itab *)peVar3,(pbVar1->err).data,io_EOF.data), bVar2
     )) {
    peVar3 = (error_itab *)0x0;
    x = (unsafe_Pointer)0x0;
  }
  else {
    peVar3 = (pbVar1->err).tab;
    x = (pbVar1->err).data;
  }
  if (peVar3 == (error_itab *)0x0) {
    mVar6.~r1.data = io_EOF.data;
    mVar6.~r1.tab = (error_itab *)io_EOF.tab;
    mVar6.~r0 = (__uint8)ZEXT824(0);
    return mVar6;
  }
  if (((error_itab *)context_Canceled.tab == peVar3) &&
     (bVar2 = runtime::runtime_ifaceeq((runtime_itab *)peVar3,x,context_Canceled.data), bVar2)) {
    mVar5.~r1.data = io_EOF.data;
    mVar5.~r1.tab = (error_itab *)io_EOF.tab;
    mVar5.~r0 = (__uint8)ZEXT824(0);
    return mVar5;
  }
  mVar4.~r1.data = x;
  mVar4.~r1.tab = peVar3;
  mVar4.~r0 = (__uint8)ZEXT824(0);
  return mVar4;
}

