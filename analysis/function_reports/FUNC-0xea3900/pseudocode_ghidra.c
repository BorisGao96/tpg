// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/controller/chat_handler::app/internal/web/controller/chat_handler.(*handler).Completions.func1  (FUNC-0xea3900, entry 0xea3900)


/* WARNING: Removing unreachable block (ram,0x00ea3a02) */
/* WARNING: Removing unreachable block (ram,0x00ea3a47) */
/* DWARF original prototype: void
   app/internal/web/controller/chat_handler.(*handler).Completions.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f6b88 "Flags: []"}
   Golang source: /go/src/app/internal/web/controller/chat_handler/func_completions.go:30
   Golang stacktrace signature: func
   app/internal/web/controller/chat_handler.(*handler).Completions.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *handler */

void app/internal/web/controller/chat_handler::
     app_internal_web_controller_chat_handler___handler__Completions_func1
               (struct___F_uintptr__X0__chat_handler_handler__ *_context)

{
  app_internal_web_controller_chat_handler_handler *paVar1;
  Completions *pCVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *self;
  bool bVar4;
  runtime_itab *in_RAX;
  app_internal_web_service_chat_service_CompletionsParam *paVar5;
  interface___ (*paiVar6) [2];
  unsafe_Pointer pvVar7;
  undefined8 *puVar8;
  void *in_RBX;
  void *pvVar9;
  error_itab *peVar10;
  uint64 key;
  undefined1 auVar11 [16];
  string sVar12;
  string val;
  string sVar13;
  multireturn_encoding_json_RawMessage_error_int_ mVar14;
  __interface___ args;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  undefined1 auStackY_348 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar15;
  unsafe_Pointer in_stack_fffffffffffffd40;
  app_internal_web_service_chat_service_CompletionsParam in_stack_fffffffffffffd48;
  string local_c8;
  string local_b8;
  string local_a8;
  undefined8 local_98;
  undefined8 uStack_90;
  undefined8 local_88;
  string sStack_80;
  char *pcStack_70;
  undefined8 local_68;
  char *pcStack_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined8 local_48;
  char *pcStack_40;
  int local_38;
  char *pcStack_30;
  int local_28;
  uint8 *puStack_20;
  int local_18;
  undefined8 uStack_10;
  
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/controller/chat_handler.handler *
                       h@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: int codeNum@[???]
                       Unresolved local var: string apiKeyPart@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (auStackY_348 + 0x100 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
                    /* Unresolved local var: error err@[???] */
  paVar1 = _context->X0;
  paVar5 = runtime::runtime_newobject
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  auVar11 = (*(code *)prStack0000000000000008[0xd]._type)
                      (pvStack0000000000000010,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsParam___Pointer_type,
                       paVar5);
  if (auVar11._0_8_ != 0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
    sVar12 = (string)(**(code **)(auVar11._0_8_ + 0x18))(auVar11._8_8_);
    val = (string)(**(code **)&prStack0000000000000008[7].hash)(pvStack0000000000000010);
    paiVar6 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar7 = runtime::runtime_convTstring(sVar12);
    (*paiVar6)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar6)[0].data = pvVar7;
    pvVar7 = runtime::runtime_convTstring(val);
    (*paiVar6)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar6)[1].data = pvVar7;
    c.data = pvStack0000000000000010;
    c.tab = prStack0000000000000008;
    args.len = 2;
    args.array = (interface___ *)paiVar6;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    sVar12 = strconv::strconv_FormatInt(0x3e9,10);
    puVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3e9);
    local_98 = *puVar8;
    uStack_90 = puVar8[1];
    local_a8 = sVar12;
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_a8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,400,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar7);
    return;
  }
  c_00.data = pvStack0000000000000010;
  c_00.tab = prStack0000000000000008;
  sVar13 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_18 = sVar13.len;
  puStack_20 = sVar13.str;
  if (5 < local_18) {
    local_18 = 6;
  }
  local_48 = 0x3ff0000000000000;
  pcStack_30 = "Completions";
  local_28 = 0xb;
  uStack_10 = 200;
  pcStack_40 = (paVar5->Model).str;
  local_38 = (paVar5->Model).len;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  pvVar9 = (paVar1->chatService).data;
  pvVar15 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)(paVar5->Model).str;
  pCVar2 = ((paVar1->chatService).tab)->Completions;
  runtime::runtime_duffcopy_0047461a(auStackY_348 + 0x88,&(paVar5->Model).len);
  vVar3.data = in_stack_fffffffffffffd40;
  vVar3.tab = pvVar15;
  mVar14 = (*pCVar2)(pvVar9,vVar3,in_stack_fffffffffffffd48);
  self = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper;
  key = mVar14.~r2;
  pvVar9 = mVar14.~r1.data;
  peVar10 = mVar14.~r1.tab;
  if (peVar10 == (error_itab *)0x0) {
    ctx.data = pvStack0000000000000010;
    ctx.tab = prStack0000000000000008;
    bVar4 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
    if ((!bVar4) && ((paVar5->Stream == (bool *)0x0 || (*paVar5->Stream == false)))) {
      pvVar7 = runtime::runtime_convTslice((__byte)mVar14.~r0);
      (**(code **)&prStack0000000000000008[6].hash)
                (pvStack0000000000000010,200,&encoding/json::encoding_json_RawMessage___Slice_type,
                 pvVar7);
    }
    return;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
  sStack_80 = strconv::strconv_FormatInt(key,10);
  local_88 = 0x3ff0000000000000;
  pcStack_70 = "Completions";
  local_68 = 0xb;
  pcStack_60 = "";
  local_58 = 0;
  uStack_50 = 200;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)self);
  sVar12 = strconv::strconv_FormatInt(key,10);
  puVar8 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,key)
  ;
  local_b8.str = (char *)*puVar8;
  local_b8.len = puVar8[1];
  local_c8 = sVar12;
  if (((key == 0x2795) || (key == 0x279f)) || (key == 0x27a2)) {
    local_b8 = (*peVar10->Error)(pvVar9);
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_c8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,0x1ad,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar7);
    return;
  }
  if (key == 0x2798) {
    local_b8 = (*peVar10->Error)(pvVar9);
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_c8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,400,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar7);
    return;
  }
  if (key == 0x2799) {
    local_b8 = (*peVar10->Error)(pvVar9);
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_c8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,400,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar7);
    return;
  }
  if (((key == 0x2794) || (key == 0x2796)) ||
     ((key == 0x2797 || ((key == 0x279e || (key == 0x279d)))))) {
    local_b8 = (*peVar10->Error)(pvVar9);
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_c8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,500,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar7);
    return;
  }
  if ((((key == 0x3ec) || (key == 0x3ee)) || (key == 0x3ef)) || (key == 0x3f0)) {
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_c8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,0x191,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar7);
    return;
  }
  pvVar7 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_c8);
  (*(code *)prStack0000000000000008[1]._type)
            (pvStack0000000000000010,500,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar7);
  return;
}

