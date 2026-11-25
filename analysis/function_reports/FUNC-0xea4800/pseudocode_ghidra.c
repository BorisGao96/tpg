// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).CompletionsEval.func1  (FUNC-0xea4800, entry 0xea4800)


/* WARNING: Removing unreachable block (ram,0x00ea48fa) */
/* WARNING: Removing unreachable block (ram,0x00ea4942) */
/* DWARF original prototype: void
   app/internal/web/controller/chat_handler.(*handler).CompletionsEval.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f6ce8 "Flags: []"}
   Golang source: /go/src/app/internal/web/controller/chat_handler/func_completions.go:157
   Golang stacktrace signature: func
   app/internal/web/controller/chat_handler.(*handler).CompletionsEval.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *handler */

void app/internal/web/controller/chat_handler::
     app_internal_web_controller_chat_handler___handler__CompletionsEval_func1
               (struct___F_uintptr__X0__chat_handler_handler__ *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  app_internal_web_service_chat_service_CompletionsEvalParam aVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  bool bVar8;
  runtime_itab *in_RAX;
  unsafe_Pointer pvVar9;
  undefined8 *puVar10;
  void *in_RBX;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined1 auVar13 [16];
  string val;
  string val_00;
  string sVar14;
  __byte val_01;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  __interface___ args;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  undefined1 in_stack_fffffffffffffe70 [16];
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *local_150;
  uint8 *local_148;
  app_internal_web_controller_chat_handler_handler *local_140;
  interface___ (*local_138) [2];
  char *local_130;
  char *local_128;
  app_internal_web_service_chat_service_CompletionsEvalParam *local_120;
  undefined8 local_118;
  string sStack_110;
  char *pcStack_100;
  undefined8 local_f8;
  char *pcStack_f0;
  undefined8 local_e8;
  undefined8 uStack_e0;
  undefined8 local_d8;
  char *pcStack_d0;
  int local_c8;
  char *pcStack_c0;
  int local_b8;
  uint8 *puStack_b0;
  int local_a8;
  undefined8 uStack_a0;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 local_80;
  undefined8 uStack_78;
  undefined *local_70;
  undefined8 uStack_68;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined8 local_50;
  undefined8 uStack_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  undefined *local_28;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined8 uStack_10;
  
  uVar11 = 0;
  uVar12 = 0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/controller/chat_handler.handler *
                       h@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvalParam * &reply@[???]
                       Unresolved local var: int codeNum@[???]
                       Unresolved local var: string apiKeyPart@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: error err@[???] */
  while (&local_150 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
                    /* Unresolved local var: error err@[???] */
  local_140 = _context->X0;
  local_120 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsEvalParam___Struct_type.
                          Type);
  auVar13 = (*(code *)prStack0000000000000008[0xd]._type)
                      (pvStack0000000000000010,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsEvalParam___Pointer_type,
                       local_120);
  if (auVar13._0_8_ != 0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvalResponse
                       errRes@[???] */
    auVar13 = (**(code **)(auVar13._0_8_ + 0x18))(auVar13._8_8_);
    val.len = auVar13._8_8_;
    local_128 = auVar13._0_8_;
    auVar13 = (**(code **)&prStack0000000000000008[7].hash)(pvStack0000000000000010);
    val_00.len = auVar13._8_8_;
    local_130 = auVar13._0_8_;
    local_138 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.str = local_128;
    pvVar9 = runtime::runtime_convTstring(val);
    (*local_138)[0].tab = (interface____itab *)&string___String_type;
    (*local_138)[0].data = pvVar9;
    val_00.str = local_130;
    pvVar9 = runtime::runtime_convTstring(val_00);
    (*local_138)[1].tab = (interface____itab *)&string___String_type;
    (*local_138)[1].data = pvVar9;
    c.data = pvStack0000000000000010;
    c.tab = prStack0000000000000008;
    args.len = 2;
    args.array = (interface___ *)local_138;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    puVar10 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x3e9);
    local_18 = *puVar10;
    uStack_10 = puVar10[1];
    local_28 = &DAT_010f2500;
    uStack_20 = 6;
    local_50 = uVar11;
    uStack_48 = uVar11;
    uStack_40 = uVar12;
    local_38 = uVar11;
    uStack_30 = uVar12;
    pvVar9 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                         .Type,&local_50);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
               ,pvVar9);
    return;
  }
  c_00.data = pvStack0000000000000010;
  c_00.tab = prStack0000000000000008;
  sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_a8 = sVar14.len;
  puStack_b0 = sVar14.str;
  if (5 < local_a8) {
    local_a8 = 6;
  }
  local_d8 = 0x3ff0000000000000;
  pcStack_c0 = "CompletionsEval";
  local_b8 = 0xf;
  uStack_a0 = 200;
  pcStack_d0 = (local_120->Model).str;
  local_c8 = (local_120->Model).len;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  uVar2 = (local_120->Dialogue).array;
  uVar3 = (local_120->Dialogue).len;
  uVar4 = (local_120->Dialogue).cap;
  aVar1.Dialogue.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)uVar4;
  aVar1.Model.len = uVar3;
  aVar1.Model.str = (char *)uVar2;
  uVar5 = local_120->Stream;
  uVar6 = local_120->MaxTokens;
  uVar7 = local_120->ContentFilter;
  aVar1.Stream = (bool *)uVar7;
  aVar1.Dialogue.cap = uVar6;
  aVar1.Dialogue.len = uVar5;
  aVar1.MaxTokens = (int *)in_stack_fffffffffffffe70._0_8_;
  aVar1.ContentFilter = (bool *)in_stack_fffffffffffffe70._8_8_;
  mVar15 = (*((local_140->chatService).tab)->CompletionsEval)
                     ((local_140->chatService).data,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)local_120->Model,aVar1);
  val_01.cap = mVar15.~r0.cap;
  val_01.len = mVar15.~r0.len;
  local_148 = mVar15.~r0.array;
  if (mVar15.~r1.tab != (error_itab *)0x0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvalResponse
                       errRes@[???] */
    local_150 = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper;
    sStack_110 = strconv::strconv_FormatInt(mVar15.~r2,10);
    local_118 = 0x3ff0000000000000;
    pcStack_100 = "CompletionsEval";
    local_f8 = 0xf;
    pcStack_f0 = "";
    local_e8 = 0;
    uStack_e0 = 200;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)local_150);
    puVar10 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         mVar15.~r2);
    local_60 = *puVar10;
    uStack_58 = puVar10[1];
    local_70 = &DAT_010f2500;
    uStack_68 = 6;
    local_98 = uVar11;
    uStack_90 = uVar11;
    uStack_88 = uVar12;
    local_80 = uVar11;
    uStack_78 = uVar12;
    pvVar9 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                         .Type,&local_98);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
               ,pvVar9);
    return;
  }
  ctx.data = pvStack0000000000000010;
  ctx.tab = prStack0000000000000008;
  bVar8 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar8) {
    val_01.array = local_148;
    pvVar9 = runtime::runtime_convTslice(val_01);
    (**(code **)&prStack0000000000000008[6].hash)
              (pvStack0000000000000010,200,&encoding/json::encoding_json_RawMessage___Slice_type,
               pvVar9);
  }
  return;
}

