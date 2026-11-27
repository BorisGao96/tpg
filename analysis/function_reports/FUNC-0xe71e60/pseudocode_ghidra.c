// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesInfer  (FUNC-0xe71e60, entry 0xe71e60)


/* WARNING: Removing unreachable block (ram,0x00e72113) */
/* WARNING: Removing unreachable block (ram,0x00e722c4) */
/* WARNING: Removing unreachable block (ram,0x00e72036) */
/* WARNING: Removing unreachable block (ram,0x00e71f63) */
/* WARNING: Removing unreachable block (ram,0x00e72203) */
/* WARNING: Removing unreachable block (ram,0x00e72bb9) */
/* WARNING: Removing unreachable block (ram,0x00e72158) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesInfer(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3bf8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2045
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesInfer(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesInfer(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesInfer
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
  app_internal_web_service_images_service_entity_ImagesInferParam params;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar4;
  char cVar5;
  int iVar6;
  bytes_Buffer *pbVar7;
  unsafe_Pointer pvVar8;
  app_internal_web_service_images_service_entity_ImagesInferParam *src;
  interface___ (*paiVar9) [2];
  unsafe_Pointer pvVar10;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar11;
  string *psVar12;
  go_uber_org_zap_SugaredLogger *pgVar13;
  interface___ (*paiVar14) [1];
  void *in_RCX;
  int iVar15;
  runtime_itab *prVar16;
  uint64 val;
  undefined8 *puVar17;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar18;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar19;
  io_Reader r;
  runtime_iface rVar20;
  undefined1 auVar21 [16];
  string sVar22;
  string val_00;
  string sVar23;
  any v;
  string sVar24;
  any v_00;
  multireturn_int_int_string_ mVar25;
  multireturn_int_int_string_ mVar26;
  multireturn_int_int_string_ mVar27;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn___byte_error_ mVar32;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar33;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  multireturn_bool_string_ mVar34;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_4b0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffbd0;
  unsafe_Pointer in_stack_fffffffffffffbd8;
  char *in_stack_fffffffffffffbe0;
  int in_stack_fffffffffffffbe8;
  undefined1 in_stack_fffffffffffffbf0 [128];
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
  
  pvVar19 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  pvVar10 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesInferParam *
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
    iVar15 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar18 = extraout_RDI;
  }
  else {
    iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar8 = *(unsafe_Pointer *)(iVar6 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar6 + 0x40));
    r.data = pvVar8;
    mVar32 = io::io_ReadAll(r);
    peVar18 = mVar32.~r1.tab;
    iVar15 = mVar32.~r0.cap;
    r.data = mVar32.~r0.len;
    r.tab = mVar32.~r0.array;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar15,peVar18);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar15;
  (pbVar7->buf).array = r.tab;
  rVar20.data = pbVar7;
  rVar20.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar20 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar20);
  if (rVar20.tab == (runtime_itab *)0x0) {
    local_2a8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2a0 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2a8);
    prVar16 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_298 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_290 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_298);
    prVar16 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar6 + 0x40) = prVar16;
  *(unsafe_Pointer *)(iVar6 + 0x48) = pvVar8;
  src = runtime::runtime_newobject
                  (&app/internal/web/service/images_service/entity::
                    app_internal_web_service_images_service_entity_ImagesInferParam___Struct_type.
                    Type);
                    /* Unresolved local var: error err@[???] */
  auVar21 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesInferParam___Pointer_type
                       ,src);
  if (auVar21._0_8_ != 0) {
    sVar22 = (string)(**(code **)(auVar21._0_8_ + 0x18))(auVar21._8_8_);
    val_00 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar9 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar10 = runtime::runtime_convTstring(sVar22);
    (*paiVar9)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar9)[0].data = pvVar10;
    pvVar10 = runtime::runtime_convTstring(val_00);
    (*paiVar9)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar9)[1].data = pvVar10;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar9;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar25.~r1 = 0x3e9;
    mVar25.~r0 = 400;
    mVar25.~r2.len = 0x24;
    mVar25.~r2.str = (uint8 *)s__011199dc;
    return mVar25;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar15;
  (pbVar7->buf).array = r.tab;
  i.data = pbVar7;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar20 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar20.tab == (runtime_itab *)0x0) {
    local_2a8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2a0 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2a8);
    prVar16 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_298 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_290 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_298);
    prVar16 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar6 + 0x40) = prVar16;
  *(unsafe_Pointer *)(iVar6 + 0x48) = pvVar8;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar23 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_120 = pvVar19;
  apvStack_118[0] = pvVar10;
  runtime::runtime_duffzero_00474382(apvStack_118);
  vVar2.data = in_stack_fffffffffffffbd8;
  vVar2.tab = in_stack_fffffffffffffbd0;
  sVar22.len = in_stack_fffffffffffffbe8;
  sVar22.str = in_stack_fffffffffffffbe0;
  pmVar11 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar22);
  local_120 = in_stack_fffffffffffffbd0;
  runtime::runtime_duffcopy_004746d0(apvStack_118,auStackY_4b0 + 0x88);
  local_1a8 = local_120;
  runtime::runtime_duffcopy_004746d0(local_1a0,apvStack_118);
  if (pmVar11 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (src->SafetyChecker != (bool *)0x0) {
      paiVar9 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar9)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar9)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar9)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar9)[1].data = &gostr_safety_checker;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar9;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
      mVar26.~r1 = 0x3e9;
      mVar26.~r0 = 400;
      mVar26.~r2.len = 0x1a;
      mVar26.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar26;
    }
    iVar6 = 0;
    puVar17 = local_178;
    while ((iVar6 < local_170 &&
           ((puVar17[1] != (src->Model).len ||
            (cVar5 = runtime::runtime_memequal((src->Model).str,*puVar17), cVar5 == '\0'))))) {
      puVar17 = puVar17 + 4;
      iVar6 = iVar6 + 1;
    }
    pvVar19 = in_stack_fffffffffffffbd0;
    pvVar10 = in_stack_fffffffffffffbd8;
    if (local_170 <= iVar6) {
      paiVar9 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar9)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar9)[0].data = &gostr_check_param_model_not_allow_;
      pvVar10 = runtime::runtime_convTstring(src->Model);
      (*paiVar9)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar9)[1].data = pvVar10;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar9;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar31.~r1 = 0x3e9;
      mVar31.~r0 = 400;
      mVar31.~r2.len = 0x20;
      mVar31.~r2.str = (uint8 *)s_model_011139c5;
      return mVar31;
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
    mVar32 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar13 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_288);
    local_268 = &string___String_type;
    local_260 = &gostr_admManageApi_GetKeyInfo_response;
    sVar22 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar32.~r0.array,mVar32.~r0.len);
    local_250 = runtime::runtime_convTstring(sVar22);
    local_258 = &string___String_type;
    local_248 = &string___String_type;
    local_240 = &gostr_err;
    if (pmVar11 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_238 = (string *)0x0;
    }
    else {
      local_238 = (pmVar11->~r0).Message.array;
    }
    local_228 = &string___String_type;
    local_220 = &gostr_errCode;
    local_210 = runtime::runtime_convT64(val);
    local_218 = &int___Int_type;
    in_stack_fffffffffffffbe0 = (char *)0x0;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar13);
  }
  runtime::runtime_duffcopy_004746b4(auStackY_4b0 + 0x80,src);
  params.Model.len = (int)pvVar10;
  params.Model.str = (uint8 *)pvVar19;
  params.InitImage.str = (uint8 *)in_stack_fffffffffffffbe0;
  params.InitImage.len = in_stack_fffffffffffffbe8;
  params.ImageFormat = (string *)in_stack_fffffffffffffbf0._0_8_;
  params.ApplyType = (string *)in_stack_fffffffffffffbf0._8_8_;
  params.SafetyChecker = (bool *)in_stack_fffffffffffffbf0._16_8_;
  params.SafetyCheckScene = (string *)in_stack_fffffffffffffbf0._24_8_;
  params.ImageOutputFormat = (string *)in_stack_fffffffffffffbf0._32_8_;
  params.SelectOutput = (string *)in_stack_fffffffffffffbf0._40_8_;
  params.SrcS3 = (string *)in_stack_fffffffffffffbf0._48_8_;
  params.SrcS3OriginalName = (string *)in_stack_fffffffffffffbf0._56_8_;
  params.SkipCache = (bool *)in_stack_fffffffffffffbf0._64_8_;
  params.ReqModelProtocol = (string *)in_stack_fffffffffffffbf0._72_8_;
  params.MMApiBaseParam.ApiUser.str = (uint8 *)in_stack_fffffffffffffbf0._80_8_;
  params.MMApiBaseParam.ApiUser.len = in_stack_fffffffffffffbf0._88_8_;
  params.MMApiBaseParam.Qid.str = (uint8 *)in_stack_fffffffffffffbf0._96_8_;
  params.MMApiBaseParam.Qid.len = in_stack_fffffffffffffbf0._104_8_;
  params.MMApiBaseParam.Mid.str = (uint8 *)in_stack_fffffffffffffbf0._112_8_;
  params.MMApiBaseParam.Mid.len = in_stack_fffffffffffffbf0._120_8_;
  mVar34 = app_internal_router_middleware_checkParamRangeForImagesInfer(params);
  if (mVar34.~r0 != false) {
    paiVar14 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar14)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar14)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar14;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar30.~r1 = 0x3e9;
    mVar30.~r0 = 400;
    mVar30.~r2 = mVar34.~r1;
    return mVar30;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar24 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_c8);
  local_88 = (src->Model).str;
  local_80 = (src->Model).len;
  local_68 = 1;
  local_58 = 0x200;
  local_60 = 0x200;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_30 = sVar24;
  local_98 = sVar23;
  runtime::runtime_duffcopy_004746c2(auStackY_4b0 + 0x80,&local_98);
  vVar3.data = pvVar10;
  vVar3.tab = pvVar19;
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
  aVar4.Quality.str = (char *)in_stack_fffffffffffffbf0._104_8_;
  aVar4.Quality.len = in_stack_fffffffffffffbf0._112_8_;
  aVar4.OrgId = in_stack_fffffffffffffbf0._120_8_;
  mVar33 = (*pPVar1)(self_00,vVar3,aVar4);
  local_1d0 = mVar33.~r1.data;
  peVar18 = mVar33.~r1.tab;
  local_270.Pid = mVar33.~r0.Data.Pid;
  local_278 = mVar33.~r0.Message.len;
  local_280 = mVar33.~r0.Message.str;
  local_288 = mVar33.~r0.Errno;
  if (peVar18 == (error_itab *)0x0) {
    if (local_288 == 0x7598) {
      psVar12 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar28.~r1 = 0x3ec;
      mVar28.~r0 = 0x191;
      mVar28.~r2 = *psVar12;
      return mVar28;
    }
    if (local_288 == 0x7597) {
      psVar12 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar27.~r1 = 0x3ee;
      mVar27.~r0 = 0x191;
      mVar27.~r2 = *psVar12;
      return mVar27;
    }
    pvVar10 = runtime::runtime_convT64(local_270.Pid);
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
                          .Type,&local_288);
    v_00.data = pvVar10;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar32 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar13 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_228);
    local_208 = &string___String_type;
    local_200 = &gostr_admManageApi_PreReportUse_respon;
    sVar22 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar32.~r0.array,mVar32.~r0.len);
    local_1f0 = runtime::runtime_convTstring(sVar22);
    local_1f8 = &string___String_type;
    local_1e8 = &string___String_type;
    local_1e0 = &gostr_err;
    if (peVar18 == (error_itab *)0x0) {
      local_1d8 = (runtime__type *)0x0;
    }
    else {
      local_1d8 = peVar18->_type;
    }
    local_1c8 = &string___String_type;
    local_1c0 = &gostr_errCode;
    local_1b0 = runtime::runtime_convT64(mVar33.~r2);
    local_1b8 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar13);
  }
  mVar29.~r2 = (string)ZEXT816(0);
  mVar29.~r0 = 200;
  mVar29.~r1 = 0;
  return mVar29;
}

