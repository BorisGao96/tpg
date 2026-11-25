// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate.func1  (FUNC-0xea4200, entry 0xea4200)


/* WARNING: Removing unreachable block (ram,0x00ea4302) */
/* WARNING: Removing unreachable block (ram,0x00ea4347) */
/* DWARF original prototype: void
   app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f6c38 "Flags: []"}
   Golang source: /go/src/app/internal/web/controller/chat_handler/func_completions.go:111
   Golang stacktrace signature: func
   app/internal/web/controller/chat_handler.(*handler).CompletionsEvaluate.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *handler */

void app/internal/web/controller/chat_handler::
     app_internal_web_controller_chat_handler___handler__CompletionsEvaluate_func1
               (struct___F_uintptr__X0__chat_handler_handler__ *_context)

{
  app_internal_web_controller_chat_handler_handler *paVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  void *self;
  CompletionsEvaluate *pCVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *self_00;
  bool bVar5;
  runtime_itab *in_RAX;
  app_internal_web_service_chat_service_CompletionsEvaluateParam *src;
  interface___ (*paiVar6) [2];
  unsafe_Pointer pvVar7;
  undefined8 *puVar8;
  void *in_RBX;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined1 auVar11 [16];
  string val;
  string val_00;
  string sVar12;
  multireturn_encoding_json_RawMessage_error_int_ mVar13;
  __interface___ args;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  undefined1 auStackY_300 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffd80;
  app_internal_web_service_chat_service_CompletionsEvaluateParam in_stack_fffffffffffffd90;
  undefined1 auStack_19e [190];
  char *pcStack_e0;
  int local_d8;
  uint8 *puStack_d0;
  int local_c8;
  undefined8 uStack_c0;
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined1 local_88 [8];
  undefined *local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined *local_28;
  undefined8 local_20;
  undefined8 local_18;
  undefined8 local_10;
  
  uVar9 = 0;
  uVar10 = 0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/controller/chat_handler.handler *
                       h@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvaluateParam * &reply@[???]
                       Unresolved local var: int codeNum@[???]
                       Unresolved local var: string apiKeyPart@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: error err@[???] */
  while (auStack_19e + -0x62 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
                    /* Unresolved local var: error err@[???] */
  paVar1 = _context->X0;
  src = runtime::runtime_newobject
                  (&app/internal/web/service/chat_service::
                    app_internal_web_service_chat_service_CompletionsEvaluateParam___Struct_type.
                    Type);
  auVar11 = (*(code *)prStack0000000000000008[0xd]._type)
                      (pvStack0000000000000010,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsEvaluateParam___Pointer_type
                       ,src);
  if (auVar11._0_8_ != 0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
    val = (string)(**(code **)(auVar11._0_8_ + 0x18))(auVar11._8_8_);
    val_00 = (string)(**(code **)&prStack0000000000000008[7].hash)(pvStack0000000000000010);
    paiVar6 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar7 = runtime::runtime_convTstring(val);
    (*paiVar6)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar6)[0].data = pvVar7;
    pvVar7 = runtime::runtime_convTstring(val_00);
    (*paiVar6)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar6)[1].data = pvVar7;
    c.data = pvStack0000000000000010;
    c.tab = prStack0000000000000008;
    args.len = 2;
    args.array = (interface___ *)paiVar6;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    puVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3e9);
    uVar2 = *puVar8;
    uVar3 = puVar8[1];
    local_60 = uVar9;
    uStack_58 = uVar10;
    runtime::runtime_duffzero_00474390(local_88);
    local_28 = &DAT_010f2500;
    local_20 = 6;
    local_18 = uVar2;
    local_10 = uVar3;
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                         .Type,&local_60);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
               ,pvVar7);
    return;
  }
  c_00.data = pvStack0000000000000010;
  c_00.tab = prStack0000000000000008;
  sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_c8 = sVar12.len;
  puStack_d0 = sVar12.str;
  if (5 < local_c8) {
    local_c8 = 6;
  }
  pcStack_e0 = "CompletionsEvaluate";
  local_d8 = 0x13;
  uStack_c0 = 200;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  self = (paVar1->chatService).data;
  pCVar4 = ((paVar1->chatService).tab)->CompletionsEvaluate;
  runtime::runtime_duffcopy_0047468a(auStackY_300 + 0x80,src);
  mVar13 = (*pCVar4)(self,in_stack_fffffffffffffd80,in_stack_fffffffffffffd90);
  self_00 = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper;
  if (mVar13.~r1.tab != (error_itab *)0x0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
    strconv::strconv_FormatInt(mVar13.~r2,10);
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)self_00);
    puVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        mVar13.~r2);
    uVar2 = *puVar8;
    uVar3 = puVar8[1];
    local_b8 = uVar9;
    uStack_b0 = uVar10;
    runtime::runtime_duffzero_00474390(&pcStack_e0);
    local_80 = &DAT_010f2500;
    local_78 = 6;
    local_70 = uVar2;
    local_68 = uVar3;
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                         .Type,&local_b8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
               ,pvVar7);
    return;
  }
  ctx.data = pvStack0000000000000010;
  ctx.tab = prStack0000000000000008;
  bVar5 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar5) {
    pvVar7 = runtime::runtime_convTslice((__byte)mVar13.~r0);
    (**(code **)&prStack0000000000000008[6].hash)
              (pvStack0000000000000010,200,&encoding/json::encoding_json_RawMessage___Slice_type,
               pvVar7);
  }
  return;
}

