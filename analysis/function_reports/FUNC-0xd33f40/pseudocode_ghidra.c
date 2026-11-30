// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).getDomain  (FUNC-0xd33f40, entry 0xd33f40)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).getDomain(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string scene, string modelType,
   string ~r0)
   Golang function info: {@address 021c84f8 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:107
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).getDomain(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*repo) getDomain(???) ???
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

string app/internal/web/repository/api_repo/openai_model_repo::
       app_internal_web_repository_api_repo_openai_model_repo___repo__getDomain
                 (app_internal_web_repository_api_repo_openai_model_repo_repo *self)

{
  runtime_hmap *h;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  bool bVar1;
  unsafe_Pointer pvVar2;
  string *psVar3;
  void *in_RCX;
  runtime_itab *in_RBX;
  char *in_R8;
  int in_R9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  string sVar4;
  multireturn_map_string_map_string_string_error_int_ mVar5;
  string sVar6;
  multireturn_unsafe_Pointer_bool_ mVar7;
  undefined1 uStack0000000000000000;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *pcStack0000000000000030;
  int iStack0000000000000038;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_ffffffffffffffd0;
  
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  pcStack0000000000000030 = in_R8;
  iStack0000000000000038 = in_R9;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  c_01.data = pvStack0000000000000018;
  c_01.tab = prStack0000000000000010;
  bVar1 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool(c_01);
  if (bVar1) {
                    /* Unresolved local var: map[string]map[string]string dependency@[???]
                       Unresolved local var: error err@[???] */
    mVar5 = (*((self->admManageApi).tab)->GetModelRoute)
                      ((self->admManageApi).data,in_stack_ffffffffffffffd0);
    if (mVar5.~r1.tab == (error_itab *)0x0) {
      sVar6.len = iStack0000000000000038;
      sVar6.str = pcStack0000000000000030;
                    /* Unresolved local var: map[string]string val@[???]
                       Unresolved local var: bool ok@[???] */
      mVar7 = runtime::runtime_mapaccess2_faststr
                        (&map_string_map_string_string___Map_type,mVar5.~r0,sVar6);
      if (mVar7.~r1 != false) {
        h = *(runtime_hmap **)mVar7.~r0;
        c.data = pvStack0000000000000018;
        c.tab = prStack0000000000000010;
        sVar4 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c);
        pvVar2 = runtime::runtime_mapaccess1_faststr(&map_string_string___Map_type,h,(string)sVar4);
        if (*(int *)((int)pvVar2 + 8) == 0) {
          sVar6 = (string)(*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                                    (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
          psVar3 = runtime::runtime_mapaccess1_faststr(&map_string_string___Map_type,h,sVar6);
          return *psVar3;
        }
        c_00.data = pvStack0000000000000018;
        c_00.tab = prStack0000000000000010;
        sVar4 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
        psVar3 = runtime::runtime_mapaccess1_faststr(&map_string_string___Map_type,h,(string)sVar4);
        return *psVar3;
      }
    }
  }
  return (string)ZEXT816(0);
}

