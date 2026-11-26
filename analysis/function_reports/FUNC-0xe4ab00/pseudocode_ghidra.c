// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForAudioSpeech  (FUNC-0xe4ab00, entry 0xe4ab00)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkApikeyLimitForAudioSpeech(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string model, string input, int ~r0,
   int ~r1, string ~r2)
   Golang function info: {@address 021f1100 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:562
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkApikeyLimitForAudioSpeech(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkApikeyLimitForAudioSpeech(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkApikeyLimitForAudioSpeech
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  string val;
  string a0;
  string a0_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  string sVar2;
  string a4;
  string sVar3;
  string sVar4;
  string sVar5;
  char cVar6;
  unsafe_Pointer pvVar7;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar8;
  int iVar9;
  void *in_RCX;
  uint64 extraout_RCX;
  uint64 uVar10;
  uint64 uVar11;
  runtime_itab *in_RBX;
  undefined8 extraout_RBX;
  int in_RSI;
  char *in_RDI;
  int iVar12;
  char *in_R8;
  int in_R9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar13;
  unsafe_Pointer pvVar14;
  string sVar15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  any v;
  string sVar16;
  string format;
  string val_00;
  string val_01;
  string format_00;
  string val_02;
  string val_03;
  time_Time tVar17;
  __string _Var18;
  multireturn_int64_error_ mVar19;
  multireturn_string_error_ mVar20;
  multireturn_int_int_string_ mVar21;
  multireturn_int_int_string_ mVar22;
  multireturn_int_int_string_ mVar23;
  multireturn___byte_error_ mVar24;
  string a1;
  string a1_00;
  string a1_01;
  string a0_01;
  string a0_02;
  string a0_03;
  __any a;
  __any a_00;
  string sep;
  string a2;
  string a2_00;
  string a2_01;
  string a3;
  string a3_00;
  string a3_01;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *pcStack0000000000000020;
  int iStack0000000000000028;
  char *pcStack0000000000000030;
  int iStack0000000000000038;
  undefined1 auStackY_530 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffb50;
  char *pcVar25;
  unsafe_Pointer in_stack_fffffffffffffb58;
  char *in_stack_fffffffffffffb60;
  int in_stack_fffffffffffffb68;
  undefined1 local_430 [48];
  uint local_400;
  int local_3f8;
  int local_3f0;
  uint64 local_3e8;
  uint64 local_3e0;
  uint64 local_3d8;
  uint64 local_3d0;
  uint64 local_3c8;
  int local_3c0;
  uint64 local_3b8;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *local_3b0;
  uint64 local_3a8;
  uint64 local_3a0;
  uint64 local_398;
  uint64 local_390;
  int local_388;
  uint64 local_380;
  uint64 local_378;
  int local_370;
  int local_368;
  int local_360;
  string *local_358;
  char *local_350;
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *local_348;
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *local_340;
  go_uber_org_zap_SugaredLogger *local_338;
  go_uber_org_zap_SugaredLogger *local_330;
  go_uber_org_zap_SugaredLogger *local_328;
  uint8 *local_320;
  undefined8 local_318;
  uint8 *local_310;
  undefined8 *local_308;
  char *local_300;
  char *local_2f8;
  char *local_2f0;
  uint8 *local_2e8;
  uint local_2e0;
  int local_2d8;
  time_Location *local_2d0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_2c8;
  unsafe_Pointer pvStack_2c0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_2b8;
  unsafe_Pointer pvStack_2b0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_2a8;
  unsafe_Pointer pvStack_2a0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_298;
  unsafe_Pointer pvStack_290;
  undefined8 local_288;
  undefined *puStack_280;
  undefined8 local_278;
  string sStack_270;
  undefined *puStack_260;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_258;
  unsafe_Pointer pvStack_250;
  undefined8 local_248;
  undefined *puStack_240;
  undefined8 local_238;
  string sStack_230;
  undefined *puStack_220;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_218;
  unsafe_Pointer pvStack_210;
  internal_abi_Type *local_208;
  unsafe_Pointer local_200;
  internal_abi_Type *local_1f8;
  unsafe_Pointer local_1f0;
  internal_abi_Type *local_1e8;
  unsafe_Pointer local_1e0;
  internal_abi_Type *local_1d8;
  unsafe_Pointer local_1d0;
  internal_abi_Type *local_1c8;
  unsafe_Pointer local_1c0;
  internal_abi_Type *local_1b8;
  unsafe_Pointer local_1b0;
  internal_abi_Type *local_1a8;
  unsafe_Pointer local_1a0;
  internal_abi_Type *local_198;
  string *local_190;
  internal_abi_Type *local_188;
  unsafe_Pointer local_180;
  internal_abi_Type *local_178;
  string *local_170;
  internal_abi_Type *local_168;
  unsafe_Pointer local_160;
  internal_abi_Type *local_158;
  string *local_150;
  string *local_148;
  undefined8 local_140;
  internal_abi_Type *local_138;
  string *local_130;
  internal_abi_Type *local_128;
  unsafe_Pointer local_120;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [40];
  undefined8 *local_e8;
  int local_e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  unsafe_Pointer apvStack_88 [16];
  
  pvVar13 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  pvVar14 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  iStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
  pcStack0000000000000030 = in_R8;
  iStack0000000000000038 = in_R9;
                    /* Unresolved local var: int64 requestsPerMin@[???]
                       Unresolved local var: int64 tokensPerMin@[???]
                       Unresolved local var: int tokens@[???]
                       Unresolved local var: int64 maxToken@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: int64 reqCount@[???]
                       Unresolved local var: int64 tokenCount@[???]
                       Unresolved local var: time.Duration lastTime@[???]
                       Unresolved local var: int64 timeNow@[???]
                       Unresolved local var: int64 debugReqCountLeft@[???]
                       Unresolved local var: int64 debugTokenCountLeft@[???]
                       Unresolved local var: int64 debugLastTimeLeft@[???]
                       Unresolved local var: int64 debugTimeDiff@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string userKey@[???]
                       Unresolved local var: string availableStr@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: string * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_430 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  c_07.data = pvStack0000000000000018;
  c_07.tab = prStack0000000000000010;
  sVar15 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_07);
  local_388 = sVar15.len;
  local_310 = sVar15.str;
  sVar16.len = iStack0000000000000038;
  sVar16.str = pcStack0000000000000030;
  local_3e0 = runtime::runtime_countrunes(sVar16);
  pvVar7 = runtime::runtime_convT64(local_3e0);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"prompt_tokens",0xd,&int___Int_type,pvVar7);
  local_90 = pvVar13;
  apvStack_88[0] = pvVar14;
  runtime::runtime_duffzero_00474382(apvStack_88);
  vVar1.data = in_stack_fffffffffffffb58;
  vVar1.tab = in_stack_fffffffffffffb50;
  sVar4.len = in_stack_fffffffffffffb68;
  sVar4.str = in_stack_fffffffffffffb60;
  pmVar8 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar1,sVar4);
  local_90 = in_stack_fffffffffffffb50;
  runtime::runtime_duffcopy_004746d0(apvStack_88,auStackY_530 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,apvStack_88);
  if (pmVar8 == (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    local_360 = local_e0;
    iVar12 = iStack0000000000000028;
    for (iVar9 = 0; iVar9 < local_e0; iVar9 = iVar9 + 1) {
      if (iVar12 == local_e8[1]) {
        local_380 = local_e8[2];
        local_378 = local_e8[3];
        local_370 = iVar9;
        local_308 = local_e8;
        cVar6 = runtime::runtime_memequal(*local_e8,pcStack0000000000000020);
        if (cVar6 != '\0') {
          local_3d0 = local_380;
          local_3e8 = local_378;
          goto LAB_00e4aee6;
        }
        iVar9 = local_370;
        local_e8 = local_308;
        local_e0 = local_360;
        iVar12 = iStack0000000000000028;
      }
      local_e8 = local_e8 + 4;
    }
    local_3d0 = 1000;
    local_3e8 = 12000000;
  }
  else {
    local_3b8 = extraout_RCX;
    local_3b0 = pmVar8;
    local_318 = extraout_RBX;
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                         .Type,&local_118);
    v.data = pvVar7;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar24 = encoding/json::encoding_json_Marshal(v);
    local_3c0 = mVar24.~r0.len;
    local_320 = mVar24.~r0.array;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    local_328 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
    runtime::runtime_duffzero_00474382(&local_198);
    local_198 = &string___String_type;
    local_190 = &gostr_admManageApi_GetKeyInfo_response;
    sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_320,local_3c0);
    local_180 = runtime::runtime_convTstring(sVar16);
    local_188 = &string___String_type;
    local_178 = &string___String_type;
    local_170 = &gostr_model;
    val.len = iStack0000000000000028;
    val.str = pcStack0000000000000020;
    local_160 = runtime::runtime_convTstring(val);
    local_168 = &string___String_type;
    local_158 = &string___String_type;
    local_150 = &gostr_err;
    if (local_3b0 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_148 = (string *)0x0;
    }
    else {
      local_148 = (local_3b0->~r0).Message.array;
    }
    local_140 = local_318;
    local_138 = &string___String_type;
    local_130 = &gostr_errCode;
    local_120 = runtime::runtime_convT64(local_3b8);
    local_128 = &int___Int_type;
    in_stack_fffffffffffffb60 = (char *)0x0;
    in_stack_fffffffffffffb50 = pvVar13;
    in_stack_fffffffffffffb58 = pvVar14;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_328);
    local_3d0 = 1000;
    local_3e8 = 12000000;
  }
LAB_00e4aee6:
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  iVar9 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c_00);
  sVar16 = strconv::strconv_FormatInt(iVar9,10);
  local_3f8 = sVar16.len;
  local_350 = sVar16.str;
  tVar17 = time::time_Now();
  local_2d0 = tVar17.loc;
  local_2d8 = tVar17.ext;
  local_2e0 = tVar17.wall;
  if ((int)local_2e0 < 0) {
    iVar9 = ((local_2e0 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  else {
    iVar9 = local_2d8;
  }
  local_368 = (int)(sdword)((dword)tVar17.wall & 0x3fffffff) + iVar9 * 1000000000;
  local_3f0 = local_368 + -0x5e4dfc14c2e60000;
  a0.len = iStack0000000000000028;
  a0.str = pcStack0000000000000020;
  a1.len = 1;
  a1.str = "_";
  a2.len = local_3f8;
  a2.str = local_350;
  a3.len = 7;
  a3.str = "_status";
  runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,a2,a3);
  sVar2.len = (int)in_stack_fffffffffffffb58;
  sVar2.str = (char *)in_stack_fffffffffffffb50;
  mVar20 = (*((self->cache).tab)->Get)((self->cache).data,sVar2);
  if (mVar20.~r0.len == 0) {
    local_398 = 0;
    local_3a8 = 0;
    local_390 = 0;
    local_3a0 = 0;
    local_3c8 = local_3d0;
    local_3d8 = local_3e8;
  }
  else {
    sep.len = 1;
    sep.str = "_";
    _Var18 = strings::strings_genSplit(mVar20.~r0,sep,0,-1);
    local_400 = _Var18.len;
    local_358 = _Var18.array;
    if (local_400 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,0,0);
    }
    mVar19 = strconv::strconv_ParseInt(*local_358,10,0x40);
    local_398 = mVar19.~r0;
    if (local_400 < 2) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(1,mVar19.~r1.tab,1);
    }
    mVar19 = strconv::strconv_ParseInt(local_358[1],10,0x40);
    local_3a8 = mVar19.~r0;
    if (local_400 < 3) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(2,mVar19.~r1.tab,2);
    }
    mVar19 = strconv::strconv_ParseInt(local_358[2],10,0x40);
    local_390 = mVar19.~r0;
    local_3a0 = (local_368 - local_390) + 0xa1b203eb3d1a0000;
    iVar9 = (int)((double)(int)local_3d0 * ((double)(int)local_3a0 / 1000000000.0));
    uVar10 = ((SUB168(SEXT816(-0x7777777777777777) * SEXT816(iVar9),8) + iVar9 >> 5) -
             (iVar9 >> 0x3f)) + local_398;
    iVar9 = (int)((double)(int)local_3e8 * ((double)(int)local_3a0 / 1000000000.0));
    uVar11 = ((SUB168(SEXT816(-0x7777777777777777) * SEXT816(iVar9),8) + iVar9 >> 5) -
             (iVar9 >> 0x3f)) + local_3a8;
    local_3c8 = local_3d0;
    if ((int)uVar10 < (int)local_3d0) {
      local_3c8 = uVar10;
    }
    local_3d8 = local_3e8;
    if ((int)uVar11 < (int)local_3e8) {
      local_3d8 = uVar11;
    }
  }
  if (0 < (int)local_3c8) {
    if ((int)local_3e0 <= (int)local_3d8) {
      sVar16 = strconv::strconv_FormatInt(local_3c8 - 1,10);
      local_360 = sVar16.len;
      local_2e8 = (uint8 *)sVar16.str;
      sVar16 = strconv::strconv_FormatInt(local_3d8 - local_3e0,10);
      local_370 = sVar16.len;
      local_2f0 = sVar16.str;
      sVar16 = strconv::strconv_FormatInt(local_3f0,10);
      local_378 = sVar16.len;
      local_2f8 = sVar16.str;
      a0_00.len = iStack0000000000000028;
      a0_00.str = pcStack0000000000000020;
      a1_00.len = 1;
      a1_00.str = "_";
      a2_00.len = local_3f8;
      a2_00.str = local_350;
      a3_00.len = 7;
      a3_00.str = "_status";
      sVar16 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0_00,a1_00,a2_00,a3_00);
      local_380 = sVar16.len;
      local_300 = sVar16.str;
      a4.len = local_378;
      a4.str = local_2f8;
      a1_01.len = 1;
      a1_01.str = "_";
      a0_02.len = local_360;
      a0_02.str = (char *)local_2e8;
      a2_01.len = local_370;
      a2_01.str = local_2f0;
      a3_01.len = 1;
      a3_01.str = "_";
      pcVar25 = local_2f8;
      uVar10 = local_378;
      runtime::runtime_concatstring5((runtime_tmpBuf *)0x0,a0_02,a1_01,a2_01,a3_01,a4);
      sVar3.len = uVar10;
      sVar3.str = pcVar25;
      sVar5.len = in_stack_fffffffffffffb68;
      sVar5.str = in_stack_fffffffffffffb60;
      (*((self->cache).tab)->Set)((self->cache).data,sVar3,sVar5,(time_Duration)local_300);
      mVar22.~r2 = (string)ZEXT816(0);
      mVar22.~r0 = 200;
      mVar22.~r1 = 0;
      return mVar22;
    }
    if (0 < (int)local_3c8) {
      local_348 = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      sVar15 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyNameString(c_01);
      sStack_270.len = (int)pvVar13;
      sStack_270.str = pvVar14;
      local_288 = 0x3ff0000000000000;
      puStack_280 = &DAT_01108864;
      local_278 = 0x18;
      a0_01.len = 10;
      a0_01.str = &DAT_010f7c64;
      puStack_260 = pvVar14;
      local_258 = pvVar13;
      pvStack_250 = pvVar14;
      sStack_270 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,(string)sVar15);
      puStack_260 = &DAT_010e9952;
      local_258 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x3;
      v.src.corp.qihoo.net/soweb/go-lego/prometheus::
      v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
                ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)local_348);
      c_02.data = pvStack0000000000000018;
      c_02.tab = prStack0000000000000010;
      local_338 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
      c_03.data = pvStack0000000000000018;
      c_03.tab = prStack0000000000000010;
      sVar15 = app/internal/web/service/images_service/entity::
               app_internal_web_service_images_service_entity_GetImageType(c_03);
      local_360 = sVar15.len;
      local_2e8 = sVar15.str;
      runtime::runtime_duffzero_00474386(&local_218);
      local_200 = runtime::runtime_convT64(local_398);
      local_208 = &int64___Int64_type;
      local_1f0 = runtime::runtime_convT64(local_3a8);
      local_1f8 = &int64___Int64_type;
      local_1e0 = runtime::runtime_convT64(local_390);
      local_1e8 = &int64___Int64_type;
      local_1d0 = runtime::runtime_convT64(local_3a0);
      local_1d8 = &int64___Int64_type;
      local_1c0 = runtime::runtime_convT64(local_3e8);
      local_1c8 = &int64___Int64_type;
      local_1b0 = runtime::runtime_convT64(local_3c8);
      local_1b8 = &int64___Int64_type;
      local_1a0 = runtime::runtime_convT64(local_3d8);
      local_1a8 = &int64___Int64_type;
      format.len = 0x85;
      format.str = 
      " audio hit minute token limit reqCountLeft:%d,tokenCountLeft:%d,lastTimeLeft:%d,timeDiff:%d,tokensPerMin:%d,reqCount:%d,tokenCount:%d"
      ;
      a.len = 7;
      a.array = (any *)&local_208;
      a.cap = 7;
      sVar16 = fmt::fmt_Sprintf(format,a);
      local_370 = sVar16.len;
      local_2f0 = sVar16.str;
      val_00.len = local_360;
      val_00.str = (char *)local_2e8;
      local_2c8 = pvVar13;
      pvStack_2c0 = pvVar14;
      local_2b8 = pvVar13;
      pvStack_2b0 = pvVar14;
      pvStack_2c0 = runtime::runtime_convTstring(val_00);
      local_2c8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&string___String_type;
      val_01.len = local_370;
      val_01.str = local_2f0;
      pvStack_2b0 = runtime::runtime_convTstring(val_01);
      local_2b8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&string___String_type;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_338);
      mVar21.~r1 = 0x3ed;
      mVar21.~r0 = 0x1ad;
      mVar21.~r2.len = 0x27;
      mVar21.~r2.str = (uint8 *)s_api_key_token_0111e218;
      return mVar21;
    }
  }
  local_340 = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper;
  c_04.data = pvStack0000000000000018;
  c_04.tab = prStack0000000000000010;
  sVar15 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyNameString(c_04);
  sStack_230.len = (int)pvVar13;
  sStack_230.str = pvVar14;
  local_248 = 0x3ff0000000000000;
  puStack_240 = &DAT_01108864;
  local_238 = 0x18;
  a0_03.len = 8;
  a0_03.str = 
  "ReqLimitImgLimitref_promRef-Promtrace_idmessagesTRACE-IDaimembercolorfuldatasets\nsystem:%s %s:%d_logger_un-limit48828125infinitystrconv.parsing ParseIntsignal: truncatereadlinkunlinkatopenfdatFuncTypePANIC=%vscavengepollDescrwmutexWrwmutexRtraceBufdeadlockraceFinipanicnilcgocheckrunnable is not  pointer packed=BAD RANK status unknown(trigger= npages= nalloc= nfreed=) errno=[signal GODEBUG= newval= mcount= bytes, , errno=\n-----\n\n stack=[ minLC=  maxpc= \tstack=[ minutes etypes CurveID(DOWNGRD\x01DOWNGRD"
  ;
  puStack_220 = pvVar14;
  local_218 = pvVar13;
  pvStack_210 = pvVar14;
  sStack_230 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_03,(string)sVar15);
  puStack_220 = &DAT_010e9952;
  local_218 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x3;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)local_340);
  c_05.data = pvStack0000000000000018;
  c_05.tab = prStack0000000000000010;
  local_330 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_05);
  c_06.data = pvStack0000000000000018;
  c_06.tab = prStack0000000000000010;
  sVar15 = app/internal/web/service/images_service/entity::
           app_internal_web_service_images_service_entity_GetImageType(c_06);
  local_360 = sVar15.len;
  local_2e8 = sVar15.str;
  runtime::runtime_duffzero_00474386(&local_218);
  local_200 = runtime::runtime_convT64(local_398);
  local_208 = &int64___Int64_type;
  local_1f0 = runtime::runtime_convT64(local_3a8);
  local_1f8 = &int64___Int64_type;
  local_1e0 = runtime::runtime_convT64(local_390);
  local_1e8 = &int64___Int64_type;
  local_1d0 = runtime::runtime_convT64(local_3a0);
  local_1d8 = &int64___Int64_type;
  local_1c0 = runtime::runtime_convT64(local_3d0);
  local_1c8 = &int64___Int64_type;
  local_1b0 = runtime::runtime_convT64(local_3c8);
  local_1b8 = &int64___Int64_type;
  local_1a0 = runtime::runtime_convT64(local_3d8);
  local_1a8 = &int64___Int64_type;
  format_00.len = 0x85;
  format_00.str =
       " audio hit minute req limit reqCountLeft:%d,tokenCountLeft:%d,lastTimeLeft:%d,timeDiff:%d,requestsPerMin:%d,reqCount:%d,tokenCount:%d"
  ;
  a_00.len = 7;
  a_00.array = (any *)&local_208;
  a_00.cap = 7;
  sVar16 = fmt::fmt_Sprintf(format_00,a_00);
  local_370 = sVar16.len;
  local_2f0 = sVar16.str;
  val_02.len = local_360;
  val_02.str = (char *)local_2e8;
  local_2a8 = pvVar13;
  pvStack_2a0 = pvVar14;
  local_298 = pvVar13;
  pvStack_290 = pvVar14;
  pvStack_2a0 = runtime::runtime_convTstring(val_02);
  local_2a8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&string___String_type;
  val_03.len = local_370;
  val_03.str = local_2f0;
  pvStack_290 = runtime::runtime_convTstring(val_03);
  local_298 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&string___String_type;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_330);
  mVar23.~r1 = 0x3ed;
  mVar23.~r0 = 0x1ad;
  mVar23.~r2.len = 0x25;
  mVar23.~r2.str = (uint8 *)s_api_key_0111b260;
  return mVar23;
}

