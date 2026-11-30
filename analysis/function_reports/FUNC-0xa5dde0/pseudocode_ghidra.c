// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.redisConnect  (FUNC-0xa5dde0, entry 0xa5dde0)


/* WARNING: Removing unreachable block (ram,0x00a5de51) */
/* WARNING: Removing unreachable block (ram,0x00a5de74) */
/* DWARF original prototype: void app/internal/pkg/cache.redisConnect(app/configs.RedisConfig cfg,
   github.com/go-redis/redis/v8.Client * ~r0, error ~r1)
   Golang function info: {@address 0210f1d0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:81
   Golang stacktrace signature: func app/internal/pkg/cache.redisConnect() ??? */

multireturn_github_com_go_redis_redis_v8_Client___error_
app/internal/pkg/cache::app_internal_pkg_cache_redisConnect(app_configs_RedisConfig cfg)

{
  error_itab *peVar1;
  undefined1 auVar2 [24];
  github_com_go_redis_redis_v8_Options *opt;
  github_com_go_redis_redis_v8_Client *pgVar3;
  redis_StatusCmd *prVar4;
  int iVar5;
  int iVar6;
  error eVar7;
  string message;
  context_Context cVar8;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: time.Duration dt@[???]
                       Unresolved local var: time.Duration rt@[???]
                       Unresolved local var: github.com/go-redis/redis/v8.Client * client@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  opt = (github_com_go_redis_redis_v8_Options *)
        runtime::runtime_newobject(&github.com/go-redis/redis/v8::redis_Options___Struct_type.Type);
  (opt->Addr).len = cfg.Addr.len;
  iVar5 = 300;
  if (0 < cfg.DialTimeout) {
    iVar5 = cfg.DialTimeout;
  }
  iVar6 = 600;
  if (0 < cfg.ReadTimeout) {
    iVar6 = cfg.ReadTimeout;
  }
  (opt->Addr).str = cfg.Addr.str;
  (opt->Password).len = cfg.Pass.len;
  (opt->Password).str = cfg.Pass.str;
  opt->DB = cfg.Db;
  opt->MaxRetries = cfg.MaxRetries;
  opt->PoolSize = cfg.PoolSize;
  opt->MinIdleConns = cfg.MinIdleConns;
  opt->DialTimeout = iVar5 * 1000000;
  opt->ReadTimeout = iVar6 * 1000000;
  pgVar3 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_NewClient(opt);
                    /* Unresolved local var: error err@[???] */
  cVar8.data = &runtime_zerobase;
  cVar8.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar4 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_Ping
                     ((redis_cmdable *)pgVar3->cmdable,cVar8);
  peVar1 = (prVar4->baseCmd).err.tab;
  if (peVar1 == (error_itab *)0x0) {
    return (multireturn_github_com_go_redis_redis_v8_Client___error_)ZEXT824(pgVar3);
  }
  eVar7.data = (prVar4->baseCmd).err.data;
  eVar7.tab = (runtime_itab *)peVar1;
  message.len = 0xe;
  message.str = (uint8 *)"ping redis err";
  eVar7 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar7,message);
  auVar2._16_8_ = 0;
  auVar2._0_8_ = eVar7.tab;
  auVar2._8_8_ = eVar7.data;
  return (multireturn_github_com_go_redis_redis_v8_Client___error_)(auVar2 << 0x40);
}

