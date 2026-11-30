// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZRemRangeByRank  (FUNC-0xa5e6c0, entry 0xa5e6c0)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).ZRemRangeByRank(app/internal/pkg/cache.cacheRepo * c, string
   key, int64 start, int64 stop, error ~r0)
   Golang function info: {@address 0210f488 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:162
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).ZRemRangeByRank(8, struct?
   {8, 8}, 8, 8) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) ZRemRangeByRank(string, int64, int64)
   error
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

error app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__ZRemRangeByRank
                (app_internal_pkg_cache_cacheRepo *self,string param_2,int64 param_3,int64 param_4)

{
  error_itab *peVar1;
  void *pvVar2;
  error err;
  redis_IntCmd *prVar3;
  internal_abi_Type *piVar4;
  undefined8 uVar5;
  error eVar6;
  string format;
  context_Context cVar7;
  __interface___ args;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  int64 param_3_spill;
  int64 param_4_spill;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: uint8 * ~R0.data@[???]
                       Unresolved local var: uintptr ~R0.itab@[???] */
  piVar4 = (internal_abi_Type *)0x0;
  uVar5 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: error err@[???] */
  cVar7.data = &runtime_zerobase;
  cVar7.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar3 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_ZRemRangeByRank
                     (self->wclient->cmdable,cVar7,param_2,param_3,param_4);
  peVar1 = (prVar3->baseCmd).err.tab;
  if (peVar1 == (error_itab *)0x0) {
    return (error)ZEXT816(0);
  }
  pvVar2 = (prVar3->baseCmd).err.data;
  local_18 = piVar4;
  pvStack_10 = (unsafe_Pointer)uVar5;
  pvStack_10 = runtime::runtime_convTstring(param_2);
  local_18 = &string___String_type;
  err.data = pvVar2;
  err.tab = (runtime_itab *)peVar1;
  format.len = 0x21;
  format.str = (uint8 *)"redis zremrangebyrank key: %s err";
  args.len = 1;
  args.array = (interface___ *)&local_18;
  args.cap = 1;
  eVar6 = (error)github.com/pkg/errors::github_com_pkg_errors_Wrapf(err,format,args);
  return eVar6;
}

