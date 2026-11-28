// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1  (FUNC-0xdf6140, entry 0xdf6140)


/* WARNING: Removing unreachable block (ram,0x00df6220) */
/* WARNING: Removing unreachable block (ram,0x00df61f7) */
/* WARNING: Removing unreachable block (ram,0x00df6251) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1(void)
   Golang function info: {@address 021e8600 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:258
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).reportToolCallMessages.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__reportToolCallMessages_func1
               (struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2___openai_model_entity_Message__X3___string__X4__entity_BehaviorSecurityItemTraceStruct__
                *_context)

{
  app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *paVar1;
  char *pcVar2;
  int iVar3;
  string *psVar4;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var5;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar6;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
  *self;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
  mVar7;
  undefined1 uStack0000000000000000;
  undefined1 in_stack_ffffffffffffffa0 [16];
  string in_stack_ffffffffffffffb0;
  __string in_stack_ffffffffffffffc0;
  
                    /* Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.BehaviorSecurityItemTraceStruct
                       * postTool@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.AgentBehaviorResponse
                       * behaviorResp@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       payload@[???]
                       Unresolved local var: []string abilityList@[???]
                       Unresolved local var: error behaviorErr@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  vVar6.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)(_context->X3).array;
  vVar6.data = (unsafe_Pointer)(_context->X3).len;
  paVar1 = _context->X4;
  _Var5.len = in_stack_ffffffffffffffa0._0_8_;
  _Var5.cap = in_stack_ffffffffffffffa0._8_8_;
  _Var5.array = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)(_context->X3).cap;
  mVar7 = (*((_context->X0->admManageApi).tab)->ReportAgentBehavior)
                    ((_context->X0->admManageApi).data,vVar6,_Var5,in_stack_ffffffffffffffb0,
                     in_stack_ffffffffffffffc0);
  self = mVar7.~r0;
  if ((mVar7.~r1.tab == (error_itab *)0x0) &&
     (self != (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
               *)0x0)) {
    pcVar2 = (self->Data).Action.str;
    (paVar1->Action).len = (self->Data).Action.len;
    (paVar1->Action).str = pcVar2;
    pcVar2 = (self->Data).Reason.str;
    (paVar1->HitInfo).len = (self->Data).Reason.len;
    (paVar1->HitInfo).str = pcVar2;
    iVar3 = (self->Data).RiskType.cap;
    psVar4 = (self->Data).RiskType.array;
    (paVar1->RiskType).len = (self->Data).RiskType.len;
    (paVar1->RiskType).cap = iVar3;
    (paVar1->RiskType).array = psVar4;
    self = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
            *)(self->Data).RiskLevelCode;
    paVar1->RiskLevel = (int)self;
  }
  app_internal_web_service_chat_service___service__reportToolCallMessages_func1_1(self);
  return;
}

