// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Server).ServeHTTP.func1  (FUNC-0xd30660, entry 0xd30660)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Server).ServeHTTP.func1(void)
   Golang function info: {@address 021c7a28 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/http.go:61
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Server).ServeHTTP.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Server */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__ServeHTTP_func1
               (struct___F_uintptr__X0__http_Request__X1__sse_Subscriber__X2__sse_Server__X3__sse_Stream__X4_string__
                *_context)

{
  app_pkg_r3labs_sse_Server *self;
  app_pkg_r3labs_sse_Stream *paVar1;
  app_pkg_r3labs_sse_Subscriber *paVar2;
  string sVar3;
  <_chan_struct___ c;
  uintptr *self_00;
  runtime_itab *prVar4;
  undefined1 uStack0000000000000000;
  app_pkg_r3labs_sse_Subscriber *local_10;
  
                    /* Unresolved local var: net/http.Request * r@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Subscriber * sub@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Server * s@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Stream * stream@[???]
                       Unresolved local var: string streamID@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  prVar4 = (runtime_itab *)(_context->X0->ctx).tab;
  self = _context->X2;
  paVar1 = _context->X3;
  sVar3 = _context->X4;
  if ((context_Context_itab *)prVar4 == (context_Context_itab *)0x0) {
    prVar4 = &context::context_backgroundCtx__implements__context_Context__itab;
    self_00 = &runtime_zerobase;
  }
  else {
    self_00 = (_context->X0->ctx).data;
  }
  paVar2 = _context->X1;
  c = (*((context_Context_itab *)prVar4)->Done)(self_00);
  runtime::runtime_chanrecv1(c,(unsafe_Pointer)0x0);
  local_10 = paVar2;
  runtime::runtime_chansend1(paVar2->quit,&local_10);
  if (local_10->removed != (runtime_hchan *)0x0) {
    runtime::runtime_chanrecv1(local_10->removed,(unsafe_Pointer)0x0);
  }
  if (((self->AutoStream != false) && (self->AutoReplay == false)) && (paVar1->subscriberCount == 0)
     ) {
    app_pkg_r3labs_sse___Server__RemoveStream(self,sVar3);
  }
  return;
}

