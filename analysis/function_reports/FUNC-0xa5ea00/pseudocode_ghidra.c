// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).ZRangeWithScores  (FUNC-0xa5ea00, entry 0xa5ea00)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).ZRangeWithScores(app/internal/pkg/cache.cacheRepo * c, string
   key, int64 start, int64 stop, []github.com/go-redis/redis/v8.Z ~r0, error ~r1)
   Golang function info: {@address 0210f590 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:185
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).ZRangeWithScores(8, struct?
   {8, 8}, 8, 8) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) ZRangeWithScores(string, int64, int64)
   ([]redis.Z, error)
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

multireturn___redis_Z_error_
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__ZRangeWithScores
          (app_internal_pkg_cache_cacheRepo *self,string param_2,int64 param_3,int64 param_4)

{
  redis_cmdable *self_00;
  error_itab *peVar1;
  unsafe_Pointer pvVar2;
  redis_ZRangeArgs rVar3;
  redis_ZSliceCmd *prVar4;
  internal_abi_Type *piVar5;
  int64 iVar6;
  error eVar7;
  error err;
  multireturn___redis_Z_error_ mVar8;
  multireturn___redis_Z_error_ mVar9;
  string format;
  context_Context cVar10;
  __interface___ args;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  int64 param_3_spill;
  int64 param_4_spill;
  internal_abi_Type *local_60;
  unsafe_Pointer pvStack_58;
  char *local_50;
  int iStack_48;
  internal_abi_Type *local_40;
  internal_abi_Type *local_38;
  internal_abi_Type *piStack_30;
  internal_abi_Type *local_28;
  int64 iStack_20;
  internal_abi_Type *local_18;
  int64 iStack_10;
  
                    /* Unresolved local var: []github.com/go-redis/redis/v8.Z val@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  piVar5 = (internal_abi_Type *)0x0;
  iVar6 = 0;
  while (&local_60 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  self_00 = self->wclient->cmdable;
  local_50 = param_2.str;
  iStack_48 = param_2.len;
  local_40 = (internal_abi_Type *)iVar6;
  local_38 = piVar5;
  piStack_30 = (internal_abi_Type *)iVar6;
  local_28 = piVar5;
  iStack_20 = iVar6;
  local_18 = piVar5;
  iStack_10 = iVar6;
  local_38 = runtime::runtime_convT64(param_3);
  local_40 = &int64___Int64_type;
  local_28 = runtime::runtime_convT64(param_4);
  piStack_30 = &int64___Int64_type;
  rVar3.Key.len = iStack_48;
  rVar3.Key.str = local_50;
  rVar3.Start.tab = (interface____itab *)local_40;
  rVar3.Start.data = local_38;
  rVar3.Stop.tab = (interface____itab *)&int64___Int64_type;
  rVar3.Stop.data = local_28;
  rVar3.ByScore = (bool)(undefined1)iStack_20;
  rVar3.ByLex = (bool)iStack_20._1_1_;
  rVar3.Rev = (bool)iStack_20._2_1_;
  rVar3._51_5_ = iStack_20._3_5_;
  rVar3.Offset = (int64)local_18;
  rVar3.Count = iStack_10;
  cVar10.data = &runtime_zerobase;
  cVar10.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar4 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_ZRangeArgsWithScores
                     (self_00,cVar10,rVar3);
  peVar1 = (prVar4->baseCmd).err.tab;
  if (peVar1 == (error_itab *)0x0) {
    mVar9.~r1 = (error)ZEXT816(0);
    mVar9.~r0 = prVar4->val;
    return mVar9;
  }
  pvVar2 = (prVar4->baseCmd).err.data;
  local_60 = piVar5;
  pvStack_58 = (unsafe_Pointer)iVar6;
  pvStack_58 = runtime::runtime_convTstring(param_2);
  local_60 = &string___String_type;
  err.data = pvVar2;
  err.tab = (runtime_itab *)peVar1;
  format.len = 0x19;
  format.str = (uint8 *)"redis zincrby key: %s err";
  args.len = 1;
  args.array = (interface___ *)&local_60;
  args.cap = 1;
  eVar7 = (error)github.com/pkg/errors::github_com_pkg_errors_Wrapf(err,format,args);
  mVar8.~r1 = eVar7;
  mVar8.~r0 = (__redis_Z)ZEXT824(0x2298dc0);
  return mVar8;
}

