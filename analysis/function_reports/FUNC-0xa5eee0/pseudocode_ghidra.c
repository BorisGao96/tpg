// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/cache::app/internal/pkg/cache.(*cacheRepo).Del  (FUNC-0xa5eee0, entry 0xa5eee0)


/* DWARF original prototype: void
   app/internal/pkg/cache.(*cacheRepo).Del(app/internal/pkg/cache.cacheRepo * c, string key,
   []app/internal/pkg/cache.Option options, bool ~r0, bool ~r0)
   Golang function info: {@address 0210f748 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/cache/redis.go:223
   Golang stacktrace signature: func app/internal/pkg/cache.(*cacheRepo).Del(8, struct? {8, 8},
   struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*cacheRepo) Del(string, []cache.Option) bool
   Golang method in type {@address 010a7ce0 *cache.cacheRepo} */

bool app/internal/pkg/cache::app_internal_pkg_cache___cacheRepo__Del
               (app_internal_pkg_cache_cacheRepo *self,string param_2,
               __app_internal_pkg_cache_Option param_3)

{
  app_internal_pkg_cache_option *_context;
  redis_IntCmd *prVar1;
  int iVar2;
  app_internal_pkg_cache_option *paVar3;
  undefined8 uVar4;
  time_Time tVar5;
  context_Context cVar6;
  __string _Var7;
  app_internal_pkg_cache_cacheRepo *self_spill;
  string param_2_spill;
  __app_internal_pkg_cache_Option param_3_spill;
  char *local_58;
  int iStack_50;
  code *local_48;
  app_internal_pkg_cache_option *paStack_40;
  char *local_38;
  int local_30;
  uint64 uStack_28;
  int64 local_20;
  time_Location *ptStack_18;
  code **local_10;
  
                    /* Unresolved local var: app/internal/pkg/cache.option * opt@[???] */
  iVar2 = param_2.len;
  uVar4 = 0;
  while (&local_38 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_10 = (code **)uVar4;
                    /* Unresolved local var: app/internal/pkg/cache.Option * * f@[???] */
  tVar5 = time::time_Now();
  _context = runtime::runtime_newobject(&app_internal_pkg_cache_option___Struct_type.Type);
  local_48 = app_internal_pkg_cache___cacheRepo__Del_func1;
  local_10 = &local_48;
  paStack_40 = _context;
  local_38 = param_2.str;
  local_30 = iVar2;
  uStack_28 = tVar5.wall;
  local_20 = tVar5.ext;
  ptStack_18 = tVar5.loc;
  for (paVar3 = (app_internal_pkg_cache_option *)0x0; (int)paVar3 < param_3.len;
      paVar3 = (app_internal_pkg_cache_option *)((int)&paVar3->Trace + 1)) {
    (*param_3.array[(int)paVar3]->F)((app_internal_pkg_cache_Option *)_context,paVar3);
  }
  if (iVar2 == 0) {
    (**local_10)();
    return true;
  }
  cVar6.data = &runtime_zerobase;
  cVar6.tab = (context_Context_itab *)&context::context_todoCtx__implements__context_Context__itab;
  _Var7.len = 1;
  _Var7.array = (string *)&local_58;
  _Var7.cap = 1;
  local_58 = param_2.str;
  iStack_50 = iVar2;
  prVar1 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_Del
                     (self->wclient->cmdable,cVar6,_Var7);
  iVar2 = prVar1->val;
  (**local_10)();
  return 0 < iVar2;
}

