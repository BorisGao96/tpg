// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/configs::app/configs.checkConfigValidation  (FUNC-0x8c0860, entry 0x8c0860)


/* DWARF original prototype: void app/configs.checkConfigValidation(error ~r0)
   Golang function info: {@address 02091880 "Flags: []"}
   Golang source: /go/src/app/configs/configs.go:241
   Golang stacktrace signature: func app/configs.checkConfigValidation() ??? */

error app/configs::app_configs_checkConfigValidation(void)

{
  github_com_go_playground_validator_v10_Validate *self;
  error eVar1;
  error eVar2;
  interface___ iVar3;
  context_Context cVar4;
  undefined1 uStack0000000000000000;
  context_backgroundCtx _autotmp_6;
  
                    /* Unresolved local var: github.com/go-playground/validator/v10.Validate *
                       validate@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  self = github.com/go-playground/validator/v10::github_com_go_playground_validator_v10_New
                   ((__github_com_go_playground_validator_v10_Option)ZEXT824(0));
  iVar3.data = app_configs_config;
  iVar3.tab = (interface____itab *)&_app_configs_Config___Pointer_type;
  cVar4.data = &runtime_zerobase;
  cVar4.tab = (context_Context_itab *)
              &context::context_backgroundCtx__implements__context_Context__itab;
  eVar1 = github.com/go-playground/validator/v10::
          github_com_go_playground_validator_v10___Validate__StructCtx
                    ((validator_Validate *)self,cVar4,iVar3);
  eVar2.tab = (runtime_itab *)eVar1.tab;
  eVar2.data = eVar1.data;
  return eVar2;
}

