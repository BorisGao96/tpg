// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesDoodle  (FUNC-0xe6a780, entry 0xe6a780)


/* WARNING: Removing unreachable block (ram,0x00e6aa33) */
/* WARNING: Removing unreachable block (ram,0x00e6abe4) */
/* WARNING: Removing unreachable block (ram,0x00e6a956) */
/* WARNING: Removing unreachable block (ram,0x00e6a883) */
/* WARNING: Removing unreachable block (ram,0x00e6ab23) */
/* WARNING: Removing unreachable block (ram,0x00e6b719) */
/* WARNING: Removing unreachable block (ram,0x00e6aa78) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesDoodle(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3938 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1371
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesDoodle(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesDoodle(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesDoodle
          (app_internal_router_middleware_middleware *self)

{
  short *psVar1;
  int *piVar2;
  void *self_00;
  PreReportUse *pPVar3;
  bool bVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar5;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar6;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar7;
  char cVar8;
  uint32 uVar9;
  int iVar10;
  bytes_Buffer *pbVar11;
  unsafe_Pointer pvVar12;
  app_internal_web_service_images_service_entity_ImagesDoodleParam *src;
  interface___ (*paiVar13) [2];
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar14;
  int iVar15;
  undefined1 *puVar16;
  string *psVar17;
  go_uber_org_zap_SugaredLogger *pgVar18;
  interface___ (*paiVar19) [1];
  void *in_RCX;
  runtime_itab *prVar20;
  uint64 val;
  char *pcVar21;
  undefined8 *puVar22;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar23;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar24;
  runtime_mapextra *prVar25;
  io_Reader r;
  runtime_iface rVar26;
  undefined1 auVar27 [16];
  string sVar28;
  string sVar29;
  string sVar30;
  any v;
  string sVar31;
  any v_00;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn_int_int_string_ mVar34;
  multireturn_int_int_string_ mVar35;
  multireturn_int_int_string_ mVar36;
  multireturn_int_int_string_ mVar37;
  multireturn_int_int_string_ mVar38;
  multireturn___byte_error_ mVar39;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar40;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string s;
  multireturn_unsafe_Pointer_bool_ mVar41;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_608 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffa78;
  runtime_mapextra *in_stack_fffffffffffffa80;
  char *in_stack_fffffffffffffa88;
  int in_stack_fffffffffffffa90;
  undefined1 in_stack_fffffffffffffa98 [128];
  undefined1 auStack_4e6 [246];
  runtime_itab *local_3f0;
  bytes_Buffer *pbStack_3e8;
  runtime_itab *local_3e0;
  bytes_Buffer *pbStack_3d8;
  int local_3d0;
  char *local_3c8;
  int local_3c0;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseData
  local_3b8;
  undefined1 local_3b0 [12];
  uint32 uStack_3a4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_3a0;
  runtime_mapextra *prStack_398;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_390;
  runtime_mapextra *prStack_388;
  internal_abi_Type *local_380;
  string *local_378;
  internal_abi_Type *local_370;
  unsafe_Pointer local_368;
  internal_abi_Type *local_360;
  string *local_358;
  runtime__type *local_350;
  unsafe_Pointer local_348;
  internal_abi_Type *local_340;
  string *local_338;
  internal_abi_Type *local_330;
  unsafe_Pointer local_328;
  internal_abi_Type *local_320;
  string *local_318;
  internal_abi_Type *local_310;
  unsafe_Pointer local_308;
  internal_abi_Type *local_300;
  string *local_2f8;
  string *local_2f0;
  internal_abi_Type *local_2e0;
  string *local_2d8;
  internal_abi_Type *local_2d0;
  unsafe_Pointer local_2c8;
  undefined1 local_2c0 [16];
  string local_2b0;
  string *local_280;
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
  
  pvVar24 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar25 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: bool hitRange@[???]
                       Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesDoodleParam *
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
  while (auStack_4e6 + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar10 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar10 + 0x40) == 0) {
    iVar15 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar23 = extraout_RDI;
  }
  else {
    iVar10 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar12 = *(unsafe_Pointer *)(iVar10 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar10 + 0x40));
    r.data = pvVar12;
    mVar39 = io::io_ReadAll(r);
    peVar23 = mVar39.~r1.tab;
    iVar15 = mVar39.~r0.cap;
    r.data = mVar39.~r0.len;
    r.tab = mVar39.~r0.array;
  }
  iVar10 = (*(code *)prStack0000000000000010[10].inter)
                     (pvStack0000000000000018,r.data,iVar15,peVar23);
  pbVar11 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar11->buf).len = r.data;
  (pbVar11->buf).cap = iVar15;
  (pbVar11->buf).array = r.tab;
  rVar26.data = pbVar11;
  rVar26.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar26 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar26);
  if (rVar26.tab == (runtime_itab *)0x0) {
    local_3f0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3e8 = pbVar11;
    pvVar12 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3f0);
    prVar20 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3e0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3d8 = pbVar11;
    pvVar12 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3e0);
    prVar20 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar10 + 0x40) = prVar20;
  *(unsafe_Pointer *)(iVar10 + 0x48) = pvVar12;
  src = runtime::runtime_newobject
                  (&app/internal/web/service/images_service/entity::
                    app_internal_web_service_images_service_entity_ImagesDoodleParam___Struct_type.
                    Type);
                    /* Unresolved local var: error err@[???] */
  auVar27 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesDoodleParam___Pointer_type
                       ,src);
  if (auVar27._0_8_ != 0) {
    sVar28 = (string)(**(code **)(auVar27._0_8_ + 0x18))(auVar27._8_8_);
    sVar29 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar13 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar12 = runtime::runtime_convTstring(sVar28);
    (*paiVar13)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar13)[0].data = pvVar12;
    pvVar12 = runtime::runtime_convTstring(sVar29);
    (*paiVar13)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar13)[1].data = pvVar12;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar13;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar32.~r1 = 0x3e9;
    mVar32.~r0 = 400;
    mVar32.~r2.len = 0x24;
    mVar32.~r2.str = (uint8 *)s__011199dc;
    return mVar32;
  }
  iVar10 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar11 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar11->buf).len = r.data;
  (pbVar11->buf).cap = iVar15;
  (pbVar11->buf).array = r.tab;
  i.data = pbVar11;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar26 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar26.tab == (runtime_itab *)0x0) {
    local_3f0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3e8 = pbVar11;
    pvVar12 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_3f0);
    prVar20 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_3e0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_3d8 = pbVar11;
    pvVar12 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_3e0);
    prVar20 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar10 + 0x40) = prVar20;
  *(unsafe_Pointer *)(iVar10 + 0x48) = pvVar12;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_1b8 = pvVar24;
  aprStack_1b0[0] = prVar25;
  runtime::runtime_duffzero_00474382(aprStack_1b0);
  vVar5.data = in_stack_fffffffffffffa80;
  vVar5.tab = in_stack_fffffffffffffa78;
  sVar28.len = in_stack_fffffffffffffa90;
  sVar28.str = in_stack_fffffffffffffa88;
  pmVar14 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar5,sVar28);
  local_1b8 = in_stack_fffffffffffffa78;
  runtime::runtime_duffcopy_004746d0(aprStack_1b0,auStackY_608 + 0x88);
  local_240 = local_1b8;
  runtime::runtime_duffcopy_004746d0(local_238,aprStack_1b0);
  if (pmVar14 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (src->SafetyChecker != (bool *)0x0) {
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
      mVar33.~r1 = 0x3e9;
      mVar33.~r0 = 400;
      mVar33.~r2.len = 0x1a;
      mVar33.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar33;
    }
    iVar10 = 0;
    puVar22 = local_210;
    while ((iVar10 < local_208 &&
           ((puVar22[1] != (src->Model).len ||
            (cVar8 = runtime::runtime_memequal((src->Model).str,*puVar22), cVar8 == '\0'))))) {
      puVar22 = puVar22 + 4;
      iVar10 = iVar10 + 1;
    }
    if (local_208 <= iVar10) {
      paiVar13 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar13)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar13)[0].data = &gostr_check_param_model_not_allow_;
      pvVar12 = runtime::runtime_convTstring(src->Model);
      (*paiVar13)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar13)[1].data = pvVar12;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)paiVar13;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar38.~r1 = 0x3e9;
      mVar38.~r0 = 400;
      mVar38.~r2.len = 0x20;
      mVar38.~r2.str = (uint8 *)s_model_011139c5;
      return mVar38;
    }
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
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                          .Type,&local_240);
    v.data = pvVar12;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar39 = encoding/json::encoding_json_Marshal(v);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    pgVar18 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_340);
    local_320 = &string___String_type;
    local_318 = &gostr_admManageApi_GetKeyInfo_response;
    sVar28 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar39.~r0.array,mVar39.~r0.len);
    local_308 = runtime::runtime_convTstring(sVar28);
    local_310 = &string___String_type;
    local_300 = &string___String_type;
    local_2f8 = &gostr_err;
    if (pmVar14 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_2f0 = (string *)0x0;
    }
    else {
      local_2f0 = (pmVar14->~r0).Message.array;
    }
    local_2e0 = &string___String_type;
    local_2d8 = &gostr_errCode;
    local_2c8 = runtime::runtime_convT64(val);
    local_2d0 = &int___Int_type;
    in_stack_fffffffffffffa88 = (char *)0x0;
    in_stack_fffffffffffffa78 = pvVar24;
    in_stack_fffffffffffffa80 = prVar25;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar18);
  }
  runtime::runtime_duffcopy_004746d0(local_2c0,src);
                    /* Unresolved local var: map[string]bool m@[???]
                       Unresolved local var: string style@[???]
                       Unresolved local var: bool ok@[???] */
  iVar15 = runtime::runtime_countrunes(local_2b0);
  if (500 < iVar15) {
    bVar4 = true;
    iVar10 = 0x1e;
    pcVar21 = &DAT_01110e1b;
    goto LAB_00e6b140;
  }
  if (local_280 != (string *)0x0) {
    local_3b0._0_8_ = pvVar24;
    unique0x100012c4 = prVar25;
    local_3a0 = pvVar24;
    prStack_398 = prVar25;
    local_390 = pvVar24;
    prStack_388 = prVar25;
    local_a0 = pvVar24;
    prStack_98 = prVar25;
    runtime::runtime_duffzero_00474379(local_c8);
    local_3a0 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&local_a0;
    uVar9 = runtime::runtime_fastrand();
    uStack_3a4 = uVar9;
    sVar29.len = 0xd;
    sVar29.str = "dopamine_tuya";
    puVar16 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_3b0,sVar29);
    *puVar16 = 1;
    s.len = 2;
    s.str = "fu";
    puVar16 = runtime::runtime_mapassign_faststr
                        (&map_string_bool___Map_type,(runtime_hmap *)local_3b0,s);
    *puVar16 = 1;
    psVar1 = (short *)local_280->str;
    iVar10 = local_280->len;
    mVar41 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_3b0,*local_280);
    if (mVar41.~r1 == false) {
      bVar4 = true;
      iVar10 = 0x23;
      pcVar21 = s_style_0111819a;
      goto LAB_00e6b140;
    }
    if (iVar10 == 2) {
      if (*psVar1 == 0x7566) {
        iVar15 = runtime::runtime_countrunes(local_2b0);
        bVar4 = 4 < iVar15;
      }
      else {
        bVar4 = false;
      }
    }
    else {
      bVar4 = false;
    }
    if (bVar4) {
      bVar4 = true;
      iVar10 = 0x1c;
      pcVar21 = &DAT_0110e007;
      goto LAB_00e6b140;
    }
  }
  bVar4 = false;
  iVar10 = 0;
  pcVar21 = (char *)0x0;
LAB_00e6b140:
  if (bVar4) {
    paiVar19 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar19)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar19)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar19;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar37.~r1 = 0x3e9;
    mVar37.~r0 = 400;
    mVar37.~r2.len = iVar10;
    mVar37.~r2.str = (uint8 *)pcVar21;
    return mVar37;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar31 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_160);
  local_120 = (src->Model).str;
  local_118 = (src->Model).len;
  local_100 = 1;
  local_f0 = 0x200;
  local_f8 = 0x200;
  if (((src->Model).len != 0xb) ||
     ((((piVar2 = (int *)(src->Model).str, local_c8[0] = sVar31, *piVar2 != 0x30535f5643303633 ||
        ((short)piVar2[1] != 0x565f)) || (*(char *)((int)piVar2 + 10) != '5')) &&
      ((((*piVar2 != 0x30435f5643303633 || ((short)piVar2[1] != 0x565f)) ||
        (*(char *)((int)piVar2 + 10) != '5')) &&
       (((*piVar2 != 0x30575f5643303633 || ((short)piVar2[1] != 0x565f)) ||
        (*(char *)((int)piVar2 + 10) != '5')))))))) {
    local_c8[0].len = (int)prVar25;
    local_c8[0].str = (uint8 *)pvVar24;
  }
  self_00 = (self->admManageApi).data;
  pPVar3 = ((self->admManageApi).tab)->PreReportUse;
  local_130 = sVar30;
  runtime::runtime_duffcopy_004746c2(auStackY_608 + 0x80,&local_130);
  vVar6.data = in_stack_fffffffffffffa80;
  vVar6.tab = in_stack_fffffffffffffa78;
  aVar7.KeyVal.len = in_stack_fffffffffffffa90;
  aVar7.KeyVal.str = in_stack_fffffffffffffa88;
  aVar7.Model.str = (char *)in_stack_fffffffffffffa98._0_8_;
  aVar7.Model.len = in_stack_fffffffffffffa98._8_8_;
  aVar7.UseTokensReq = in_stack_fffffffffffffa98._16_8_;
  aVar7.UseTokensRep = in_stack_fffffffffffffa98._24_8_;
  aVar7.Images = in_stack_fffffffffffffa98._32_8_;
  aVar7.ImgW = in_stack_fffffffffffffa98._40_8_;
  aVar7.ImgH = in_stack_fffffffffffffa98._48_8_;
  aVar7.ReqId.str = (char *)in_stack_fffffffffffffa98._56_8_;
  aVar7.ReqId.len = in_stack_fffffffffffffa98._64_8_;
  aVar7.UserId.str = (char *)in_stack_fffffffffffffa98._72_8_;
  aVar7.UserId.len = in_stack_fffffffffffffa98._80_8_;
  aVar7.Action.str = (char *)in_stack_fffffffffffffa98._88_8_;
  aVar7.Action.len = in_stack_fffffffffffffa98._96_8_;
  aVar7.Quality.str = (char *)in_stack_fffffffffffffa98._104_8_;
  aVar7.Quality.len = in_stack_fffffffffffffa98._112_8_;
  aVar7.OrgId = in_stack_fffffffffffffa98._120_8_;
  mVar40 = (*pPVar3)(self_00,vVar6,aVar7);
  local_348 = mVar40.~r1.data;
  peVar23 = mVar40.~r1.tab;
  local_3b8.Pid = mVar40.~r0.Data.Pid;
  local_3c0 = mVar40.~r0.Message.len;
  local_3c8 = mVar40.~r0.Message.str;
  local_3d0 = mVar40.~r0.Errno;
  if (peVar23 == (error_itab *)0x0) {
    if (local_3d0 == 0x7598) {
      psVar17 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar35.~r1 = 0x3ec;
      mVar35.~r0 = 0x191;
      mVar35.~r2 = *psVar17;
      return mVar35;
    }
    if (local_3d0 == 0x7597) {
      psVar17 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar34.~r1 = 0x3ee;
      mVar34.~r0 = 0x191;
      mVar34.~r2 = *psVar17;
      return mVar34;
    }
    pvVar12 = runtime::runtime_convT64(local_3b8.Pid);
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
                          .Type,&local_3d0);
    v_00.data = pvVar12;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar39 = encoding/json::encoding_json_Marshal(v_00);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    pgVar18 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_3a0);
    local_380 = &string___String_type;
    local_378 = &gostr_admManageApi_PreReportUse_respon;
    sVar28 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar39.~r0.array,mVar39.~r0.len);
    local_368 = runtime::runtime_convTstring(sVar28);
    local_370 = &string___String_type;
    local_360 = &string___String_type;
    local_358 = &gostr_err;
    if (peVar23 == (error_itab *)0x0) {
      local_350 = (runtime__type *)0x0;
    }
    else {
      local_350 = peVar23->_type;
    }
    local_340 = &string___String_type;
    local_338 = &gostr_errCode;
    local_328 = runtime::runtime_convT64(mVar40.~r2);
    local_330 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar18);
  }
  mVar36.~r2 = (string)ZEXT816(0);
  mVar36.~r0 = 200;
  mVar36.~r1 = 0;
  return mVar36;
}

