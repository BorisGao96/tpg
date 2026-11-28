// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).WhitelistForEvaluate.func1  (FUNC-0xe9f820, entry 0xe9f820)


/* WARNING: Removing unreachable block (ram,0x00e9fb88) */
/* WARNING: Removing unreachable block (ram,0x00ea003a) */
/* WARNING: Removing unreachable block (ram,0x00e9fa62) */
/* WARNING: Removing unreachable block (ram,0x00e9fd1a) */
/* WARNING: Removing unreachable block (ram,0x00e9fea8) */
/* WARNING: Removing unreachable block (ram,0x00ea01d2) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).WhitelistForEvaluate.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f6268 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_whitelist.go:92
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).WhitelistForEvaluate.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__WhitelistForEvaluate_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  undefined8 uVar1;
  undefined8 uVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  char cVar4;
  runtime_itab *in_RAX;
  net_textproto_MIMEHeader self;
  char *pcVar5;
  unsafe_Pointer pvVar6;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar7;
  undefined8 *puVar8;
  uint64 extraout_RCX;
  void *in_RBX;
  uint uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  string sVar12;
  undefined1 auVar13 [16];
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  string s_08;
  string sVar14;
  __interface___ args;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  undefined1 auStackY_498 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffbe8;
  unsafe_Pointer in_stack_fffffffffffffbf0;
  string in_stack_fffffffffffffbf8;
  undefined1 local_398 [48];
  int local_368;
  int local_360;
  uint64 local_358;
  int local_350;
  char *local_348;
  char *local_340;
  app_internal_router_middleware_middleware *local_338;
  runtime_hmap *local_330;
  runtime_hmap *local_328;
  runtime_hmap *local_320;
  runtime_hmap *local_318;
  runtime_hmap *local_310;
  string (*local_308) [1];
  string (*local_300) [1];
  string (*local_2f8) [1];
  string (*local_2f0) [1];
  string (*local_2e8) [1];
  char *local_2e0;
  interface___ (*local_2d8) [2];
  undefined8 local_2d0;
  undefined8 uStack_2c8;
  undefined1 local_2a0 [8];
  undefined *local_298;
  undefined8 local_290;
  undefined8 local_288;
  undefined8 local_280;
  undefined8 local_278;
  undefined8 uStack_270;
  undefined1 local_248 [8];
  undefined *local_240;
  undefined8 local_238;
  undefined8 local_230;
  undefined8 local_228;
  undefined8 local_220;
  undefined8 uStack_218;
  undefined1 local_1f0 [8];
  undefined *local_1e8;
  undefined8 local_1e0;
  undefined8 local_1d8;
  undefined8 local_1d0;
  undefined8 local_1c8;
  undefined8 uStack_1c0;
  undefined1 local_198 [8];
  undefined *local_190;
  undefined8 local_188;
  undefined8 local_180;
  undefined8 local_178;
  undefined8 local_170;
  undefined8 uStack_168;
  undefined *local_138;
  undefined8 local_130;
  undefined8 local_128;
  undefined8 local_120;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  uVar10 = 0;
  uVar11 = 0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string requestApiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_398 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_338 = _context->X0;
  self = (net_textproto_MIMEHeader)
         (**(code **)&prStack0000000000000008[5].hash)(pvStack0000000000000010);
  sVar14.len = 0xd;
  sVar14.str = "Authorization";
  sVar12 = net/textproto::net_textproto_MIMEHeader_Get(self,sVar14);
  if (sVar12.len < 7) {
    cVar4 = '\0';
  }
  else {
    local_368 = sVar12.len;
    local_348 = sVar12.str;
    cVar4 = runtime::runtime_memequal(sVar12.str,"Bearer ",7);
    sVar12.len = local_368;
    sVar12.str = local_348;
  }
  uVar9 = sVar12.len;
  pcVar5 = sVar12.str;
  if (cVar4 != '\0') {
    if (uVar9 < 7) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(7,uVar9,uVar9);
    }
    sVar12.len = uVar9 - 7;
    sVar12.str = pcVar5 + ((dword)((int)-(uVar9 - 7) >> 0x3f) & 7);
  }
  local_360 = sVar12.len;
  local_340 = sVar12.str;
  pvVar6 = runtime::runtime_convTstring(sVar12);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"api-key",7,&string___String_type,pvVar6);
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar10;
  auStack_88[0] = uVar11;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar3.data = in_stack_fffffffffffffbf0;
  vVar3.tab = in_stack_fffffffffffffbe8;
  pmVar7 = (*((local_338->admManageApi).tab)->GetKeyInfo)
                     ((local_338->admManageApi).data,prStack0000000000000008,vVar3,
                      in_stack_fffffffffffffbf8);
  local_90 = in_stack_fffffffffffffbe8;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_498 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  if (pmVar7 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
    local_358 = extraout_RCX;
    auVar13 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_310 = (runtime_hmap *)(**(code **)(auVar13._0_8_ + 0x28))(auVar13._8_8_);
    s_03.len = 0xc;
    s_03.str = "Content-Type";
    sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_03);
    local_350 = sVar12.len;
    local_2e0 = sVar12.str;
    local_308 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_308)[0].len = 0x1f;
    (*local_308)[0].str = "application/json; charset=utf-8";
    s_08.len = local_350;
    s_08.str = local_2e0;
    puVar8 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_310,s_08);
    puVar8[1] = 1;
    puVar8[2] = 1;
    *puVar8 = local_308;
    puVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        local_358);
    uVar1 = *puVar8;
    uVar2 = puVar8[1];
    local_170 = uVar10;
    uStack_168 = uVar11;
    runtime::runtime_duffzero_00474390(local_198);
    local_138 = &DAT_010f2500;
    local_130 = 6;
    local_128 = uVar1;
    local_120 = uVar2;
    pvVar6 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                         .Type,&local_170);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
               ,pvVar6);
    return;
  }
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0) {
    return;
  }
  local_2d8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_2d8)[0].tab = (interface____itab *)&string___String_type;
  (*local_2d8)[0].data = &gostr_invalid_api_key_request;
  pvVar6 = runtime::runtime_convT64((uint64)local_118);
  (*local_2d8)[1].tab = (interface____itab *)&int___Int_type;
  (*local_2d8)[1].data = pvVar6;
  c.data = pvStack0000000000000010;
  c.tab = prStack0000000000000008;
  args.len = 2;
  args.array = (interface___ *)local_2d8;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x7595) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
    auVar13 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_318 = (runtime_hmap *)(**(code **)(auVar13._0_8_ + 0x28))(auVar13._8_8_);
    s_02.len = 0xc;
    s_02.str = "Content-Type";
    sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_02);
    local_350 = sVar12.len;
    local_2e0 = sVar12.str;
    local_300 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_300)[0].len = 0x1f;
    (*local_300)[0].str = "application/json; charset=utf-8";
    s_07.len = local_350;
    s_07.str = local_2e0;
    puVar8 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_318,s_07);
    puVar8[1] = 1;
    puVar8[2] = 1;
    *puVar8 = local_300;
    puVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ea);
    uVar1 = *puVar8;
    uVar2 = puVar8[1];
    local_1c8 = uVar10;
    uStack_1c0 = uVar11;
    runtime::runtime_duffzero_00474390(local_1f0);
    local_190 = &DAT_010f2500;
    local_188 = 6;
    local_180 = uVar1;
    local_178 = uVar2;
    pvVar6 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                         .Type,&local_1c8);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
               ,pvVar6);
    return;
  }
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x7597) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
    auVar13 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_320 = (runtime_hmap *)(**(code **)(auVar13._0_8_ + 0x28))(auVar13._8_8_);
    s_01.len = 0xc;
    s_01.str = "Content-Type";
    sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
    local_350 = sVar12.len;
    local_2e0 = sVar12.str;
    local_2f8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_2f8)[0].len = 0x1f;
    (*local_2f8)[0].str = "application/json; charset=utf-8";
    s_06.len = local_350;
    s_06.str = local_2e0;
    puVar8 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_320,s_06);
    puVar8[1] = 1;
    puVar8[2] = 1;
    *puVar8 = local_2f8;
    puVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ee);
    uVar1 = *puVar8;
    uVar2 = puVar8[1];
    local_220 = uVar10;
    uStack_218 = uVar11;
    runtime::runtime_duffzero_00474390(local_248);
    local_1e8 = &DAT_010f2500;
    local_1e0 = 6;
    local_1d8 = uVar1;
    local_1d0 = uVar2;
    pvVar6 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                         .Type,&local_220);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
               ,pvVar6);
    return;
  }
  if (local_118 == (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x7598) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
    auVar13 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
    local_328 = (runtime_hmap *)(**(code **)(auVar13._0_8_ + 0x28))(auVar13._8_8_);
    s.len = 0xc;
    s.str = "Content-Type";
    sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_350 = sVar12.len;
    local_2e0 = sVar12.str;
    local_2e8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_2e8)[0].len = 0x1f;
    (*local_2e8)[0].str = "application/json; charset=utf-8";
    s_04.len = local_350;
    s_04.str = local_2e0;
    puVar8 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_328,s_04);
    puVar8[1] = 1;
    puVar8[2] = 1;
    *puVar8 = local_2e8;
    puVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ec);
    uVar1 = *puVar8;
    uVar2 = puVar8[1];
    local_278 = uVar10;
    uStack_270 = uVar11;
    runtime::runtime_duffzero_00474390(local_2a0);
    local_240 = &DAT_010f2500;
    local_238 = 6;
    local_230 = uVar1;
    local_228 = uVar2;
    pvVar6 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                         .Type,&local_278);
    (*(code *)prStack0000000000000008[1]._type)
              (pvStack0000000000000010,200,
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
               ,pvVar6);
    return;
  }
  auVar13 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
  local_330 = (runtime_hmap *)(**(code **)(auVar13._0_8_ + 0x28))(auVar13._8_8_);
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_350 = sVar12.len;
  local_2e0 = sVar12.str;
  local_2f0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_2f0)[0].len = 0x1f;
  (*local_2f0)[0].str = "application/json; charset=utf-8";
  s_05.len = local_350;
  s_05.str = local_2e0;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_330,s_05);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_2f0;
  puVar8 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      0x3ea);
  uVar1 = *puVar8;
  uVar2 = puVar8[1];
  local_2d0 = uVar10;
  uStack_2c8 = uVar11;
  runtime::runtime_duffzero_00474390(&local_2f8);
  local_298 = &DAT_010f2500;
  local_290 = 6;
  local_288 = uVar1;
  local_280 = uVar2;
  pvVar6 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                       .Type,&local_2d0);
  (*(code *)prStack0000000000000008[1]._type)
            (pvStack0000000000000010,200,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
             ,pvVar6);
  return;
}

