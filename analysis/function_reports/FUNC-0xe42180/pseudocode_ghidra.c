// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.(*repo).GetResult  (FUNC-0xe42180, entry 0xe42180)


/* WARNING: Removing unreachable block (ram,0x00e42796) */
/* WARNING: Removing unreachable block (ram,0x00e42957) */
/* WARNING: Removing unreachable block (ram,0x00e42600) */
/* WARNING: Removing unreachable block (ram,0x00e42550) */
/* WARNING: Removing unreachable block (ram,0x00e423dc) */
/* WARNING: Removing unreachable block (ram,0x00e42322) */
/* WARNING: Removing unreachable block (ram,0x00e422da) */
/* WARNING: Removing unreachable block (ram,0x00e423a3) */
/* WARNING: Removing unreachable block (ram,0x00e424e9) */
/* WARNING: Removing unreachable block (ram,0x00e425c2) */
/* WARNING: Removing unreachable block (ram,0x00e426ec) */
/* WARNING: Removing unreachable block (ram,0x00e429a2) */
/* WARNING: Removing unreachable block (ram,0x00e427d8) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/browser_result_repo.(*repo).GetResult(app/internal/web/repository/api_repo/browser_result_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string queryUrl, string ~r0, string
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021f0888 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:54
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/browser_result_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string) (string, error,
   int)
   Golang method in type {@address 00faa120 *browser_result_repo.repo} */

multireturn_string_error_int_
app/internal/web/repository/api_repo/browser_result_repo::
app_internal_web_repository_api_repo_browser_result_repo___repo__GetResult
          (app_internal_web_repository_api_repo_browser_result_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  int iVar1;
  string html;
  string rstUrl;
  void *pvVar2;
  uint32 uVar3;
  undefined8 *puVar4;
  string *psVar5;
  time_Duration timeout;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar6;
  unsafe_Pointer pvVar7;
  uint oldCap;
  uint uVar8;
  error_itab *peVar9;
  unsafe_Pointer pvVar10;
  runtime_mapextra *prVar11;
  string sVar12;
  string sVar13;
  context_Context parent;
  string sVar14;
  string s;
  string val;
  error err;
  error eVar15;
  string val_00;
  error err_00;
  __string _Var16;
  multireturn_context_Context_context_CancelFunc___ mVar17;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var18;
  __byte data;
  multireturn___uint8_error_ mVar19;
  multireturn_string_error_int_ mVar20;
  multireturn_string_error_int_ mVar21;
  multireturn_string_error_int_ mVar22;
  multireturn_string_error_int_ mVar23;
  any v;
  string s_00;
  string s_01;
  string rawurl;
  string s_02;
  string message;
  string message_00;
  string method;
  __interface___ args;
  __interface___ args_00;
  app_internal_web_repository_api_repo_browser_result_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_230;
  uint8 *local_228;
  net_http_Header local_220;
  void *local_218;
  uint8 *local_210;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_208;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_200;
  interface___ (*local_1f8) [3];
  interface___ (*local_1f0) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_1e8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_1e0;
  string (*local_1d8) [1];
  char *local_1d0;
  undefined8 *local_1c8;
  undefined8 *local_1c0;
  app_internal_web_repository_api_repo_browser_result_repo_browser_result_entity_BrowserResponse
  *local_1b8;
  error local_1b0;
  context_CancelFunc *local_1a0;
  runtime_mapextra *prStack_198;
  undefined1 local_190 [12];
  uint32 uStack_184;
  undefined1 *local_180;
  runtime_mapextra *prStack_178;
  unsafe_Pointer local_170;
  runtime_mapextra *prStack_168;
  undefined1 local_160 [336];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: net/url.Values param@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity.BrowserResponse
                       * &response@[???]
                       Unresolved local var: string rst@[???]
                       Unresolved local var: string browserResultUrl@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string html@[???]
                       Unresolved local var: string rstUrl@[???] */
  pvVar10 = (unsafe_Pointer)0x0;
  prVar11 = (runtime_mapextra *)0x0;
  while (&local_230 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_1b0.data = prVar11;
  local_1b0.tab = pvVar10;
  local_1a0 = pvVar10;
  prStack_198 = prVar11;
  local_10 = pvVar10;
  sVar12 = app_internal_web_repository_api_repo_browser_result_repo_getDomain();
  sVar14.len = 0x10;
  sVar14.str = "/common_download";
  sVar13 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar12,sVar14);
  local_210 = (uint8 *)sVar13.str;
  local_190._0_8_ = pvVar10;
  unique0x10000d65 = prVar11;
  local_180 = pvVar10;
  prStack_178 = prVar11;
  local_170 = pvVar10;
  prStack_168 = prVar11;
  runtime::runtime_duffzero_00474334(local_190);
  local_180 = local_160;
  uVar3 = runtime::runtime_fastrand();
  uStack_184 = uVar3;
  s_00.len = 3;
  s_00.str = "url";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_00);
  uVar8 = puVar4[1] + 1;
  psVar5 = (string *)*puVar4;
  if ((uint)puVar4[2] < uVar8) {
    local_1c0 = puVar4;
    _Var16 = runtime::runtime_growslice(psVar5,uVar8,puVar4[2],1,&string___String_type);
    uVar8 = _Var16.len;
    psVar5 = _Var16.array;
    local_1c0[2] = _Var16.cap;
    *local_1c0 = psVar5;
    puVar4 = local_1c0;
  }
  puVar4[1] = uVar8;
  psVar5[uVar8 - 1].len = param_3.len;
  psVar5[uVar8 - 1].str = param_3.str;
  s_01.len = 5;
  s_01.str = "proxy";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_190,s_01);
  uVar8 = puVar4[1] + 1;
  psVar5 = (string *)*puVar4;
  if ((uint)puVar4[2] < uVar8) {
    local_1c8 = puVar4;
    _Var16 = runtime::runtime_growslice(psVar5,uVar8,puVar4[2],1,&string___String_type);
    uVar8 = _Var16.len;
    psVar5 = _Var16.array;
    local_1c8[2] = _Var16.cap;
    *local_1c8 = psVar5;
    puVar4 = local_1c8;
  }
  puVar4[1] = uVar8;
  psVar5[uVar8 - 1].len = 1;
  psVar5[uVar8 - 1].str = "1";
  sVar12.len = 0xe;
  sVar12.str = (uint8 *)"browser_result";
  timeout = app_internal_web_repository_api_repo_browser_result_repo_getTimeout(sVar12);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar17 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar17.~r1;
  rawurl.len = sVar13.len;
  rawurl.str = local_210;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_208 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar17.~r0,rawurl,method);
  local_220 = local_208->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_1d0 = sVar14.str;
  local_1d8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_1d8)[0].len = 0x21;
  (*local_1d8)[0].str = "application/x-www-form-urlencoded";
  s_02.len = sVar14.len;
  s_02.str = local_1d0;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_220,
                      s_02);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_1d8;
  sVar14 = net/url::net_url_Values_Encode((net_url_Values)local_190);
  runtime::runtime_convTstring(sVar14);
  local_230 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_208);
  (local_230->setting).Retries = 1;
  pvVar2 = net_http_DefaultTransport.data;
  (local_230->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_230->setting).Transport.data = pvVar2;
  local_200 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_1e0 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_1e0->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar6 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar6->Api).len = sVar13.len;
  (paVar6->Api).str = (char *)local_210;
  (paVar6->Module).len = 0xe;
  (paVar6->Module).str = "browser_result";
  local_1e0->R = paVar6;
  local_200 = local_1e0;
  iVar1 = (local_230->setting).FilterChains.len;
  uVar8 = iVar1 + 1;
  oldCap = (local_230->setting).FilterChains.cap;
  local_1e8 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_230->setting).FilterChains.array;
  if (oldCap < uVar8) {
    _Var18 = runtime::runtime_growslice
                       (local_1e8,uVar8,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var18.cap;
    uVar8 = _Var18.len;
    local_1e8 = _Var18.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_1e8 + (iVar1 << 3 & (int)(iVar1 - oldCap) >> 0x3f)),
             uVar8 - iVar1,&local_200,1);
  (local_230->setting).FilterChains.len = uVar8;
  (local_230->setting).FilterChains.cap = oldCap;
  (local_230->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_1e8;
  mVar19 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_230);
  local_218 = mVar19.~r1.data;
  peVar9 = mVar19.~r1.tab;
  data.cap = mVar19.~r0.cap;
  data.len = mVar19.~r0.len;
  local_228 = mVar19.~r0.array;
  if (peVar9 != (error_itab *)0x0) {
    sVar14 = (*peVar9->Error)(local_218);
    val.len = sVar14.len;
    local_1d0 = sVar14.str;
    local_1f0 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_1f0)[0].tab = (interface____itab *)&string___String_type;
    (*local_1f0)[0].data = &gostr_get_browser_result_api_err;
    val.str = local_1d0;
    pvVar7 = runtime::runtime_convTstring(val);
    (*local_1f0)[1].tab = (interface____itab *)&string___String_type;
    (*local_1f0)[1].data = pvVar7;
    sVar13.str = (char *)local_210;
    pvVar7 = runtime::runtime_convTstring(sVar13);
    (*local_1f0)[2].tab = (interface____itab *)&string___String_type;
    (*local_1f0)[2].data = pvVar7;
    args.len = 3;
    args.array = (interface___ *)local_1f0;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_218;
    err.tab = (runtime_itab *)peVar9;
    message.len = 0x1a;
    message.str = (uint8 *)"get browser result api err";
    local_1b0 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_1a0 = pvVar10;
    prStack_198 = prVar11;
    (*local_10->F)((context_CancelFunc *)local_1b0.tab);
    mVar20.~r0.len = (int)prStack_198;
    mVar20.~r0.str = (char *)local_1a0;
    mVar20.~r1.tab = (error_itab *)local_1b0.tab;
    mVar20.~r2 = 0x277d;
    mVar20.~r1.data = local_1b0.data;
    return mVar20;
  }
  local_1b8 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity
                          ::
                          app_internal_web_repository_api_repo_browser_result_repo_browser_result_entity_BrowserResponse___Struct_type
                          .Type);
  data.array = local_228;
  v.data = local_1b8;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity::
           _app_internal_web_repository_api_repo_browser_result_repo_browser_result_entity_BrowserResponse___Pointer_type
  ;
  eVar15 = encoding/json::encoding_json_Unmarshal(data,v);
  local_218 = eVar15.data;
  err_00.tab = eVar15.tab;
  if (err_00.tab == (error_itab *)0x0) {
    html.str = (uint8 *)(local_1b8->Data).Html.str;
    html.len = (local_1b8->Data).Html.len;
    rstUrl.str = (uint8 *)(local_1b8->Data).Url.str;
    rstUrl.len = (local_1b8->Data).Url.len;
    mVar22 = app_internal_web_repository_api_repo_browser_result_repo_trimHtml
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,html,rstUrl);
    prStack_198 = mVar22.~r0.len;
    local_1a0 = mVar22.~r0.str;
    local_1b0.tab = pvVar10;
    local_1b0.data = prVar11;
    (*local_10->F)(local_1a0);
    mVar23.~r0.len = (int)prStack_198;
    mVar23.~r0.str = (char *)local_1a0;
    mVar23.~r1.tab = (error_itab *)local_1b0.tab;
    mVar23.~r1.data = local_1b0.data;
    mVar23.~r2 = 0;
    return mVar23;
  }
  sVar13 = (*(err_00.tab)->Error)(local_218);
  val_00.len = sVar13.len;
  local_1d0 = sVar13.str;
  local_1f8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  (*local_1f8)[0].tab = (interface____itab *)&string___String_type;
  (*local_1f8)[0].data = &gostr_unmarshal_browser_result_respons;
  val_00.str = local_1d0;
  pvVar7 = runtime::runtime_convTstring(val_00);
  (*local_1f8)[1].tab = (interface____itab *)&string___String_type;
  (*local_1f8)[1].data = pvVar7;
  sVar13 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_228,data.len);
  pvVar7 = runtime::runtime_convTstring(sVar13);
  (*local_1f8)[2].tab = (interface____itab *)&string___String_type;
  (*local_1f8)[2].data = pvVar7;
  args_00.len = 3;
  args_00.array = (interface___ *)local_1f8;
  args_00.cap = 3;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  err_00.data = local_218;
  message_00.len = 0x25;
  message_00.str = (uint8 *)"unmarshal browser result response err";
  local_1b0 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_00);
  local_1a0 = pvVar10;
  prStack_198 = prVar11;
  (*local_10->F)((context_CancelFunc *)local_1b0.tab);
  mVar21.~r0.len = (int)prStack_198;
  mVar21.~r0.str = (char *)local_1a0;
  mVar21.~r1.tab = (error_itab *)local_1b0.tab;
  mVar21.~r2 = 0x279a;
  mVar21.~r1.data = local_1b0.data;
  return mVar21;
}

