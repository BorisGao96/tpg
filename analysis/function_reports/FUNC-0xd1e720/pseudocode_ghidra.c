// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetKeyInfo  (FUNC-0xd1e720, entry 0xd1e720)


/* WARNING: Removing unreachable block (ram,0x00d1f52a) */
/* WARNING: Removing unreachable block (ram,0x00d1f366) */
/* WARNING: Removing unreachable block (ram,0x00d1eff9) */
/* WARNING: Removing unreachable block (ram,0x00d1ede0) */
/* WARNING: Removing unreachable block (ram,0x00d1ed32) */
/* WARNING: Removing unreachable block (ram,0x00d1ec93) */
/* WARNING: Removing unreachable block (ram,0x00d1ebef) */
/* WARNING: Removing unreachable block (ram,0x00d1ecf5) */
/* WARNING: Removing unreachable block (ram,0x00d1eda4) */
/* WARNING: Removing unreachable block (ram,0x00d1eed6) */
/* WARNING: Removing unreachable block (ram,0x00d1f042) */
/* WARNING: Removing unreachable block (ram,0x00d1f2ca) */
/* WARNING: Removing unreachable block (ram,0x00d1f5a0) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetKeyInfo(app/internal/web/repository/api_repo/adm_manage_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string apiKey,
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c60f0 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:143
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetKeyInfo(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetKeyInfo(core.Context, string)
   (adm_manage_api_entity.KeyInfoResponse, error, int)
   Golang method in type {@address 0104b440 *adm_manage_api_repo.repo} */

multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
 app/internal/web/repository/api_repo/adm_manage_api_repo::
 app_internal_web_repository_api_repo_adm_manage_api_repo___repo__GetKeyInfo
           (app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  undefined1 auVar1 [144];
  void *pvVar2;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse
  *paVar3;
  internal_abi_Type *piVar4;
  int extraout_RAX;
  time_Duration timeout;
  undefined8 *puVar5;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar6;
  int iVar7;
  uint8 *puVar8;
  error_itab *peVar9;
  unsafe_Pointer pvVar10;
  github_com_pkg_errors_fundamental *pgVar11;
  int iVar12;
  int iVar13;
  uint oldCap;
  int iVar14;
  int iVar15;
  uint uVar16;
  int iVar17;
  int iVar18;
  string *psVar19;
  string *psVar20;
  int dstLen;
  context_CancelFunc *pcVar21;
  string *psVar22;
  string sVar23;
  context_Context parent;
  string s;
  string s_00;
  string val;
  string val_00;
  string val_01;
  error eVar24;
  string sVar25;
  __byte _Var26;
  time_Time tVar27;
  multireturn_context_Context_context_CancelFunc___ mVar28;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var29;
  multireturn___uint8_error_ mVar30;
  string a1;
  interface___ iVar31;
  any v;
  any v_00;
  interface___ iVar32;
  string rawurl;
  string s_01;
  string s_02;
  string substr;
  multireturn_unsafe_Pointer_bool_ mVar33;
  interface___ iVar34;
  interface___ iVar35;
  interface___ iVar36;
  interface___ iVar37;
  interface___ iVar38;
  interface___ iVar39;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  mVar40;
  multireturn_interface____bool_ mVar41;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string method;
  undefined1 auVar42 [144];
  undefined1 auVar43 [144];
  undefined1 auVar44 [16];
  undefined1 auVar45 [16];
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse
  ~r0_return_result_alias;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  undefined1 auStackY_848 [128];
  string in_stack_fffffffffffff838;
  interface___ in_stack_fffffffffffff848;
  undefined1 local_748 [390];
  byte local_5c2;
  byte local_5c1;
  undefined8 local_5c0;
  int local_5b8;
  int local_5b0;
  int local_5a8;
  int local_5a0;
  int local_598;
  error_itab *local_590;
  error_itab *local_588;
  int local_580;
  int local_578;
  int local_570;
  int local_568;
  uint local_560;
  uint local_558;
  int local_550;
  uint8 *local_548;
  uint8 *local_540;
  net_http_Header local_538;
  net_http_Header local_530;
  void *local_528;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_520;
  uint8 *local_518;
  github_com_pkg_errors_stack *local_510;
  interface___ (*local_508) [2];
  interface___ (*local_500) [2];
  interface___ (*local_4f8) [2];
  unsafe_Pointer local_4f0;
  interface___ (*local_4e8) [3];
  uint8 *local_4e0;
  uint8 *local_4d8;
  github_com_beego_beego_v2_client_httplib_FilterChain **local_4d0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4c8;
  string (*local_4c0) [1];
  string (*local_4b8) [1];
  char *local_4b0;
  uint8 *local_4a8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4a0;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse
  *local_498;
  runtime_itab *local_490;
  github_com_pkg_errors_fundamental *pgStack_488;
  string local_480;
  string local_470;
  uint8 *local_460;
  int local_458;
  uint8 *local_450;
  int local_448;
  uint local_440;
  int local_438;
  time_Location *local_430;
  uint local_428;
  int local_420;
  time_Location *local_418;
  undefined1 local_410 [248];
  runtime_hmap *local_318;
  undefined1 local_210 [512];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       * &response@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       * keyInfoRsp@[???]
                       Unresolved local var: int64 cacheTimestamp@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: int64 expireSecond@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: interface_{} tmpCacheVal@[???]
                       Unresolved local var: interface_{} tmpCacheTimestamp@[???]
                       Unresolved local var: error err2@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  pcVar21 = (context_CancelFunc *)0x0;
  psVar22 = (string *)0x0;
  while (local_748 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_5c1 = 0;
  ~r0_return_result_alias.Message.array = psVar22;
  ~r0_return_result_alias.Errno = (int)pcVar21;
  local_10 = pcVar21;
  runtime::runtime_duffzero_00474382(&~r0_return_result_alias.Message);
  local_5c0 = 0;
  local_490 = (runtime_itab *)pcVar21;
  pgStack_488 = (github_com_pkg_errors_fundamental *)psVar22;
  sVar23 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_550 = sVar23.len;
  local_4a8 = sVar23.str;
  local_498 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                          .Type);
  paVar3 = app_internal_web_repository_api_repo_adm_manage_api_repo_ContextKeyInfo
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if ((paVar3 != (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse
                  *)0x0) && (paVar3->Errno == 0)) {
    ~r0_return_result_alias.Errno = paVar3->Errno;
    runtime::runtime_duffcopy_004746d0(&~r0_return_result_alias.Message,&paVar3->Message);
    auVar1._136_8_ = 0;
    auVar1._0_8_ = ~r0_return_result_alias.Errno;
    auVar1._8_8_ = ~r0_return_result_alias.Message.array;
    auVar1._16_8_ = ~r0_return_result_alias.Message.len;
    auVar1._24_8_ = ~r0_return_result_alias.Message.cap;
    auVar1._32_8_ = ~r0_return_result_alias.Data.OrgId.str;
    auVar1._40_8_ = ~r0_return_result_alias.Data.OrgId.len;
    auVar1._48_8_ = ~r0_return_result_alias.Data.RateLimit.array;
    auVar1._56_8_ = ~r0_return_result_alias.Data.RateLimit.len;
    auVar1._64_8_ = ~r0_return_result_alias.Data.RateLimit.cap;
    auVar1._72_8_ = ~r0_return_result_alias.Data.ModelMapping;
    auVar1._80_8_ = ~r0_return_result_alias.Data.SafeReplyMode.str;
    auVar1._88_8_ = ~r0_return_result_alias.Data.SafeReplyMode.len;
    auVar1[0x60] = ~r0_return_result_alias.Data.SafeReplyEnabled;
    auVar1[0x61] = ~r0_return_result_alias.Data.HistorySafety;
    auVar1[0x62] = ~r0_return_result_alias.Data.EnableAddLocationPostfix;
    auVar1._99_5_ = ~r0_return_result_alias.Data._67_5_;
    auVar1._104_8_ = ~r0_return_result_alias.Data.BasicAuthorizations.array;
    auVar1._112_8_ = ~r0_return_result_alias.Data.BasicAuthorizations.len;
    auVar1._120_8_ = ~r0_return_result_alias.Data.BasicAuthorizations.cap;
    auVar1._128_8_ = ~r0_return_result_alias.AuditMsg;
    auVar1 = auVar1 << 0x40;
    ~r0_return_result_alias.Errno = auVar1._8_8_;
    ~r0_return_result_alias.Message.array = (string *)auVar1._16_8_;
    ~r0_return_result_alias.Message.len = auVar1._24_8_;
    ~r0_return_result_alias.Message.cap = auVar1._32_8_;
    ~r0_return_result_alias.Data.OrgId.str = (char *)auVar1._40_8_;
    ~r0_return_result_alias.Data.OrgId.len = auVar1._48_8_;
    ~r0_return_result_alias.Data.RateLimit.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoRateLimit
          *)auVar1._56_8_;
    ~r0_return_result_alias.Data.RateLimit.len = auVar1._64_8_;
    ~r0_return_result_alias.Data.RateLimit.cap = auVar1._72_8_;
    ~r0_return_result_alias.Data.ModelMapping = (map_string_string)auVar1._80_8_;
    ~r0_return_result_alias.Data.SafeReplyMode.str = (char *)auVar1._88_8_;
    ~r0_return_result_alias.Data.SafeReplyMode.len = auVar1._96_8_;
    ~r0_return_result_alias.Data.SafeReplyEnabled = (bool)auVar1[0x68];
    ~r0_return_result_alias.Data.HistorySafety = (bool)auVar1[0x69];
    ~r0_return_result_alias.Data.EnableAddLocationPostfix = (bool)auVar1[0x6a];
    ~r0_return_result_alias.Data._67_5_ = auVar1._107_5_;
    ~r0_return_result_alias.Data.BasicAuthorizations.array = (string *)auVar1._112_8_;
    ~r0_return_result_alias.Data.BasicAuthorizations.len = auVar1._120_8_;
    ~r0_return_result_alias.Data.BasicAuthorizations.cap = auVar1._128_8_;
    ~r0_return_result_alias.AuditMsg = (string *)auVar1._136_8_;
    return (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
            )CONCAT14416(CONCAT1368(~r0_return_result_alias,auVar1._0_8_),CONCAT88((string *)0x0,0))
    ;
  }
  local_450 = local_4a8;
  local_448 = local_550;
  iVar34.data = &local_450;
  iVar34.tab = (interface____itab *)&string___String_type;
  mVar41 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_KeyInfoFallback,iVar34);
  piVar4 = mVar41.~r0.tab;
  if (mVar41.~r1 == false) {
    local_540 = (uint8 *)0x0;
    local_5a0 = 0;
    local_5a8 = 0;
  }
  else if (((piVar4 == (internal_abi_Type *)0x0) || (piVar4->Hash != 0x778cdb8)) ||
          (piVar4 != &string___String_type)) {
    local_5a0 = 0;
    local_5a8 = 0;
    local_540 = (uint8 *)0x0;
  }
  else {
    _Var26 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar41.~r0.data);
    local_5a0 = _Var26.cap;
    local_5a8 = _Var26.len;
    local_540 = _Var26.array;
  }
  local_460 = local_4a8;
  local_458 = local_550;
  iVar35.data = &local_460;
  iVar35.tab = (interface____itab *)&string___String_type;
  mVar41 = sync::sync___Map__Load
                     ((sync_Map *)&app_internal_pkg_config_KeyInfoFallbackTimestamp,iVar35);
  piVar4 = mVar41.~r0.tab;
  if (mVar41.~r1 == false) {
    local_580 = 0;
  }
  else if (((piVar4 == (internal_abi_Type *)0x0) || (piVar4->Hash != 0x99d6dd43)) ||
          (piVar4 != &int64___Int64_type)) {
    local_580 = 0;
  }
  else {
    local_580 = *mVar41.~r0.data;
  }
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_848 + 0x80);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX == 0) {
    sVar25.len = 0x1b;
    sVar25.str = "keyinfo_local_expire_second";
                    /* Unresolved local var: int expireSecondTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar33 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_318,sVar25);
    local_598 = 10;
    if (mVar33.~r1 != false) {
      local_598 = *(int *)mVar33.~r0;
    }
  }
  else {
    local_598 = 10;
  }
  tVar27 = time::time_Now();
  local_418 = tVar27.loc;
  local_420 = tVar27.ext;
  local_428 = tVar27.wall;
  iVar17 = local_420;
  if ((int)local_428 < 0) {
    iVar17 = ((local_428 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  if ((local_598 < (iVar17 - local_580) + -0xe7791f700) || (local_540 == (uint8 *)0x0)) {
    sVar23 = app_internal_web_repository_api_repo_adm_manage_api_repo_getDomain();
    a1.len = 0x1d;
    a1.str = "/llmsec/model/getModelKeyInfo";
    sVar25 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar23,a1);
    local_578 = sVar25.len;
    local_518 = (uint8 *)sVar25.str;
    sVar23.len = 0xc;
    sVar23.str = (uint8 *)"adm_key_info";
    timeout = app_internal_web_repository_api_repo_adm_manage_api_repo_getTimeout(sVar23);
    parent.data = &runtime_zerobase;
    parent.tab = (context_Context_itab *)
                 &context::context_backgroundCtx__implements__context_Context__itab;
    mVar28 = context::context_WithTimeout(parent,timeout);
    local_10 = mVar28.~r1;
    local_5c1 = 1;
    rawurl.len = local_578;
    rawurl.str = local_518;
    method.len = 3;
    method.str = (uint8 *)"GET";
    local_520 = github.com/beego/beego/v2/client/httplib::
                github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                          ((context_Context)mVar28.~r0,rawurl,method);
    local_530 = local_520->req->Header;
    s.len = 0xc;
    s.str = "Content-Type";
    sVar25 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_558 = sVar25.len;
    local_4b0 = sVar25.str;
    local_4b8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_4b8)[0].len = 0x10;
    (*local_4b8)[0].str = "application/json";
    s_01.len = local_558;
    s_01.str = local_4b0;
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,
                        (runtime_hmap *)local_530,s_01);
    puVar5[1] = 1;
    puVar5[2] = 1;
    *puVar5 = local_4b8;
    sVar23 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_5b0 = sVar23.len;
    local_548 = sVar23.str;
    local_538 = local_520->req->Header;
    s_00.len = 0xe;
    s_00.str = "x-aisg-api-key";
    sVar25 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
    local_558 = sVar25.len;
    local_4b0 = sVar25.str;
    local_4c0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_4c0)[0].len = local_5b0;
    (*local_4c0)[0].str = (char *)local_548;
    s_02.len = local_558;
    s_02.str = local_4b0;
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,
                        (runtime_hmap *)local_538,s_02);
    puVar5[1] = 1;
    puVar5[2] = 1;
    *puVar5 = local_4c0;
    pvVar2 = net_http_DefaultTransport.data;
    (local_520->setting).Transport.tab = net_http_DefaultTransport.tab;
    (local_520->setting).Transport.data = pvVar2;
    (local_520->setting).Retries = 1;
    local_4a0 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
    local_4c8 = runtime::runtime_newobject
                          (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                            Type);
    local_4c8->F = (uintptr)app/internal/pkg/httplib_filter::
                            app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
    paVar6 = runtime::runtime_newobject
                       (&app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
    (paVar6->Api).len = local_578;
    (paVar6->Api).str = (char *)local_518;
    (paVar6->Module).len = 0xc;
    (paVar6->Module).str = "adm_key_info";
    local_4c8->R = paVar6;
    local_4a0 = local_4c8;
    local_558 = (local_520->setting).FilterChains.len;
    local_560 = local_558 + 1;
    oldCap = (local_520->setting).FilterChains.cap;
    local_4d0 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
                (local_520->setting).FilterChains.array;
    if (oldCap < local_560) {
      _Var29 = runtime::runtime_growslice
                         (local_4d0,local_560,oldCap,1,
                          &github.com/beego/beego/v2/client/httplib::
                           github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
      oldCap = _Var29.cap;
      local_560 = _Var29.len;
      local_4d0 = _Var29.array;
    }
    iVar17 = local_558 - oldCap;
    dstLen = local_560 - local_558;
    uVar16 = local_558 << 3;
    local_558 = oldCap;
    runtime::runtime_typedslicecopy
              (&github.com/beego/beego/v2/client/httplib::
                github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
               (unsafe_Pointer)((int)local_4d0 + (uVar16 & iVar17 >> 0x3f)),dstLen,&local_4a0,1);
    (local_520->setting).FilterChains.len = local_560;
    (local_520->setting).FilterChains.cap = local_558;
    (local_520->setting).FilterChains.array =
         (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_4d0;
    mVar30 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_520);
    peVar9 = mVar30.~r1.tab;
    puVar8 = mVar30.~r0.array;
    iVar7 = mVar30.~r0.cap;
    iVar18 = mVar30.~r0.len;
    if (peVar9 != (error_itab *)0x0) {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} tmpVal@[???] */
      local_588 = peVar9;
      local_570 = mVar30.~r0.len;
      local_568 = mVar30.~r0.cap;
      local_528 = mVar30.~r1.data;
      local_4d8 = mVar30.~r0.array;
      sVar25 = (*peVar9->Error)(mVar30.~r1.data);
      substr.len = 0x10;
      substr.str = "context canceled";
      iVar7 = strings::strings_Index(sVar25,substr);
      if (iVar7 < 0) {
        sVar25 = (*local_588->Error)(local_528);
        local_558 = sVar25.len;
        local_4b0 = sVar25.str;
        sVar23 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                           ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        local_560 = sVar23.len;
        local_4e0 = sVar23.str;
        local_4e8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
        (*local_4e8)[0].tab = (interface____itab *)&string___String_type;
        (*local_4e8)[0].data = &gostr_get_adm_key_info_api_err_interfa;
        val.len = local_558;
        val.str = local_4b0;
        pvVar10 = runtime::runtime_convTstring(val);
        (*local_4e8)[1].tab = (interface____itab *)&string___String_type;
        (*local_4e8)[1].data = pvVar10;
        val_00.len = local_560;
        val_00.str = (char *)local_4e0;
        pvVar10 = runtime::runtime_convTstring(val_00);
        (*local_4e8)[2].tab = (interface____itab *)&string___String_type;
        (*local_4e8)[2].data = pvVar10;
        args.len = 3;
        args.array = (interface___ *)local_4e8;
        args.cap = 3;
        app/internal/pkg/log::app_internal_pkg_log_Error
                  ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
      }
      local_470 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      iVar36.data = &local_470;
      iVar36.tab = (interface____itab *)&string___String_type;
      mVar41 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_KeyInfoFallback,iVar36);
      piVar4 = mVar41.~r0.tab;
      puVar8 = local_4d8;
      iVar7 = local_568;
      iVar18 = local_570;
      if ((((mVar41.~r1 != false) && (piVar4 != (internal_abi_Type *)0x0)) &&
          (piVar4->Hash == 0x778cdb8)) && (piVar4 == &string___String_type)) {
        _Var26 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar41.~r0.data);
        puVar8 = _Var26.array;
        iVar7 = _Var26.cap;
        iVar18 = _Var26.len;
      }
    }
    local_5a8 = iVar18;
    local_5a0 = iVar7;
    local_540 = puVar8;
    tVar27 = time::time_Now();
    local_430 = tVar27.loc;
    local_438 = tVar27.ext;
    local_440 = tVar27.wall;
    local_5b8 = local_438;
    if ((int)local_440 < 0) {
      local_5b8 = ((local_440 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    }
    val_01.len = local_550;
    val_01.str = (char *)local_4a8;
    local_4f0 = runtime::runtime_convTstring(val_01);
    pvVar10 = runtime::runtime_convT64(local_5b8 - 0xe7791f700);
    iVar31.data = pvVar10;
    iVar31.tab = (interface____itab *)&int64___Int64_type;
    iVar37.data = local_4f0;
    iVar37.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Store
              ((sync_Map *)&app_internal_pkg_config_KeyInfoFallbackTimestamp,iVar37,iVar31);
    local_5c2 = 1;
  }
  else {
    local_5c2 = 0;
  }
  _Var26.len = local_5a8;
  _Var26.array = local_540;
  _Var26.cap = local_5a0;
  v.data = local_498;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
           _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Pointer_type
  ;
  eVar24 = encoding/json::encoding_json_Unmarshal(_Var26,v);
  peVar9 = eVar24.tab;
  local_590 = peVar9;
  if (peVar9 == (error_itab *)0x0) {
    if (local_498->Errno == 0) goto LAB_00d1f4ad;
    if (local_498->Errno != 0) {
      local_500 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_500)[0].tab = (interface____itab *)&string___String_type;
      (*local_500)[0].data = &gostr_adm_key_info_response_not_zero_i;
      pvVar10 = runtime::runtime_convT64(local_498->Errno);
      (*local_500)[1].tab = (interface____itab *)&int___Int_type;
      (*local_500)[1].data = pvVar10;
      args_01.len = 2;
      args_01.array = (interface___ *)local_500;
      args_01.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    }
  }
  else {
    local_4f8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_4f8)[0].tab = (interface____itab *)&string___String_type;
    (*local_4f8)[0].data = &gostr_unmarshal_adm_key_info_response_e;
    sVar25 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_540,local_5a8);
    pvVar10 = runtime::runtime_convTstring(sVar25);
    (*local_4f8)[1].tab = (interface____itab *)&string___String_type;
    (*local_4f8)[1].data = pvVar10;
    args_00.len = 2;
    args_00.array = (interface___ *)local_4f8;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  }
  local_480 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  iVar38.data = &local_480;
  iVar38.tab = (interface____itab *)&string___String_type;
  mVar41 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_KeyInfoFallback,iVar38);
  piVar4 = mVar41.~r0.tab;
  peVar9 = local_590;
  if (mVar41.~r1 == false) {
  }
  else if (((piVar4 == (internal_abi_Type *)0x0) || (piVar4->Hash != 0x778cdb8)) ||
          (piVar4 != &string___String_type)) {
  }
  else {
    _Var26 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar41.~r0.data);
    local_5a8 = _Var26.len;
    local_540 = _Var26.array;
    v_00.data = local_498;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Pointer_type
    ;
    eVar24 = encoding/json::encoding_json_Unmarshal(_Var26,v_00);
    peVar9 = eVar24.tab;
  }
LAB_00d1f4ad:
  if (peVar9 == (error_itab *)0x0) {
    (*(param_2.tab)->Set)(param_2.data,in_stack_fffffffffffff838,in_stack_fffffffffffff848);
    sVar23 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_4f0 = runtime::runtime_convTstring((string)sVar23);
    sVar25 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_540,local_5a8);
    pvVar10 = runtime::runtime_convTstring(sVar25);
    iVar32.data = pvVar10;
    iVar32.tab = (interface____itab *)&string___String_type;
    iVar39.data = local_4f0;
    iVar39.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Store((sync_Map *)&app_internal_pkg_config_KeyInfoFallback,iVar39,iVar32);
    ~r0_return_result_alias.Errno = local_498->Errno;
    runtime::runtime_duffcopy_004746d0(&~r0_return_result_alias.Message,&local_498->Message);
    local_5c0 = 0;
    local_490 = (runtime_itab *)pcVar21;
    pgStack_488 = (github_com_pkg_errors_fundamental *)psVar22;
    if ((local_5c2 & 1) != 0) {
      local_5c1 = local_5c2 & 0xfe;
      (*local_10->F)((context_CancelFunc *)local_10->F);
    }
    psVar20 = &pgStack_488->msg;
    iVar15 = local_5c0;
    auVar45 = CONCAT88(psVar20,iVar15);
    iVar13 = (int)local_490;
    auVar43 = CONCAT1368(~r0_return_result_alias,iVar13);
    mVar40 = (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
              )CONCAT14416(auVar43,auVar45);
    return mVar40;
  }
  local_508 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_508)[0].tab = (interface____itab *)&string___String_type;
  (*local_508)[0].data = &gostr_unmarshal_adm_key_info_response_e;
  sVar25 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_540,local_5a8);
  pvVar10 = runtime::runtime_convTstring(sVar25);
  (*local_508)[1].tab = (interface____itab *)&string___String_type;
  (*local_508)[1].data = pvVar10;
  args_02.len = 2;
  args_02.array = (interface___ *)local_508;
  args_02.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
  local_510 = github.com/pkg/errors::github_com_pkg_errors_callers();
  pgVar11 = runtime::runtime_newobject
                      (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type)
  ;
  (pgVar11->msg).len = 0x23;
  (pgVar11->msg).str = &DAT_0111882a;
  pgVar11->stack = (github_com_pkg_errors_stack *)local_510;
  ~r0_return_result_alias.Errno = local_498->Errno;
  runtime::runtime_duffcopy_004746d0(&~r0_return_result_alias.Message,&local_498->Message);
  local_490 = &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
  local_5c0 = 0x27c5;
  pgStack_488 = pgVar11;
  if ((local_5c2 & 1) != 0) {
    local_5c1 = local_5c2 & 0xfe;
    (*local_10->F)((context_CancelFunc *)local_10->F);
  }
  psVar19 = &pgStack_488->msg;
  iVar14 = local_5c0;
  auVar44 = CONCAT88(psVar19,iVar14);
  iVar12 = (int)local_490;
  auVar42 = CONCAT1368(~r0_return_result_alias,iVar12);
  mVar40 = (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
            )CONCAT14416(auVar42,auVar44);
  return mVar40;
}

