// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/config::app/internal/pkg/config.GetCnf  (FUNC-0xd17160, entry 0xd17160)


/* WARNING: Removing unreachable block (ram,0x00d1741a) */
/* WARNING: Removing unreachable block (ram,0x00d172ce) */
/* DWARF original prototype: void app/internal/pkg/config.GetCnf(app/configs.ConfigExtCnfFile ~r0,
   error ~r1)
   Golang function info: {@address 021c33d0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/config/config.go:27
   Golang stacktrace signature: func app/internal/pkg/config.GetCnf() ??? */

multireturn_app_configs_ConfigExtCnfFile_error_
app/internal/pkg/config::app_internal_pkg_config_GetCnf(void)

{
  app_configs_ConfigExtCnfFile *src;
  go_uber_org_zap_SugaredLogger *pgVar1;
  github_com_pkg_errors_stack *pgVar2;
  github_com_pkg_errors_fundamental *pgVar3;
  uint8 *puVar4;
  error_itab *peVar5;
  uint8 *puVar6;
  uint8 *puVar16;
  map_string___app_configs_PercentCfg phVar7;
  map_string___app_configs_PercentCfg phVar8;
  map_string___app_configs_PercentCfg phVar17;
  error eVar9;
  multireturn___byte_error_ mVar10;
  string sVar11;
  any v;
  __interface___ _Var12;
  __interface___ _Var13;
  string a0;
  string a0_00;
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined1 auVar18 [16];
  app_configs_ConfigExtCnfFile ~r0_return_result_alias;
  app_configs_ConfigExtCnfFile aaStack_7ffffff8 [4194302];
  internal_abi_Type *local_288;
  string *psStack_280;
  runtime__type *local_278;
  void *pvStack_270;
  undefined1 local_268 [552];
  string local_40;
  
                    /* Unresolved local var: app/configs.ConfigExtCnfFile * &tmp@[???]
                       Unresolved local var: []uint8 content@[???]
                       Unresolved local var: error err@[???] */
  while (&pvStack_270 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffzero_004742f8(&~r0_return_result_alias);
  src = runtime::runtime_newobject(&app/configs::app_configs_ConfigExtCnfFile___Struct_type.Type);
  runtime::runtime_duffcopy_0047452c(local_268,app_configs_config);
  mVar10 = os::os_ReadFile(local_40);
  peVar5 = mVar10.~r1.tab;
  if (peVar5 != (error_itab *)0x0) {
    pgVar1 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    local_288 = &string___String_type;
    psStack_280 = &gostr_err_;
    if (peVar5 == (error_itab *)0x0) {
      local_278 = (runtime__type *)0x0;
    }
    else {
      local_278 = peVar5->_type;
    }
    _Var12.len = 2;
    _Var12.array = (interface___ *)&local_288;
    _Var12.cap = 2;
    pvStack_270 = mVar10.~r1.data;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(pgVar1,_Var12);
    sVar11 = (*peVar5->Error)(mVar10.~r1.data);
    a0.len = 0x14;
    a0.str = &DAT_01103c78;
    sVar11 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar11);
    pgVar2 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar3 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    pgVar3->msg = sVar11;
    pgVar3->stack = (github_com_pkg_errors_stack *)pgVar2;
    runtime::runtime_duffcopy_00474580(&~r0_return_result_alias,src);
    puVar4 = (uint8 *)&github.com/pkg/errors::
                       _github_com_pkg_errors_fundamental__implements__error__itab;
    phVar7 = (map_string___app_configs_PercentCfg)pgVar3;
    auVar14 = CONCAT88(puVar4,phVar7);
    return (multireturn_app_configs_ConfigExtCnfFile_error_)
           CONCAT51216(~r0_return_result_alias,auVar14);
  }
  v.data = src;
  v.tab = (interface____itab *)&app/configs::_app_configs_ConfigExtCnfFile___Pointer_type;
  eVar9 = encoding/json::encoding_json_Unmarshal(mVar10.~r0,v);
  peVar5 = eVar9.tab;
  if (peVar5 == (error_itab *)0x0) {
    runtime::runtime_duffcopy_00474580(&~r0_return_result_alias,src);
    phVar17 = (map_string___app_configs_PercentCfg)0x0;
    register0x00000000 = (uint8 *)0x0;
    return (multireturn_app_configs_ConfigExtCnfFile_error_)
           CONCAT51216(~r0_return_result_alias,auVar18);
  }
  pgVar1 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
  local_288 = &string___String_type;
  psStack_280 = &gostr_err_;
  if (peVar5 == (error_itab *)0x0) {
    local_278 = (runtime__type *)0x0;
  }
  else {
    local_278 = peVar5->_type;
  }
  _Var13.len = 2;
  _Var13.array = (interface___ *)&local_288;
  _Var13.cap = 2;
  pvStack_270 = eVar9.data;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(pgVar1,_Var13);
  sVar11 = (*peVar5->Error)(eVar9.data);
  a0_00.len = 0x1e;
  a0_00.str = &DAT_0111146f;
  sVar11 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,sVar11);
  pgVar2 = github.com/pkg/errors::github_com_pkg_errors_callers();
  pgVar3 = runtime::runtime_newobject
                     (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
  pgVar3->msg = sVar11;
  pgVar3->stack = (github_com_pkg_errors_stack *)pgVar2;
  runtime::runtime_duffcopy_00474580(&~r0_return_result_alias,src);
  puVar6 = (uint8 *)&github.com/pkg/errors::
                     _github_com_pkg_errors_fundamental__implements__error__itab;
  phVar8 = (map_string___app_configs_PercentCfg)pgVar3;
  auVar15 = CONCAT88(puVar6,phVar8);
  return (multireturn_app_configs_ConfigExtCnfFile_error_)
         CONCAT51216(~r0_return_result_alias,auVar15);
}

