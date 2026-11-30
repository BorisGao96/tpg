// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.New  (FUNC-0xa5dc60, entry 0xa5dc60)


/* WARNING: Removing unreachable block (ram,0x00a5dd63) */
/* DWARF original prototype: void app/internal/pkg/cache.New(app/internal/pkg/cache.Repo ~r0, error
   ~r1)
   Golang function info: {@address 0210f188 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:62
   Golang stacktrace signature: func app/internal/pkg/cache.New() ??? */

multireturn_app_internal_pkg_cache_Repo_error_
app/internal/pkg/cache::app_internal_pkg_cache_New(void)

{
  app_internal_pkg_cache_cacheRepo *paVar1;
  multireturn_github_com_go_redis_redis_v8_Client___error_ mVar2;
  multireturn_github_com_go_redis_redis_v8_Client___error_ mVar3;
  multireturn_app_internal_pkg_cache_Repo_error_ mVar4;
  multireturn_app_internal_pkg_cache_Repo_error_ mVar5;
  multireturn_app_internal_pkg_cache_Repo_error_ mVar6;
  undefined1 auStackY_5a8 [128];
  app_configs_RedisConfig in_stack_fffffffffffffad8;
  undefined1 local_4c8 [32];
  undefined1 local_4a8 [200];
  undefined1 local_3e0 [376];
  undefined1 local_268 [152];
  undefined1 local_1d0 [456];
  
                    /* Unresolved local var: github.com/go-redis/redis/v8.Client * rclient@[???]
                       Unresolved local var: github.com/go-redis/redis/v8.Client * wclient@[???]
                       Unresolved local var: error err@[???] */
  while (local_4a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffcopy_0047452c(local_268,app_configs_config);
  runtime::runtime_duffcopy_004746fa(auStackY_5a8 + 0x80,local_1d0);
  mVar2 = app_internal_pkg_cache_redisConnect(in_stack_fffffffffffffad8);
  if (mVar2.~r1.tab != (runtime_itab *)0x0) {
    mVar6.~r1 = mVar2.~r1;
    mVar6.~r0 = (app_internal_pkg_cache_Repo)ZEXT816(0);
    return mVar6;
  }
  runtime::runtime_duffcopy_0047452c(local_4c8,app_configs_config);
  runtime::runtime_duffcopy_004746fa(auStackY_5a8 + 0x80,local_3e0);
  mVar3 = app_internal_pkg_cache_redisConnect(in_stack_fffffffffffffad8);
  if (mVar3.~r1.tab == (runtime_itab *)0x0) {
    paVar1 = runtime::runtime_newobject(&app_internal_pkg_cache_cacheRepo___Struct_type.Type);
    paVar1->rclient = (redis_Client *)mVar2.~r0;
    paVar1->wclient = (redis_Client *)mVar3.~r0;
    mVar4.~r0.data = paVar1;
    mVar4.~r0.tab = (runtime_itab *)&_app_internal_pkg_cache_cacheRepo__implements__cache_Repo__itab
    ;
    mVar4.~r1 = (error)ZEXT816(0);
    return mVar4;
  }
  mVar5.~r1 = mVar3.~r1;
  mVar5.~r0 = (app_internal_pkg_cache_Repo)ZEXT816(0);
  return mVar5;
}

