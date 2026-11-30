// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).IncrBy  (FUNC-0xa5f620, entry 0xa5f620)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).IncrBy(app/internal/pkg/cache.cacheRepo * c, string key,
   int64 val, []app/internal/pkg/cache.Option options, int64 ~r0, int64 ~r0)
   Golang function info: {@address 0210f888 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:268
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).IncrBy(8, struct? {8, 8},
   8, struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) IncrBy(string, int64, []cache.Option)
   int64
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

int64 app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__IncrBy
                (app_internal_pkg_cache_cacheRepo *self,string param_2,int64 param_3,
                __app_internal_pkg_cache_Option param_4)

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
  int64 param_3_spill;
  __app_internal_pkg_cache_Option param_4_spill;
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
  while (&local_38 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_10 = (code **)uVar4;
                    /* Unresolved local var: app/internal/pkg/cache.Option * * f@[???] */
  tVar5 = time::time_Now();
  _context = runtime::runtime_newobject(&app_internal_pkg_cache_option___Struct_type.Type);
  local_48 = app_internal_pkg_cache___cacheRepo__IncrBy_func1;
  local_10 = &local_48;
  paStack_40 = _context;
  local_38 = param_2.str;
  local_30 = param_2.len;
  uStack_28 = tVar5.wall;
  local_20 = tVar5.ext;
  ptStack_18 = tVar5.loc;
  for (iVar3 = 0; iVar3 < param_4.len; iVar3 = iVar3 + 1) {
    (*(code *)(&((app_internal_pkg_cache_option *)param_4.array)->Trace)[iVar3]->mux)
              ((app_internal_pkg_cache_Option *)_context,
               (app_internal_pkg_cache_option *)param_4.array);
  }
  cVar6.data = &runtime_zerobase;
  cVar6.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  prVar2 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_IncrBy
                     (self->wclient->cmdable,cVar6,param_2,param_3);
  iVar1 = prVar2->val;
  (**local_10)();
  return iVar1;
}

