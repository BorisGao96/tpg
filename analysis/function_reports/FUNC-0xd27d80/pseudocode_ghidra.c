// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/datasets_repo::app/internal/web/repository/api_repo/datasets_repo.(*repo).Crawl  (FUNC-0xd27d80, entry 0xd27d80)


/* WARNING: Removing unreachable block (ram,0x00d28290) */
/* WARNING: Removing unreachable block (ram,0x00d28430) */
/* WARNING: Removing unreachable block (ram,0x00d28100) */
/* WARNING: Removing unreachable block (ram,0x00d28000) */
/* WARNING: Removing unreachable block (ram,0x00d27ea4) */
/* WARNING: Removing unreachable block (ram,0x00d2806c) */
/* WARNING: Removing unreachable block (ram,0x00d281e6) */
/* WARNING: Removing unreachable block (ram,0x00d28479) */
/* WARNING: Removing unreachable block (ram,0x00d282d9) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/datasets_repo.(*repo).Crawl(app/internal/web/repository/api_repo/datasets_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string url, string ~r0, string ~r0,
   error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c6878 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/datasets_repo/repo_result.go:153
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/datasets_repo.(*repo).Crawl(8, struct? {8, 8}, struct? {8,
   8}) ???
   Golang signature [from_rtti_method]: func (*repo) Crawl(core.Context, string) (string, error,
   int)
   Golang method in type {@address 00fdf920 *datasets_repo.repo} */

multireturn_string_error_int_
app/internal/web/repository/api_repo/datasets_repo::
app_internal_web_repository_api_repo_datasets_repo___repo__Crawl
          (app_internal_web_repository_api_repo_datasets_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  int iVar1;
  string src;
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
  string scene;
  context_Context parent;
  string val;
  error err;
  error eVar10;
  string val_00;
  error err_00;
  multireturn_context_Context_context_CancelFunc___ mVar11;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var12;
  multireturn___byte_error_ mVar13;
  multireturn___uint8_error_ mVar14;
  multireturn_string_error_int_ mVar15;
  multireturn_string_error_int_ mVar16;
  multireturn_string_error_int_ mVar17;
  string a1;
  any v_00;
  string rawurl;
  string s;
  string message;
  string message_00;
  string a0;
  string method;
  __interface___ args;
  __interface___ args_00;
  app_internal_web_repository_api_repo_datasets_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  undefined1 local_f0 [32];
  uint8 *local_d0;
  uint8 *local_c8;
  net_http_Header local_c0;
  void *local_b8;
  uint8 *local_b0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_a8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_a0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_98;
  interface___ (*local_90) [3];
  interface___ (*local_88) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_80;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_78;
  string (*local_70) [1];
  char *local_68;
  app_internal_web_repository_api_repo_datasets_repo_datasets_entity_CrawlResponse *local_60;
  error local_58;
  string local_48;
  char *local_38;
  int iStack_30;
  undefined8 local_28;
  undefined *local_20;
  undefined8 uStack_18;
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.CrawlResponse
                       * &response@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: []uint8 paramsJson@[???]
                       Unresolved local var: string crawlUrl@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/datasets_repo/datasets_entity.CrawlParam
                       params@[???] */
  uVar7 = 0;
  uVar8 = 0;
  while (local_f0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_48.len = uVar8;
  local_48.str = (uint8 *)uVar7;
  local_58.data = (void *)uVar8;
  local_58.tab = (runtime_itab *)uVar7;
  local_28 = 0x278d00;
  local_20 = &DAT_010f829a;
  uStack_18 = 10;
  local_38 = param_3.str;
  iStack_30 = param_3.len;
  local_10 = (context_CancelFunc *)uVar7;
  pvVar3 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
                       app_internal_web_repository_api_repo_datasets_repo_datasets_entity_CrawlParam___Struct_type
                       .Type,&local_38);
  v.data = pvVar3;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
           app_internal_web_repository_api_repo_datasets_repo_datasets_entity_CrawlParam___Struct_type
  ;
  mVar13 = encoding/json::encoding_json_Marshal(v);
  val_01.cap = mVar13.~r0.cap;
  val_01.len = mVar13.~r0.len;
  local_c8 = mVar13.~r0.array;
  local_60 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
                         app_internal_web_repository_api_repo_datasets_repo_datasets_entity_CrawlResponse___Struct_type
                         .Type);
  (local_60->Name).str = (char *)0x0;
  (local_60->Content).str = (char *)0x0;
  a1.len = 0xf;
  a1.str = "/v1/urls/upload";
  a0.len = 0x1a;
  a0.str = &DAT_0110baed;
                    /* Unresolved local var: string domain@[???] */
  sVar9 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
  local_b0 = (uint8 *)sVar9.str;
  scene.len = 0xe;
  scene.str = (uint8 *)"browser_result";
  timeout = app_internal_web_repository_api_repo_datasets_repo_getTimeout(scene);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar11 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar11.~r1;
  rawurl.len = sVar9.len;
  rawurl.str = local_b0;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_a0 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar11.~r0,rawurl,method);
  local_c0 = local_a0->req->Header;
  sVar9.len = 0xc;
  sVar9.str = "Content-Type";
  sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar9);
  local_68 = sVar9.str;
  local_70 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_70)[0].len = 0x10;
  (*local_70)[0].str = "application/json";
  s.len = sVar9.len;
  s.str = local_68;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_c0,s
                     );
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_70;
  val_01.array = local_c8;
  runtime::runtime_convTslice(val_01);
  local_a8 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_a0);
  (local_a8->setting).Retries = 1;
  pvVar2 = net_http_DefaultTransport.data;
  (local_a8->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_a8->setting).Transport.data = pvVar2;
  local_98 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_78 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_78->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar5 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar5->Api).len = 0xf;
  (paVar5->Api).str = "/v1/urls/upload";
  (paVar5->Module).len = 0xe;
  (paVar5->Module).str = "browser_result";
  local_78->R = paVar5;
  local_98 = local_78;
  iVar1 = (local_a8->setting).FilterChains.len;
  newLen = iVar1 + 1;
  oldCap = (local_a8->setting).FilterChains.cap;
  local_80 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_a8->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var12 = runtime::runtime_growslice
                       (local_80,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var12.cap;
    newLen = _Var12.len;
    local_80 = _Var12.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_80 + (iVar1 << 3 & (int)(iVar1 - oldCap) >> 0x3f)),
             newLen - iVar1,&local_98,1);
  (local_a8->setting).FilterChains.len = newLen;
  (local_a8->setting).FilterChains.cap = oldCap;
  (local_a8->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_80;
  mVar14 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_a8);
  local_b8 = mVar14.~r1.data;
  peVar6 = mVar14.~r1.tab;
  local_d0 = mVar14.~r0.array;
  if (peVar6 != (error_itab *)0x0) {
    sVar9 = (*peVar6->Error)(local_b8);
    val.len = sVar9.len;
    local_68 = sVar9.str;
    local_88 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_88)[0].tab = (interface____itab *)&string___String_type;
    (*local_88)[0].data = &gostr_browser_crawl_api_err;
    val.str = local_68;
    pvVar3 = runtime::runtime_convTstring(val);
    (*local_88)[1].tab = (interface____itab *)&string___String_type;
    (*local_88)[1].data = pvVar3;
    sVar9 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_c8,val_01.len);
    pvVar3 = runtime::runtime_convTstring(sVar9);
    (*local_88)[2].tab = (interface____itab *)&string___String_type;
    (*local_88)[2].data = pvVar3;
    args.len = 3;
    args.array = (interface___ *)local_88;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_b8;
    err.tab = (runtime_itab *)peVar6;
    message.len = 0x15;
    message.str = (uint8 *)"browser crawl api err";
    local_58 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_48.len = uVar8;
    local_48.str = (uint8 *)uVar7;
    (*local_10->F)((context_CancelFunc *)local_58.tab);
    mVar15.~r1.tab = (error_itab *)local_58.tab;
    mVar15.~r0.str = (char *)local_48.str;
    mVar15.~r0.len = local_48.len;
    mVar15.~r2 = 0x277d;
    mVar15.~r1.data = local_58.data;
    return mVar15;
  }
  v_00.data = local_60;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/datasets_repo/datasets_entity::
              _app_internal_web_repository_api_repo_datasets_repo_datasets_entity_CrawlResponse___Pointer_type
  ;
  eVar10 = encoding/json::encoding_json_Unmarshal((__byte)mVar14.~r0,v_00);
  local_b8 = eVar10.data;
  err_00.tab = eVar10.tab;
  if (err_00.tab == (error_itab *)0x0) {
    src.str = (uint8 *)(local_60->Content).str;
    src.len = (local_60->Content).len;
    local_48 = app_internal_web_repository_api_repo_datasets_repo_trimHtml(src);
    local_58.tab = (runtime_itab *)uVar7;
    local_58.data = (void *)uVar8;
    (*local_10->F)((context_CancelFunc *)local_48.str);
    mVar17.~r1.tab = (error_itab *)local_58.tab;
    mVar17.~r0.str = (char *)local_48.str;
    mVar17.~r0.len = local_48.len;
    mVar17.~r1.data = local_58.data;
    mVar17.~r2 = 0;
    return mVar17;
  }
  sVar9 = (*(err_00.tab)->Error)(local_b8);
  val_00.len = sVar9.len;
  local_68 = sVar9.str;
  local_90 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  (*local_90)[0].tab = (interface____itab *)&string___String_type;
  (*local_90)[0].data = &gostr_unmarshal_browser_crawl_response;
  val_00.str = local_68;
  pvVar3 = runtime::runtime_convTstring(val_00);
  (*local_90)[1].tab = (interface____itab *)&string___String_type;
  (*local_90)[1].data = pvVar3;
  sVar9 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_d0,mVar14.~r0.len);
  pvVar3 = runtime::runtime_convTstring(sVar9);
  (*local_90)[2].tab = (interface____itab *)&string___String_type;
  (*local_90)[2].data = pvVar3;
  args_00.len = 3;
  args_00.array = (interface___ *)local_90;
  args_00.cap = 3;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  err_00.data = local_b8;
  message_00.len = 0x24;
  message_00.str = (uint8 *)"unmarshal browser crawl response err";
  local_58 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_00);
  local_48.len = uVar8;
  local_48.str = (uint8 *)uVar7;
  (*local_10->F)((context_CancelFunc *)local_58.tab);
  mVar16.~r1.tab = (error_itab *)local_58.tab;
  mVar16.~r0.str = (char *)local_48.str;
  mVar16.~r0.len = local_48.len;
  mVar16.~r2 = 0x279a;
  mVar16.~r1.data = local_58.data;
  return mVar16;
}

