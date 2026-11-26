// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimit  (FUNC-0xe45320, entry 0xe45320)


/* WARNING: Removing unreachable block (ram,0x00e456c4) */
/* WARNING: Removing unreachable block (ram,0x00e457f0) */
/* WARNING: Removing unreachable block (ram,0x00e45511) */
/* WARNING: Removing unreachable block (ram,0x00e45440) */
/* WARNING: Removing unreachable block (ram,0x00e455e7) */
/* WARNING: Removing unreachable block (ram,0x00e458b5) */
/* WARNING: Removing unreachable block (ram,0x00e45709) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkApikeyLimit(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f0e40 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:89
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkApikeyLimit(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) checkApikeyLimit(???)
   ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__checkApikeyLimit
          (app_internal_router_middleware_middleware *self)

{
  string *psVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  string sVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  string sVar4;
  app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetFreqInfoParam
  aVar5;
  char cVar6;
  int iVar7;
  unsafe_Pointer pvVar8;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar9;
  int extraout_RAX;
  char *pcVar10;
  string *psVar11;
  int iVar12;
  void *in_RCX;
  runtime_itab *prVar13;
  uint64 key;
  runtime_itab *in_RBX;
  app_internal_web_service_chat_service_CompletionsParam *paVar14;
  int iVar15;
  char *pcVar16;
  bool bVar17;
  internal_abi_Type *piVar18;
  undefined8 uVar19;
  io_Reader r;
  any v;
  string sVar20;
  runtime_iface rVar21;
  undefined1 auVar22 [16];
  string val;
  any v_00;
  app_internal_router_middleware_appInfoGetter r_00;
  string val_00;
  string val_01;
  string sVar23;
  string sVar24;
  string val_02;
  string val_03;
  string format;
  __byte data;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var25;
  multireturn_string_error_ mVar26;
  multireturn_int_int_string_ mVar27;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn___byte_error_ mVar31;
  multireturn_string_string_string__conflict mVar32;
  multireturn_app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetFreqInfoResponse_error_int_
  mVar33;
  any v_01;
  string a1;
  runtime_iface i;
  string sVar34;
  string sVar35;
  __interface___ args;
  __any a;
  string ky;
  string substr;
  string a3;
  string a2;
  __string a_00;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_a58 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffff628;
  unsafe_Pointer in_stack_fffffffffffff630;
  char *in_stack_fffffffffffff638;
  int in_stack_fffffffffffff640;
  string in_stack_fffffffffffff668;
  undefined1 local_958 [391];
  char local_7d1;
  int local_7d0;
  int local_7c8;
  int local_7c0;
  int local_7b8;
  int local_7b0;
  int local_7a8;
  int local_7a0;
  int local_798;
  int local_790;
  int local_788;
  int local_780;
  int local_778;
  int local_770;
  uint64 local_768;
  int local_760;
  int local_758;
  int local_750;
  int local_748;
  int local_740;
  int local_738;
  int local_730;
  int local_728;
  uint8 local_720 [32];
  char *local_700;
  char *local_6f8;
  char *local_6f0;
  bytes_Buffer *local_6e8;
  bytes_Buffer *local_6e0;
  char *local_6d8;
  char *local_6d0;
  char *local_6c8;
  go_uber_org_zap_SugaredLogger *local_6c0;
  char *local_6b8;
  char *local_6b0;
  uint8 *local_6a8;
  uint8 *local_6a0;
  uint8 *local_698;
  undefined8 *local_690;
  interface___ (*local_688) [2];
  char *local_680;
  int local_678;
  uint8 *local_670;
  app_internal_web_service_chat_service_CompletionsParam *local_668;
  app_internal_web_service_chat_service_CompletionsParam *local_660;
  runtime_itab *local_658;
  bytes_Buffer *pbStack_650;
  runtime_itab *local_648;
  bytes_Buffer *pbStack_640;
  internal_abi_Type *local_638;
  unsafe_Pointer pvStack_630;
  internal_abi_Type *local_628;
  unsafe_Pointer pvStack_620;
  int local_618;
  string *psStack_610;
  int local_608;
  int iStack_600;
  app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_FrequencyData
  *local_5f8;
  string *psStack_5f0;
  int local_5e8;
  string *psStack_5e0;
  int local_5d8;
  int iStack_5d0;
  app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_FrequencyData
  *local_5c8;
  string *psStack_5c0;
  char *local_5b8;
  int iStack_5b0;
  char *local_5a8;
  int iStack_5a0;
  char *local_598;
  int iStack_590;
  string local_588;
  uint8 *local_578;
  int local_570;
  char *local_568;
  int local_560;
  char *local_558;
  undefined8 local_550;
  char *local_548;
  int local_540;
  char *local_538;
  undefined8 local_530;
  string local_528;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_518;
  undefined1 local_510 [40];
  undefined8 *local_4e8;
  int local_4e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_490;
  undefined8 auStack_488 [16];
  undefined1 local_408 [176];
  runtime_hmap *local_358;
  undefined1 local_208 [512];
  
  piVar18 = (internal_abi_Type *)0x0;
  uVar19 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &tmpParam@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: int tokens@[???]
                       Unresolved local var: int64 requestsPerMin@[???]
                       Unresolved local var: int64 tokensPerMin@[???]
                       Unresolved local var: int defaultMaxTokens@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool isSkipFreqLimitNew@[???]
                       Unresolved local var: int n@[???]
                       Unresolved local var: int64 maxToken@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: []uint8 tmpParamJson@[???]
                       Unresolved local var: string licenseStatus@[???]
                       Unresolved local var: string app@[???]
                       Unresolved local var: string externalApp@[???]
                       Unresolved local var: string appName@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: string userParamKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string userKey@[???]
                       Unresolved local var: string rpmResponseStr@[???]
                       Unresolved local var: string tpmResponseStr@[???]
                       Unresolved local var: string freqLimitRule@[???]
                       Unresolved local var: string freqLimitRuleId@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity.GetFreqInfoResponse
                       freqLimitInfo@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_958 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar7 + 0x40) == 0) {
    local_6a0 = (uint8 *)0x0;
    local_758 = 0;
    local_750 = 0;
  }
  else {
    iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_670 = *(uint8 **)(iVar7 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar7 + 0x40));
    r.data = local_670;
    mVar31 = io::io_ReadAll(r);
    local_750 = mVar31.~r0.cap;
    local_758 = mVar31.~r0.len;
    local_6a0 = mVar31.~r0.array;
  }
  local_668 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
  data.len = local_758;
  data.array = local_6a0;
  data.cap = local_750;
  v_01.data = local_668;
  v_01.tab = (interface____itab *)
             &app/internal/web/service/chat_service::
              _app_internal_web_service_chat_service_CompletionsParam___Pointer_type;
  encoding/json::encoding_json_Unmarshal(data,v_01);
  _Var25.array = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                  *)(local_668->Messages).array;
  _Var25.len = (local_668->Messages).len;
  _Var25.cap = (local_668->Messages).cap;
  _Var25 = app_internal_router_middleware_trimMessagesImgBase64(_Var25);
  (local_668->Messages).len = _Var25.len;
  (local_668->Messages).cap = _Var25.cap;
  (local_668->Messages).array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       _Var25.array;
  pvVar8 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                      local_668);
  v.data = pvVar8;
  v.tab = (interface____itab *)
          &app/internal/web/service/chat_service::
           app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar31 = encoding/json::encoding_json_Marshal(v);
  sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar31.~r0.array,mVar31.~r0.len)
  ;
  pvVar8 = runtime::runtime_convTstring(sVar20);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"http_req",8,&string___String_type,pvVar8);
  local_678 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_6e0 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_6e0->buf).len = local_758;
  (local_6e0->buf).cap = local_750;
  (local_6e0->buf).array = local_6a0;
  rVar21.data = local_6e0;
  rVar21.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar21 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar21);
  if (rVar21.tab == (runtime_itab *)0x0) {
    local_658 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_650 = local_6e0;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_658);
    prVar13 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_648 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_640 = local_6e0;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_648);
    prVar13 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_678 + 0x40) = prVar13;
  *(unsafe_Pointer *)(local_678 + 0x48) = pvVar8;
  local_660 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
                    /* Unresolved local var: error err@[???] */
  auVar22 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsParam___Pointer_type,
                       local_660);
  if (auVar22._0_8_ != 0) {
    auVar22 = (**(code **)(auVar22._0_8_ + 0x18))(auVar22._8_8_);
    local_728 = auVar22._8_8_;
    local_670 = auVar22._0_8_;
    auVar22 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_730 = auVar22._8_8_;
    local_680 = auVar22._0_8_;
    local_688 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar20.len = local_728;
    sVar20.str = (char *)local_670;
    pvVar8 = runtime::runtime_convTstring(sVar20);
    (*local_688)[0].tab = (interface____itab *)&string___String_type;
    (*local_688)[0].data = pvVar8;
    val.len = local_730;
    val.str = local_680;
    pvVar8 = runtime::runtime_convTstring(val);
    (*local_688)[1].tab = (interface____itab *)&string___String_type;
    (*local_688)[1].data = pvVar8;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_688;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar30.~r1 = 0x3e9;
    mVar30.~r0 = 400;
    mVar30.~r2.len = 0x24;
    mVar30.~r2.str = (uint8 *)s__011199dc;
    return mVar30;
  }
  pvVar8 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                      local_660);
  v_00.data = pvVar8;
  v_00.tab = (interface____itab *)
             &app/internal/web/service/chat_service::
              app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar31 = encoding/json::encoding_json_Marshal(v_00);
  local_750 = mVar31.~r0.cap;
  local_758 = mVar31.~r0.len;
  local_6a0 = mVar31.~r0.array;
  local_678 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_758,local_750,mVar31.~r1.tab);
  local_6e8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_6e8->buf).len = local_758;
  (local_6e8->buf).cap = local_750;
  (local_6e8->buf).array = local_6a0;
  i.data = local_6e8;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar21 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar21.tab == (runtime_itab *)0x0) {
    local_658 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_650 = local_6e8;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_658);
    prVar13 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_648 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_640 = local_6e8;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_648);
    prVar13 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_678 + 0x40) = prVar13;
  *(unsafe_Pointer *)(local_678 + 0x48) = pvVar8;
  sVar2.len = (int)in_stack_fffffffffffff630;
  sVar2.str = (char *)in_stack_fffffffffffff628;
  mVar26 = (*((self->cache).tab)->Get)((self->cache).data,sVar2);
  if ((mVar26.~r0.len != 1) || (*mVar26.~r0.str != '1')) {
    mVar27.~r1 = 0x3ea;
    mVar27.~r0 = 0x193;
    mVar27.~r2.len = 0xd;
    mVar27.~r2.str = (uint8 *)s_license_010faec9;
    return mVar27;
  }
  pvVar8 = runtime::runtime_convTstring(local_660->Model);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"model",5,&string___String_type,pvVar8);
  pvVar8 = runtime::runtime_convTstring(local_660->App);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"app",3,&string___String_type,pvVar8);
  local_670 = (self->cache).data;
  r_00.tab = runtime::runtime_convI2I
                       (&app_internal_router_middleware_appInfoGetter___Interface_type,
                        (runtime_itab *)(self->cache).tab);
  sVar23.str = (uint8 *)(local_660->App).str;
  sVar23.len = (local_660->App).len;
  r_00.data = local_670;
  mVar32 = app_internal_router_middleware_resolveAppMetadata(r_00,sVar23);
  local_748 = mVar32.appName.len;
  local_6a8 = mVar32.externalApp.str;
  local_698 = mVar32.appName.str;
  local_770 = mVar32.externalApp.len;
  pvVar8 = runtime::runtime_convTstring((string)mVar32.app);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"app",3,&string___String_type,pvVar8);
  if (local_770 != 0) {
    val_00.len = local_770;
    val_00.str = (char *)local_6a8;
    pvVar8 = runtime::runtime_convTstring(val_00);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"external_app",0xc,&string___String_type,pvVar8);
  }
  if (local_748 != 0) {
    val_01.len = local_748;
    val_01.str = (char *)local_698;
    pvVar8 = runtime::runtime_convTstring(val_01);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"app_name",8,&string___String_type,pvVar8);
  }
  pvVar8 = runtime::runtime_convTstring(local_660->Location);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"location",8,&string___String_type,pvVar8);
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  psVar1 = local_660->User;
  if (psVar1 == (string *)0x0) {
    local_7b8 = 0;
    local_6d8 = (char *)0x0;
  }
  else {
    local_6d8 = psVar1->str;
    local_7b8 = psVar1->len;
  }
  local_490 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)piVar18;
  auStack_488[0] = uVar19;
  runtime::runtime_duffzero_00474382(auStack_488);
  vVar3.data = in_stack_fffffffffffff630;
  vVar3.tab = in_stack_fffffffffffff628;
  sVar4.len = in_stack_fffffffffffff640;
  sVar4.str = in_stack_fffffffffffff638;
  pmVar9 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar3,sVar4);
  local_490 = in_stack_fffffffffffff628;
  runtime::runtime_duffcopy_004746d0(auStack_488,auStackY_a58 + 0x88);
  local_518 = local_490;
  runtime::runtime_duffcopy_004746d0(local_510,auStack_488);
  if (pmVar9 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    local_768 = key;
    psVar11 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         key);
    mVar28.~r1 = local_768;
    mVar28.~r0 = 500;
    mVar28.~r2 = *psVar11;
    return mVar28;
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_a58 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
    ky.len = 0xe;
    ky.str = "freq_limit_new";
    pcVar10 = runtime::runtime_mapaccess1_faststr(&map_string_bool___Map_type,local_358,ky);
    local_7d1 = *pcVar10;
  }
  else {
    local_7d1 = '\0';
  }
  local_728 = local_4e0;
  local_7a0 = 120000;
  local_788 = 100;
  paVar14 = local_660;
  for (iVar7 = 0; iVar7 < local_4e0; iVar7 = iVar7 + 1) {
    if ((paVar14->Model).len == local_4e8[1]) {
      local_740 = local_4e8[2];
      local_738 = local_4e8[3];
      local_730 = iVar7;
      local_690 = local_4e8;
      cVar6 = runtime::runtime_memequal(*local_4e8,(paVar14->Model).str,local_4e8[1]);
      iVar7 = local_730;
      local_4e8 = local_690;
      local_4e0 = local_728;
      paVar14 = local_660;
      if (cVar6 == '\0') {
      }
      else {
        local_7a0 = local_738;
        local_788 = local_740;
      }
    }
    local_4e8 = local_4e8 + 4;
  }
  c_01.data = pvStack0000000000000018;
  c_01.tab = prStack0000000000000010;
  iVar7 = app/internal/pkg/intid::app_internal_pkg_intid_RealOrgIdInt(c_01);
  sVar20 = strconv::strconv_FormatInt(iVar7,10);
  local_7c0 = sVar20.len;
  local_6f0 = sVar20.str;
  iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  sVar34.len = 0xf;
  sVar34.str = "X-Forwarded-For";
  sVar20 = net/textproto::net_textproto_MIMEHeader_Get
                     (*(net_textproto_MIMEHeader *)(iVar7 + 0x38),sVar34);
  local_7c8 = sVar20.len;
  local_6f8 = sVar20.str;
  c_02.data = pvStack0000000000000018;
  c_02.tab = prStack0000000000000010;
  local_588 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_02);
  local_5b8 = (local_660->Model).str;
  iStack_5b0 = (local_660->Model).len;
  local_5a8 = local_6f8;
  iStack_5a0 = local_7c8;
  local_598 = local_6d8;
  iStack_590 = local_7b8;
  aVar5.Model.len = local_7c8;
  aVar5.Model.str = local_6f8;
  aVar5.SrcIp.str = local_6d8;
  aVar5.SrcIp.len = local_7b8;
  aVar5.User.str = (char *)local_588.str;
  aVar5.User.len = local_588.len;
  aVar5.ApiKey = in_stack_fffffffffffff668;
  mVar33 = (*((self->freqLimitInfoApi).tab)->GetFreqInfo)
                     ((self->freqLimitInfoApi).data,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)local_660->Model,aVar5);
  psStack_5f0 = mVar33.~r0.AuditMsg;
  local_5f8 = mVar33.~r0.Data;
  iStack_600 = mVar33.~r0.Messages.cap;
  local_608 = mVar33.~r0.Messages.len;
  psStack_610 = mVar33.~r0.Messages.array;
  local_618 = mVar33.~r0.StatusCode;
  local_5e8 = local_618;
  psStack_5e0 = psStack_610;
  local_5d8 = local_608;
  iStack_5d0 = iStack_600;
  local_5c8 = local_5f8;
  psStack_5c0 = psStack_5f0;
  if (mVar33.~r1.tab == (error_itab *)0x0) {
    if (local_5f8 ==
        (app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_FrequencyData
         *)0x0) {
      iVar15 = 0;
      pcVar16 = (char *)0x0;
      local_778 = 0;
      local_6b0 = (char *)0x0;
      sVar24.len = local_7c0;
      sVar24.str = local_6f0;
      local_790 = 0x1e;
      local_7a8 = 0x20;
      local_6c8 = &DAT_01113965;
      local_6b8 = &DAT_01110dc1;
    }
    else {
      c_03.data = pvStack0000000000000018;
      c_03.tab = prStack0000000000000010;
      sVar23 = app/internal/pkg/intid::app_internal_pkg_intid_OrgId(c_03);
      local_728 = sVar23.len;
      local_670 = sVar23.str;
      iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
      sVar35.len = 0xf;
      sVar35.str = "X-Forwarded-For";
      sVar20 = net/textproto::net_textproto_MIMEHeader_Get
                         (*(net_textproto_MIMEHeader *)(iVar7 + 0x38),sVar35);
      local_7d0 = sVar20.len;
      local_700 = sVar20.str;
      c_04.data = pvStack0000000000000018;
      c_04.tab = prStack0000000000000010;
      sVar23 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_04);
      runtime::runtime_duffzero_0047438b(&local_598);
      local_570 = local_728;
      local_578 = local_670;
      local_560 = local_7d0;
      local_568 = local_700;
      local_550 = 1;
      local_558 = "|";
      local_540 = local_7b8;
      local_548 = local_6d8;
      local_530 = 1;
      local_538 = "|";
      a_00.len = 6;
      a_00.array = (string *)&local_578;
      a_00.cap = 6;
      local_528 = sVar23;
      sVar24 = runtime::runtime_concatstrings(&local_720,a_00);
      iVar7 = (local_5f8->ResponseStr).len;
      pcVar10 = (local_5f8->ResponseStr).str;
      local_788 = local_5f8->RPM;
      local_7a0 = local_5f8->TPM;
      iVar15 = (local_5f8->FrequencyName).len;
      pcVar16 = (local_5f8->FrequencyName).str;
      local_778 = (local_5f8->ID).len;
      local_6b0 = (local_5f8->ID).str;
      bVar17 = iVar7 != 0;
      local_7a8 = 0x20;
      if (bVar17) {
        local_7a8 = iVar7;
      }
      local_790 = 0x1e;
      if (bVar17) {
        local_790 = iVar7;
      }
      local_6c8 = &DAT_01113965;
      if (bVar17) {
        local_6c8 = pcVar10;
      }
      local_6b8 = &DAT_01110dc1;
      if (bVar17) {
        local_6b8 = pcVar10;
      }
    }
  }
  else {
    iVar15 = 0;
    pcVar16 = (char *)0x0;
    local_778 = 0;
    local_6b0 = (char *)0x0;
    sVar24.len = local_7c0;
    sVar24.str = local_6f0;
    local_790 = 0x1e;
    local_7a8 = 0x20;
    local_6c8 = &DAT_01113965;
    local_6b8 = &DAT_01110dc1;
  }
  local_7b0 = sVar24.len;
  local_6d0 = sVar24.str;
  val_02.len = iVar15;
  val_02.str = pcVar16;
  pvVar8 = runtime::runtime_convTstring(val_02);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"freq_limit_rule",0xf,&string___String_type,pvVar8);
  val_03.len = local_778;
  val_03.str = local_6b0;
  pvVar8 = runtime::runtime_convTstring(val_03);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"freq_limit_rule_id",0x12,&string___String_type,pvVar8);
  local_798 = app_internal_router_middleware___middleware__getPromptTokens(self);
  if (((local_660->Model).len < 6) ||
     (cVar6 = runtime::runtime_memequal((local_660->Model).str,"360GPT",6), cVar6 == '\0')) {
    substr.len = 6;
    substr.str = "360gpt";
    iVar12 = strings::strings_Index(local_660->Model,substr);
    bVar17 = -1 < iVar12;
  }
  else {
    bVar17 = true;
  }
  if (bVar17) {
    local_760 = 0x400;
  }
  else if ((local_660->Model).len < 3) {
    local_760 = 0;
  }
  else {
    cVar6 = runtime::runtime_memequal((local_660->Model).str,"gpt",3);
    if (cVar6 == '\0') {
      local_760 = 0;
    }
    else {
      local_760 = 4000;
    }
  }
  if (local_660->MaxTokens != (int *)0x0) {
    local_760 = *local_660->MaxTokens;
  }
  if (local_660->N == (int *)0x0) {
    local_780 = 1;
  }
  else {
    local_780 = *local_660->N;
  }
  c_05.data = pvStack0000000000000018;
  c_05.tab = prStack0000000000000010;
  local_6c0 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_05);
  local_728 = local_780 * local_760;
  a1.len = 1;
  a1.str = "_";
  a3.len = 5;
  a3.str = "_flag";
  a2.len = local_7b0;
  a2.str = local_6d0;
  local_628 = piVar18;
  pvStack_620 = (unsafe_Pointer)uVar19;
  sVar20 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,local_660->Model,a1,a2,a3);
  pvStack_620 = runtime::runtime_convTstring(sVar20);
  local_628 = &string___String_type;
  format.len = 0x1d;
  format.str = "freq limit check start key:%s";
  a.len = 1;
  a.array = (any *)&local_628;
  a.cap = 1;
  sVar20 = fmt::fmt_Sprintf(format,a);
  local_638 = piVar18;
  pvStack_630 = (unsafe_Pointer)uVar19;
  pvStack_630 = runtime::runtime_convTstring(sVar20);
  local_638 = &string___String_type;
  local_728 = local_798 + local_728;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_6c0);
  if (local_7d1 == '\0') {
    mVar30 = app_internal_router_middleware___middleware__freqLimitFunc(self);
    return mVar30;
  }
  mVar29.~r2 = (string)ZEXT816(0);
  mVar29.~r0 = 200;
  mVar29.~r1 = 0;
  return mVar29;
}

