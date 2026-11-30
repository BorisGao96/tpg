// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router::app/internal/router.NewHTTPServer.func1  (FUNC-0xea5420, entry 0xea5420)


/* DWARF original prototype: void app/internal/router.NewHTTPServer.func1(void)
   Golang function info: {@address 021f6df0 "Flags: []"}
   Golang source: /go/src/app/internal/router/router.go:88
   Golang stacktrace signature: func app/internal/router.NewHTTPServer.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void app/internal/router::app_internal_router_NewHTTPServer_func1
               (struct___F_uintptr__X0__zap_Logger__X1__router_resource__ *_context)

{
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_Repo_itab *local_30;
  unsafe_Pointer pvStack_28;
  code *local_20;
  go_uber_org_zap_Logger *pgStack_18;
  code **local_10;
  
                    /* Unresolved local var: go.uber.org/zap.Logger * logger@[???]
                       Unresolved local var: app/internal/router.resource * r@[???]
                       Unresolved local var: app/internal/web/service/crontab_service.Service
                       cronSrv@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  pgStack_18 = _context->X0;
  local_20 = app_internal_router_NewHTTPServer_func1_1;
  local_10 = &local_20;
  local_30 = (_context->X1->cache).tab;
  pvStack_28 = (_context->X1->cache).data;
  app/internal/web/service/crontab_service::
  app_internal_web_service_crontab_service___service__SyncRedisLicenseInfo(&local_30);
  (**local_10)();
  return;
}

