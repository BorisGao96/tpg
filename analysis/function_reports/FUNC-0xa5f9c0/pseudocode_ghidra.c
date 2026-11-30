// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).HSet  (FUNC-0xa5f9c0, entry 0xa5f9c0)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).HSet(app/internal/pkg/cache.cacheRepo * c, string key,
   []interface_{} values, int64 ~r0)
   Golang function info: {@address 0210f928 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:288
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).HSet(8, struct? {8, 8},
   struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) HSet(string, []interface {}) int64
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

int64 app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__HSet
                (app_internal_pkg_cache_cacheRepo *self,string param_2,__interface___ param_3)

{
  redis_IntCmd *prVar1;
  context_Context cVar2;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  __interface___ param_3_spill;
  
                    /* Unresolved local var: int64 ret@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  cVar2.data = &runtime_zerobase;
  cVar2.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar1 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_HSet
                     (self->wclient->cmdable,cVar2,param_2,param_3);
  return prVar1->val;
}

