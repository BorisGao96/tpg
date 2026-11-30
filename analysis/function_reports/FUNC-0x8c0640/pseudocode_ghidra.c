// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/configs::app/configs.Init  (FUNC-0x8c0640, entry 0x8c0640)


/* WARNING: Removing unreachable block (ram,0x008c0765) */
/* WARNING: Removing unreachable block (ram,0x008c072c) */
/* WARNING: Removing unreachable block (ram,0x008c07ea) */
/* WARNING: Removing unreachable block (ram,0x008c07bd) */
/* WARNING: Removing unreachable block (ram,0x008c0790) */
/* DWARF original prototype: void app/configs.Init(void)
   Golang function info: {@address 02091838 "Flags: []"}
   Golang source: /go/src/app/configs/configs.go:212
   Golang stacktrace signature: func app/configs.Init() ??? */

void app/configs::app_configs_Init(void)

{
  uint8 *puVar1;
  github_com_spf13_viper_Viper *pgVar2;
  string *psVar3;
  string *psVar4;
  error eVar5;
  error eVar6;
  any e;
  any e_00;
  any e_01;
  string sVar7;
  string sVar8;
  string sVar9;
  string sVar10;
  string sVar11;
  string sVar12;
  __string _Var13;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: string * configFile@[???]
                       Unresolved local var: string * configType@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  sVar7.len = 0x1a;
  sVar7.str = "/var/cmconfig/configs.toml";
  sVar9.len = 10;
  sVar9.str = "configfile";
  sVar11.len = 0x38;
  sVar11.str = "the configurations of app, default: /etc/app/config.toml";
  psVar3 = flag::flag___FlagSet__String((flag_FlagSet *)flag_CommandLine,sVar9,sVar7,sVar11);
  sVar8.len = 4;
  sVar8.str = "toml";
  sVar10.len = 10;
  sVar10.str = "configtype";
  sVar12.len = 0x43;
  sVar12.str = "the configurations type of app, eg: toml, yaml, json, default: toml";
  psVar4 = flag::flag___FlagSet__String((flag_FlagSet *)flag_CommandLine,sVar10,sVar8,sVar12);
  if (os_Args.len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB(1);
  }
  _Var13.len = os_Args.len + -1;
  _Var13.cap = os_Args.cap + -1;
  _Var13.array = (string *)
                 ((int)&(os_Args.array)->str + (uint)((dword)(-_Var13.cap >> 0x3f) & 0x10));
  flag::flag___FlagSet__Parse((flag_FlagSet *)flag_CommandLine,_Var13);
  pgVar2 = github_com_spf13_viper_v;
  if (psVar3->len != 0) {
    puVar1 = (uint8 *)psVar3->str;
    (github_com_spf13_viper_v->configFile).len = psVar3->len;
    (pgVar2->configFile).str = puVar1;
  }
  pgVar2 = github_com_spf13_viper_v;
  if (psVar4->len != 0) {
    puVar1 = (uint8 *)psVar4->str;
    (github_com_spf13_viper_v->configType).len = psVar4->len;
    (pgVar2->configType).str = puVar1;
  }
  eVar5 = github.com/spf13/viper::github_com_spf13_viper___Viper__ReadInConfig
                    ((github_com_spf13_viper_Viper *)github_com_spf13_viper_v);
  e_01.data = eVar5.data;
                    /* Unresolved local var: error err@[???] */
  if (eVar5.tab != (error_itab *)0x0) {
    e_01.tab = (interface____itab *)(eVar5.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e_01);
  }
                    /* Unresolved local var: error err@[???] */
  eVar6 = github.com/spf13/viper::github_com_spf13_viper___Viper__Unmarshal
                    ((github_com_spf13_viper_Viper *)github_com_spf13_viper_v);
  e_00.data = eVar6.data;
  if (eVar6.tab != (runtime_itab *)0x0) {
    e_00.tab = (interface____itab *)(eVar6.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e_00);
  }
  eVar6 = app_configs_checkConfigValidation();
  e.data = eVar6.data;
  if (eVar6.tab != (runtime_itab *)0x0) {
    e.tab = (interface____itab *)(eVar6.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e);
  }
  github.com/spf13/viper::github_com_spf13_viper___Viper__WatchConfig
            ((github_com_spf13_viper_Viper *)github_com_spf13_viper_v);
  github_com_spf13_viper_v->onConfigChange =
       (func_github_com_fsnotify_fsnotify_Event_ **)&PTR_app_configs_Init_func1_019bf308;
  return;
}

