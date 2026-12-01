// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).Check  (FUNC-0xd47ac0, entry 0xd47ac0)


/* WARNING: Removing unreachable block (ram,0x00d48574) */
/* WARNING: Removing unreachable block (ram,0x00d48737) */
/* WARNING: Removing unreachable block (ram,0x00d483ce) */
/* WARNING: Removing unreachable block (ram,0x00d4830f) */
/* WARNING: Removing unreachable block (ram,0x00d48073) */
/* WARNING: Removing unreachable block (ram,0x00d47fb3) */
/* WARNING: Removing unreachable block (ram,0x00d47ecd) */
/* WARNING: Removing unreachable block (ram,0x00d47de7) */
/* WARNING: Removing unreachable block (ram,0x00d47d28) */
/* WARNING: Removing unreachable block (ram,0x00d47c73) */
/* WARNING: Removing unreachable block (ram,0x00d47c3a) */
/* WARNING: Removing unreachable block (ram,0x00d47cef) */
/* WARNING: Removing unreachable block (ram,0x00d47da3) */
/* WARNING: Removing unreachable block (ram,0x00d47e89) */
/* WARNING: Removing unreachable block (ram,0x00d47f7a) */
/* WARNING: Removing unreachable block (ram,0x00d4803a) */
/* WARNING: Removing unreachable block (ram,0x00d4824d) */
/* WARNING: Removing unreachable block (ram,0x00d4834c) */
/* WARNING: Removing unreachable block (ram,0x00d484c4) */
/* WARNING: Removing unreachable block (ram,0x00d48779) */
/* WARNING: Removing unreachable block (ram,0x00d485b6) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).Check(app/internal/web/repository/api_repo/sensitive_word_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string word, string source, bool ~r0,
   bool ~r0, string ~r1, string ~r1, error ~r2, error ~r2, int ~r3, int ~r3)
   Golang function info: {@address 021c9fb8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:251
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).Check(8, struct? {8, 8}, struct?
   {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) Check(core.Context, string, string) (bool,
   string, error, int)
   Golang method in type {@address 01058d00 *sensitive_word_repo.repo} */

multireturn_bool_string_error_int_
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo___repo__Check
          (app_internal_web_repository_api_repo_sensitive_word_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,string param_4)

{
  undefined1 auVar1 [41];
  undefined1 auVar2 [41];
  void *pvVar3;
  uint32 uVar4;
  undefined8 *puVar5;
  string *psVar6;
  time_Duration timeout;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar7;
  unsafe_Pointer pvVar8;
  context_CancelFunc *_context;
  error_itab *peVar9;
  context_CancelFunc *_context_00;
  uint uVar10;
  uint uVar11;
  int iVar12;
  int iVar13;
  int *piVar14;
  int dstLen;
  bool bVar15;
  internal_abi_Type *piVar16;
  runtime_mapextra *prVar17;
  string sVar18;
  string sVar19;
  string format;
  context_Context parent;
  string s;
  string s_00;
  string val;
  string val_00;
  error eVar20;
  string val_01;
  string val_02;
  __string _Var21;
  multireturn_context_Context_context_CancelFunc___ mVar22;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var23;
  __byte data;
  multireturn___uint8_error_ mVar24;
  string a1;
  any v;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string scene;
  string rawurl;
  string s_06;
  string s_07;
  multireturn_bool_string_error_int_ mVar25;
  __any a;
  __interface___ args;
  __interface___ args_00;
  string method;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string param_4_spill;
  int local_2a0;
  uint local_298;
  uint local_290;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_288;
  uint8 *local_280;
  uint8 *local_278;
  uint8 *local_270;
  net_http_Header local_268;
  net_http_Header local_260;
  void *local_258;
  void *local_250;
  uint8 *local_248;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_240;
  interface___ (*local_238) [3];
  interface___ (*local_230) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_228;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_220;
  string (*local_218) [1];
  string (*local_210) [1];
  char *local_208;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_200;
  undefined8 *local_1f8;
  undefined8 *local_1f0;
  undefined8 *local_1e8;
  undefined8 *local_1e0;
  undefined8 *local_1d8;
  undefined8 *local_1d0;
  app_internal_web_repository_api_repo_sensitive_word_repo_UniResult *local_1c8;
  internal_abi_Type *local_1c0;
  runtime_mapextra *prStack_1b8;
  internal_abi_Type *local_1b0;
  runtime_mapextra *prStack_1a8;
  internal_abi_Type *local_1a0;
  runtime_mapextra *prStack_198;
  undefined1 local_190 [12];
  uint32 uStack_184;
  internal_abi_Type *local_180;
  runtime_mapextra *prStack_178;
  internal_abi_Type *local_170;
  runtime_mapextra *prStack_168;
  undefined1 local_160 [336];
  internal_abi_Type *local_10;
  
                    /* Unresolved local var: net/url.Values qs@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/sensitive_word_repo.UniResult *
                       &result@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: bool isHit@[???]
                       Unresolved local var: string stg@[???]
                       Unresolved local var: string addr@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???] */
  piVar14 = (int *)param_4.str;
  piVar16 = (internal_abi_Type *)0x0;
  prVar17 = (runtime_mapextra *)0x0;
  while (&local_2a0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_1c0 = piVar16;
  prStack_1b8 = prVar17;
  local_1b0 = piVar16;
  prStack_1a8 = prVar17;
  local_10 = piVar16;
  if (((param_4.len == 6) && ((sdword)*piVar14 == 0x77736e61)) &&
     (*(short *)((int)piVar14 + 4) == 0x7265)) {
    param_3 = (string)app_internal_web_repository_api_repo_sensitive_word_repo_getShortAnswer
                                ((string)param_3);
  }
  iVar13 = param_3.len;
  local_278 = (uint8 *)param_3.str;
  local_190._0_8_ = piVar16;
  unique0x1000133e = prVar17;
  local_180 = piVar16;
  prStack_178 = prVar17;
  local_170 = piVar16;
  prStack_168 = prVar17;
  runtime::runtime_duffzero_00474334(local_190);
  local_180 = (internal_abi_Type *)local_160;
  uVar4 = runtime::runtime_fastrand();
  uStack_184 = uVar4;
  sVar19.len = 3;
  sVar19.str = "src";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,sVar19);
  uVar11 = puVar5[1] + 1;
  psVar6 = (string *)*puVar5;
  if ((uint)puVar5[2] < uVar11) {
    local_1d0 = puVar5;
    _Var21 = runtime::runtime_growslice(psVar6,uVar11,puVar5[2],1,&string___String_type);
    uVar11 = _Var21.len;
    psVar6 = _Var21.array;
    local_1d0[2] = _Var21.cap;
    *local_1d0 = psVar6;
    puVar5 = local_1d0;
  }
  puVar5[1] = uVar11;
  psVar6[uVar11 - 1].len = 7;
  psVar6[uVar11 - 1].str = &DAT_010f469f;
  s_01.len = 3;
  s_01.str = "stg";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_01);
  uVar11 = puVar5[1] + 1;
  psVar6 = (string *)*puVar5;
  if ((uint)puVar5[2] < uVar11) {
    local_1d8 = puVar5;
    _Var21 = runtime::runtime_growslice(psVar6,uVar11,puVar5[2],1,&string___String_type);
    uVar11 = _Var21.len;
    psVar6 = _Var21.array;
    local_1d8[2] = _Var21.cap;
    *local_1d8 = psVar6;
    puVar5 = local_1d8;
  }
  puVar5[1] = uVar11;
  psVar6[uVar11 - 1].len = 0xb;
  psVar6[uVar11 - 1].str = &DAT_010f9719;
  s_02.len = 7;
  s_02.str = "content";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_02);
  uVar11 = puVar5[1] + 1;
  psVar6 = (string *)*puVar5;
  if ((uint)puVar5[2] < uVar11) {
    local_1e0 = puVar5;
    _Var21 = runtime::runtime_growslice(psVar6,uVar11,puVar5[2],1,&string___String_type);
    uVar11 = _Var21.len;
    psVar6 = _Var21.array;
    local_1e0[2] = _Var21.cap;
    *local_1e0 = psVar6;
    puVar5 = local_1e0;
  }
  puVar5[1] = uVar11;
  psVar6[uVar11 - 1].len = iVar13;
  psVar6[uVar11 - 1].str = (char *)local_278;
  sVar18 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_280 = sVar18.str;
  s_03.len = 8;
  s_03.str = "trace_id";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_03);
  uVar11 = puVar5[1] + 1;
  psVar6 = (string *)*puVar5;
  if ((uint)puVar5[2] < uVar11) {
    local_1e8 = puVar5;
    _Var21 = runtime::runtime_growslice(psVar6,uVar11,puVar5[2],1,&string___String_type);
    uVar11 = _Var21.len;
    psVar6 = _Var21.array;
    local_1e8[2] = _Var21.cap;
    *local_1e8 = psVar6;
    puVar5 = local_1e8;
  }
  puVar5[1] = uVar11;
  psVar6[uVar11 - 1].len = sVar18.len;
  psVar6[uVar11 - 1].str = (char *)local_280;
  if ((param_4.len == 8) && (*piVar14 == 0x6e6f697473657571)) {
    s_04.len = 5;
    s_04.str = "src_j";
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_04);
    uVar11 = puVar5[1] + 1;
    psVar6 = (string *)*puVar5;
    if ((uint)puVar5[2] < uVar11) {
      local_1f0 = puVar5;
      _Var21 = runtime::runtime_growslice(psVar6,uVar11,puVar5[2],1,&string___String_type);
      uVar11 = _Var21.len;
      psVar6 = _Var21.array;
      local_1f0[2] = _Var21.cap;
      *local_1f0 = psVar6;
      puVar5 = local_1f0;
    }
    puVar5[1] = uVar11;
    psVar6[uVar11 - 1].len = 9;
    psVar6[uVar11 - 1].str = "tpg_api_1";
  }
  else {
    s_05.len = 5;
    s_05.str = "src_j";
    puVar5 = runtime::runtime_mapassign_faststr
                       (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_05);
    uVar11 = puVar5[1] + 1;
    psVar6 = (string *)*puVar5;
    if ((uint)puVar5[2] < uVar11) {
      local_1f8 = puVar5;
      _Var21 = runtime::runtime_growslice(psVar6,uVar11,puVar5[2],1,&string___String_type);
      uVar11 = _Var21.len;
      psVar6 = _Var21.array;
      local_1f8[2] = _Var21.cap;
      *local_1f8 = psVar6;
      puVar5 = local_1f8;
    }
    puVar5[1] = uVar11;
    psVar6[uVar11 - 1].len = 9;
    psVar6[uVar11 - 1].str = &DAT_010f703d;
  }
  scene.len = 0x10;
  scene.str = (uint8 *)"sensitive_result";
  sVar18 = app_internal_web_repository_api_repo_sensitive_word_repo_getUniSensitiveDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,scene);
  a1.len = 0x14;
  a1.str = "/v1/moderations/text";
  local_1a0 = piVar16;
  prStack_198 = prVar17;
  sVar19 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar18,a1);
  prStack_198 = runtime::runtime_convTstring(sVar19);
  local_1a0 = &string___String_type;
  format.len = 2;
  format.str = "%s";
  a.len = 1;
  a.array = (any *)&local_1a0;
  a.cap = 1;
  sVar19 = fmt::fmt_Sprintf(format,a);
  local_2a0 = sVar19.len;
  local_248 = (uint8 *)sVar19.str;
  sVar18.len = 0x10;
  sVar18.str = (uint8 *)"sensitive_result";
  timeout = app_internal_web_repository_api_repo_sensitive_word_repo_getTimeout(sVar18);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar22 = context::context_WithTimeout(parent,timeout);
  local_10 = (internal_abi_Type *)mVar22.~r1;
  rawurl.len = local_2a0;
  rawurl.str = local_248;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_200 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar22.~r0,rawurl,method);
  sVar19 = net/url::net_url_Values_Encode((net_url_Values)local_190);
  runtime::runtime_convTstring(sVar19);
  local_288 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_200);
  local_260 = local_288->req->Header;
  s.len = 7;
  s.str = &DAT_010f46a6;
  sVar19 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_290 = sVar19.len;
  local_208 = sVar19.str;
  local_210 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_210)[0].len = 0x35;
  (*local_210)[0].str = &DAT_0112c303;
  s_06.len = local_290;
  s_06.str = local_208;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_260,
                      s_06);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_210;
  local_268 = local_288->req->Header;
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar19 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_290 = sVar19.len;
  local_208 = sVar19.str;
  local_218 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_218)[0].len = 0x21;
  (*local_218)[0].str = "application/x-www-form-urlencoded";
  s_07.len = local_290;
  s_07.str = local_208;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_268,
                      s_07);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_218;
  pvVar3 = net_http_DefaultTransport.data;
  (local_288->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_288->setting).Transport.data = pvVar3;
  local_240 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_220 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_220->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar7 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar7->Api).len = 0x14;
  (paVar7->Api).str = "/v1/moderations/text";
  (paVar7->Module).len = 0x10;
  (paVar7->Module).str = "sensitive_result";
  local_220->R = paVar7;
  local_240 = local_220;
  local_290 = (local_288->setting).FilterChains.len;
  local_298 = local_290 + 1;
  uVar11 = (local_288->setting).FilterChains.cap;
  local_228 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_288->setting).FilterChains.array;
  if (uVar11 < local_298) {
    _Var23 = runtime::runtime_growslice
                       (local_228,local_298,uVar11,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar11 = _Var23.cap;
    local_298 = _Var23.len;
    local_228 = _Var23.array;
  }
  iVar12 = local_290 - uVar11;
  dstLen = local_298 - local_290;
  uVar10 = local_290 << 3;
  local_290 = uVar11;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_228 + (uVar10 & iVar12 >> 0x3f)),dstLen,&local_240,1);
  (local_288->setting).FilterChains.len = local_298;
  (local_288->setting).FilterChains.cap = local_290;
  (local_288->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_228;
  mVar24 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_288);
  local_250 = mVar24.~r1.data;
  peVar9 = mVar24.~r1.tab;
  data.cap = mVar24.~r0.cap;
  data.len = mVar24.~r0.len;
  local_270 = mVar24.~r0.array;
  if (peVar9 != (error_itab *)0x0) {
    sVar19 = (*peVar9->Error)(local_250);
    local_290 = sVar19.len;
    local_208 = sVar19.str;
    local_230 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_230)[0].tab = (interface____itab *)&string___String_type;
    (*local_230)[0].data = &gostr_get_sensitive_word_api_err;
    val.len = local_290;
    val.str = local_208;
    pvVar8 = runtime::runtime_convTstring(val);
    (*local_230)[1].tab = (interface____itab *)&string___String_type;
    (*local_230)[1].data = pvVar8;
    val_00.len = iVar13;
    val_00.str = (char *)local_278;
    pvVar8 = runtime::runtime_convTstring(val_00);
    (*local_230)[2].tab = (interface____itab *)&string___String_type;
    (*local_230)[2].data = pvVar8;
    args.len = 3;
    args.array = (interface___ *)local_230;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    prStack_1b8 = local_250;
    local_1c0 = (internal_abi_Type *)peVar9;
    local_1b0 = piVar16;
    prStack_1a8 = prVar17;
    (*(context_CancelFunc_F *)local_10->Size_)(_context);
    auVar1._24_8_ = prStack_1b8;
    auVar1._16_8_ = local_1c0;
    auVar1._8_8_ = prStack_1a8;
    auVar1._0_8_ = local_1b0;
    auVar1._32_8_ = 0x27b0;
    auVar1[0x28] = 0;
    return (multireturn_bool_string_error_int_)(auVar1 << 8);
  }
                    /* Unresolved local var: error err@[???] */
  local_1c8 = runtime::runtime_newobject
                        (&app_internal_web_repository_api_repo_sensitive_word_repo_UniResult___Struct_type
                          .Type);
  data.array = local_270;
  v.data = local_1c8;
  v.tab = (interface____itab *)
          &_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult___Pointer_type;
  eVar20 = encoding/json::encoding_json_Unmarshal(data,v);
  local_258 = eVar20.data;
  peVar9 = eVar20.tab;
  if (peVar9 != (error_itab *)0x0) {
    sVar19 = (*peVar9->Error)(local_258);
    local_290 = sVar19.len;
    local_208 = sVar19.str;
    local_238 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_238)[0].tab = (interface____itab *)&string___String_type;
    (*local_238)[0].data = &gostr_unmarshal_sensitive_response_err;
    val_01.len = local_290;
    val_01.str = local_208;
    pvVar8 = runtime::runtime_convTstring(val_01);
    (*local_238)[1].tab = (interface____itab *)&string___String_type;
    (*local_238)[1].data = pvVar8;
    val_02.len = iVar13;
    val_02.str = (char *)local_278;
    pvVar8 = runtime::runtime_convTstring(val_02);
    (*local_238)[2].tab = (interface____itab *)&string___String_type;
    (*local_238)[2].data = pvVar8;
    args_00.len = 3;
    args_00.array = (interface___ *)local_238;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    prStack_1b8 = local_258;
    local_1c0 = (internal_abi_Type *)peVar9;
    local_1b0 = piVar16;
    prStack_1a8 = prVar17;
    (*(context_CancelFunc_F *)local_10->Size_)(_context_00);
    auVar2._24_8_ = prStack_1b8;
    auVar2._16_8_ = local_1c0;
    auVar2._8_8_ = prStack_1a8;
    auVar2._0_8_ = local_1b0;
    auVar2._32_8_ = 0x27b1;
    auVar2[0x28] = 0;
    return (multireturn_bool_string_error_int_)(auVar2 << 8);
  }
  sVar19 = strings::strings_ToUpper((local_1c8->Result).Suggest);
  if (sVar19.len == 4) {
    bVar15 = *(sdword *)sVar19.str != 0x53534150;
  }
  else {
    bVar15 = true;
  }
  local_1c0 = piVar16;
  prStack_1b8 = prVar17;
  local_1b0 = piVar16;
  prStack_1a8 = prVar17;
  (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
  mVar25.~r2.data = prStack_1b8;
  mVar25.~r2.tab = (error_itab *)local_1c0;
  mVar25.~r1.str = (char *)local_1b0;
  mVar25.~r0 = bVar15;
  mVar25.~r1.len = (int)prStack_1a8;
  mVar25.~r3 = 0;
  return mVar25;
}

