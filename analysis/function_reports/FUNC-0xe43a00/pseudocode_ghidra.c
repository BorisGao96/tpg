// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/location_info_repo::app/internal/web/repository/api_repo/location_info_repo.(*repo).GetResult  (FUNC-0xe43a00, entry 0xe43a00)


/* WARNING: Removing unreachable block (ram,0x00e43d89) */
/* WARNING: Removing unreachable block (ram,0x00e43f53) */
/* WARNING: Removing unreachable block (ram,0x00e43be0) */
/* WARNING: Removing unreachable block (ram,0x00e43b55) */
/* WARNING: Removing unreachable block (ram,0x00e43cd0) */
/* WARNING: Removing unreachable block (ram,0x00e43fa2) */
/* WARNING: Removing unreachable block (ram,0x00e43dcb) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/location_info_repo.(*repo).GetResult(app/internal/web/repository/api_repo/location_info_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string ip, string ~r0, string ~r0,
   error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021f0b80 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/location_info_repo/repo_result.go:51
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/location_info_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string) (string, error,
   int)
   Golang method in type {@address 00faa2a0 *location_info_repo.repo} */

multireturn_string_error_int_
app/internal/web/repository/api_repo/location_info_repo::
app_internal_web_repository_api_repo_location_info_repo___repo__GetResult
          (app_internal_web_repository_api_repo_location_info_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  void *pvVar1;
  time_Duration timeout;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar2;
  unsafe_Pointer pvVar3;
  uint oldCap;
  uint newLen;
  int iVar4;
  error_itab *peVar5;
  int dstLen;
  uint uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  string sVar9;
  string sVar10;
  context_Context parent;
  string sVar11;
  string val;
  error err;
  error eVar12;
  string val_00;
  error err_00;
  multireturn_context_Context_context_CancelFunc___ mVar13;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var14;
  __byte data;
  multireturn___uint8_error_ mVar15;
  multireturn_string_error_int_ mVar16;
  multireturn_string_error_int_ mVar17;
  multireturn_string_error_int_ mVar18;
  any v;
  string rawurl;
  string message;
  string message_00;
  string a0;
  string method;
  __interface___ args;
  __interface___ args_00;
  string a2;
  app_internal_web_repository_api_repo_location_info_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  uint local_90;
  uint8 *local_88;
  uint8 *local_80;
  void *local_78;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_70;
  interface___ (*local_68) [3];
  interface___ (*local_60) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_58;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_50;
  uint8 *local_48;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_40;
  app_internal_web_repository_api_repo_location_info_repo_location_info_entity_LocationResultResponse
  *local_38;
  error local_30;
  string local_20;
  context_CancelFunc *local_10;
  
  uVar7 = 0;
  uVar8 = 0;
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/location_info_repo/location_info_entity.LocationResultResponse
                       * &response@[???]
                       Unresolved local var: string rst@[???]
                       Unresolved local var: string locationInfoUrl@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???] */
  while (&local_90 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_20.len = uVar8;
  local_20.str = (char *)uVar7;
  local_30.data = (void *)uVar8;
  local_30.tab = (runtime_itab *)uVar7;
  local_10 = (context_CancelFunc *)uVar7;
  sVar9 = app_internal_web_repository_api_repo_location_info_repo_getDomain();
  local_90 = sVar9.len;
  local_48 = sVar9.str;
  sVar10 = net/url::net_url_escape(param_3,6);
  sVar11.len = 0x18;
  sVar11.str = "/ipquery/?source=default";
  a0.len = local_90;
  a0.str = (char *)local_48;
  a2.len = 4;
  a2.str = "&ip=";
  sVar10 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,sVar11,a2,sVar10);
  local_80 = (uint8 *)sVar10.str;
  sVar9.len = 0xd;
  sVar9.str = (uint8 *)"location_info";
  timeout = app_internal_web_repository_api_repo_location_info_repo_getTimeout(sVar9);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar13 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar13.~r1;
  rawurl.len = sVar10.len;
  rawurl.str = local_80;
  method.len = 3;
  method.str = (uint8 *)"GET";
  local_70 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar13.~r0,rawurl,method);
  (local_70->setting).Retries = 1;
  pvVar1 = net_http_DefaultTransport.data;
  (local_70->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_70->setting).Transport.data = pvVar1;
  local_40 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_50 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_50->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar2 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar2->Api).len = 0x18;
  (paVar2->Api).str = "/ipquery/?source=default";
  (paVar2->Module).len = 0xd;
  (paVar2->Module).str = "location_info";
  local_50->R = paVar2;
  local_40 = local_50;
  local_90 = (local_70->setting).FilterChains.len;
  newLen = local_90 + 1;
  oldCap = (local_70->setting).FilterChains.cap;
  local_58 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_70->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var14 = runtime::runtime_growslice
                       (local_58,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var14.cap;
    newLen = _Var14.len;
    local_58 = _Var14.array;
  }
  dstLen = newLen - local_90;
  iVar4 = local_90 - oldCap;
  uVar6 = local_90 << 3;
  local_90 = oldCap;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_58 + (uVar6 & iVar4 >> 0x3f)),dstLen,&local_40,1);
  (local_70->setting).FilterChains.len = newLen;
  (local_70->setting).FilterChains.cap = local_90;
  (local_70->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_58;
  mVar15 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_70);
  local_78 = mVar15.~r1.data;
  peVar5 = mVar15.~r1.tab;
  data.cap = mVar15.~r0.cap;
  data.len = mVar15.~r0.len;
  local_88 = mVar15.~r0.array;
  if (peVar5 != (error_itab *)0x0) {
    sVar11 = (*peVar5->Error)(local_78);
    local_90 = sVar11.len;
    local_48 = (uint8 *)sVar11.str;
    local_60 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_60)[0].tab = (interface____itab *)&string___String_type;
    (*local_60)[0].data = &gostr_get_location_result_api_err;
    val.len = local_90;
    val.str = (char *)local_48;
    pvVar3 = runtime::runtime_convTstring(val);
    (*local_60)[1].tab = (interface____itab *)&string___String_type;
    (*local_60)[1].data = pvVar3;
    sVar10.str = (char *)local_80;
    pvVar3 = runtime::runtime_convTstring(sVar10);
    (*local_60)[2].tab = (interface____itab *)&string___String_type;
    (*local_60)[2].data = pvVar3;
    args.len = 3;
    args.array = (interface___ *)local_60;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_78;
    err.tab = (runtime_itab *)peVar5;
    message.len = 0x1b;
    message.str = (uint8 *)"get location result api err";
    local_30 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_20.len = uVar8;
    local_20.str = (char *)uVar7;
    (*local_10->F)((context_CancelFunc *)local_30.tab);
    mVar16.~r1.tab = (error_itab *)local_30.tab;
    mVar16.~r0 = local_20;
    mVar16.~r2 = 0x2789;
    mVar16.~r1.data = local_30.data;
    return mVar16;
  }
  local_38 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/location_info_repo/location_info_entity
                         ::
                         app_internal_web_repository_api_repo_location_info_repo_location_info_entity_LocationResultResponse___Struct_type
                         .Type);
  data.array = local_88;
  v.data = local_38;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/location_info_repo/location_info_entity::
           _app_internal_web_repository_api_repo_location_info_repo_location_info_entity_LocationResultResponse___Pointer_type
  ;
  eVar12 = encoding/json::encoding_json_Unmarshal(data,v);
  local_78 = eVar12.data;
  err_00.tab = eVar12.tab;
  if (err_00.tab == (error_itab *)0x0) {
    local_20 = runtime::runtime_concatstring2
                         ((runtime_tmpBuf *)0x0,(local_38->Data).Province,(local_38->Data).City);
    local_30.tab = (runtime_itab *)uVar7;
    local_30.data = (void *)uVar8;
    (*local_10->F)((context_CancelFunc *)local_20.str);
    mVar18.~r1.tab = (error_itab *)local_30.tab;
    mVar18.~r0 = local_20;
    mVar18.~r1.data = local_30.data;
    mVar18.~r2 = 0;
    return mVar18;
  }
  sVar10 = (*(err_00.tab)->Error)(local_78);
  local_90 = sVar10.len;
  local_48 = (uint8 *)sVar10.str;
  local_68 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  (*local_68)[0].tab = (interface____itab *)&string___String_type;
  (*local_68)[0].data = &gostr_unmarshal_location_result_respon;
  val_00.len = local_90;
  val_00.str = (char *)local_48;
  pvVar3 = runtime::runtime_convTstring(val_00);
  (*local_68)[1].tab = (interface____itab *)&string___String_type;
  (*local_68)[1].data = pvVar3;
  sVar10 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_88,data.len);
  pvVar3 = runtime::runtime_convTstring(sVar10);
  (*local_68)[2].tab = (interface____itab *)&string___String_type;
  (*local_68)[2].data = pvVar3;
  args_00.len = 3;
  args_00.array = (interface___ *)local_68;
  args_00.cap = 3;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  err_00.data = local_78;
  message_00.len = 0x26;
  message_00.str = (uint8 *)"unmarshal location result response err";
  local_30 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_00);
  local_20.len = uVar8;
  local_20.str = (char *)uVar7;
  (*local_10->F)((context_CancelFunc *)local_30.tab);
  mVar17.~r1.tab = (error_itab *)local_30.tab;
  mVar17.~r0 = local_20;
  mVar17.~r2 = 0x278a;
  mVar17.~r1.data = local_30.data;
  return mVar17;
}

