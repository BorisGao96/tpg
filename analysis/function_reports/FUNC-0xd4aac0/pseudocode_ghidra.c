// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitiveImage  (FUNC-0xd4aac0, entry 0xd4aac0)


/* WARNING: Removing unreachable block (ram,0x00d4b842) */
/* WARNING: Removing unreachable block (ram,0x00d4ba51) */
/* WARNING: Removing unreachable block (ram,0x00d4b789) */
/* WARNING: Removing unreachable block (ram,0x00d4b611) */
/* WARNING: Removing unreachable block (ram,0x00d4b572) */
/* WARNING: Removing unreachable block (ram,0x00d4b46c) */
/* WARNING: Removing unreachable block (ram,0x00d4b1b0) */
/* WARNING: Removing unreachable block (ram,0x00d4b027) */
/* WARNING: Removing unreachable block (ram,0x00d4b169) */
/* WARNING: Removing unreachable block (ram,0x00d4b3b8) */
/* WARNING: Removing unreachable block (ram,0x00d4b4ce) */
/* WARNING: Removing unreachable block (ram,0x00d4b5d4) */
/* WARNING: Removing unreachable block (ram,0x00d4b693) */
/* WARNING: Removing unreachable block (ram,0x00d4ba0c) */
/* WARNING: Removing unreachable block (ram,0x00d4baa2) */
/* WARNING: Removing unreachable block (ram,0x00d4b887) */
/* WARNING: Removing unreachable block (ram,0x00d4ae65) */
/* WARNING: Removing unreachable block (ram,0x00d4afe2) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitiveImage(app/internal/web/repository/api_repo/sensitive_word_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string imageUrl,
   map[string]app/internal/web/repository/api_repo/sensitive_word_repo.UniSensitiveAbilityStage
   abilityStage, string src_j, app/internal/web/repository/api_repo/sensitive_word_repo.UniResult
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021ca170 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:423
   Golang stacktrace signature: [partial] func
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).UniSensitiveImage(8, struct? {8,
   8}, struct? {???, ???}, ???, struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*repo) UniSensitiveImage(core.Context, string,
   map[string]sensitive_word_repo.UniSensitiveAbilityStage, string) (sensitive_word_repo.UniResult,
   error, int)
   Golang method in type {@address 01058d00 *sensitive_word_repo.repo} */

multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo___repo__UniSensitiveImage
          (app_internal_web_repository_api_repo_sensitive_word_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          map_string_sensitive_word_repo_UniSensitiveAbilityStage param_4,string param_5)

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
  int *piVar21;
  uint uVar22;
  internal_abi_Type *piVar23;
  char *pcVar24;
  string sVar25;
  string sVar26;
  string externalId;
  string app;
  undefined1 auVar27 [16];
  string val;
  string sVar28;
  string format;
  string scene;
  context_Context parent;
  string s;
  string s_00;
  string s_01;
  string val_00;
  error eVar29;
  string val_01;
  multireturn_net_url_Values_error__conflict mVar30;
  __string _Var31;
  multireturn_context_Context_context_CancelFunc___ mVar32;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var33;
  multireturn___uint8_error_ mVar34;
  string a1;
  string a1_00;
  string a1_01;
  string a1_02;
  any v;
  string location;
  string s_02;
  string scene_00;
  string old;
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
  string new;
  string method;
  __interface___ _Var35;
  undefined1 auVar36 [16];
  undefined1 auVar37 [16];
  undefined1 auVar38 [16];
  undefined1 auVar39 [16];
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_ mVar40;
  undefined1 auVar41 [224];
  undefined1 auVar42 [224];
  undefined1 auVar43 [224];
  undefined1 auVar44 [224];
  app_internal_web_repository_api_repo_sensitive_word_repo_UniResult ~r0_return_result_alias;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  map_string_sensitive_word_repo_UniSensitiveAbilityStage param_4_spill;
  string param_5_spill;
  undefined1 auStack_7c0 [128];
  undefined1 local_740 [390];
  char local_5ba;
  undefined1 local_5b9;
  undefined8 local_5b8;
  int local_5b0;
  int local_5a8;
  int local_5a0;
  int local_598;
  int local_590;
  int local_588;
  int local_580;
  error_itab *local_578;
  int local_570;
  int local_568;
  uint local_560;
  uint local_558;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_550;
  uint8 *local_548;
  char *local_540;
  uint8 *local_538;
  char *local_530;
  char *local_528;
  uint8 *local_520;
  net_url_Values local_518;
  uint8 *local_510;
  net_http_Header local_508;
  net_http_Header local_500;
  net_http_Header local_4f8;
  void *local_4f0;
  uint8 *local_4e8;
  uint8 *local_4e0;
  go_uber_org_zap_SugaredLogger *local_4d8;
  interface___ (*local_4d0) [4];
  interface___ (*local_4c8) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_4c0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4b8;
  string (*local_4b0) [1];
  string (*local_4a8) [1];
  string (*local_4a0) [1];
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_498;
  undefined8 *local_490;
  interface___ (*local_488) [3];
  uint8 *local_480;
  map_string_app_internal_web_repository_api_repo_sensitive_word_repo_UniSensitiveAbilityStage
  local_478;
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
  undefined1 local_210 [496];
  undefined1 local_20 [16];
  internal_abi_Type *local_10;
  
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
  piVar21 = (int *)param_5.str;
  piVar23 = (internal_abi_Type *)0x0;
  pcVar24 = (char *)0x0;
  while (local_740 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_5b9 = 0;
  ~r0_return_result_alias.ErrMsg.str = pcVar24;
  ~r0_return_result_alias.Code = (int)piVar23;
  local_478 = (map_string_app_internal_web_repository_api_repo_sensitive_word_repo_UniSensitiveAbilityStage
               )param_4;
  local_10 = piVar23;
  runtime::runtime_duffzero_00474362(local_20);
  local_5b8 = 0;
  local_460 = piVar23;
  pcStack_458 = pcVar24;
  local_5ba = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStack_7c0);
  cVar2 = local_5ba;
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  local_598 = 0x15;
  if (cVar2 != '\0') {
    local_598 = 0;
  }
  local_530 = &DAT_01105515;
  if (cVar2 != '\0') {
    local_530 = (char *)0x0;
  }
  if (extraout_RAX == 0) {
                    /* Unresolved local var: string saasKey@[???]
                       Unresolved local var: string defaultApp@[???]
                       Unresolved local var: string defaultLocation@[???] */
    local_528 = (char *)0x0;
    local_590 = 0;
    if (local_268 != 0) {
      local_528 = local_270;
      local_590 = local_268;
    }
    local_570 = 7;
    if (local_250 != 0) {
      local_570 = local_250;
    }
    local_4e8 = (uint8 *)"default";
    if (local_250 != 0) {
      local_4e8 = local_258;
    }
    local_580 = 7;
    if (local_240 != 0) {
      local_580 = local_240;
    }
    local_510 = (uint8 *)"default";
    if (local_240 != 0) {
      local_510 = local_248;
    }
  }
  else {
    local_580 = 7;
    local_570 = 7;
    local_4e8 = (uint8 *)0x10f3cb9;
    local_590 = 0;
    local_528 = (char *)0x0;
    local_510 = (uint8 *)"default";
  }
  sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_AppString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (sVar25.len == 0) {
    sVar25.len = local_570;
    sVar25.str = local_4e8;
  }
  else {
    sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_AppString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  }
  local_570 = sVar25.len;
  local_4e8 = sVar25.str;
  sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_LocationString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (sVar25.len == 0) {
    sVar26.len = local_580;
    sVar26.str = local_510;
  }
  else {
    sVar26 = app/internal/pkg/intid::app_internal_pkg_intid_LocationString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  }
  local_580 = sVar26.len;
  local_510 = sVar26.str;
  bVar3 = app/internal/pkg/intid::app_internal_pkg_intid_IsOpenLocationSuffixBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar3) {
    if (param_5.len == 9) {
      if ((*piVar21 == 0x5f6970615f677074) && ((char)piVar21[1] == '1')) {
        a1.len = 2;
        a1.str = "_1";
        a0.len = local_580;
        a0.str = (char *)local_510;
        sVar28 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
      }
      else if (*piVar21 == 0x5f6970615f677074) {
        if ((char)piVar21[1] == '2') {
          a1_00.len = 2;
          a1_00.str = "_2";
          a0_00.len = local_580;
          a0_00.str = (char *)local_510;
          sVar28 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,a1_00);
        }
        else {
          sVar28.len = local_580;
          sVar28.str = (char *)local_510;
        }
      }
      else {
        sVar28.len = local_580;
        sVar28.str = (char *)local_510;
      }
    }
    else {
      sVar28.len = local_580;
      sVar28.str = (char *)local_510;
    }
  }
  else {
    sVar28.len = local_580;
    sVar28.str = (char *)local_510;
  }
  local_580 = sVar28.len;
  local_510 = (uint8 *)sVar28.str;
  local_468 = runtime::runtime_newobject
                        (&app_internal_web_repository_api_repo_sensitive_word_repo_UniResult___Struct_type
                          .Type);
  sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_ExternalAppString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_558 = sVar25.len;
  local_480 = sVar25.str;
  sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_AppNameString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  externalId.len = local_558;
  externalId.str = local_480;
  sVar25 = app_internal_web_repository_api_repo_sensitive_word_repo_buildPassthrough
                     (externalId,sVar25);
  app.len = local_570;
  app.str = local_4e8;
  location.len = local_580;
  location.str = local_510;
  mVar30 = app_internal_web_repository_api_repo_sensitive_word_repo_buildUniSensitiveImageForm
                     (app,location,(string)param_3,local_478,sVar25);
  local_4f0 = mVar30.~r1.data;
  local_578 = mVar30.~r1.tab;
  local_518 = mVar30.~r0;
  if (local_578 != (error_itab *)0x0) {
    auVar27 = (*(code *)((runtime_itab *)local_578)->fun[0])(local_4f0);
    local_558 = auVar27._8_8_;
    local_480 = auVar27._0_8_;
    local_488 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_488)[0].tab = (interface____itab *)&string___String_type;
    (*local_488)[0].data = &gostr_marshal_uni_sensitive_ability_st;
    val.len = local_558;
    val.str = (char *)local_480;
    pvVar4 = runtime::runtime_convTstring(val);
    (*local_488)[1].tab = (interface____itab *)&string___String_type;
    (*local_488)[1].data = pvVar4;
    pvVar4 = runtime::runtime_convTstring(param_3);
    (*local_488)[2].tab = (interface____itab *)&string___String_type;
    (*local_488)[2].data = pvVar4;
    args.len = 3;
    args.array = (interface___ *)local_488;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    ~r0_return_result_alias.Code = local_468->Code;
    runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
    pcVar15 = local_4f0;
    iVar11 = 0x27b0;
    auVar36 = CONCAT88(pcVar15,iVar11);
    iVar5 = (int)local_578;
    auVar41 = CONCAT2168(~r0_return_result_alias,iVar5);
    mVar40 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
              )CONCAT22416(auVar41,auVar36);
    return mVar40;
  }
  sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_5a0 = sVar25.len;
  local_538 = sVar25.str;
  s_02.len = 8;
  s_02.str = "trace_id";
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_518,s_02);
  uVar16 = puVar6[1] + 1;
  oldPtr = (string *)*puVar6;
  if ((uint)puVar6[2] < uVar16) {
    local_490 = puVar6;
    _Var31 = runtime::runtime_growslice(oldPtr,uVar16,puVar6[2],1,&string___String_type);
    uVar16 = _Var31.len;
    oldPtr = _Var31.array;
    local_490[2] = _Var31.cap;
    *local_490 = oldPtr;
    puVar6 = local_490;
  }
  puVar6[1] = uVar16;
  oldPtr[uVar16 - 1].len = local_5a0;
  oldPtr[uVar16 - 1].str = (char *)local_538;
  scene_00.len = 0x14;
  scene_00.str = (uint8 *)"uni_sensitive_result";
  sVar25 = app_internal_web_repository_api_repo_sensitive_word_repo_getUniSensitiveDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,scene_00);
  a1_01.len = local_598;
  a1_01.str = local_530;
  local_450 = piVar23;
  pcStack_448 = pcVar24;
  sVar28 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar25,a1_01);
  pcStack_448 = runtime::runtime_convTstring(sVar28);
  local_450 = &string___String_type;
  format.len = 2;
  format.str = "%s";
  a.len = 1;
  a.array = (any *)&local_450;
  a.cap = 1;
  sVar28 = fmt::fmt_Sprintf(format,a);
  old.len = 5;
  old.str = "/text";
  new.len = 6;
  new.str = "/image";
  sVar28 = strings::strings_Replace(sVar28,old,new,-1);
  local_568 = sVar28.len;
  local_4e0 = (uint8 *)sVar28.str;
  scene.len = 0x14;
  scene.str = (uint8 *)"uni_sensitive_result";
  timeout = app_internal_web_repository_api_repo_sensitive_word_repo_getTimeout(scene);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar32 = context::context_WithTimeout(parent,timeout);
  local_10 = (internal_abi_Type *)mVar32.~r1;
  local_5b9 = 1;
  rawurl.len = local_568;
  rawurl.str = local_4e0;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_498 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar32.~r0,rawurl,method);
  sVar28 = net/url::net_url_Values_Encode((net_url_Values)local_518);
  runtime::runtime_convTstring(sVar28);
  local_550 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_498);
  local_4f8 = local_550->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar28 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_558 = sVar28.len;
  local_480 = (uint8 *)sVar28.str;
  local_4a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_4a0)[0].len = 0x21;
  (*local_4a0)[0].str = "application/x-www-form-urlencoded";
  s_03.len = local_558;
  s_03.str = (char *)local_480;
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_4f8,
                      s_03);
  puVar6[1] = 1;
  puVar6[2] = 1;
  *puVar6 = local_4a0;
  a1_02.len = local_590;
  a1_02.str = local_528;
  a0_01.len = 7;
  a0_01.str = "Bearer ";
  sVar28 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,a1_02);
  local_5a8 = sVar28.len;
  local_540 = sVar28.str;
  local_500 = local_550->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar28 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_558 = sVar28.len;
  local_480 = (uint8 *)sVar28.str;
  local_4a8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_4a8)[0].len = local_5a8;
  (*local_4a8)[0].str = local_540;
  s_04.len = local_558;
  s_04.str = (char *)local_480;
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_500,
                      s_04);
  puVar6[1] = 1;
  puVar6[2] = 1;
  *puVar6 = local_4a8;
  sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_5b0 = sVar25.len;
  local_548 = sVar25.str;
  local_508 = local_550->req->Header;
  s_01.len = 0xe;
  s_01.str = "x-aisg-api-key";
  sVar28 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
  local_558 = sVar28.len;
  local_480 = (uint8 *)sVar28.str;
  local_4b0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_4b0)[0].len = local_5b0;
  (*local_4b0)[0].str = (char *)local_548;
  s_05.len = local_558;
  s_05.str = (char *)local_480;
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_508,
                      s_05);
  puVar6[1] = 1;
  puVar6[2] = 1;
  *puVar6 = local_4b0;
  pvVar1 = net_http_DefaultTransport.data;
  (local_550->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_550->setting).Transport.data = pvVar1;
  local_470 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_4b8 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_4b8->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar7 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar7->Api).len = 0x14;
  (paVar7->Api).str = "/v1/moderations/text";
  (paVar7->Module).len = 0x10;
  (paVar7->Module).str = "sensitive_result";
  local_4b8->R = paVar7;
  local_470 = local_4b8;
  local_558 = (local_550->setting).FilterChains.len;
  local_560 = local_558 + 1;
  uVar16 = (local_550->setting).FilterChains.cap;
  local_4c0 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_550->setting).FilterChains.array;
  if (uVar16 < local_560) {
    _Var33 = runtime::runtime_growslice
                       (local_4c0,local_560,uVar16,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar16 = _Var33.cap;
    local_560 = _Var33.len;
    local_4c0 = _Var33.array;
  }
  dstLen = local_560 - local_558;
  iVar17 = local_558 - uVar16;
  uVar22 = local_558 << 3;
  local_558 = uVar16;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_4c0 + (uVar22 & iVar17 >> 0x3f)),dstLen,&local_470,1);
  (local_550->setting).FilterChains.len = local_560;
  (local_550->setting).FilterChains.cap = local_558;
  (local_550->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_4c0;
  mVar34 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_550);
  local_4f0 = mVar34.~r1.data;
  local_578 = mVar34.~r1.tab;
  local_588 = mVar34.~r0.len;
  local_520 = mVar34.~r0.array;
  if (local_578 != (error_itab *)0x0) {
    sVar28 = (*local_578->Error)(local_4f0);
    local_558 = sVar28.len;
    local_480 = (uint8 *)sVar28.str;
    local_4c8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_4c8)[0].tab = (interface____itab *)&string___String_type;
    (*local_4c8)[0].data = &gostr_get_uni_sensitive_word_api_err;
    val_00.len = local_558;
    val_00.str = (char *)local_480;
    pvVar4 = runtime::runtime_convTstring(val_00);
    (*local_4c8)[1].tab = (interface____itab *)&string___String_type;
    (*local_4c8)[1].data = pvVar4;
    pvVar4 = runtime::runtime_convTstring(param_3);
    (*local_4c8)[2].tab = (interface____itab *)&string___String_type;
    (*local_4c8)[2].data = pvVar4;
    args_00.len = 3;
    args_00.array = (interface___ *)local_4c8;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    ~r0_return_result_alias.Code = local_468->Code;
    runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
    local_460 = (internal_abi_Type *)local_578;
    pcStack_458 = local_4f0;
    local_5b8 = 0x27b0;
    local_5b9 = 0;
    (*(context_CancelFunc_F *)local_10->Size_)(_context);
    pcVar18 = pcStack_458;
    iVar12 = local_5b8;
    auVar37 = CONCAT88(pcVar18,iVar12);
    iVar8 = (int)local_460;
    auVar42 = CONCAT2168(~r0_return_result_alias,iVar8);
    mVar40 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
              )CONCAT22416(auVar42,auVar37);
    return mVar40;
  }
  v.data = local_468;
  v.tab = (interface____itab *)
          &_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult___Pointer_type;
  eVar29 = encoding/json::encoding_json_Unmarshal((__byte)mVar34.~r0,v);
  local_4f0 = eVar29.data;
  local_578 = eVar29.tab;
  if (local_578 == (error_itab *)0x0) {
    local_4d8 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_440 = &string___String_type;
    psStack_438 = &gostr_uni_sensitive_log_info;
    local_430 = piVar23;
    pcStack_428 = pcVar24;
    local_420 = piVar23;
    pcStack_418 = pcVar24;
    pcStack_428 = runtime::runtime_convTstring(param_3);
    local_430 = &string___String_type;
    sVar28 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_520,local_588);
    pcStack_418 = runtime::runtime_convTstring(sVar28);
    local_420 = &string___String_type;
    _Var35.len = 3;
    _Var35.array = (interface___ *)&local_440;
    _Var35.cap = 3;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_4d8,_Var35);
    ~r0_return_result_alias.Code = local_468->Code;
    runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
    local_5b8 = 0;
    local_5b9 = 0;
    local_460 = piVar23;
    pcStack_458 = pcVar24;
    (*(context_CancelFunc_F *)local_10->Size_)(_context_01);
    pcVar20 = pcStack_458;
    iVar14 = local_5b8;
    auVar39 = CONCAT88(pcVar20,iVar14);
    iVar10 = (int)local_460;
    auVar44 = CONCAT2168(~r0_return_result_alias,iVar10);
    mVar40 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
              )CONCAT22416(auVar44,auVar39);
    return mVar40;
  }
  sVar28 = (*local_578->Error)(local_4f0);
  local_558 = sVar28.len;
  local_480 = (uint8 *)sVar28.str;
  local_4d0 = runtime::runtime_newobject(&_4_interface______Array_type.Type);
  (*local_4d0)[0].tab = (interface____itab *)&string___String_type;
  (*local_4d0)[0].data = &gostr_unmarshal_sensitive_response_err;
  val_01.len = local_558;
  val_01.str = (char *)local_480;
  pvVar4 = runtime::runtime_convTstring(val_01);
  (*local_4d0)[1].tab = (interface____itab *)&string___String_type;
  (*local_4d0)[1].data = pvVar4;
  pvVar4 = runtime::runtime_convTstring(param_3);
  (*local_4d0)[2].tab = (interface____itab *)&string___String_type;
  (*local_4d0)[2].data = pvVar4;
  sVar28 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_520,local_588);
  pvVar4 = runtime::runtime_convTstring(sVar28);
  (*local_4d0)[3].tab = (interface____itab *)&string___String_type;
  (*local_4d0)[3].data = pvVar4;
  args_01.len = 4;
  args_01.array = (interface___ *)local_4d0;
  args_01.cap = 4;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
  ~r0_return_result_alias.Code = local_468->Code;
  runtime::runtime_duffcopy_0047468a(&~r0_return_result_alias.ErrMsg,&local_468->ErrMsg);
  local_460 = (internal_abi_Type *)local_578;
  pcStack_458 = local_4f0;
  local_5b8 = 0x27b1;
  local_5b9 = 0;
  (*(context_CancelFunc_F *)local_10->Size_)(_context_00);
  pcVar19 = pcStack_458;
  iVar13 = local_5b8;
  auVar38 = CONCAT88(pcVar19,iVar13);
  iVar9 = (int)local_460;
  auVar43 = CONCAT2168(~r0_return_result_alias,iVar9);
  mVar40 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
            )CONCAT22416(auVar43,auVar38);
  return mVar40;
}

