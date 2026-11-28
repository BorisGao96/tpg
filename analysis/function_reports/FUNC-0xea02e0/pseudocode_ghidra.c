// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.New  (FUNC-0xea02e0, entry 0xea02e0)


/* WARNING: Removing unreachable block (ram,0x00ea0898) */
/* WARNING: Removing unreachable block (ram,0x00ea0834) */
/* WARNING: Removing unreachable block (ram,0x00ea07cf) */
/* WARNING: Removing unreachable block (ram,0x00ea0777) */
/* WARNING: Removing unreachable block (ram,0x00ea0710) */
/* WARNING: Removing unreachable block (ram,0x00ea06b5) */
/* WARNING: Removing unreachable block (ram,0x00ea064e) */
/* WARNING: Removing unreachable block (ram,0x00ea05ce) */
/* WARNING: Removing unreachable block (ram,0x00ea054e) */
/* WARNING: Removing unreachable block (ram,0x00ea04d1) */
/* WARNING: Removing unreachable block (ram,0x00ea0462) */
/* WARNING: Removing unreachable block (ram,0x00ea03f3) */
/* WARNING: Removing unreachable block (ram,0x00ea0377) */
/* WARNING: Removing unreachable block (ram,0x00ea0337) */
/* WARNING: Removing unreachable block (ram,0x00ea03b6) */
/* WARNING: Removing unreachable block (ram,0x00ea0422) */
/* WARNING: Removing unreachable block (ram,0x00ea04a2) */
/* WARNING: Removing unreachable block (ram,0x00ea050e) */
/* WARNING: Removing unreachable block (ram,0x00ea058e) */
/* WARNING: Removing unreachable block (ram,0x00ea060e) */
/* WARNING: Removing unreachable block (ram,0x00ea0686) */
/* WARNING: Removing unreachable block (ram,0x00ea06e4) */
/* WARNING: Removing unreachable block (ram,0x00ea0752) */
/* WARNING: Removing unreachable block (ram,0x00ea07a3) */
/* WARNING: Removing unreachable block (ram,0x00ea0802) */
/* WARNING: Removing unreachable block (ram,0x00ea0866) */
/* WARNING: Removing unreachable block (ram,0x00ea08ca) */
/* DWARF original prototype: void app/internal/router/middleware.New(go.uber.org/zap.Logger *
   logger, app/internal/pkg/cache.Repo cache, app/internal/router/middleware.Middleware ~r0)
   Golang function info: {@address 021f62c0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middleware.go:124
   Golang stacktrace signature: func app/internal/router/middleware.New(8, struct? {8, 8}) ??? */

app_internal_router_middleware_Middleware
app/internal/router/middleware::app_internal_router_middleware_New
          (go_uber_org_zap_Logger *logger,app_internal_pkg_cache_Repo cache)

{
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *paVar1;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *paVar2;
  app_internal_web_repository_api_repo_so_model_tokenize_repo_repo *paVar3;
  app_internal_web_repository_api_repo_gpu_usage_api_repo_repo *paVar4;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *paVar5;
  app_internal_web_repository_api_repo_so_model_repo_repo *paVar6;
  app_internal_web_repository_api_repo_datasets_repo_repo *paVar7;
  app_internal_web_repository_api_repo_search_result_repo_repo *paVar8;
  app_internal_web_repository_api_repo_llm_model_repo_repo *paVar9;
  app_internal_web_repository_api_repo_location_info_repo_repo *paVar10;
  app_internal_web_repository_api_repo_browser_result_repo_repo *paVar11;
  app_internal_web_repository_api_repo_freq_limit_info_repo_repo *paVar12;
  app_internal_router_middleware_middleware *paVar13;
  unsafe_Pointer pvVar14;
  app_internal_pkg_cache_Repo_itab *paVar15;
  app_internal_router_middleware_Middleware aVar16;
  undefined1 uStack0000000000000000;
  go_uber_org_zap_Logger *logger_spill;
  app_internal_pkg_cache_Repo cache_spill;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo.Repo
                       admManageApi@[???] */
  pvVar14 = cache.data;
  paVar15 = (app_internal_pkg_cache_Repo_itab *)cache.tab;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paVar1 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/adm_manage_api_repo::
                       app_internal_web_repository_api_repo_adm_manage_api_repo_repo___Struct_type.
                       Type);
  (paVar1->cache).tab = paVar15;
  (paVar1->cache).data = pvVar14;
  paVar2 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/adm_manage_api_repo::
                       app_internal_web_repository_api_repo_adm_manage_api_repo_repo___Struct_type.
                       Type);
  (paVar2->cache).tab = paVar15;
  (paVar2->cache).data = pvVar14;
  paVar3 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/so_model_tokenize_repo::
                       app_internal_web_repository_api_repo_so_model_tokenize_repo_repo___Struct_type
                       .Type);
  (paVar3->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar3->admManageApi).data = paVar1;
  paVar4 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/gpu_usage_api_repo::
                       app_internal_web_repository_api_repo_gpu_usage_api_repo_repo___Struct_type.
                       Type);
  (paVar4->cache).tab = paVar15;
  (paVar4->cache).data = pvVar14;
  (paVar4->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar4->admManageApi).data = paVar1;
  paVar5 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/adm_manage_api_repo::
                       app_internal_web_repository_api_repo_adm_manage_api_repo_repo___Struct_type.
                       Type);
  (paVar5->cache).tab = paVar15;
  (paVar5->cache).data = pvVar14;
  paVar6 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/so_model_repo::
                       app_internal_web_repository_api_repo_so_model_repo_repo___Struct_type.Type);
  (paVar6->cache).tab = paVar15;
  (paVar6->cache).data = pvVar14;
  (paVar6->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar6->admManageApi).data = paVar1;
  paVar7 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/datasets_repo::
                       app_internal_web_repository_api_repo_datasets_repo_repo___Struct_type.Type);
  (paVar7->cache).tab = paVar15;
  (paVar7->cache).data = pvVar14;
  paVar8 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/search_result_repo::
                       app_internal_web_repository_api_repo_search_result_repo_repo___Struct_type.
                       Type);
  (paVar8->cache).tab = paVar15;
  (paVar8->cache).data = pvVar14;
  paVar9 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/llm_model_repo::
                       app_internal_web_repository_api_repo_llm_model_repo_repo___Struct_type.Type);
  (paVar9->cache).tab = paVar15;
  (paVar9->cache).data = pvVar14;
  paVar10 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/location_info_repo::
                        app_internal_web_repository_api_repo_location_info_repo_repo___Struct_type.
                        Type);
  (paVar10->cache).tab = paVar15;
  (paVar10->cache).data = pvVar14;
  paVar11 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/browser_result_repo::
                        app_internal_web_repository_api_repo_browser_result_repo_repo___Struct_type.
                        Type);
  (paVar11->cache).tab = paVar15;
  (paVar11->cache).data = pvVar14;
  paVar12 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/freq_limit_info_repo::
                        app_internal_web_repository_api_repo_freq_limit_info_repo_repo___Struct_type
                        .Type);
  (paVar12->cache).tab = paVar15;
  (paVar12->cache).data = pvVar14;
  paVar13 = runtime::runtime_newobject
                      (&app_internal_router_middleware_middleware___Struct_type.Type);
  paVar13->logger = (go_uber_org_zap_Logger *)logger;
  (paVar13->cache).tab = paVar15;
  (paVar13->cache).data = pvVar14;
  (paVar13->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar13->admManageApi).data = paVar2;
  (paVar13->soModelTokenize).tab =
       (app_internal_web_repository_api_repo_so_model_tokenize_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/so_model_tokenize_repo::
        _app_internal_web_repository_api_repo_so_model_tokenize_repo_repo__implements__so_model_tokenize_repo_Repo__itab
  ;
  (paVar13->soModelTokenize).data = paVar3;
  (paVar13->openaiTokenize).tab =
       (app_internal_web_repository_api_repo_openai_tokenize_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/openai_tokenize_repo::
        _app_internal_web_repository_api_repo_openai_tokenize_repo_repo__implements__openai_tokenize_repo_Repo__itab
  ;
  (paVar13->openaiTokenize).data = &runtime_zerobase;
  (paVar13->gpuUsage).tab =
       (app_internal_web_repository_api_repo_gpu_usage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/gpu_usage_api_repo::
        _app_internal_web_repository_api_repo_gpu_usage_api_repo_repo__implements__gpu_usage_api_repo_Repo__itab
  ;
  (paVar13->gpuUsage).data = paVar4;
  (paVar13->promptTemplate).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar13->promptTemplate).data = paVar5;
  (paVar13->soModel).tab =
       (app_internal_web_repository_api_repo_so_model_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/so_model_repo::
        _app_internal_web_repository_api_repo_so_model_repo_repo__implements__so_model_repo_Repo__itab
  ;
  (paVar13->soModel).data = paVar6;
  (paVar13->datasets).tab =
       (app_internal_web_repository_api_repo_datasets_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/datasets_repo::
        _app_internal_web_repository_api_repo_datasets_repo_repo__implements__datasets_repo_Repo__itab
  ;
  (paVar13->datasets).data = paVar7;
  (paVar13->searchApi).tab =
       (app_internal_web_repository_api_repo_search_result_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/search_result_repo::
        _app_internal_web_repository_api_repo_search_result_repo_repo__implements__search_result_repo_Repo__itab
  ;
  (paVar13->searchApi).data = paVar8;
  (paVar13->llmModelApi).tab =
       (app_internal_web_repository_api_repo_llm_model_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/llm_model_repo::
        _app_internal_web_repository_api_repo_llm_model_repo_repo__implements__llm_model_repo_Repo__itab
  ;
  (paVar13->llmModelApi).data = paVar9;
  (paVar13->locationApi).tab =
       (app_internal_web_repository_api_repo_location_info_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/location_info_repo::
        _app_internal_web_repository_api_repo_location_info_repo_repo__implements__location_info_repo_Repo__itab
  ;
  (paVar13->locationApi).data = paVar10;
  (paVar13->browserApi).tab =
       (app_internal_web_repository_api_repo_browser_result_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/browser_result_repo::
        _app_internal_web_repository_api_repo_browser_result_repo_repo__implements__browser_result_repo_Repo__itab
  ;
  (paVar13->browserApi).data = paVar11;
  (paVar13->freqLimitInfoApi).tab =
       (app_internal_web_repository_api_repo_freq_limit_info_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/freq_limit_info_repo::
        _app_internal_web_repository_api_repo_freq_limit_info_repo_repo__implements__freq_limit_info_repo_Repo__itab
  ;
  (paVar13->freqLimitInfoApi).data = paVar12;
  aVar16.data = paVar13;
  aVar16.tab = (runtime_itab *)
               &_app_internal_router_middleware_middleware__implements__middleware_Middleware__itab;
  return aVar16;
}

