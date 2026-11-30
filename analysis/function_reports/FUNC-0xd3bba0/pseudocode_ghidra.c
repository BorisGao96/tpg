// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetImagesGenerationsResult  (FUNC-0xd3bba0, entry 0xd3bba0)


/* WARNING: Removing unreachable block (ram,0x00d3c482) */
/* WARNING: Removing unreachable block (ram,0x00d3c320) */
/* WARNING: Removing unreachable block (ram,0x00d3c1ef) */
/* WARNING: Removing unreachable block (ram,0x00d3c11a) */
/* WARNING: Removing unreachable block (ram,0x00d3bfa2) */
/* WARNING: Removing unreachable block (ram,0x00d3c068) */
/* WARNING: Removing unreachable block (ram,0x00d3c180) */
/* WARNING: Removing unreachable block (ram,0x00d3c228) */
/* WARNING: Removing unreachable block (ram,0x00d3c66c) */
/* WARNING: Removing unreachable block (ram,0x00d3c4c7) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetImagesGenerationsResult(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage modelParam, encoding/json.RawMessage ~r0, encoding/json.RawMessage ~r0,
   error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c8a18 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:561
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetImagesGenerationsResult(8,
   struct? {8, 8}, struct? {8, 8}, struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetImagesGenerationsResult(core.Context,
   string, json.RawMessage) (json.RawMessage, error, int)
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo___repo__GetImagesGenerationsResult
          (app_internal_web_repository_api_repo_openai_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4)

{
  net_http_Transport *pnVar1;
  int extraout_RAX;
  undefined8 *puVar2;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar3;
  int iVar4;
  unsafe_Pointer pvVar5;
  int iVar6;
  uint uVar7;
  uint newLen;
  int dstLen;
  internal_abi_Type *piVar8;
  undefined8 uVar9;
  string sVar10;
  string sVar11;
  string val;
  context_Context parent;
  string s;
  string s_00;
  string s_01;
  string format;
  string val_00;
  string val_01;
  string format_00;
  error err;
  string val_02;
  error err_00;
  multireturn_context_Context_context_CancelFunc___ mVar12;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var13;
  multireturn___uint8_error_ mVar14;
  multireturn_string_string_string_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  multireturn_encoding_json_RawMessage_error_int_ mVar18;
  string a1;
  string a1_00;
  __any a;
  __interface___ args;
  __any a_00;
  __interface___ args_00;
  string ky;
  string s_02;
  string s_03;
  string message;
  string a0;
  multireturn_unsafe_Pointer_bool_ mVar19;
  __interface___ _Var20;
  __interface___ _Var21;
  string method;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  encoding_json_RawMessage param_4_spill;
  undefined1 auStack_790 [128];
  undefined1 local_710 [391];
  undefined1 local_589;
  undefined8 local_588;
  int local_580;
  int local_578;
  error_itab *local_570;
  int local_568;
  int local_560;
  int local_558;
  uint local_550;
  uint local_548;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_540;
  char *local_538;
  char *local_530;
  net_http_Header local_528;
  net_http_Header local_520;
  void *local_518;
  uint8 *local_510;
  uint8 *local_508;
  uint8 *local_500;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4f8;
  interface___ (*local_4f0) [2];
  interface___ (*local_4e8) [2];
  char *local_4e0;
  github_com_beego_beego_v2_client_httplib_FilterChain **local_4d8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4d0;
  string (*local_4c8) [1];
  string (*local_4c0) [1];
  char *local_4b8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_4b0;
  go_uber_org_zap_SugaredLogger *local_4a8;
  app_internal_web_repository_api_repo_openai_model_repo_repo *local_4a0;
  error local_498;
  internal_abi_Type *local_488;
  unsafe_Pointer pvStack_480;
  internal_abi_Type *local_478;
  internal_abi_Type *piStack_470;
  int iStack_468;
  internal_abi_Type *local_460;
  string *psStack_458;
  internal_abi_Type *local_450;
  unsafe_Pointer pvStack_448;
  internal_abi_Type *local_440;
  string *psStack_438;
  internal_abi_Type *local_430;
  unsafe_Pointer pvStack_428;
  internal_abi_Type *local_420;
  unsafe_Pointer pvStack_418;
  undefined1 local_410 [248];
  runtime_hmap *local_318;
  undefined1 local_210 [512];
  internal_abi_Type *local_10;
  
                    /* Unresolved local var: int timeout@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       github.com/beego/beego/v2/client/httplib.BeegoHTTPRequest * client@[???]
                       Unresolved local var: string apiBase@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfg@[???] */
  piVar8 = (internal_abi_Type *)0x0;
  uVar9 = 0;
  while (local_710 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_589 = 0;
  local_478 = (internal_abi_Type *)0x0;
  local_498.data = (void *)uVar9;
  local_498.tab = (runtime_itab *)piVar8;
  local_588 = 0;
  local_4a0 = self;
  piStack_470 = piVar8;
  iStack_468 = uVar9;
  local_10 = piVar8;
  local_4a8 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_460 = &string___String_type;
  psStack_458 = &gostr_get_openai_images_generations_pa;
  local_450 = piVar8;
  pvStack_448 = (unsafe_Pointer)uVar9;
  sVar10 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,param_4.array,param_4.len);
  pvStack_448 = runtime::runtime_convTstring(sVar10);
  local_450 = &string___String_type;
  _Var20.len = 2;
  _Var20.array = (interface___ *)&local_460;
  _Var20.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_4a8,_Var20);
  mVar15 = app_internal_web_repository_api_repo_openai_model_repo___repo__getFreeEndpoint(local_4a0)
  ;
  local_568 = mVar15.~r2.len;
  local_508 = mVar15.~r1.str;
  local_510 = mVar15.~r2.str;
  local_560 = mVar15.~r1.len;
  sVar11 = app_internal_web_repository_api_repo_openai_model_repo___repo__getDomain(local_4a0);
  a1.len = 0x16;
  a1.str = "/v1/images/generations";
  sVar10 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar11,a1);
  local_558 = sVar10.len;
  local_500 = (uint8 *)sVar10.str;
  local_4a8 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_440 = &string___String_type;
  psStack_438 = &gostr_request_openai_images_generation;
  sVar10.len = local_558;
  sVar10.str = (char *)local_500;
  local_430 = piVar8;
  pvStack_428 = (unsafe_Pointer)uVar9;
  local_420 = piVar8;
  pvStack_418 = (unsafe_Pointer)uVar9;
  pvStack_428 = runtime::runtime_convTstring(sVar10);
  local_430 = &string___String_type;
  val.len = local_560;
  val.str = (char *)local_508;
  pvStack_418 = runtime::runtime_convTstring(val);
  local_420 = &string___String_type;
  _Var21.len = 3;
  _Var21.array = (interface___ *)&local_440;
  _Var21.cap = 3;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_4a8,_Var21);
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStack_790);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX == 0) {
    ky.len = 0x27;
    ky.str = "openai_model_images_generations_timeout";
                    /* Unresolved local var: int timeoutTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar19 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_318,ky);
    if ((mVar19.~r1 == false) || (iVar6 = *(int *)mVar19.~r0, iVar6 < 1)) {
      iVar6 = 600;
    }
  }
  else {
    iVar6 = 600;
  }
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar12 = context::context_WithTimeout(parent,iVar6 * 1000000000);
  local_10 = (internal_abi_Type *)mVar12.~r1;
  local_589 = 1;
  sVar11.len = local_558;
  sVar11.str = local_500;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_4b0 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar12.~r0,sVar11,method);
  runtime::runtime_convTslice((__byte)param_4);
  local_540 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_4b0);
  pnVar1 = app_internal_web_repository_api_repo_openai_model_repo_modelTransport;
  (local_540->setting).Transport.tab =
       (runtime_itab *)&net/http::_net_http_Transport__implements__http_RoundTripper__itab;
  (local_540->setting).Transport.data = pnVar1;
  local_520 = local_540->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_548 = sVar10.len;
  local_4b8 = sVar10.str;
  local_4c0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_4c0)[0].len = 0x10;
  (*local_4c0)[0].str = "application/json";
  s_02.len = local_548;
  s_02.str = local_4b8;
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_520,
                      s_02);
  puVar2[1] = 1;
  puVar2[2] = 1;
  *puVar2 = local_4c0;
  a1_00.len = local_568;
  a1_00.str = (char *)local_510;
  a0.len = 7;
  a0.str = "Bearer ";
  sVar10 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1_00);
  local_580 = sVar10.len;
  local_538 = sVar10.str;
  local_528 = local_540->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_548 = sVar10.len;
  local_4b8 = sVar10.str;
  local_4c8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_4c8)[0].len = local_580;
  (*local_4c8)[0].str = local_538;
  s_03.len = local_548;
  s_03.str = local_4b8;
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_528,
                      s_03);
  puVar2[1] = 1;
  puVar2[2] = 1;
  *puVar2 = local_4c8;
  local_4f8 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_4d0 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_4d0->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar3 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar3->Api).len = local_558;
  (paVar3->Api).str = (char *)local_500;
  (paVar3->Module).len = 0x19;
  (paVar3->Module).str = &DAT_0110a990;
  local_4d0->R = paVar3;
  local_4f8 = local_4d0;
  local_548 = (local_540->setting).FilterChains.len;
  newLen = local_548 + 1;
  local_550 = (local_540->setting).FilterChains.cap;
  local_4d8 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_540->setting).FilterChains.array;
  if (local_550 < newLen) {
    _Var13 = runtime::runtime_growslice
                       (local_4d8,newLen,local_550,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    local_550 = _Var13.cap;
    newLen = _Var13.len;
    local_4d8 = _Var13.array;
  }
  iVar6 = local_548 - local_550;
  dstLen = newLen - local_548;
  uVar7 = local_548 << 3;
  local_548 = newLen;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_4d8 + (uVar7 & iVar6 >> 0x3f)),dstLen,&local_4f8,1);
  (local_540->setting).FilterChains.len = local_548;
  (local_540->setting).FilterChains.cap = local_550;
  (local_540->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_4d8;
  mVar14 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_540);
  local_518 = mVar14.~r1.data;
  local_570 = mVar14.~r1.tab;
  if (local_570 == (error_itab *)0x0) {
    local_498.data = (void *)uVar9;
    local_498.tab = (runtime_itab *)piVar8;
    local_588 = 0;
    local_589 = 0;
    local_478 = (internal_abi_Type *)mVar14.~r0.array;
    piStack_470 = (internal_abi_Type *)mVar14.~r0.len;
    iStack_468 = mVar14.~r0.cap;
    (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
    mVar18.~r0.len = (int)piStack_470;
    mVar18.~r0.array = (uint8 *)local_478;
    mVar18.~r0.cap = iStack_468;
    mVar18.~r2 = local_588;
    mVar18.~r1.tab = (error_itab *)local_498.tab;
    mVar18.~r1.data = local_498.data;
    return mVar18;
  }
  sVar10 = (*local_570->Error)(local_518);
  local_578 = sVar10.len;
  local_530 = sVar10.str;
  sVar10 = net/http::net_http_StatusText(0x1ad);
  s_01.len = local_578;
  s_01.str = local_530;
  iVar4 = strings::strings_Index(s_01,sVar10);
  if (iVar4 < 0) {
    sVar10 = (*local_570->Error)(local_518);
    local_548 = sVar10.len;
    local_4b8 = sVar10.str;
    local_4f0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_4f0)[0].tab = (interface____itab *)&string___String_type;
    (*local_4f0)[0].data = &gostr_get_openai_images_generations_er;
    val_02.len = local_548;
    val_02.str = local_4b8;
    pvVar5 = runtime::runtime_convTstring(val_02);
    (*local_4f0)[1].tab = (interface____itab *)&string___String_type;
    (*local_4f0)[1].data = pvVar5;
    args_00.len = 2;
    args_00.array = (interface___ *)local_4f0;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    err_00.data = local_518;
    err_00.tab = (runtime_itab *)local_570;
    message.len = 0x23;
    message.str = (uint8 *)"get openai images generations error";
    local_498 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message);
    iStack_468 = 0;
    local_588 = 0x29ce;
    local_589 = 0;
    local_478 = piVar8;
    piStack_470 = (internal_abi_Type *)uVar9;
    (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_498.tab);
    mVar17.~r0.len = (int)piStack_470;
    mVar17.~r0.array = (uint8 *)local_478;
    mVar17.~r0.cap = iStack_468;
    mVar17.~r2 = local_588;
    mVar17.~r1.tab = (error_itab *)local_498.tab;
    mVar17.~r1.data = local_498.data;
    return mVar17;
  }
  local_488 = piVar8;
  pvStack_480 = (unsafe_Pointer)uVar9;
  pvStack_480 = runtime::runtime_convTstring(param_3);
  local_488 = &string___String_type;
  format.len = 0xb;
  format.str = "%s gpu busy";
  a.len = 1;
  a.array = (any *)&local_488;
  a.cap = 1;
  sVar10 = fmt::fmt_Sprintf(format,a);
  local_548 = sVar10.len;
  local_4b8 = sVar10.str;
  sVar10 = (*local_570->Error)(local_518);
  local_550 = sVar10.len;
  local_4e0 = sVar10.str;
  local_4e8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  val_00.len = local_548;
  val_00.str = local_4b8;
  pvVar5 = runtime::runtime_convTstring(val_00);
  (*local_4e8)[0].tab = (interface____itab *)&string___String_type;
  (*local_4e8)[0].data = pvVar5;
  val_01.len = local_550;
  val_01.str = local_4e0;
  pvVar5 = runtime::runtime_convTstring(val_01);
  (*local_4e8)[1].tab = (interface____itab *)&string___String_type;
  (*local_4e8)[1].data = pvVar5;
  args.len = 2;
  args.array = (interface___ *)local_4e8;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
  local_488 = piVar8;
  pvStack_480 = (unsafe_Pointer)uVar9;
  pvStack_480 = runtime::runtime_convTstring(param_3);
  local_488 = &string___String_type;
  format_00.len = 0xb;
  format_00.str = "%s gpu busy";
  a_00.len = 1;
  a_00.array = (any *)&local_488;
  a_00.cap = 1;
  sVar11 = (string)fmt::fmt_Sprintf(format_00,a_00);
  err.data = local_518;
  err.tab = (runtime_itab *)local_570;
  local_498 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,sVar11);
  iStack_468 = 0;
  local_588 = 0x29cd;
  local_589 = 0;
  local_478 = piVar8;
  piStack_470 = (internal_abi_Type *)uVar9;
  (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_498.tab);
  mVar16.~r0.len = (int)piStack_470;
  mVar16.~r0.array = (uint8 *)local_478;
  mVar16.~r0.cap = iStack_468;
  mVar16.~r2 = local_588;
  mVar16.~r1.tab = (error_itab *)local_498.tab;
  mVar16.~r1.data = local_498.data;
  return mVar16;
}

