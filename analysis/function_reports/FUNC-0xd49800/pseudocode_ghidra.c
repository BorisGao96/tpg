// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitive  (FUNC-0xd49800, entry 0xd49800)


/* WARNING: Removing unreachable block (ram,0x00d4a576) */
/* WARNING: Removing unreachable block (ram,0x00d4a791) */
/* WARNING: Removing unreachable block (ram,0x00d4a4c3) */
/* WARNING: Removing unreachable block (ram,0x00d4a34b) */
/* WARNING: Removing unreachable block (ram,0x00d4a2ac) */
/* WARNING: Removing unreachable block (ram,0x00d4a1a4) */
/* WARNING: Removing unreachable block (ram,0x00d49f02) */
/* WARNING: Removing unreachable block (ram,0x00d49d79) */
/* WARNING: Removing unreachable block (ram,0x00d49eba) */
/* WARNING: Removing unreachable block (ram,0x00d4a0ed) */
/* WARNING: Removing unreachable block (ram,0x00d4a208) */
/* WARNING: Removing unreachable block (ram,0x00d4a30e) */
/* WARNING: Removing unreachable block (ram,0x00d4a3cd) */
/* WARNING: Removing unreachable block (ram,0x00d4a74c) */
/* WARNING: Removing unreachable block (ram,0x00d4a7e2) */
/* WARNING: Removing unreachable block (ram,0x00d4a5bb) */
/* WARNING: Removing unreachable block (ram,0x00d49ba5) */
/* WARNING: Removing unreachable block (ram,0x00d49d34) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitive(app/internal/web/repository/api_repo/sensitive_word_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string word, []string abilityList,
   string src_j, app/internal/web/repository/api_repo/sensitive_word_repo.UniResult ~r0, error ~r1,
   error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021ca118 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:352
   Golang stacktrace signature: [partial] func
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitive(8, struct? {???,
   ???}, struct? {???, ???}, struct? {???, ???, ???}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) UniSensitive(core.Context, string, []string,
   string) (sensitive_word_repo.UniResult, error, int)
   Golang method in type {@address 01058d00 *sensitive_word_repo.repo} */

multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo___repo__UniSensitive
          (app_internal_web_repository_api_repo_sensitive_word_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          __string param_4,string param_5)

{
  void *pvVar1;
  char cVar2;
  bool bVar3;
  int extraout_RAX;
  unsafe_Pointer pvVar4;
  int iVar5;
  undefined8 *puVar6;
  string *oldPtr;
  time_Duration timeout;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar7;
  context_CancelFunc *_context;
  int iVar8;
  context_CancelFunc *_context_00;
  int iVar9;
  context_CancelFunc *_context_01;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  char *pcVar15;
  uint uVar16;
  int iVar17;
  char *pcVar18;
  char *pcVar19;
  char *pcVar20;
  int dstLen;
  uint uVar21;
  internal_abi_Type *piVar22;
  char *pcVar23;
  string sVar24;
  string sVar25;
  string externalId;
  string app;
  undefined1 auVar26 [16];
  string val;
  string sVar27;
  string format;
  string scene;
  context_Context parent;
  string s;
  string s_00;
  string s_01;
  string val_00;
  error eVar28;
  string val_01;
  multireturn_net_url_Values_error__conflict mVar29;
  __string _Var30;
  multireturn_context_Context_context_CancelFunc___ mVar31;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var32;
  multireturn___uint8_error_ mVar33;
  string a1;
  string a1_00;
  string a1_01;
  string a1_02;
  any v;
  string location;
  string s_02;
  string scene_00;
  string rawurl;
  string s_03;
  string s_04;
  string s_05;
  string a0;
  string a0_00;
  string a0_01;
  __interface___ args;
  __any a;
  __interface___ args_00;
  __interface___ args_01;
  string method;
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_ mVar34;
  __interface___ _Var35;
  undefined1 auVar36 [224];
  undefined1 auVar37 [224];
  undefined1 auVar38 [224];
  undefined1 auVar39 [224];
  undefined1 auVar40 [16];
  undefined1 auVar41 [16];
  undefined1 auVar42 [16];
  undefined1 auVar43 [16];
  app_internal_web_repository_api_repo_sensitive_word_repo_UniResult ~r0_return_result_alias;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  __string param_4_spill;
  undefined1 auStackY_838 [128];
  undefined1 local_738 [390];
  char local_5b2;
  undefined1 local_5b1;
  undefined8 local_5b0;
  int local_5a8;
  int local_5a0;
  int local_598;
  int local_590;
  int local_588;
  int local_580;
  int local_578;
  error_itab *local_570;
  int local_568;
  int local_560;
  uint local_558;
  uint local_550;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_548;
  uint8 *local_540;
  char *local_538;
  uint8 *local_530;
  char *local_528;
  char *local_520;
  uint8 *local_518;
  net_url_Values local_510;
  uint8 *local_508;
  net_http_Header local_500;
  net_http_Header local_4f8;
  net_http_Header local_4f0;
  void *local_4e8;
  uint8 *local_4e0;
  uint8 *local_4d8;
  go_uber_org_zap_SugaredLogger *local_4d0;
  interface___ (*local_4c8) [4];
  interface___ (*local_4c0) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_4b8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4b0;
  string (*local_4a8) [1];
  string (*local_4a0) [1];
  string (*local_498) [1];
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_490;
  undefined8 *local_488;
  interface___ (*local_480) [3];
  uint8 *local_478;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_470;
  app_internal_web_repository_api_repo_sensitive_word_repo_UniResult *local_468;
  internal_abi_Type *local_460;
  char *pcStack_458;
  internal_abi_Type *local_450;
  char *pcStack_448;
  internal_abi_Type *local_440;
  string *psStack_438;
  internal_abi_Type *local_430;
  char *pcStack_428;
  internal_abi_Type *local_420;
  char *pcStack_418;
  undefined1 local_410 [416];
  char *local_270;
  int local_268;
  uint8 *local_258;
  int local_250;
  uint8 *local_248;
  int local_240;
  undefined1 local_210 [512];
  internal_abi_Type *local_10;
  
  piVar22 = (internal_abi_Type *)0x0;
  pcVar23 = (char *)0x0;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/sensitive_word_repo.UniResult *
                       &result@[???]
                       Unresolved local var: net/url.Values qs@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string uniSensApiVar@[???]
                       Unresolved local var: string app@[???]
                       Unresolved local var: string location@[???]
                       Unresolved local var: string saasApikey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string addr@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfg@[???] */
  while (local_738 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_5b1 = 0;
  ~r0_return_result_alias.ErrMsg.str = pcVar23;
  ~r0_return_result_alias.Code = (int)piVar22;
  local_10 = piVar22;
  runtime::runtime_duffzero_00474362(&local_10);
  local_5b0 = 0;
  local_460 = piVar22;
  pcStack_458 = pcVar23;
  local_5b2 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_838 + 0x80);
  cVar2 = local_5b2;
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  local_590 = 0x14;
  if (cVar2 != '\0') {
    local_590 = 0;
  }
  local_528 = "/v1/moderations/text";
  if (cVar2 != '\0') {
    local_528 = (char *)0x0;
  }
  if (extraout_RAX == 0) {
                    /* Unresolved local var: string saasKey@[???]
                       Unresolved local var: string defaultApp@[???]
                       Unresolved local var: string defaultLocation@[???] */
    local_520 = (char *)0x0;
    local_588 = 0;
    if (local_268 != 0) {
      local_520 = local_270;
      local_588 = local_268;
    }
    local_568 = 7;
    if (local_250 != 0) {
      local_568 = local_250;
    }
    local_4e0 = (uint8 *)"default";
    if (local_250 != 0) {
      local_4e0 = local_258;
    }
    local_578 = 7;
    if (local_240 != 0) {
      local_578 = local_240;
    }
    local_508 = (uint8 *)"default";
    if (local_240 != 0) {
      local_508 = local_248;
    }
  }
  else {
    local_578 = 7;
    local_568 = 7;
    local_4e0 = (uint8 *)0x10f3cb9;
    local_588 = 0;
    local_520 = (char *)0x0;
    local_508 = (uint8 *)"default";
  }
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_AppString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (sVar24.len == 0) {
    sVar24.len = local_568;
    sVar24.str = local_4e0;
  }
  else {
    sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_AppString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  }
  local_568 = sVar24.len;
  local_4e0 = sVar24.str;
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_LocationString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (sVar24.len == 0) {
    sVar25.len = local_578;
    sVar25.str = local_508;
  }
  else {
    sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_LocationString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  }
  local_578 = sVar25.len;
  local_508 = sVar25.str;
  bVar3 = app/internal/pkg/intid::app_internal_pkg_intid_IsOpenLocationSuffixBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar3) {
    if (param_5.len == 9) {
      if ((*(int *)param_5.str == 0x5f6970615f677074) && (param_5.str[8] == '1')) {
        a1.len = 2;
        a1.str = "_1";
        a0.len = local_578;
        a0.str = (char *)local_508;
        sVar27 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
      }
      else if (*(int *)param_5.str == 0x5f6970615f677074) {
        if (param_5.str[8] == '2') {
          a1_00.len = 2;
          a1_00.str = "_2";
          a0_00.len = local_578;
          a0_00.str = (char *)local_508;
          sVar27 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,a1_00);
        }
        else {
          sVar27.len = local_578;
          sVar27.str = (char *)local_508;
        }
      }
      else {
        sVar27.len = local_578;
        sVar27.str = (char *)local_508;
      }
    }
    else {
      sVar27.len = local_578;
      sVar27.str = (char *)local_508;
    }
  }
  else {
    sVar27.len = local_578;
    sVar27.str = (char *)local_508;
  }
  local_578 = sVar27.len;
  local_508 = (uint8 *)sVar27.str;
  local_468 = runtime::runtime_newobject
                        (&app_internal_web_repository_api_repo_sensitive_word_repo_UniResult___Struct_type
                          .Type);
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_ExternalAppString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_550 = sVar24.len;
  local_478 = sVar24.str;
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_AppNameString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  externalId.len = local_550;
  externalId.str = local_478;
  sVar24 = app_internal_web_repository_api_repo_sensitive_word_repo_buildPassthrough
                     (externalId,sVar24);
  app.len = local_568;
  app.str = local_4e0;
  location.len = local_578;
  location.str = local_508;
  mVar29 = app_internal_web_repository_api_repo_sensitive_word_repo_buildUniSensitiveForm
                     (app,location,(string)param_3,(__string)param_4,sVar24);
  local_4e8 = mVar29.~r1.data;
  local_570 = mVar29.~r1.tab;
  local_510 = mVar29.~r0;
  if (local_570 != (error_itab *)0x0) {
    auVar26 = (*(code *)((runtime_itab *)local_570)->fun[0])(local_4e8);
    local_550 = auVar26._8_8_;
    local_478 = auVar26._0_8_;
    local_480 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_480)[0].tab = (interface____itab *)&string___String_type;
    (*local_480)[0].data = &gostr_marshal_uni_sensitive_ability_li;
    val.len = local_550;
    val.str = (char *)local_478;
    pvVar4 = runtime::runtime_convTstring(val);
    (*local_480)[1].tab = (interface____itab *)&string___String_type;
    (*local_480)[1].data = pvVar4;
    pvVar4 = runtime::runtime_convTstring(param_3);
    (*local_480)[2].tab = (interface____itab *)&string___String_type;
    (*local_480)[2].data = pvVar4;
    args.len = 3;
    args.array = (interface___ *)local_480;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    ~r0_return_result_alias.Code = local_468->Code;
    runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
    pcVar15 = local_4e8;
    iVar11 = 0x27b0;
    auVar40 = CONCAT88(pcVar15,iVar11);
    iVar5 = (int)local_570;
    auVar36 = CONCAT2168(~r0_return_result_alias,iVar5);
    mVar34 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
              )CONCAT22416(auVar36,auVar40);
    return mVar34;
  }
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_598 = sVar24.len;
  local_530 = sVar24.str;
  s_02.len = 8;
  s_02.str = "trace_id";
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_510,s_02);
  uVar16 = puVar6[1] + 1;
  oldPtr = (string *)*puVar6;
  if ((uint)puVar6[2] < uVar16) {
    local_488 = puVar6;
    _Var30 = runtime::runtime_growslice(oldPtr,uVar16,puVar6[2],1,&string___String_type);
    uVar16 = _Var30.len;
    oldPtr = _Var30.array;
    local_488[2] = _Var30.cap;
    *local_488 = oldPtr;
    puVar6 = local_488;
  }
  puVar6[1] = uVar16;
  oldPtr[uVar16 - 1].len = local_598;
  oldPtr[uVar16 - 1].str = (char *)local_530;
  scene_00.len = 0x14;
  scene_00.str = (uint8 *)"uni_sensitive_result";
  sVar24 = app_internal_web_repository_api_repo_sensitive_word_repo_getUniSensitiveDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,scene_00);
  a1_01.len = local_590;
  a1_01.str = local_528;
  local_450 = piVar22;
  pcStack_448 = pcVar23;
  sVar27 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar24,a1_01);
  pcStack_448 = runtime::runtime_convTstring(sVar27);
  local_450 = &string___String_type;
  format.len = 2;
  format.str = "%s";
  a.len = 1;
  a.array = (any *)&local_450;
  a.cap = 1;
  sVar27 = fmt::fmt_Sprintf(format,a);
  local_560 = sVar27.len;
  local_4d8 = (uint8 *)sVar27.str;
  scene.len = 0x14;
  scene.str = (uint8 *)"uni_sensitive_result";
  timeout = app_internal_web_repository_api_repo_sensitive_word_repo_getTimeout(scene);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar31 = context::context_WithTimeout(parent,timeout);
  local_10 = (internal_abi_Type *)mVar31.~r1;
  local_5b1 = 1;
  rawurl.len = local_560;
  rawurl.str = local_4d8;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_490 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar31.~r0,rawurl,method);
  sVar27 = net/url::net_url_Values_Encode((net_url_Values)local_510);
  runtime::runtime_convTstring(sVar27);
  local_548 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_490);
  local_4f0 = local_548->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar27 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_550 = sVar27.len;
  local_478 = (uint8 *)sVar27.str;
  local_498 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_498)[0].len = 0x21;
  (*local_498)[0].str = "application/x-www-form-urlencoded";
  s_03.len = local_550;
  s_03.str = (char *)local_478;
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_4f0,
                      s_03);
  puVar6[1] = 1;
  puVar6[2] = 1;
  *puVar6 = local_498;
  a1_02.len = local_588;
  a1_02.str = local_520;
  a0_01.len = 7;
  a0_01.str = "Bearer ";
  sVar27 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,a1_02);
  local_5a0 = sVar27.len;
  local_538 = sVar27.str;
  local_4f8 = local_548->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar27 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_550 = sVar27.len;
  local_478 = (uint8 *)sVar27.str;
  local_4a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_4a0)[0].len = local_5a0;
  (*local_4a0)[0].str = local_538;
  s_04.len = local_550;
  s_04.str = (char *)local_478;
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_4f8,
                      s_04);
  puVar6[1] = 1;
  puVar6[2] = 1;
  *puVar6 = local_4a0;
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_5a8 = sVar24.len;
  local_540 = sVar24.str;
  local_500 = local_548->req->Header;
  s_01.len = 0xe;
  s_01.str = "x-aisg-api-key";
  sVar27 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
  local_550 = sVar27.len;
  local_478 = (uint8 *)sVar27.str;
  local_4a8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_4a8)[0].len = local_5a8;
  (*local_4a8)[0].str = (char *)local_540;
  s_05.len = local_550;
  s_05.str = (char *)local_478;
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_500,
                      s_05);
  puVar6[1] = 1;
  puVar6[2] = 1;
  *puVar6 = local_4a8;
  pvVar1 = net_http_DefaultTransport.data;
  (local_548->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_548->setting).Transport.data = pvVar1;
  local_470 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_4b0 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_4b0->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar7 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar7->Api).len = 0x14;
  (paVar7->Api).str = "/v1/moderations/text";
  (paVar7->Module).len = 0x10;
  (paVar7->Module).str = "sensitive_result";
  local_4b0->R = paVar7;
  local_470 = local_4b0;
  local_550 = (local_548->setting).FilterChains.len;
  local_558 = local_550 + 1;
  uVar16 = (local_548->setting).FilterChains.cap;
  local_4b8 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_548->setting).FilterChains.array;
  if (uVar16 < local_558) {
    _Var32 = runtime::runtime_growslice
                       (local_4b8,local_558,uVar16,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar16 = _Var32.cap;
    local_558 = _Var32.len;
    local_4b8 = _Var32.array;
  }
  dstLen = local_558 - local_550;
  iVar17 = local_550 - uVar16;
  uVar21 = local_550 << 3;
  local_550 = uVar16;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_4b8 + (uVar21 & iVar17 >> 0x3f)),dstLen,&local_470,1);
  (local_548->setting).FilterChains.len = local_558;
  (local_548->setting).FilterChains.cap = local_550;
  (local_548->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_4b8;
  mVar33 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_548);
  local_4e8 = mVar33.~r1.data;
  local_570 = mVar33.~r1.tab;
  local_580 = mVar33.~r0.len;
  local_518 = mVar33.~r0.array;
  if (local_570 != (error_itab *)0x0) {
    sVar27 = (*local_570->Error)(local_4e8);
    local_550 = sVar27.len;
    local_478 = (uint8 *)sVar27.str;
    local_4c0 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_4c0)[0].tab = (interface____itab *)&string___String_type;
    (*local_4c0)[0].data = &gostr_get_uni_sensitive_word_api_err;
    val_00.len = local_550;
    val_00.str = (char *)local_478;
    pvVar4 = runtime::runtime_convTstring(val_00);
    (*local_4c0)[1].tab = (interface____itab *)&string___String_type;
    (*local_4c0)[1].data = pvVar4;
    pvVar4 = runtime::runtime_convTstring(param_3);
    (*local_4c0)[2].tab = (interface____itab *)&string___String_type;
    (*local_4c0)[2].data = pvVar4;
    args_00.len = 3;
    args_00.array = (interface___ *)local_4c0;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    ~r0_return_result_alias.Code = local_468->Code;
    runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
    local_460 = (internal_abi_Type *)local_570;
    pcStack_458 = local_4e8;
    local_5b0 = 0x27b0;
    local_5b1 = 0;
    (*(context_CancelFunc_F *)local_10->Size_)(_context);
    pcVar18 = pcStack_458;
    iVar12 = local_5b0;
    auVar41 = CONCAT88(pcVar18,iVar12);
    iVar8 = (int)local_460;
    auVar37 = CONCAT2168(~r0_return_result_alias,iVar8);
    mVar34 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
              )CONCAT22416(auVar37,auVar41);
    return mVar34;
  }
  v.data = local_468;
  v.tab = (interface____itab *)
          &_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult___Pointer_type;
  eVar28 = encoding/json::encoding_json_Unmarshal((__byte)mVar33.~r0,v);
  local_4e8 = eVar28.data;
  local_570 = eVar28.tab;
  if (local_570 == (error_itab *)0x0) {
    local_4d0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_440 = &string___String_type;
    psStack_438 = &gostr_uni_sensitive_log_info;
    local_430 = piVar22;
    pcStack_428 = pcVar23;
    local_420 = piVar22;
    pcStack_418 = pcVar23;
    pcStack_428 = runtime::runtime_convTstring(param_3);
    local_430 = &string___String_type;
    sVar27 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_518,local_580);
    pcStack_418 = runtime::runtime_convTstring(sVar27);
    local_420 = &string___String_type;
    _Var35.len = 3;
    _Var35.array = (interface___ *)&local_440;
    _Var35.cap = 3;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_4d0,_Var35);
    ~r0_return_result_alias.Code = local_468->Code;
    runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
    local_5b0 = 0;
    local_5b1 = 0;
    local_460 = piVar22;
    pcStack_458 = pcVar23;
    (*(context_CancelFunc_F *)local_10->Size_)(_context_01);
    pcVar20 = pcStack_458;
    iVar14 = local_5b0;
    auVar43 = CONCAT88(pcVar20,iVar14);
    iVar10 = (int)local_460;
    auVar39 = CONCAT2168(~r0_return_result_alias,iVar10);
    mVar34 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
              )CONCAT22416(auVar39,auVar43);
    return mVar34;
  }
  sVar27 = (*local_570->Error)(local_4e8);
  local_550 = sVar27.len;
  local_478 = (uint8 *)sVar27.str;
  local_4c8 = runtime::runtime_newobject(&_4_interface______Array_type.Type);
  (*local_4c8)[0].tab = (interface____itab *)&string___String_type;
  (*local_4c8)[0].data = &gostr_unmarshal_sensitive_response_err;
  val_01.len = local_550;
  val_01.str = (char *)local_478;
  pvVar4 = runtime::runtime_convTstring(val_01);
  (*local_4c8)[1].tab = (interface____itab *)&string___String_type;
  (*local_4c8)[1].data = pvVar4;
  pvVar4 = runtime::runtime_convTstring(param_3);
  (*local_4c8)[2].tab = (interface____itab *)&string___String_type;
  (*local_4c8)[2].data = pvVar4;
  sVar27 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_518,local_580);
  pvVar4 = runtime::runtime_convTstring(sVar27);
  (*local_4c8)[3].tab = (interface____itab *)&string___String_type;
  (*local_4c8)[3].data = pvVar4;
  args_01.len = 4;
  args_01.array = (interface___ *)local_4c8;
  args_01.cap = 4;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
  ~r0_return_result_alias.Code = local_468->Code;
  runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
  local_460 = (internal_abi_Type *)local_570;
  pcStack_458 = local_4e8;
  local_5b0 = 0x27b1;
  local_5b1 = 0;
  (*(context_CancelFunc_F *)local_10->Size_)(_context_00);
  pcVar19 = pcStack_458;
  iVar13 = local_5b0;
  auVar42 = CONCAT88(pcVar19,iVar13);
  iVar9 = (int)local_460;
  auVar38 = CONCAT2168(~r0_return_result_alias,iVar9);
  mVar34 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
            )CONCAT22416(auVar38,auVar42);
  return mVar34;
}

