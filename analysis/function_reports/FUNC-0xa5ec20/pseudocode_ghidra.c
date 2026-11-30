// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).TTL  (FUNC-0xa5ec20, entry 0xa5ec20)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).TTL(app/internal/pkg/cache.cacheRepo * c, string key,
   time.Duration ~r0, error ~r1)
   Golang function info: {@address 0210f5e8 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:194
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).TTL(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) TTL(string) (time.Duration, error)
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

multireturn_time_Duration_error_
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__TTL
          (app_internal_pkg_cache_cacheRepo *self,string param_2)

{
  error_itab *peVar1;
  void *pvVar2;
  redis_DurationCmd *prVar3;
  internal_abi_Type *piVar4;
  undefined8 uVar5;
  error eVar6;
  multireturn_time_Duration_error_ mVar7;
  string format;
  context_Context cVar8;
  __interface___ args;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: time.Duration ttl@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  piVar4 = (internal_abi_Type *)0x0;
  uVar5 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  cVar8.data = &runtime_zerobase;
  cVar8.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar3 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_TTL
                     (self->rclient->cmdable,cVar8,param_2);
  peVar1 = (prVar3->baseCmd).err.tab;
  if (peVar1 == (error_itab *)0x0) {
    return (multireturn_time_Duration_error_)ZEXT824((uint)prVar3->val);
  }
  pvVar2 = (prVar3->baseCmd).err.data;
  local_18 = piVar4;
  pvStack_10 = (unsafe_Pointer)uVar5;
  pvStack_10 = runtime::runtime_convTstring(param_2);
  local_18 = &string___String_type;
  eVar6.data = pvVar2;
  eVar6.tab = (runtime_itab *)peVar1;
  format.len = 0x15;
  format.str = (uint8 *)"redis get key: %s err";
  args.len = 1;
  args.array = (interface___ *)&local_18;
  args.cap = 1;
  eVar6 = github.com/pkg/errors::github_com_pkg_errors_Wrapf(eVar6,format,args);
  mVar7.~r1.tab = (error_itab *)eVar6.tab;
  mVar7.~r0 = 0xffffffffffffffff;
  mVar7.~r1.data = eVar6.data;
  return mVar7;
}

