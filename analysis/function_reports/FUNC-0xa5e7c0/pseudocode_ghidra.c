// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZScore  (FUNC-0xa5e7c0, entry 0xa5e7c0)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).ZScore(app/internal/pkg/cache.cacheRepo * c, string key,
   string member, float64 ~r0, error ~r1)
   Golang function info: {@address 0210f4e0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:169
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).ZScore(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) ZScore(string, string) (float64, error)
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

multireturn_float64_error_
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__ZScore
          (app_internal_pkg_cache_cacheRepo *self,string param_2,string param_3)

{
  error_itab *peVar1;
  void *pvVar2;
  undefined1 auVar3 [24];
  redis_FloatCmd *prVar4;
  internal_abi_Type *piVar5;
  undefined8 uVar6;
  error eVar7;
  string format;
  context_Context cVar8;
  __interface___ args;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  string param_3_spill;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: float64 val@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R0.data@[???]
                       Unresolved local var: uintptr ~R0.itab@[???] */
  piVar5 = (internal_abi_Type *)0x0;
  uVar6 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  cVar8.data = &runtime_zerobase;
  cVar8.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar4 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_ZScore
                     (self->wclient->cmdable,cVar8,param_2,param_3);
  peVar1 = (prVar4->baseCmd).err.tab;
  if (peVar1 == (error_itab *)0x0) {
    return (multireturn_float64_error_)ZEXT824((uint)prVar4->val);
  }
  pvVar2 = (prVar4->baseCmd).err.data;
  local_18 = piVar5;
  pvStack_10 = (unsafe_Pointer)uVar6;
  pvStack_10 = runtime::runtime_convTstring(param_2);
  local_18 = &string___String_type;
  eVar7.data = pvVar2;
  eVar7.tab = (runtime_itab *)peVar1;
  format.len = 0x18;
  format.str = (uint8 *)"redis zscore key: %s err";
  args.len = 1;
  args.array = (interface___ *)&local_18;
  args.cap = 1;
  eVar7 = github.com/pkg/errors::github_com_pkg_errors_Wrapf(eVar7,format,args);
  auVar3._16_8_ = 0;
  auVar3._0_8_ = eVar7.tab;
  auVar3._8_8_ = eVar7.data;
  return (multireturn_float64_error_)(auVar3 << 0x40);
}

