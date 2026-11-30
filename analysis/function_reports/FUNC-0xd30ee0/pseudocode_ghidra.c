// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).Publish  (FUNC-0xd30ee0, entry 0xd30ee0)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).Publish(app/pkg/r3labs/sse.Server *
   s, string id, app/pkg/r3labs/sse.Event * event)
   Golang function info: {@address 021c7cd8 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/server.go:114
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).Publish(8, struct? {8, 8}, 8) ???
   Golang signature [from_rtti_method]: func (*Server) Publish(string, *sse.Event)
   Golang method in type {@address 01053040 *sse.Server} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
               (app_pkg_r3labs_sse_Server *self,string param_2,app_pkg_r3labs_sse_Event *param_3)

{
  app_pkg_r3labs_sse_Stream *paVar1;
  internal_abi_Type *piVar2;
  undefined8 uVar3;
  string format;
  __any a;
  app_pkg_r3labs_sse_Server *self_spill;
  string param_2_spill;
  app_pkg_r3labs_sse_Event *param_3_spill;
  uint16 local_68 [4];
  app_pkg_r3labs_sse_Event *local_60;
  chan__sse_Event local_58;
  chan_struct___ local_50;
  app_pkg_r3labs_sse_Server *local_48;
  app_pkg_r3labs_sse_Event *local_40;
  internal_abi_Type *local_38;
  unsafe_Pointer pvStack_30;
  runtime_scase local_28;
  chan_struct___ local_18;
  undefined8 uStack_10;
  
                    /* Unresolved local var: app/pkg/r3labs/sse.Stream * stream@[???] */
  piVar2 = (internal_abi_Type *)0x0;
  uVar3 = 0;
  while (&local_18 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_48 = self;
  local_40 = param_3;
  paVar1 = app_pkg_r3labs_sse___Server__getStream(self,param_2);
  if (paVar1 == (app_pkg_r3labs_sse_Stream *)0x0) {
    local_38 = piVar2;
    pvStack_30 = (unsafe_Pointer)uVar3;
    pvStack_30 = runtime::runtime_convTstring(param_2);
    local_38 = &string___String_type;
    format.len = 0x11;
    format.str = "stream nil,id: %s";
    a.len = 1;
    a.array = (any *)&local_38;
    a.cap = 1;
    fmt::fmt_Errorf(format,a);
    return;
  }
  local_50 = paVar1->quit;
  local_58 = paVar1->event;
  local_60 = app_pkg_r3labs_sse___Server__process(local_48);
  local_18 = local_50;
  local_28.c = local_58;
  local_28.elem = &local_60;
  uStack_10 = uVar3;
  runtime::runtime_selectgo(&local_28,local_68,(uintptr *)0x0,1,1,true);
  return;
}

