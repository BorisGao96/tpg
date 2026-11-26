// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForImagesV2  (FUNC-0xe58580, entry 0xe58580)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkApikeyLimitForImagesV2(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string model, int * sample, int ~r0,
   int ~r1, string ~r2)
   Golang function info: {@address 021f2200 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit_v2.go:74
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkApikeyLimitForImagesV2(8, struct? {8, 8},
   struct? {8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkApikeyLimitForImagesV2(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkApikeyLimitForImagesV2
          (app_internal_router_middleware_middleware *self)

{
  error_itab *peVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  string val;
  string a0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string a4;
  context_Context cVar3;
  context_Context cVar4;
  char cVar5;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar6;
  unsafe_Pointer pvVar7;
  int iVar8;
  context_Context_itab *extraout_RAX;
  context_Context_itab *extraout_RAX_00;
  redis_StatusCmd *prVar9;
  context_Context_itab *extraout_RAX_01;
  redis_IntCmd *prVar10;
  go_uber_org_zap_SugaredLogger *self_00;
  void *in_RCX;
  uint64 extraout_RCX;
  undefined8 extraout_RCX_00;
  undefined8 extraout_RCX_01;
  undefined8 extraout_RCX_02;
  undefined8 extraout_RCX_03;
  sdword *psVar11;
  runtime_itab *in_RBX;
  undefined8 extraout_RBX;
  unsafe_Pointer extraout_RBX_00;
  unsafe_Pointer extraout_RBX_01;
  unsafe_Pointer extraout_RBX_02;
  int in_RSI;
  undefined8 extraout_RSI;
  undefined8 extraout_RSI_00;
  undefined8 extraout_RSI_01;
  char *in_RDI;
  undefined8 extraout_RDI;
  undefined8 extraout_RDI_00;
  undefined8 extraout_RDI_01;
  internal_abi_Type *piVar12;
  undefined8 uVar13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  any v;
  string sVar14;
  string src;
  string val_00;
  string val_01;
  string sVar15;
  string val_02;
  string format;
  string val_03;
  string val_04;
  multireturn_int_int_string_ mVar16;
  multireturn_int_int_string_ mVar17;
  multireturn___byte_error_ mVar18;
  string a1;
  string sVar19;
  string a0_00;
  multireturn_bool_error_ mVar20;
  string a3;
  __string _Var21;
  __any a;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *pcStack0000000000000020;
  int iStack0000000000000028;
  undefined1 auStackY_590 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffaf0;
  unsafe_Pointer in_stack_fffffffffffffaf8;
  char *in_stack_fffffffffffffb00;
  int in_stack_fffffffffffffb08;
  undefined1 local_490 [55];
  char local_459;
  error_itab *local_458;
  int local_450;
  int local_448;
  int local_440;
  uint64 local_438;
  error_itab *local_430;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *local_428;
  int local_420;
  int local_418;
  int local_410;
  unsafe_Pointer local_408;
  sdword *local_400;
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *local_3f8;
  go_uber_org_zap_SugaredLogger *local_3f0;
  go_uber_org_zap_SugaredLogger *local_3e8;
  go_uber_org_zap_SugaredLogger *local_3e0;
  go_uber_org_zap_SugaredLogger *local_3d8;
  char *local_3d0;
  uint8 *local_3c8;
  unsafe_Pointer local_3c0;
  undefined8 local_3b8;
  redis_Client *local_3b0;
  uint8 *local_3a8;
  char *local_3a0;
  uint8 *local_398;
  redis_Client *local_390;
  char *local_388;
  int iStack_380;
  redis_Client *local_378;
  github_com_go_redis_redis_v8_Script *pgStack_370;
  undefined8 local_368;
  undefined8 uStack_360;
  internal_abi_Type *local_358;
  unsafe_Pointer pvStack_350;
  internal_abi_Type *local_348;
  unsafe_Pointer pvStack_340;
  internal_abi_Type *local_338;
  unsafe_Pointer pvStack_330;
  internal_abi_Type *local_328;
  unsafe_Pointer pvStack_320;
  internal_abi_Type *local_318;
  string *psStack_310;
  runtime__type *local_308;
  unsafe_Pointer pvStack_300;
  context_Context_itab *local_2f8;
  unsafe_Pointer local_2f0;
  undefined8 uStack_2e8;
  undefined8 local_2e0;
  undefined8 uStack_2d8;
  context_Context_itab *local_2d0;
  unsafe_Pointer local_2c8;
  undefined8 uStack_2c0;
  undefined8 local_2b8;
  undefined8 uStack_2b0;
  context_Context_itab *local_2a8;
  unsafe_Pointer local_2a0;
  undefined8 uStack_298;
  undefined8 local_290;
  undefined8 uStack_288;
  context_Context_itab *local_280;
  unsafe_Pointer local_278;
  undefined8 uStack_270;
  undefined8 local_268;
  undefined8 uStack_260;
  internal_abi_Type *local_258;
  string *psStack_250;
  runtime__type *local_248;
  unsafe_Pointer pvStack_240;
  internal_abi_Type *local_238;
  string *psStack_230;
  internal_abi_Type *local_228;
  unsafe_Pointer pvStack_220;
  internal_abi_Type *local_218;
  string *psStack_210;
  string *local_208;
  undefined8 uStack_200;
  internal_abi_Type *local_1f8;
  string *psStack_1f0;
  internal_abi_Type *local_1e8;
  unsafe_Pointer pvStack_1e0;
  undefined8 local_1d8;
  undefined *puStack_1d0;
  undefined8 local_1c8;
  string sStack_1c0;
  undefined *puStack_1b0;
  internal_abi_Type *local_1a8;
  undefined8 uStack_1a0;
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
  undefined1 local_110 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  piVar12 = (internal_abi_Type *)0x0;
  uVar13 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  iStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
                    /* Unresolved local var: int64 imagesPerMin@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: app/internal/router/middleware.SlidingWindowLimiter *
                       limiter@[???]
                       Unresolved local var: bool limited@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: string action@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string userKey@[???]
                       Unresolved local var: string limitKey@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: int ~R0.len@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  while (local_490 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  c_08.data = pvStack0000000000000018;
  c_08.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_08);
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)piVar12;
  auStack_88[0] = uVar13;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar2.data = in_stack_fffffffffffffaf8;
  vVar2.tab = in_stack_fffffffffffffaf0;
  sVar14.len = in_stack_fffffffffffffb08;
  sVar14.str = in_stack_fffffffffffffb00;
  pmVar6 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar14);
  local_90 = in_stack_fffffffffffffaf0;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_590 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  if (pmVar6 == (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    c_00.data = pvStack0000000000000018;
    c_00.tab = prStack0000000000000010;
    sVar15 = app/internal/web/repository/api_repo/adm_manage_api_repo::
             app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_00);
  }
  else {
    local_438 = extraout_RCX;
    local_428 = pmVar6;
    local_3b8 = extraout_RBX;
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
    mVar18 = encoding/json::encoding_json_Marshal(v);
    local_440 = mVar18.~r0.len;
    local_3c8 = mVar18.~r0.array;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    local_3d8 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
    runtime::runtime_duffzero_00474382(&local_198);
    local_198 = &string___String_type;
    local_190 = &gostr_admManageApi_GetKeyInfo_response;
    sVar14 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_3c8,local_440);
    local_180 = runtime::runtime_convTstring(sVar14);
    local_188 = &string___String_type;
    local_178 = &string___String_type;
    local_170 = &gostr_model;
    val.len = iStack0000000000000028;
    val.str = pcStack0000000000000020;
    local_160 = runtime::runtime_convTstring(val);
    local_168 = &string___String_type;
    local_158 = &string___String_type;
    local_150 = &gostr_err;
    if (local_428 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_148 = (string *)0x0;
    }
    else {
      local_148 = (local_428->~r0).Message.array;
    }
    local_140 = local_3b8;
    local_138 = &string___String_type;
    local_130 = &gostr_errCode;
    local_120 = runtime::runtime_convT64(local_438);
    local_128 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_3d8);
    sVar15.len = 0xd;
    sVar15.str = &DAT_010faee3;
  }
  local_420 = sVar15.len;
  local_3a8 = sVar15.str;
  c_01.data = pvStack0000000000000018;
  c_01.tab = prStack0000000000000010;
  iVar8 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c_01);
  sVar14 = strconv::strconv_FormatInt(iVar8,10);
  a0.len = iStack0000000000000028;
  a0.str = pcStack0000000000000020;
  a4.len = local_420;
  a4.str = (char *)local_3a8;
  a1.len = 1;
  a1.str = "_";
  a3.len = 1;
  a3.str = "_";
  sVar14 = runtime::runtime_concatstring5((runtime_tmpBuf *)0x0,a0,a1,sVar14,a3,a4);
  local_448 = sVar14.len;
  local_3d0 = sVar14.str;
  local_3b0 = (*((self->cache).tab)->Client)((self->cache).data);
  src.len = 0x1fd;
  src.str = &DAT_0113f8d2;
  pgStack_370 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_NewScript(src);
  local_378 = local_3b0;
  local_368 = 60000000000;
  uStack_360 = 10000;
  (*(code *)prStack0000000000000010[10]._type)(pvStack0000000000000018);
  local_2f8 = extraout_RAX;
  local_2f0 = extraout_RBX_00;
  uStack_2e8 = extraout_RCX_00;
  local_2e0 = extraout_RDI;
  uStack_2d8 = extraout_RSI;
  local_280 = extraout_RAX;
  local_278 = extraout_RBX_00;
  uStack_270 = extraout_RCX_00;
  local_268 = extraout_RDI;
  uStack_260 = extraout_RSI;
  mVar20 = app_internal_router_middleware___SlidingWindowLimiter__Limit(&local_378);
  cVar5 = mVar20.~r0;
  if (mVar20.~r1._7_8_ !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
                    /* Unresolved local var: string keyType@[???]
                       Unresolved local var: error err@[???] */
    local_459 = mVar20.~r0;
    local_428 = mVar20.~r1._7_8_;
    local_3b8 = CONCAT71((int7)((uint)extraout_RCX_01 >> 8),mVar20.~r1.data._7_1_);
    local_3e0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    local_218 = &string___String_type;
    psStack_210 = &gostr_images_limit_err;
    if (local_428 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_208 = (string *)0x0;
    }
    else {
      local_208 = (local_428->~r0).Message.array;
    }
    uStack_200 = local_3b8;
    local_1f8 = &string___String_type;
    psStack_1f0 = &gostr_limitKey_;
    val_00.len = local_448;
    val_00.str = local_3d0;
    local_1e8 = piVar12;
    pvStack_1e0 = (unsafe_Pointer)uVar13;
    pvStack_1e0 = runtime::runtime_convTstring(val_00);
    local_1e8 = &string___String_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_3e0);
    (*(code *)prStack0000000000000010[10]._type)(pvStack0000000000000018);
    cVar3.data = extraout_RBX_01;
    cVar3.tab = extraout_RAX_00;
    sVar19.len = local_448;
    sVar19.str = local_3d0;
    local_2f8 = extraout_RAX_00;
    local_2f0 = extraout_RBX_01;
    uStack_2e8 = extraout_RCX_02;
    local_2e0 = extraout_RDI_00;
    uStack_2d8 = extraout_RSI_00;
    local_2a8 = extraout_RAX_00;
    local_2a0 = extraout_RBX_01;
    uStack_298 = extraout_RCX_02;
    local_290 = extraout_RDI_00;
    uStack_288 = extraout_RSI_00;
    prVar9 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_Type
                       (local_378->cmdable,cVar3,sVar19);
    peVar1 = (prVar9->baseCmd).err.tab;
    psVar11 = (sdword *)(prVar9->val).str;
    iVar8 = (prVar9->val).len;
    if (peVar1 != (error_itab *)0x0) {
      c_03.data = pvStack0000000000000018;
      c_03.tab = prStack0000000000000010;
      local_458 = peVar1;
      local_450 = iVar8;
      local_408 = (prVar9->baseCmd).err.data;
      local_400 = psVar11;
      local_3e8 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_03);
      local_258 = &string___String_type;
      psStack_250 = &gostr_images_checking_key_type_error_;
      local_248 = (runtime__type *)0x0;
      if (local_458 != (error_itab *)0x0) {
        local_248 = local_458->_type;
      }
      pvStack_240 = local_408;
      local_238 = &string___String_type;
      psStack_230 = &gostr_keyType_;
      val_01.len = local_450;
      val_01.str = (char *)local_400;
      local_228 = piVar12;
      pvStack_220 = (unsafe_Pointer)uVar13;
      pvStack_220 = runtime::runtime_convTstring(val_01);
      local_228 = &string___String_type;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_3e8);
      psVar11 = local_400;
      iVar8 = local_450;
    }
    if ((iVar8 != 4) || ((*psVar11 != 0x656e6f6e && (*psVar11 != 0x7465737a)))) {
      local_390 = (*((self->cache).tab)->Client)((self->cache).data);
      (*(code *)prStack0000000000000010[10]._type)(pvStack0000000000000018);
      iStack_380 = local_448;
      local_388 = local_3d0;
      cVar4.data = extraout_RBX_02;
      cVar4.tab = extraout_RAX_01;
      _Var21.len = 1;
      _Var21.array = (string *)&local_388;
      _Var21.cap = 1;
      local_2f8 = extraout_RAX_01;
      local_2f0 = extraout_RBX_02;
      uStack_2e8 = extraout_RCX_03;
      local_2e0 = extraout_RDI_01;
      uStack_2d8 = extraout_RSI_01;
      local_2d0 = extraout_RAX_01;
      local_2c8 = extraout_RBX_02;
      uStack_2c0 = extraout_RCX_03;
      local_2b8 = extraout_RDI_01;
      uStack_2b0 = extraout_RSI_01;
      prVar10 = github.com/go-redis/redis/v8::github_com_go_redis_redis_v8_cmdable_Del
                          (local_390->cmdable,cVar4,_Var21);
      peVar1 = (prVar10->baseCmd).err.tab;
      if (peVar1 != (error_itab *)0x0) {
        c_04.data = pvStack0000000000000018;
        c_04.tab = prStack0000000000000010;
        local_430 = peVar1;
        local_3c0 = (prVar10->baseCmd).err.data;
        self_00 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
        local_318 = &string___String_type;
        psStack_310 = &gostr_images_deleting_key_error_;
        local_308 = (runtime__type *)0x0;
        if (local_430 != (error_itab *)0x0) {
          local_308 = local_430->_type;
        }
        pvStack_300 = local_3c0;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(self_00);
      }
    }
    cVar5 = local_459;
  }
  if (cVar5 == '\0') {
    mVar17.~r2 = (string)ZEXT816(0);
    mVar17.~r0 = 200;
    mVar17.~r1 = 0;
    return mVar17;
  }
  local_3f8 = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper;
  c_05.data = pvStack0000000000000018;
  c_05.tab = prStack0000000000000010;
  sVar15 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyNameString(c_05);
  sStack_1c0.len = (int)piVar12;
  sStack_1c0.str = (char *)uVar13;
  local_1d8 = 0x3ff0000000000000;
  puStack_1d0 = &DAT_01109c61;
  local_1c8 = 0x19;
  a0_00.len = 8;
  a0_00.str = 
  "ImgLimitref_promRef-Promtrace_idmessagesTRACE-IDaimembercolorfuldatasets\nsystem:%s %s:%d_logger_un-limit48828125infinitystrconv.parsing ParseIntsignal: truncatereadlinkunlinkatopenfdatFuncTypePANIC=%vscavengepollDescrwmutexWrwmutexRtraceBufdeadlockraceFinipanicnilcgocheckrunnable is not  pointer packed=BAD RANK status unknown(trigger= npages= nalloc= nfreed=) errno=[signal GODEBUG= newval= mcount= bytes, , errno=\n-----\n\n stack=[ minLC=  maxpc= \tstack=[ minutes etypes CurveID(DOWNGRD\x01DOWNGRD"
  ;
  puStack_1b0 = (undefined *)uVar13;
  local_1a8 = piVar12;
  uStack_1a0 = uVar13;
  sStack_1c0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,(string)sVar15);
  puStack_1b0 = &DAT_010e9952;
  local_1a8 = (internal_abi_Type *)0x3;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)local_3f8);
  c_06.data = pvStack0000000000000018;
  c_06.tab = prStack0000000000000010;
  local_3f0 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_06);
  c_07.data = pvStack0000000000000018;
  c_07.tab = prStack0000000000000010;
  sVar15 = app/internal/web/service/images_service/entity::
           app_internal_web_service_images_service_entity_GetImageType(c_07);
  local_410 = sVar15.len;
  local_398 = sVar15.str;
  val_02.len = local_448;
  val_02.str = local_3d0;
  local_358 = piVar12;
  pvStack_350 = (unsafe_Pointer)uVar13;
  local_348 = piVar12;
  pvStack_340 = (unsafe_Pointer)uVar13;
  pvStack_350 = runtime::runtime_convTstring(val_02);
  local_358 = &string___String_type;
  pvStack_340 = runtime::runtime_convT64(10000);
  local_348 = &int64___Int64_type;
  format.len = 0x39;
  format.str = " images hit minute req limit limitKey:%s imagesPerMin:%d,";
  a.len = 2;
  a.array = (any *)&local_358;
  a.cap = 2;
  sVar14 = fmt::fmt_Sprintf(format,a);
  local_418 = sVar14.len;
  local_3a0 = sVar14.str;
  val_03.len = local_410;
  val_03.str = (char *)local_398;
  local_338 = piVar12;
  pvStack_330 = (unsafe_Pointer)uVar13;
  local_328 = piVar12;
  pvStack_320 = (unsafe_Pointer)uVar13;
  pvStack_330 = runtime::runtime_convTstring(val_03);
  local_338 = &string___String_type;
  val_04.len = local_418;
  val_04.str = local_3a0;
  pvStack_320 = runtime::runtime_convTstring(val_04);
  local_328 = &string___String_type;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_3f0);
  mVar16.~r1 = 0x3ed;
  mVar16.~r0 = 0x1ad;
  mVar16.~r2.len = 0x28;
  mVar16.~r2.str = (uint8 *)s_api_key_0111f74f;
  return mVar16;
}

