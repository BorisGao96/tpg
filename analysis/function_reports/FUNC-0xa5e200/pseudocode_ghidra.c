// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Client  (FUNC-0xa5e200, entry 0xa5e200)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).Client(app/internal/pkg/cache.cacheRepo * c,
   github.com/go-redis/redis/v8.Client * ~r0)
   Golang function info: {@address 0210f2d0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:127
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Client(8) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) Client() *redis.Client
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

redis_Client *
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Client
          (app_internal_pkg_cache_cacheRepo *self)

{
  app_internal_pkg_cache_cacheRepo *self_spill;
  
  return self->wclient;
}

