// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1.1  (FUNC-0xd2d920, entry 0xd2d920)


/* DWARF original prototype: void app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1.1(void)
   Golang function info: {@address 021c75c8 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:121
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1.1() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*Client)
   SubscribeWithContext.func1.1(???) ???
   Golang method in type *Client */

void app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__SubscribeWithContext_func1_1(void *self)

{
  int unaff_RDX;
  undefined1 uStack0000000000000000;
  void *self_spill;
  undefined1 auStack_10 [8];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack(self);
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) && ((CURRENT_G._panic)->argp == &self_spill)) {
    (CURRENT_G._panic)->argp = auStack_10;
  }
  (**(code **)(*(int *)(unaff_RDX + 8) + 0x18))(*(undefined8 *)(unaff_RDX + 0x10));
  return;
}

