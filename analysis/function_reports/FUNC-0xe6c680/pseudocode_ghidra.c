// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesBoxTextGen  (FUNC-0xe6c680, entry 0xe6c680)


/* WARNING: Removing unreachable block (ram,0x00e6c933) */
/* WARNING: Removing unreachable block (ram,0x00e6cae4) */
/* WARNING: Removing unreachable block (ram,0x00e6c856) */
/* WARNING: Removing unreachable block (ram,0x00e6c783) */
/* WARNING: Removing unreachable block (ram,0x00e6ca23) */
/* WARNING: Removing unreachable block (ram,0x00e6d585) */
/* WARNING: Removing unreachable block (ram,0x00e6c978) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesBoxTextGen(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f39e8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1543
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesBoxTextGen(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesBoxTextGen(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesBoxTextGen
          (app_internal_router_middleware_middleware *self)

{
  int *piVar1;
  void *self_00;
  PreReportUse *pPVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar4;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar5;
  bool bVar6;
  char cVar7;
  int iVar8;
  bytes_Buffer *pbVar9;
  unsafe_Pointer pvVar10;
  app_internal_web_service_images_service_entity_ImagesBoxTextGenParam *paVar11;
  interface___ (*paiVar12) [2];
  unsafe_Pointer pvVar13;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar14;
  int iVar15;
  string *psVar16;
  go_uber_org_zap_SugaredLogger *pgVar17;
  interface___ (*paiVar18) [1];
  int iVar19;
  void *in_RCX;
  runtime_itab *prVar20;
  uint64 val;
  char *pcVar21;
  undefined8 *puVar22;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar23;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar24;
  io_Reader r;
  runtime_iface rVar25;
  undefined1 auVar26 [16];
  string sVar27;
  string val_00;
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
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_548 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffb38;
  unsafe_Pointer in_stack_fffffffffffffb40;
  char *in_stack_fffffffffffffb48;
  int in_stack_fffffffffffffb50;
  undefined1 in_stack_fffffffffffffb58 [128];
  undefined1 auStack_426 [230];
  runtime_itab *local_340;
  bytes_Buffer *pbStack_338;
  runtime_itab *local_330;
  bytes_Buffer *pbStack_328;
  int local_320;
  char *local_318;
  int local_310;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_308;
  internal_abi_Type *local_300;
  string *local_2f8;
  internal_abi_Type *local_2f0;
  unsafe_Pointer local_2e8;
  internal_abi_Type *local_2e0;
  string *local_2d8;
  runtime__type *local_2d0;
  unsafe_Pointer local_2c8;
  internal_abi_Type *local_2c0;
  string *local_2b8;
  internal_abi_Type *local_2b0;
  unsafe_Pointer local_2a8;
  internal_abi_Type *local_2a0;
  string *local_298;
  internal_abi_Type *local_290;
  unsafe_Pointer local_288;
  internal_abi_Type *local_280;
  string *local_278;
  string *local_270;
  internal_abi_Type *local_260;
  string *local_258;
  internal_abi_Type *local_250;
  unsafe_Pointer local_248;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_240;
  undefined1 local_238 [40];
  undefined8 *local_210;
  int local_208;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1b8;
  unsafe_Pointer apvStack_1b0 [10];
  undefined1 local_160 [48];
  string local_130;
  char *local_120;
  int local_118;
  undefined8 local_100;
  undefined8 local_f8;
  undefined8 local_f0;
  string local_c8;
  char *local_a0;
  undefined1 local_98 [8];
  string local_90;
  int local_80;
  int local_78;
  uint local_60;
  int *local_50;
  
  pvVar24 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  pvVar13 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: bool hitRange@[???]
                       Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesBoxTextGenParam *
                       &reply@[???]
                       Unresolved local var: bool modelCheckOk@[???]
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
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
                       preReportRet@[???]
                       Unresolved local var: uint8 * ~R1.ptr@[???]
                       Unresolved local var: int ~R1.len@[???] */
  while (auStack_426 + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar8 + 0x40) == 0) {
    iVar15 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar23 = extraout_RDI;
  }
  else {
    iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar10 = *(unsafe_Pointer *)(iVar8 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar8 + 0x40));
    r.data = pvVar10;
    mVar37 = io::io_ReadAll(r);
    peVar23 = mVar37.~r1.tab;
    iVar15 = mVar37.~r0.cap;
    r.data = mVar37.~r0.len;
    r.tab = mVar37.~r0.array;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar15,peVar23);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = r.data;
  (pbVar9->buf).cap = iVar15;
  (pbVar9->buf).array = r.tab;
  rVar25.data = pbVar9;
  rVar25.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar25 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar25);
  if (rVar25.tab == (runtime_itab *)0x0) {
    local_340 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_338 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_340);
    prVar20 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_330 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_328 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_330);
    prVar20 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar20;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  paVar11 = runtime::runtime_newobject
                      (&app/internal/web/service/images_service/entity::
                        app_internal_web_service_images_service_entity_ImagesBoxTextGenParam___Struct_type
                        .Type);
                    /* Unresolved local var: error err@[???] */
  auVar26 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesBoxTextGenParam___Pointer_type
                       ,paVar11);
  if (auVar26._0_8_ != 0) {
    sVar27 = (string)(**(code **)(auVar26._0_8_ + 0x18))(auVar26._8_8_);
    val_00 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar12 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar13 = runtime::runtime_convTstring(sVar27);
    (*paiVar12)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar12)[0].data = pvVar13;
    pvVar13 = runtime::runtime_convTstring(val_00);
    (*paiVar12)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar12)[1].data = pvVar13;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar12;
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
  (pbVar9->buf).cap = iVar15;
  (pbVar9->buf).array = r.tab;
  i.data = pbVar9;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar25 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar25.tab == (runtime_itab *)0x0) {
    local_340 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_338 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_340);
    prVar20 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_330 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_328 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_330);
    prVar20 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar20;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar28 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_1b8 = pvVar24;
  apvStack_1b0[0] = pvVar13;
  runtime::runtime_duffzero_00474382(apvStack_1b0);
  vVar3.data = in_stack_fffffffffffffb40;
  vVar3.tab = in_stack_fffffffffffffb38;
  sVar27.len = in_stack_fffffffffffffb50;
  sVar27.str = in_stack_fffffffffffffb48;
  pmVar14 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar3,sVar27);
  local_1b8 = in_stack_fffffffffffffb38;
  runtime::runtime_duffcopy_004746d0(apvStack_1b0,auStackY_548 + 0x88);
  local_240 = local_1b8;
  runtime::runtime_duffcopy_004746d0(local_238,apvStack_1b0);
  if (pmVar14 ==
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
      mVar31.~r1 = 0x3e9;
      mVar31.~r0 = 400;
      mVar31.~r2.len = 0x1a;
      mVar31.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar31;
    }
    iVar8 = 0;
    puVar22 = local_210;
    while ((iVar8 < local_208 &&
           ((puVar22[1] != (paVar11->Model).len ||
            (cVar7 = runtime::runtime_memequal((paVar11->Model).str,*puVar22), cVar7 == '\0'))))) {
      puVar22 = puVar22 + 4;
      iVar8 = iVar8 + 1;
    }
    if (local_208 <= iVar8) {
      paiVar12 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar12)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[0].data = &gostr_check_param_model_not_allow_;
      pvVar13 = runtime::runtime_convTstring(paVar11->Model);
      (*paiVar12)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[1].data = pvVar13;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar12;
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
    pgVar17 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_2c0);
    local_2a0 = &string___String_type;
    local_298 = &gostr_admManageApi_GetKeyInfo_response;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar37.~r0.array,mVar37.~r0.len);
    local_288 = runtime::runtime_convTstring(sVar27);
    local_290 = &string___String_type;
    local_280 = &string___String_type;
    local_278 = &gostr_err;
    if (pmVar14 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_270 = (string *)0x0;
    }
    else {
      local_270 = (pmVar14->~r0).Message.array;
    }
    local_260 = &string___String_type;
    local_258 = &gostr_errCode;
    local_248 = runtime::runtime_convT64(val);
    local_250 = &int___Int_type;
    in_stack_fffffffffffffb48 = (char *)0x0;
    in_stack_fffffffffffffb38 = pvVar24;
    in_stack_fffffffffffffb40 = pvVar13;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar17);
  }
  local_a0 = (paVar11->Model).str;
  runtime::runtime_duffcopy_004746c2(local_98,&(paVar11->Model).len);
  iVar15 = runtime::runtime_countrunes(local_90);
  if (iVar15 < 0x1f5) {
    iVar8 = local_80;
    for (iVar19 = 0; iVar19 < local_78; iVar19 = iVar19 + 1) {
      if (*(int *)(iVar8 + 8) != 4) {
        bVar6 = true;
        iVar8 = 0x1e;
        pcVar21 = &DAT_01110e39;
        goto LAB_00e6cf00;
      }
      iVar8 = iVar8 + 0x18;
    }
    if (local_78 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    if (local_60 == *(uint *)(local_80 + 8) >> 2) {
      if ((local_50 == (int *)0x0) || (*local_50 - 1U < 4)) {
        bVar6 = false;
        iVar8 = 0;
        pcVar21 = (char *)0x0;
      }
      else {
        bVar6 = true;
        iVar8 = 0x19;
        pcVar21 = s_samples_>_1_<_4_01109cac;
      }
    }
    else {
      bVar6 = true;
      iVar8 = 0x34;
      pcVar21 = &DAT_0112b0ff;
    }
  }
  else {
    bVar6 = true;
    iVar8 = 0x1e;
    pcVar21 = &DAT_01110e1b;
  }
LAB_00e6cf00:
  if (bVar6) {
    paiVar18 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar18)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar18)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar18;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar35.~r1 = 0x3e9;
    mVar35.~r0 = 400;
    mVar35.~r2.len = iVar8;
    mVar35.~r2.str = (uint8 *)pcVar21;
    return mVar35;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar29 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_160);
  local_120 = (paVar11->Model).str;
  local_118 = (paVar11->Model).len;
  local_100 = 1;
  local_f0 = 0x200;
  local_f8 = 0x200;
  if (((paVar11->Model).len != 0xb) ||
     ((((piVar1 = (int *)(paVar11->Model).str, local_c8 = sVar29, *piVar1 != 0x30535f5643303633 ||
        ((short)piVar1[1] != 0x565f)) || (*(char *)((int)piVar1 + 10) != '5')) &&
      ((((*piVar1 != 0x30435f5643303633 || ((short)piVar1[1] != 0x565f)) ||
        (*(char *)((int)piVar1 + 10) != '5')) &&
       (((*piVar1 != 0x30575f5643303633 || ((short)piVar1[1] != 0x565f)) ||
        (*(char *)((int)piVar1 + 10) != '5')))))))) {
    local_c8.len = (int)pvVar13;
    local_c8.str = (uint8 *)pvVar24;
  }
  self_00 = (self->admManageApi).data;
  pPVar2 = ((self->admManageApi).tab)->PreReportUse;
  local_130 = sVar28;
  runtime::runtime_duffcopy_004746c2(auStackY_548 + 0x80,&local_130);
  vVar4.data = in_stack_fffffffffffffb40;
  vVar4.tab = in_stack_fffffffffffffb38;
  aVar5.KeyVal.len = in_stack_fffffffffffffb50;
  aVar5.KeyVal.str = in_stack_fffffffffffffb48;
  aVar5.Model.str = (char *)in_stack_fffffffffffffb58._0_8_;
  aVar5.Model.len = in_stack_fffffffffffffb58._8_8_;
  aVar5.UseTokensReq = in_stack_fffffffffffffb58._16_8_;
  aVar5.UseTokensRep = in_stack_fffffffffffffb58._24_8_;
  aVar5.Images = in_stack_fffffffffffffb58._32_8_;
  aVar5.ImgW = in_stack_fffffffffffffb58._40_8_;
  aVar5.ImgH = in_stack_fffffffffffffb58._48_8_;
  aVar5.ReqId.str = (char *)in_stack_fffffffffffffb58._56_8_;
  aVar5.ReqId.len = in_stack_fffffffffffffb58._64_8_;
  aVar5.UserId.str = (char *)in_stack_fffffffffffffb58._72_8_;
  aVar5.UserId.len = in_stack_fffffffffffffb58._80_8_;
  aVar5.Action.str = (char *)in_stack_fffffffffffffb58._88_8_;
  aVar5.Action.len = in_stack_fffffffffffffb58._96_8_;
  aVar5.Quality.str = (char *)in_stack_fffffffffffffb58._104_8_;
  aVar5.Quality.len = in_stack_fffffffffffffb58._112_8_;
  aVar5.OrgId = in_stack_fffffffffffffb58._120_8_;
  mVar38 = (*pPVar2)(self_00,vVar4,aVar5);
  local_2c8 = mVar38.~r1.data;
  peVar23 = mVar38.~r1.tab;
  local_308.Pid = mVar38.~r0.Data.Pid;
  local_310 = mVar38.~r0.Message.len;
  local_318 = mVar38.~r0.Message.str;
  local_320 = mVar38.~r0.Errno;
  if (peVar23 == (error_itab *)0x0) {
    if (local_320 == 0x7598) {
      psVar16 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar33.~r1 = 0x3ec;
      mVar33.~r0 = 0x191;
      mVar33.~r2 = *psVar16;
      return mVar33;
    }
    if (local_320 == 0x7597) {
      psVar16 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar32.~r1 = 0x3ee;
      mVar32.~r0 = 0x191;
      mVar32.~r2 = *psVar16;
      return mVar32;
    }
    pvVar13 = runtime::runtime_convT64(local_308.Pid);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar13);
  }
  else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar13 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
                          .Type,&local_320);
    v_00.data = pvVar13;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar37 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar17 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_320);
    local_300 = &string___String_type;
    local_2f8 = &gostr_admManageApi_PreReportUse_respon;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar37.~r0.array,mVar37.~r0.len);
    local_2e8 = runtime::runtime_convTstring(sVar27);
    local_2f0 = &string___String_type;
    local_2e0 = &string___String_type;
    local_2d8 = &gostr_err;
    if (peVar23 == (error_itab *)0x0) {
      local_2d0 = (runtime__type *)0x0;
    }
    else {
      local_2d0 = peVar23->_type;
    }
    local_2c0 = &string___String_type;
    local_2b8 = &gostr_errCode;
    local_2a8 = runtime::runtime_convT64(mVar38.~r2);
    local_2b0 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar17);
  }
  mVar34.~r2 = (string)ZEXT816(0);
  mVar34.~r0 = 200;
  mVar34.~r1 = 0;
  return mVar34;
}

