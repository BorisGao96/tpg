// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).SetNX  (FUNC-0xa5e0a0, entry 0xa5e0a0)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).SetNX(app/internal/pkg/cache.cacheRepo * c, string key,
   string value, time.Duration ttl, bool ~r0, error ~r1)
   Golang function info: {@address 0210f278 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:118
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).SetNX(8, struct? {8, 8},
   struct? {8, 8}, 8) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) SetNX(string, string, time.Duration)
   (bool, error)
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

multireturn_bool_error_
app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__SetNX
          (app_internal_pkg_cache_cacheRepo *self,string param_2,string param_3,
          time_Duration param_4)

{
  bool bVar1;
  error_itab *peVar2;
  void *self_00;
  unsafe_Pointer pvVar3;
  redis_BoolCmd *prVar4;
  internal_abi_Type *piVar5;
  undefined8 uVar6;
  string val;
  io_Writer w;
  context_Context cVar7;
  interface___ iVar8;
  multireturn_bool_error_ mVar9;
  __any a;
  undefined1 uStack0000000000000000;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  string param_3_spill;
  time_Duration param_4_spill;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  piVar5 = (internal_abi_Type *)0x0;
  uVar6 = 0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pvVar3 = runtime::runtime_convTstring(param_3);
  cVar7.data = &runtime_zerobase;
  cVar7.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  iVar8.data = pvVar3;
  iVar8.tab = (interface____itab *)&string___String_type;
  prVar4 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_SetNX
                     (self->wclient->cmdable,cVar7,param_2,iVar8,param_4);
  peVar2 = (prVar4->baseCmd).err.tab;
  bVar1 = prVar4->val;
  self_00 = (prVar4->baseCmd).err.data;
  if (peVar2 != (error_itab *)0x0) {
    val = (*peVar2->Error)(self_00);
    local_18 = piVar5;
    pvStack_10 = (unsafe_Pointer)uVar6;
    pvStack_10 = runtime::runtime_convTstring(val);
    local_18 = &string___String_type;
    w.data = os_Stdout;
    w.tab = (io_Writer_itab *)&os::_os_File__implements__io_Writer__itab;
    a.len = 1;
    a.array = (any *)&local_18;
    a.cap = 1;
    fmt::fmt_Fprintln(w,a);
  }
  mVar9.~r1.tab = peVar2;
  mVar9.~r0 = bVar1;
  mVar9.~r1.data = self_00;
  return mVar9;
}

