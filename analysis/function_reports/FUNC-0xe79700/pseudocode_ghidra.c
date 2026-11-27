// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesSimpleDraw  (FUNC-0xe79700, entry 0xe79700)


/* WARNING: Removing unreachable block (ram,0x00e799b3) */
/* WARNING: Removing unreachable block (ram,0x00e79b64) */
/* WARNING: Removing unreachable block (ram,0x00e798d6) */
/* WARNING: Removing unreachable block (ram,0x00e79803) */
/* WARNING: Removing unreachable block (ram,0x00e79aa3) */
/* WARNING: Removing unreachable block (ram,0x00e7a479) */
/* WARNING: Removing unreachable block (ram,0x00e799f8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesSimpleDraw(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3f10 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2736
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesSimpleDraw(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesSimpleDraw(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesSimpleDraw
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
  app_internal_web_service_images_service_entity_ImagesSimpleDrawParam params;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar4;
  char cVar5;
  int iVar6;
  bytes_Buffer *pbVar7;
  unsafe_Pointer pvVar8;
  app_internal_web_service_images_service_entity_ImagesSimpleDrawParam *paVar9;
  interface___ (*paiVar10) [2];
  unsafe_Pointer pvVar11;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar12;
  string *psVar13;
  go_uber_org_zap_SugaredLogger *pgVar14;
  interface___ (*paiVar15) [1];
  void *in_RCX;
  int iVar16;
  runtime_itab *prVar17;
  uint64 val;
  undefined8 *puVar18;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar19;
  undefined8 uVar20;
  io_Reader r;
  runtime_iface rVar21;
  undefined1 auVar22 [16];
  string sVar23;
  string val_00;
  string sVar24;
  any v;
  string sVar25;
  any v_00;
  multireturn_int_int_string_ mVar26;
  multireturn_int_int_string_ mVar27;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn___byte_error_ mVar33;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar34;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  multireturn_bool_string_ mVar35;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_4b0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffbd0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar36;
  unsafe_Pointer in_stack_fffffffffffffbd8;
  char *in_stack_fffffffffffffbe0;
  int in_stack_fffffffffffffbe8;
  undefined1 in_stack_fffffffffffffbf0 [104];
  undefined1 in_stack_fffffffffffffc58 [24];
  undefined1 auStack_38e [230];
  runtime_itab *local_2a8;
  bytes_Buffer *pbStack_2a0;
  runtime_itab *local_298;
  bytes_Buffer *pbStack_290;
  int local_288;
  char *local_280;
  int local_278;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_270;
  internal_abi_Type *local_268;
  string *local_260;
  internal_abi_Type *local_258;
  unsafe_Pointer local_250;
  internal_abi_Type *local_248;
  string *local_240;
  string *local_238;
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
  runtime__type *local_1d8;
  unsafe_Pointer local_1d0;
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
  
  uVar20 = 0;
  pvVar11 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesSimpleDrawParam *
                       &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var: int samples@[???]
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
                       preReportRet@[???] */
  while (auStack_38e + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar6 + 0x40) == 0) {
    iVar16 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar19 = extraout_RDI;
  }
  else {
    iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar8 = *(unsafe_Pointer *)(iVar6 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar6 + 0x40));
    r.data = pvVar8;
    mVar33 = io::io_ReadAll(r);
    peVar19 = mVar33.~r1.tab;
    iVar16 = mVar33.~r0.cap;
    r.data = mVar33.~r0.len;
    r.tab = mVar33.~r0.array;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar16,peVar19);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar16;
  (pbVar7->buf).array = r.tab;
  rVar21.data = pbVar7;
  rVar21.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar21 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar21);
  if (rVar21.tab == (runtime_itab *)0x0) {
    local_2a8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2a0 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2a8);
    prVar17 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_298 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_290 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_298);
    prVar17 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar6 + 0x40) = prVar17;
  *(unsafe_Pointer *)(iVar6 + 0x48) = pvVar8;
  paVar9 = runtime::runtime_newobject
                     (&app/internal/web/service/images_service/entity::
                       app_internal_web_service_images_service_entity_ImagesSimpleDrawParam___Struct_type
                       .Type);
                    /* Unresolved local var: error err@[???] */
  auVar22 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesSimpleDrawParam___Pointer_type
                       ,paVar9);
  if (auVar22._0_8_ != 0) {
    sVar23 = (string)(**(code **)(auVar22._0_8_ + 0x18))(auVar22._8_8_);
    val_00 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar11 = runtime::runtime_convTstring(sVar23);
    (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar10)[0].data = pvVar11;
    pvVar11 = runtime::runtime_convTstring(val_00);
    (*paiVar10)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar10)[1].data = pvVar11;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar10;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar26.~r1 = 0x3e9;
    mVar26.~r0 = 400;
    mVar26.~r2.len = 0x24;
    mVar26.~r2.str = (uint8 *)s__011199dc;
    return mVar26;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar16;
  (pbVar7->buf).array = r.tab;
  i.data = pbVar7;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar21 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar21.tab == (runtime_itab *)0x0) {
    local_2a8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2a0 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2a8);
    prVar17 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_298 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_290 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_298);
    prVar17 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar6 + 0x40) = prVar17;
  *(unsafe_Pointer *)(iVar6 + 0x48) = pvVar8;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_120 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar20;
  apvStack_118[0] = pvVar11;
  runtime::runtime_duffzero_00474382(apvStack_118);
  vVar2.data = in_stack_fffffffffffffbd8;
  vVar2.tab = in_stack_fffffffffffffbd0;
  sVar23.len = in_stack_fffffffffffffbe8;
  sVar23.str = in_stack_fffffffffffffbe0;
  pmVar12 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar23);
  local_120 = in_stack_fffffffffffffbd0;
  runtime::runtime_duffcopy_004746d0(apvStack_118,auStackY_4b0 + 0x88);
  local_1a8 = local_120;
  runtime::runtime_duffcopy_004746d0(local_1a0,apvStack_118);
  if (pmVar12 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (paVar9->SafetyChecker != (bool *)0x0) {
      paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar10)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar10)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar10)[1].data = &gostr_safety_checker;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar10;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
      mVar27.~r1 = 0x3e9;
      mVar27.~r0 = 400;
      mVar27.~r2.len = 0x1a;
      mVar27.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar27;
    }
    iVar6 = 0;
    puVar18 = local_178;
    while ((iVar6 < local_170 &&
           ((puVar18[1] != (paVar9->Model).len ||
            (cVar5 = runtime::runtime_memequal((paVar9->Model).str,*puVar18), cVar5 == '\0'))))) {
      puVar18 = puVar18 + 4;
      iVar6 = iVar6 + 1;
    }
    pvVar11 = in_stack_fffffffffffffbd8;
    if (local_170 <= iVar6) {
      paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar10)[0].data = &gostr_check_param_model_not_allow_;
      pvVar11 = runtime::runtime_convTstring(paVar9->Model);
      (*paiVar10)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar10)[1].data = pvVar11;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar10;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar32.~r1 = 0x3e9;
      mVar32.~r0 = 400;
      mVar32.~r2.len = 0x20;
      mVar32.~r2.str = (uint8 *)s_model_011139c5;
      return mVar32;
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
                         .Type,&local_1a8);
    v.data = pvVar8;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar33 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar14 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_288);
    local_268 = &string___String_type;
    local_260 = &gostr_admManageApi_GetKeyInfo_response;
    sVar23 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar33.~r0.array,mVar33.~r0.len);
    local_250 = runtime::runtime_convTstring(sVar23);
    local_258 = &string___String_type;
    local_248 = &string___String_type;
    local_240 = &gostr_err;
    if (pmVar12 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_238 = (string *)0x0;
    }
    else {
      local_238 = (pmVar12->~r0).Message.array;
    }
    local_228 = &string___String_type;
    local_220 = &gostr_errCode;
    local_210 = runtime::runtime_convT64(val);
    local_218 = &int___Int_type;
    in_stack_fffffffffffffbe0 = (char *)0x0;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar14);
  }
  pvVar36 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)(paVar9->Model).str;
  runtime::runtime_duffcopy_004746d0(auStackY_4b0 + 0x88,&(paVar9->Model).len);
  params.Model.len = (int)pvVar11;
  params.Model.str = (uint8 *)pvVar36;
  params.InitImage = (string *)in_stack_fffffffffffffbe0;
  params.ImageFormat = (string *)in_stack_fffffffffffffbe8;
  params.InitText = (string *)in_stack_fffffffffffffbf0._0_8_;
  params.ApplyType.str = (uint8 *)in_stack_fffffffffffffbf0._8_8_;
  params.ApplyType.len = in_stack_fffffffffffffbf0._16_8_;
  params.SafetyChecker = (bool *)in_stack_fffffffffffffbf0._24_8_;
  params.SafetyCheckScene = (string *)in_stack_fffffffffffffbf0._32_8_;
  params.SrcS3 = (string *)in_stack_fffffffffffffbf0._40_8_;
  params.SrcS3OriginalName = (string *)in_stack_fffffffffffffbf0._48_8_;
  params.MMApiBaseParam.ApiUser.str = (uint8 *)in_stack_fffffffffffffbf0._56_8_;
  params.MMApiBaseParam.ApiUser.len = in_stack_fffffffffffffbf0._64_8_;
  params.MMApiBaseParam.Qid.str = (uint8 *)in_stack_fffffffffffffbf0._72_8_;
  params.MMApiBaseParam.Qid.len = in_stack_fffffffffffffbf0._80_8_;
  params.MMApiBaseParam.Mid.str = (uint8 *)in_stack_fffffffffffffbf0._88_8_;
  params.MMApiBaseParam.Mid.len = in_stack_fffffffffffffbf0._96_8_;
  mVar35 = app_internal_router_middleware_checkParamRangeForImagesSimpleDraw(params);
  if (mVar35.~r0 != false) {
    paiVar15 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar15)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar15)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar15;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar31.~r1 = 0x3e9;
    mVar31.~r0 = 400;
    mVar31.~r2 = mVar35.~r1;
    return mVar31;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar25 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_c8);
  local_88 = (paVar9->Model).str;
  local_80 = (paVar9->Model).len;
  local_68 = 1;
  local_58 = 0x200;
  local_60 = 0x200;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_30 = sVar25;
  local_98 = sVar24;
  runtime::runtime_duffcopy_004746c2(auStackY_4b0 + 0x80,&local_98);
  vVar3.data = pvVar11;
  vVar3.tab = pvVar36;
  aVar4.KeyVal.len = in_stack_fffffffffffffbe8;
  aVar4.KeyVal.str = in_stack_fffffffffffffbe0;
  aVar4.Model.str = (char *)in_stack_fffffffffffffbf0._0_8_;
  aVar4.Model.len = in_stack_fffffffffffffbf0._8_8_;
  aVar4.UseTokensReq = in_stack_fffffffffffffbf0._16_8_;
  aVar4.UseTokensRep = in_stack_fffffffffffffbf0._24_8_;
  aVar4.Images = in_stack_fffffffffffffbf0._32_8_;
  aVar4.ImgW = in_stack_fffffffffffffbf0._40_8_;
  aVar4.ImgH = in_stack_fffffffffffffbf0._48_8_;
  aVar4.ReqId.str = (char *)in_stack_fffffffffffffbf0._56_8_;
  aVar4.ReqId.len = in_stack_fffffffffffffbf0._64_8_;
  aVar4.UserId.str = (char *)in_stack_fffffffffffffbf0._72_8_;
  aVar4.UserId.len = in_stack_fffffffffffffbf0._80_8_;
  aVar4.Action.str = (char *)in_stack_fffffffffffffbf0._88_8_;
  aVar4.Action.len = in_stack_fffffffffffffbf0._96_8_;
  aVar4.Quality.str = (char *)in_stack_fffffffffffffc58._0_8_;
  aVar4.Quality.len = in_stack_fffffffffffffc58._8_8_;
  aVar4.OrgId = in_stack_fffffffffffffc58._16_8_;
  mVar34 = (*pPVar1)(self_00,vVar3,aVar4);
  local_1d0 = mVar34.~r1.data;
  peVar19 = mVar34.~r1.tab;
  local_270.Pid = mVar34.~r0.Data.Pid;
  local_278 = mVar34.~r0.Message.len;
  local_280 = mVar34.~r0.Message.str;
  local_288 = mVar34.~r0.Errno;
  if (peVar19 == (error_itab *)0x0) {
    if (local_288 == 0x7598) {
      psVar13 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar29.~r1 = 0x3ec;
      mVar29.~r0 = 0x191;
      mVar29.~r2 = *psVar13;
      return mVar29;
    }
    if (local_288 == 0x7597) {
      psVar13 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar28.~r1 = 0x3ee;
      mVar28.~r0 = 0x191;
      mVar28.~r2 = *psVar13;
      return mVar28;
    }
    pvVar11 = runtime::runtime_convT64(local_270.Pid);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar11);
  }
  else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar11 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
                          .Type,&local_288);
    v_00.data = pvVar11;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar33 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar14 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_228);
    local_208 = &string___String_type;
    local_200 = &gostr_admManageApi_PreReportUse_respon;
    sVar23 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar33.~r0.array,mVar33.~r0.len);
    local_1f0 = runtime::runtime_convTstring(sVar23);
    local_1f8 = &string___String_type;
    local_1e8 = &string___String_type;
    local_1e0 = &gostr_err;
    if (peVar19 == (error_itab *)0x0) {
      local_1d8 = (runtime__type *)0x0;
    }
    else {
      local_1d8 = peVar19->_type;
    }
    local_1c8 = &string___String_type;
    local_1c0 = &gostr_errCode;
    local_1b0 = runtime::runtime_convT64(mVar34.~r2);
    local_1b8 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar14);
  }
  mVar30.~r2 = (string)ZEXT816(0);
  mVar30.~r0 = 200;
  mVar30.~r1 = 0;
  return mVar30;
}

