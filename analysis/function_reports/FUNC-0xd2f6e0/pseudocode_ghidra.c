// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*EventLog).Add  (FUNC-0xd2f6e0, entry 0xd2f6e0)


/* WARNING: Removing unreachable block (ram,0x00d2f7cf) */
/* WARNING: Removing unreachable block (ram,0x00d2f750) */
/* WARNING: Removing unreachable block (ram,0x00d2f780) */
/* WARNING: Removing unreachable block (ram,0x00d2f7f6) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*EventLog).Add(app/pkg/r3labs/sse.EventLog *
   e, app/pkg/r3labs/sse.Event * ev)
   Golang function info: {@address 021c78c8 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/event_log.go:16
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*EventLog).Add(8, 8) ???
   Golang signature [from_rtti_method]: func (*EventLog) Add(*sse.Event)
   Golang method in type {@address 00fddda0 *sse.EventLog} */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___EventLog__Add
               (app_pkg_r3labs_sse_EventLog *self,app_pkg_r3labs_sse_Event *param_2)

{
  app_pkg_r3labs_sse_Event **oldPtr;
  uint newLen;
  string s;
  __byte _Var1;
  time_Time tVar2;
  runtime_slice rVar3;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_EventLog *self_spill;
  app_pkg_r3labs_sse_Event *param_2_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (((((param_2->ID).len == 0) && ((param_2->Data).len == 0)) && ((param_2->Event).len == 0)) &&
     ((param_2->Retry).len == 0)) {
    return;
  }
  s = strconv::strconv_FormatInt(self->len,10);
  _Var1 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s);
  (param_2->ID).len = _Var1.len;
  (param_2->ID).cap = _Var1.cap;
  (param_2->ID).array = _Var1.array;
  tVar2 = time::time_Now();
  (param_2->timestamp).wall = tVar2.wall;
  (param_2->timestamp).ext = tVar2.ext;
  (param_2->timestamp).loc = (time_Location *)tVar2.loc;
  newLen = self->len + 1;
  oldPtr = self->array;
  if ((uint)self->cap < newLen) {
    rVar3 = runtime::runtime_growslice
                      (oldPtr,newLen,self->cap,1,&_app_pkg_r3labs_sse_Event___Pointer_type.Type);
    newLen = rVar3.len;
    oldPtr = rVar3.array;
    self->cap = rVar3.cap;
    self->array = oldPtr;
  }
  self->len = newLen;
  oldPtr[newLen - 1] = param_2;
  return;
}

