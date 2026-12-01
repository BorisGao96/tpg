// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoData.BehaviorAuditEnabled  (FUNC-0xd1ce40, entry 0xd1ce40)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoData.BehaviorAuditEnabled(app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoData
   d, bool ~r0)
   Golang function info: {@address 021c5a38 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity/result.go:28
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoData.BehaviorAuditEnabled()
   ???
   Golang signature [from_rtti_method]: func (KeyInfoData) BehaviorAuditEnabled() bool
   Golang method in type {@address 01090ba0 adm_manage_api_entity.KeyInfoData} */

bool app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
     app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoData_BehaviorAuditEnabled
               (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoData
                self)

{
  char cVar1;
  bool bVar2;
  int iVar3;
  undefined8 *puVar4;
  undefined1 local_68 [72];
  undefined8 *local_20;
  int local_18 [2];
  
  while (local_18 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffcopy_004746ec(local_68,&self);
                    /* Unresolved local var: string item@[???] */
  if (local_20 == (undefined8 *)0x0) {
    bVar2 = true;
  }
  else {
    puVar4 = local_20;
    for (iVar3 = 0; iVar3 < local_18[0]; iVar3 = iVar3 + 1) {
      if ((puVar4[1] == 0xe) &&
         (cVar1 = runtime::runtime_memequal(*puVar4,"behavior_audit",0xe), cVar1 != '\0')) {
        return true;
      }
      puVar4 = puVar4 + 2;
    }
    bVar2 = false;
  }
  return bVar2;
}

