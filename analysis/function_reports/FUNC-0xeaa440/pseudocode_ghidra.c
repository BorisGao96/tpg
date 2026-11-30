// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: main::main.main.func9  (FUNC-0xeaa440, entry 0xeaa440)


/* DWARF original prototype: void main.main.func9(void)
   Golang function info: {@address 021f82b0 "Flags: []"}
   Golang source: /go/src/app/main.go:43
   Golang stacktrace signature: [partial] [error] func main.main.func9() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void main::main_main_func9(_closure *_context)

{
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  undefined1 auStack_10 [8];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) &&
     ((CURRENT_G._panic)->argp == &uStack0000000000000008)) {
    (CURRENT_G._panic)->argp = auStack_10;
  }
  go.uber.org/zap::go_uber_org_zap___Logger__Sync((go_uber_org_zap_Logger *)_context[1].F);
  return;
}

