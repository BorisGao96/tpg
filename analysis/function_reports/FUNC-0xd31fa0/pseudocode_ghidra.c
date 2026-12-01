// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service/entity::app/internal/web/service/chat_service/entity.BuildSecurityTrace  (FUNC-0xd31fa0, entry 0xd31fa0)


/* WARNING: Removing unreachable block (ram,0x00d3216d) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service/entity.BuildSecurityTrace(app/internal/web/service/chat_service/entity.ContentSecurityTraceStruct
   * content, app/internal/web/service/chat_service/entity.BehaviorSecurityTraceStruct * behavior,
   app/internal/web/service/chat_service/entity.SecurityTraceStruct * ~r0)
   Golang function info: {@address 021c81a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/entity/param.go:182
   Golang stacktrace signature: func
   app/internal/web/service/chat_service/entity.BuildSecurityTrace(8, 8) ??? */

app_internal_web_service_chat_service_entity_SecurityTraceStruct *
app/internal/web/service/chat_service/entity::
app_internal_web_service_chat_service_entity_BuildSecurityTrace
          (app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *content,
          app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *behavior)

{
  app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *paVar1;
  int iVar2;
  app_internal_web_service_chat_service_entity_SecurityTraceStruct *paVar3;
  int iVar4;
  int iVar5;
  string sVar6;
  __string actions;
  undefined1 uStack0000000000000000;
  app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *content_spill;
  app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *behavior_spill;
  int local_58 [3];
  uint8 *local_40;
  uint8 *local_38;
  int iStack_30;
  uint8 *local_28;
  int iStack_20;
  uint8 *local_18;
  int iStack_10;
  
                    /* Unresolved local var: string finalAction@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (content == (app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *)0x0) {
    iStack_30 = 0;
    local_38 = (uint8 *)0x0;
  }
  else {
    local_38 = (content->SensitiveSuggest).str;
    iStack_30 = (content->SensitiveSuggest).len;
  }
  if (behavior == (app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *)0x0) {
    iStack_20 = 0;
    local_28 = (uint8 *)0x0;
  }
  else {
    paVar1 = behavior->PreTool;
    if (paVar1 == (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)
                  0x0) {
      iStack_20 = 0;
      local_28 = (uint8 *)0x0;
    }
    else {
      local_28 = (paVar1->Action).str;
      iStack_20 = (paVar1->Action).len;
    }
  }
  if (behavior == (app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *)0x0) {
    iStack_10 = 0;
    local_18 = (uint8 *)0x0;
  }
  else {
    paVar1 = behavior->PostTool;
    if (paVar1 == (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)
                  0x0) {
      iStack_10 = 0;
      local_18 = (uint8 *)0x0;
    }
    else {
      local_18 = (paVar1->Action).str;
      iStack_10 = (paVar1->Action).len;
    }
  }
  actions.len = 3;
  actions.array = (string *)&local_38;
  actions.cap = 3;
  sVar6 = app_internal_web_service_chat_service_entity_selectSecurityAction(actions);
  local_40 = sVar6.str;
  if (sVar6.len == 0) {
    return (app_internal_web_service_chat_service_entity_SecurityTraceStruct *)0x0;
  }
  if (content == (app_internal_web_service_chat_service_entity_ContentSecurityTraceStruct *)0x0) {
    local_58[0] = 0;
  }
  else {
    local_58[0] = content->RiskLevel;
  }
  if (behavior == (app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *)0x0) {
    local_58[1] = 0;
  }
  else if (behavior->PreTool ==
           (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)0x0) {
    local_58[1] = 0;
  }
  else {
    local_58[1] = behavior->PreTool->RiskLevel;
  }
  if (behavior == (app_internal_web_service_chat_service_entity_BehaviorSecurityTraceStruct *)0x0) {
    local_58[2] = 0;
  }
  else if (behavior->PostTool ==
           (app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *)0x0) {
    local_58[2] = 0;
  }
  else {
    local_58[2] = behavior->PostTool->RiskLevel;
  }
  iVar5 = 0;
                    /* Unresolved local var: int minLevel@[???]
                       Unresolved local var: int level@[???] */
  for (iVar4 = 0; iVar4 < 3; iVar4 = iVar4 + 1) {
    iVar2 = local_58[iVar4];
    if (iVar2 == 0) {
      iVar2 = iVar5;
    }
    else if ((iVar5 != 0) && (iVar5 <= iVar2)) {
      iVar2 = iVar5;
    }
    iVar5 = iVar2;
  }
  paVar3 = (app_internal_web_service_chat_service_entity_SecurityTraceStruct *)
           runtime::runtime_newobject
                     (&app_internal_web_service_chat_service_entity_SecurityTraceStruct___Struct_type
                       .Type);
  (paVar3->FinalAction).len = sVar6.len;
  (paVar3->FinalAction).str = local_40;
  paVar3->FinalRiskLevel = iVar5;
  return paVar3;
}

