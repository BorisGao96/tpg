// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.contentAuditEnabledForContext  (FUNC-0xdf5440, entry 0xdf5440)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.contentAuditEnabledForContext(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, bool contentFilter, bool ~r0)
   Golang function info: {@address 021e8500 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:154
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.contentAuditEnabledForContext(struct? {8, 8}, 1) ??? */

bool app/internal/web/service/chat_service::
     app_internal_web_service_chat_service_contentAuditEnabledForContext
               (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,bool contentFilter)

{
  char cVar1;
  bool bVar2;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse
  *paVar3;
  int iVar4;
  undefined8 *puVar5;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  bool contentFilter_spill;
  undefined1 local_c8 [72];
  undefined8 *local_80;
  int local_78 [2];
  undefined1 local_68 [96];
  
  while (local_78 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paVar3 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_ContextKeyInfo(c);
  if (contentFilter) {
    if (paVar3 == (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse
                   *)0x0) {
      bVar2 = true;
    }
    else {
      runtime::runtime_duffcopy_004746ec(local_68,&paVar3->Data);
      runtime::runtime_duffcopy_004746ec(local_c8,local_68);
                    /* Unresolved local var: string item@[???] */
      if (local_80 == (undefined8 *)0x0) {
        bVar2 = true;
      }
      else {
        puVar5 = local_80;
        for (iVar4 = 0; iVar4 < local_78[0]; iVar4 = iVar4 + 1) {
          if ((puVar5[1] == 0xd) &&
             (cVar1 = runtime::runtime_memequal(*puVar5,"content_audit",0xd), cVar1 != '\0')) {
            return true;
          }
          puVar5 = puVar5 + 2;
        }
        bVar2 = false;
      }
    }
  }
  else {
    bVar2 = false;
  }
  return bVar2;
}

