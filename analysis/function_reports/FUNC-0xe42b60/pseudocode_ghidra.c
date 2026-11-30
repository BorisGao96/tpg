// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/browser_result_repo::app/internal/web/repository/api_repo/browser_result_repo.trimHtml  (FUNC-0xe42b60, entry 0xe42b60)


/* WARNING: Removing unreachable block (ram,0x00e43003) */
/* WARNING: Removing unreachable block (ram,0x00e432c6) */
/* WARNING: Removing unreachable block (ram,0x00e42e6e) */
/* WARNING: Removing unreachable block (ram,0x00e42dcf) */
/* WARNING: Removing unreachable block (ram,0x00e42d89) */
/* WARNING: Removing unreachable block (ram,0x00e42e35) */
/* WARNING: Removing unreachable block (ram,0x00e42f58) */
/* WARNING: Removing unreachable block (ram,0x00e4330f) */
/* WARNING: Removing unreachable block (ram,0x00e43045) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/browser_result_repo.trimHtml(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string html, string rstUrl, string ~r0, string ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021f08e0 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/browser_result_repo/repo_result.go:88
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/browser_result_repo.trimHtml(struct? {8, 8}, struct? {8, 8},
   struct? {8, 8}) ??? */

multireturn_string_error_int_
app/internal/web/repository/api_repo/browser_result_repo::
app_internal_web_repository_api_repo_browser_result_repo_trimHtml
          (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,string html,string rstUrl)

{
  int iVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  void *pvVar2;
  unsafe_Pointer pvVar3;
  time_Duration timeout;
  undefined8 *puVar4;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar5;
  uint oldCap;
  uint newLen;
  error_itab *peVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  any v;
  string sVar9;
  string sVar10;
  context_Context parent;
  string val;
  string val_00;
  error err;
  error eVar11;
  string message;
  string val_01;
  error err_00;
  multireturn_context_Context_context_CancelFunc___ mVar12;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var13;
  __byte data;
  __byte _Var14;
  __uint8 _Var15;
  multireturn___byte_error_ mVar16;
  multireturn___uint8_error_ mVar17;
  multireturn_string_error_int_ mVar18;
  multireturn_string_error_int_ mVar19;
  multireturn_string_error_int_ mVar20;
  multireturn_string_error_int_ mVar21;
  string a1;
  any v_00;
  string rawurl;
  string s;
  string message_00;
  string message_01;
  string method;
  __interface___ args;
  __interface___ args_00;
  context_backgroundCtx _autotmp_44;
  void *pvStack0000000000000010;
  string html_spill;
  string rstUrl_spill;
  uint8 *local_c8;
  uint8 *local_c0;
  net_http_Header local_b8;
  void *local_b0;
  uint8 *local_a8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_a0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_98;
  interface___ (*local_90) [3];
  interface___ (*local_88) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_80;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_78;
  string (*local_70) [1];
  char *local_68;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_60;
  app_internal_web_repository_api_repo_browser_result_repo_browser_result_entity_BrowserTrimHtmlResponse
  *local_58;
  error local_50;
  string local_40;
  uint8 *local_30;
  int iStack_28;
  uint8 *local_20;
  int iStack_18;
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity.BrowserTrimHtmlResponse
                       * &response@[???]
                       Unresolved local var: string rst@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: string browserTrimHtmlUrl@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/browser_result_repo.TrimParam.1
                       trimParam@[???] */
  pvStack0000000000000010 = c.data;
  uVar7 = 0;
  uVar8 = 0;
  while (&local_c8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_40.len = uVar8;
  local_40.str = (char *)uVar7;
  local_50.data = (void *)uVar8;
  local_50.tab = (runtime_itab *)uVar7;
  local_30 = html.str;
  iStack_28 = html.len;
  local_20 = rstUrl.str;
  iStack_18 = rstUrl.len;
  local_10 = (context_CancelFunc *)uVar7;
  pvVar3 = runtime::runtime_convT
                     (&app_internal_web_repository_api_repo_browser_result_repo_TrimParam___Struct_type
                       .Type,&local_30);
  v.data = pvVar3;
  v.tab = (interface____itab *)
          &app_internal_web_repository_api_repo_browser_result_repo_TrimParam___Struct_type;
  mVar16 = encoding/json::encoding_json_Marshal(v);
  _Var14.cap = mVar16.~r0.cap;
  _Var14.len = mVar16.~r0.len;
  local_c0 = mVar16.~r0.array;
  sVar9 = app_internal_web_repository_api_repo_browser_result_repo_getDomain();
  a1.len = 0xe;
  a1.str = "/url_mainblock";
  sVar10 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar9,a1);
  val_00.len = sVar10.len;
  local_a8 = (uint8 *)sVar10.str;
  sVar9.len = 0x11;
  sVar9.str = (uint8 *)"browser_trim_html";
  timeout = app_internal_web_repository_api_repo_browser_result_repo_getTimeout(sVar9);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar12 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar12.~r1;
  rawurl.len = val_00.len;
  rawurl.str = local_a8;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_60 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar12.~r0,rawurl,method);
  _Var14.array = local_c0;
  runtime::runtime_convTslice(_Var14);
  local_a0 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_60);
  local_b8 = local_a0->req->Header;
  sVar10.len = 0xc;
  sVar10.str = "Content-Type";
  sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar10);
  local_68 = sVar10.str;
  local_70 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_70)[0].len = 0x10;
  (*local_70)[0].str = "application/json";
  s.len = sVar10.len;
  s.str = local_68;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_b8,s
                     );
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_70;
  (local_a0->setting).Retries = 1;
  pvVar2 = net_http_DefaultTransport.data;
  (local_a0->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_a0->setting).Transport.data = pvVar2;
  local_98 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_78 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_78->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar5 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar5->Api).len = val_00.len;
  (paVar5->Api).str = (char *)local_a8;
  (paVar5->Module).len = 0x11;
  (paVar5->Module).str = "browser_trim_html";
  local_78->R = paVar5;
  local_98 = local_78;
  iVar1 = (local_a0->setting).FilterChains.len;
  newLen = iVar1 + 1;
  oldCap = (local_a0->setting).FilterChains.cap;
  local_80 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_a0->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var13 = runtime::runtime_growslice
                       (local_80,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var13.cap;
    newLen = _Var13.len;
    local_80 = _Var13.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_80 + (iVar1 << 3 & (int)(iVar1 - oldCap) >> 0x3f)),
             newLen - iVar1,&local_98,1);
  (local_a0->setting).FilterChains.len = newLen;
  (local_a0->setting).FilterChains.cap = oldCap;
  (local_a0->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_80;
  mVar17 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_a0);
  local_b0 = mVar17.~r1.data;
  peVar6 = mVar17.~r1.tab;
  data.cap = mVar17.~r0.cap;
  data.len = mVar17.~r0.len;
  local_c8 = mVar17.~r0.array;
  if (peVar6 != (error_itab *)0x0) {
    sVar10 = (*peVar6->Error)(local_b0);
    val.len = sVar10.len;
    local_68 = sVar10.str;
    local_88 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_88)[0].tab = (interface____itab *)&string___String_type;
    (*local_88)[0].data = &gostr_get_browser_trim_html_api_err;
    val.str = local_68;
    pvVar3 = runtime::runtime_convTstring(val);
    (*local_88)[1].tab = (interface____itab *)&string___String_type;
    (*local_88)[1].data = pvVar3;
    val_00.str = (char *)local_a8;
    pvVar3 = runtime::runtime_convTstring(val_00);
    (*local_88)[2].tab = (interface____itab *)&string___String_type;
    (*local_88)[2].data = pvVar3;
    c_00.data = pvStack0000000000000010;
    c_00.tab = c.tab;
    args.len = 3;
    args.array = (interface___ *)local_88;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args);
    err.data = local_b0;
    err.tab = (runtime_itab *)peVar6;
    message_00.len = 0x1d;
    message_00.str = (uint8 *)"get browser trim html api err";
    local_50 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message_00);
    local_40.len = uVar8;
    local_40.str = (char *)uVar7;
    (*local_10->F)((context_CancelFunc *)local_50.tab);
    mVar18.~r1.tab = local_50.tab;
    mVar18.~r0.str = (uint8 *)local_40.str;
    mVar18.~r0.len = local_40.len;
    mVar18.~r2 = 0x27a1;
    mVar18.~r1.data = local_50.data;
    return mVar18;
  }
  local_58 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity
                         ::
                         app_internal_web_repository_api_repo_browser_result_repo_browser_result_entity_BrowserTrimHtmlResponse___Struct_type
                         .Type);
  (local_58->Values).Mainblock.str = (char *)0x0;
  data.array = local_c8;
  v_00.data = local_58;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/browser_result_repo/browser_result_entity::
              _app_internal_web_repository_api_repo_browser_result_repo_browser_result_entity_BrowserTrimHtmlResponse___Pointer_type
  ;
  eVar11 = encoding/json::encoding_json_Unmarshal(data,v_00);
  local_b0 = eVar11.data;
  err_00.tab = eVar11.tab;
  if (err_00.tab != (error_itab *)0x0) {
    sVar10 = (*(err_00.tab)->Error)(local_b0);
    val_01.len = sVar10.len;
    local_68 = sVar10.str;
    local_90 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_90)[0].tab = (interface____itab *)&string___String_type;
    (*local_90)[0].data = &gostr_unmarshal_browser_trim_html_resp;
    val_01.str = local_68;
    pvVar3 = runtime::runtime_convTstring(val_01);
    (*local_90)[1].tab = (interface____itab *)&string___String_type;
    (*local_90)[1].data = pvVar3;
    sVar10 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_c8,data.len);
    pvVar3 = runtime::runtime_convTstring(sVar10);
    (*local_90)[2].tab = (interface____itab *)&string___String_type;
    (*local_90)[2].data = pvVar3;
    c_01.data = pvStack0000000000000010;
    c_01.tab = c.tab;
    args_00.len = 3;
    args_00.array = (interface___ *)local_90;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
    err_00.data = local_b0;
    message_01.len = 0x28;
    message_01.str = (uint8 *)"unmarshal browser trim html response err";
    local_50 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_01);
    local_40.len = uVar8;
    local_40.str = (char *)uVar7;
    (*local_10->F)((context_CancelFunc *)local_50.tab);
    mVar21.~r1.tab = local_50.tab;
    mVar21.~r0.str = (uint8 *)local_40.str;
    mVar21.~r0.len = local_40.len;
    mVar21.~r2 = 0x279b;
    mVar21.~r1.data = local_50.data;
    return mVar21;
  }
  iVar1 = (local_58->Values).Mainblock.len;
  if (iVar1 == 0) {
    local_40.len = uVar8;
    local_40.str = (char *)uVar7;
    local_50.tab = (runtime_itab *)uVar7;
    local_50.data = (void *)uVar8;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar19.~r1.tab = local_50.tab;
    mVar19.~r0.str = (uint8 *)local_40.str;
    mVar19.~r0.len = local_40.len;
    mVar19.~r1.data = local_50.data;
    mVar19.~r2 = 0;
    return mVar19;
  }
  message.len = iVar1;
  message.str = (uint8 *)(local_58->Values).Mainblock.str;
  sVar9 = app_internal_web_repository_api_repo_browser_result_repo_DecodeB64(message);
  _Var14 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar9);
  _Var15 = app_internal_web_repository_api_repo_browser_result_repo_DoZlibUnCompress
                     ((__uint8)_Var14);
  local_40 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var15.array,_Var15.len);
  local_50.tab = (runtime_itab *)uVar7;
  local_50.data = (void *)uVar8;
  (*local_10->F)((context_CancelFunc *)local_40.str);
  mVar20.~r1.tab = local_50.tab;
  mVar20.~r0.str = (uint8 *)local_40.str;
  mVar20.~r0.len = local_40.len;
  mVar20.~r1.data = local_50.data;
  mVar20.~r2 = 0;
  return mVar20;
}

