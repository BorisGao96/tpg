// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).InterventionAnswer  (FUNC-0xd4bd80, entry 0xd4bd80)


/* WARNING: Removing unreachable block (ram,0x00d4c5f0) */
/* WARNING: Removing unreachable block (ram,0x00d4c7d1) */
/* WARNING: Removing unreachable block (ram,0x00d4c462) */
/* WARNING: Removing unreachable block (ram,0x00d4c3a2) */
/* WARNING: Removing unreachable block (ram,0x00d4c2a8) */
/* WARNING: Removing unreachable block (ram,0x00d4c00d) */
/* WARNING: Removing unreachable block (ram,0x00d4bf27) */
/* WARNING: Removing unreachable block (ram,0x00d4bee0) */
/* WARNING: Removing unreachable block (ram,0x00d4bfc9) */
/* WARNING: Removing unreachable block (ram,0x00d4c1e8) */
/* WARNING: Removing unreachable block (ram,0x00d4c343) */
/* WARNING: Removing unreachable block (ram,0x00d4c3e0) */
/* WARNING: Removing unreachable block (ram,0x00d4c546) */
/* WARNING: Removing unreachable block (ram,0x00d4c816) */
/* WARNING: Removing unreachable block (ram,0x00d4c635) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).InterventionAnswer(app/internal/web/repository/api_repo/sensitive_word_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string word,
   app/internal/web/repository/api_repo/sensitive_word_repo.InterventionAnswerResult ~r0,
   app/internal/web/repository/api_repo/sensitive_word_repo.InterventionAnswerResult ~r0, error ~r1,
   error ~r1, int ~r2)
   Golang function info: {@address 021ca1c8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:494
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).InterventionAnswer(8, struct?
   {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) InterventionAnswer(core.Context, string)
   (sensitive_word_repo.InterventionAnswerResult, error, int)
   Golang method in type {@address 01058d00 *sensitive_word_repo.repo} */

multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult_error_int__x86_64
 app/internal/web/repository/api_repo/sensitive_word_repo::
 app_internal_web_repository_api_repo_sensitive_word_repo___repo__InterventionAnswer
           (app_internal_web_repository_api_repo_sensitive_word_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  int iVar1;
  void *pvVar2;
  uint32 uVar3;
  undefined8 *puVar4;
  string *psVar5;
  time_Duration timeout;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar6;
  unsafe_Pointer pvVar7;
  context_CancelFunc *_context;
  error_itab *peVar8;
  error_itab *peVar9;
  context_CancelFunc *_context_00;
  error_itab *peVar10;
  context_CancelFunc *_context_01;
  error_itab *peVar11;
  uint oldCap;
  char *pcVar12;
  char *pcVar13;
  char *pcVar14;
  uint uVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  char *pcVar19;
  char *pcVar20;
  char *pcVar21;
  int iVar22;
  int iVar23;
  int iVar24;
  int iVar25;
  int iVar26;
  int iVar27;
  char *pcVar28;
  char *pcVar29;
  char *pcVar30;
  int iVar31;
  int iVar32;
  int iVar33;
  int iVar34;
  int iVar35;
  int iVar36;
  internal_abi_Type *piVar37;
  runtime_mapextra *prVar38;
  string sVar39;
  string sVar40;
  string format;
  context_Context parent;
  string s;
  string s_00;
  string s_01;
  string val;
  error eVar41;
  string val_00;
  __string _Var42;
  multireturn_context_Context_context_CancelFunc___ mVar43;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var44;
  multireturn___uint8_error_ mVar45;
  string a1;
  any v;
  string s_02;
  string scene;
  string rawurl;
  string s_03;
  string s_04;
  string s_05;
  __any a;
  __interface___ args;
  __interface___ args_00;
  string method;
  __interface___ _Var46;
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult_error_int__x86_64
  mVar47;
  undefined1 auVar48 [40];
  undefined1 auVar49 [40];
  undefined1 auVar50 [16];
  undefined1 auVar51 [16];
  undefined1 auVar52 [24];
  undefined1 auVar53 [24];
  undefined1 auVar54 [24];
  undefined1 auVar55 [16];
  undefined1 auVar56 [16];
  undefined1 auVar57 [16];
  undefined1 auVar58 [40];
  undefined1 auVar59 [40];
  undefined1 auVar60 [40];
  undefined1 auVar61 [16];
  undefined1 auVar62 [16];
  undefined1 auVar63 [16];
  undefined1 auVar64 [24];
  undefined1 auVar65 [24];
  undefined1 auVar66 [24];
  undefined1 auVar67 [16];
  undefined1 auVar68 [16];
  undefined1 auVar69 [16];
  undefined1 auVar70 [72];
  undefined1 auVar71 [32];
  int ~r2_return_result_alias;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  uint8 *local_2d0;
  uint8 *local_2c8;
  uint8 *local_2c0;
  net_http_Header local_2b8;
  net_http_Header local_2b0;
  net_http_Header local_2a8;
  void *local_2a0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_298;
  uint8 *local_290;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_288;
  go_uber_org_zap_SugaredLogger *local_280;
  interface___ (*local_278) [3];
  interface___ (*local_270) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_268;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_260;
  string (*local_258) [1];
  string (*local_250) [1];
  string (*local_248) [1];
  char *local_240;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_238;
  undefined8 *local_230;
  undefined8 *local_228;
  app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult *local_220;
  internal_abi_Type *local_218;
  runtime_mapextra *prStack_210;
  internal_abi_Type *local_208;
  runtime_mapextra *prStack_200;
  undefined1 local_1f8 [12];
  uint32 uStack_1ec;
  internal_abi_Type *local_1e8;
  runtime_mapextra *prStack_1e0;
  internal_abi_Type *local_1d8;
  runtime_mapextra *prStack_1d0;
  internal_abi_Type *local_1c8;
  string *psStack_1c0;
  internal_abi_Type *local_1b8;
  runtime_mapextra *prStack_1b0;
  internal_abi_Type *local_1a8;
  runtime_mapextra *prStack_1a0;
  internal_abi_Type *local_198;
  internal_abi_Type *piStack_190;
  runtime_mapextra *local_188;
  internal_abi_Type *local_180;
  runtime_mapextra *prStack_178;
  internal_abi_Type *local_170;
  runtime_mapextra *prStack_168;
  undefined1 local_160 [336];
  internal_abi_Type *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/sensitive_word_repo.InterventionAnswerResult
                       * &result@[???]
                       Unresolved local var: net/url.Values qs@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string interventionApiVar@[???]
                       Unresolved local var: string addr@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???] */
  piVar37 = (internal_abi_Type *)0x0;
  prVar38 = (runtime_mapextra *)0x0;
  while (&local_2d0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_218 = piVar37;
  prStack_210 = prVar38;
  local_198 = piVar37;
  piStack_190 = piVar37;
  local_188 = prVar38;
  local_180 = piVar37;
  prStack_178 = prVar38;
  local_170 = piVar37;
  prStack_168 = prVar38;
  local_10 = piVar37;
  app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_220 = runtime::runtime_newobject
                        (&app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult___Struct_type
                          .Type);
  local_1f8._0_8_ = piVar37;
  unique0x100016a5 = prVar38;
  local_1e8 = piVar37;
  prStack_1e0 = prVar38;
  local_1d8 = piVar37;
  prStack_1d0 = prVar38;
  runtime::runtime_duffzero_00474334(&piStack_190);
  local_1e8 = (internal_abi_Type *)local_160;
  uVar3 = runtime::runtime_fastrand();
  uStack_1ec = uVar3;
  sVar40.len = 5;
  sVar40.str = "query";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_1f8,sVar40);
  uVar15 = puVar4[1] + 1;
  psVar5 = (string *)*puVar4;
  if ((uint)puVar4[2] < uVar15) {
    local_228 = puVar4;
    _Var42 = runtime::runtime_growslice(psVar5,uVar15,puVar4[2],1,&string___String_type);
    uVar15 = _Var42.len;
    psVar5 = _Var42.array;
    local_228[2] = _Var42.cap;
    *local_228 = psVar5;
    puVar4 = local_228;
  }
  puVar4[1] = uVar15;
  psVar5[uVar15 - 1].len = param_3.len;
  psVar5[uVar15 - 1].str = param_3.str;
  sVar39 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2c8 = sVar39.str;
  s_02.len = 8;
  s_02.str = "trace_id";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_1f8,s_02);
  uVar15 = puVar4[1] + 1;
  psVar5 = (string *)*puVar4;
  if ((uint)puVar4[2] < uVar15) {
    local_230 = puVar4;
    _Var42 = runtime::runtime_growslice(psVar5,uVar15,puVar4[2],1,&string___String_type);
    uVar15 = _Var42.len;
    psVar5 = _Var42.array;
    local_230[2] = _Var42.cap;
    *local_230 = psVar5;
    puVar4 = local_230;
  }
  puVar4[1] = uVar15;
  psVar5[uVar15 - 1].len = sVar39.len;
  psVar5[uVar15 - 1].str = (char *)local_2c8;
  scene.len = 0x1a;
  scene.str = (uint8 *)"intervention_answer_result";
  sVar39 = app_internal_web_repository_api_repo_sensitive_word_repo_getUniSensitiveDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,scene);
  a1.len = 0x1f;
  a1.str = "/v1/private/intervention/answer";
  local_208 = piVar37;
  prStack_200 = prVar38;
  sVar40 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar39,a1);
  prStack_200 = runtime::runtime_convTstring(sVar40);
  local_208 = &string___String_type;
  format.len = 2;
  format.str = "%s";
  a.len = 1;
  a.array = (any *)&local_208;
  a.cap = 1;
  sVar40 = fmt::fmt_Sprintf(format,a);
  local_290 = (uint8 *)sVar40.str;
  sVar39.len = 0x14;
  sVar39.str = (uint8 *)"uni_sensitive_result";
  timeout = app_internal_web_repository_api_repo_sensitive_word_repo_getTimeout(sVar39);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar43 = context::context_WithTimeout(parent,timeout);
  local_10 = (internal_abi_Type *)mVar43.~r1;
  rawurl.len = sVar40.len;
  rawurl.str = local_290;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_238 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar43.~r0,rawurl,method);
  sVar40 = net/url::net_url_Values_Encode((net_url_Values)local_1f8);
  runtime::runtime_convTstring(sVar40);
  local_298 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_238);
  local_2a8 = local_298->req->Header;
  s.len = 7;
  s.str = &DAT_010f46a6;
  sVar40 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_240 = sVar40.str;
  local_248 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_248)[0].len = 0x35;
  (*local_248)[0].str = &DAT_0112c303;
  s_03.len = sVar40.len;
  s_03.str = local_240;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_2a8,
                      s_03);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_248;
  local_2b0 = local_298->req->Header;
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar40 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_240 = sVar40.str;
  local_250 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_250)[0].len = 0x21;
  (*local_250)[0].str = "application/x-www-form-urlencoded";
  s_04.len = sVar40.len;
  s_04.str = local_240;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_2b0,
                      s_04);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_250;
  sVar39 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2d0 = sVar39.str;
  local_2b8 = local_298->req->Header;
  s_01.len = 0xe;
  s_01.str = "x-aisg-api-key";
  sVar40 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
  local_240 = sVar40.str;
  local_258 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_258)[0].len = sVar39.len;
  (*local_258)[0].str = (char *)local_2d0;
  s_05.len = sVar40.len;
  s_05.str = local_240;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_2b8,
                      s_05);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_258;
  pvVar2 = net_http_DefaultTransport.data;
  (local_298->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_298->setting).Transport.data = pvVar2;
  local_288 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_260 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_260->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar6 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar6->Api).len = 0x1f;
  (paVar6->Api).str = "/v1/private/intervention/answer";
  (paVar6->Module).len = 0x13;
  (paVar6->Module).str = &DAT_01102d1c;
  local_260->R = paVar6;
  local_288 = local_260;
  iVar1 = (local_298->setting).FilterChains.len;
  uVar15 = iVar1 + 1;
  oldCap = (local_298->setting).FilterChains.cap;
  local_268 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_298->setting).FilterChains.array;
  if (oldCap < uVar15) {
    _Var44 = runtime::runtime_growslice
                       (local_268,uVar15,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var44.cap;
    uVar15 = _Var44.len;
    local_268 = _Var44.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_268 + (iVar1 << 3 & (int)(iVar1 - oldCap) >> 0x3f)),
             uVar15 - iVar1,&local_288,1);
  (local_298->setting).FilterChains.len = uVar15;
  (local_298->setting).FilterChains.cap = oldCap;
  (local_298->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_268;
  mVar45 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_298);
  local_2a0 = mVar45.~r1.data;
  peVar9 = mVar45.~r1.tab;
  local_2c0 = mVar45.~r0.array;
  if (peVar9 != (error_itab *)0x0) {
    sVar40 = (*peVar9->Error)(local_2a0);
    val.len = sVar40.len;
    local_240 = sVar40.str;
    local_270 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_270)[0].tab = (interface____itab *)&string___String_type;
    (*local_270)[0].data = &gostr_get_intervention_answer_api_err;
    val.str = local_240;
    pvVar7 = runtime::runtime_convTstring(val);
    (*local_270)[1].tab = (interface____itab *)&string___String_type;
    (*local_270)[1].data = pvVar7;
    pvVar7 = runtime::runtime_convTstring(param_3);
    (*local_270)[2].tab = (interface____itab *)&string___String_type;
    (*local_270)[2].data = pvVar7;
    args.len = 3;
    args.array = (interface___ *)local_270;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    local_198 = (internal_abi_Type *)local_220->Code;
    piStack_190 = (internal_abi_Type *)(local_220->ErrMsg).str;
    local_188 = (runtime_mapextra *)(local_220->ErrMsg).len;
    local_180 = (internal_abi_Type *)(local_220->Input).str;
    prStack_178 = (runtime_mapextra *)(local_220->Input).len;
    local_170 = (internal_abi_Type *)(local_220->Result).Answer.str;
    prStack_168 = (runtime_mapextra *)(local_220->Result).Answer.len;
    prStack_210 = local_2a0;
    local_218 = (internal_abi_Type *)peVar9;
    (*(context_CancelFunc_F *)local_10->Size_)(_context);
    iVar31 = (int)local_218;
    iVar34 = (int)prStack_210;
    auVar67 = CONCAT88(iVar31,iVar34);
    pcVar12 = (char *)local_188;
    iVar22 = (int)local_180;
    auVar55 = CONCAT88(pcVar12,iVar22);
    pcVar28 = (char *)prStack_168;
    auVar64 = CONCAT816(pcVar28,auVar67);
    pcVar19 = (char *)prStack_178;
    iVar25 = (int)local_170;
    auVar61 = CONCAT88(pcVar19,iVar25);
    iVar16 = (int)piStack_190;
    auVar52 = CONCAT816(iVar16,auVar55);
    ~r2_return_result_alias = 0x27b6;
    peVar8 = (error_itab *)local_198;
    auVar50 = CONCAT88(~r2_return_result_alias,peVar8);
    auVar58 = CONCAT1624(auVar61,auVar64);
    auVar48 = CONCAT1624(auVar50,auVar52);
    mVar47 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult_error_int__x86_64
              )CONCAT4040(auVar48,auVar58);
    return mVar47;
  }
  v.data = local_220;
  v.tab = (interface____itab *)
          &
          _app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult___Pointer_type
  ;
  eVar41 = encoding/json::encoding_json_Unmarshal((__byte)mVar45.~r0,v);
  local_2a0 = eVar41.data;
  peVar9 = eVar41.tab;
  if (peVar9 == (error_itab *)0x0) {
    local_280 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_1c8 = &string___String_type;
    psStack_1c0 = &gostr_intervention_answer_log_info;
    local_1b8 = piVar37;
    prStack_1b0 = prVar38;
    local_1a8 = piVar37;
    prStack_1a0 = prVar38;
    prStack_1b0 = runtime::runtime_convTstring(param_3);
    local_1b8 = &string___String_type;
    sVar40 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_2c0,mVar45.~r0.len);
    prStack_1a0 = runtime::runtime_convTstring(sVar40);
    local_1a8 = &string___String_type;
    _Var46.len = 3;
    _Var46.array = (interface___ *)&local_1c8;
    _Var46.cap = 3;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_280,_Var46);
    local_198 = (internal_abi_Type *)local_220->Code;
    piStack_190 = (internal_abi_Type *)(local_220->ErrMsg).str;
    local_188 = (runtime_mapextra *)(local_220->ErrMsg).len;
    local_180 = (internal_abi_Type *)(local_220->Input).str;
    prStack_178 = (runtime_mapextra *)(local_220->Input).len;
    local_170 = (internal_abi_Type *)(local_220->Result).Answer.str;
    prStack_168 = (runtime_mapextra *)(local_220->Result).Answer.len;
    local_218 = piVar37;
    prStack_210 = prVar38;
    (*(context_CancelFunc_F *)local_10->Size_)(_context_01);
    iVar33 = (int)local_218;
    iVar36 = (int)prStack_210;
    auVar69 = CONCAT88(iVar33,iVar36);
    pcVar14 = (char *)local_188;
    iVar24 = (int)local_180;
    auVar57 = CONCAT88(pcVar14,iVar24);
    pcVar30 = (char *)prStack_168;
    auVar66 = CONCAT816(pcVar30,auVar69);
    pcVar21 = (char *)prStack_178;
    iVar27 = (int)local_170;
    auVar63 = CONCAT88(pcVar21,iVar27);
    iVar18 = (int)piStack_190;
    auVar54 = CONCAT816(iVar18,auVar57);
    auVar60 = CONCAT1624(auVar63,auVar66);
    peVar11 = (error_itab *)local_198;
    auVar71 = CONCAT824(peVar11,auVar54);
    auVar70 = CONCAT3240(auVar71,auVar60);
    ~r2_return_result_alias = 0;
    return (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult_error_int__x86_64
            )CONCAT872(~r2_return_result_alias,auVar70);
  }
  sVar40 = (*peVar9->Error)(local_2a0);
  val_00.len = sVar40.len;
  local_240 = sVar40.str;
  local_278 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  (*local_278)[0].tab = (interface____itab *)&string___String_type;
  (*local_278)[0].data = &gostr_unmarshal_intervention_answer_re;
  val_00.str = local_240;
  pvVar7 = runtime::runtime_convTstring(val_00);
  (*local_278)[1].tab = (interface____itab *)&string___String_type;
  (*local_278)[1].data = pvVar7;
  pvVar7 = runtime::runtime_convTstring(param_3);
  (*local_278)[2].tab = (interface____itab *)&string___String_type;
  (*local_278)[2].data = pvVar7;
  args_00.len = 3;
  args_00.array = (interface___ *)local_278;
  args_00.cap = 3;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  local_198 = (internal_abi_Type *)local_220->Code;
  piStack_190 = (internal_abi_Type *)(local_220->ErrMsg).str;
  local_188 = (runtime_mapextra *)(local_220->ErrMsg).len;
  local_180 = (internal_abi_Type *)(local_220->Input).str;
  prStack_178 = (runtime_mapextra *)(local_220->Input).len;
  local_170 = (internal_abi_Type *)(local_220->Result).Answer.str;
  prStack_168 = (runtime_mapextra *)(local_220->Result).Answer.len;
  prStack_210 = local_2a0;
  local_218 = (internal_abi_Type *)peVar9;
  (*(context_CancelFunc_F *)local_10->Size_)(_context_00);
  iVar32 = (int)local_218;
  iVar35 = (int)prStack_210;
  auVar68 = CONCAT88(iVar32,iVar35);
  pcVar13 = (char *)local_188;
  iVar23 = (int)local_180;
  auVar56 = CONCAT88(pcVar13,iVar23);
  pcVar29 = (char *)prStack_168;
  auVar65 = CONCAT816(pcVar29,auVar68);
  pcVar20 = (char *)prStack_178;
  iVar26 = (int)local_170;
  auVar62 = CONCAT88(pcVar20,iVar26);
  iVar17 = (int)piStack_190;
  auVar53 = CONCAT816(iVar17,auVar56);
  ~r2_return_result_alias = 0x27b7;
  peVar10 = (error_itab *)local_198;
  auVar51 = CONCAT88(~r2_return_result_alias,peVar10);
  auVar59 = CONCAT1624(auVar62,auVar65);
  auVar49 = CONCAT1624(auVar51,auVar53);
  mVar47 = (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult_error_int__x86_64
            )CONCAT4040(auVar49,auVar59);
  return mVar47;
}

