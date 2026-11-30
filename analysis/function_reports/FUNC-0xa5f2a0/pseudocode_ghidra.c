// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Incr  (FUNC-0xa5f2a0, entry 0xa5f2a0)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).Incr(app/internal/pkg/cache.cacheRepo * c, string key,
   []app/internal/pkg/cache.Option options, int64 ~r0, int64 ~r0)
   Golang function info: {@address 0210f7e8 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:248
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Incr(8, struct? {8, 8},
   struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) Incr(string, []cache.Option) int64
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

int64 app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Incr
                (app_internal_pkg_cache_cacheRepo *self,string param_2,
                __app_internal_pkg_cache_Option param_3)

{
  int64 iVar1;
  app_internal_pkg_cache_option *_context;
  redis_IntCmd *prVar2;
  int iVar3;
  undefined8 uVar4;
  time_Time tVar5;
  context_Context cVar6;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  __app_internal_pkg_cache_Option param_3_spill;
  code *local_48;
  app_internal_pkg_cache_option *paStack_40;
  char *local_38;
  int local_30;
  uint64 uStack_28;
  int64 local_20;
  time_Location *ptStack_18;
  code **local_10;
  
                    /* Unresolved local var: app/internal/pkg/cache.option * opt@[???]
                       Unresolved local var: int64 value@[???] */
  uVar4 = 0;
  while (&uStack_28 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_10 = (code **)uVar4;
                    /* Unresolved local var: app/internal/pkg/cache.Option * * f@[???] */
  tVar5 = time::time_Now();
  _context = runtime::runtime_newobject(&app_internal_pkg_cache_option___Struct_type.Type);
  local_48 = app_internal_pkg_cache___cacheRepo__Incr_func1;
  local_10 = &local_48;
  paStack_40 = _context;
  local_38 = param_2.str;
  local_30 = param_2.len;
  uStack_28 = tVar5.wall;
  local_20 = tVar5.ext;
  ptStack_18 = tVar5.loc;
  for (iVar3 = 0; iVar3 < param_3.len; iVar3 = iVar3 + 1) {
    (*(code *)(&((app_internal_pkg_cache_option *)param_3.array)->Trace)[iVar3]->mux)
              ((app_internal_pkg_cache_Option *)_context,
               (app_internal_pkg_cache_option *)param_3.array);
  }
  cVar6.data = &runtime_zerobase;
  cVar6.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar2 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_Incr
                     (self->wclient->cmdable,cVar6,param_2);
  iVar1 = prVar2->val;
  (**local_10)();
  return iVar1;
}

