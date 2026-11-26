// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*SlidingWindowLimiter).Limit  (FUNC-0xe582e0, entry 0xe582e0)


/* WARNING: Removing unreachable block (ram,0x00e58482) */
/* WARNING: Removing unreachable block (ram,0x00e583f7) */
/* WARNING: Removing unreachable block (ram,0x00e58442) */
/* WARNING: Removing unreachable block (ram,0x00e584c0) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*SlidingWindowLimiter).Limit(app/internal/router/middleware.SlidingWindowLimiter
   * l, context.Context ctx, string key, bool ~r0, error ~r1)
   Golang function info: {@address 021f21a8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit_v2.go:60
   Golang stacktrace signature: func app/internal/router/middleware.(*SlidingWindowLimiter).Limit(8,
   struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func
   (*SlidingWindowLimiter) Limit(???) ???
   Golang method in type *SlidingWindowLimiter */

multireturn_bool_error_
app/internal/router/middleware::app_internal_router_middleware___SlidingWindowLimiter__Limit
          (void *self)

{
  int iVar1;
  string (*pasVar2) [1];
  interface___ (*paiVar3) [3];
  unsafe_Pointer pvVar4;
  redis_Cmd *self_00;
  undefined8 extraout_RAX;
  int iVar5;
  int in_RSI;
  char *in_RDI;
  time_Time tVar6;
  multireturn_bool_error_ mVar7;
  multireturn_bool_error_ mVar8;
  void *self_spill;
  char *pcStack0000000000000020;
  int iStack0000000000000028;
  int local_18;
  time_Location *local_10;
  
  iStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
  while (&local_18 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar1 = *(int *)((int)self + 0x10);
  tVar6 = time::time_Now();
  local_10 = tVar6.loc;
  local_18 = tVar6.ext;
  if ((int)tVar6.wall < 0) {
    iVar5 = ((tVar6.wall & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  else {
    iVar5 = local_18;
  }
  pasVar2 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*pasVar2)[0].len = iStack0000000000000028;
  (*pasVar2)[0].str = pcStack0000000000000020;
  paiVar3 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  pvVar4 = runtime::runtime_convT64(iVar1 / 1000000);
  (*paiVar3)[0].tab = (interface____itab *)&int64___Int64_type;
  (*paiVar3)[0].data = pvVar4;
  pvVar4 = runtime::runtime_convT64(*(uint64 *)((int)self + 0x18));
  (*paiVar3)[1].tab = (interface____itab *)&int64___Int64_type;
  (*paiVar3)[1].data = pvVar4;
  pvVar4 = runtime::runtime_convT64
                     ((iVar5 * 1000 + (uint)(int)(sdword)((dword)tVar6.wall & 0x3fffffff) / 1000000)
                      - 0x3883122cd800);
  (*paiVar3)[2].tab = (interface____itab *)&int64___Int64_type;
  (*paiVar3)[2].data = pvVar4;
  self_00 = (redis_Cmd *)
            github.com/go-redis/redis/v8::github_com_go_redis_redis_v8___Script__Run
                      (*(redis_Script **)((int)self + 8));
  mVar8 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8___Cmd__Bool(self_00);
  mVar7.~r1._7_8_ = mVar8.~r1.tab;
  mVar7.~r1.tab._0_7_ = (undefined7)((uint)extraout_RAX >> 8);
  mVar7.~r0 = mVar8.~r0;
  mVar7.~r1.data._7_1_ = mVar8.~r1.data._0_1_;
  return mVar7;
}

