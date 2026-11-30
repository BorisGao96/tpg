// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).startReadLoop  (FUNC-0xd2d980, entry 0xd2d980)


/* WARNING: Removing unreachable block (ram,0x00d2d9f8) */
/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*Client).startReadLoop(app/pkg/r3labs/sse.Client * c,
   app/pkg/r3labs/sse.EventStreamReader * reader, chan_*app/pkg/r3labs/sse.Event ~r0, chan_error
   ~r1)
   Golang function info: {@address 021c7608 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:234
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Client).startReadLoop(8, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*Client) startReadLoop(???) ???
   Golang method in type {@address 0108cf40 *sse.Client} */

multireturn_chan__app_pkg_r3labs_sse_Event_chan_error_
app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__startReadLoop(app_pkg_r3labs_sse_Client *self)

{
  multireturn_chan__app_pkg_r3labs_sse_Event_chan_error_ mVar1;
  runtime_hchan *prVar2;
  runtime_hchan *prVar3;
  struct___F_uintptr__X0__sse_Client__X1__sse_EventStreamReader__X2_chan__sse_Event__X3_chan_error__
  *fn;
  app_pkg_r3labs_sse_EventStreamReader *in_RBX;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Client *self_spill;
  app_pkg_r3labs_sse_EventStreamReader *paStack0000000000000010;
  
  paStack0000000000000010 = in_RBX;
                    /* Unresolved local var: chan_*app/pkg/r3labs/sse.Event outCh@[???]
                       Unresolved local var: chan_error erChan@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  prVar2 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0);
  prVar3 = runtime::runtime_makechan(&chan_error___Chan_type,0);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__sse_Client__X1__sse_EventStreamReader__X2_chan__sse_Event__X3_chan_error_____Struct_type
                   .Type);
  fn->F = (uintptr)app_pkg_r3labs_sse___Client__startReadLoop_func1;
  fn->X0 = self;
  fn->X1 = paStack0000000000000010;
  fn->X2 = prVar2;
  fn->X3 = prVar3;
  runtime::runtime_newproc((runtime_funcval *)fn);
  mVar1.~r1 = (chan_error)prVar3;
  mVar1.~r0 = (chan__app_pkg_r3labs_sse_Event)prVar2;
  return mVar1;
}

