// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesDocument  (FUNC-0xe6d620, entry 0xe6d620)


/* WARNING: Removing unreachable block (ram,0x00e6d8d3) */
/* WARNING: Removing unreachable block (ram,0x00e6da84) */
/* WARNING: Removing unreachable block (ram,0x00e6d7f6) */
/* WARNING: Removing unreachable block (ram,0x00e6d723) */
/* WARNING: Removing unreachable block (ram,0x00e6d9c3) */
/* WARNING: Removing unreachable block (ram,0x00e6e3b9) */
/* WARNING: Removing unreachable block (ram,0x00e6d918) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesDocument(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3a40 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1629
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesDocument(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesDocument(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesDocument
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
  int iVar7;
  bytes_Buffer *pbVar8;
  unsafe_Pointer pvVar9;
  app_internal_web_service_images_service_entity_ImagesDocumentParam *paVar10;
  interface___ (*paiVar11) [2];
  unsafe_Pointer pvVar12;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar13;
  string *psVar14;
  go_uber_org_zap_SugaredLogger *pgVar15;
  interface___ (*paiVar16) [1];
  void *in_RCX;
  int iVar17;
  runtime_itab *prVar18;
  uint64 val;
  undefined8 *puVar19;
  runtime_itab *in_RBX;
  uint8 *puVar20;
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
  string *local_2d0;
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
  runtime__type *local_270;
  unsafe_Pointer local_268;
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
  undefined1 local_98 [64];
  int *local_58;
  
  pvVar22 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  pvVar12 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesDocumentParam *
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
  while (auStack_426 + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar7 + 0x40) == 0) {
    iVar17 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar21 = extraout_RDI;
  }
  else {
    iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar9 = *(unsafe_Pointer *)(iVar7 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar7 + 0x40));
    r.data = pvVar9;
    mVar35 = io::io_ReadAll(r);
    peVar21 = mVar35.~r1.tab;
    iVar17 = mVar35.~r0.cap;
    r.data = mVar35.~r0.len;
    r.tab = mVar35.~r0.array;
  }
  iVar7 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar17,peVar21);
  pbVar8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar8->buf).len = r.data;
  (pbVar8->buf).cap = iVar17;
  (pbVar8->buf).array = r.tab;
  rVar23.data = pbVar8;
  rVar23.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar23 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar23);
  if (rVar23.tab == (runtime_itab *)0x0) {
    local_340 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_338 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_340);
    prVar18 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_330 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_328 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_330);
    prVar18 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar7 + 0x40) = prVar18;
  *(unsafe_Pointer *)(iVar7 + 0x48) = pvVar9;
  paVar10 = runtime::runtime_newobject
                      (&app/internal/web/service/images_service/entity::
                        app_internal_web_service_images_service_entity_ImagesDocumentParam___Struct_type
                        .Type);
                    /* Unresolved local var: error err@[???] */
  auVar24 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesDocumentParam___Pointer_type
                       ,paVar10);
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
  iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar8->buf).len = r.data;
  (pbVar8->buf).cap = iVar17;
  (pbVar8->buf).array = r.tab;
  i.data = pbVar8;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar23 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar23.tab == (runtime_itab *)0x0) {
    local_340 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_338 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_340);
    prVar18 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_330 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_328 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_330);
    prVar18 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar7 + 0x40) = prVar18;
  *(unsafe_Pointer *)(iVar7 + 0x48) = pvVar9;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar26 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_1b8 = pvVar22;
  apvStack_1b0[0] = pvVar12;
  runtime::runtime_duffzero_00474382(apvStack_1b0);
  vVar2.data = in_stack_fffffffffffffb40;
  vVar2.tab = in_stack_fffffffffffffb38;
  sVar25.len = in_stack_fffffffffffffb50;
  sVar25.str = in_stack_fffffffffffffb48;
  pmVar13 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar25);
  local_1b8 = in_stack_fffffffffffffb38;
  runtime::runtime_duffcopy_004746d0(apvStack_1b0,auStackY_548 + 0x88);
  local_240 = local_1b8;
  runtime::runtime_duffcopy_004746d0(local_238,apvStack_1b0);
  if (pmVar13 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (paVar10->SafetyChecker != (bool *)0x0) {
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
    iVar7 = 0;
    puVar19 = local_210;
    while ((iVar7 < local_208 &&
           ((puVar19[1] != (paVar10->Model).len ||
            (cVar6 = runtime::runtime_memequal((paVar10->Model).str,*puVar19), cVar6 == '\0'))))) {
      puVar19 = puVar19 + 4;
      iVar7 = iVar7 + 1;
    }
    pvVar22 = in_stack_fffffffffffffb38;
    pvVar12 = in_stack_fffffffffffffb40;
    if (local_208 <= iVar7) {
      paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[0].data = &gostr_check_param_model_not_allow_;
      pvVar12 = runtime::runtime_convTstring(paVar10->Model);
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
    pvVar9 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                         .Type,&local_240);
    v.data = pvVar9;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar35 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar15 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_320);
    local_300 = &string___String_type;
    local_2f8 = &gostr_admManageApi_GetKeyInfo_response;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar35.~r0.array,mVar35.~r0.len);
    local_2e8 = runtime::runtime_convTstring(sVar25);
    local_2f0 = &string___String_type;
    local_2e0 = &string___String_type;
    local_2d8 = &gostr_err;
    if (pmVar13 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_2d0 = (string *)0x0;
    }
    else {
      local_2d0 = (pmVar13->~r0).Message.array;
    }
    local_2c0 = &string___String_type;
    local_2b8 = &gostr_errCode;
    local_2a8 = runtime::runtime_convT64(val);
    local_2b0 = &int___Int_type;
    in_stack_fffffffffffffb48 = (char *)0x0;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar15);
  }
  local_a0 = (paVar10->Model).str;
  runtime::runtime_duffcopy_004746c2(local_98,&(paVar10->Model).len);
  if ((local_58 == (int *)0x0) || (*local_58 - 1U < 10)) {
    bVar5 = false;
    iVar7 = 0;
    puVar20 = (uint8 *)0x0;
  }
  else {
    bVar5 = true;
    iVar7 = 0x1a;
    puVar20 = &DAT_0110b231;
  }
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
    mVar33.~r1 = 0x3e9;
    mVar33.~r0 = 400;
    mVar33.~r2.len = iVar7;
    mVar33.~r2.str = puVar20;
    return mVar33;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar27 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_160);
  local_120 = (paVar10->Model).str;
  local_118 = (paVar10->Model).len;
  local_100 = 1;
  local_f0 = 0x200;
  local_f8 = 0x200;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_c8 = sVar27;
  local_130 = sVar26;
  runtime::runtime_duffcopy_004746c2(auStackY_548 + 0x80,&local_130);
  vVar3.data = pvVar12;
  vVar3.tab = pvVar22;
  aVar4.KeyVal.len = in_stack_fffffffffffffb50;
  aVar4.KeyVal.str = in_stack_fffffffffffffb48;
  aVar4.Model.str = (char *)in_stack_fffffffffffffb58._0_8_;
  aVar4.Model.len = in_stack_fffffffffffffb58._8_8_;
  aVar4.UseTokensReq = in_stack_fffffffffffffb58._16_8_;
  aVar4.UseTokensRep = in_stack_fffffffffffffb58._24_8_;
  aVar4.Images = in_stack_fffffffffffffb58._32_8_;
  aVar4.ImgW = in_stack_fffffffffffffb58._40_8_;
  aVar4.ImgH = in_stack_fffffffffffffb58._48_8_;
  aVar4.ReqId.str = (char *)in_stack_fffffffffffffb58._56_8_;
  aVar4.ReqId.len = in_stack_fffffffffffffb58._64_8_;
  aVar4.UserId.str = (char *)in_stack_fffffffffffffb58._72_8_;
  aVar4.UserId.len = in_stack_fffffffffffffb58._80_8_;
  aVar4.Action.str = (char *)in_stack_fffffffffffffb58._88_8_;
  aVar4.Action.len = in_stack_fffffffffffffb58._96_8_;
  aVar4.Quality.str = (char *)in_stack_fffffffffffffb58._104_8_;
  aVar4.Quality.len = in_stack_fffffffffffffb58._112_8_;
  aVar4.OrgId = in_stack_fffffffffffffb58._120_8_;
  mVar36 = (*pPVar1)(self_00,vVar3,aVar4);
  local_268 = mVar36.~r1.data;
  peVar21 = mVar36.~r1.tab;
  local_308.Pid = mVar36.~r0.Data.Pid;
  local_310 = mVar36.~r0.Message.len;
  local_318 = mVar36.~r0.Message.str;
  local_320 = mVar36.~r0.Errno;
  if (peVar21 == (error_itab *)0x0) {
    if (local_320 == 0x7598) {
      psVar14 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar31.~r1 = 0x3ec;
      mVar31.~r0 = 0x191;
      mVar31.~r2 = *psVar14;
      return mVar31;
    }
    if (local_320 == 0x7597) {
      psVar14 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar30.~r1 = 0x3ee;
      mVar30.~r0 = 0x191;
      mVar30.~r2 = *psVar14;
      return mVar30;
    }
    pvVar12 = runtime::runtime_convT64(local_308.Pid);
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
                          .Type,&local_320);
    v_00.data = pvVar12;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar35 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar15 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_2c0);
    local_2a0 = &string___String_type;
    local_298 = &gostr_admManageApi_PreReportUse_respon;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar35.~r0.array,mVar35.~r0.len);
    local_288 = runtime::runtime_convTstring(sVar25);
    local_290 = &string___String_type;
    local_280 = &string___String_type;
    local_278 = &gostr_err;
    if (peVar21 == (error_itab *)0x0) {
      local_270 = (runtime__type *)0x0;
    }
    else {
      local_270 = peVar21->_type;
    }
    local_260 = &string___String_type;
    local_258 = &gostr_errCode;
    local_248 = runtime::runtime_convT64(mVar36.~r2);
    local_250 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar15);
  }
  mVar32.~r2 = (string)ZEXT816(0);
  mVar32.~r0 = 200;
  mVar32.~r1 = 0;
  return mVar32;
}

