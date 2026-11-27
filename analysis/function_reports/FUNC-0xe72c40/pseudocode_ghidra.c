// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesExtractImageFeature  (FUNC-0xe72c40, entry 0xe72c40)


/* WARNING: Removing unreachable block (ram,0x00e72ef3) */
/* WARNING: Removing unreachable block (ram,0x00e730a4) */
/* WARNING: Removing unreachable block (ram,0x00e72e16) */
/* WARNING: Removing unreachable block (ram,0x00e72d43) */
/* WARNING: Removing unreachable block (ram,0x00e72fe3) */
/* WARNING: Removing unreachable block (ram,0x00e7350b) */
/* WARNING: Removing unreachable block (ram,0x00e72f38) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesExtractImageFeature(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3c50 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2128
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesExtractImageFeature(8, struct?
   {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesExtractImageFeature(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesExtractImageFeature
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string sVar3;
  char cVar4;
  int iVar5;
  unsafe_Pointer pvVar6;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar7;
  interface___ (*paiVar8) [2];
  void *in_RCX;
  runtime_itab *prVar9;
  uint64 extraout_RCX;
  app_internal_web_service_images_service_entity_ImagesExtractImageFeatureParam *paVar10;
  runtime_itab *in_RBX;
  undefined8 extraout_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar11;
  bool bVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  io_Reader r;
  runtime_iface rVar15;
  undefined1 auVar16 [16];
  string val;
  any v;
  string sVar17;
  multireturn_int_int_string_ mVar18;
  multireturn_int_int_string_ mVar19;
  multireturn_int_int_string_ mVar20;
  multireturn_int_int_string_ mVar21;
  multireturn___byte_error_ mVar22;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_368 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffd18;
  unsafe_Pointer in_stack_fffffffffffffd20;
  char *in_stack_fffffffffffffd28;
  int in_stack_fffffffffffffd30;
  undefined1 local_268 [48];
  int local_238;
  uint64 local_230;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *local_228;
  int local_220;
  int local_218;
  int local_210;
  int local_208;
  bytes_Buffer *local_200;
  bytes_Buffer *local_1f8;
  go_uber_org_zap_SugaredLogger *local_1f0;
  uint8 *local_1e8;
  undefined8 local_1e0;
  uint8 *local_1d8;
  interface___ (*local_1d0) [2];
  undefined8 *local_1c8;
  interface___ (*local_1c0) [2];
  char *local_1b8;
  int local_1b0;
  char *local_1a8;
  app_internal_web_service_images_service_entity_ImagesExtractImageFeatureParam *local_1a0;
  runtime_itab *local_198;
  bytes_Buffer *pbStack_190;
  runtime_itab *local_188;
  bytes_Buffer *pbStack_180;
  internal_abi_Type *local_178;
  string *local_170;
  internal_abi_Type *local_168;
  unsafe_Pointer local_160;
  internal_abi_Type *local_158;
  string *local_150;
  string *local_148;
  undefined8 local_140;
  internal_abi_Type *local_138;
  string *local_130;
  internal_abi_Type *local_128;
  unsafe_Pointer local_120;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [40];
  undefined8 *local_e8;
  int local_e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  uVar13 = 0;
  uVar14 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesExtractImageFeatureParam
                       * &reply@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???] */
  while (local_268 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar5 + 0x40) == 0) {
    local_218 = 0;
    local_220 = 0;
    local_1d8 = (uint8 *)0x0;
    peVar11 = extraout_RDI;
  }
  else {
    iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_1a8 = *(char **)(iVar5 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar5 + 0x40));
    r.data = local_1a8;
    mVar22 = io::io_ReadAll(r);
    peVar11 = mVar22.~r1.tab;
    local_218 = mVar22.~r0.cap;
    local_220 = mVar22.~r0.len;
    local_1d8 = mVar22.~r0.array;
  }
  local_1b0 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_220,local_218,peVar11);
  local_1f8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_1f8->buf).len = local_220;
  (local_1f8->buf).cap = local_218;
  (local_1f8->buf).array = local_1d8;
  rVar15.data = local_1f8;
  rVar15.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar15);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_198 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_190 = local_1f8;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_198);
    prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_188 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_180 = local_1f8;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_188);
    prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_1b0 + 0x40) = prVar9;
  *(unsafe_Pointer *)(local_1b0 + 0x48) = pvVar6;
  local_1a0 = runtime::runtime_newobject
                        (&app/internal/web/service/images_service/entity::
                          app_internal_web_service_images_service_entity_ImagesExtractImageFeatureParam___Struct_type
                          .Type);
                    /* Unresolved local var: error err@[???] */
  auVar16 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesExtractImageFeatureParam___Pointer_type
                       ,local_1a0);
  if (auVar16._0_8_ != 0) {
    auVar16 = (**(code **)(auVar16._0_8_ + 0x18))(auVar16._8_8_);
    local_208 = auVar16._8_8_;
    local_1a8 = auVar16._0_8_;
    auVar16 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_210 = auVar16._8_8_;
    local_1b8 = auVar16._0_8_;
    local_1c0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar17.len = local_208;
    sVar17.str = local_1a8;
    pvVar6 = runtime::runtime_convTstring(sVar17);
    (*local_1c0)[0].tab = (interface____itab *)&string___String_type;
    (*local_1c0)[0].data = pvVar6;
    val.len = local_210;
    val.str = local_1b8;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_1c0)[1].tab = (interface____itab *)&string___String_type;
    (*local_1c0)[1].data = pvVar6;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_1c0;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar18.~r1 = 0x3e9;
    mVar18.~r0 = 400;
    mVar18.~r2.len = 0x24;
    mVar18.~r2.str = (uint8 *)s__011199dc;
    return mVar18;
  }
  local_1b0 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_200 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_200->buf).len = local_220;
  (local_200->buf).cap = local_218;
  (local_200->buf).array = local_1d8;
  i.data = local_200;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_198 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_190 = local_200;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_198);
    prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_188 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_180 = local_200;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_188);
    prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_1b0 + 0x40) = prVar9;
  *(unsafe_Pointer *)(local_1b0 + 0x48) = pvVar6;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar13;
  auStack_88[0] = uVar14;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar2.data = in_stack_fffffffffffffd20;
  vVar2.tab = in_stack_fffffffffffffd18;
  sVar3.len = in_stack_fffffffffffffd30;
  sVar3.str = in_stack_fffffffffffffd28;
  pmVar7 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar3);
  local_90 = in_stack_fffffffffffffd18;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_368 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  if (pmVar7 == (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    if (local_1a0->SafetyChecker != (bool *)0x0) {
      paiVar8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar8)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar8)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar8)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar8)[1].data = &gostr_safety_checker;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar8;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
      mVar19.~r1 = 0x3e9;
      mVar19.~r0 = 400;
      mVar19.~r2.len = 0x1a;
      mVar19.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar19;
    }
    local_208 = local_e0;
    iVar5 = 0;
    paVar10 = local_1a0;
    while( true ) {
      bVar12 = SBORROW8(iVar5,local_e0);
      iVar1 = iVar5 - local_e0;
      if (local_e0 <= iVar5) break;
      if (local_e8[1] == (paVar10->Model).len) {
        local_210 = iVar5;
        local_1c8 = local_e8;
        cVar4 = runtime::runtime_memequal((paVar10->Model).str,*local_e8);
        if (cVar4 != '\0') {
          bVar12 = SBORROW8(local_210,local_208);
          iVar1 = local_210 - local_208;
          break;
        }
        iVar5 = local_210;
        paVar10 = local_1a0;
        local_e8 = local_1c8;
        local_e0 = local_208;
      }
      local_e8 = local_e8 + 4;
      iVar5 = iVar5 + 1;
    }
    if (bVar12 == iVar1 < 0) {
      local_1d0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_1d0)[0].tab = (interface____itab *)&string___String_type;
      (*local_1d0)[0].data = &gostr_check_param_model_not_allow_;
      pvVar6 = runtime::runtime_convTstring(local_1a0->Model);
      (*local_1d0)[1].tab = (interface____itab *)&string___String_type;
      (*local_1d0)[1].data = pvVar6;
      c_03.data = pvStack0000000000000018;
      c_03.tab = prStack0000000000000010;
      args_01.len = 2;
      args_01.array = (interface___ *)local_1d0;
      args_01.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
      mVar21.~r1 = 0x3e9;
      mVar21.~r0 = 400;
      mVar21.~r2.len = 0x20;
      mVar21.~r2.str = (uint8 *)s_model_011139c5;
      return mVar21;
    }
  }
  else {
    local_230 = extraout_RCX;
    local_228 = pmVar7;
    local_1e0 = extraout_RBX;
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar6 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                         .Type,&local_118);
    v.data = pvVar6;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar22 = encoding/json::encoding_json_Marshal(v);
    local_238 = mVar22.~r0.len;
    local_1e8 = mVar22.~r0.array;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    local_1f0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_198);
    local_178 = &string___String_type;
    local_170 = &gostr_admManageApi_GetKeyInfo_response;
    sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1e8,local_238);
    local_160 = runtime::runtime_convTstring(sVar17);
    local_168 = &string___String_type;
    local_158 = &string___String_type;
    local_150 = &gostr_err;
    if (local_228 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_148 = (string *)0x0;
    }
    else {
      local_148 = (local_228->~r0).Message.array;
    }
    local_140 = local_1e0;
    local_138 = &string___String_type;
    local_130 = &gostr_errCode;
    local_120 = runtime::runtime_convT64(local_230);
    local_128 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_1f0);
  }
  mVar20.~r2 = (string)ZEXT816(0);
  mVar20.~r0 = 200;
  mVar20.~r1 = 0;
  return mVar20;
}

