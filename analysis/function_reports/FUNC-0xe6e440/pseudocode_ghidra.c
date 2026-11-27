// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesIDPicture  (FUNC-0xe6e440, entry 0xe6e440)


/* WARNING: Removing unreachable block (ram,0x00e6eba4) */
/* WARNING: Removing unreachable block (ram,0x00e6e786) */
/* WARNING: Removing unreachable block (ram,0x00e6e616) */
/* WARNING: Removing unreachable block (ram,0x00e6e543) */
/* WARNING: Removing unreachable block (ram,0x00e6e6c5) */
/* WARNING: Removing unreachable block (ram,0x00e6f1a5) */
/* WARNING: Removing unreachable block (ram,0x00e6ebe9) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesIDPicture(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3a98 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1712
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesIDPicture(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesIDPicture(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesIDPicture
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
  char cVar5;
  int iVar6;
  bytes_Buffer *pbVar7;
  unsafe_Pointer pvVar8;
  app_internal_web_service_images_service_entity_ImagesIDPictureParam *src;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar9;
  int iVar10;
  string *psVar11;
  go_uber_org_zap_SugaredLogger *pgVar12;
  interface___ (*paiVar13) [1];
  interface___ (*paiVar14) [2];
  unsafe_Pointer pvVar15;
  void *in_RCX;
  int iVar16;
  runtime_itab *prVar17;
  uint64 val;
  uint8 *puVar18;
  undefined8 *puVar19;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar21;
  io_Reader r;
  runtime_iface rVar22;
  undefined1 auVar23 [16];
  string sVar24;
  any v;
  string val_00;
  string sVar25;
  any v_00;
  string sVar26;
  multireturn_int_int_string_ mVar27;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn___byte_error_ mVar34;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar35;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_540 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffb40;
  unsafe_Pointer in_stack_fffffffffffffb48;
  char *in_stack_fffffffffffffb50;
  int in_stack_fffffffffffffb58;
  undefined1 in_stack_fffffffffffffb60 [128];
  undefined1 auStack_41e [230];
  runtime_itab *local_338;
  bytes_Buffer *pbStack_330;
  runtime_itab *local_328;
  bytes_Buffer *pbStack_320;
  internal_abi_Type *local_318;
  string *local_310;
  internal_abi_Type *local_308;
  unsafe_Pointer local_300;
  internal_abi_Type *local_2f8;
  string *local_2f0;
  runtime__type *local_2e8;
  unsafe_Pointer local_2e0;
  internal_abi_Type *local_2d8;
  string *local_2d0;
  internal_abi_Type *local_2c8;
  unsafe_Pointer local_2c0;
  internal_abi_Type *local_2b8;
  string *local_2b0;
  internal_abi_Type *local_2a8;
  unsafe_Pointer local_2a0;
  internal_abi_Type *local_298;
  string *local_290;
  string *local_288;
  internal_abi_Type *local_278;
  string *local_270;
  internal_abi_Type *local_268;
  unsafe_Pointer local_260;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_258;
  undefined1 local_250 [40];
  undefined8 *local_228;
  int local_220;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1d0;
  unsafe_Pointer apvStack_1c8 [10];
  undefined1 local_178 [48];
  string local_148;
  char *local_138;
  int local_130;
  undefined8 local_118;
  undefined8 local_110;
  undefined8 local_108;
  string local_e0;
  undefined1 local_b8 [48];
  int aiStack_88 [16];
  
  pvVar21 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  pvVar15 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesIDPictureParam *
                       &reply@[???]
                       Unresolved local var: int errCode@[???]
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
                       Unresolved local var: uint8 * ~R1.ptr@[???]
                       Unresolved local var: int ~R1.len@[???] */
  while (auStack_41e + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar6 + 0x40) == 0) {
    iVar16 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar20 = extraout_RDI;
  }
  else {
    iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar8 = *(unsafe_Pointer *)(iVar6 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar6 + 0x40));
    r.data = pvVar8;
    mVar34 = io::io_ReadAll(r);
    peVar20 = mVar34.~r1.tab;
    iVar16 = mVar34.~r0.cap;
    r.data = mVar34.~r0.len;
    r.tab = mVar34.~r0.array;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar16,peVar20);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar16;
  (pbVar7->buf).array = r.tab;
  rVar22.data = pbVar7;
  rVar22.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar22 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar22);
  if (rVar22.tab == (runtime_itab *)0x0) {
    local_338 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_330 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_338);
    prVar17 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_328 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_320 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_328);
    prVar17 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar6 + 0x40) = prVar17;
  *(unsafe_Pointer *)(iVar6 + 0x48) = pvVar8;
  src = runtime::runtime_newobject
                  (&app/internal/web/service/images_service/entity::
                    app_internal_web_service_images_service_entity_ImagesIDPictureParam___Struct_type
                    .Type);
                    /* Unresolved local var: error err@[???] */
  auVar23 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesIDPictureParam___Pointer_type
                       ,src);
  if (auVar23._0_8_ != 0) {
    sVar26 = (string)(**(code **)(auVar23._0_8_ + 0x18))(auVar23._8_8_);
    val_00 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar14 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar15 = runtime::runtime_convTstring(sVar26);
    (*paiVar14)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar14)[0].data = pvVar15;
    pvVar15 = runtime::runtime_convTstring(val_00);
    (*paiVar14)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar14)[1].data = pvVar15;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar14;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_00);
    mVar28.~r1 = 0x3e9;
    mVar28.~r0 = 400;
    mVar28.~r2.len = 0x24;
    mVar28.~r2.str = (uint8 *)s__011199dc;
    return mVar28;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar16;
  (pbVar7->buf).array = r.tab;
  i.data = pbVar7;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar22 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar22.tab == (runtime_itab *)0x0) {
    local_338 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_330 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_338);
    prVar17 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_328 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_320 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_328);
    prVar17 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar6 + 0x40) = prVar17;
  *(unsafe_Pointer *)(iVar6 + 0x48) = pvVar8;
  c.data = pvStack0000000000000018;
  c.tab = prStack0000000000000010;
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c);
  local_1d0 = pvVar21;
  apvStack_1c8[0] = pvVar15;
  runtime::runtime_duffzero_00474382(apvStack_1c8);
  vVar2.data = in_stack_fffffffffffffb48;
  vVar2.tab = in_stack_fffffffffffffb40;
  sVar26.len = in_stack_fffffffffffffb58;
  sVar26.str = in_stack_fffffffffffffb50;
  pmVar9 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar26);
  local_1d0 = in_stack_fffffffffffffb40;
  runtime::runtime_duffcopy_004746d0(apvStack_1c8,auStackY_540 + 0x88);
  local_258 = local_1d0;
  runtime::runtime_duffcopy_004746d0(local_250,apvStack_1c8);
  if (pmVar9 == (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    if (src->SafetyChecker != (bool *)0x0) {
      paiVar14 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar14)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar14)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar14)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar14)[1].data = &gostr_safety_checker;
      c_00.data = pvStack0000000000000018;
      c_00.tab = prStack0000000000000010;
      args.len = 2;
      args.array = (interface___ *)paiVar14;
      args.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args);
      mVar27.~r1 = 0x3e9;
      mVar27.~r0 = 400;
      mVar27.~r2.len = 0x1a;
      mVar27.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar27;
    }
    iVar6 = 0;
    puVar19 = local_228;
    while ((iVar6 < local_220 &&
           ((puVar19[1] != (src->Model).len ||
            (cVar5 = runtime::runtime_memequal((src->Model).str,*puVar19), cVar5 == '\0'))))) {
      puVar19 = puVar19 + 4;
      iVar6 = iVar6 + 1;
    }
    pvVar21 = in_stack_fffffffffffffb40;
    pvVar15 = in_stack_fffffffffffffb48;
    if (local_220 <= iVar6) {
      paiVar14 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar14)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar14)[0].data = &gostr_check_param_model_not_allow_;
      pvVar15 = runtime::runtime_convTstring(src->Model);
      (*paiVar14)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar14)[1].data = pvVar15;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar14;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar33.~r1 = 0x3e9;
      mVar33.~r0 = 400;
      mVar33.~r2.len = 0x20;
      mVar33.~r2.str = (uint8 *)s_model_011139c5;
      return mVar33;
    }
  }
  else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar8 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                         .Type,&local_258);
    v.data = pvVar8;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar34 = encoding/json::encoding_json_Marshal(v);
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    pgVar12 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
    runtime::runtime_duffzero_0047438b(&local_2d8);
    local_2b8 = &string___String_type;
    local_2b0 = &gostr_admManageApi_GetKeyInfo_response;
    sVar26 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar34.~r0.array,mVar34.~r0.len);
    local_2a0 = runtime::runtime_convTstring(sVar26);
    local_2a8 = &string___String_type;
    local_298 = &string___String_type;
    local_290 = &gostr_err;
    if (pmVar9 == (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                   *)0x0) {
      local_288 = (string *)0x0;
    }
    else {
      local_288 = (pmVar9->~r0).Message.array;
    }
    local_278 = &string___String_type;
    local_270 = &gostr_errCode;
    local_260 = runtime::runtime_convT64(val);
    local_268 = &int___Int_type;
    in_stack_fffffffffffffb50 = (char *)0x0;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar12);
  }
  runtime::runtime_duffcopy_004746a6(local_b8,src);
  iVar6 = 0;
                    /* Unresolved local var: int i@[???] */
  do {
    if (1 < iVar6) {
      iVar10 = 0;
      puVar18 = (uint8 *)0x0;
LAB_00e6ecac:
      if (iVar6 < 2) {
        paiVar13 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
        (*paiVar13)[0].tab = (interface____itab *)&string___String_type;
        (*paiVar13)[0].data = &gostr_check_param_range_not_allow_;
        c_05.data = pvStack0000000000000018;
        c_05.tab = prStack0000000000000010;
        args_01.len = 1;
        args_01.array = (interface___ *)paiVar13;
        args_01.cap = 1;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
        mVar32.~r1 = 0x3e9;
        mVar32.~r0 = 400;
        mVar32.~r2.len = iVar10;
        mVar32.~r2.str = puVar18;
        return mVar32;
      }
      c_03.data = pvStack0000000000000018;
      c_03.tab = prStack0000000000000010;
      sVar25 = app/internal/web/repository/api_repo/adm_manage_api_repo::
               app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
      runtime::runtime_duffzero_00474379(local_178);
      local_138 = (src->Model).str;
      local_130 = (src->Model).len;
      local_118 = 1;
      local_108 = 0x200;
      local_110 = 0x200;
      self_00 = (self->admManageApi).data;
      pPVar1 = ((self->admManageApi).tab)->PreReportUse;
      local_e0 = sVar25;
      local_148 = sVar24;
      runtime::runtime_duffcopy_004746c2(auStackY_540 + 0x80,&local_148);
      vVar3.data = pvVar15;
      vVar3.tab = pvVar21;
      aVar4.KeyVal.len = in_stack_fffffffffffffb58;
      aVar4.KeyVal.str = in_stack_fffffffffffffb50;
      aVar4.Model.str = (char *)in_stack_fffffffffffffb60._0_8_;
      aVar4.Model.len = in_stack_fffffffffffffb60._8_8_;
      aVar4.UseTokensReq = in_stack_fffffffffffffb60._16_8_;
      aVar4.UseTokensRep = in_stack_fffffffffffffb60._24_8_;
      aVar4.Images = in_stack_fffffffffffffb60._32_8_;
      aVar4.ImgW = in_stack_fffffffffffffb60._40_8_;
      aVar4.ImgH = in_stack_fffffffffffffb60._48_8_;
      aVar4.ReqId.str = (char *)in_stack_fffffffffffffb60._56_8_;
      aVar4.ReqId.len = in_stack_fffffffffffffb60._64_8_;
      aVar4.UserId.str = (char *)in_stack_fffffffffffffb60._72_8_;
      aVar4.UserId.len = in_stack_fffffffffffffb60._80_8_;
      aVar4.Action.str = (char *)in_stack_fffffffffffffb60._88_8_;
      aVar4.Action.len = in_stack_fffffffffffffb60._96_8_;
      aVar4.Quality.str = (char *)in_stack_fffffffffffffb60._104_8_;
      aVar4.Quality.len = in_stack_fffffffffffffb60._112_8_;
      aVar4.OrgId = in_stack_fffffffffffffb60._120_8_;
      mVar35 = (*pPVar1)(self_00,vVar3,aVar4);
      local_2e0 = mVar35.~r1.data;
      peVar20 = mVar35.~r1.tab;
      if (peVar20 == (error_itab *)0x0) {
        if (mVar35.~r0.Errno == 0x7598) {
          psVar11 = runtime::runtime_mapaccess1_fast64
                              (&map_int_string___Map_type,
                               (runtime_hmap *)app_internal_web_code_codeText,0x3ec);
          mVar30.~r1 = 0x3ec;
          mVar30.~r0 = 0x191;
          mVar30.~r2 = *psVar11;
          return mVar30;
        }
        if (mVar35.~r0.Errno == 0x7597) {
          psVar11 = runtime::runtime_mapaccess1_fast64
                              (&map_int_string___Map_type,
                               (runtime_hmap *)app_internal_web_code_codeText,0x3ee);
          mVar29.~r1 = 0x3ee;
          mVar29.~r0 = 0x191;
          mVar29.~r2 = *psVar11;
          return mVar29;
        }
        pvVar15 = runtime::runtime_convT64(mVar35.~r0.Data.Pid);
        (**(code **)&prStack0000000000000010[0xb].hash)
                  (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar15);
      }
      else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
        v.src.corp.qihoo.net/soweb/go-lego/prometheus::
        v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
                  ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                   v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
        pvVar15 = runtime::runtime_convT
                            (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                              ::
                              app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                              .Type,&local_258);
        v_00.data = pvVar15;
        v_00.tab = (interface____itab *)
                   &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                    app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
        ;
        mVar34 = encoding/json::encoding_json_Marshal(v_00);
        c_04.data = pvStack0000000000000018;
        c_04.tab = prStack0000000000000010;
        pgVar12 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
        runtime::runtime_duffzero_0047438b(&local_338);
        local_318 = &string___String_type;
        local_310 = &gostr_admManageApi_GetKeyInfo_response;
        sVar26 = runtime::runtime_slicebytetostring
                           ((runtime_tmpBuf *)0x0,mVar34.~r0.array,mVar34.~r0.len);
        local_300 = runtime::runtime_convTstring(sVar26);
        local_308 = &string___String_type;
        local_2f8 = &string___String_type;
        local_2f0 = &gostr_err;
        if (peVar20 == (error_itab *)0x0) {
          local_2e8 = (runtime__type *)0x0;
        }
        else {
          local_2e8 = peVar20->_type;
        }
        local_2d8 = &string___String_type;
        local_2d0 = &gostr_errCode;
        local_2c0 = runtime::runtime_convT64(mVar35.~r2);
        local_2c8 = &int___Int_type;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar12);
      }
      mVar31.~r2 = (string)ZEXT816(0);
      mVar31.~r0 = 200;
      mVar31.~r1 = 0;
      return mVar31;
    }
    if ((aiStack_88[iVar6] < 0) || (0xff < aiStack_88[iVar6])) {
      iVar10 = 0x2e;
      puVar18 = &DAT_01126062;
      goto LAB_00e6ecac;
    }
    iVar6 = iVar6 + 1;
  } while( true );
}

