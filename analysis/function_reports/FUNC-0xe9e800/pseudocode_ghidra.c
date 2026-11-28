// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).Whitelist.func1  (FUNC-0xe9e800, entry 0xe9e800)


/* WARNING: Removing unreachable block (ram,0x00e9ee48) */
/* WARNING: Removing unreachable block (ram,0x00e9f09a) */
/* WARNING: Removing unreachable block (ram,0x00e9ebf3) */
/* WARNING: Removing unreachable block (ram,0x00e9f2ef) */
/* WARNING: Removing unreachable block (ram,0x00e9f5d9) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).Whitelist.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f61b8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_whitelist.go:18
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).Whitelist.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::app_internal_router_middleware___middleware__Whitelist_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  errRes;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  errRes_00;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  errRes_01;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  errRes_02;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  errRes_03;
  runtime_itab *in_RAX;
  time_Duration tVar2;
  unsafe_Pointer pvVar3;
  int iVar4;
  undefined8 *puVar5;
  uint64 extraout_RCX;
  void *in_RBX;
  undefined8 uVar6;
  undefined8 uVar7;
  string sVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  string sVar9;
  string val;
  undefined1 auVar10 [16];
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  time_Time tVar11;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  string s_08;
  string sVar12;
  time_Time tVar13;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  undefined1 auStackY_498 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffbe8;
  unsafe_Pointer in_stack_fffffffffffffbf0;
  char *in_stack_fffffffffffffbf8;
  int in_stack_fffffffffffffc00;
  undefined1 local_398 [48];
  int local_368;
  int local_360;
  int local_358;
  int local_350;
  int local_348;
  int local_340;
  uint64 local_338;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *local_330;
  int local_328;
  int local_320;
  int64 local_318;
  uint64 local_310;
  char *local_308;
  char *local_300;
  char *local_2f8;
  char *local_2f0;
  char *local_2e8;
  char *local_2e0;
  go_uber_org_zap_SugaredLogger *local_2d8;
  go_uber_org_zap_SugaredLogger *local_2d0;
  go_uber_org_zap_SugaredLogger *local_2c8;
  go_uber_org_zap_SugaredLogger *local_2c0;
  go_uber_org_zap_SugaredLogger *local_2b8;
  go_uber_org_zap_SugaredLogger *local_2b0;
  app_internal_router_middleware_middleware *local_2a8;
  runtime_hmap *local_2a0;
  runtime_hmap *local_298;
  runtime_hmap *local_290;
  runtime_hmap *local_288;
  runtime_hmap *local_280;
  uint8 *local_278;
  string (*local_270) [1];
  string (*local_268) [1];
  string (*local_260) [1];
  string (*local_258) [1];
  string (*local_250) [1];
  char *local_248;
  time_Location *local_240;
  internal_abi_Type *local_238;
  unsafe_Pointer pvStack_230;
  internal_abi_Type *local_228;
  unsafe_Pointer pvStack_220;
  internal_abi_Type *local_218;
  unsafe_Pointer pvStack_210;
  internal_abi_Type *local_208;
  unsafe_Pointer pvStack_200;
  internal_abi_Type *local_1f8;
  unsafe_Pointer pvStack_1f0;
  char *local_1e8;
  int iStack_1e0;
  undefined8 local_1d8;
  int iStack_1d0;
  char *local_1c8;
  int iStack_1c0;
  undefined8 local_1b8;
  int iStack_1b0;
  char *local_1a8;
  int iStack_1a0;
  undefined8 local_198;
  int iStack_190;
  char *local_188;
  int iStack_180;
  undefined8 local_178;
  int iStack_170;
  char *local_168;
  int iStack_160;
  undefined8 local_158;
  int iStack_150;
  internal_abi_Type *local_148;
  string *psStack_140;
  internal_abi_Type *local_138;
  unsafe_Pointer pvStack_130;
  internal_abi_Type *local_128;
  unsafe_Pointer pvStack_120;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [24];
  string local_f8;
  byte local_b6;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  uVar6 = 0;
  uVar7 = 0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string aisgApiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_398 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_2a8 = _context->X0;
  c_10.data = pvStack0000000000000010;
  c_10.tab = prStack0000000000000008;
  sVar8 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString(c_10);
  local_328 = sVar8.len;
  local_278 = sVar8.str;
  tVar11 = time::time_Now();
  local_240 = tVar11.loc;
  local_318 = tVar11.ext;
  local_310 = tVar11.wall;
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar6;
  auStack_88[0] = uVar7;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar1.data = in_stack_fffffffffffffbf0;
  vVar1.tab = in_stack_fffffffffffffbe8;
  sVar9.len = in_stack_fffffffffffffc00;
  sVar9.str = in_stack_fffffffffffffbf8;
  local_330 = (*((local_2a8->admManageApi).tab)->GetKeyInfo)
                        ((local_2a8->admManageApi).data,prStack0000000000000008,vVar1,sVar9);
  local_338 = extraout_RCX;
  local_90 = in_stack_fffffffffffffbe8;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_498 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  tVar11 = time::time_Now();
  tVar13.ext = local_318;
  tVar13.wall = local_310;
  tVar13.loc = (time_Location *)local_240;
  tVar2 = time::time_Time_Sub((time_Time)tVar11,tVar13);
  pvVar3 = runtime::runtime_convT64(tVar2 / 1000000);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"whitelist_cost",0xe,&int64___Int64_type,pvVar3);
  if (local_330 !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
    auVar10 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_280 = (runtime_hmap *)(**(code **)(auVar10._0_8_ + 0x28))(auVar10._8_8_);
    s_03.len = 0xc;
    s_03.str = "Content-Type";
    sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_03);
    local_320 = sVar9.len;
    local_248 = sVar9.str;
    local_270 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_270)[0].len = 0x1f;
    (*local_270)[0].str = "application/json; charset=utf-8";
    s_08.len = local_320;
    s_08.str = local_248;
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_280,s_08);
    puVar5[1] = 1;
    puVar5[2] = 1;
    *puVar5 = local_270;
    sVar9 = strconv::strconv_FormatInt(local_338,10);
    local_340 = sVar9.len;
    local_2e0 = sVar9.str;
    puVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        local_338);
    local_158 = *puVar5;
    iStack_150 = puVar5[1];
    local_168 = local_2e0;
    iStack_160 = local_340;
    c_08.data = pvStack0000000000000010;
    c_08.tab = prStack0000000000000008;
    local_2b0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_08);
    errRes_03.Error.Code.len = iStack_160;
    errRes_03.Error.Code.str = (uint8 *)local_168;
    errRes_03.Error.Message.str = (uint8 *)local_158;
    errRes_03.Error.Message.len = iStack_150;
    c_09.data = pvStack0000000000000010;
    c_09.tab = prStack0000000000000008;
    sVar8 = app_internal_router_middleware_getCompletionTraceLogData(c_09,500,local_338,errRes_03);
    local_1f8 = (internal_abi_Type *)uVar6;
    pvStack_1f0 = (unsafe_Pointer)uVar7;
    pvStack_1f0 = runtime::runtime_convTstring((string)sVar8);
    local_1f8 = &string___String_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_2b0);
    pvVar3 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_168);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,500,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar3);
    return;
  }
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0) {
    pvVar3 = runtime::runtime_convTstring(local_f8);
    (**(code **)&prStack0000000000000008[0xb].hash)
              (pvStack0000000000000010,"org_id",6,&string___String_type,pvVar3);
    (**(code **)&prStack0000000000000008[0xb].hash)
              (pvStack0000000000000010,"is_open_location_suffix",0x17,&bool___Bool_type,
               runtime_staticuint64s + local_b6);
    return;
  }
  c.data = pvStack0000000000000010;
  c.tab = prStack0000000000000008;
  local_2b8 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
  iVar4 = (*(code *)prStack0000000000000008[10].inter)(pvStack0000000000000010);
  sVar12.len = 0xf;
  sVar12.str = "X-Forwarded-For";
  sVar9 = net/textproto::net_textproto_MIMEHeader_Get
                    (*(net_textproto_MIMEHeader *)(iVar4 + 0x38),sVar12);
  local_348 = sVar9.len;
  local_2e8 = sVar9.str;
  local_148 = &string___String_type;
  psStack_140 = &gostr_invalid_api_key_request;
  local_138 = (internal_abi_Type *)uVar6;
  pvStack_130 = (unsafe_Pointer)uVar7;
  local_128 = (internal_abi_Type *)uVar6;
  pvStack_120 = (unsafe_Pointer)uVar7;
  pvStack_130 = runtime::runtime_convT64((uint64)local_118);
  local_138 = &int___Int_type;
  val.len = local_348;
  val.str = local_2e8;
  pvStack_120 = runtime::runtime_convTstring(val);
  local_128 = &string___String_type;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_2b8);
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x7595) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
    auVar10 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_288 = (runtime_hmap *)(**(code **)(auVar10._0_8_ + 0x28))(auVar10._8_8_);
    s_02.len = 0xc;
    s_02.str = "Content-Type";
    sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_02);
    local_320 = sVar9.len;
    local_248 = sVar9.str;
    local_268 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_268)[0].len = 0x1f;
    (*local_268)[0].str = "application/json; charset=utf-8";
    s_07.len = local_320;
    s_07.str = local_248;
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_288,s_07);
    puVar5[1] = 1;
    puVar5[2] = 1;
    *puVar5 = local_268;
    sVar9 = strconv::strconv_FormatInt(0x3ea,10);
    local_350 = sVar9.len;
    local_2f0 = sVar9.str;
    puVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ea);
    local_178 = *puVar5;
    iStack_170 = puVar5[1];
    local_188 = local_2f0;
    iStack_180 = local_350;
    c_06.data = pvStack0000000000000010;
    c_06.tab = prStack0000000000000008;
    local_2c0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_06);
    errRes_02.Error.Code.len = iStack_180;
    errRes_02.Error.Code.str = (uint8 *)local_188;
    errRes_02.Error.Message.str = (uint8 *)local_178;
    errRes_02.Error.Message.len = iStack_170;
    c_07.data = pvStack0000000000000010;
    c_07.tab = prStack0000000000000008;
    sVar8 = app_internal_router_middleware_getCompletionTraceLogData(c_07,0x191,local_338,errRes_02)
    ;
    local_208 = (internal_abi_Type *)uVar6;
    pvStack_200 = (unsafe_Pointer)uVar7;
    pvStack_200 = runtime::runtime_convTstring((string)sVar8);
    local_208 = &string___String_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_2c0);
    pvVar3 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_188);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,0x191,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar3);
    return;
  }
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x7597) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
    auVar10 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_290 = (runtime_hmap *)(**(code **)(auVar10._0_8_ + 0x28))(auVar10._8_8_);
    s_01.len = 0xc;
    s_01.str = "Content-Type";
    sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
    local_320 = sVar9.len;
    local_248 = sVar9.str;
    local_260 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_260)[0].len = 0x1f;
    (*local_260)[0].str = "application/json; charset=utf-8";
    s_06.len = local_320;
    s_06.str = local_248;
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_290,s_06);
    puVar5[1] = 1;
    puVar5[2] = 1;
    *puVar5 = local_260;
    sVar9 = strconv::strconv_FormatInt(0x3ee,10);
    local_358 = sVar9.len;
    local_2f8 = sVar9.str;
    puVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ee);
    local_198 = *puVar5;
    iStack_190 = puVar5[1];
    local_1a8 = local_2f8;
    iStack_1a0 = local_358;
    c_04.data = pvStack0000000000000010;
    c_04.tab = prStack0000000000000008;
    local_2c8 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    errRes_01.Error.Code.len = iStack_1a0;
    errRes_01.Error.Code.str = (uint8 *)local_1a8;
    errRes_01.Error.Message.str = (uint8 *)local_198;
    errRes_01.Error.Message.len = iStack_190;
    c_05.data = pvStack0000000000000010;
    c_05.tab = prStack0000000000000008;
    sVar8 = app_internal_router_middleware_getCompletionTraceLogData(c_05,0x191,local_338,errRes_01)
    ;
    local_218 = (internal_abi_Type *)uVar6;
    pvStack_210 = (unsafe_Pointer)uVar7;
    pvStack_210 = runtime::runtime_convTstring((string)sVar8);
    local_218 = &string___String_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_2c8);
    pvVar3 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_1a8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,0x191,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar3);
    return;
  }
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x7598) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
    auVar10 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_298 = (runtime_hmap *)(**(code **)(auVar10._0_8_ + 0x28))(auVar10._8_8_);
    s.len = 0xc;
    s.str = "Content-Type";
    sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_320 = sVar9.len;
    local_248 = sVar9.str;
    local_250 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_250)[0].len = 0x1f;
    (*local_250)[0].str = "application/json; charset=utf-8";
    s_04.len = local_320;
    s_04.str = local_248;
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_298,s_04);
    puVar5[1] = 1;
    puVar5[2] = 1;
    *puVar5 = local_250;
    sVar9 = strconv::strconv_FormatInt(0x3ec,10);
    local_360 = sVar9.len;
    local_300 = sVar9.str;
    puVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ec);
    local_1b8 = *puVar5;
    iStack_1b0 = puVar5[1];
    local_1c8 = local_300;
    iStack_1c0 = local_360;
    c_00.data = pvStack0000000000000010;
    c_00.tab = prStack0000000000000008;
    local_2d0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
    errRes_00.Error.Code.len = iStack_1c0;
    errRes_00.Error.Code.str = (uint8 *)local_1c8;
    errRes_00.Error.Message.str = (uint8 *)local_1b8;
    errRes_00.Error.Message.len = iStack_1b0;
    c_01.data = pvStack0000000000000010;
    c_01.tab = prStack0000000000000008;
    sVar8 = app_internal_router_middleware_getCompletionTraceLogData(c_01,0x191,local_338,errRes_00)
    ;
    local_228 = (internal_abi_Type *)uVar6;
    pvStack_220 = (unsafe_Pointer)uVar7;
    pvStack_220 = runtime::runtime_convTstring((string)sVar8);
    local_228 = &string___String_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_2d0);
    pvVar3 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                         .Type,&local_1c8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,0x191,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
               ,pvVar3);
    return;
  }
  auVar10 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
  local_2a0 = (runtime_hmap *)(**(code **)(auVar10._0_8_ + 0x28))(auVar10._8_8_);
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_320 = sVar9.len;
  local_248 = sVar9.str;
  local_258 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_258)[0].len = 0x1f;
  (*local_258)[0].str = "application/json; charset=utf-8";
  s_05.len = local_320;
  s_05.str = local_248;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_2a0,s_05);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_258;
  sVar9 = strconv::strconv_FormatInt(0x3ea,10);
  local_368 = sVar9.len;
  local_308 = sVar9.str;
  puVar5 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      0x3ea);
  local_1d8 = *puVar5;
  iStack_1d0 = puVar5[1];
  local_1e8 = local_308;
  iStack_1e0 = local_368;
  c_02.data = pvStack0000000000000010;
  c_02.tab = prStack0000000000000008;
  local_2d8 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
  errRes.Error.Code.len = iStack_1e0;
  errRes.Error.Code.str = (uint8 *)local_1e8;
  errRes.Error.Message.str = (uint8 *)local_1d8;
  errRes.Error.Message.len = iStack_1d0;
  c_03.data = pvStack0000000000000010;
  c_03.tab = prStack0000000000000008;
  sVar8 = app_internal_router_middleware_getCompletionTraceLogData(c_03,0x191,local_338,errRes);
  local_238 = (internal_abi_Type *)uVar6;
  pvStack_230 = (unsafe_Pointer)uVar7;
  pvStack_230 = runtime::runtime_convTstring((string)sVar8);
  local_238 = &string___String_type;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_2d8);
  pvVar3 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_1e8);
  (*(code *)prStack0000000000000008[1]._type)
            (pvStack0000000000000010,0x191,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar3);
  return;
}

