// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Get  (FUNC-0xa5e220, entry 0xa5e220)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).Get(app/internal/pkg/cache.cacheRepo * c, string key, string
   ~r0, error ~r1)
   Golang function info: {@address 0210f328 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:131
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Get(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) Get(string) (string, error)
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

multireturn_string_error_
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Get
          (app_internal_pkg_cache_cacheRepo *self,string param_2)

{
  error_itab *peVar1;
  unsafe_Pointer pvVar2;
  string sVar3;
  bool bVar4;
  redis_StringCmd *prVar5;
  internal_abi_Type *piVar6;
  undefined8 uVar7;
  error err;
  error eVar8;
  multireturn_string_error_ mVar9;
  multireturn_string_error_ mVar10;
  error target;
  string format;
  context_Context cVar11;
  __interface___ args;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: string value@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: int ~R0.len@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  piVar6 = (internal_abi_Type *)0x0;
  uVar7 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  cVar11.data = &runtime_zerobase;
  cVar11.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar5 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_Get
                     (self->rclient->cmdable,cVar11,param_2);
  peVar1 = (prVar5->baseCmd).err.tab;
  sVar3 = prVar5->val;
  if (peVar1 != (error_itab *)0x0) {
    pvVar2 = (prVar5->baseCmd).err.data;
    eVar8.data = pvVar2;
    eVar8.tab = peVar1;
    target.data = &gostr_redis__nil;
    target.tab = (error_itab *)
                 &github.com/go-redis/redis/v8/internal/proto::
                  github_com_go_redis_redis_v8_internal_proto_RedisError__implements__error__itab;
    bVar4 = errors::errors_Is(eVar8,target);
    if (!bVar4) {
      local_18 = piVar6;
      pvStack_10 = (unsafe_Pointer)uVar7;
      pvStack_10 = runtime::runtime_convTstring(param_2);
      local_18 = &string___String_type;
      err.data = pvVar2;
      err.tab = (runtime_itab *)peVar1;
      format.len = 0x15;
      format.str = (uint8 *)"redis get key: %s err";
      args.len = 1;
      args.array = (interface___ *)&local_18;
      args.cap = 1;
      eVar8 = (error)github.com/pkg/errors::github_com_pkg_errors_Wrapf(err,format,args);
      mVar10.~r1 = eVar8;
      mVar10.~r0 = (string)ZEXT816(0);
      return mVar10;
    }
  }
  mVar9.~r1 = (error)ZEXT816(0);
  mVar9.~r0 = sVar3;
  return mVar9;
}

