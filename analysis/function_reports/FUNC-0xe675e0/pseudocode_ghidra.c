// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesStyleTransfer  (FUNC-0xe675e0, entry 0xe675e0)


/* WARNING: Removing unreachable block (ram,0x00e67893) */
/* WARNING: Removing unreachable block (ram,0x00e67a44) */
/* WARNING: Removing unreachable block (ram,0x00e677b6) */
/* WARNING: Removing unreachable block (ram,0x00e676e3) */
/* WARNING: Removing unreachable block (ram,0x00e67983) */
/* WARNING: Removing unreachable block (ram,0x00e685f9) */
/* WARNING: Removing unreachable block (ram,0x00e678d8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesStyleTransfer(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f30a0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1060
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesStyleTransfer(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesStyleTransfer(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesStyleTransfer
          (app_internal_router_middleware_middleware *self)

{
  sdword *psVar1;
  int *piVar2;
  void *self_00;
  PreReportUse *pPVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar5;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar6;
  char cVar7;
  uint32 uVar8;
  int iVar9;
  bytes_Buffer *pbVar10;
  unsafe_Pointer pvVar11;
  app_internal_web_service_images_service_entity_ImagesStyleTransferParam *paVar12;
  interface___ (*paiVar13) [2];
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar14;
  undefined1 *puVar15;
  string *psVar16;
  go_uber_org_zap_SugaredLogger *pgVar17;
  interface___ (*paiVar18) [1];
  void *in_RCX;
  int iVar19;
  runtime_itab *prVar20;
  uint64 val;
  undefined8 *puVar21;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar22;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar23;
  runtime_mapextra *prVar24;
  io_Reader r;
  runtime_iface rVar25;
  undefined1 auVar26 [16];
  string sVar27;
  string sVar28;
  string sVar29;
  any v;
  string sVar30;
  any v_00;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn_int_int_string_ mVar34;
  multireturn_int_int_string_ mVar35;
  multireturn_int_int_string_ mVar36;
  multireturn_int_int_string_ mVar37;
  multireturn___byte_error_ mVar38;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar39;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  multireturn_unsafe_Pointer_bool_ mVar40;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_5f0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffa90;
  runtime_mapextra *in_stack_fffffffffffffa98;
  char *in_stack_fffffffffffffaa0;
  int in_stack_fffffffffffffaa8;
  undefined1 in_stack_fffffffffffffab0 [128];
  undefined1 auStack_4ce [230];
  runtime_itab *local_3e8;
  bytes_Buffer *pbStack_3e0;
  runtime_itab *local_3d8;
  bytes_Buffer *pbStack_3d0;
  int local_3c8;
  char *local_3c0;
  int local_3b8;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_3b0;
  undefined1 local_3a8 [12];
  uint32 uStack_39c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_398;
  runtime_mapextra *prStack_390;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_388;
  runtime_mapextra *prStack_380;
  internal_abi_Type *local_378;
  string *local_370;
  internal_abi_Type *local_368;
  unsafe_Pointer local_360;
  internal_abi_Type *local_358;
  string *local_350;
  runtime__type *local_348;
  unsafe_Pointer local_340;
  internal_abi_Type *local_338;
  string *local_330;
  internal_abi_Type *local_328;
  unsafe_Pointer local_320;
  internal_abi_Type *local_318;
  string *local_310;
  internal_abi_Type *local_308;
  unsafe_Pointer local_300;
  internal_abi_Type *local_2f8;
  string *local_2f0;
  string *local_2e8;
  internal_abi_Type *local_2d8;
  string *local_2d0;
  internal_abi_Type *local_2c8;
  unsafe_Pointer local_2c0;
  char *local_2b8;
  undefined1 local_2b0 [8];
  string local_2a8;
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
  
  pvVar23 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar24 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesStyleTransferParam *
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
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
                       preReportRet@[???]
                       Unresolved local var: uint8 * ~R1.ptr@[???]
                       Unresolved local var: int ~R1.len@[???] */
  while (auStack_4ce + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar9 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar9 + 0x40) == 0) {
    iVar19 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar22 = extraout_RDI;
  }
  else {
    iVar9 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar11 = *(unsafe_Pointer *)(iVar9 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar9 + 0x40));
    r.data = pvVar11;
    mVar38 = io::io_ReadAll(r);
    peVar22 = mVar38.~r1.tab;
    iVar19 = mVar38.~r0.cap;
    r.data = mVar38.~r0.len;
    r.tab = mVar38.~r0.array;
  }
  iVar9 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar19,peVar22);
  pbVar10 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar10->buf).len = r.data;
  (pbVar10->buf).cap = iVar19;
  (pbVar10->buf).array = r.tab;
  rVar25.data = pbVar10;
  rVar25.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar25 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar25);
  if (rVar25.tab == (runtime_itab *)0x0) {
    local_3e8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3e0 = pbVar10;
    pvVar11 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3e8);
    prVar20 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3d0 = pbVar10;
    pvVar11 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3d8);
    prVar20 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar9 + 0x40) = prVar20;
  *(unsafe_Pointer *)(iVar9 + 0x48) = pvVar11;
  paVar12 = runtime::runtime_newobject
                      (&app/internal/web/service/images_service/entity::
                        app_internal_web_service_images_service_entity_ImagesStyleTransferParam___Struct_type
                        .Type);
                    /* Unresolved local var: error err@[???] */
  auVar26 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesStyleTransferParam___Pointer_type
                       ,paVar12);
  if (auVar26._0_8_ != 0) {
    sVar27 = (string)(**(code **)(auVar26._0_8_ + 0x18))(auVar26._8_8_);
    sVar28 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar13 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar11 = runtime::runtime_convTstring(sVar27);
    (*paiVar13)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar13)[0].data = pvVar11;
    pvVar11 = runtime::runtime_convTstring(sVar28);
    (*paiVar13)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar13)[1].data = pvVar11;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar13;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar31.~r1 = 0x3e9;
    mVar31.~r0 = 400;
    mVar31.~r2.len = 0x24;
    mVar31.~r2.str = (uint8 *)s__011199dc;
    return mVar31;
  }
  iVar9 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar10 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar10->buf).len = r.data;
  (pbVar10->buf).cap = iVar19;
  (pbVar10->buf).array = r.tab;
  i.data = pbVar10;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar25 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar25.tab == (runtime_itab *)0x0) {
    local_3e8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3e0 = pbVar10;
    pvVar11 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3e8);
    prVar20 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3d0 = pbVar10;
    pvVar11 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3d8);
    prVar20 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar9 + 0x40) = prVar20;
  *(unsafe_Pointer *)(iVar9 + 0x48) = pvVar11;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar29 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_1b8 = pvVar23;
  aprStack_1b0[0] = prVar24;
  runtime::runtime_duffzero_00474382(aprStack_1b0);
  vVar4.data = in_stack_fffffffffffffa98;
  vVar4.tab = in_stack_fffffffffffffa90;
  sVar27.len = in_stack_fffffffffffffaa8;
  sVar27.str = in_stack_fffffffffffffaa0;
  pmVar14 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar4,sVar27);
  local_1b8 = in_stack_fffffffffffffa90;
  runtime::runtime_duffcopy_004746d0(aprStack_1b0,auStackY_5f0 + 0x88);
  local_240 = local_1b8;
  runtime::runtime_duffcopy_004746d0(local_238,aprStack_1b0);
  if (pmVar14 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (paVar12->SafetyChecker != (bool *)0x0) {
      paiVar13 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar13)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar13)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar13)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar13)[1].data = &gostr_safety_checker;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar13;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
      mVar32.~r1 = 0x3e9;
      mVar32.~r0 = 400;
      mVar32.~r2.len = 0x1a;
      mVar32.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar32;
    }
    iVar9 = 0;
    puVar21 = local_210;
    while ((iVar9 < local_208 &&
           ((puVar21[1] != (paVar12->Model).len ||
            (cVar7 = runtime::runtime_memequal((paVar12->Model).str,*puVar21), cVar7 == '\0'))))) {
      puVar21 = puVar21 + 4;
      iVar9 = iVar9 + 1;
    }
    if (local_208 <= iVar9) {
      paiVar13 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar13)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar13)[0].data = &gostr_check_param_model_not_allow_;
      pvVar11 = runtime::runtime_convTstring(paVar12->Model);
      (*paiVar13)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar13)[1].data = pvVar11;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar13;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar37.~r1 = 0x3e9;
      mVar37.~r0 = 400;
      mVar37.~r2.len = 0x20;
      mVar37.~r2.str = (uint8 *)s_model_011139c5;
      return mVar37;
    }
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
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                          .Type,&local_240);
    v.data = pvVar11;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar38 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar17 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_338);
    local_318 = &string___String_type;
    local_310 = &gostr_admManageApi_GetKeyInfo_response;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
    local_300 = runtime::runtime_convTstring(sVar27);
    local_308 = &string___String_type;
    local_2f8 = &string___String_type;
    local_2f0 = &gostr_err;
    if (pmVar14 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_2e8 = (string *)0x0;
    }
    else {
      local_2e8 = (pmVar14->~r0).Message.array;
    }
    local_2d8 = &string___String_type;
    local_2d0 = &gostr_errCode;
    local_2c0 = runtime::runtime_convT64(val);
    local_2c8 = &int___Int_type;
    in_stack_fffffffffffffaa0 = (char *)0x0;
    in_stack_fffffffffffffa90 = pvVar23;
    in_stack_fffffffffffffa98 = prVar24;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar17);
  }
  local_2b8 = (paVar12->Model).str;
  runtime::runtime_duffcopy_004746de(local_2b0,&(paVar12->Model).len);
                    /* Unresolved local var: map[string]bool m@[???]
                       Unresolved local var: bool ok@[???] */
  local_3a8._0_8_ = pvVar23;
  unique0x100013b7 = prVar24;
  local_398 = pvVar23;
  prStack_390 = prVar24;
  local_388 = pvVar23;
  prStack_380 = prVar24;
  local_a0 = pvVar23;
  prStack_98 = prVar24;
  runtime::runtime_duffzero_00474379(local_c8);
  local_398 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&local_a0;
  uVar8 = runtime::runtime_fastrand();
  uStack_39c = uVar8;
  sVar28.len = 7;
  sVar28.str = "default";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,sVar28);
  *puVar15 = 1;
  s.len = 0xe;
  s.str = "dopamine_style";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,s);
  *puVar15 = 1;
  s_00.len = 0x10;
  s_00.str = "RetroAnime_style";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,s_00);
  *puVar15 = 1;
  s_01.len = 0xd;
  s_01.str = "chunjie_style";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,s_01);
  *puVar15 = 1;
  s_02.len = 0xe;
  s_02.str = "Blindbox_style";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,s_02);
  *puVar15 = 1;
  s_03.len = 0xe;
  s_03.str = "american_anime";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,s_03);
  *puVar15 = 1;
  s_04.len = 0xd;
  s_04.str = "colorful_tuya";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,s_04);
  *puVar15 = 1;
  s_05.len = 0xd;
  s_05.str = "vintage_anime";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,s_05);
  *puVar15 = 1;
  mVar40 = runtime::runtime_mapaccess2_faststr
                     (&map_string_bool___Map_type,(runtime_hmap *)local_3a8,local_2a8);
  if (mVar40.~r1 == false) {
    paiVar18 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar18)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar18)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar18;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar36.~r1 = 0x3e9;
    mVar36.~r0 = 400;
    mVar36.~r2.len = 0x23;
    mVar36.~r2.str = (uint8 *)s_style_0111819a;
    return mVar36;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar30 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_160);
  local_120 = (paVar12->Model).str;
  local_118 = (paVar12->Model).len;
  local_100 = 1;
  local_f0 = 0x200;
  local_f8 = 0x200;
  local_c8[0] = sVar30;
  if (((((paVar12->Style).len == 7) &&
       (psVar1 = (sdword *)(paVar12->Style).str, *psVar1 == 0x61666564)) &&
      ((short)psVar1[1] == 0x6c75)) && (*(char *)((int)psVar1 + 6) == 't')) {
    local_120 = &DAT_010f8d16;
    local_118 = 0xb;
    local_c8[0].len = 6;
    local_c8[0].str = &DAT_010f2524;
  }
  if (((paVar12->Model).len != 0xb) ||
     (((((piVar2 = (int *)(paVar12->Model).str, *piVar2 != 0x30535f5643303633 ||
         ((short)piVar2[1] != 0x565f)) || (*(char *)((int)piVar2 + 10) != '5')) &&
       (((*piVar2 != 0x30435f5643303633 || ((short)piVar2[1] != 0x565f)) ||
        (*(char *)((int)piVar2 + 10) != '5')))) &&
      (((*piVar2 != 0x30575f5643303633 || ((short)piVar2[1] != 0x565f)) ||
       (*(char *)((int)piVar2 + 10) != '5')))))) {
    local_c8[0].len = (int)prVar24;
    local_c8[0].str = (uint8 *)pvVar23;
  }
  self_00 = (self->admManageApi).data;
  pPVar3 = ((self->admManageApi).tab)->PreReportUse;
  local_130 = sVar29;
  runtime::runtime_duffcopy_004746c2(auStackY_5f0 + 0x80,&local_130);
  vVar5.data = in_stack_fffffffffffffa98;
  vVar5.tab = in_stack_fffffffffffffa90;
  aVar6.KeyVal.len = in_stack_fffffffffffffaa8;
  aVar6.KeyVal.str = in_stack_fffffffffffffaa0;
  aVar6.Model.str = (char *)in_stack_fffffffffffffab0._0_8_;
  aVar6.Model.len = in_stack_fffffffffffffab0._8_8_;
  aVar6.UseTokensReq = in_stack_fffffffffffffab0._16_8_;
  aVar6.UseTokensRep = in_stack_fffffffffffffab0._24_8_;
  aVar6.Images = in_stack_fffffffffffffab0._32_8_;
  aVar6.ImgW = in_stack_fffffffffffffab0._40_8_;
  aVar6.ImgH = in_stack_fffffffffffffab0._48_8_;
  aVar6.ReqId.str = (char *)in_stack_fffffffffffffab0._56_8_;
  aVar6.ReqId.len = in_stack_fffffffffffffab0._64_8_;
  aVar6.UserId.str = (char *)in_stack_fffffffffffffab0._72_8_;
  aVar6.UserId.len = in_stack_fffffffffffffab0._80_8_;
  aVar6.Action.str = (char *)in_stack_fffffffffffffab0._88_8_;
  aVar6.Action.len = in_stack_fffffffffffffab0._96_8_;
  aVar6.Quality.str = (char *)in_stack_fffffffffffffab0._104_8_;
  aVar6.Quality.len = in_stack_fffffffffffffab0._112_8_;
  aVar6.OrgId = in_stack_fffffffffffffab0._120_8_;
  mVar39 = (*pPVar3)(self_00,vVar5,aVar6);
  local_340 = mVar39.~r1.data;
  peVar22 = mVar39.~r1.tab;
  local_3b0.Pid = mVar39.~r0.Data.Pid;
  local_3b8 = mVar39.~r0.Message.len;
  local_3c0 = mVar39.~r0.Message.str;
  local_3c8 = mVar39.~r0.Errno;
  if (peVar22 == (error_itab *)0x0) {
    if (local_3c8 == 0x7598) {
      psVar16 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar34.~r1 = 0x3ec;
      mVar34.~r0 = 0x191;
      mVar34.~r2 = *psVar16;
      return mVar34;
    }
    if (local_3c8 == 0x7597) {
      psVar16 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar33.~r1 = 0x3ee;
      mVar33.~r0 = 0x191;
      mVar33.~r2 = *psVar16;
      return mVar33;
    }
    pvVar11 = runtime::runtime_convT64(local_3b0.Pid);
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
                          .Type,&local_3c8);
    v_00.data = pvVar11;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar38 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar17 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_398);
    local_378 = &string___String_type;
    local_370 = &gostr_admManageApi_PreReportUse_respon;
    sVar27 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar38.~r0.array,mVar38.~r0.len);
    local_360 = runtime::runtime_convTstring(sVar27);
    local_368 = &string___String_type;
    local_358 = &string___String_type;
    local_350 = &gostr_err;
    if (peVar22 == (error_itab *)0x0) {
      local_348 = (runtime__type *)0x0;
    }
    else {
      local_348 = peVar22->_type;
    }
    local_338 = &string___String_type;
    local_330 = &gostr_errCode;
    local_320 = runtime::runtime_convT64(mVar39.~r2);
    local_328 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar17);
  }
  mVar35.~r2 = (string)ZEXT816(0);
  mVar35.~r0 = 200;
  mVar35.~r1 = 0;
  return mVar35;
}

