// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router::app/internal/router.NewHTTPServer.func1.1  (FUNC-0xea54c0, entry 0xea54c0)


/* DWARF original prototype: void app/internal/router.NewHTTPServer.func1.1(void)
   Golang function info: {@address 021f6e40 "Flags: []"}
   Golang source: /go/src/app/internal/router/router.go:89
   Golang stacktrace signature: func app/internal/router.NewHTTPServer.func1.1() ??? */

void app/internal/router::app_internal_router_NewHTTPServer_func1_1(void)

{
  go_uber_org_zap_Logger *self;
  int unaff_RDX;
  any aVar1;
  string sVar2;
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  
                    /* Unresolved local var: go.uber.org/zap.Logger * logger@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
                    /* Unresolved local var: interface_{} err@[???] */
  self = *(go_uber_org_zap_Logger **)(unaff_RDX + 8);
  aVar1 = runtime::runtime_gorecover((uintptr)&uStack0000000000000008);
  if (aVar1.tab != (interface____itab *)0x0) {
    sVar2.len = 0x1f;
    sVar2.str = "panic recover route go func err";
    go.uber.org/zap::go_uber_org_zap___Logger__Fatal
              (self,sVar2,(__go_uber_org_zap_zapcore_Field)ZEXT824(0));
  }
  return;
}

