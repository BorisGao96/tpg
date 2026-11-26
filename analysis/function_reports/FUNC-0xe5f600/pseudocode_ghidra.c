// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParam  (FUNC-0xe5f600, entry 0xe5f600)


/* WARNING: Removing unreachable block (ram,0x00e5f8c3) */
/* WARNING: Removing unreachable block (ram,0x00e60b4c) */
/* WARNING: Removing unreachable block (ram,0x00e609c8) */
/* WARNING: Removing unreachable block (ram,0x00e5f9b3) */
/* WARNING: Removing unreachable block (ram,0x00e5f70c) */
/* WARNING: Removing unreachable block (ram,0x00e5f7e6) */
/* WARNING: Removing unreachable block (ram,0x00e5fa75) */
/* WARNING: Removing unreachable block (ram,0x00e60a89) */
/* WARNING: Removing unreachable block (ram,0x00e5fed3) */
/* WARNING: Removing unreachable block (ram,0x00e5f908) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParam(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f2a38 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:90
   Golang stacktrace signature: func app/internal/router/middleware.(*middleware).checkParam(8,
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) checkParam(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__checkParam
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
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
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  string sVar4;
  string sVar5;
  char cVar6;
  uint32 uVar7;
  int iVar8;
  unsafe_Pointer pvVar9;
  unsafe_Pointer pvVar10;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar11;
  interface___ (*paiVar12) [2];
  multireturn_app_internal_web_service_chat_service_CompletionsParam_bool_string_error_int_ *pmVar13
  ;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar14;
  string *psVar15;
  int extraout_RAX;
  undefined8 *puVar16;
  int *piVar17;
  int iVar18;
  uint64 uVar19;
  undefined1 *puVar20;
  void *in_RCX;
  runtime_itab *prVar21;
  uint64 key;
  int extraout_RCX;
  uint64 key_00;
  runtime_itab *in_RBX;
  uint8 *extraout_RBX;
  app_internal_web_service_chat_service_CompletionsParam *paVar22;
  error_itab *extraout_RDI;
  error_itab *peVar23;
  int extraout_RDI_00;
  uint64 key_01;
  bool bVar24;
  runtime_mapextra *prVar25;
  io_Reader r;
  runtime_iface rVar26;
  undefined1 auVar27 [16];
  string val;
  string val_00;
  string sVar28;
  string sVar29;
  any v;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn_int_int_string_ mVar34;
  multireturn_int_int_string_ mVar35;
  multireturn_int_int_string_ mVar36;
  multireturn_int_int_string_ mVar37;
  multireturn_int_int_string_ mVar38;
  multireturn_int_int_string_ mVar39;
  multireturn___byte_error_ mVar40;
  runtime_iface i;
  string a0;
  string a0_00;
  runtime_iface i_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string substr;
  string ky;
  string ky_00;
  string substr_00;
  string substr_01;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  multireturn_unsafe_Pointer_bool_ mVar41;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_1128 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_ffffffffffffef58;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar42;
  unsafe_Pointer in_stack_ffffffffffffef60;
  char *in_stack_ffffffffffffef68;
  int in_stack_ffffffffffffef70;
  undefined1 auStack_1028 [216];
  undefined8 local_f50;
  undefined1 local_f48 [360];
  int local_de0;
  int local_dd8;
  uint64 local_dd0;
  int local_dc8;
  int local_dc0;
  int local_db8;
  uint64 local_db0;
  uint64 local_da8;
  uint64 local_da0;
  int local_d98;
  int local_d90;
  int local_d88;
  int local_d80;
  int local_d78;
  bytes_Buffer *local_d70;
  bytes_Buffer *local_d68;
  bytes_Buffer *local_d60;
  runtime_hmap *local_d58;
  go_uber_org_zap_SugaredLogger *local_d50;
  go_uber_org_zap_SugaredLogger *local_d48;
  uint8 *local_d40;
  runtime_hmap *local_d38;
  runtime_hmap *local_d30;
  runtime_hmap *local_d28;
  uint8 *local_d20;
  interface___ (*local_d18) [2];
  interface___ (*local_d10) [2];
  undefined8 *local_d08;
  interface___ (*local_d00) [2];
  char *local_cf8;
  int local_cf0;
  char *local_ce8;
  app_internal_web_service_chat_service_CompletionsParam *local_ce0;
  runtime_itab *local_cd8;
  bytes_Buffer *pbStack_cd0;
  runtime_itab *local_cc8;
  bytes_Buffer *pbStack_cc0;
  internal_abi_Type *local_cb8;
  string *psStack_cb0;
  internal_abi_Type *local_ca8;
  runtime_mapextra *prStack_ca0;
  internal_abi_Type *local_c98;
  string *psStack_c90;
  internal_abi_Type *local_c88;
  runtime_mapextra *prStack_c80;
  undefined1 local_c78 [16];
  unsafe_Pointer local_c68;
  runtime_mapextra *prStack_c60;
  unsafe_Pointer local_c58;
  runtime_mapextra *prStack_c50;
  undefined1 local_c48 [12];
  uint32 uStack_c3c;
  undefined1 *local_c38;
  runtime_mapextra *prStack_c30;
  unsafe_Pointer local_c28;
  runtime_mapextra *prStack_c20;
  undefined1 local_c18 [12];
  uint32 uStack_c0c;
  undefined1 *local_c08;
  runtime_mapextra *prStack_c00;
  unsafe_Pointer local_bf8;
  runtime_mapextra *prStack_bf0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_be8;
  undefined1 local_be0 [40];
  undefined8 *local_bb8;
  int local_bb0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_b60;
  runtime_mapextra *aprStack_b58 [10];
  undefined1 local_b08 [48];
  undefined1 local_ad8 [160];
  undefined1 local_a38 [48];
  undefined1 local_a08 [208];
  undefined1 local_938 [224];
  int local_858;
  int local_850;
  undefined1 local_7f8 [320];
  undefined8 local_6b8;
  undefined1 local_6b0 [296];
  undefined1 local_588 [40];
  unsafe_Pointer local_560;
  runtime_mapextra *aprStack_558 [42];
  undefined1 local_408 [152];
  runtime_hmap *local_370;
  undefined1 local_208 [512];
  
  pvVar10 = (unsafe_Pointer)0x0;
  prVar25 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: map[string]bool vipQid@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var: int defaultMaxTokens@[???]
                       Unresolved local var: int maxTokensLimit@[???]
                       Unresolved local var: int promptTokenLimit@[???]
                       Unresolved local var: int length@[???]
                       Unresolved local var: int n@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       replyNew@[???] */
  while ((&uStack0000000000000000 < (undefined1 *)0x1028 || (auStack_1028 <= CURRENT_G.stackguard0))
        ) {
    runtime::runtime_morestack_noctxt();
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar8 + 0x40) == 0) {
    local_d90 = 0;
    local_d98 = 0;
    local_d20 = (uint8 *)0x0;
    peVar23 = extraout_RDI;
  }
  else {
    iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_ce8 = *(char **)(iVar8 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar8 + 0x40));
    r.data = local_ce8;
    mVar40 = io::io_ReadAll(r);
    peVar23 = mVar40.~r1.tab;
    local_d90 = mVar40.~r0.cap;
    local_d98 = mVar40.~r0.len;
    local_d20 = mVar40.~r0.array;
  }
  local_cf0 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_d98,local_d90,peVar23);
  local_d60 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_d60->buf).len = local_d98;
  (local_d60->buf).cap = local_d90;
  (local_d60->buf).array = local_d20;
  rVar26.data = local_d60;
  rVar26.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar26 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar26);
  if (rVar26.tab == (runtime_itab *)0x0) {
    local_cd8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_cd0 = local_d60;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_cd8);
    prVar21 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_cc8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_cc0 = local_d60;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_cc8);
    prVar21 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_cf0 + 0x40) = prVar21;
  *(unsafe_Pointer *)(local_cf0 + 0x48) = pvVar9;
  local_ce0 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
                    /* Unresolved local var: error err@[???] */
  auVar27 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsParam___Pointer_type,
                       local_ce0);
  if (auVar27._0_8_ != 0) {
    auVar27 = (**(code **)(auVar27._0_8_ + 0x18))(auVar27._8_8_);
    local_d78 = auVar27._8_8_;
    local_ce8 = auVar27._0_8_;
    auVar27 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_d80 = auVar27._8_8_;
    local_cf8 = auVar27._0_8_;
    local_d00 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar28.len = local_d78;
    sVar28.str = local_ce8;
    pvVar10 = runtime::runtime_convTstring(sVar28);
    (*local_d00)[0].tab = (interface____itab *)&string___String_type;
    (*local_d00)[0].data = pvVar10;
    val.len = local_d80;
    val.str = local_cf8;
    pvVar10 = runtime::runtime_convTstring(val);
    (*local_d00)[1].tab = (interface____itab *)&string___String_type;
    (*local_d00)[1].data = pvVar10;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_d00;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar30.~r1 = 0x3e9;
    mVar30.~r0 = 400;
    mVar30.~r2.len = 0x24;
    mVar30.~r2.str = (uint8 *)s__011199dc;
    return mVar30;
  }
  local_cf0 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_d68 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_d68->buf).len = local_d98;
  (local_d68->buf).cap = local_d90;
  (local_d68->buf).array = local_d20;
  i.data = local_d68;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar26 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar26.tab == (runtime_itab *)0x0) {
    local_cd8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_cd0 = local_d68;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_cd8);
    prVar21 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_cc8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_cc0 = local_d68;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_cc8);
    prVar21 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_cf0 + 0x40) = prVar21;
  *(unsafe_Pointer *)(local_cf0 + 0x48) = pvVar9;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_b60 = pvVar10;
  aprStack_b58[0] = prVar25;
  runtime::runtime_duffzero_00474382(aprStack_b58);
  vVar2.data = in_stack_ffffffffffffef60;
  vVar2.tab = in_stack_ffffffffffffef58;
  sVar4.len = in_stack_ffffffffffffef70;
  sVar4.str = in_stack_ffffffffffffef68;
  pmVar11 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar4);
  local_b60 = in_stack_ffffffffffffef58;
  runtime::runtime_duffcopy_004746d0(aprStack_b58,auStackY_1128 + 0x88);
  local_be8 = local_b60;
  runtime::runtime_duffcopy_004746d0(local_be0,aprStack_b58);
  if (pmVar11 !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    local_da8 = key;
    psVar15 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         key);
    mVar32.~r1 = local_da8;
    mVar32.~r0 = 500;
    mVar32.~r2 = *psVar15;
    return mVar32;
  }
  if ((local_ce0->ContentFilter != (bool *)0x0) && (*local_ce0->ContentFilter == false)) {
    paiVar12 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar12)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar12)[0].data = &gostr_check_param_part_param_not_allow;
    (*paiVar12)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar12)[1].data = &gostr_content_filter;
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar12;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
    mVar31.~r1 = 0x3e9;
    mVar31.~r0 = 400;
    mVar31.~r2.len = 0x1a;
    mVar31.~r2.str = (uint8 *)s_content_filter_0110b195;
    return mVar31;
  }
  local_d78 = local_bb0;
  iVar8 = 0;
  paVar22 = local_ce0;
  do {
    bVar24 = SBORROW8(iVar8,local_bb0);
    iVar1 = iVar8 - local_bb0;
    if (local_bb0 <= iVar8) {
LAB_00e5fd53:
      if (bVar24 == iVar1 < 0) {
        local_d18 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_d18)[0].tab = (interface____itab *)&string___String_type;
        (*local_d18)[0].data = &gostr_check_param_model_not_allow_;
        pvVar10 = runtime::runtime_convTstring(local_ce0->Model);
        (*local_d18)[1].tab = (interface____itab *)&string___String_type;
        (*local_d18)[1].data = pvVar10;
        c_11.data = pvStack0000000000000018;
        c_11.tab = prStack0000000000000010;
        args_02.len = 2;
        args_02.array = (interface___ *)local_d18;
        args_02.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_11,args_02);
        mVar39.~r1 = 0x3e9;
        mVar39.~r0 = 400;
        mVar39.~r2.len = 0x20;
        mVar39.~r2.str = (uint8 *)s_model_011139c5;
        return mVar39;
      }
      local_560 = pvVar10;
      aprStack_558[0] = prVar25;
      runtime::runtime_duffzero_00474334(local_588);
      pvVar42 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)(paVar22->Model).str;
      runtime::runtime_duffcopy_0047461a(auStackY_1128 + 0x88,&(paVar22->Model).len);
      pmVar13 = app_internal_router_middleware___middleware__checkParamRange(self);
      local_560 = (unsafe_Pointer)local_f50;
      runtime::runtime_duffcopy_0047461a(aprStack_558,local_f48);
      local_6b8 = local_560;
      runtime::runtime_duffcopy_0047461a(local_6b0,aprStack_558);
      if (extraout_RDI_00 != 0) {
        local_da8 = key_01;
        psVar15 = runtime::runtime_mapaccess1_fast64
                            (&map_int_string___Map_type,
                             (runtime_hmap *)app_internal_web_code_codeText,key_01);
        mVar38.~r1 = local_da8;
        mVar38.~r0 = 500;
        mVar38.~r2 = *psVar15;
        return mVar38;
      }
      if ((char)pmVar13 != '\0') {
        local_de0 = extraout_RCX;
        local_d40 = extraout_RBX;
        local_d10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_d10)[0].tab = (interface____itab *)&string___String_type;
        (*local_d10)[0].data = &gostr_check_param_range_not_allow;
        val_00.len = local_de0;
        val_00.str = (char *)local_d40;
        pvVar10 = runtime::runtime_convTstring(val_00);
        (*local_d10)[1].tab = (interface____itab *)&string___String_type;
        (*local_d10)[1].data = pvVar10;
        c_03.data = pvStack0000000000000018;
        c_03.tab = prStack0000000000000010;
        args_01.len = 2;
        args_01.array = (interface___ *)local_d10;
        args_01.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
        mVar33.~r1 = 0x3e9;
        mVar33.~r0 = 400;
        mVar33.~r2.len = local_de0;
        mVar33.~r2.str = local_d40;
        return mVar33;
      }
      c_04.data = pvStack0000000000000018;
      c_04.tab = prStack0000000000000010;
      local_dc0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_04);
      if (((local_ce0->Model).len < 6) ||
         (cVar6 = runtime::runtime_memequal((local_ce0->Model).str,"360GPT",6), cVar6 == '\0')) {
        substr.len = 6;
        substr.str = "360gpt";
        iVar18 = strings::strings_Index(local_ce0->Model,substr);
        bVar24 = -1 < iVar18;
      }
      else {
        bVar24 = true;
      }
      if (bVar24) {
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
        runtime::runtime_duffzero_0047433d(local_7f8);
        vVar3.data = in_stack_ffffffffffffef60;
        vVar3.tab = pvVar42;
        sVar5.len = in_stack_ffffffffffffef70;
        sVar5.str = in_stack_ffffffffffffef68;
        pmVar14 = (*((self->admManageApi).tab)->GetModelConfig)
                            ((self->admManageApi).data,prStack0000000000000010,vVar3,sVar5);
        runtime::runtime_duffcopy_00474628(local_7f8,auStackY_1128 + 0x80);
        runtime::runtime_duffcopy_00474628(local_938,local_7f8);
        if (pmVar14 !=
            (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
             *)0x0) {
          local_db0 = key_00;
          psVar15 = runtime::runtime_mapaccess1_fast64
                              (&map_int_string___Map_type,
                               (runtime_hmap *)app_internal_web_code_codeText,key_00);
          mVar34.~r1 = local_db0;
          mVar34.~r0 = 500;
          mVar34.~r2 = *psVar15;
          return mVar34;
        }
        local_da0 = local_850 - local_dc0;
      }
      else {
                    /* Unresolved local var: map[string]int modelMaxTokensMap@[???]
                       Unresolved local var: map[string]int modelPromptTokensMap@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
        local_c18._0_8_ = pvVar10;
        unique0x100018bb = prVar25;
        local_c08 = pvVar10;
        prStack_c00 = prVar25;
        local_bf8 = pvVar10;
        prStack_bf0 = prVar25;
        runtime::runtime_duffzero_00474362(local_a38);
        local_c08 = local_a08;
        uVar7 = runtime::runtime_fastrand();
        uStack_c0c = uVar7;
        local_c48._0_8_ = pvVar10;
        unique0x1000188b = prVar25;
        local_c38 = pvVar10;
        prStack_c30 = prVar25;
        local_c28 = pvVar10;
        prStack_c20 = prVar25;
        runtime::runtime_duffzero_00474362(local_b08);
        local_c38 = local_ad8;
        uVar7 = runtime::runtime_fastrand();
        uStack_c3c = uVar7;
        runtime::runtime_duffzero_004742f8(local_208);
        app/internal/pkg/config::app_internal_pkg_config_GetCnf();
        runtime::runtime_duffcopy_00474580(local_208,auStackY_1128 + 0x80);
        runtime::runtime_duffcopy_00474580(local_408,local_208);
        if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string]map[string]int openaiModelConfig@[???] */
          local_d38 = local_370;
          ky.len = 0xc;
          ky.str = "total_tokens";
          piVar17 = runtime::runtime_mapaccess1_faststr
                              (&map_string_map_string_int___Map_type,local_370,ky);
          local_d28 = (runtime_hmap *)*piVar17;
          ky_00.len = 0xd;
          ky_00.str = "prompt_tokens";
          puVar16 = runtime::runtime_mapaccess1_faststr
                              (&map_string_map_string_int___Map_type,local_d38,ky_00);
          local_d30 = (runtime_hmap *)*puVar16;
        }
        else {
          local_d30 = (runtime_hmap *)local_c48;
          local_d28 = (runtime_hmap *)local_c18;
        }
        piVar17 = runtime::runtime_mapaccess1_faststr
                            (&map_string_int___Map_type,local_d30,local_ce0->Model);
        if (*piVar17 < 1) {
          local_dd8 = 0x400;
        }
        else {
          piVar17 = runtime::runtime_mapaccess1_faststr
                              (&map_string_int___Map_type,local_d30,local_ce0->Model);
          local_dd8 = *piVar17;
        }
        piVar17 = runtime::runtime_mapaccess1_faststr
                            (&map_string_int___Map_type,local_d28,local_ce0->Model);
        if (*piVar17 < 1) {
          local_850 = 0x800;
        }
        else {
          piVar17 = runtime::runtime_mapaccess1_faststr
                              (&map_string_int___Map_type,local_d28,local_ce0->Model);
          local_850 = *piVar17;
        }
        local_da0 = local_850 - local_dc0;
        local_858 = local_dd8;
      }
      if ((uint64 *)local_ce0->MaxTokens != (uint64 *)0x0) {
        local_da0 = *local_ce0->MaxTokens;
      }
      if ((uint64 *)local_ce0->N == (uint64 *)0x0) {
        local_dd0 = 1;
      }
      else {
        local_dd0 = *local_ce0->N;
      }
      local_dc8 = local_850;
      local_db8 = local_858;
      if (local_858 < local_dc0) {
        if ((local_ce0->Model).len < 6) {
          cVar6 = '\0';
        }
        else {
          cVar6 = runtime::runtime_memequal((local_ce0->Model).str,"360GPT",6);
        }
        if ((cVar6 != '\0') ||
           (substr_00.len = 6, substr_00.str = "360gpt",
           iVar18 = strings::strings_Index(local_ce0->Model,substr_00), -1 < iVar18)) {
          sVar28 = strconv::strconv_FormatInt(local_db8,10);
          a0.len = 0x31;
          a0.str = &DAT_011289fa;
          sVar29 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar28);
          mVar35.~r1 = 0x3e9;
          mVar35.~r0 = 400;
          mVar35.~r2 = sVar29;
          return mVar35;
        }
      }
      c_05.data = pvStack0000000000000018;
      c_05.tab = prStack0000000000000010;
      iVar8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_05);
      if (local_db8 < iVar8) {
        c_06.data = pvStack0000000000000018;
        c_06.tab = prStack0000000000000010;
        local_d48 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_06);
        c_07.data = pvStack0000000000000018;
        c_07.tab = prStack0000000000000010;
        uVar19 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_07);
        local_c98 = &string___String_type;
        psStack_c90 = &gostr_tokenizer_update_affect;
        local_c88 = pvVar10;
        prStack_c80 = prVar25;
        prStack_c80 = runtime::runtime_convT64(uVar19);
        local_c88 = &int___Int_type;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_d48);
      }
      if ((local_dc8 < (int)(local_dc0 + local_da0)) || ((int)local_da0 < 1)) {
        if ((local_ce0->Model).len < 6) {
          cVar6 = '\0';
        }
        else {
          cVar6 = runtime::runtime_memequal((local_ce0->Model).str,"360GPT",6);
        }
        if ((cVar6 != '\0') ||
           (substr_01.len = 6, substr_01.str = "360gpt",
           iVar18 = strings::strings_Index(local_ce0->Model,substr_01), -1 < iVar18)) {
          sVar28 = strconv::strconv_FormatInt(local_dc8,10);
          a0_00.len = 0x56;
          a0_00.str = &DAT_01137d7e;
          sVar29 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,sVar28);
          mVar36.~r1 = 0x3e9;
          mVar36.~r0 = 400;
          mVar36.~r2 = sVar29;
          return mVar36;
        }
      }
      c_08.data = pvStack0000000000000018;
      c_08.tab = prStack0000000000000010;
      iVar8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_08);
      if (local_dc8 < (int)(local_da0 + iVar8)) {
        c_09.data = pvStack0000000000000018;
        c_09.tab = prStack0000000000000010;
        local_d50 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_09);
        c_10.data = pvStack0000000000000018;
        c_10.tab = prStack0000000000000010;
        uVar19 = app/internal/pkg/intid::app_internal_pkg_intid_PromptOrgTokensInt(c_10);
        local_cb8 = &string___String_type;
        psStack_cb0 = &gostr_tokenizer_update_affect;
        local_ca8 = pvVar10;
        prStack_ca0 = prVar25;
        prStack_ca0 = runtime::runtime_convT64(uVar19);
        local_ca8 = &int___Int_type;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_d50);
      }
      local_c78._0_8_ = pvVar10;
      local_c78._8_8_ = prVar25;
      local_c68 = pvVar10;
      prStack_c60 = prVar25;
      local_c58 = pvVar10;
      prStack_c50 = prVar25;
      local_d58 = runtime::runtime_makemap(&map_string_bool___Map_type,9,(runtime_hmap *)local_c78);
      s.len = 10;
      s.str = "3429579045";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s);
      *puVar20 = 1;
      s_00.len = 10;
      s_00.str = "3429579046";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_00);
      *puVar20 = 1;
      s_01.len = 10;
      s_01.str = "3429579047";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_01);
      *puVar20 = 1;
      s_02.len = 10;
      s_02.str = "3429579048";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_02);
      *puVar20 = 1;
      s_03.len = 10;
      s_03.str = "3429579049";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_03);
      *puVar20 = 1;
      s_04.len = 10;
      s_04.str = "3429579050";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_04);
      *puVar20 = 1;
      s_05.len = 10;
      s_05.str = "3429579051";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_05);
      *puVar20 = 1;
      s_06.len = 10;
      s_06.str = "3429579052";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_06);
      *puVar20 = 1;
      s_07.len = 10;
      s_07.str = "3429579053";
      puVar20 = runtime::runtime_mapassign_faststr(&map_string_bool___Map_type,local_d58,s_07);
      *puVar20 = 1;
                    /* Unresolved local var: bool ok@[???] */
      if ((local_ce0->User != (string *)0x0) &&
         (mVar41 = runtime::runtime_mapaccess2_faststr
                             (&map_string_bool___Map_type,local_d58,*local_ce0->User),
         mVar41.~r1 != false)) {
        (**(code **)&prStack0000000000000010[0xb].hash)
                  (pvStack0000000000000018,"is_vip_qid",10,&bool___Bool_type,0x2212ac8);
      }
      pvVar10 = runtime::runtime_convT64(local_da0);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"default_max_tokens",0x12,&int___Int_type,pvVar10);
      pvVar10 = runtime::runtime_convT64(local_dd0);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"completions_param_n",0x13,&int___Int_type,pvVar10);
      pvVar10 = runtime::runtime_convT
                          (&app/internal/web/service/chat_service::
                            app_internal_web_service_chat_service_CompletionsParam___Struct_type.
                            Type,&local_6b8);
      v.data = pvVar10;
      v.tab = (interface____itab *)
              &app/internal/web/service/chat_service::
               app_internal_web_service_chat_service_CompletionsParam___Struct_type;
      mVar40 = encoding/json::encoding_json_Marshal(v);
      local_d90 = mVar40.~r0.cap;
      local_d98 = mVar40.~r0.len;
      local_d20 = mVar40.~r0.array;
      local_cf0 = (*(code *)prStack0000000000000010[10].inter)
                            (pvStack0000000000000018,local_d98,local_d90,mVar40.~r1.tab,
                             mVar40.~r1.data);
      local_d70 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
      (local_d70->buf).len = local_d98;
      (local_d70->buf).cap = local_d90;
      (local_d70->buf).array = local_d20;
      i_00.data = local_d70;
      i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      rVar26 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
      if (rVar26.tab == (runtime_itab *)0x0) {
        local_cd8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
        pbStack_cd0 = local_d70;
        pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_cd8);
        prVar21 = &io::io_nopCloser__implements__io_ReadCloser__itab;
      }
      else {
        local_cc8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
        pbStack_cc0 = local_d70;
        pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_cc8);
        prVar21 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
      }
      *(runtime_itab **)(local_cf0 + 0x40) = prVar21;
      *(unsafe_Pointer *)(local_cf0 + 0x48) = pvVar10;
      mVar37.~r2 = (string)ZEXT816(0);
      mVar37.~r0 = 200;
      mVar37.~r1 = 0;
      return mVar37;
    }
    local_d88 = local_bb8[1];
    local_ce8 = (char *)*local_bb8;
    local_d80 = iVar8;
    local_d08 = local_bb8;
    if ((paVar22->Model).len == local_d88) {
      cVar6 = runtime::runtime_memequal((paVar22->Model).str);
      paVar22 = local_ce0;
      local_bb0 = local_d78;
    }
    else {
      cVar6 = '\0';
    }
    if (cVar6 == '\0') {
      c_02.data = pvStack0000000000000018;
      c_02.tab = prStack0000000000000010;
      sVar29 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_02);
      if (sVar29.len == local_d88) {
        cVar6 = runtime::runtime_memequal(sVar29.str,local_ce8,sVar29.len);
      }
      else {
        cVar6 = '\0';
      }
      paVar22 = local_ce0;
      local_bb0 = local_d78;
    }
    else {
      cVar6 = '\x01';
    }
    if (cVar6 != '\0') {
      bVar24 = SBORROW8(local_d80,local_bb0);
      iVar1 = local_d80 - local_bb0;
      goto LAB_00e5fd53;
    }
    local_bb8 = local_d08 + 4;
    iVar8 = local_d80 + 1;
  } while( true );
}

