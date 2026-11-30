// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Expire  (FUNC-0xa5ed20, entry 0xa5ed20)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).Expire(app/internal/pkg/cache.cacheRepo * c, string key,
   time.Duration ttl, bool ~r0)
   Golang function info: {@address 0210f640 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:204
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Expire(8, struct? {8, 8},
   8) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) Expire(string, time.Duration) bool
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

bool app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Expire
               (app_internal_pkg_cache_cacheRepo *self,string param_2,time_Duration param_3)

{
  github_com_go_redis_redis_v8_BoolCmd *pgVar1;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  time_Duration param_3_spill;
  
                    /* Unresolved local var: bool ok@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pgVar1 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_expire
                     (self->wclient->cmdable);
  return pgVar1->val;
}

