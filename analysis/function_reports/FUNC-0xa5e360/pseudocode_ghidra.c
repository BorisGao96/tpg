// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZAdd  (FUNC-0xa5e360, entry 0xa5e360)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).ZAdd(app/internal/pkg/cache.cacheRepo * c, string key,
   []*github.com/go-redis/redis/v8.Z members, error ~r0)
   Golang function info: {@address 0210f380 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:140
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).ZAdd(8, struct? {8, 8},
   struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) ZAdd(string, []*redis.Z) error
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

error app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__ZAdd
                (app_internal_pkg_cache_cacheRepo *self,string param_2,___redis_Z param_3)

{
  runtime_itab *prVar1;
  void *pvVar2;
  error err;
  github_com_go_redis_redis_v8_IntCmd *pgVar3;
  internal_abi_Type *piVar4;
  undefined8 uVar5;
  error eVar6;
  string format;
  __interface___ args;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  ___redis_Z param_3_spill;
  internal_abi_Type *local_18;
  undefined8 uStack_10;
  
  piVar4 = (internal_abi_Type *)0x0;
  uVar5 = 0;
                    /* Unresolved local var: uint8 * ~R0.data@[???]
                       Unresolved local var: uintptr ~R0.itab@[???] */
  while ((int)register0x00000020 - 8U <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: error err@[???] */
  pgVar3 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_zAdd
                     (self->wclient->cmdable);
  prVar1 = (pgVar3->baseCmd).err.tab;
  if (prVar1 == (runtime_itab *)0x0) {
    return (error)ZEXT816(0);
  }
  pvVar2 = (pgVar3->baseCmd).err.data;
  local_18 = piVar4;
  uStack_10 = (unsafe_Pointer)uVar5;
  uStack_10 = runtime::runtime_convTstring(param_2);
  local_18 = &string___String_type;
  err.data = pvVar2;
  err.tab = prVar1;
  format.len = 0x16;
  format.str = (uint8 *)"redis zadd key: %s err";
  args.len = 1;
  args.array = (interface___ *)&local_18;
  args.cap = 1;
  eVar6 = (error)github.com/pkg/errors::github_com_pkg_errors_Wrapf(err,format,args);
  return eVar6;
}

