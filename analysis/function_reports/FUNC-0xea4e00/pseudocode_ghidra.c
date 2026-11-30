// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router::app/internal/router.NewHTTPServer  (FUNC-0xea4e00, entry 0xea4e00)


/* WARNING: Removing unreachable block (ram,0x00ea5372) */
/* WARNING: Removing unreachable block (ram,0x00ea52ed) */
/* WARNING: Removing unreachable block (ram,0x00ea503a) */
/* WARNING: Removing unreachable block (ram,0x00ea4f00) */
/* WARNING: Removing unreachable block (ram,0x00ea4ead) */
/* WARNING: Removing unreachable block (ram,0x00ea4f30) */
/* WARNING: Removing unreachable block (ram,0x00ea50ca) */
/* WARNING: Removing unreachable block (ram,0x00ea5330) */
/* WARNING: Removing unreachable block (ram,0x00ea53c9) */
/* WARNING: Removing unreachable block (ram,0x00ea4e60) */
/* DWARF original prototype: void app/internal/router.NewHTTPServer(go.uber.org/zap.Logger * logger,
   app/internal/router.Server * ~r0, error ~r1)
   Golang function info: {@address 021f6d98 "Flags: []"}
   Golang source: /go/src/app/internal/router/router.go:30
   Golang stacktrace signature: func app/internal/router.NewHTTPServer(8) ??? */

multireturn_app_internal_router_Server___error_
app/internal/router::app_internal_router_NewHTTPServer(go_uber_org_zap_Logger *logger)

{
  github_com_pkg_errors_stack *pgVar1;
  github_com_pkg_errors_fundamental *pgVar2;
  app_internal_router_resource *r;
  runtime_hmap *prVar3;
  app_pkg_r3labs_sse_Server *paVar4;
  go_uber_org_zap_zapcore_Field (*pagVar5) [1];
  struct___F_uintptr__X0__zap_Logger__X1__router_resource__ *fn;
  app_internal_router_Server *paVar6;
  char *pcVar7;
  int64 iVar8;
  app_internal_router_middleware_Middleware aVar9;
  any e;
  multireturn_app_internal_router_Server___error_ mVar10;
  multireturn_app_internal_pkg_cache_Repo_error_ mVar11;
  multireturn_v_src_corp_qihoo_net_soweb_go_lego_gin_core_Mux_error_ mVar12;
  string sVar13;
  __go_uber_org_zap_zapcore_Field _Var14;
  __v_src_corp_qihoo_net_soweb_go_lego_gin_core_Option options;
  go_uber_org_zap_Logger *logger_spill;
  undefined **local_408;
  code **ppcStack_400;
  char *local_3f8;
  undefined8 uStack_3f0;
  undefined8 local_3e8;
  int64 iStack_3e0;
  char *local_3d8;
  int64 iStack_3d0;
  internal_abi_Type *local_3c8;
  unsafe_Pointer pvStack_3c0;
  char *local_3b8;
  int iStack_3b0;
  undefined8 local_3a8;
  int64 iStack_3a0;
  char *local_398;
  int64 iStack_390;
  internal_abi_Type *local_388;
  unsafe_Pointer pvStack_380;
  undefined8 local_378;
  int64 local_370;
  undefined8 local_368;
  undefined8 local_360;
  undefined8 local_358;
  undefined8 local_350;
  undefined8 local_348;
  undefined8 local_340;
  undefined8 local_338;
  undefined8 local_330;
  undefined8 local_328;
  char *local_320;
  int64 iStack_318;
  undefined8 local_310;
  undefined8 local_308;
  undefined8 local_300;
  undefined8 local_2f8;
  undefined8 local_2f0;
  undefined8 local_2e8;
  undefined8 local_2e0;
  undefined8 local_2d8;
  undefined8 local_2d0;
  code *local_2c8;
  undefined8 local_2c0;
  undefined1 local_2b8 [80];
  undefined1 local_268 [336];
  undefined8 local_118;
  undefined1 local_110 [264];
  
                    /* Unresolved local var: app/internal/router.resource * r@[???]
                       Unresolved local var: app/internal/router.Server * s@[???]
                       Unresolved local var: app/internal/pkg/cache.Repo cacheRepo@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Mux
                       mux@[???]
                       Unresolved local var: app/configs.PrometheusConfig promCfg@[???] */
  pcVar7 = (char *)0x0;
  iVar8 = 0;
  while (&local_3f8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (logger == (go_uber_org_zap_Logger *)0x0) {
    pgVar1 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar2 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar2->msg).len = 0xf;
    (pgVar2->msg).str = &DAT_010fcb9a;
    pgVar2->stack = (github_com_pkg_errors_stack *)pgVar1;
    mVar10.~r1.data = pgVar2;
    mVar10.~r0 = (app_internal_router_Server *)SUB168(ZEXT816(0x1af6520) << 0x40,0);
    mVar10.~r1.tab = (runtime_itab *)SUB168(ZEXT816(0x1af6520) << 0x40,8);
    return mVar10;
  }
  r = runtime::runtime_newobject(&app_internal_router_resource___Struct_type.Type);
  r->logger = (go_uber_org_zap_Logger *)logger;
  prVar3 = runtime::runtime_makemap_small();
  paVar4 = runtime::runtime_newobject
                     (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Server___Struct_type.Type);
  paVar4->BufferSize = 0x400;
  paVar4->AutoStream = false;
  paVar4->AutoReplay = true;
  paVar4->streams = (map_string__sse_Stream)prVar3;
  prVar3 = runtime::runtime_makemap_small();
  paVar4->Headers = (map_string_string)prVar3;
  r->es = paVar4;
  paVar4->AutoStream = true;
  r->es->SplitData = true;
  r->es->AutoReplay = false;
  mVar11 = app/internal/pkg/cache::app_internal_pkg_cache_New();
  if (mVar11.~r1.tab != (runtime_itab *)0x0) {
    local_3f8 = "error";
    uStack_3f0 = 5;
    local_3e8 = CONCAT71((int7)((uint)pcVar7 >> 8),0x1a);
    local_3c8 = (mVar11.~r1.tab)->_type;
    local_3b8 = "error";
    iStack_3b0 = 5;
    local_3a8 = local_3e8;
    iStack_3e0 = iVar8;
    local_3d8 = pcVar7;
    iStack_3d0 = iVar8;
    pvStack_3c0 = mVar11.~r1.data;
    iStack_3a0 = iVar8;
    local_398 = pcVar7;
    iStack_390 = iVar8;
    local_388 = local_3c8;
    pvStack_380 = mVar11.~r1.data;
    pagVar5 = runtime::runtime_newobject
                        (&go.uber.org/zap/zapcore::_1_go_uber_org_zap_zapcore_Field___Array_type.
                          Type);
    (*pagVar5)[0].Key.str = local_3b8;
    (*pagVar5)[0].Key.len = iStack_3b0;
    *(undefined8 *)&(*pagVar5)[0].Type = local_3a8;
    (*pagVar5)[0].Integer = iStack_3a0;
    (*pagVar5)[0].String.str = local_398;
    (*pagVar5)[0].String.len = iStack_390;
    (*pagVar5)[0].Interface.tab = (interface____itab *)local_388;
    (*pagVar5)[0].Interface.data = pvStack_380;
    sVar13.len = 0xd;
    sVar13.str = "new cache err";
    _Var14.len = 1;
    _Var14.array = *pagVar5;
    _Var14.cap = 1;
    go.uber.org/zap::go_uber_org_zap___Logger__Fatal((go_uber_org_zap_Logger *)logger,sVar13,_Var14)
    ;
  }
  (r->cache).tab = mVar11.~r0.tab;
  (r->cache).data = mVar11.~r0.data;
  runtime::runtime_duffcopy_0047452c(local_268,app_configs_config);
  local_378 = local_118;
  runtime::runtime_duffcopy_004746fa(&local_370,local_110);
  local_320 = pcVar7;
  iStack_318 = iVar8;
  runtime::runtime_duffzero_00474390(&local_348);
  local_320 = (char *)local_378;
  iStack_318 = local_370;
  local_310 = local_368;
  local_308 = local_360;
  local_300 = local_358;
  local_2f8 = local_350;
  local_2f0 = local_348;
  local_2e8 = local_340;
  local_2e0 = local_338;
  local_2d8 = local_330;
  local_2d0 = local_328;
  runtime::runtime_duffzero_0047438b(&local_2e8);
  local_2c8 = app_internal_router_NewHTTPServer_WithPrometheusOptions_func3;
  local_2c0 = local_320;
  runtime::runtime_duffcopy_004746fa(local_2b8,&iStack_318);
  local_408 = &PTR_app_internal_router_NewHTTPServer_WithDisablePProf_func2_019bf310;
  ppcStack_400 = &local_2c8;
  options.len = 2;
  options.array = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Option ***)&local_408;
  options.cap = 2;
  mVar12 = v.src.corp.qihoo.net/soweb/go-lego/gin-core::
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_New(logger,options);
  if (mVar12.~r1.tab != (runtime_itab *)0x0) {
    e.data = mVar12.~r1.data;
    e.tab = (interface____itab *)(mVar12.~r1.tab)->_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e);
  }
  (r->mux).tab = mVar12.~r0.tab;
  (r->mux).data = mVar12.~r0.data;
  aVar9 = (app_internal_router_middleware_Middleware)
          app/internal/router/middleware::app_internal_router_middleware_New
                    (logger,(app_internal_pkg_cache_Repo)r->cache);
  r->middles = aVar9;
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__zap_Logger__X1__router_resource_____Struct_type.Type);
  fn->F = (uintptr)app_internal_router_NewHTTPServer_func1;
  fn->X0 = (go_uber_org_zap_Logger *)logger;
  fn->X1 = r;
  runtime::runtime_newproc((runtime_funcval *)fn);
  app_internal_router_setWebRouter((app_internal_router_resource *)r);
  paVar6 = runtime::runtime_newobject(&app_internal_router_Server___Struct_type.Type);
  (paVar6->Mux).tab = mVar12.~r0.tab;
  (paVar6->Mux).data = mVar12.~r0.data;
  return (multireturn_app_internal_router_Server___error_)ZEXT824(paVar6);
}

