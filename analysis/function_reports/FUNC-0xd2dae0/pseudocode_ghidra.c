// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).readLoop  (FUNC-0xd2dae0, entry 0xd2dae0)


/* WARNING: Removing unreachable block (ram,0x00d2dc57) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*Client).readLoop(app/pkg/r3labs/sse.Client *
   c, app/pkg/r3labs/sse.EventStreamReader * reader, chan_*app/pkg/r3labs/sse.Event outCh,
   chan_error erChan)
   Golang function info: {@address 021c76b8 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:241
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Client).readLoop(8, 8, 8, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*Client) readLoop(???) ???
   Golang method in type {@address 0108cf40 *sse.Client} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__readLoop(app_pkg_r3labs_sse_Client *self)

{
  bool bVar1;
  unsafe_Pointer pvVar2;
  runtime_hchan *in_RCX;
  app_pkg_r3labs_sse_EventStreamReader *in_RBX;
  app_pkg_r3labs_sse_Client *paVar3;
  app_pkg_r3labs_sse_Client *extraout_RBX;
  runtime_hchan *in_RDI;
  int iVar4;
  uint8 *puVar5;
  int iVar6;
  internal_abi_SliceType *piVar7;
  undefined8 *puVar8;
  multireturn_app_pkg_r3labs_sse_Event___error_ mVar9;
  __byte val;
  multireturn___uint8_error_ mVar10;
  interface___ iVar11;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Client *self_spill;
  app_pkg_r3labs_sse_Event *local_50;
  uint8 *local_48;
  runtime_hchan *local_40;
  app_pkg_r3labs_sse_EventStreamReader *local_38;
  runtime_hchan *local_30;
  internal_abi_SliceType *local_28;
  undefined8 *puStack_20;
  error_itab *local_18;
  void *local_10;
  
  piVar7 = (internal_abi_SliceType *)0x0;
  puVar8 = (undefined8 *)0x0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_40 = in_RCX;
  local_38 = in_RBX;
  local_30 = in_RDI;
  while( true ) {
    mVar10 = app_pkg_r3labs_sse___EventStreamReader__ReadEvent(local_38);
    local_10 = mVar10.~r1.data;
    local_18 = mVar10.~r1.tab;
    paVar3 = mVar10.~r0.len;
    if (local_18 != (error_itab *)0x0) break;
    if ((self->Connected == false) && (self->connectedcb != (app_pkg_r3labs_sse_ConnCallback *)0x0))
    {
      self->Connected = true;
      local_48 = mVar10.~r0.array;
      (*self->connectedcb->F)((app_pkg_r3labs_sse_ConnCallback *)self,paVar3);
    }
    local_50 = (app_pkg_r3labs_sse_Event *)0x0;
    mVar9 = app_pkg_r3labs_sse___Client__processEvent(self);
    local_10 = mVar9.err.data;
    local_18 = mVar9.err.tab;
    local_50 = mVar9.event;
    if (local_18 == (error_itab *)0x0) {
      iVar6 = (local_50->ID).len;
      if (iVar6 == 0) {
                    /* Unresolved local var: void * typ@[???]
                       Unresolved local var: void * data@[???] */
        local_28 = (internal_abi_SliceType *)(self->LastEventID).v.tab;
        if ((local_28 == (internal_abi_SliceType *)0x0) ||
           (local_28 == (internal_abi_SliceType *)&sync_atomic_firstStoreInProgress)) {
          local_28 = piVar7;
          puStack_20 = puVar8;
        }
        else {
          puStack_20 = (self->LastEventID).v.data;
        }
        if (local_28 == &__uint8___Slice_type) {
          puVar5 = (uint8 *)*puStack_20;
          iVar6 = puStack_20[1];
          iVar4 = puStack_20[2];
        }
        else {
          iVar4 = 0;
          iVar6 = 0;
          puVar5 = (uint8 *)0x0;
        }
        (local_50->ID).len = iVar6;
        (local_50->ID).cap = iVar4;
        (local_50->ID).array = puVar5;
      }
      else {
        val.len = iVar6;
        val.array = (local_50->ID).array;
        val.cap = (local_50->ID).cap;
        pvVar2 = runtime::runtime_convTslice(val);
        iVar11.data = pvVar2;
        iVar11.tab = (interface____itab *)&__uint8___Slice_type;
        sync/atomic::sync_atomic___Value__Store(&self->LastEventID,iVar11);
      }
      if (((((local_50->ID).len != 0) || ((local_50->Data).len != 0)) ||
          ((local_50->Event).len != 0)) || ((local_50->Retry).len != 0)) {
        runtime::runtime_chansend1(local_40,&local_50);
      }
    }
  }
  if ((error_itab *)io_EOF.tab == local_18) {
    bVar1 = runtime::runtime_ifaceeq((runtime_itab *)local_18,local_10,io_EOF.data);
    paVar3 = extraout_RBX;
    if (bVar1) {
      runtime::runtime_chansend1(local_30,&DAT_01af1490);
      return;
    }
  }
  if (self->disconnectcb != (app_pkg_r3labs_sse_ConnCallback *)0x0) {
    self->Connected = false;
    (*self->disconnectcb->F)((app_pkg_r3labs_sse_ConnCallback *)self,paVar3);
  }
  runtime::runtime_chansend1(local_30,&local_18);
  return;
}

