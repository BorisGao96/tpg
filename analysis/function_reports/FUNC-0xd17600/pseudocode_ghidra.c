// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/code::app/internal/web/code.init  (FUNC-0xd17600, entry 0xd17600)


/* DWARF original prototype: void app/internal/web/code.init(void)
   Golang function info: {@address 021c3470 "Flags: []"}
   Golang source: /go/src/app/internal/web/code/code.go:508
   Golang stacktrace signature: func app/internal/web/code.init() ??? */

void app/internal/web/code::app_internal_web_code_init(void)

{
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  app_internal_web_code_map_init_0();
  return;
}

