// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Exists  (FUNC-0xa5ee40, entry 0xa5ee40)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).Exists(app/internal/pkg/cache.cacheRepo * c, []string keys,
   bool ~r0)
   Golang function info: {@address 0210f6f0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:215
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Exists(8, struct? {8, 8,
   8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) Exists([]string) bool
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

bool app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Exists
               (app_internal_pkg_cache_cacheRepo *self,__string param_2)

{
  redis_IntCmd *prVar1;
  context_Context cVar2;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  __string param_2_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (param_2.len == 0) {
    return true;
  }
  cVar2.data = &runtime_zerobase;
  cVar2.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar1 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_Exists
                     (self->rclient->cmdable,cVar2,param_2);
  return 0 < prVar1->val;
}

