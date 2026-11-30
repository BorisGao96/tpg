// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetModerationResult  (FUNC-0xd540e0, entry 0xd540e0)


/* WARNING: Removing unreachable block (ram,0x00d54642) */
/* WARNING: Removing unreachable block (ram,0x00d54519) */
/* WARNING: Removing unreachable block (ram,0x00d54488) */
/* WARNING: Removing unreachable block (ram,0x00d54552) */
/* WARNING: Removing unreachable block (ram,0x00d54704) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetModerationResult(app/internal/web/repository/api_repo/so_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage modelParam, encoding/json.RawMessage ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021ca898 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:442
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetModerationResult(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetModerationResult(core.Context, string,
   json.RawMessage) (json.RawMessage, error, int)
   Golang method in type {@address 00fdf7e0 *so_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/so_model_repo::
app_internal_web_repository_api_repo_so_model_repo___repo__GetModerationResult
          (app_internal_web_repository_api_repo_so_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4)

{
  undefined8 *puVar1;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar2;
  unsafe_Pointer pvVar3;
  uint oldCap;
  uint uVar4;
  uint newLen;
  int iVar5;
  error_itab *peVar6;
  int dstLen;
  undefined8 uVar7;
  undefined8 uVar8;
  string sVar9;
  string val;
  context_Context ctx;
  string s;
  string val_00;
  error eVar10;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var11;
  multireturn_string_string_ mVar12;
  multireturn___uint8_error_ mVar13;
  multireturn_encoding_json_RawMessage_error_int_ mVar14;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  string a1;
  string scene;
  string rawurl;
  string s_00;
  string message;
  string method;
  __interface___ args;
  string a0;
  __interface___ _Var16;
  __interface___ _Var17;
  string a2;
  app_internal_web_repository_api_repo_so_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  encoding_json_RawMessage param_4_spill;
  string in_stack_fffffffffffffed8;
  interface___ in_stack_fffffffffffffee8;
  uint local_a8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_a0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_98;
  uint8 *local_90;
  uint8 *local_88;
  net_http_Header local_80;
  void *local_78;
  uint8 *local_70;
  uint8 *local_68;
  char *local_60;
  go_uber_org_zap_SugaredLogger *local_58;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_50;
  interface___ (*local_48) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_40;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_38;
  string (*local_30) [1];
  internal_abi_Type *local_28;
  string *psStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: string domain@[???]
                       Unresolved local var: string path@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: []uint8 rst@[???]
                       Unresolved local var: error err@[???] */
  uVar7 = 0;
  uVar8 = 0;
  while (&local_a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_58 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_28 = &string___String_type;
  psStack_20 = &gostr_get_moderation_result_params_;
  local_18 = (internal_abi_Type *)uVar7;
  pvStack_10 = (unsafe_Pointer)uVar8;
  sVar9 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,param_4.array,param_4.len);
  pvStack_10 = runtime::runtime_convTstring(sVar9);
  local_18 = &string___String_type;
  _Var16.len = 2;
  _Var16.array = (interface___ *)&local_28;
  _Var16.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_58,_Var16);
  scene.len = 8;
  scene.str = (uint8 *)"so_model";
  mVar12 = app_internal_web_repository_api_repo_so_model_repo_getDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,scene,
                      (string)param_3);
  local_88 = mVar12.~r1.str;
  local_70 = mVar12.~r0.str;
  sVar9.len = 0xb;
  sVar9.str = &DAT_010f9372;
  sVar9 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,(string)mVar12.~r0,sVar9,param_3);
  if (mVar12.~r1.len != 0) {
    a1.len = mVar12.~r1.len;
    a1.str = (char *)local_88;
    a0.len = mVar12.~r0.len;
    a0.str = (char *)local_70;
    a2.len = 7;
    a2.str = "?model=";
    sVar9 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,a2,param_3);
  }
  val.len = sVar9.len;
  local_68 = (uint8 *)sVar9.str;
  runtime::runtime_convTstring(param_3);
  (*(param_2.tab)->Set)(param_2.data,in_stack_fffffffffffffed8,in_stack_fffffffffffffee8);
  local_58 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_28 = &string___String_type;
  psStack_20 = &gostr_get_moderation_result_api_;
  val.str = (char *)local_68;
  local_18 = (internal_abi_Type *)uVar7;
  pvStack_10 = (unsafe_Pointer)uVar8;
  pvStack_10 = runtime::runtime_convTstring(val);
  local_18 = &string___String_type;
  _Var17.len = 2;
  _Var17.array = (interface___ *)&local_28;
  _Var17.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_58,_Var17);
  ctx.data = &runtime_zerobase;
  ctx.tab = (runtime_itab *)&context::context_backgroundCtx__implements__context_Context__itab;
  rawurl.len = val.len;
  rawurl.str = local_68;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_a0 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx(ctx,rawurl,method);
  runtime::runtime_convTslice((__byte)param_4);
  local_98 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_a0);
  local_80 = local_98->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_a8 = sVar9.len;
  local_60 = sVar9.str;
  local_30 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_30)[0].len = 0x10;
  (*local_30)[0].str = "application/json";
  s_00.len = local_a8;
  s_00.str = local_60;
  puVar1 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_80,
                      s_00);
  puVar1[1] = 1;
  puVar1[2] = 1;
  *puVar1 = local_30;
  (local_98->setting).ConnectTimeout = 20000000000;
  (local_98->setting).ReadWriteTimeout = 180000000000;
  local_50 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_38 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_38->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar2 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar2->Api).len = val.len;
  (paVar2->Api).str = (char *)local_68;
  (paVar2->Module).len = 0x1c;
  (paVar2->Module).str = &DAT_0110e873;
  local_38->R = paVar2;
  local_50 = local_38;
  local_a8 = (local_98->setting).FilterChains.len;
  newLen = local_a8 + 1;
  oldCap = (local_98->setting).FilterChains.cap;
  local_40 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_98->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var11 = runtime::runtime_growslice
                       (local_40,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var11.cap;
    newLen = _Var11.len;
    local_40 = _Var11.array;
  }
  iVar5 = local_a8 - oldCap;
  dstLen = newLen - local_a8;
  uVar4 = local_a8 << 3;
  local_a8 = oldCap;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_40 + (uVar4 & iVar5 >> 0x3f)),dstLen,&local_50,1);
  (local_98->setting).FilterChains.len = newLen;
  (local_98->setting).FilterChains.cap = local_a8;
  (local_98->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_40;
  mVar13 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_98);
  local_78 = mVar13.~r1.data;
  peVar6 = mVar13.~r1.tab;
  mVar14.~r0.cap = mVar13.~r0.cap;
  mVar14.~r0.len = mVar13.~r0.len;
  local_90 = mVar13.~r0.array;
  if (peVar6 == (error_itab *)0x0) {
    mVar15.~r1.tab = (error_itab *)0x0;
    mVar15.~r1.data = (unsafe_Pointer)0x0;
    mVar15.~r0.array = mVar13.~r0.array;
    mVar15.~r0.len = mVar13.~r0.len;
    mVar15.~r0.cap = mVar13.~r0.cap;
    mVar15.~r2 = 0;
    return mVar15;
  }
  sVar9 = (*peVar6->Error)(local_78);
  local_a8 = sVar9.len;
  local_60 = sVar9.str;
  local_48 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_48)[0].tab = (interface____itab *)&string___String_type;
  (*local_48)[0].data = &gostr_get_moderation_result_api_err;
  val_00.len = local_a8;
  val_00.str = local_60;
  pvVar3 = runtime::runtime_convTstring(val_00);
  (*local_48)[1].tab = (interface____itab *)&string___String_type;
  (*local_48)[1].data = pvVar3;
  args.len = 2;
  args.array = (interface___ *)local_48;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
  eVar10.data = local_78;
  eVar10.tab = (runtime_itab *)peVar6;
  message.len = 0x1d;
  message.str = (uint8 *)"get moderation result api err";
  eVar10 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar10,message);
  mVar14.~r0.array = local_90;
  mVar14.~r2 = 0x27b2;
  mVar14.~r1.tab = (error_itab *)eVar10.tab;
  mVar14.~r1.data = eVar10.data;
  return mVar14;
}

