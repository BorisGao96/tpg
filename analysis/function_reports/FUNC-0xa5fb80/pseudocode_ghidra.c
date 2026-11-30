// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Close  (FUNC-0xa5fb80, entry 0xa5fb80)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).Close(app/internal/pkg/cache.cacheRepo * c, error ~r0)
   Golang function info: {@address 0210fa30 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:304
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Close(8) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) Close() error
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

error app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Close
                (app_internal_pkg_cache_cacheRepo *self)

{
  error_itab *peVar1;
  error eVar2;
  error eVar3;
  string format;
  __interface___ args;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  error_itab *local_38;
  unsafe_Pointer local_30;
  runtime__type *local_28;
  unsafe_Pointer pvStack_20;
  runtime__type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: error err1@[???]
                       Unresolved local var: error err2@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  eVar2 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8___baseClient__Close
                    (self->wclient->baseClient);
  eVar3 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8___baseClient__Close
                    (self->rclient->baseClient);
  pvStack_10 = eVar3.data;
  peVar1 = eVar3.tab;
  local_38 = eVar2.tab;
  if ((local_38 == (error_itab *)0x0) && (peVar1 == (error_itab *)0x0)) {
    return (error)ZEXT816(0);
  }
  if (local_38 == (error_itab *)0x0) {
    local_28 = (runtime__type *)0x0;
  }
  else {
    local_28 = local_38->_type;
  }
  local_30 = eVar2.data;
  pvStack_20 = local_30;
  local_18 = (runtime__type *)0x0;
  if (peVar1 != (error_itab *)0x0) {
    local_18 = peVar1->_type;
  }
  format.len = 0x13;
  format.str = (uint8 *)"close error: %v; %v";
  args.len = 2;
  args.array = (interface___ *)&local_28;
  args.cap = 2;
  eVar2 = (error)github.com/pkg/errors::github_com_pkg_errors_Errorf(format,args);
  return eVar2;
}

