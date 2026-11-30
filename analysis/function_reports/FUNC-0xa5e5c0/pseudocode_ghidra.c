// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZCard  (FUNC-0xa5e5c0, entry 0xa5e5c0)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).ZCard(app/internal/pkg/cache.cacheRepo * c, string key, int64
   ~r0, error ~r1)
   Golang function info: {@address 0210f430 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:154
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).ZCard(8, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*cacheRepo) ZCard(string) (int64, error)
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

multireturn_int64_error_
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__ZCard
          (app_internal_pkg_cache_cacheRepo *self,string param_2)

{
  error_itab *peVar1;
  uint uVar2;
  unsafe_Pointer pvVar3;
  redis_IntCmd *prVar4;
  internal_abi_Type *piVar5;
  undefined8 uVar6;
  error eVar7;
  multireturn_int64_error_ mVar8;
  string format;
  context_Context cVar9;
  __interface___ args;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: int64 val@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  piVar5 = (internal_abi_Type *)0x0;
  uVar6 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  cVar9.data = &runtime_zerobase;
  cVar9.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar4 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_ZCard
                     (self->wclient->cmdable,cVar9,param_2);
  peVar1 = (prVar4->baseCmd).err.tab;
  uVar2 = prVar4->val;
  if (peVar1 == (error_itab *)0x0) {
    return (multireturn_int64_error_)ZEXT824(uVar2);
  }
  pvVar3 = (prVar4->baseCmd).err.data;
  local_18 = piVar5;
  pvStack_10 = (unsafe_Pointer)uVar6;
  pvStack_10 = runtime::runtime_convTstring(param_2);
  local_18 = &string___String_type;
  eVar7.data = pvVar3;
  eVar7.tab = (runtime_itab *)peVar1;
  format.len = 0x17;
  format.str = (uint8 *)"redis zcard key: %s err";
  args.len = 1;
  args.array = (interface___ *)&local_18;
  args.cap = 1;
  eVar7 = github.com/pkg/errors::github_com_pkg_errors_Wrapf(eVar7,format,args);
  mVar8.~r1.tab = (error_itab *)eVar7.tab;
  mVar8.~r0 = uVar2;
  mVar8.~r1.data = eVar7.data;
  return mVar8;
}

