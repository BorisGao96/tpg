// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).reportToolCallMessages  (FUNC-0xdf5d00, entry 0xdf5d00)


/* WARNING: Removing unreachable block (ram,0x00df6060) */
/* WARNING: Removing unreachable block (ram,0x00df5fed) */
/* WARNING: Removing unreachable block (ram,0x00df5e22) */
/* WARNING: Removing unreachable block (ram,0x00df6022) */
/* WARNING: Removing unreachable block (ram,0x00df60a7) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).reportToolCallMessages(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message messages)
   Golang function info: {@address 021e85a8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:236
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).reportToolCallMessages(8, struct? {8, 8},
   struct? {8, 8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   reportToolCallMessages(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__reportToolCallMessages
               (app_internal_web_service_chat_service_service *self)

{
  bool bVar1;
  int extraout_RAX;
  struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2___openai_model_entity_Message__X3___string__X4__entity_BehaviorSecurityItemTraceStruct__
  *fn;
  void *in_RCX;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  int in_RSI;
  int in_RDI;
  uint in_R8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000010;
  void *pvStack0000000000000018;
  int iStack0000000000000020;
  undefined1 auStackY_6c8 [128];
  string in_stack_fffffffffffff9b8;
  interface___ in_stack_fffffffffffff9c8;
  undefined1 local_5c8 [384];
  int local_448;
  int local_440;
  int local_438;
  int local_430;
  app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *local_428;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_420;
  string *local_418;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_410;
  undefined1 local_408 [368];
  string *local_298;
  int local_290;
  int local_288;
  undefined1 local_208 [512];
  
  pvStack0000000000000018 = in_RCX;
  pvStack0000000000000010 = in_RBX;
  iStack0000000000000020 = in_RDI;
                    /* Unresolved local var: int lastToolIdx@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.BehaviorSecurityItemTraceStruct
                       * postTool@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       payload@[???]
                       Unresolved local var: []string abilityList@[???] */
  while (local_5c8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  do {
                    /* Unresolved local var: int i@[???] */
    in_RSI = in_RSI + -1;
    if (in_RSI < 0) {
      in_RSI = -1;
      break;
    }
  } while ((*(int *)(iStack0000000000000020 + 8 + in_RSI * 0x70) != 4) ||
          (**(sdword **)(iStack0000000000000020 + in_RSI * 0x70) != 0x6c6f6f74));
  if (in_RSI < 1) {
    return;
  }
  if (in_R8 < in_RSI + 1U) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceAcap();
  }
  if (in_RSI + 1U < in_RSI - 1U) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB(in_RSI - 1U);
  }
  local_440 = in_RSI;
  local_410 = pvStack0000000000000010;
  local_428 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service/entity::
                          app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct___Struct_type
                          .Type);
  (local_428->Payload).len = 2;
  local_448 = (in_R8 - local_440) + 1;
  (local_428->Payload).cap = local_448;
  local_420 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
              (iStack0000000000000020 + (local_440 * 0x70 - 0x70U & -local_448 >> 0x3f));
  (local_428->Payload).array = local_420;
  ctx.data = pvStack0000000000000018;
  ctx.tab = (runtime_itab *)local_410;
  bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar1) {
    (*local_410->Set)(pvStack0000000000000018,in_stack_fffffffffffff9b8,in_stack_fffffffffffff9c8);
  }
  local_418 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.array;
  local_438 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.len;
  local_430 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.cap;
  c.data = pvStack0000000000000018;
  c.tab = (runtime_itab *)local_410;
  bVar1 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool(c);
  if (bVar1) {
                    /* Unresolved local var: error cfgErr@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    runtime::runtime_duffzero_004742f8(local_208);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_208,auStackY_6c8 + 0x80);
    runtime::runtime_duffcopy_00474580(local_408,local_208);
    if (extraout_RAX == 0) {
      if (local_290 == 0) {
        local_438 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.len;
        local_430 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.cap;
        local_418 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.array;
      }
      else {
        local_438 = local_290;
        local_430 = local_288;
        local_418 = local_298;
      }
    }
  }
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2___openai_model_entity_Message__X3___string__X4__entity_BehaviorSecurityItemTraceStruct_____Struct_type
                   .Type);
  fn->F = (uintptr)app_internal_web_service_chat_service___service__reportToolCallMessages_func1;
  fn->X0 = self;
  (fn->X1).tab = local_410;
  (fn->X1).data = pvStack0000000000000018;
  (fn->X2).len = 2;
  (fn->X2).cap = local_448;
  (fn->X2).array = local_420;
  (fn->X3).len = local_438;
  (fn->X3).cap = local_430;
  (fn->X3).array = (string *)local_418;
  fn->X4 = local_428;
  runtime::runtime_newproc((runtime_funcval *)fn);
  return;
}

