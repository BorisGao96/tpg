// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventLog).Replay  (FUNC-0xd2f8a0, entry 0xd2f8a0)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*EventLog).Replay(app/pkg/r3labs/sse.EventLog
   * e, app/pkg/r3labs/sse.Subscriber * s)
   Golang function info: {@address 021c7978 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/event_log.go:32
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*EventLog).Replay(8, 8) ???
   Golang signature [from_rtti_method]: func (*EventLog) Replay(*sse.Subscriber)
   Golang method in type {@address 00fddda0 *sse.EventLog} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___EventLog__Replay
               (app_pkg_r3labs_sse_EventLog *self,app_pkg_r3labs_sse_Subscriber *param_2)

{
  uint uVar1;
  string s;
  multireturn_int_error_ mVar2;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_EventLog *self_spill;
  app_pkg_r3labs_sse_Subscriber *param_2_spill;
  uint8 local_28 [32];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  uVar1 = 0;
                    /* Unresolved local var: int i@[???] */
  do {
    if (self->len <= (int)uVar1) {
      return;
    }
    s = runtime::runtime_slicebytetostring
                  (&local_28,(self->array[uVar1]->ID).array,(self->array[uVar1]->ID).len);
    mVar2 = strconv::strconv_Atoi(s);
    if (param_2->eventid <= mVar2.~r0) {
      if ((uint)self->len <= uVar1) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex(uVar1,mVar2.~r1.tab);
      }
      runtime::runtime_chansend1(param_2->connection,self->array + uVar1);
    }
    uVar1 = uVar1 + 1;
                    /* Unresolved local var: int id@[???] */
  } while( true );
}

