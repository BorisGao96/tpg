// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesColor  (FUNC-0xe75d80, entry 0xe75d80)


/* WARNING: Removing unreachable block (ram,0x00e76033) */
/* WARNING: Removing unreachable block (ram,0x00e761e4) */
/* WARNING: Removing unreachable block (ram,0x00e75f56) */
/* WARNING: Removing unreachable block (ram,0x00e75e83) */
/* WARNING: Removing unreachable block (ram,0x00e76123) */
/* WARNING: Removing unreachable block (ram,0x00e76d39) */
/* WARNING: Removing unreachable block (ram,0x00e76078) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesColor(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3db0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2400
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesColor(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesColor(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesColor
          (app_internal_router_middleware_middleware *self)

{
  void *self_00;
  PreReportUse *pPVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar4;
  bool bVar5;
  char cVar6;
  uint32 uVar7;
  int iVar8;
  bytes_Buffer *pbVar9;
  unsafe_Pointer pvVar10;
  app_internal_web_service_images_service_entity_ImagesColorParam *paVar11;
  interface___ (*paiVar12) [2];
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar13;
  undefined1 *puVar14;
  string *psVar15;
  go_uber_org_zap_SugaredLogger *pgVar16;
  interface___ (*paiVar17) [1];
  void *in_RCX;
  int iVar18;
  runtime_itab *prVar19;
  uint64 val;
  undefined8 *puVar20;
  runtime_itab *in_RBX;
  char *pcVar21;
  error_itab *extraout_RDI;
  error_itab *peVar22;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar23;
  runtime_mapextra *prVar24;
  io_Reader r;
  runtime_iface rVar25;
  undefined1 auVar26 [16];
  string sVar27;
  string sVar28;
  string sVar29;
  any v;
  string sVar30;
  any v_00;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn_int_int_string_ mVar34;
  multireturn_int_int_string_ mVar35;
  multireturn_int_int_string_ mVar36;
  multireturn_int_int_string_ mVar37;
  multireturn___byte_error_ mVar38;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar39;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string s;
  string s_00;
  multireturn_unsafe_Pointer_bool_ mVar40;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_6c8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffff9b8;
  runtime_mapextra *in_stack_fffffffffffff9c0;
  char *in_stack_fffffffffffff9c8;
  int in_stack_fffffffffffff9d0;
  undefined1 in_stack_fffffffffffff9d8 [128];
  undefined1 auStack_5a6 [230];
  runtime_itab *local_4c0;
  bytes_Buffer *pbStack_4b8;
  runtime_itab *local_4b0;
  bytes_Buffer *pbStack_4a8;
  int local_4a0;
  char *local_498;
  int local_490;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_488;
  undefined1 local_480 [12];
  uint32 uStack_474;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_470;
  runtime_mapextra *prStack_468;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_460;
  runtime_mapextra *prStack_458;
  undefined1 local_450 [12];
  uint32 uStack_444;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_440;
  runtime_mapextra *prStack_438;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_430;
  runtime_mapextra *prStack_428;
  internal_abi_Type *local_420;
  string *local_418;
  internal_abi_Type *local_410;
  unsafe_Pointer local_408;
  internal_abi_Type *local_400;
  string *local_3f8;
  runtime__type *local_3f0;
  unsafe_Pointer local_3e8;
  internal_abi_Type *local_3e0;
  string *local_3d8;
  internal_abi_Type *local_3d0;
  unsafe_Pointer local_3c8;
  internal_abi_Type *local_3c0;
  string *local_3b8;
  internal_abi_Type *local_3b0;
  unsafe_Pointer local_3a8;
  internal_abi_Type *local_3a0;
  string *local_398;
  string *local_390;
  internal_abi_Type *local_380;
  string *local_378;
  internal_abi_Type *local_370;
  unsafe_Pointer local_368;
  char *local_360;
  undefined1 local_358 [32];
  string *local_338;
  string *local_328;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_2d8;
  undefined1 local_2d0 [40];
  undefined8 *local_2a8;
  int local_2a0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_250;
  runtime_mapextra *aprStack_248 [10];
  undefined1 local_1f8 [48];
  string local_1c8;
  int *local_1b8;
  int local_1b0;
  undefined8 local_198;
  undefined8 local_190;
  undefined8 local_188;
  string local_160 [2];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_138;
  runtime_mapextra *prStack_130;
  undefined1 local_c8 [40];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_a0;
  runtime_mapextra *prStack_98;
  
  pvVar23 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar24 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesColorParam *
                       &reply@[???]
                       Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
                       preReportParam@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
                       preReportRet@[???]
                       Unresolved local var: uint8 * ~R1.ptr@[???]
                       Unresolved local var: int ~R1.len@[???] */
  while (auStack_5a6 + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar8 + 0x40) == 0) {
    iVar18 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar22 = extraout_RDI;
  }
  else {
    iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar10 = *(unsafe_Pointer *)(iVar8 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar8 + 0x40));
    r.data = pvVar10;
    mVar38 = io::io_ReadAll(r);
    peVar22 = mVar38.~r1.tab;
    iVar18 = mVar38.~r0.cap;
    r.data = mVar38.~r0.len;
    r.tab = mVar38.~r0.array;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar18,peVar22);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = r.data;
  (pbVar9->buf).cap = iVar18;
  (pbVar9->buf).array = r.tab;
  rVar25.data = pbVar9;
  rVar25.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar25 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar25);
  if (rVar25.tab == (runtime_itab *)0x0) {
    local_4c0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_4b8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_4c0);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_4b0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_4a8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_4b0);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  paVar11 = runtime::runtime_newobject
                      (&app/internal/web/service/images_service/entity::
                        app_internal_web_service_images_service_entity_ImagesColorParam___Struct_type
                        .Type);
                    /* Unresolved local var: error err@[???] */
  auVar26 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesColorParam___Pointer_type
                       ,paVar11);
  if (auVar26._0_8_ != 0) {
    sVar27 = (string)(**(code **)(auVar26._0_8_ + 0x18))(auVar26._8_8_);
    sVar28 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar12 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar10 = runtime::runtime_convTstring(sVar27);
    (*paiVar12)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar12)[0].data = pvVar10;
    pvVar10 = runtime::runtime_convTstring(sVar28);
    (*paiVar12)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar12)[1].data = pvVar10;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar12;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar31.~r1 = 0x3e9;
    mVar31.~r0 = 400;
    mVar31.~r2.len = 0x24;
    mVar31.~r2.str = (uint8 *)s__011199dc;
    return mVar31;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = r.data;
  (pbVar9->buf).cap = iVar18;
  (pbVar9->buf).array = r.tab;
  i.data = pbVar9;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar25 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar25.tab == (runtime_itab *)0x0) {
    local_4c0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_4b8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_4c0);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_4b0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_4a8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_4b0);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar29 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_250 = pvVar23;
  aprStack_248[0] = prVar24;
  runtime::runtime_duffzero_00474382(aprStack_248);
  vVar2.data = in_stack_fffffffffffff9c0;
  vVar2.tab = in_stack_fffffffffffff9b8;
  sVar27.len = in_stack_fffffffffffff9d0;
  sVar27.str = in_stack_fffffffffffff9c8;
  pmVar13 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar27);
  local_250 = in_stack_fffffffffffff9b8;
  runtime::runtime_duffcopy_004746d0(aprStack_248,auStackY_6c8 + 0x88);
  local_2d8 = local_250;
  runtime::runtime_duffcopy_004746d0(local_2d0,aprStack_248);
  if (pmVar13 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (paVar11->SafetyChecker != (bool *)0x0) {
      paiVar12 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar12)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar12)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[1].data = &gostr_safety_checker;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar12;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
      mVar32.~r1 = 0x3e9;
      mVar32.~r0 = 400;
      mVar32.~r2.len = 0x1a;
      mVar32.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar32;
    }
    iVar8 = 0;
    puVar20 = local_2a8;
    while ((iVar8 < local_2a0 &&
           ((puVar20[1] != (paVar11->Model).len ||
            (cVar6 = runtime::runtime_memequal((paVar11->Model).str,*puVar20), cVar6 == '\0'))))) {
      puVar20 = puVar20 + 4;
      iVar8 = iVar8 + 1;
    }
    if (local_2a0 <= iVar8) {
      paiVar12 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar12)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[0].data = &gostr_check_param_model_not_allow_;
      pvVar10 = runtime::runtime_convTstring(paVar11->Model);
      (*paiVar12)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[1].data = pvVar10;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar12;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar37.~r1 = 0x3e9;
      mVar37.~r0 = 400;
      mVar37.~r2.len = 0x20;
      mVar37.~r2.str = (uint8 *)s_model_011139c5;
      return mVar37;
    }
  }
  else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar10 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                          .Type,&local_2d8);
    v.data = pvVar10;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar38 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar16 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_3e0);
    local_3c0 = &string___String_type;
    local_3b8 = &gostr_admManageApi_GetKeyInfo_response;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
    local_3a8 = runtime::runtime_convTstring(sVar27);
    local_3b0 = &string___String_type;
    local_3a0 = &string___String_type;
    local_398 = &gostr_err;
    if (pmVar13 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_390 = (string *)0x0;
    }
    else {
      local_390 = (pmVar13->~r0).Message.array;
    }
    local_380 = &string___String_type;
    local_378 = &gostr_errCode;
    local_368 = runtime::runtime_convT64(val);
    local_370 = &int___Int_type;
    in_stack_fffffffffffff9c8 = (char *)0x0;
    in_stack_fffffffffffff9b8 = pvVar23;
    in_stack_fffffffffffff9c0 = prVar24;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
  }
  local_360 = (paVar11->Model).str;
  runtime::runtime_duffcopy_004746d0(local_358,&(paVar11->Model).len);
                    /* Unresolved local var: map[string]bool m@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: map[string]bool applyTypeMap@[???] */
  if (local_338 != (string *)0x0) {
    local_450._0_8_ = pvVar23;
    unique0x100012bf = prVar24;
    local_440 = pvVar23;
    prStack_438 = prVar24;
    local_430 = pvVar23;
    prStack_428 = prVar24;
    local_a0 = pvVar23;
    prStack_98 = prVar24;
    runtime::runtime_duffzero_00474379(local_c8);
    local_440 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&local_a0;
    uVar7 = runtime::runtime_fastrand();
    uStack_444 = uVar7;
    sVar28.len = 4;
    sVar28.str = "real";
    puVar14 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_450,sVar28);
    *puVar14 = 1;
    s.len = 8;
    s.str = "colorful";
    puVar14 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_450,s);
    *puVar14 = 1;
    mVar40 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_450,*local_338);
    if (mVar40.~r1 == false) {
      bVar5 = true;
      iVar8 = 0x16;
      pcVar21 = &DAT_01105d1a;
      goto LAB_00e767c0;
    }
  }
  if (local_328 != (string *)0x0) {
    local_480._0_8_ = pvVar23;
    unique0x1000128f = prVar24;
    local_470 = pvVar23;
    prStack_468 = prVar24;
    local_460 = pvVar23;
    prStack_458 = prVar24;
    local_138 = pvVar23;
    prStack_130 = prVar24;
    runtime::runtime_duffzero_00474379(local_160);
    local_470 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&local_138;
    uVar7 = runtime::runtime_fastrand();
    uStack_474 = uVar7;
    s_00.len = 6;
    s_00.str = "noface";
    puVar14 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_480,s_00);
    *puVar14 = 1;
    mVar40 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_480,*local_328);
    if (mVar40.~r1 == false) {
      bVar5 = true;
      iVar8 = 0x16;
      pcVar21 = s_apply_type_01105d30;
      goto LAB_00e767c0;
    }
  }
  bVar5 = false;
  iVar8 = 0;
  pcVar21 = (char *)0x0;
LAB_00e767c0:
  if (bVar5) {
    paiVar17 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar17)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar17)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar17;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar36.~r1 = 0x3e9;
    mVar36.~r0 = 400;
    mVar36.~r2.len = iVar8;
    mVar36.~r2.str = (uint8 *)pcVar21;
    return mVar36;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar30 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_1f8);
  local_1b8 = (int *)(paVar11->Model).str;
  local_1b0 = (paVar11->Model).len;
  local_198 = 1;
  local_188 = 0x200;
  local_190 = 0x200;
  if ((((local_1b0 == 0xb) && (*local_1b8 == 0x30535f5643303633)) && ((short)local_1b8[1] == 0x565f)
      ) && (*(char *)((int)local_1b8 + 10) == '5')) {
    local_1b8 = (int *)&DAT_010f8d21;
    local_1b0 = 0xb;
  }
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_160[0] = sVar30;
  local_1c8 = sVar29;
  runtime::runtime_duffcopy_004746c2(auStackY_6c8 + 0x80,&local_1c8);
  vVar3.data = in_stack_fffffffffffff9c0;
  vVar3.tab = in_stack_fffffffffffff9b8;
  aVar4.KeyVal.len = in_stack_fffffffffffff9d0;
  aVar4.KeyVal.str = in_stack_fffffffffffff9c8;
  aVar4.Model.str = (char *)in_stack_fffffffffffff9d8._0_8_;
  aVar4.Model.len = in_stack_fffffffffffff9d8._8_8_;
  aVar4.UseTokensReq = in_stack_fffffffffffff9d8._16_8_;
  aVar4.UseTokensRep = in_stack_fffffffffffff9d8._24_8_;
  aVar4.Images = in_stack_fffffffffffff9d8._32_8_;
  aVar4.ImgW = in_stack_fffffffffffff9d8._40_8_;
  aVar4.ImgH = in_stack_fffffffffffff9d8._48_8_;
  aVar4.ReqId.str = (char *)in_stack_fffffffffffff9d8._56_8_;
  aVar4.ReqId.len = in_stack_fffffffffffff9d8._64_8_;
  aVar4.UserId.str = (char *)in_stack_fffffffffffff9d8._72_8_;
  aVar4.UserId.len = in_stack_fffffffffffff9d8._80_8_;
  aVar4.Action.str = (char *)in_stack_fffffffffffff9d8._88_8_;
  aVar4.Action.len = in_stack_fffffffffffff9d8._96_8_;
  aVar4.Quality.str = (char *)in_stack_fffffffffffff9d8._104_8_;
  aVar4.Quality.len = in_stack_fffffffffffff9d8._112_8_;
  aVar4.OrgId = in_stack_fffffffffffff9d8._120_8_;
  mVar39 = (*pPVar1)(self_00,vVar3,aVar4);
  local_3e8 = mVar39.~r1.data;
  peVar22 = mVar39.~r1.tab;
  local_488.Pid = mVar39.~r0.Data.Pid;
  local_490 = mVar39.~r0.Message.len;
  local_498 = mVar39.~r0.Message.str;
  local_4a0 = mVar39.~r0.Errno;
  if (peVar22 == (error_itab *)0x0) {
    if (local_4a0 == 0x7598) {
      psVar15 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar34.~r1 = 0x3ec;
      mVar34.~r0 = 0x191;
      mVar34.~r2 = *psVar15;
      return mVar34;
    }
    if (local_4a0 == 0x7597) {
      psVar15 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar33.~r1 = 0x3ee;
      mVar33.~r0 = 0x191;
      mVar33.~r2 = *psVar15;
      return mVar33;
    }
    pvVar10 = runtime::runtime_convT64(local_488.Pid);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar10);
  }
  else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar10 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
                          .Type,&local_4a0);
    v_00.data = pvVar10;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar38 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar16 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_440);
    local_420 = &string___String_type;
    local_418 = &gostr_admManageApi_PreReportUse_respon;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
    local_408 = runtime::runtime_convTstring(sVar27);
    local_410 = &string___String_type;
    local_400 = &string___String_type;
    local_3f8 = &gostr_err;
    if (peVar22 == (error_itab *)0x0) {
      local_3f0 = (runtime__type *)0x0;
    }
    else {
      local_3f0 = peVar22->_type;
    }
    local_3e0 = &string___String_type;
    local_3d8 = &gostr_errCode;
    local_3c8 = runtime::runtime_convT64(mVar39.~r2);
    local_3d0 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
  }
  mVar35.~r2 = (string)ZEXT816(0);
  mVar35.~r0 = 200;
  mVar35.~r1 = 0;
  return mVar35;
}

