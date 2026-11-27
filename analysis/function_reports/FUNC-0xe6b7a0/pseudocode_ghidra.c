// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesPanoramaGen  (FUNC-0xe6b7a0, entry 0xe6b7a0)


/* WARNING: Removing unreachable block (ram,0x00e6ba53) */
/* WARNING: Removing unreachable block (ram,0x00e6bc04) */
/* WARNING: Removing unreachable block (ram,0x00e6b976) */
/* WARNING: Removing unreachable block (ram,0x00e6b8a3) */
/* WARNING: Removing unreachable block (ram,0x00e6bb43) */
/* WARNING: Removing unreachable block (ram,0x00e6c5f9) */
/* WARNING: Removing unreachable block (ram,0x00e6ba98) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesPanoramaGen(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3990 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1457
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesPanoramaGen(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesPanoramaGen(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesPanoramaGen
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
  app_internal_web_service_images_service_entity_ImagesPanoramaGenParam *src;
  interface___ (*paiVar11) [2];
  unsafe_Pointer pvVar12;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar13;
  int iVar14;
  string *psVar15;
  go_uber_org_zap_SugaredLogger *pgVar16;
  interface___ (*paiVar17) [1];
  void *in_RCX;
  runtime_itab *prVar18;
  uint64 val;
  uint8 *puVar19;
  undefined8 *puVar20;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar21;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar22;
  io_Reader r;
  runtime_iface rVar23;
  undefined1 auVar24 [16];
  string sVar25;
  string val_00;
  string sVar26;
  any v;
  string sVar27;
  any v_00;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn_int_int_string_ mVar34;
  multireturn___byte_error_ mVar35;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar36;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_510 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffb70;
  unsafe_Pointer in_stack_fffffffffffffb78;
  char *in_stack_fffffffffffffb80;
  int in_stack_fffffffffffffb88;
  undefined1 in_stack_fffffffffffffb90 [128];
  undefined1 auStack_3ee [230];
  runtime_itab *local_308;
  bytes_Buffer *pbStack_300;
  runtime_itab *local_2f8;
  bytes_Buffer *pbStack_2f0;
  int local_2e8;
  char *local_2e0;
  int local_2d8;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_2d0;
  undefined1 local_2c8 [16];
  string local_2b8;
  int local_2a8;
  undefined1 local_288 [32];
  internal_abi_Type *local_268;
  string *local_260;
  internal_abi_Type *local_258;
  unsafe_Pointer local_250;
  internal_abi_Type *local_248;
  string *local_240;
  runtime__type *local_238;
  unsafe_Pointer local_230;
  internal_abi_Type *local_228;
  string *local_220;
  internal_abi_Type *local_218;
  unsafe_Pointer local_210;
  internal_abi_Type *local_208;
  string *local_200;
  internal_abi_Type *local_1f8;
  unsafe_Pointer local_1f0;
  internal_abi_Type *local_1e8;
  string *local_1e0;
  string *local_1d8;
  internal_abi_Type *local_1c8;
  string *local_1c0;
  internal_abi_Type *local_1b8;
  unsafe_Pointer local_1b0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1a8;
  undefined1 local_1a0 [40];
  undefined8 *local_178;
  int local_170;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_120;
  unsafe_Pointer apvStack_118 [10];
  undefined1 local_c8 [48];
  string local_98;
  char *local_88;
  int local_80;
  undefined8 local_68;
  undefined8 local_60;
  undefined8 local_58;
  string local_30;
  
  pvVar22 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  pvVar12 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesPanoramaGenParam *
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
  while (auStack_3ee + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar8 + 0x40) == 0) {
    iVar14 = 0;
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
    mVar35 = io::io_ReadAll(r);
    peVar21 = mVar35.~r1.tab;
    iVar14 = mVar35.~r0.cap;
    r.data = mVar35.~r0.len;
    r.tab = mVar35.~r0.array;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar14,peVar21);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = r.data;
  (pbVar9->buf).cap = iVar14;
  (pbVar9->buf).array = r.tab;
  rVar23.data = pbVar9;
  rVar23.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar23 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar23);
  if (rVar23.tab == (runtime_itab *)0x0) {
    local_308 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_300 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_308);
    prVar18 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2f8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2f0 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2f8);
    prVar18 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar18;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  src = runtime::runtime_newobject
                  (&app/internal/web/service/images_service/entity::
                    app_internal_web_service_images_service_entity_ImagesPanoramaGenParam___Struct_type
                    .Type);
                    /* Unresolved local var: error err@[???] */
  auVar24 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesPanoramaGenParam___Pointer_type
                       ,src);
  if (auVar24._0_8_ != 0) {
    sVar25 = (string)(**(code **)(auVar24._0_8_ + 0x18))(auVar24._8_8_);
    val_00 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar12 = runtime::runtime_convTstring(sVar25);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = pvVar12;
    pvVar12 = runtime::runtime_convTstring(val_00);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar12;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar11;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar28.~r1 = 0x3e9;
    mVar28.~r0 = 400;
    mVar28.~r2.len = 0x24;
    mVar28.~r2.str = (uint8 *)s__011199dc;
    return mVar28;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = r.data;
  (pbVar9->buf).cap = iVar14;
  (pbVar9->buf).array = r.tab;
  i.data = pbVar9;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar23 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar23.tab == (runtime_itab *)0x0) {
    local_308 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_300 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_308);
    prVar18 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2f8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2f0 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2f8);
    prVar18 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar18;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar26 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_120 = pvVar22;
  apvStack_118[0] = pvVar12;
  runtime::runtime_duffzero_00474382(apvStack_118);
  vVar3.data = in_stack_fffffffffffffb78;
  vVar3.tab = in_stack_fffffffffffffb70;
  sVar25.len = in_stack_fffffffffffffb88;
  sVar25.str = in_stack_fffffffffffffb80;
  pmVar13 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar3,sVar25);
  local_120 = in_stack_fffffffffffffb70;
  runtime::runtime_duffcopy_004746d0(apvStack_118,auStackY_510 + 0x88);
  local_1a8 = local_120;
  runtime::runtime_duffcopy_004746d0(local_1a0,apvStack_118);
  if (pmVar13 ==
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
      mVar29.~r1 = 0x3e9;
      mVar29.~r0 = 400;
      mVar29.~r2.len = 0x1a;
      mVar29.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar29;
    }
    iVar8 = 0;
    puVar20 = local_178;
    while ((iVar8 < local_170 &&
           ((puVar20[1] != (src->Model).len ||
            (cVar7 = runtime::runtime_memequal((src->Model).str,*puVar20), cVar7 == '\0'))))) {
      puVar20 = puVar20 + 4;
      iVar8 = iVar8 + 1;
    }
    if (local_170 <= iVar8) {
      paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[0].data = &gostr_check_param_model_not_allow_;
      pvVar12 = runtime::runtime_convTstring(src->Model);
      (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[1].data = pvVar12;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar11;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar34.~r1 = 0x3e9;
      mVar34.~r0 = 400;
      mVar34.~r2.len = 0x20;
      mVar34.~r2.str = (uint8 *)s_model_011139c5;
      return mVar34;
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
                          .Type,&local_1a8);
    v.data = pvVar10;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar35 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar16 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_228);
    local_208 = &string___String_type;
    local_200 = &gostr_admManageApi_GetKeyInfo_response;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar35.~r0.array,mVar35.~r0.len);
    local_1f0 = runtime::runtime_convTstring(sVar25);
    local_1f8 = &string___String_type;
    local_1e8 = &string___String_type;
    local_1e0 = &gostr_err;
    if (pmVar13 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_1d8 = (string *)0x0;
    }
    else {
      local_1d8 = (pmVar13->~r0).Message.array;
    }
    local_1c8 = &string___String_type;
    local_1c0 = &gostr_errCode;
    local_1b0 = runtime::runtime_convT64(val);
    local_1b8 = &int___Int_type;
    in_stack_fffffffffffffb80 = (char *)0x0;
    in_stack_fffffffffffffb70 = pvVar22;
    in_stack_fffffffffffffb78 = pvVar12;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
  }
  runtime::runtime_duffcopy_004746ec(local_2c8,src);
  iVar14 = runtime::runtime_countrunes(local_2b8);
  if (iVar14 < 0x1f5) {
    if (local_2a8 - 0x200U < 0xe01) {
      bVar6 = false;
      iVar8 = 0;
      puVar19 = (uint8 *)0x0;
    }
    else {
      bVar6 = true;
      iVar8 = 0x1c;
      puVar19 = &DAT_0110e023;
    }
  }
  else {
    bVar6 = true;
    iVar8 = 0x1e;
    puVar19 = &DAT_01110e1b;
  }
  if (bVar6) {
    paiVar17 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar17)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar17)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar17;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar33.~r1 = 0x3e9;
    mVar33.~r0 = 400;
    mVar33.~r2.len = iVar8;
    mVar33.~r2.str = puVar19;
    return mVar33;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar27 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_c8);
  local_88 = (src->Model).str;
  local_80 = (src->Model).len;
  local_68 = 1;
  local_58 = 0x200;
  local_60 = 0x200;
  if (((src->Model).len != 0xb) ||
     ((((piVar1 = (int *)(src->Model).str, local_30 = sVar27, *piVar1 != 0x30535f5643303633 ||
        ((short)piVar1[1] != 0x565f)) || (*(char *)((int)piVar1 + 10) != '5')) &&
      ((((*piVar1 != 0x30435f5643303633 || ((short)piVar1[1] != 0x565f)) ||
        (*(char *)((int)piVar1 + 10) != '5')) &&
       (((*piVar1 != 0x30575f5643303633 || ((short)piVar1[1] != 0x565f)) ||
        (*(char *)((int)piVar1 + 10) != '5')))))))) {
    local_30.len = (int)pvVar12;
    local_30.str = (uint8 *)pvVar22;
  }
  self_00 = (self->admManageApi).data;
  pPVar2 = ((self->admManageApi).tab)->PreReportUse;
  local_98 = sVar26;
  runtime::runtime_duffcopy_004746c2(auStackY_510 + 0x80,&local_98);
  vVar4.data = in_stack_fffffffffffffb78;
  vVar4.tab = in_stack_fffffffffffffb70;
  aVar5.KeyVal.len = in_stack_fffffffffffffb88;
  aVar5.KeyVal.str = in_stack_fffffffffffffb80;
  aVar5.Model.str = (char *)in_stack_fffffffffffffb90._0_8_;
  aVar5.Model.len = in_stack_fffffffffffffb90._8_8_;
  aVar5.UseTokensReq = in_stack_fffffffffffffb90._16_8_;
  aVar5.UseTokensRep = in_stack_fffffffffffffb90._24_8_;
  aVar5.Images = in_stack_fffffffffffffb90._32_8_;
  aVar5.ImgW = in_stack_fffffffffffffb90._40_8_;
  aVar5.ImgH = in_stack_fffffffffffffb90._48_8_;
  aVar5.ReqId.str = (char *)in_stack_fffffffffffffb90._56_8_;
  aVar5.ReqId.len = in_stack_fffffffffffffb90._64_8_;
  aVar5.UserId.str = (char *)in_stack_fffffffffffffb90._72_8_;
  aVar5.UserId.len = in_stack_fffffffffffffb90._80_8_;
  aVar5.Action.str = (char *)in_stack_fffffffffffffb90._88_8_;
  aVar5.Action.len = in_stack_fffffffffffffb90._96_8_;
  aVar5.Quality.str = (char *)in_stack_fffffffffffffb90._104_8_;
  aVar5.Quality.len = in_stack_fffffffffffffb90._112_8_;
  aVar5.OrgId = in_stack_fffffffffffffb90._120_8_;
  mVar36 = (*pPVar2)(self_00,vVar4,aVar5);
  local_230 = mVar36.~r1.data;
  peVar21 = mVar36.~r1.tab;
  local_2d0.Pid = mVar36.~r0.Data.Pid;
  local_2d8 = mVar36.~r0.Message.len;
  local_2e0 = mVar36.~r0.Message.str;
  local_2e8 = mVar36.~r0.Errno;
  if (peVar21 == (error_itab *)0x0) {
    if (local_2e8 == 0x7598) {
      psVar15 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar31.~r1 = 0x3ec;
      mVar31.~r0 = 0x191;
      mVar31.~r2 = *psVar15;
      return mVar31;
    }
    if (local_2e8 == 0x7597) {
      psVar15 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar30.~r1 = 0x3ee;
      mVar30.~r0 = 0x191;
      mVar30.~r2 = *psVar15;
      return mVar30;
    }
    pvVar12 = runtime::runtime_convT64(local_2d0.Pid);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar12);
  }
  else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar12 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
                          .Type,&local_2e8);
    v_00.data = pvVar12;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar35 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar16 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(local_288);
    local_268 = &string___String_type;
    local_260 = &gostr_admManageApi_PreReportUse_respon;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar35.~r0.array,mVar35.~r0.len);
    local_250 = runtime::runtime_convTstring(sVar25);
    local_258 = &string___String_type;
    local_248 = &string___String_type;
    local_240 = &gostr_err;
    if (peVar21 == (error_itab *)0x0) {
      local_238 = (runtime__type *)0x0;
    }
    else {
      local_238 = peVar21->_type;
    }
    local_228 = &string___String_type;
    local_220 = &gostr_errCode;
    local_210 = runtime::runtime_convT64(mVar36.~r2);
    local_218 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar16);
  }
  mVar32.~r2 = (string)ZEXT816(0);
  mVar32.~r0 = 200;
  mVar32.~r1 = 0;
  return mVar32;
}

