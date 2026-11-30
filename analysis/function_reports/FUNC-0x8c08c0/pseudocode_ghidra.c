// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/configs::app/configs.Init.func1  (FUNC-0x8c08c0, entry 0x8c08c0)


/* DWARF original prototype: void app/configs.Init.func1(github.com/fsnotify/fsnotify.Event e)
   Golang function info: {@address 020918c8 "Flags: []"}
   Golang source: /go/src/app/configs/configs.go:233
   Golang stacktrace signature: func app/configs.Init.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void app/configs::app_configs_Init_func1(_closure *_context)

{
  error eVar1;
  any e;
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: error err@[???] */
  eVar1 = github.com/spf13/viper::github_com_spf13_viper___Viper__Unmarshal
                    ((github_com_spf13_viper_Viper *)github_com_spf13_viper_v);
  e.data = eVar1.data;
  if (eVar1.tab != (runtime_itab *)0x0) {
    e.tab = (interface____itab *)(eVar1.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e);
  }
  return;
}

