// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.New  (FUNC-0xdf4ca0, entry 0xdf4ca0)


/* WARNING: Removing unreachable block (ram,0x00df53a4) */
/* WARNING: Removing unreachable block (ram,0x00df5340) */
/* WARNING: Removing unreachable block (ram,0x00df52d8) */
/* WARNING: Removing unreachable block (ram,0x00df5258) */
/* WARNING: Removing unreachable block (ram,0x00df5200) */
/* WARNING: Removing unreachable block (ram,0x00df51a5) */
/* WARNING: Removing unreachable block (ram,0x00df514d) */
/* WARNING: Removing unreachable block (ram,0x00df50c3) */
/* WARNING: Removing unreachable block (ram,0x00df503a) */
/* WARNING: Removing unreachable block (ram,0x00df4fb4) */
/* WARNING: Removing unreachable block (ram,0x00df4f45) */
/* WARNING: Removing unreachable block (ram,0x00df4ec6) */
/* WARNING: Removing unreachable block (ram,0x00df4e26) */
/* WARNING: Removing unreachable block (ram,0x00df4db7) */
/* WARNING: Removing unreachable block (ram,0x00df4d48) */
/* WARNING: Removing unreachable block (ram,0x00df4d05) */
/* WARNING: Removing unreachable block (ram,0x00df4d77) */
/* WARNING: Removing unreachable block (ram,0x00df4de6) */
/* WARNING: Removing unreachable block (ram,0x00df4e83) */
/* WARNING: Removing unreachable block (ram,0x00df4f05) */
/* WARNING: Removing unreachable block (ram,0x00df4f74) */
/* WARNING: Removing unreachable block (ram,0x00df4ff7) */
/* WARNING: Removing unreachable block (ram,0x00df5080) */
/* WARNING: Removing unreachable block (ram,0x00df510e) */
/* WARNING: Removing unreachable block (ram,0x00df5179) */
/* WARNING: Removing unreachable block (ram,0x00df51d1) */
/* WARNING: Removing unreachable block (ram,0x00df522c) */
/* WARNING: Removing unreachable block (ram,0x00df528a) */
/* WARNING: Removing unreachable block (ram,0x00df530a) */
/* WARNING: Removing unreachable block (ram,0x00df5372) */
/* WARNING: Removing unreachable block (ram,0x00df53d6) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.New(app/internal/pkg/cache.Repo cache,
   app/pkg/r3labs/sse.Server * es, app/internal/web/service/chat_service.Service ~r0)
   Golang function info: {@address 021e84a8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service.go:56
   Golang stacktrace signature: func app/internal/web/service/chat_service.New(struct? {8, 8}, 8)
   ??? */

app_internal_web_service_chat_service_Service
app/internal/web/service/chat_service::app_internal_web_service_chat_service_New
          (app_internal_pkg_cache_Repo cache,app_pkg_r3labs_sse_Server *es)

{
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *paVar1;
  app_internal_web_repository_api_repo_so_model_repo_repo *paVar2;
  app_internal_web_repository_api_repo_openai_model_repo_repo *paVar3;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *paVar4;
  app_internal_web_repository_api_repo_robot_repo_repo *paVar5;
  app_internal_web_repository_api_repo_search_result_repo_repo *paVar6;
  app_internal_web_repository_api_repo_vector_model_repo_repo *paVar7;
  app_internal_web_repository_api_repo_so_model_tokenize_repo_repo *paVar8;
  app_internal_web_repository_api_repo_gpu_usage_api_repo_repo *paVar9;
  app_internal_web_repository_api_repo_push_to_pingce_repo_repo *paVar10;
  app_internal_web_repository_api_repo_pot_api_repo_repo *paVar11;
  app_internal_web_repository_api_repo_datasets_repo_repo *paVar12;
  app_internal_web_repository_api_repo_llm_model_repo_repo *paVar13;
  app_internal_web_repository_api_repo_freq_limit_info_repo_repo *paVar14;
  app_internal_web_service_chat_service_service *paVar15;
  unsafe_Pointer pvVar16;
  app_internal_web_service_chat_service_Service aVar17;
  app_internal_pkg_cache_Repo cache_spill;
  app_pkg_r3labs_sse_Server *es_spill;
  app_internal_pkg_cache_Repo_itab *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo.Repo
                       admManageApi@[???] */
  pvVar16 = cache.data;
  while (&local_10 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_10 = (app_internal_pkg_cache_Repo_itab *)cache.tab;
  paVar1 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/adm_manage_api_repo::
                       app_internal_web_repository_api_repo_adm_manage_api_repo_repo___Struct_type.
                       Type);
  (paVar1->cache).tab = local_10;
  (paVar1->cache).data = pvVar16;
  paVar2 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/so_model_repo::
                       app_internal_web_repository_api_repo_so_model_repo_repo___Struct_type.Type);
  (paVar2->cache).tab = local_10;
  (paVar2->cache).data = pvVar16;
  (paVar2->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar2->admManageApi).data = paVar1;
  paVar3 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/openai_model_repo::
                       app_internal_web_repository_api_repo_openai_model_repo_repo___Struct_type.
                       Type);
  (paVar3->cache).tab = local_10;
  (paVar3->cache).data = pvVar16;
  (paVar3->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar3->admManageApi).data = paVar1;
  paVar4 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/sensitive_word_repo::
                       app_internal_web_repository_api_repo_sensitive_word_repo_repo___Struct_type.
                       Type);
  (paVar4->cache).tab = local_10;
  (paVar4->cache).data = pvVar16;
  paVar5 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/robot_repo::
                       app_internal_web_repository_api_repo_robot_repo_repo___Struct_type.Type);
  (paVar5->apiAddr).str = (char *)0x0;
  paVar6 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/search_result_repo::
                       app_internal_web_repository_api_repo_search_result_repo_repo___Struct_type.
                       Type);
  (paVar6->cache).tab = local_10;
  (paVar6->cache).data = pvVar16;
  paVar7 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/vector_model_repo::
                       app_internal_web_repository_api_repo_vector_model_repo_repo___Struct_type.
                       Type);
  (paVar7->cache).tab = local_10;
  (paVar7->cache).data = pvVar16;
  paVar8 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/so_model_tokenize_repo::
                       app_internal_web_repository_api_repo_so_model_tokenize_repo_repo___Struct_type
                       .Type);
  (paVar8->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar8->admManageApi).data = paVar1;
  paVar9 = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/gpu_usage_api_repo::
                       app_internal_web_repository_api_repo_gpu_usage_api_repo_repo___Struct_type.
                       Type);
  (paVar9->cache).tab = local_10;
  (paVar9->cache).data = pvVar16;
  (paVar9->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar9->admManageApi).data = paVar1;
  paVar10 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/push_to_pingce_repo::
                        app_internal_web_repository_api_repo_push_to_pingce_repo_repo___Struct_type.
                        Type);
  (paVar10->cache).tab = local_10;
  (paVar10->cache).data = pvVar16;
  paVar11 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/pot_api_repo::
                        app_internal_web_repository_api_repo_pot_api_repo_repo___Struct_type.Type);
  (paVar11->cache).tab = local_10;
  (paVar11->cache).data = pvVar16;
  paVar12 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/datasets_repo::
                        app_internal_web_repository_api_repo_datasets_repo_repo___Struct_type.Type);
  (paVar12->cache).tab = local_10;
  (paVar12->cache).data = pvVar16;
  paVar13 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/llm_model_repo::
                        app_internal_web_repository_api_repo_llm_model_repo_repo___Struct_type.Type)
  ;
  (paVar13->cache).tab = local_10;
  (paVar13->cache).data = pvVar16;
  paVar14 = runtime::runtime_newobject
                      (&app/internal/web/repository/api_repo/freq_limit_info_repo::
                        app_internal_web_repository_api_repo_freq_limit_info_repo_repo___Struct_type
                        .Type);
  (paVar14->cache).tab = local_10;
  (paVar14->cache).data = pvVar16;
  paVar15 = runtime::runtime_newobject
                      (&app_internal_web_service_chat_service_service___Struct_type.Type);
  (paVar15->cache).tab = local_10;
  (paVar15->cache).data = pvVar16;
  paVar15->es = (app_pkg_r3labs_sse_Server *)es;
  (paVar15->soModel).tab =
       (app_internal_web_repository_api_repo_so_model_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/so_model_repo::
        _app_internal_web_repository_api_repo_so_model_repo_repo__implements__so_model_repo_Repo__itab
  ;
  (paVar15->soModel).data = paVar2;
  (paVar15->openaiModel).tab =
       (app_internal_web_repository_api_repo_openai_model_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/openai_model_repo::
        _app_internal_web_repository_api_repo_openai_model_repo_repo__implements__openai_model_repo_Repo__itab
  ;
  (paVar15->openaiModel).data = paVar3;
  (paVar15->sensitiveWord).tab =
       (app_internal_web_repository_api_repo_sensitive_word_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/sensitive_word_repo::
        _app_internal_web_repository_api_repo_sensitive_word_repo_repo__implements__sensitive_word_repo_Repo__itab
  ;
  (paVar15->sensitiveWord).data = paVar4;
  (paVar15->robotRepo).tab =
       (app_internal_web_repository_api_repo_robot_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/robot_repo::
        _app_internal_web_repository_api_repo_robot_repo_repo__implements__robot_repo_Repo__itab;
  (paVar15->robotRepo).data = paVar5;
  (paVar15->searchRepo).tab =
       (app_internal_web_repository_api_repo_search_result_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/search_result_repo::
        _app_internal_web_repository_api_repo_search_result_repo_repo__implements__search_result_repo_Repo__itab
  ;
  (paVar15->searchRepo).data = paVar6;
  (paVar15->vectorRepo).tab =
       (app_internal_web_repository_api_repo_vector_model_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/vector_model_repo::
        _app_internal_web_repository_api_repo_vector_model_repo_repo__implements__vector_model_repo_Repo__itab
  ;
  (paVar15->vectorRepo).data = paVar7;
  (paVar15->admManageApi).tab =
       (app_internal_web_repository_api_repo_adm_manage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/adm_manage_api_repo::
        _app_internal_web_repository_api_repo_adm_manage_api_repo_repo__implements__adm_manage_api_repo_Repo__itab
  ;
  (paVar15->admManageApi).data = paVar1;
  (paVar15->soModelTokenize).tab =
       (app_internal_web_repository_api_repo_so_model_tokenize_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/so_model_tokenize_repo::
        _app_internal_web_repository_api_repo_so_model_tokenize_repo_repo__implements__so_model_tokenize_repo_Repo__itab
  ;
  (paVar15->soModelTokenize).data = paVar8;
  (paVar15->openaiTokenize).tab =
       (app_internal_web_repository_api_repo_openai_tokenize_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/openai_tokenize_repo::
        _app_internal_web_repository_api_repo_openai_tokenize_repo_repo__implements__openai_tokenize_repo_Repo__itab
  ;
  (paVar15->openaiTokenize).data = &runtime_zerobase;
  (paVar15->gpuUsage).tab =
       (app_internal_web_repository_api_repo_gpu_usage_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/gpu_usage_api_repo::
        _app_internal_web_repository_api_repo_gpu_usage_api_repo_repo__implements__gpu_usage_api_repo_Repo__itab
  ;
  (paVar15->gpuUsage).data = paVar9;
  (paVar15->pushToPingCe).tab =
       (app_internal_web_repository_api_repo_push_to_pingce_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/push_to_pingce_repo::
        _app_internal_web_repository_api_repo_push_to_pingce_repo_repo__implements__push_to_pingce_repo_Repo__itab
  ;
  (paVar15->pushToPingCe).data = paVar10;
  (paVar15->potApi).tab =
       (app_internal_web_repository_api_repo_pot_api_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/pot_api_repo::
        _app_internal_web_repository_api_repo_pot_api_repo_repo__implements__pot_api_repo_Repo__itab
  ;
  (paVar15->potApi).data = paVar11;
  (paVar15->datasets).tab =
       (app_internal_web_repository_api_repo_datasets_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/datasets_repo::
        _app_internal_web_repository_api_repo_datasets_repo_repo__implements__datasets_repo_Repo__itab
  ;
  (paVar15->datasets).data = paVar12;
  (paVar15->llmModelApi).tab =
       (app_internal_web_repository_api_repo_llm_model_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/llm_model_repo::
        _app_internal_web_repository_api_repo_llm_model_repo_repo__implements__llm_model_repo_Repo__itab
  ;
  (paVar15->llmModelApi).data = paVar13;
  (paVar15->randomRejectLibrary).tab =
       (app_internal_web_repository_api_repo_freq_limit_info_repo_Repo_itab *)
       &app/internal/web/repository/api_repo/freq_limit_info_repo::
        _app_internal_web_repository_api_repo_freq_limit_info_repo_repo__implements__freq_limit_info_repo_Repo__itab
  ;
  (paVar15->randomRejectLibrary).data = paVar14;
  aVar17.data = paVar15;
  aVar17.tab = (runtime_itab *)
               &
               _app_internal_web_service_chat_service_service__implements__chat_service_Service__itab
  ;
  return aVar17;
}

