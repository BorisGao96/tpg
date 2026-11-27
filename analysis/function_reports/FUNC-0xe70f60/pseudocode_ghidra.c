// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesInPaint  (FUNC-0xe70f60, entry 0xe70f60)


/* WARNING: Removing unreachable block (ram,0x00e71213) */
/* WARNING: Removing unreachable block (ram,0x00e713c4) */
/* WARNING: Removing unreachable block (ram,0x00e71136) */
/* WARNING: Removing unreachable block (ram,0x00e71063) */
/* WARNING: Removing unreachable block (ram,0x00e71303) */
/* WARNING: Removing unreachable block (ram,0x00e71dd9) */
/* WARNING: Removing unreachable block (ram,0x00e71258) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesInPaint(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3ba0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1962
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesInPaint(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesInPaint(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesInPaint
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
  app_internal_web_service_images_service_entity_ImagesInPaintParam *paVar11;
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
  multireturn_unsafe_Pointer_bool_ mVar40;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_600 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffa80;
  runtime_mapextra *in_stack_fffffffffffffa88;
  char *in_stack_fffffffffffffa90;
  int in_stack_fffffffffffffa98;
  undefined1 in_stack_fffffffffffffaa0 [128];
  undefined1 auStack_4de [230];
  runtime_itab *local_3f8;
  bytes_Buffer *pbStack_3f0;
  runtime_itab *local_3e8;
  bytes_Buffer *pbStack_3e0;
  int local_3d8;
  char *local_3d0;
  int local_3c8;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_3c0;
  undefined1 local_3b8 [12];
  uint32 uStack_3ac;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_3a8;
  runtime_mapextra *prStack_3a0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_398;
  runtime_mapextra *prStack_390;
  internal_abi_Type *local_388;
  string *local_380;
  internal_abi_Type *local_378;
  unsafe_Pointer local_370;
  internal_abi_Type *local_368;
  string *local_360;
  runtime__type *local_358;
  unsafe_Pointer local_350;
  internal_abi_Type *local_348;
  string *local_340;
  internal_abi_Type *local_338;
  unsafe_Pointer local_330;
  internal_abi_Type *local_328;
  string *local_320;
  internal_abi_Type *local_318;
  unsafe_Pointer local_310;
  internal_abi_Type *local_308;
  string *local_300;
  string *local_2f8;
  internal_abi_Type *local_2e8;
  string *local_2e0;
  internal_abi_Type *local_2d8;
  unsafe_Pointer local_2d0;
  char *local_2c8;
  undefined1 local_2c0 [64];
  string *local_280;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_240;
  undefined1 local_238 [40];
  undefined8 *local_210;
  int local_208;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1b8;
  runtime_mapextra *aprStack_1b0 [10];
  undefined1 local_160 [48];
  string local_130;
  char *local_120;
  int local_118;
  undefined8 local_100;
  undefined8 local_f8;
  undefined8 local_f0;
  string local_c8 [2];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_a0;
  runtime_mapextra *prStack_98;
  
  pvVar23 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar24 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesInPaintParam *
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
  while (auStack_4de + -0x22 <= CURRENT_G.stackguard0) {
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
    local_3f8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3f0 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3f8);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3e8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3e0 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3e8);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  paVar11 = runtime::runtime_newobject
                      (&app/internal/web/service/images_service/entity::
                        app_internal_web_service_images_service_entity_ImagesInPaintParam___Struct_type
                        .Type);
                    /* Unresolved local var: error err@[???] */
  auVar26 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesInPaintParam___Pointer_type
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
    local_3f8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3f0 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3f8);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3e8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3e0 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3e8);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar29 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_1b8 = pvVar23;
  aprStack_1b0[0] = prVar24;
  runtime::runtime_duffzero_00474382(aprStack_1b0);
  vVar2.data = in_stack_fffffffffffffa88;
  vVar2.tab = in_stack_fffffffffffffa80;
  sVar27.len = in_stack_fffffffffffffa98;
  sVar27.str = in_stack_fffffffffffffa90;
  pmVar13 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar27);
  local_1b8 = in_stack_fffffffffffffa80;
  runtime::runtime_duffcopy_004746d0(aprStack_1b0,auStackY_600 + 0x88);
  local_240 = local_1b8;
  runtime::runtime_duffcopy_004746d0(local_238,aprStack_1b0);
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
    puVar20 = local_210;
    while ((iVar8 < local_208 &&
           ((puVar20[1] != (paVar11->Model).len ||
            (cVar6 = runtime::runtime_memequal((paVar11->Model).str,*puVar20), cVar6 == '\0'))))) {
      puVar20 = puVar20 + 4;
      iVar8 = iVar8 + 1;
    }
    if (local_208 <= iVar8) {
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
                          .Type,&local_240);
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
    runtime::runtime_duffzero_0047438b(&local_348);
    local_328 = &string___String_type;
    local_320 = &gostr_admManageApi_GetKeyInfo_response;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
    local_310 = runtime::runtime_convTstring(sVar27);
    local_318 = &string___String_type;
    local_308 = &string___String_type;
    local_300 = &gostr_err;
    if (pmVar13 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_2f8 = (string *)0x0;
    }
    else {
      local_2f8 = (pmVar13->~r0).Message.array;
    }
    local_2e8 = &string___String_type;
    local_2e0 = &gostr_errCode;
    local_2d0 = runtime::runtime_convT64(val);
    local_2d8 = &int___Int_type;
    in_stack_fffffffffffffa90 = (char *)0x0;
    in_stack_fffffffffffffa80 = pvVar23;
    in_stack_fffffffffffffa88 = prVar24;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
  }
  local_2c8 = (paVar11->Model).str;
  runtime::runtime_duffcopy_004746d0(local_2c0,&(paVar11->Model).len);
                    /* Unresolved local var: map[string]bool s3Map@[???]
                       Unresolved local var: bool ok@[???] */
  if (local_280 != (string *)0x0) {
    local_3b8._0_8_ = pvVar23;
    unique0x100011c0 = prVar24;
    local_3a8 = pvVar23;
    prStack_3a0 = prVar24;
    local_398 = pvVar23;
    prStack_390 = prVar24;
    local_a0 = pvVar23;
    prStack_98 = prVar24;
    runtime::runtime_duffzero_00474379(local_c8);
    local_3a8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&local_a0;
    uVar7 = runtime::runtime_fastrand();
    uStack_3ac = uVar7;
    sVar28.len = 8;
    sVar28.str = "aimember";
    puVar14 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_3b8,sVar28);
    *puVar14 = 1;
    s.len = 5;
    s.str = "zhitu";
    puVar14 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_3b8,s);
    *puVar14 = 1;
    mVar40 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_3b8,*local_280);
    if (mVar40.~r1 == false) {
      bVar5 = true;
      iVar8 = 0x12;
      pcVar21 = s_src_s3_01100a59;
      goto LAB_00e718a5;
    }
  }
  bVar5 = false;
  iVar8 = 0;
  pcVar21 = (char *)0x0;
LAB_00e718a5:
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
  runtime::runtime_duffzero_00474379(local_160);
  local_120 = (paVar11->Model).str;
  local_118 = (paVar11->Model).len;
  local_100 = 1;
  local_f0 = 0x200;
  local_f8 = 0x200;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_c8[0] = sVar30;
  local_130 = sVar29;
  runtime::runtime_duffcopy_004746c2(auStackY_600 + 0x80,&local_130);
  vVar3.data = in_stack_fffffffffffffa88;
  vVar3.tab = in_stack_fffffffffffffa80;
  aVar4.KeyVal.len = in_stack_fffffffffffffa98;
  aVar4.KeyVal.str = in_stack_fffffffffffffa90;
  aVar4.Model.str = (char *)in_stack_fffffffffffffaa0._0_8_;
  aVar4.Model.len = in_stack_fffffffffffffaa0._8_8_;
  aVar4.UseTokensReq = in_stack_fffffffffffffaa0._16_8_;
  aVar4.UseTokensRep = in_stack_fffffffffffffaa0._24_8_;
  aVar4.Images = in_stack_fffffffffffffaa0._32_8_;
  aVar4.ImgW = in_stack_fffffffffffffaa0._40_8_;
  aVar4.ImgH = in_stack_fffffffffffffaa0._48_8_;
  aVar4.ReqId.str = (char *)in_stack_fffffffffffffaa0._56_8_;
  aVar4.ReqId.len = in_stack_fffffffffffffaa0._64_8_;
  aVar4.UserId.str = (char *)in_stack_fffffffffffffaa0._72_8_;
  aVar4.UserId.len = in_stack_fffffffffffffaa0._80_8_;
  aVar4.Action.str = (char *)in_stack_fffffffffffffaa0._88_8_;
  aVar4.Action.len = in_stack_fffffffffffffaa0._96_8_;
  aVar4.Quality.str = (char *)in_stack_fffffffffffffaa0._104_8_;
  aVar4.Quality.len = in_stack_fffffffffffffaa0._112_8_;
  aVar4.OrgId = in_stack_fffffffffffffaa0._120_8_;
  mVar39 = (*pPVar1)(self_00,vVar3,aVar4);
  local_350 = mVar39.~r1.data;
  peVar22 = mVar39.~r1.tab;
  local_3c0.Pid = mVar39.~r0.Data.Pid;
  local_3c8 = mVar39.~r0.Message.len;
  local_3d0 = mVar39.~r0.Message.str;
  local_3d8 = mVar39.~r0.Errno;
  if (peVar22 == (error_itab *)0x0) {
    if (local_3d8 == 0x7598) {
      psVar15 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar34.~r1 = 0x3ec;
      mVar34.~r0 = 0x191;
      mVar34.~r2 = *psVar15;
      return mVar34;
    }
    if (local_3d8 == 0x7597) {
      psVar15 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar33.~r1 = 0x3ee;
      mVar33.~r0 = 0x191;
      mVar33.~r2 = *psVar15;
      return mVar33;
    }
    pvVar10 = runtime::runtime_convT64(local_3c0.Pid);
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
                          .Type,&local_3d8);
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
    runtime::runtime_duffzero_0047438b(&local_3a8);
    local_388 = &string___String_type;
    local_380 = &gostr_admManageApi_PreReportUse_respon;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
    local_370 = runtime::runtime_convTstring(sVar27);
    local_378 = &string___String_type;
    local_368 = &string___String_type;
    local_360 = &gostr_err;
    if (peVar22 == (error_itab *)0x0) {
      local_358 = (runtime__type *)0x0;
    }
    else {
      local_358 = peVar22->_type;
    }
    local_348 = &string___String_type;
    local_340 = &gostr_errCode;
    local_330 = runtime::runtime_convT64(mVar39.~r2);
    local_338 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
  }
  mVar35.~r2 = (string)ZEXT816(0);
  mVar35.~r0 = 200;
  mVar35.~r1 = 0;
  return mVar35;
}

