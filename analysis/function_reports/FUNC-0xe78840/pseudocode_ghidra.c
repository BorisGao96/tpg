// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesOcrTable  (FUNC-0xe78840, entry 0xe78840)


/* WARNING: Removing unreachable block (ram,0x00e78af3) */
/* WARNING: Removing unreachable block (ram,0x00e78ca4) */
/* WARNING: Removing unreachable block (ram,0x00e78a16) */
/* WARNING: Removing unreachable block (ram,0x00e78943) */
/* WARNING: Removing unreachable block (ram,0x00e78be3) */
/* WARNING: Removing unreachable block (ram,0x00e79679) */
/* WARNING: Removing unreachable block (ram,0x00e78b38) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesOcrTable(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3eb8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2653
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesOcrTable(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesOcrTable(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesOcrTable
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
  app_internal_web_service_images_service_entity_ImagesOcrTableParam *src;
  interface___ (*paiVar11) [2];
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar12;
  undefined1 *puVar13;
  string *psVar14;
  go_uber_org_zap_SugaredLogger *pgVar15;
  interface___ (*paiVar16) [1];
  void *in_RCX;
  int iVar17;
  runtime_itab *prVar18;
  uint64 val;
  char *pcVar19;
  undefined8 *puVar20;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar21;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar22;
  runtime_mapextra *prVar23;
  io_Reader r;
  runtime_iface rVar24;
  undefined1 auVar25 [16];
  string sVar26;
  string sVar27;
  string sVar28;
  any v;
  string sVar29;
  any v_00;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn_int_int_string_ mVar34;
  multireturn_int_int_string_ mVar35;
  multireturn_int_int_string_ mVar36;
  multireturn___byte_error_ mVar37;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar38;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string s;
  multireturn_unsafe_Pointer_bool_ mVar39;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_5e8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffa98;
  runtime_mapextra *in_stack_fffffffffffffaa0;
  char *in_stack_fffffffffffffaa8;
  int in_stack_fffffffffffffab0;
  undefined1 in_stack_fffffffffffffab8 [128];
  undefined1 auStack_4c6 [230];
  runtime_itab *local_3e0;
  bytes_Buffer *pbStack_3d8;
  runtime_itab *local_3d0;
  bytes_Buffer *pbStack_3c8;
  int local_3c0;
  char *local_3b8;
  int local_3b0;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_3a8;
  undefined1 local_3a0 [12];
  uint32 uStack_394;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_390;
  runtime_mapextra *prStack_388;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_380;
  runtime_mapextra *prStack_378;
  internal_abi_Type *local_370;
  string *local_368;
  internal_abi_Type *local_360;
  unsafe_Pointer local_358;
  internal_abi_Type *local_350;
  string *local_348;
  runtime__type *local_340;
  unsafe_Pointer local_338;
  internal_abi_Type *local_330;
  string *local_328;
  internal_abi_Type *local_320;
  unsafe_Pointer local_318;
  internal_abi_Type *local_310;
  string *local_308;
  internal_abi_Type *local_300;
  unsafe_Pointer local_2f8;
  internal_abi_Type *local_2f0;
  string *local_2e8;
  string *local_2e0;
  internal_abi_Type *local_2d0;
  string *local_2c8;
  internal_abi_Type *local_2c0;
  unsafe_Pointer local_2b8;
  undefined1 local_2b0 [40];
  string *local_288;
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
  
  pvVar22 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar23 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesOcrTableParam *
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
  while (auStack_4c6 + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar8 + 0x40) == 0) {
    iVar17 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar21 = extraout_RDI;
  }
  else {
    iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar10 = *(unsafe_Pointer *)(iVar8 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar8 + 0x40));
    r.data = pvVar10;
    mVar37 = io::io_ReadAll(r);
    peVar21 = mVar37.~r1.tab;
    iVar17 = mVar37.~r0.cap;
    r.data = mVar37.~r0.len;
    r.tab = mVar37.~r0.array;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar17,peVar21);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = r.data;
  (pbVar9->buf).cap = iVar17;
  (pbVar9->buf).array = r.tab;
  rVar24.data = pbVar9;
  rVar24.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar24 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar24);
  if (rVar24.tab == (runtime_itab *)0x0) {
    local_3e0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3d8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3e0);
    prVar18 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3d0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3c8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3d0);
    prVar18 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar18;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  src = runtime::runtime_newobject
                  (&app/internal/web/service/images_service/entity::
                    app_internal_web_service_images_service_entity_ImagesOcrTableParam___Struct_type
                    .Type);
                    /* Unresolved local var: error err@[???] */
  auVar25 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesOcrTableParam___Pointer_type
                       ,src);
  if (auVar25._0_8_ != 0) {
    sVar26 = (string)(**(code **)(auVar25._0_8_ + 0x18))(auVar25._8_8_);
    sVar27 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar10 = runtime::runtime_convTstring(sVar26);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = pvVar10;
    pvVar10 = runtime::runtime_convTstring(sVar27);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar10;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar11;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar30.~r1 = 0x3e9;
    mVar30.~r0 = 400;
    mVar30.~r2.len = 0x24;
    mVar30.~r2.str = (uint8 *)s__011199dc;
    return mVar30;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = r.data;
  (pbVar9->buf).cap = iVar17;
  (pbVar9->buf).array = r.tab;
  i.data = pbVar9;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar24 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar24.tab == (runtime_itab *)0x0) {
    local_3e0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3d8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3e0);
    prVar18 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3d0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3c8 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3d0);
    prVar18 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar18;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar28 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_1b8 = pvVar22;
  aprStack_1b0[0] = prVar23;
  runtime::runtime_duffzero_00474382(aprStack_1b0);
  vVar2.data = in_stack_fffffffffffffaa0;
  vVar2.tab = in_stack_fffffffffffffa98;
  sVar26.len = in_stack_fffffffffffffab0;
  sVar26.str = in_stack_fffffffffffffaa8;
  pmVar12 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar26);
  local_1b8 = in_stack_fffffffffffffa98;
  runtime::runtime_duffcopy_004746d0(aprStack_1b0,auStackY_5e8 + 0x88);
  local_240 = local_1b8;
  runtime::runtime_duffcopy_004746d0(local_238,aprStack_1b0);
  if (pmVar12 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (src->SafetyChecker != (bool *)0x0) {
      paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[1].data = &gostr_safety_checker;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar11;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
      mVar31.~r1 = 0x3e9;
      mVar31.~r0 = 400;
      mVar31.~r2.len = 0x1a;
      mVar31.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar31;
    }
    iVar8 = 0;
    puVar20 = local_210;
    while ((iVar8 < local_208 &&
           ((puVar20[1] != (src->Model).len ||
            (cVar6 = runtime::runtime_memequal((src->Model).str,*puVar20), cVar6 == '\0'))))) {
      puVar20 = puVar20 + 4;
      iVar8 = iVar8 + 1;
    }
    if (local_208 <= iVar8) {
      paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[0].data = &gostr_check_param_model_not_allow_;
      pvVar10 = runtime::runtime_convTstring(src->Model);
      (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[1].data = pvVar10;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar11;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar36.~r1 = 0x3e9;
      mVar36.~r0 = 400;
      mVar36.~r2.len = 0x20;
      mVar36.~r2.str = (uint8 *)s_model_011139c5;
      return mVar36;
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
    mVar37 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar15 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_330);
    local_310 = &string___String_type;
    local_308 = &gostr_admManageApi_GetKeyInfo_response;
    sVar26 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar37.~r0.array,mVar37.~r0.len);
    local_2f8 = runtime::runtime_convTstring(sVar26);
    local_300 = &string___String_type;
    local_2f0 = &string___String_type;
    local_2e8 = &gostr_err;
    if (pmVar12 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_2e0 = (string *)0x0;
    }
    else {
      local_2e0 = (pmVar12->~r0).Message.array;
    }
    local_2d0 = &string___String_type;
    local_2c8 = &gostr_errCode;
    local_2b8 = runtime::runtime_convT64(val);
    local_2c0 = &int___Int_type;
    in_stack_fffffffffffffaa8 = (char *)0x0;
    in_stack_fffffffffffffa98 = pvVar22;
    in_stack_fffffffffffffaa0 = prVar23;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar15);
  }
  runtime::runtime_duffcopy_004746de(local_2b0,src);
                    /* Unresolved local var: map[string]bool applyTypeMap@[???]
                       Unresolved local var: bool ok@[???] */
  if (local_288 != (string *)0x0) {
    local_3a0._0_8_ = pvVar22;
    unique0x10001198 = prVar23;
    local_390 = pvVar22;
    prStack_388 = prVar23;
    local_380 = pvVar22;
    prStack_378 = prVar23;
    local_a0 = pvVar22;
    prStack_98 = prVar23;
    runtime::runtime_duffzero_00474379(local_c8);
    local_390 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&local_a0;
    uVar7 = runtime::runtime_fastrand();
    uStack_394 = uVar7;
    sVar27.len = 5;
    sVar27.str = "table";
    puVar13 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_3a0,sVar27);
    *puVar13 = 1;
    s.len = 5;
    s.str = "chart";
    puVar13 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_3a0,s);
    *puVar13 = 1;
    mVar39 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_3a0,*local_288);
    if (mVar39.~r1 == false) {
      bVar5 = true;
      iVar8 = 0x16;
      pcVar19 = s_apply_type_01105d30;
      goto LAB_00e79155;
    }
  }
  bVar5 = false;
  iVar8 = 0;
  pcVar19 = (char *)0x0;
LAB_00e79155:
  if (bVar5) {
    paiVar16 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar16)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar16)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar16;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar35.~r1 = 0x3e9;
    mVar35.~r0 = 400;
    mVar35.~r2.len = iVar8;
    mVar35.~r2.str = (uint8 *)pcVar19;
    return mVar35;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar29 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_160);
  local_120 = (src->Model).str;
  local_118 = (src->Model).len;
  local_100 = 1;
  local_f0 = 0x200;
  local_f8 = 0x200;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_c8[0] = sVar29;
  local_130 = sVar28;
  runtime::runtime_duffcopy_004746c2(auStackY_5e8 + 0x80,&local_130);
  vVar3.data = in_stack_fffffffffffffaa0;
  vVar3.tab = in_stack_fffffffffffffa98;
  aVar4.KeyVal.len = in_stack_fffffffffffffab0;
  aVar4.KeyVal.str = in_stack_fffffffffffffaa8;
  aVar4.Model.str = (char *)in_stack_fffffffffffffab8._0_8_;
  aVar4.Model.len = in_stack_fffffffffffffab8._8_8_;
  aVar4.UseTokensReq = in_stack_fffffffffffffab8._16_8_;
  aVar4.UseTokensRep = in_stack_fffffffffffffab8._24_8_;
  aVar4.Images = in_stack_fffffffffffffab8._32_8_;
  aVar4.ImgW = in_stack_fffffffffffffab8._40_8_;
  aVar4.ImgH = in_stack_fffffffffffffab8._48_8_;
  aVar4.ReqId.str = (char *)in_stack_fffffffffffffab8._56_8_;
  aVar4.ReqId.len = in_stack_fffffffffffffab8._64_8_;
  aVar4.UserId.str = (char *)in_stack_fffffffffffffab8._72_8_;
  aVar4.UserId.len = in_stack_fffffffffffffab8._80_8_;
  aVar4.Action.str = (char *)in_stack_fffffffffffffab8._88_8_;
  aVar4.Action.len = in_stack_fffffffffffffab8._96_8_;
  aVar4.Quality.str = (char *)in_stack_fffffffffffffab8._104_8_;
  aVar4.Quality.len = in_stack_fffffffffffffab8._112_8_;
  aVar4.OrgId = in_stack_fffffffffffffab8._120_8_;
  mVar38 = (*pPVar1)(self_00,vVar3,aVar4);
  local_338 = mVar38.~r1.data;
  peVar21 = mVar38.~r1.tab;
  local_3a8.Pid = mVar38.~r0.Data.Pid;
  local_3b0 = mVar38.~r0.Message.len;
  local_3b8 = mVar38.~r0.Message.str;
  local_3c0 = mVar38.~r0.Errno;
  if (peVar21 == (error_itab *)0x0) {
    if (local_3c0 == 0x7598) {
      psVar14 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar33.~r1 = 0x3ec;
      mVar33.~r0 = 0x191;
      mVar33.~r2 = *psVar14;
      return mVar33;
    }
    if (local_3c0 == 0x7597) {
      psVar14 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar32.~r1 = 0x3ee;
      mVar32.~r0 = 0x191;
      mVar32.~r2 = *psVar14;
      return mVar32;
    }
    pvVar10 = runtime::runtime_convT64(local_3a8.Pid);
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
                          .Type,&local_3c0);
    v_00.data = pvVar10;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar37 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar15 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_390);
    local_370 = &string___String_type;
    local_368 = &gostr_admManageApi_PreReportUse_respon;
    sVar26 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar37.~r0.array,mVar37.~r0.len);
    local_358 = runtime::runtime_convTstring(sVar26);
    local_360 = &string___String_type;
    local_350 = &string___String_type;
    local_348 = &gostr_err;
    if (peVar21 == (error_itab *)0x0) {
      local_340 = (runtime__type *)0x0;
    }
    else {
      local_340 = peVar21->_type;
    }
    local_330 = &string___String_type;
    local_328 = &gostr_errCode;
    local_318 = runtime::runtime_convT64(mVar38.~r2);
    local_320 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar15);
  }
  mVar34.~r2 = (string)ZEXT816(0);
  mVar34.~r0 = 200;
  mVar34.~r1 = 0;
  return mVar34;
}

