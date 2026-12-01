// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/push_to_pingce_repo::app/internal/web/repository/api_repo/push_to_pingce_repo.(*repo).PushToPingCe  (FUNC-0xd42660, entry 0xd42660)


/* WARNING: Removing unreachable block (ram,0x00d43519) */
/* WARNING: Removing unreachable block (ram,0x00d43316) */
/* WARNING: Removing unreachable block (ram,0x00d431e4) */
/* WARNING: Removing unreachable block (ram,0x00d430ad) */
/* WARNING: Removing unreachable block (ram,0x00d42f1a) */
/* WARNING: Removing unreachable block (ram,0x00d42e22) */
/* WARNING: Removing unreachable block (ram,0x00d42d3a) */
/* WARNING: Removing unreachable block (ram,0x00d42c4f) */
/* WARNING: Removing unreachable block (ram,0x00d42b69) */
/* WARNING: Removing unreachable block (ram,0x00d42a80) */
/* WARNING: Removing unreachable block (ram,0x00d4294f) */
/* WARNING: Removing unreachable block (ram,0x00d4289a) */
/* WARNING: Removing unreachable block (ram,0x00d428d3) */
/* WARNING: Removing unreachable block (ram,0x00d42996) */
/* WARNING: Removing unreachable block (ram,0x00d42ac4) */
/* WARNING: Removing unreachable block (ram,0x00d42bad) */
/* WARNING: Removing unreachable block (ram,0x00d42c93) */
/* WARNING: Removing unreachable block (ram,0x00d42d80) */
/* WARNING: Removing unreachable block (ram,0x00d42e66) */
/* WARNING: Removing unreachable block (ram,0x00d42f62) */
/* WARNING: Removing unreachable block (ram,0x00d4316f) */
/* WARNING: Removing unreachable block (ram,0x00d43220) */
/* WARNING: Removing unreachable block (ram,0x00d43750) */
/* WARNING: Removing unreachable block (ram,0x00d433c2) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/push_to_pingce_repo.(*repo).PushToPingCe(app/internal/web/repository/api_repo/push_to_pingce_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string source2,
   app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity.PushToPingCeResponse
   ~r0, 
   app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity.PushToPingCeResponse
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c92e8 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/push_to_pingce_repo/repo_result.go:52
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/push_to_pingce_repo.(*repo).PushToPingCe(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) PushToPingCe(core.Context, string)
   (push_to_pingce_entity.PushToPingCeResponse, error, int)
   Golang method in type {@address 00fae420 *push_to_pingce_repo.repo} */

multireturn_app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse_error_int_
 app/internal/web/repository/api_repo/push_to_pingce_repo::
 app_internal_web_repository_api_repo_push_to_pingce_repo___repo__PushToPingCe
           (app_internal_web_repository_api_repo_push_to_pingce_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  uint32 uVar1;
  undefined8 *puVar2;
  string *psVar3;
  time_Duration timeout;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar4;
  unsafe_Pointer pvVar5;
  context_CancelFunc *_context;
  context_CancelFunc *_context_00;
  context_CancelFunc *_context_01;
  context_CancelFunc *_context_02;
  uint uVar6;
  int iVar7;
  int n;
  int dstLen;
  uint uVar8;
  unsafe_Pointer pvVar9;
  runtime_mapextra *prVar10;
  string sVar11;
  string sVar12;
  context_Context parent;
  string s;
  string s_00;
  string val;
  error eVar13;
  __string _Var14;
  time_Time tVar15;
  multireturn_context_Context_context_CancelFunc___ mVar16;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var17;
  multireturn___uint8_error_ mVar18;
  multireturn_app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse_error_int_
  mVar19;
  multireturn_app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse_error_int_
  mVar20;
  multireturn_app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse_error_int_
  mVar21;
  multireturn_app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse_error_int_
  mVar22;
  string a1;
  any v;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  string s_08;
  string rawurl;
  string s_09;
  string s_10;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ _Var23;
  __interface___ _Var24;
  app_internal_web_repository_api_repo_push_to_pingce_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  int local_308;
  int local_300;
  uint local_2f8;
  uint local_2f0;
  char *local_2e8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_2e0;
  uint8 *local_2d8;
  uint8 *local_2d0;
  uint8 *local_2c8;
  uint8 *local_2c0;
  uint8 *local_2b8;
  net_http_Header local_2b0;
  net_http_Header local_2a8;
  uint8 *local_2a0;
  uint8 *local_298;
  interface___ (*local_290) [2];
  interface___ (*local_288) [2];
  interface___ (*local_280) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_278;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_270;
  string (*local_268) [1];
  string (*local_260) [1];
  char *local_258;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_250;
  undefined8 *local_248;
  undefined8 *local_240;
  undefined8 *local_238;
  undefined8 *local_230;
  undefined8 *local_228;
  undefined8 *local_220;
  undefined8 *local_218;
  undefined8 *local_210;
  go_uber_org_zap_SugaredLogger *local_208;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_200;
  app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse
  *local_1f8;
  unsafe_Pointer local_1f0;
  runtime_mapextra *prStack_1e8;
  int local_1e0;
  char *local_1d8;
  runtime_mapextra *prStack_1d0;
  uint local_1c8;
  int local_1c0;
  time_Location *local_1b8;
  internal_abi_Type *local_1b0;
  string *psStack_1a8;
  internal_abi_Type *local_1a0;
  runtime_mapextra *prStack_198;
  undefined1 local_190 [12];
  uint32 uStack_184;
  undefined1 *local_180;
  runtime_mapextra *prStack_178;
  unsafe_Pointer local_170;
  runtime_mapextra *prStack_168;
  undefined1 local_160 [336];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity.PushToPingCeResponse
                       * &response@[???]
                       Unresolved local var: net/url.Values qs@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: string apiKeyPart@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  pvVar9 = (unsafe_Pointer)0x0;
  prVar10 = (runtime_mapextra *)0x0;
  while (&local_308 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_1e0 = 0;
  local_1f0 = pvVar9;
  prStack_1e8 = prVar10;
  local_1d8 = pvVar9;
  prStack_1d0 = prVar10;
  local_10 = pvVar9;
  local_1f8 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity
                          ::
                          app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse___Struct_type
                          .Type);
  (local_1f8->Message).str = (char *)0x0;
  sVar11 = app_internal_web_repository_api_repo_push_to_pingce_repo_getDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  a1.len = 0x28;
  a1.str = "/v1/openapi-pingce/third-pingce-data-add";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar11,a1);
  local_300 = sVar12.len;
  local_298 = (uint8 *)sVar12.str;
  local_208 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_1b0 = &string___String_type;
  psStack_1a8 = &gostr_push_to_pingce_api_;
  sVar12.len = local_300;
  sVar12.str = (char *)local_298;
  local_1a0 = pvVar9;
  prStack_198 = prVar10;
  prStack_198 = runtime::runtime_convTstring(sVar12);
  local_1a0 = &string___String_type;
  _Var23.len = 2;
  _Var23.array = (interface___ *)&local_1b0;
  _Var23.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_208,_Var23);
  local_190._0_8_ = pvVar9;
  unique0x1000183d = prVar10;
  local_180 = pvVar9;
  prStack_178 = prVar10;
  local_170 = pvVar9;
  prStack_168 = prVar10;
  runtime::runtime_duffzero_00474334(local_190);
  local_180 = local_160;
  uVar1 = runtime::runtime_fastrand();
  uStack_184 = uVar1;
  s_01.len = 6;
  s_01.str = "source";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_01);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_210 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_210[2] = _Var14.cap;
    *local_210 = psVar3;
    puVar2 = local_210;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = 1;
  psVar3[uVar6 - 1].str = "2";
  s_02.len = 7;
  s_02.str = "source2";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_02);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_218 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_218[2] = _Var14.cap;
    *local_218 = psVar3;
    puVar2 = local_218;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = param_3.len;
  psVar3[uVar6 - 1].str = param_3.str;
  tVar15 = time::time_Now();
  local_1b8 = tVar15.loc;
  local_1c0 = tVar15.ext;
  local_1c8 = tVar15.wall;
  iVar7 = local_1c0;
  if ((int)local_1c8 < 0) {
    iVar7 = ((local_1c8 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  sVar12 = strconv::strconv_FormatInt(iVar7 + -0xe7791f700,10);
  local_2e8 = sVar12.str;
  s_03.len = 2;
  s_03.str = "ts";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_03);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_220 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_220[2] = _Var14.cap;
    *local_220 = psVar3;
    puVar2 = local_220;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = sVar12.len;
  psVar3[uVar6 - 1].str = local_2e8;
  sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2c0 = sVar11.str;
  s_04.len = 6;
  s_04.str = "prompt";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_04);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_228 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_228[2] = _Var14.cap;
    *local_228 = psVar3;
    puVar2 = local_228;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = sVar11.len;
  psVar3[uVar6 - 1].str = (char *)local_2c0;
  sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ParamUserString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2c8 = sVar11.str;
  s_05.len = 3;
  s_05.str = "qid";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_05);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_230 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_230[2] = _Var14.cap;
    *local_230 = psVar3;
    puVar2 = local_230;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = sVar11.len;
  psVar3[uVar6 - 1].str = (char *)local_2c8;
  sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ModelString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2d0 = sVar11.str;
  s_06.len = 10;
  s_06.str = "model_type";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_06);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_238 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_238[2] = _Var14.cap;
    *local_238 = psVar3;
    puVar2 = local_238;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = sVar11.len;
  psVar3[uVar6 - 1].str = (char *)local_2d0;
  sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionReplyRstString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2d8 = sVar11.str;
  s_07.len = 5;
  s_07.str = "reply";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_07);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_240 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_240[2] = _Var14.cap;
    *local_240 = psVar3;
    puVar2 = local_240;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = sVar11.len;
  psVar3[uVar6 - 1].str = (char *)local_2d8;
  sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_308 = sVar11.len;
  local_2a0 = sVar11.str;
  if (0xf < local_308) {
    local_308 = 0x10;
  }
  s_08.len = 6;
  s_08.str = "apikey";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_08);
  uVar6 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar6) {
    local_248 = puVar2;
    _Var14 = runtime::runtime_growslice(psVar3,uVar6,puVar2[2],1,&string___String_type);
    uVar6 = _Var14.len;
    psVar3 = _Var14.array;
    local_248[2] = _Var14.cap;
    *local_248 = psVar3;
    puVar2 = local_248;
  }
  puVar2[1] = uVar6;
  psVar3[uVar6 - 1].len = local_308;
  psVar3[uVar6 - 1].str = (char *)local_2a0;
  sVar11.len = 0xe;
  sVar11.str = (uint8 *)"push_to_pingce";
  timeout = app_internal_web_repository_api_repo_push_to_pingce_repo_getTimeout(sVar11);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar16 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar16.~r1;
  rawurl.len = local_300;
  rawurl.str = local_298;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_250 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar16.~r0,rawurl,method);
  sVar12 = net/url::net_url_Values_Encode((net_url_Values)local_190);
  runtime::runtime_convTstring(sVar12);
  local_2e0 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_250);
  local_2a8 = local_2e0->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_2f0 = sVar12.len;
  local_258 = sVar12.str;
  local_260 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_260)[0].len = 0x21;
  (*local_260)[0].str = "application/x-www-form-urlencoded";
  s_09.len = local_2f0;
  s_09.str = local_258;
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_2a8,
                      s_09);
  puVar2[1] = 1;
  puVar2[2] = 1;
  *puVar2 = local_260;
  local_2b0 = local_2e0->req->Header;
  s_00.len = 0x12;
  s_00.str = "PingceOpenapiToken";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_2f0 = sVar12.len;
  local_258 = sVar12.str;
  local_268 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_268)[0].len = 0x11;
  (*local_268)[0].str = &DAT_011001d1;
  s_10.len = local_2f0;
  s_10.str = local_258;
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_2b0,
                      s_10);
  puVar2[1] = 1;
  puVar2[2] = 1;
  *puVar2 = local_268;
  local_200 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_270 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_270->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar4 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar4->Api).len = local_300;
  (paVar4->Api).str = (char *)local_298;
  (paVar4->Module).len = 0xe;
  (paVar4->Module).str = "push_to_pingce";
  local_270->R = paVar4;
  local_200 = local_270;
  local_2f0 = (local_2e0->setting).FilterChains.len;
  local_2f8 = local_2f0 + 1;
  uVar6 = (local_2e0->setting).FilterChains.cap;
  local_278 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_2e0->setting).FilterChains.array;
  if (uVar6 < local_2f8) {
    _Var17 = runtime::runtime_growslice
                       (local_278,local_2f8,uVar6,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar6 = _Var17.cap;
    local_2f8 = _Var17.len;
    local_278 = _Var17.array;
  }
  dstLen = local_2f8 - local_2f0;
  iVar7 = local_2f0 - uVar6;
  uVar8 = local_2f0 << 3;
  local_2f0 = uVar6;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_278 + (uVar8 & iVar7 >> 0x3f)),dstLen,&local_200,1);
  (local_2e0->setting).FilterChains.len = local_2f8;
  (local_2e0->setting).FilterChains.cap = local_2f0;
  (local_2e0->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_278;
  mVar18 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_2e0);
  n = mVar18.~r0.len;
  local_2b8 = mVar18.~r0.array;
  if (mVar18.~r1.tab != (error_itab *)0x0) {
    sVar12 = (*(mVar18.~r1.tab)->Error)(mVar18.~r1.data);
    local_2f0 = sVar12.len;
    local_258 = sVar12.str;
    local_280 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_280)[0].tab = (interface____itab *)&string___String_type;
    (*local_280)[0].data = &gostr_push_to_pingce_err_;
    val.len = local_2f0;
    val.str = local_258;
    pvVar5 = runtime::runtime_convTstring(val);
    (*local_280)[1].tab = (interface____itab *)&string___String_type;
    (*local_280)[1].data = pvVar5;
    args.len = 2;
    args.array = (interface___ *)local_280;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    local_1e0 = local_1f8->Errno;
    local_1d8 = (local_1f8->Message).str;
    prStack_1d0 = (runtime_mapextra *)(local_1f8->Message).len;
    local_1f0 = pvVar9;
    prStack_1e8 = prVar10;
    (*local_10->F)(_context);
    mVar19.~r1.data = prStack_1e8;
    mVar19.~r1.tab = local_1f0;
    mVar19.~r0.Message.str = local_1d8;
    mVar19.~r0.Errno = local_1e0;
    mVar19.~r0.Message.len = (int)prStack_1d0;
    mVar19.~r2 = 0;
    return mVar19;
  }
  v.data = local_1f8;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/push_to_pingce_repo/push_to_pingce_entity::
           _app_internal_web_repository_api_repo_push_to_pingce_repo_push_to_pingce_entity_PushToPingCeResponse___Pointer_type
  ;
  eVar13 = encoding/json::encoding_json_Unmarshal((__byte)mVar18.~r0,v);
  if (eVar13.tab != (error_itab *)0x0) {
    local_290 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_290)[0].tab = (interface____itab *)&string___String_type;
    (*local_290)[0].data = &gostr_unmarshal_push_to_pingce_respons;
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_2b8,n);
    pvVar5 = runtime::runtime_convTstring(sVar12);
    (*local_290)[1].tab = (interface____itab *)&string___String_type;
    (*local_290)[1].data = pvVar5;
    args_01.len = 2;
    args_01.array = (interface___ *)local_290;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_1e0 = local_1f8->Errno;
    local_1d8 = (local_1f8->Message).str;
    prStack_1d0 = (runtime_mapextra *)(local_1f8->Message).len;
    local_1f0 = pvVar9;
    prStack_1e8 = prVar10;
    (*local_10->F)(_context_02);
    mVar22.~r1.data = prStack_1e8;
    mVar22.~r1.tab = local_1f0;
    mVar22.~r0.Message.str = local_1d8;
    mVar22.~r0.Errno = local_1e0;
    mVar22.~r0.Message.len = (int)prStack_1d0;
    mVar22.~r2 = 0;
    return mVar22;
  }
  if (local_1f8->Errno == 0) {
    local_208 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_1b0 = &string___String_type;
    psStack_1a8 = &gostr_push_to_pingce_suc;
    local_1a0 = pvVar9;
    prStack_198 = prVar10;
    sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_2b8,n);
    prStack_198 = runtime::runtime_convTstring(sVar12);
    local_1a0 = &string___String_type;
    _Var24.len = 2;
    _Var24.array = (interface___ *)&local_1b0;
    _Var24.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_208,_Var24);
    local_1e0 = local_1f8->Errno;
    local_1d8 = (local_1f8->Message).str;
    prStack_1d0 = (runtime_mapextra *)(local_1f8->Message).len;
    local_1f0 = pvVar9;
    prStack_1e8 = prVar10;
    (*local_10->F)(_context_01);
    mVar21.~r1.data = prStack_1e8;
    mVar21.~r1.tab = local_1f0;
    mVar21.~r0.Message.str = local_1d8;
    mVar21.~r0.Errno = local_1e0;
    mVar21.~r0.Message.len = (int)prStack_1d0;
    mVar21.~r2 = 0;
    return mVar21;
  }
  local_288 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_288)[0].tab = (interface____itab *)&string___String_type;
  (*local_288)[0].data = &gostr_unmarshal_push_to_pingce_respons;
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_2b8,n);
  pvVar5 = runtime::runtime_convTstring(sVar12);
  (*local_288)[1].tab = (interface____itab *)&string___String_type;
  (*local_288)[1].data = pvVar5;
  args_00.len = 2;
  args_00.array = (interface___ *)local_288;
  args_00.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  local_1e0 = local_1f8->Errno;
  local_1d8 = (local_1f8->Message).str;
  prStack_1d0 = (runtime_mapextra *)(local_1f8->Message).len;
  local_1f0 = pvVar9;
  prStack_1e8 = prVar10;
  (*local_10->F)(_context_00);
  mVar20.~r1.data = prStack_1e8;
  mVar20.~r1.tab = local_1f0;
  mVar20.~r0.Message.str = local_1d8;
  mVar20.~r0.Errno = local_1e0;
  mVar20.~r0.Message.len = (int)prStack_1d0;
  mVar20.~r2 = 0;
  return mVar20;
}

