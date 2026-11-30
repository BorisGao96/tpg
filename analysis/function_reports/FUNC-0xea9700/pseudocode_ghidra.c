// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: main::main.main  (FUNC-0xea9700, entry 0xea9700)


/* WARNING: Removing unreachable block (ram,0x00ea9b13) */
/* WARNING: Removing unreachable block (ram,0x00ea9a38) */
/* WARNING: Removing unreachable block (ram,0x00ea99f4) */
/* WARNING: Removing unreachable block (ram,0x00ea9ab0) */
/* WARNING: Removing unreachable block (ram,0x00ea9b76) */
/* WARNING: Removing unreachable block (ram,0x00ea9955) */
/* DWARF original prototype: void main.main(void)
   Golang function info: {@address 021f8138 "Flags: []"}
   Golang source: /go/src/app/main.go:26
   Golang stacktrace signature: func main.main() ??? */

void main::main_main(void)

{
  unsafe_Pointer pvVar1;
  go_uber_org_zap_Logger *logger;
  app_internal_router_Server *paVar2;
  net_http_Server *pnVar3;
  net_http_Handler_itab *pnVar4;
  struct___F_uintptr__X0__http_Server__X1__zap_Logger__ *psVar5;
  func__ *(*papfVar6) [3];
  struct___F_uintptr__X0__router_Server__X1__zap_Logger__ *psVar7;
  internal_abi_Type *piVar8;
  undefined8 uVar9;
  string sVar10;
  string val;
  v_src_corp_qihoo_net_soweb_go_lego_pkg_shutdown_Hook vVar11;
  any e;
  any e_00;
  multireturn_go_uber_org_zap_Logger___error_ mVar12;
  __v_src_corp_qihoo_net_soweb_go_lego_pkg_logger_Option opts;
  multireturn_app_internal_router_Server___error_ mVar13;
  __any a;
  code *local_320;
  go_uber_org_zap_Logger *pgStack_318;
  code *local_310;
  char *local_308;
  undefined8 uStack_300;
  code *local_2f8;
  undefined8 local_2f0;
  undefined8 uStack_2e8;
  undefined1 local_2e0;
  code **local_2d8;
  code **ppcStack_2d0;
  undefined **local_2c8;
  code **ppcStack_2c0;
  internal_abi_Type *local_2b8;
  unsafe_Pointer pvStack_2b0;
  internal_abi_Type *local_2a8;
  unsafe_Pointer pvStack_2a0;
  code *local_298;
  char *pcStack_290;
  undefined8 local_288;
  string local_280;
  undefined1 local_270 [424];
  undefined8 local_c8;
  undefined8 local_c0;
  internal_abi_Type *local_10;
  
  piVar8 = (internal_abi_Type *)0x0;
  uVar9 = 0;
                    /* Unresolved local var: app/internal/router.Server * s@[???]
                       Unresolved local var: net/http.Server * server@[???]
                       Unresolved local var: go.uber.org/zap.Logger * loggers@[???]
                       Unresolved local var: error err@[???] */
  while (&local_308 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_10 = piVar8;
  app/configs::app_configs_Init();
  sVar10 = (string)(*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                             (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
  val.len = 0x12;
  val.str = "tpg_common_service";
  local_2b8 = piVar8;
  pvStack_2b0 = (unsafe_Pointer)uVar9;
  local_2a8 = piVar8;
  pvStack_2a0 = (unsafe_Pointer)uVar9;
  pvStack_2b0 = runtime::runtime_convTstring(val);
  local_2b8 = &string___String_type;
  pvStack_2a0 = runtime::runtime_convTstring(sVar10);
  local_2a8 = &string___String_type;
  sVar10.len = 6;
  sVar10.str = "%s[%s]";
  a.len = 2;
  a.array = (any *)&local_2b8;
  a.cap = 2;
  local_280 = fmt::fmt_Sprintf(sVar10,a);
  local_298 = main_main_WithField_func5;
  local_288 = 6;
  pcStack_290 = "domain";
  local_310 = main_main_WithTimeLayout_func6;
  uStack_300 = 0x13;
  local_308 = "2006-01-02 15:04:05";
  runtime::runtime_duffcopy_0047452c(local_270,app_configs_config);
  local_2f8 = main_main_WithSentry_func8;
  uStack_2e8 = local_c0;
  local_2f0 = local_c8;
  local_2e0 = 2;
  local_2d8 = &local_298;
  ppcStack_2d0 = &local_310;
  local_2c8 = &PTR_main_main_WithInfoLevel_func7_019bf2f0;
  ppcStack_2c0 = &local_2f8;
  opts.len = 4;
  opts.array = &local_2d8;
  opts.cap = 4;
  mVar12 = v.src.corp.qihoo.net/soweb/go-lego/pkg/logger::
           v_src_corp_qihoo_net_soweb_go_lego_pkg_logger_NewJSONLogger(opts);
  logger = (go_uber_org_zap_Logger *)mVar12.~r0;
  if (mVar12.~r1.tab != (runtime_itab *)0x0) {
    e_00.data = mVar12.~r1.data;
    e_00.tab = (interface____itab *)(mVar12.~r1.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e_00);
  }
  local_320 = main_main_func9;
  local_10 = (internal_abi_Type *)&local_320;
  pgStack_318 = logger;
  mVar13 = app/internal/router::app_internal_router_NewHTTPServer((go_uber_org_zap_Logger *)logger);
  paVar2 = (app_internal_router_Server *)mVar13.~r0;
  if (mVar13.~r1.tab != (runtime_itab *)0x0) {
    e.data = mVar13.~r1.data;
    e.tab = (interface____itab *)(mVar13.~r1.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e);
  }
  pnVar3 = runtime::runtime_newobject(&net/http::net_http_Server___Struct_type.Type);
  (pnVar3->Addr).len = 5;
  (pnVar3->Addr).str = ":8001";
  pvVar1 = (paVar2->Mux).data;
  pnVar4 = (net_http_Handler_itab *)
           runtime::runtime_convI2I
                     (&net/http::net_http_Handler___Interface_type,(runtime_itab *)(paVar2->Mux).tab
                     );
  (pnVar3->Handler).tab = pnVar4;
  (pnVar3->Handler).data = pvVar1;
  psVar5 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__http_Server__X1__zap_Logger_____Struct_type.Type);
  psVar5->F = (uintptr)main_main_func1;
  psVar5->X0 = pnVar3;
  psVar5->X1 = logger;
  runtime::runtime_newproc((runtime_funcval *)psVar5);
  vVar11 = v.src.corp.qihoo.net/soweb/go-lego/pkg/shutdown::
           v_src_corp_qihoo_net_soweb_go_lego_pkg_shutdown_NewHook();
  papfVar6 = runtime::runtime_newobject(&_3_func_____Array_type.Type);
  psVar5 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__http_Server__X1__zap_Logger_____Struct_type.Type);
  psVar5->F = (uintptr)main_main_func2;
  psVar5->X0 = pnVar3;
  psVar5->X1 = logger;
  (*papfVar6)[0] = (func__ *)psVar5;
  psVar7 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__router_Server__X1__zap_Logger_____Struct_type.Type);
  psVar7->F = (uintptr)main_main_func3;
  psVar7->X0 = paVar2;
  psVar7->X1 = logger;
  (*papfVar6)[1] = (func__ *)psVar7;
  psVar7 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__router_Server__X1__zap_Logger_____Struct_type.Type);
  psVar7->F = (uintptr)main_main_func4;
  psVar7->X0 = paVar2;
  psVar7->X1 = logger;
  (*papfVar6)[2] = (func__ *)psVar7;
  (*(code *)(vVar11.tab)->fun[0])(vVar11.data,papfVar6,3,3);
  (**(code **)local_10)();
  return;
}

