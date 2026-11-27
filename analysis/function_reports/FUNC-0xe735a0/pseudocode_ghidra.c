// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesSamClickMatting  (FUNC-0xe735a0, entry 0xe735a0)


/* WARNING: Removing unreachable block (ram,0x00e73853) */
/* WARNING: Removing unreachable block (ram,0x00e73a04) */
/* WARNING: Removing unreachable block (ram,0x00e73776) */
/* WARNING: Removing unreachable block (ram,0x00e736a3) */
/* WARNING: Removing unreachable block (ram,0x00e73943) */
/* WARNING: Removing unreachable block (ram,0x00e74419) */
/* WARNING: Removing unreachable block (ram,0x00e73898) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesSamClickMatting(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3ca8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2179
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesSamClickMatting(8, struct? {8,
   8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesSamClickMatting(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesSamClickMatting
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
  app_internal_web_service_images_service_entity_ImagesSamClickMattingParam *paVar11;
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
  undefined1 auStackY_698 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffff9e8;
  runtime_mapextra *in_stack_fffffffffffff9f0;
  char *in_stack_fffffffffffff9f8;
  int in_stack_fffffffffffffa00;
  undefined1 in_stack_fffffffffffffa08 [128];
  undefined1 auStack_576 [254];
  runtime_itab *local_478;
  bytes_Buffer *pbStack_470;
  runtime_itab *local_468;
  bytes_Buffer *pbStack_460;
  int local_458;
  char *local_450;
  int local_448;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_440;
  undefined1 local_438 [12];
  uint32 uStack_42c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_428;
  runtime_mapextra *prStack_420;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_418;
  runtime_mapextra *prStack_410;
  internal_abi_Type *local_408;
  string *local_400;
  internal_abi_Type *local_3f8;
  unsafe_Pointer local_3f0;
  internal_abi_Type *local_3e8;
  string *local_3e0;
  runtime__type *local_3d8;
  unsafe_Pointer local_3d0;
  internal_abi_Type *local_3c8;
  string *local_3c0;
  internal_abi_Type *local_3b8;
  unsafe_Pointer local_3b0;
  internal_abi_Type *local_3a8;
  string *local_3a0;
  internal_abi_Type *local_398;
  unsafe_Pointer local_390;
  internal_abi_Type *local_388;
  string *local_380;
  string *local_378;
  internal_abi_Type *local_368;
  string *local_360;
  internal_abi_Type *local_358;
  unsafe_Pointer local_350;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_348;
  undefined1 local_340 [40];
  undefined8 *local_318;
  int local_310;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_2c0;
  runtime_mapextra *aprStack_2b8 [10];
  undefined1 local_268 [48];
  string local_238;
  char *local_228;
  int local_220;
  undefined8 local_208;
  undefined8 local_200;
  undefined8 local_1f8;
  string local_1d0 [2];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1a8;
  runtime_mapextra *prStack_1a0;
  char *local_110;
  undefined1 local_108 [168];
  string *local_60;
  
  pvVar23 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar24 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesSamClickMattingParam *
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
                       Unresolved local var: uint8 * ~R1.ptr@[???]
                       Unresolved local var: int ~R1.len@[???] */
  while (auStack_576 + -0x22 <= CURRENT_G.stackguard0) {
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
    local_478 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_470 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_478);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_468 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_460 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_468);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  paVar11 = runtime::runtime_newobject
                      (&app/internal/web/service/images_service/entity::
                        app_internal_web_service_images_service_entity_ImagesSamClickMattingParam___Struct_type
                        .Type);
                    /* Unresolved local var: error err@[???] */
  auVar26 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesSamClickMattingParam___Pointer_type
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
    local_478 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_470 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_478);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_468 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_460 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_468);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar29 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_2c0 = pvVar23;
  aprStack_2b8[0] = prVar24;
  runtime::runtime_duffzero_00474382(aprStack_2b8);
  vVar2.data = in_stack_fffffffffffff9f0;
  vVar2.tab = in_stack_fffffffffffff9e8;
  sVar27.len = in_stack_fffffffffffffa00;
  sVar27.str = in_stack_fffffffffffff9f8;
  pmVar13 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar27);
  local_2c0 = in_stack_fffffffffffff9e8;
  runtime::runtime_duffcopy_004746d0(aprStack_2b8,auStackY_698 + 0x88);
  local_348 = local_2c0;
  runtime::runtime_duffcopy_004746d0(local_340,aprStack_2b8);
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
    puVar20 = local_318;
    while ((iVar8 < local_310 &&
           ((puVar20[1] != (paVar11->Model).len ||
            (cVar6 = runtime::runtime_memequal((paVar11->Model).str,*puVar20), cVar6 == '\0'))))) {
      puVar20 = puVar20 + 4;
      iVar8 = iVar8 + 1;
    }
    if (local_310 <= iVar8) {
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
                          .Type,&local_348);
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
    runtime::runtime_duffzero_0047438b(&local_3c8);
    local_3a8 = &string___String_type;
    local_3a0 = &gostr_admManageApi_GetKeyInfo_response;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
    local_390 = runtime::runtime_convTstring(sVar27);
    local_398 = &string___String_type;
    local_388 = &string___String_type;
    local_380 = &gostr_err;
    if (pmVar13 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_378 = (string *)0x0;
    }
    else {
      local_378 = (pmVar13->~r0).Message.array;
    }
    local_368 = &string___String_type;
    local_360 = &gostr_errCode;
    local_350 = runtime::runtime_convT64(val);
    local_358 = &int___Int_type;
    in_stack_fffffffffffff9f8 = (char *)0x0;
    in_stack_fffffffffffff9e8 = pvVar23;
    in_stack_fffffffffffff9f0 = prVar24;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
  }
  local_110 = (paVar11->Model).str;
  runtime::runtime_duffcopy_00474660(local_108,&(paVar11->Model).len);
                    /* Unresolved local var: map[string]bool m@[???]
                       Unresolved local var: bool ok@[???] */
  if (local_60 != (string *)0x0) {
    local_438._0_8_ = pvVar23;
    unique0x100011ca = prVar24;
    local_428 = pvVar23;
    prStack_420 = prVar24;
    local_418 = pvVar23;
    prStack_410 = prVar24;
    local_1a8 = pvVar23;
    prStack_1a0 = prVar24;
    runtime::runtime_duffzero_00474379(local_1d0);
    local_428 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&local_1a8;
    uVar7 = runtime::runtime_fastrand();
    uStack_42c = uVar7;
    sVar28.len = 0xe;
    sVar28.str = "matting_result";
    puVar14 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_438,sVar28);
    *puVar14 = 1;
    s.len = 0x17;
    s.str = "matting_result_contours";
    puVar14 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_438,s);
    *puVar14 = 1;
    mVar40 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_438,*local_60);
    if (mVar40.~r1 == false) {
      bVar5 = true;
      iVar8 = 0x19;
      pcVar21 = s_output_format_01109cc5;
      goto LAB_00e73ee5;
    }
  }
  bVar5 = false;
  iVar8 = 0;
  pcVar21 = (char *)0x0;
LAB_00e73ee5:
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
  if (paVar11->ClickFinish != false) {
    c_03.data = pvStack0000000000000018;
    c_03.tab = prStack0000000000000010;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: int samples@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
                       preReportParam@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
                       preReportRet@[???] */
    sVar30 = app/internal/web/repository/api_repo/adm_manage_api_repo::
             app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
    runtime::runtime_duffzero_00474379(local_268);
    local_228 = (paVar11->Model).str;
    local_220 = (paVar11->Model).len;
    local_208 = 1;
    local_1f8 = 0x200;
    local_200 = 0x200;
    self_00 = (self->admManageApi).data;
    pPVar1 = ((self->admManageApi).tab)->PreReportUse;
    local_1d0[0] = sVar30;
    local_238 = sVar29;
    runtime::runtime_duffcopy_004746c2(auStackY_698 + 0x80,&local_238);
    vVar3.data = in_stack_fffffffffffff9f0;
    vVar3.tab = in_stack_fffffffffffff9e8;
    aVar4.KeyVal.len = in_stack_fffffffffffffa00;
    aVar4.KeyVal.str = in_stack_fffffffffffff9f8;
    aVar4.Model.str = (char *)in_stack_fffffffffffffa08._0_8_;
    aVar4.Model.len = in_stack_fffffffffffffa08._8_8_;
    aVar4.UseTokensReq = in_stack_fffffffffffffa08._16_8_;
    aVar4.UseTokensRep = in_stack_fffffffffffffa08._24_8_;
    aVar4.Images = in_stack_fffffffffffffa08._32_8_;
    aVar4.ImgW = in_stack_fffffffffffffa08._40_8_;
    aVar4.ImgH = in_stack_fffffffffffffa08._48_8_;
    aVar4.ReqId.str = (char *)in_stack_fffffffffffffa08._56_8_;
    aVar4.ReqId.len = in_stack_fffffffffffffa08._64_8_;
    aVar4.UserId.str = (char *)in_stack_fffffffffffffa08._72_8_;
    aVar4.UserId.len = in_stack_fffffffffffffa08._80_8_;
    aVar4.Action.str = (char *)in_stack_fffffffffffffa08._88_8_;
    aVar4.Action.len = in_stack_fffffffffffffa08._96_8_;
    aVar4.Quality.str = (char *)in_stack_fffffffffffffa08._104_8_;
    aVar4.Quality.len = in_stack_fffffffffffffa08._112_8_;
    aVar4.OrgId = in_stack_fffffffffffffa08._120_8_;
    mVar39 = (*pPVar1)(self_00,vVar3,aVar4);
    local_3d0 = mVar39.~r1.data;
    peVar22 = mVar39.~r1.tab;
    local_440.Pid = mVar39.~r0.Data.Pid;
    local_448 = mVar39.~r0.Message.len;
    local_450 = mVar39.~r0.Message.str;
    local_458 = mVar39.~r0.Errno;
    if (peVar22 == (error_itab *)0x0) {
      if (local_458 == 0x7598) {
        psVar15 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,0x3ec);
        mVar34.~r1 = 0x3ec;
        mVar34.~r0 = 0x191;
        mVar34.~r2 = *psVar15;
        return mVar34;
      }
      if (local_458 == 0x7597) {
        psVar15 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,0x3ee);
        mVar33.~r1 = 0x3ee;
        mVar33.~r0 = 0x191;
        mVar33.~r2 = *psVar15;
        return mVar33;
      }
      pvVar10 = runtime::runtime_convT64(local_440.Pid);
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
                            .Type,&local_458);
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
      runtime::runtime_duffzero_0047438b(&local_428);
      local_408 = &string___String_type;
      local_400 = &gostr_admManageApi_PreReportUse_respon;
      sVar27 = runtime::runtime_slicebytetostring
                         ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
      local_3f0 = runtime::runtime_convTstring(sVar27);
      local_3f8 = &string___String_type;
      local_3e8 = &string___String_type;
      local_3e0 = &gostr_err;
      if (peVar22 == (error_itab *)0x0) {
        local_3d8 = (runtime__type *)0x0;
      }
      else {
        local_3d8 = peVar22->_type;
      }
      local_3c8 = &string___String_type;
      local_3c0 = &gostr_errCode;
      local_3b0 = runtime::runtime_convT64(mVar39.~r2);
      local_3b8 = &int___Int_type;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
    }
  }
  mVar35.~r2 = (string)ZEXT816(0);
  mVar35.~r0 = 200;
  mVar35.~r1 = 0;
  return mVar35;
}

