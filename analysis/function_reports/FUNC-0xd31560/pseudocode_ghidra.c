// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Stream).addSubscriber  (FUNC-0xd31560, entry 0xd31560)


/* WARNING: Removing unreachable block (ram,0x00d316a4) */
/* WARNING: Removing unreachable block (ram,0x00d315d4) */
/* WARNING: Removing unreachable block (ram,0x00d31625) */
/* WARNING: Removing unreachable block (ram,0x00d316d3) */
/* DWARF original prototype: void
   app/pkg/r3labs/sse.(*Stream).addSubscriber(app/pkg/r3labs/sse.Stream * str, int eventid,
   net/url.URL * url, app/pkg/r3labs/sse.Subscriber * ~r0)
   Golang function info: {@address 021c7fc0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/stream.go:107
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Stream).addSubscriber(8, 8, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*Stream) addSubscriber(???) ???
   Golang method in type {@address 01038060 *sse.Stream} */

app_pkg_r3labs_sse_Subscriber *
app/pkg/r3labs/sse::app_pkg_r3labs_sse___Stream__addSubscriber(app_pkg_r3labs_sse_Stream *self)

{
  int iVar1;
  runtime_hchan *prVar2;
  struct___F_uintptr__X0_func_string___sse_Subscriber___X1_string__X2__sse_Subscriber__ *fn;
  net_url_URL *in_RCX;
  int in_RBX;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Stream *self_spill;
  int iStack0000000000000010;
  net_url_URL *pnStack0000000000000018;
  app_pkg_r3labs_sse_Subscriber *local_30;
  char *local_28;
  app_pkg_r3labs_sse_Subscriber *local_20;
  func_string___sse_Subscriber_ *local_18;
  runtime_hchan *local_10;
  
  pnStack0000000000000018 = in_RCX;
  iStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/pkg/r3labs/sse.Subscriber * sub@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  LOCK();
  self->subscriberCount = self->subscriberCount + 1;
  UNLOCK();
  local_10 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x40);
  local_30 = runtime::runtime_newobject(&app_pkg_r3labs_sse_Subscriber___Struct_type.Type);
  local_30->eventid = iStack0000000000000010;
  local_30->quit = self->deregister;
  local_30->connection = local_10;
  local_30->URL = pnStack0000000000000018;
  if (self->isAutoStream != false) {
    prVar2 = runtime::runtime_makechan(&chan_struct______Chan_type,1);
    local_30->removed = prVar2;
  }
  runtime::runtime_chansend1(self->register,&local_30);
  local_18 = self->OnSubscribe;
  if (local_18 != (func_string___sse_Subscriber_ *)0x0) {
    local_20 = local_30;
    local_28 = (self->ID).str;
    iVar1 = (self->ID).len;
    fn = runtime::runtime_newobject
                   (&struct___F_uintptr__X0_func_string___sse_Subscriber___X1_string__X2__sse_Subscriber_____Struct_type
                     .Type);
    fn->F = (uintptr)app_pkg_r3labs_sse___Stream__addSubscriber_func1;
    fn->X0 = local_18;
    (fn->X1).len = iVar1;
    (fn->X1).str = local_28;
    fn->X2 = local_20;
    runtime::runtime_newproc((runtime_funcval *)fn);
  }
  return (app_pkg_r3labs_sse_Subscriber *)local_30;
}

