// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).HGetAll  (FUNC-0xa5fb00, entry 0xa5fb00)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).HGetAll(app/internal/pkg/cache.cacheRepo * c, string key,
   map[string]string ~r0)
   Golang function info: {@address 0210f9d8 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:298
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).HGetAll(8, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*cacheRepo) HGetAll(string) map[string]string
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

map_string_string
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__HGetAll
          (app_internal_pkg_cache_cacheRepo *self,string param_2)

{
  redis_StringStringMapCmd *prVar1;
  context_Context cVar2;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  
                    /* Unresolved local var: map[string]string ret@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  cVar2.data = &runtime_zerobase;
  cVar2.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar1 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_HGetAll
                     (self->rclient->cmdable,cVar2,param_2);
  return prVar1->val;
}

