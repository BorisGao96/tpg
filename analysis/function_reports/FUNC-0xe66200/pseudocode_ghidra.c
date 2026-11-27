// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImages  (FUNC-0xe66200, entry 0xe66200)


/* WARNING: Removing unreachable block (ram,0x00e664b3) */
/* WARNING: Removing unreachable block (ram,0x00e66664) */
/* WARNING: Removing unreachable block (ram,0x00e663d6) */
/* WARNING: Removing unreachable block (ram,0x00e66303) */
/* WARNING: Removing unreachable block (ram,0x00e665a3) */
/* WARNING: Removing unreachable block (ram,0x00e66fd9) */
/* WARNING: Removing unreachable block (ram,0x00e664f8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImages(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f2f48 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:910
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImages(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImages(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__checkParamForImages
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
  app_internal_web_service_images_service_entity_ImagesText2ImgParam params;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar4;
  char cVar5;
  int iVar6;
  bytes_Buffer *pbVar7;
  unsafe_Pointer pvVar8;
  app_internal_web_service_images_service_entity_ImagesText2ImgParam *paVar9;
  interface___ (*paiVar10) [2];
  unsafe_Pointer pvVar11;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar12;
  string *psVar13;
  go_uber_org_zap_SugaredLogger *pgVar14;
  interface___ (*paiVar15) [1];
  void *in_RCX;
  runtime_itab *prVar16;
  uint64 val;
  int iVar17;
  undefined8 *puVar18;
  runtime_itab *in_RBX;
  int iVar19;
  error_itab *extraout_RDI;
  error_itab *peVar20;
  int iVar21;
  undefined8 uVar22;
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
  multireturn_bool_string_ mVar37;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_4e0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffba0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar38;
  unsafe_Pointer in_stack_fffffffffffffba8;
  char *in_stack_fffffffffffffbb0;
  int in_stack_fffffffffffffbb8;
  undefined1 in_stack_fffffffffffffbc0 [128];
  undefined1 in_stack_fffffffffffffc40 [40];
  undefined1 auStack_396 [238];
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
  int local_68;
  int local_60;
  int local_58;
  string local_30;
  
  uVar22 = 0;
  pvVar11 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int height@[???]
                       Unresolved local var: int width@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesText2ImgParam *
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
  while (auStack_396 + -0x4a <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar6 + 0x40) == 0) {
    iVar17 = 0;
    iVar19 = 0;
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
    mVar35 = io::io_ReadAll(r);
    peVar20 = mVar35.~r1.tab;
    iVar17 = mVar35.~r0.cap;
    iVar19 = mVar35.~r0.len;
    r.tab = mVar35.~r0.array;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,iVar19,iVar17,peVar20);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = iVar19;
  (pbVar7->buf).cap = iVar17;
  (pbVar7->buf).array = r.tab;
  rVar23.data = pbVar7;
  rVar23.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar23 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar23);
  if (rVar23.tab == (runtime_itab *)0x0) {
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
  paVar9 = runtime::runtime_newobject
                     (&app/internal/web/service/images_service/entity::
                       app_internal_web_service_images_service_entity_ImagesText2ImgParam___Struct_type
                       .Type);
                    /* Unresolved local var: error err@[???] */
  auVar24 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesText2ImgParam___Pointer_type
                       ,paVar9);
  if (auVar24._0_8_ != 0) {
    sVar25 = (string)(**(code **)(auVar24._0_8_ + 0x18))(auVar24._8_8_);
    val_00 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar11 = runtime::runtime_convTstring(sVar25);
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
    mVar28.~r1 = 0x3e9;
    mVar28.~r0 = 400;
    mVar28.~r2.len = 0x24;
    mVar28.~r2.str = (uint8 *)s__011199dc;
    return mVar28;
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = iVar19;
  (pbVar7->buf).cap = iVar17;
  (pbVar7->buf).array = r.tab;
  i.data = pbVar7;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar23 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar23.tab == (runtime_itab *)0x0) {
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
  sVar26 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_120 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar22;
  apvStack_118[0] = pvVar11;
  runtime::runtime_duffzero_00474382(apvStack_118);
  vVar2.data = in_stack_fffffffffffffba8;
  vVar2.tab = in_stack_fffffffffffffba0;
  sVar25.len = in_stack_fffffffffffffbb8;
  sVar25.str = in_stack_fffffffffffffbb0;
  pmVar12 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar25);
  local_120 = in_stack_fffffffffffffba0;
  runtime::runtime_duffcopy_004746d0(apvStack_118,auStackY_4e0 + 0x88);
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
      mVar29.~r1 = 0x3e9;
      mVar29.~r0 = 400;
      mVar29.~r2.len = 0x1a;
      mVar29.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar29;
    }
    iVar6 = 0;
    puVar18 = local_178;
    while ((iVar6 < local_170 &&
           ((puVar18[1] != (paVar9->Model).len ||
            (cVar5 = runtime::runtime_memequal((paVar9->Model).str,*puVar18), cVar5 == '\0'))))) {
      puVar18 = puVar18 + 4;
      iVar6 = iVar6 + 1;
    }
    pvVar11 = in_stack_fffffffffffffba8;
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
    mVar35 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar14 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_288);
    local_268 = &string___String_type;
    local_260 = &gostr_admManageApi_GetKeyInfo_response;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar35.~r0.array,mVar35.~r0.len);
    local_250 = runtime::runtime_convTstring(sVar25);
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
    in_stack_fffffffffffffbb0 = (char *)0x0;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar14);
  }
  pvVar38 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)(paVar9->Model).str;
  runtime::runtime_duffcopy_00474698(auStackY_4e0 + 0x88,&(paVar9->Model).len);
  params.Model.len = (int)pvVar11;
  params.Model.str = (uint8 *)pvVar38;
  params.Style.str = (uint8 *)in_stack_fffffffffffffbb0;
  params.Style.len = in_stack_fffffffffffffbb8;
  params.Prompt.str = (uint8 *)in_stack_fffffffffffffbc0._0_8_;
  params.Prompt.len = in_stack_fffffffffffffbc0._8_8_;
  params.NegativePrompt.str = (uint8 *)in_stack_fffffffffffffbc0._16_8_;
  params.NegativePrompt.len = in_stack_fffffffffffffbc0._24_8_;
  params.InitImage.str = (uint8 *)in_stack_fffffffffffffbc0._32_8_;
  params.InitImage.len = in_stack_fffffffffffffbc0._40_8_;
  params.Width = (int *)in_stack_fffffffffffffbc0._48_8_;
  params.Height = (int *)in_stack_fffffffffffffbc0._56_8_;
  params.Samples = (int *)in_stack_fffffffffffffbc0._64_8_;
  params.NumInferenceSteps = (int *)in_stack_fffffffffffffbc0._72_8_;
  params.Seed = (int *)in_stack_fffffffffffffbc0._80_8_;
  params.GuidanceScale = (float64 *)in_stack_fffffffffffffbc0._88_8_;
  params.SafetyChecker = (bool *)in_stack_fffffffffffffbc0._96_8_;
  params.EnhancePrompt = (bool *)in_stack_fffffffffffffbc0._104_8_;
  params.Strength = (float64 *)in_stack_fffffffffffffbc0._112_8_;
  params.MMApiBaseParam.ApiUser.str = (uint8 *)in_stack_fffffffffffffbc0._120_8_;
  params.MMApiBaseParam.ApiUser.len = in_stack_fffffffffffffc40._0_8_;
  params.MMApiBaseParam.Qid.str = (uint8 *)in_stack_fffffffffffffc40._8_8_;
  params.MMApiBaseParam.Qid.len = in_stack_fffffffffffffc40._16_8_;
  params.MMApiBaseParam.Mid.str = (uint8 *)in_stack_fffffffffffffc40._24_8_;
  params.MMApiBaseParam.Mid.len = in_stack_fffffffffffffc40._32_8_;
  mVar37 = app_internal_router_middleware_checkParamRangeForImages(params);
  if (mVar37.~r0 != false) {
    paiVar15 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar15)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar15)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar15;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar33.~r1 = 0x3e9;
    mVar33.~r0 = 400;
    mVar33.~r2 = mVar37.~r1;
    return mVar33;
  }
  if (paVar9->Samples == (int *)0x0) {
    iVar17 = 1;
  }
  else {
    iVar17 = *paVar9->Samples;
  }
  if (paVar9->Height == (int *)0x0) {
    iVar19 = 0x200;
  }
  else {
    iVar19 = *paVar9->Height;
  }
  if (paVar9->Width == (int *)0x0) {
    iVar21 = 0x200;
  }
  else {
    iVar21 = *paVar9->Width;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar27 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_c8);
  local_88 = (paVar9->Model).str;
  local_80 = (paVar9->Model).len;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_68 = iVar17;
  local_60 = iVar21;
  local_58 = iVar19;
  local_30 = sVar27;
  local_98 = sVar26;
  runtime::runtime_duffcopy_004746c2(auStackY_4e0 + 0x80,&local_98);
  vVar3.data = pvVar11;
  vVar3.tab = pvVar38;
  aVar4.KeyVal.len = in_stack_fffffffffffffbb8;
  aVar4.KeyVal.str = in_stack_fffffffffffffbb0;
  aVar4.Model.str = (char *)in_stack_fffffffffffffbc0._0_8_;
  aVar4.Model.len = in_stack_fffffffffffffbc0._8_8_;
  aVar4.UseTokensReq = in_stack_fffffffffffffbc0._16_8_;
  aVar4.UseTokensRep = in_stack_fffffffffffffbc0._24_8_;
  aVar4.Images = in_stack_fffffffffffffbc0._32_8_;
  aVar4.ImgW = in_stack_fffffffffffffbc0._40_8_;
  aVar4.ImgH = in_stack_fffffffffffffbc0._48_8_;
  aVar4.ReqId.str = (char *)in_stack_fffffffffffffbc0._56_8_;
  aVar4.ReqId.len = in_stack_fffffffffffffbc0._64_8_;
  aVar4.UserId.str = (char *)in_stack_fffffffffffffbc0._72_8_;
  aVar4.UserId.len = in_stack_fffffffffffffbc0._80_8_;
  aVar4.Action.str = (char *)in_stack_fffffffffffffbc0._88_8_;
  aVar4.Action.len = in_stack_fffffffffffffbc0._96_8_;
  aVar4.Quality.str = (char *)in_stack_fffffffffffffbc0._104_8_;
  aVar4.Quality.len = in_stack_fffffffffffffbc0._112_8_;
  aVar4.OrgId = in_stack_fffffffffffffbc0._120_8_;
  mVar36 = (*pPVar1)(self_00,vVar3,aVar4);
  local_1d0 = mVar36.~r1.data;
  peVar20 = mVar36.~r1.tab;
  local_270.Pid = mVar36.~r0.Data.Pid;
  local_278 = mVar36.~r0.Message.len;
  local_280 = mVar36.~r0.Message.str;
  local_288 = mVar36.~r0.Errno;
  if (peVar20 == (error_itab *)0x0) {
    if (local_288 == 0x7598) {
      psVar13 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar31.~r1 = 0x3ec;
      mVar31.~r0 = 0x191;
      mVar31.~r2 = *psVar13;
      return mVar31;
    }
    if (local_288 == 0x7597) {
      psVar13 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar30.~r1 = 0x3ee;
      mVar30.~r0 = 0x191;
      mVar30.~r2 = *psVar13;
      return mVar30;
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
    mVar35 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar14 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_228);
    local_208 = &string___String_type;
    local_200 = &gostr_admManageApi_PreReportUse_respon;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar35.~r0.array,mVar35.~r0.len);
    local_1f0 = runtime::runtime_convTstring(sVar25);
    local_1f8 = &string___String_type;
    local_1e8 = &string___String_type;
    local_1e0 = &gostr_err;
    if (peVar20 == (error_itab *)0x0) {
      local_1d8 = (runtime__type *)0x0;
    }
    else {
      local_1d8 = peVar20->_type;
    }
    local_1c8 = &string___String_type;
    local_1c0 = &gostr_errCode;
    local_1b0 = runtime::runtime_convT64(mVar36.~r2);
    local_1b8 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar14);
  }
  mVar32.~r2 = (string)ZEXT816(0);
  mVar32.~r0 = 200;
  mVar32.~r1 = 0;
  return mVar32;
}

