// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForNoFilter  (FUNC-0xe60be0, entry 0xe60be0)


/* WARNING: Removing unreachable block (ram,0x00e60ea3) */
/* WARNING: Removing unreachable block (ram,0x00e62582) */
/* WARNING: Removing unreachable block (ram,0x00e62408) */
/* WARNING: Removing unreachable block (ram,0x00e62297) */
/* WARNING: Removing unreachable block (ram,0x00e620a5) */
/* WARNING: Removing unreachable block (ram,0x00e60f93) */
/* WARNING: Removing unreachable block (ram,0x00e60cec) */
/* WARNING: Removing unreachable block (ram,0x00e60dc6) */
/* WARNING: Removing unreachable block (ram,0x00e61055) */
/* WARNING: Removing unreachable block (ram,0x00e62166) */
/* WARNING: Removing unreachable block (ram,0x00e61d8f) */
/* WARNING: Removing unreachable block (ram,0x00e6234e) */
/* WARNING: Removing unreachable block (ram,0x00e61493) */
/* WARNING: Removing unreachable block (ram,0x00e60ee8) */
/* WARNING: Removing unreachable block (ram,0x00e621e2) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForNoFilter(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f2a90 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:203
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForNoFilter(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForNoFilter(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__checkParamForNoFilter
          (app_internal_router_middleware_middleware *self)

{
  string *psVar1;
  void *self_00;
  PreReportUse *pPVar2;
  int iVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_16;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_17;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_18;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar5;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar6;
  string sVar7;
  string sVar8;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar9;
  char cVar10;
  uint32 uVar11;
  int iVar12;
  unsafe_Pointer pvVar13;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar14;
  interface___ (*paiVar15) [2];
  multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_ *pmVar16
  ;
  int iVar17;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar18;
  int extraout_RAX;
  undefined8 *puVar19;
  int *piVar20;
  int64 *piVar21;
  uint64 uVar22;
  string *psVar23;
  undefined1 *puVar24;
  void *in_RCX;
  runtime_itab *prVar25;
  uint64 key;
  int extraout_RCX;
  uint64 key_00;
  runtime_itab *in_RBX;
  uint8 *extraout_RBX;
  app_internal_web_service_chat_service_CompletionsParam *paVar26;
  error_itab *extraout_RDI;
  error_itab *peVar27;
  int extraout_RDI_00;
  uint64 key_01;
  bool bVar28;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar29;
  runtime_mapextra *prVar30;
  io_Reader r;
  runtime_iface rVar31;
  undefined1 auVar32 [16];
  string val;
  string sVar33;
  string val_00;
  string sVar34;
  any v;
  multireturn_int_int_string_ mVar35;
  multireturn_int_int_string_ mVar36;
  multireturn_int_int_string_ mVar37;
  multireturn_int_int_string_ mVar38;
  multireturn_int_int_string_ mVar39;
  multireturn_int_int_string_ mVar40;
  multireturn_int_int_string_ mVar41;
  multireturn_int_int_string_ mVar42;
  multireturn_int_int_string_ mVar43;
  multireturn_int_int_string_ mVar44;
  multireturn_int_int_string_ mVar45;
  multireturn_int_int_string_ mVar46;
  multireturn_int_int_string_ mVar47;
  multireturn_int_int_string_ mVar48;
  multireturn_int_int_string_ mVar49;
  multireturn_int_int_string_ mVar50;
  multireturn___byte_error_ mVar51;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar52;
  runtime_iface i;
  string a0;
  runtime_iface i_00;
  string a0_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  __interface___ args_04;
  __interface___ args_05;
  __interface___ args_06;
  __interface___ args_07;
  string substr;
  string ky;
  string ky_00;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  multireturn_unsafe_Pointer_bool_ mVar53;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_1200 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_ffffffffffffee80;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar54;
  runtime_mapextra *in_stack_ffffffffffffee88;
  char *in_stack_ffffffffffffee90;
  int in_stack_ffffffffffffee98;
  undefined1 in_stack_ffffffffffffeea0 [128];
  undefined1 auStack_10de [182];
  undefined8 local_1028;
  undefined1 local_1020 [360];
  int local_eb8;
  int local_eb0;
  int64 local_ea8;
  int local_ea0;
  int local_e98;
  int local_e90;
  uint64 local_e88;
  uint64 local_e80;
  int local_e78;
  uint64 local_e70;
  int local_e68;
  int local_e60;
  int local_e58;
  int local_e50;
  int local_e48;
  uint64 local_e40;
  bytes_Buffer *local_e38;
  bytes_Buffer *local_e30;
  bytes_Buffer *local_e28;
  runtime_hmap *local_e20;
  char *local_e18;
  go_uber_org_zap_SugaredLogger *local_e10;
  go_uber_org_zap_SugaredLogger *local_e08;
  uint8 *local_e00;
  runtime_hmap *local_df8;
  runtime_hmap *local_df0;
  runtime_hmap *local_de8;
  uint8 *local_de0;
  uint8 *local_dd8;
  interface___ (*local_dd0) [2];
  interface___ (*local_dc8) [2];
  interface___ (*local_dc0) [2];
  interface___ (*local_db8) [2];
  interface___ (*local_db0) [2];
  interface___ (*local_da8) [2];
  interface___ (*local_da0) [2];
  undefined8 *local_d98;
  interface___ (*local_d90) [2];
  char *local_d88;
  int local_d80;
  uint8 *local_d78;
  app_internal_web_service_chat_service_CompletionsParam *local_d70;
  runtime_itab *local_d68;
  bytes_Buffer *pbStack_d60;
  runtime_itab *local_d58;
  bytes_Buffer *pbStack_d50;
  internal_abi_Type *local_d48;
  string *psStack_d40;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_d38;
  runtime_mapextra *prStack_d30;
  internal_abi_Type *local_d28;
  string *psStack_d20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_d18;
  runtime_mapextra *prStack_d10;
  undefined1 local_d08 [16];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_cf8;
  runtime_mapextra *prStack_cf0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_ce8;
  runtime_mapextra *prStack_ce0;
  undefined1 local_cd8 [12];
  uint32 uStack_ccc;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_cc8;
  runtime_mapextra *prStack_cc0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_cb8;
  runtime_mapextra *prStack_cb0;
  undefined1 local_ca8 [12];
  uint32 uStack_c9c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_c98;
  runtime_mapextra *prStack_c90;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_c88;
  runtime_mapextra *prStack_c80;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_c78;
  undefined1 local_c70 [40];
  undefined8 *local_c48;
  int local_c40;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_bf0;
  runtime_mapextra *aprStack_be8 [10];
  undefined1 local_b98 [48];
  uint8 *local_b68;
  int local_b60;
  uint8 *local_b58;
  int local_b50;
  int local_b48;
  int local_b40;
  string local_b20;
  char *local_b10;
  int local_b08 [6];
  undefined1 local_ad8 [160];
  undefined1 local_a38 [48];
  undefined1 local_a08 [208];
  undefined1 local_938 [224];
  int64 local_858;
  int local_850;
  undefined1 local_7f8 [320];
  undefined8 local_6b8;
  undefined1 local_6b0 [296];
  undefined1 local_588 [40];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_560;
  runtime_mapextra *aprStack_558 [42];
  undefined1 local_408 [152];
  runtime_hmap *local_370;
  undefined1 local_208 [512];
  
  pvVar29 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar30 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var: map[string]bool vipQid@[???]
                       Unresolved local var: int defaultMaxTokens@[???]
                       Unresolved local var: int maxTokensLimit@[???]
                       Unresolved local var: int promptTokenLimit@[???]
                       Unresolved local var: int length@[???]
                       Unresolved local var: int n@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: string userId@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       replyNew@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
                       preReportParam@[???] */
  while ((&uStack0000000000000000 < (undefined1 *)0x1100 ||
         (auStack_10de + -0x22 <= CURRENT_G.stackguard0))) {
    runtime::runtime_morestack_noctxt();
  }
  iVar12 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar12 + 0x40) == 0) {
    local_e60 = 0;
    local_e68 = 0;
    local_de0 = (uint8 *)0x0;
    peVar27 = extraout_RDI;
  }
  else {
    iVar12 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_d78 = *(uint8 **)(iVar12 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar12 + 0x40));
    r.data = local_d78;
    mVar51 = io::io_ReadAll(r);
    peVar27 = mVar51.~r1.tab;
    local_e60 = mVar51.~r0.cap;
    local_e68 = mVar51.~r0.len;
    local_de0 = mVar51.~r0.array;
  }
  local_d80 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_e68,local_e60,peVar27);
  local_e28 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_e28->buf).len = local_e68;
  (local_e28->buf).cap = local_e60;
  (local_e28->buf).array = local_de0;
  rVar31.data = local_e28;
  rVar31.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar31 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar31);
  if (rVar31.tab == (runtime_itab *)0x0) {
    local_d68 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_d60 = local_e28;
    pvVar13 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_d68);
    prVar25 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_d58 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_d50 = local_e28;
    pvVar13 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_d58);
    prVar25 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_d80 + 0x40) = prVar25;
  *(unsafe_Pointer *)(local_d80 + 0x48) = pvVar13;
  local_d70 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
                    /* Unresolved local var: error err@[???] */
  auVar32 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsParam___Pointer_type,
                       local_d70);
  if (auVar32._0_8_ != 0) {
    auVar32 = (**(code **)(auVar32._0_8_ + 0x18))(auVar32._8_8_);
    local_e40 = auVar32._8_8_;
    local_d78 = auVar32._0_8_;
    auVar32 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_e48 = auVar32._8_8_;
    local_d88 = auVar32._0_8_;
    local_d90 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar34.len = local_e40;
    sVar34.str = (char *)local_d78;
    pvVar13 = runtime::runtime_convTstring(sVar34);
    (*local_d90)[0].tab = (interface____itab *)&string___String_type;
    (*local_d90)[0].data = pvVar13;
    val.len = local_e48;
    val.str = local_d88;
    pvVar13 = runtime::runtime_convTstring(val);
    (*local_d90)[1].tab = (interface____itab *)&string___String_type;
    (*local_d90)[1].data = pvVar13;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_d90;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar35.~r1 = 0x3e9;
    mVar35.~r0 = 400;
    mVar35.~r2.len = 0x24;
    mVar35.~r2.str = (uint8 *)s__011199dc;
    return mVar35;
  }
  local_d80 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_e30 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_e30->buf).len = local_e68;
  (local_e30->buf).cap = local_e60;
  (local_e30->buf).array = local_de0;
  i.data = local_e30;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar31 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar31.tab == (runtime_itab *)0x0) {
    local_d68 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_d60 = local_e30;
    pvVar13 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_d68);
    prVar25 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_d58 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_d50 = local_e30;
    pvVar13 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_d58);
    prVar25 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_d80 + 0x40) = prVar25;
  *(unsafe_Pointer *)(local_d80 + 0x48) = pvVar13;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar33 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_e58 = sVar33.len;
  local_dd8 = sVar33.str;
  local_bf0 = pvVar29;
  aprStack_be8[0] = prVar30;
  runtime::runtime_duffzero_00474382(aprStack_be8);
  vVar4.data = in_stack_ffffffffffffee88;
  vVar4.tab = in_stack_ffffffffffffee80;
  sVar7.len = in_stack_ffffffffffffee98;
  sVar7.str = in_stack_ffffffffffffee90;
  pmVar14 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar4,sVar7);
  local_bf0 = in_stack_ffffffffffffee80;
  runtime::runtime_duffcopy_004746d0(aprStack_be8,auStackY_1200 + 0x88);
  local_c78 = local_bf0;
  runtime::runtime_duffcopy_004746d0(local_c70,aprStack_be8);
  if (pmVar14 !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    local_e80 = key;
    psVar23 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         key);
    mVar37.~r1 = local_e80;
    mVar37.~r0 = 500;
    mVar37.~r2 = *psVar23;
    return mVar37;
  }
  if (local_d70->ContentFilter != (bool *)0x0) {
    paiVar15 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar15)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar15)[0].data = &gostr_check_param_part_param_not_allow;
    (*paiVar15)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar15)[1].data = &gostr_content_filter;
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar15;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
    mVar36.~r1 = 0x3e9;
    mVar36.~r0 = 400;
    mVar36.~r2.len = 0x1a;
    mVar36.~r2.str = (uint8 *)s_content_filter_0110b195;
    return mVar36;
  }
  local_e40 = local_c40;
  iVar12 = 0;
  paVar26 = local_d70;
  do {
    bVar28 = SBORROW8(iVar12,local_c40);
    iVar3 = iVar12 - local_c40;
    if (local_c40 <= iVar12) {
LAB_00e6132b:
      if (bVar28 == iVar3 < 0) {
        local_dd0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_dd0)[0].tab = (interface____itab *)&string___String_type;
        (*local_dd0)[0].data = &gostr_check_param_model_not_allow_;
        pvVar13 = runtime::runtime_convTstring(local_d70->Model);
        (*local_dd0)[1].tab = (interface____itab *)&string___String_type;
        (*local_dd0)[1].data = pvVar13;
        c_18.data = pvStack0000000000000018;
        c_18.tab = prStack0000000000000010;
        args_07.len = 2;
        args_07.array = (interface___ *)local_dd0;
        args_07.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_18,args_07);
        mVar50.~r1 = 0x3e9;
        mVar50.~r0 = 400;
        mVar50.~r2.len = 0x20;
        mVar50.~r2.str = (uint8 *)s_model_011139c5;
        return mVar50;
      }
      local_560 = pvVar29;
      aprStack_558[0] = prVar30;
      runtime::runtime_duffzero_00474334(local_588);
      pvVar54 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)(paVar26->Model).str;
      runtime::runtime_duffcopy_0047461a(auStackY_1200 + 0x88,&(paVar26->Model).len);
      pmVar16 = app_internal_router_middleware___middleware__checkParamRange(self);
      local_560 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)local_1028;
      runtime::runtime_duffcopy_0047461a(aprStack_558,local_1020);
      local_6b8 = local_560;
      runtime::runtime_duffcopy_0047461a(local_6b0,aprStack_558);
      if (extraout_RDI_00 != 0) {
        local_e80 = key_01;
        psVar23 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,key_01);
        mVar49.~r1 = local_e80;
        mVar49.~r0 = 500;
        mVar49.~r2 = *psVar23;
        return mVar49;
      }
      if ((char)pmVar16 != '\0') {
        local_eb0 = extraout_RCX;
        local_e00 = extraout_RBX;
        local_da0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_da0)[0].tab = (interface____itab *)&string___String_type;
        (*local_da0)[0].data = &gostr_check_param_range_not_allow;
        val_00.len = local_eb0;
        val_00.str = (char *)local_e00;
        pvVar13 = runtime::runtime_convTstring(val_00);
        (*local_da0)[1].tab = (interface____itab *)&string___String_type;
        (*local_da0)[1].data = pvVar13;
        c_03.data = pvStack0000000000000018;
        c_03.tab = prStack0000000000000010;
        args_01.len = 2;
        args_01.array = (interface___ *)local_da0;
        args_01.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
        mVar38.~r1 = 0x3e9;
        mVar38.~r0 = 400;
        mVar38.~r2.len = local_eb0;
        mVar38.~r2.str = local_e00;
        return mVar38;
      }
      c_04.data = pvStack0000000000000018;
      c_04.tab = prStack0000000000000010;
      local_e90 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_04);
      if (((local_d70->Model).len < 6) ||
         (cVar10 = runtime::runtime_memequal((local_d70->Model).str,"360GPT",6), cVar10 == '\0')) {
        substr.len = 6;
        substr.str = "360gpt";
        iVar17 = strings::strings_Index(local_d70->Model,substr);
        bVar28 = -1 < iVar17;
      }
      else {
        bVar28 = true;
      }
      if (bVar28) {
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
        runtime::runtime_duffzero_0047433d(local_7f8);
        vVar5.data = in_stack_ffffffffffffee88;
        vVar5.tab = pvVar54;
        sVar8.len = in_stack_ffffffffffffee98;
        sVar8.str = in_stack_ffffffffffffee90;
        pmVar18 = (*((self->admManageApi).tab)->GetModelConfig)
                            ((self->admManageApi).data,prStack0000000000000010,vVar5,sVar8);
        runtime::runtime_duffcopy_00474628(local_7f8,auStackY_1200 + 0x80);
        runtime::runtime_duffcopy_00474628(local_938,local_7f8);
        if (pmVar18 !=
            (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
             *)0x0) {
          local_e88 = key_00;
          psVar23 = runtime::runtime_mapaccess1_fast64
                              (&map_int_string___Map_type,
                               (runtime_hmap *)app_internal_web_code_codeText,key_00);
          mVar39.~r1 = local_e88;
          mVar39.~r0 = 500;
          mVar39.~r2 = *psVar23;
          return mVar39;
        }
        local_e78 = local_850 - local_e90;
      }
      else {
                    /* Unresolved local var: map[string]int modelMaxTokensMap@[???]
                       Unresolved local var: map[string]int modelPromptTokensMap@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
        local_ca8._0_8_ = pvVar29;
        unique0x10002210 = prVar30;
        local_c98 = pvVar29;
        prStack_c90 = prVar30;
        local_c88 = pvVar29;
        prStack_c80 = prVar30;
        runtime::runtime_duffzero_00474362(local_a38);
        local_c98 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)local_a08;
        uVar11 = runtime::runtime_fastrand();
        uStack_c9c = uVar11;
        local_cd8._0_8_ = pvVar29;
        unique0x100021e0 = prVar30;
        local_cc8 = pvVar29;
        prStack_cc0 = prVar30;
        local_cb8 = pvVar29;
        prStack_cb0 = prVar30;
        runtime::runtime_duffzero_00474362(local_b08);
        local_cc8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)local_ad8;
        uVar11 = runtime::runtime_fastrand();
        uStack_ccc = uVar11;
        runtime::runtime_duffzero_004742f8(local_208);
        app/internal/pkg/config::app_internal_pkg_config_GetCnf();
        runtime::runtime_duffcopy_00474580(local_208,auStackY_1200 + 0x80);
        runtime::runtime_duffcopy_00474580(local_408,local_208);
        if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string]map[string]int openaiModelConfig@[???] */
          local_df8 = local_370;
          ky.len = 0xc;
          ky.str = "total_tokens";
          piVar20 = runtime::runtime_mapaccess1_faststr
                              (&map_string_map_string_int___Map_type,local_370,ky);
          local_de8 = (runtime_hmap *)*piVar20;
          ky_00.len = 0xd;
          ky_00.str = "prompt_tokens";
          puVar19 = runtime::runtime_mapaccess1_faststr
                              (&map_string_map_string_int___Map_type,local_df8,ky_00);
          local_df0 = (runtime_hmap *)*puVar19;
        }
        else {
          local_df0 = (runtime_hmap *)local_cd8;
          local_de8 = (runtime_hmap *)local_ca8;
        }
        piVar20 = runtime::runtime_mapaccess1_faststr
                            (&map_string_int___Map_type,local_df0,local_d70->Model);
        if (*piVar20 < 1) {
          local_ea8 = 0x400;
        }
        else {
          piVar21 = runtime::runtime_mapaccess1_faststr
                              (&map_string_int___Map_type,local_df0,local_d70->Model);
          local_ea8 = *piVar21;
        }
        piVar20 = runtime::runtime_mapaccess1_faststr
                            (&map_string_int___Map_type,local_de8,local_d70->Model);
        if (*piVar20 < 1) {
          local_850 = 0x800;
        }
        else {
          piVar20 = runtime::runtime_mapaccess1_faststr
                              (&map_string_int___Map_type,local_de8,local_d70->Model);
          local_850 = *piVar20;
        }
        local_e78 = local_850 - local_e90;
        local_858 = local_ea8;
      }
      if (local_d70->MaxTokens != (int *)0x0) {
        local_e78 = *local_d70->MaxTokens;
      }
      if (local_d70->N == (int *)0x0) {
        local_ea0 = 1;
      }
      else {
        local_ea0 = *local_d70->N;
      }
      if (local_858 < local_e90) {
        sVar34 = strconv::strconv_FormatInt(local_858,10);
        a0_00.len = 0x31;
        a0_00.str = &DAT_011289fa;
        sVar33 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,sVar34);
        mVar48.~r1 = 0x3e9;
        mVar48.~r0 = 400;
        mVar48.~r2 = sVar33;
        return mVar48;
      }
      c_05.data = pvStack0000000000000018;
      c_05.tab = prStack0000000000000010;
      local_ea8 = local_858;
      local_e98 = local_850;
      iVar12 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_05);
      if (local_ea8 < iVar12) {
        c_06.data = pvStack0000000000000018;
        c_06.tab = prStack0000000000000010;
        local_e08 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_06);
        c_07.data = pvStack0000000000000018;
        c_07.tab = prStack0000000000000010;
        uVar22 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_07);
        local_d28 = &string___String_type;
        psStack_d20 = &gostr_tokenizer_update_affect;
        local_d18 = pvVar29;
        prStack_d10 = prVar30;
        prStack_d10 = runtime::runtime_convT64(uVar22);
        local_d18 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&int___Int_type;
        in_stack_ffffffffffffee90 = (char *)0x0;
        pvVar54 = pvVar29;
        in_stack_ffffffffffffee88 = prVar30;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_e08);
      }
      if ((local_e98 < local_e78 + local_e90) || (local_e78 < 1)) {
        sVar34 = strconv::strconv_FormatInt(local_e98,10);
        a0.len = 0x56;
        a0.str = &DAT_01137d7e;
        sVar33 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar34);
        mVar40.~r1 = 0x3e9;
        mVar40.~r0 = 400;
        mVar40.~r2 = sVar33;
        return mVar40;
      }
      c_08.data = pvStack0000000000000018;
      c_08.tab = prStack0000000000000010;
      iVar12 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_08);
      if (local_e98 < local_e78 + iVar12) {
        c_09.data = pvStack0000000000000018;
        c_09.tab = prStack0000000000000010;
        local_e10 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_09);
        c_10.data = pvStack0000000000000018;
        c_10.tab = prStack0000000000000010;
        uVar22 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_10);
        local_d48 = &string___String_type;
        psStack_d40 = &gostr_tokenizer_update_affect;
        local_d38 = pvVar29;
        prStack_d30 = prVar30;
        prStack_d30 = runtime::runtime_convT64(uVar22);
        local_d38 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&int___Int_type;
        in_stack_ffffffffffffee90 = (char *)0x0;
        pvVar54 = pvVar29;
        in_stack_ffffffffffffee88 = prVar30;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_e10);
      }
      psVar1 = local_d70->User;
      if (psVar1 == (string *)0x0) {
        local_eb8 = 0;
        local_e18 = (char *)0x0;
      }
      else {
        local_e18 = psVar1->str;
        local_eb8 = psVar1->len;
      }
      c_11.data = pvStack0000000000000018;
      c_11.tab = prStack0000000000000010;
      sVar33 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_11);
      local_e40 = sVar33.len;
      local_d78 = sVar33.str;
      c_12.data = pvStack0000000000000018;
      c_12.tab = prStack0000000000000010;
      sVar33 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_12);
      iVar12 = local_ea0 * local_e78;
      runtime::runtime_duffzero_00474379(local_b98);
      local_b68 = local_dd8;
      local_b60 = local_e58;
      local_b58 = local_d78;
      local_b50 = local_e40;
      local_b48 = local_e90;
      local_b10 = local_e18;
      local_b08[0] = local_eb8;
      self_00 = (self->admManageApi).data;
      pPVar2 = ((self->admManageApi).tab)->PreReportUse;
      local_b40 = iVar12;
      local_b20 = sVar33;
      runtime::runtime_duffcopy_004746c2(auStackY_1200 + 0x80,&local_b68);
      vVar6.data = in_stack_ffffffffffffee88;
      vVar6.tab = pvVar54;
      aVar9.KeyVal.len = in_stack_ffffffffffffee98;
      aVar9.KeyVal.str = in_stack_ffffffffffffee90;
      aVar9.Model.str = (char *)in_stack_ffffffffffffeea0._0_8_;
      aVar9.Model.len = in_stack_ffffffffffffeea0._8_8_;
      aVar9.UseTokensReq = in_stack_ffffffffffffeea0._16_8_;
      aVar9.UseTokensRep = in_stack_ffffffffffffeea0._24_8_;
      aVar9.Images = in_stack_ffffffffffffeea0._32_8_;
      aVar9.ImgW = in_stack_ffffffffffffeea0._40_8_;
      aVar9.ImgH = in_stack_ffffffffffffeea0._48_8_;
      aVar9.ReqId.str = (char *)in_stack_ffffffffffffeea0._56_8_;
      aVar9.ReqId.len = in_stack_ffffffffffffeea0._64_8_;
      aVar9.UserId.str = (char *)in_stack_ffffffffffffeea0._72_8_;
      aVar9.UserId.len = in_stack_ffffffffffffeea0._80_8_;
      aVar9.Action.str = (char *)in_stack_ffffffffffffeea0._88_8_;
      aVar9.Action.len = in_stack_ffffffffffffeea0._96_8_;
      aVar9.Quality.str = (char *)in_stack_ffffffffffffeea0._104_8_;
      aVar9.Quality.len = in_stack_ffffffffffffeea0._112_8_;
      aVar9.OrgId = in_stack_ffffffffffffeea0._120_8_;
      mVar52 = (*pPVar2)(self_00,vVar6,aVar9);
      local_e70 = mVar52.~r2;
      uVar22 = mVar52.~r0.Errno;
      if (mVar52.~r1.tab != (error_itab *)0x0) {
        psVar23 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,local_e70);
        mVar47.~r1 = local_e70;
        mVar47.~r0 = 500;
        mVar47.~r2 = *psVar23;
        return mVar47;
      }
      if (uVar22 == 0x7598) {
        local_dc8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_dc8)[0].tab = (interface____itab *)&string___String_type;
        (*local_dc8)[0].data = &gostr_pre_report_apikey_not_enough;
        pvVar13 = runtime::runtime_convT64(0x7598);
        (*local_dc8)[1].tab = (interface____itab *)&int___Int_type;
        (*local_dc8)[1].data = pvVar13;
        c_17.data = pvStack0000000000000018;
        c_17.tab = prStack0000000000000010;
        args_06.len = 2;
        args_06.array = (interface___ *)local_dc8;
        args_06.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_17,args_06);
        psVar23 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,0x3ec);
        mVar46.~r1 = 0x3ec;
        mVar46.~r0 = 0x191;
        mVar46.~r2 = *psVar23;
        return mVar46;
      }
      if (uVar22 == 0x7597) {
        local_dc0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_dc0)[0].tab = (interface____itab *)&string___String_type;
        (*local_dc0)[0].data = &gostr_pre_report_apikey_day_limit;
        pvVar13 = runtime::runtime_convT64(0x7597);
        (*local_dc0)[1].tab = (interface____itab *)&int___Int_type;
        (*local_dc0)[1].data = pvVar13;
        c_16.data = pvStack0000000000000018;
        c_16.tab = prStack0000000000000010;
        args_05.len = 2;
        args_05.array = (interface___ *)local_dc0;
        args_05.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_16,args_05);
        psVar23 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,0x3ee);
        mVar45.~r1 = 0x3ee;
        mVar45.~r0 = 0x191;
        mVar45.~r2 = *psVar23;
        return mVar45;
      }
      if (uVar22 == 0x7595) {
        local_db8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_db8)[0].tab = (interface____itab *)&string___String_type;
        (*local_db8)[0].data = &gostr_pre_report_apikey_not_exist;
        pvVar13 = runtime::runtime_convT64(0x7595);
        (*local_db8)[1].tab = (interface____itab *)&int___Int_type;
        (*local_db8)[1].data = pvVar13;
        c_15.data = pvStack0000000000000018;
        c_15.tab = prStack0000000000000010;
        args_04.len = 2;
        args_04.array = (interface___ *)local_db8;
        args_04.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_15,args_04);
        psVar23 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,0x3ef);
        mVar44.~r1 = 0x3ef;
        mVar44.~r0 = 0x191;
        mVar44.~r2 = *psVar23;
        return mVar44;
      }
      if (uVar22 == 0x7596) {
        local_db0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_db0)[0].tab = (interface____itab *)&string___String_type;
        (*local_db0)[0].data = &gostr_pre_report_apikey_expire;
        pvVar13 = runtime::runtime_convT64(0x7596);
        (*local_db0)[1].tab = (interface____itab *)&int___Int_type;
        (*local_db0)[1].data = pvVar13;
        c_14.data = pvStack0000000000000018;
        c_14.tab = prStack0000000000000010;
        args_03.len = 2;
        args_03.array = (interface___ *)local_db0;
        args_03.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_14,args_03);
        psVar23 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,0x3f0);
        mVar43.~r1 = 0x3f0;
        mVar43.~r0 = 0x191;
        mVar43.~r2 = *psVar23;
        return mVar43;
      }
      if (uVar22 != 0) {
        local_e40 = uVar22;
        local_da8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_da8)[0].tab = (interface____itab *)&string___String_type;
        (*local_da8)[0].data = &gostr_pre_report_error_unknown;
        pvVar13 = runtime::runtime_convT64(local_e40);
        (*local_da8)[1].tab = (interface____itab *)&int___Int_type;
        (*local_da8)[1].data = pvVar13;
        c_13.data = pvStack0000000000000018;
        c_13.tab = prStack0000000000000010;
        args_02.len = 2;
        args_02.array = (interface___ *)local_da8;
        args_02.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_13,args_02);
        psVar23 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,0x3eb);
        mVar41.~r1 = 0x3eb;
        mVar41.~r0 = 500;
        mVar41.~r2 = *psVar23;
        return mVar41;
      }
      pvVar13 = runtime::runtime_convT64(mVar52.~r0.Data.Pid);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar13);
      local_d08._0_8_ = pvVar29;
      local_d08._8_8_ = prVar30;
      local_cf8 = pvVar29;
      prStack_cf0 = prVar30;
      local_ce8 = pvVar29;
      prStack_ce0 = prVar30;
      local_e20 = runtime::runtime_makemap(&map_string_bool___Map_type,9,(runtime_hmap *)local_d08);
      s.len = 10;
      s.str = "3429579045";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s);
      *puVar24 = 1;
      s_00.len = 10;
      s_00.str = "3429579046";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_00);
      *puVar24 = 1;
      s_01.len = 10;
      s_01.str = "3429579047";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_01);
      *puVar24 = 1;
      s_02.len = 10;
      s_02.str = "3429579048";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_02);
      *puVar24 = 1;
      s_03.len = 10;
      s_03.str = "3429579049";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_03);
      *puVar24 = 1;
      s_04.len = 10;
      s_04.str = "3429579050";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_04);
      *puVar24 = 1;
      s_05.len = 10;
      s_05.str = "3429579051";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_05);
      *puVar24 = 1;
      s_06.len = 10;
      s_06.str = "3429579052";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_06);
      *puVar24 = 1;
      s_07.len = 10;
      s_07.str = "3429579053";
      puVar24 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_e20,s_07);
      *puVar24 = 1;
                    /* Unresolved local var: bool ok@[???] */
      if ((local_d70->User != (string *)0x0) &&
         (mVar53 = runtime::runtime_mapaccess2_faststr
                             (&map_string_bool___Map_type,local_e20,*local_d70->User),
         mVar53.~r1 != false)) {
        (**(code **)&prStack0000000000000010[0xb].hash)
                  (pvStack0000000000000018,"is_vip_qid",10,&bool___Bool_type,0x2212ac8);
      }
      pvVar13 = runtime::runtime_convT
                          (&app/internal/web/service/chat_service::
                            app_internal_web_service_chat_service_CompletionsParam___Struct_type.
                            Type,&local_6b8);
      v.data = pvVar13;
      v.tab = (interface____itab *)
              &app/internal/web/service/chat_service::
               app_internal_web_service_chat_service_CompletionsParam___Struct_type;
      mVar51 = encoding/json::encoding_json_Marshal(v);
      local_e60 = mVar51.~r0.cap;
      local_e68 = mVar51.~r0.len;
      local_de0 = mVar51.~r0.array;
      local_d80 = (*(code *)prStack0000000000000010[10].inter)
                            (pvStack0000000000000018,local_e68,local_e60,mVar51.~r1.tab,
                             mVar51.~r1.data);
      local_e38 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
      (local_e38->buf).len = local_e68;
      (local_e38->buf).cap = local_e60;
      (local_e38->buf).array = local_de0;
      i_00.data = local_e38;
      i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      rVar31 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
      if (rVar31.tab == (runtime_itab *)0x0) {
        local_d68 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
        pbStack_d60 = local_e38;
        pvVar13 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_d68);
        prVar25 = &io::io_nopCloser__implements__io_ReadCloser__itab;
      }
      else {
        local_d58 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
        pbStack_d50 = local_e38;
        pvVar13 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_d58);
        prVar25 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
      }
      *(runtime_itab **)(local_d80 + 0x40) = prVar25;
      *(unsafe_Pointer *)(local_d80 + 0x48) = pvVar13;
      mVar42.~r2 = (string)ZEXT816(0);
      mVar42.~r0 = 200;
      mVar42.~r1 = 0;
      return mVar42;
    }
    local_e50 = local_c48[1];
    local_d78 = (uint8 *)*local_c48;
    local_e48 = iVar12;
    local_d98 = local_c48;
    if ((paVar26->Model).len == local_e50) {
      cVar10 = runtime::runtime_memequal((paVar26->Model).str);
      paVar26 = local_d70;
      local_c40 = local_e40;
    }
    else {
      cVar10 = '\0';
    }
    if (cVar10 == '\0') {
      c_02.data = pvStack0000000000000018;
      c_02.tab = prStack0000000000000010;
      sVar33 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_02);
      if (sVar33.len == local_e50) {
        cVar10 = runtime::runtime_memequal(sVar33.str,local_d78,sVar33.len);
      }
      else {
        cVar10 = '\0';
      }
      paVar26 = local_d70;
      local_c40 = local_e40;
    }
    else {
      cVar10 = '\x01';
    }
    if (cVar10 != '\0') {
      bVar28 = SBORROW8(local_e48,local_c40);
      iVar3 = local_e48 - local_c40;
      goto LAB_00e6132b;
    }
    local_c48 = local_d98 + 4;
    iVar12 = local_e48 + 1;
  } while( true );
}

