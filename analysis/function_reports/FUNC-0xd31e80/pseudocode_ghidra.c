// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.NewEventStreamReader.func1  (FUNC-0xd31e80, entry 0xd31e80)


/* DWARF original prototype: void app/pkg/r3labs/sse.NewEventStreamReader.func1([]uint8 data, bool
   atEOF, int ~r0, []uint8 ~r1, error ~r2)
   Golang function info: {@address 021c80f0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/event.go:40
   Golang stacktrace signature: func app/pkg/r3labs/sse.NewEventStreamReader.func1(struct? {8, 8,
   8}, 1) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

multireturn_int___uint8_error__conflict
app/pkg/r3labs/sse::app_pkg_r3labs_sse_NewEventStreamReader_func1(_closure *_context)

{
  undefined8 in_RAX;
  uint uVar1;
  uint in_RCX;
  int in_RBX;
  char in_DIL;
  multireturn_int_int_ mVar2;
  __uint8 data;
  multireturn_int___uint8_error__conflict mVar3;
  multireturn_int___uint8_error__conflict mVar4;
  undefined1 uStack0000000000000000;
  undefined8 uStack0000000000000008;
  int iStack0000000000000010;
  uint uStack0000000000000018;
  char cStack0000000000000020;
  
  uStack0000000000000008 = in_RAX;
  uStack0000000000000018 = in_RCX;
  iStack0000000000000010 = in_RBX;
  cStack0000000000000020 = in_DIL;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((cStack0000000000000020 != '\0') && (iStack0000000000000010 == 0)) {
    mVar3.~r1.cap = 0;
    mVar3.~r2.tab = (runtime_itab *)0x0;
    mVar3.~r0 = 0;
    mVar3.~r1.array = (uint8 *)0x0;
    mVar3.~r1.len = 0;
    mVar3.~r2.data = (void *)0x0;
    return mVar3;
  }
  data.len = iStack0000000000000010;
  data.array = (uint8 *)uStack0000000000000008;
  data.cap = uStack0000000000000018;
                    /* Unresolved local var: int i@[???]
                       Unresolved local var: int nlen@[???] */
  mVar2 = app_pkg_r3labs_sse_containsDoubleNewline(data);
  uVar1 = mVar2.~r0;
  if ((int)uVar1 < 0) {
    if (cStack0000000000000020 == '\0') {
      mVar4.~r1.cap = 0;
      mVar4.~r2.tab = (runtime_itab *)0x0;
      mVar4.~r0 = 0;
      mVar4.~r1.array = (uint8 *)0x0;
      mVar4.~r1.len = 0;
      mVar4.~r2.data = (void *)0x0;
      return mVar4;
    }
    return (multireturn_int___uint8_error__conflict)
           ZEXT3248(CONCAT824(uStack0000000000000018,
                              CONCAT816(iStack0000000000000010,
                                        CONCAT88(uStack0000000000000008,iStack0000000000000010))));
  }
  if (uStack0000000000000018 < uVar1) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceAcap(uVar1,mVar2.~r1,uVar1);
  }
  return (multireturn_int___uint8_error__conflict)
         ZEXT3248(CONCAT824(uStack0000000000000018,
                            CONCAT816(uVar1,CONCAT88(uStack0000000000000008,uVar1 + mVar2.~r1))));
}

