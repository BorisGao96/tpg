// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/configs::app/configs.init  (FUNC-0x8c0920, entry 0x8c0920)


/* WARNING: Removing unreachable block (ram,0x008c0943) */
/* DWARF original prototype: void app/configs.init(void)
   Golang function info: {@address 02091920 "Flags: []"}
   Golang source: /go/src/app/configs/configs.go:14
   Golang stacktrace signature: func app/configs.init() ??? */

void app/configs::app_configs_init(void)

{
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  app_configs_config =
       (app_configs_Config *)runtime::runtime_newobject(&app_configs_Config___Struct_type.Type);
  return;
}

