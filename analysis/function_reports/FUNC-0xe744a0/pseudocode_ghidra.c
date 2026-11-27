// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesSamAutoMask  (FUNC-0xe744a0, entry 0xe744a0)


/* WARNING: Removing unreachable block (ram,0x00e74753) */
/* WARNING: Removing unreachable block (ram,0x00e74904) */
/* WARNING: Removing unreachable block (ram,0x00e74676) */
/* WARNING: Removing unreachable block (ram,0x00e745a3) */
/* WARNING: Removing unreachable block (ram,0x00e74843) */
/* WARNING: Removing unreachable block (ram,0x00e74ecb) */
/* WARNING: Removing unreachable block (ram,0x00e74798) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesSamAutoMask(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3d00 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2265
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesSamAutoMask(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesSamAutoMask(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesSamAutoMask
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string sVar3;
  char cVar4;
  uint32 uVar5;
  int iVar6;
  unsafe_Pointer pvVar7;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar8;
  interface___ (*paiVar9) [2];
  undefined1 *puVar10;
  interface___ (*paiVar11) [1];
  void *in_RCX;
  runtime_itab *prVar12;
  uint64 extraout_RCX;
  runtime_itab *in_RBX;
  undefined8 extraout_RBX;
  app_internal_web_service_images_service_entity_ImagesSamAutoMaskParam *paVar13;
  error_itab *extraout_RDI;
  error_itab *peVar14;
  bool bVar15;
  undefined8 **ppuVar16;
  runtime_mapextra *prVar17;
  io_Reader r;
  runtime_iface rVar18;
  undefined1 auVar19 [16];
  string val;
  any v;
  string sVar20;
  multireturn_int_int_string_ mVar21;
  multireturn_int_int_string_ mVar22;
  multireturn_int_int_string_ mVar23;
  multireturn_int_int_string_ mVar24;
  multireturn_int_int_string_ mVar25;
  multireturn___byte_error_ mVar26;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string s;
  string s_00;
  multireturn_unsafe_Pointer_bool_ mVar27;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_4d0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffbb0;
  unsafe_Pointer in_stack_fffffffffffffbb8;
  char *in_stack_fffffffffffffbc0;
  int in_stack_fffffffffffffbc8;
  undefined1 local_3d0 [48];
  int local_3a0;
  uint64 local_398;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *local_390;
  int local_388;
  int local_380;
  int local_378;
  int local_370;
  bytes_Buffer *local_368;
  bytes_Buffer *local_360;
  go_uber_org_zap_SugaredLogger *local_358;
  uint8 *local_350;
  undefined8 local_348;
  uint8 *local_340;
  interface___ (*local_338) [2];
  undefined8 *local_330;
  interface___ (*local_328) [2];
  char *local_320;
  int local_318;
  char *local_310;
  app_internal_web_service_images_service_entity_ImagesSamAutoMaskParam *local_308;
  runtime_itab *local_300;
  bytes_Buffer *pbStack_2f8;
  runtime_itab *local_2f0;
  bytes_Buffer *pbStack_2e8;
  undefined1 local_2e0 [12];
  uint32 uStack_2d4;
  unsafe_Pointer **local_2d0;
  runtime_mapextra *prStack_2c8;
  undefined8 **local_2c0;
  runtime_mapextra *prStack_2b8;
  internal_abi_Type *local_2b0;
  string *local_2a8;
  internal_abi_Type *local_2a0;
  unsafe_Pointer local_298;
  internal_abi_Type *local_290;
  string *local_288;
  string *local_280;
  undefined8 local_278;
  internal_abi_Type *local_270;
  string *local_268;
  internal_abi_Type *local_260;
  unsafe_Pointer local_258;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_250;
  undefined1 local_248 [40];
  undefined8 *local_220;
  int local_218;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1c8;
  runtime_mapextra *aprStack_1c0 [11];
  undefined1 local_168 [40];
  undefined8 **local_140;
  runtime_mapextra *prStack_138;
  undefined1 local_a8 [80];
  string *local_58;
  
  ppuVar16 = (undefined8 **)0x0;
  prVar17 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesSamAutoMaskParam *
                       &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???] */
  while (local_3d0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar6 + 0x40) == 0) {
    local_388 = 0;
    local_380 = 0;
    local_340 = (uint8 *)0x0;
    peVar14 = extraout_RDI;
  }
  else {
    iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_310 = *(char **)(iVar6 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar6 + 0x40));
    r.data = local_310;
    mVar26 = io::io_ReadAll(r);
    peVar14 = mVar26.~r1.tab;
    local_380 = mVar26.~r0.cap;
    local_388 = mVar26.~r0.len;
    local_340 = mVar26.~r0.array;
  }
  local_318 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_388,local_380,peVar14);
  local_360 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_360->buf).len = local_388;
  (local_360->buf).cap = local_380;
  (local_360->buf).array = local_340;
  rVar18.data = local_360;
  rVar18.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar18 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar18);
  if (rVar18.tab == (runtime_itab *)0x0) {
    local_300 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2f8 = local_360;
    pvVar7 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_300);
    prVar12 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2f0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2e8 = local_360;
    pvVar7 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2f0);
    prVar12 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_318 + 0x40) = prVar12;
  *(unsafe_Pointer *)(local_318 + 0x48) = pvVar7;
  local_308 = runtime::runtime_newobject
                        (&app/internal/web/service/images_service/entity::
                          app_internal_web_service_images_service_entity_ImagesSamAutoMaskParam___Struct_type
                          .Type);
                    /* Unresolved local var: error err@[???] */
  auVar19 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesSamAutoMaskParam___Pointer_type
                       ,local_308);
  if (auVar19._0_8_ != 0) {
    auVar19 = (**(code **)(auVar19._0_8_ + 0x18))(auVar19._8_8_);
    local_370 = auVar19._8_8_;
    local_310 = auVar19._0_8_;
    auVar19 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_378 = auVar19._8_8_;
    local_320 = auVar19._0_8_;
    local_328 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar20.len = local_370;
    sVar20.str = local_310;
    pvVar7 = runtime::runtime_convTstring(sVar20);
    (*local_328)[0].tab = (interface____itab *)&string___String_type;
    (*local_328)[0].data = pvVar7;
    val.len = local_378;
    val.str = local_320;
    pvVar7 = runtime::runtime_convTstring(val);
    (*local_328)[1].tab = (interface____itab *)&string___String_type;
    (*local_328)[1].data = pvVar7;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_328;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar21.~r1 = 0x3e9;
    mVar21.~r0 = 400;
    mVar21.~r2.len = 0x24;
    mVar21.~r2.str = (uint8 *)s__011199dc;
    return mVar21;
  }
  local_318 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_368 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_368->buf).len = local_388;
  (local_368->buf).cap = local_380;
  (local_368->buf).array = local_340;
  i.data = local_368;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar18 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar18.tab == (runtime_itab *)0x0) {
    local_300 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2f8 = local_368;
    pvVar7 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_300);
    prVar12 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2f0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2e8 = local_368;
    pvVar7 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2f0);
    prVar12 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_318 + 0x40) = prVar12;
  *(unsafe_Pointer *)(local_318 + 0x48) = pvVar7;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_1c8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)ppuVar16;
  aprStack_1c0[0] = prVar17;
  runtime::runtime_duffzero_00474382(aprStack_1c0);
  vVar2.data = in_stack_fffffffffffffbb8;
  vVar2.tab = in_stack_fffffffffffffbb0;
  sVar3.len = in_stack_fffffffffffffbc8;
  sVar3.str = in_stack_fffffffffffffbc0;
  pmVar8 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar3);
  local_1c8 = in_stack_fffffffffffffbb0;
  runtime::runtime_duffcopy_004746d0(aprStack_1c0,auStackY_4d0 + 0x88);
  local_250 = local_1c8;
  runtime::runtime_duffcopy_004746d0(local_248,aprStack_1c0);
  if (pmVar8 == (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    if (local_308->SafetyChecker != (bool *)0x0) {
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
      mVar22.~r1 = 0x3e9;
      mVar22.~r0 = 400;
      mVar22.~r2.len = 0x1a;
      mVar22.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar22;
    }
    local_370 = local_218;
    iVar6 = 0;
    paVar13 = local_308;
    while( true ) {
      bVar15 = SBORROW8(iVar6,local_218);
      iVar1 = iVar6 - local_218;
      if (local_218 <= iVar6) break;
      if (local_220[1] == (paVar13->Model).len) {
        local_378 = iVar6;
        local_330 = local_220;
        cVar4 = runtime::runtime_memequal((paVar13->Model).str,*local_220);
        if (cVar4 != '\0') {
          bVar15 = SBORROW8(local_378,local_370);
          iVar1 = local_378 - local_370;
          break;
        }
        iVar6 = local_378;
        local_220 = local_330;
        paVar13 = local_308;
        local_218 = local_370;
      }
      local_220 = local_220 + 4;
      iVar6 = iVar6 + 1;
    }
    if (bVar15 == iVar1 < 0) {
      local_338 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_338)[0].tab = (interface____itab *)&string___String_type;
      (*local_338)[0].data = &gostr_check_param_model_not_allow_;
      pvVar7 = runtime::runtime_convTstring(local_308->Model);
      (*local_338)[1].tab = (interface____itab *)&string___String_type;
      (*local_338)[1].data = pvVar7;
      c_04.data = pvStack0000000000000018;
      c_04.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)local_338;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_04,args_02);
      mVar25.~r1 = 0x3e9;
      mVar25.~r0 = 400;
      mVar25.~r2.len = 0x20;
      mVar25.~r2.str = (uint8 *)s_model_011139c5;
      return mVar25;
    }
  }
  else {
    local_398 = extraout_RCX;
    local_390 = pmVar8;
    local_348 = extraout_RBX;
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                         .Type,&local_250);
    v.data = pvVar7;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar26 = encoding/json::encoding_json_Marshal(v);
    local_3a0 = mVar26.~r0.len;
    local_350 = mVar26.~r0.array;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    local_358 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_2d0);
    local_2b0 = &string___String_type;
    local_2a8 = &gostr_admManageApi_GetKeyInfo_response;
    sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_350,local_3a0);
    local_298 = runtime::runtime_convTstring(sVar20);
    local_2a0 = &string___String_type;
    local_290 = &string___String_type;
    local_288 = &gostr_err;
    if (local_390 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_280 = (string *)0x0;
    }
    else {
      local_280 = (local_390->~r0).Message.array;
    }
    local_278 = local_348;
    local_270 = &string___String_type;
    local_268 = &gostr_errCode;
    local_258 = runtime::runtime_convT64(local_398);
    local_260 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_358);
  }
  runtime::runtime_duffcopy_004746b4(local_a8,local_308);
                    /* Unresolved local var: map[string]bool m@[???]
                       Unresolved local var: bool ok@[???] */
  if (local_58 != (string *)0x0) {
    local_2e0._0_8_ = ppuVar16;
    unique0x10000cb0 = prVar17;
    local_2d0 = (unsafe_Pointer **)ppuVar16;
    prStack_2c8 = prVar17;
    local_2c0 = ppuVar16;
    prStack_2b8 = prVar17;
    local_140 = ppuVar16;
    prStack_138 = prVar17;
    runtime::runtime_duffzero_00474379(local_168);
    local_2d0 = &local_140;
    uVar5 = runtime::runtime_fastrand();
    uStack_2d4 = uVar5;
    s.len = 0x16;
    s.str = "mask_auto_generate_cnt";
    puVar10 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_2e0,s);
    *puVar10 = 1;
    s_00.len = 0x1a;
    s_00.str = "mask_auto_generate_matting";
    puVar10 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_2e0,s_00);
    *puVar10 = 1;
    mVar27 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_2e0,*local_58);
    if (mVar27.~r1 == false) {
      paiVar11 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
      (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar11)[0].data = &gostr_check_param_range_not_allow_;
      c_03.data = pvStack0000000000000018;
      c_03.tab = prStack0000000000000010;
      args_01.len = 1;
      args_01.array = (interface___ *)paiVar11;
      args_01.cap = 1;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
      mVar24.~r1 = 0x3e9;
      mVar24.~r0 = 400;
      mVar24.~r2.len = 0x19;
      mVar24.~r2.str = (uint8 *)s_output_format_01109cc5;
      return mVar24;
    }
  }
  mVar23.~r2 = (string)ZEXT816(0);
  mVar23.~r0 = 200;
  mVar23.~r1 = 0;
  return mVar23;
}

