// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/llm_model_repo::app/internal/web/repository/api_repo/llm_model_repo.(*repo).GetResult  (FUNC-0xd2b9c0, entry 0xd2b9c0)


/* WARNING: Removing unreachable block (ram,0x00d2be35) */
/* WARNING: Removing unreachable block (ram,0x00d2bce0) */
/* WARNING: Removing unreachable block (ram,0x00d2bc43) */
/* WARNING: Removing unreachable block (ram,0x00d2bba0) */
/* WARNING: Removing unreachable block (ram,0x00d2bca2) */
/* WARNING: Removing unreachable block (ram,0x00d2bd57) */
/* WARNING: Removing unreachable block (ram,0x00d2bef5) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/llm_model_repo.(*repo).GetResult(app/internal/web/repository/api_repo/llm_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, encoding/json.RawMessage paramJson,
   bool useUserToken, encoding/json.RawMessage ~r0, encoding/json.RawMessage ~r0, error ~r1, error
   ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c6d88 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/llm_model_repo/repo_result.go:32
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/llm_model_repo.(*repo).GetResult(8, struct? {8, 8}, struct?
   {8, 8, 8}, 1) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, json.RawMessage, bool)
   (json.RawMessage, error, int)
   Golang method in type {@address 00faa220 *llm_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/llm_model_repo::
app_internal_web_repository_api_repo_llm_model_repo___repo__GetResult
          (app_internal_web_repository_api_repo_llm_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          encoding_json_RawMessage param_3,bool param_4)

{
  int iVar1;
  void *pvVar2;
  time_Duration timeout;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *self_00;
  undefined8 *puVar3;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar4;
  unsafe_Pointer pvVar5;
  uint oldCap;
  uint newLen;
  error_itab *peVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  string sVar9;
  string scene;
  context_Context parent;
  string sVar10;
  string sVar11;
  string val;
  error err;
  multireturn_context_Context_context_CancelFunc___ mVar12;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var13;
  multireturn___uint8_error_ mVar14;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  string a1;
  string s;
  string s_00;
  string message;
  string a0;
  string method;
  __interface___ args;
  app_internal_web_repository_api_repo_llm_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  encoding_json_RawMessage param_3_spill;
  bool param_4_spill;
  char *local_a8;
  uint8 *local_a0;
  uint8 *local_98;
  net_http_Header local_90;
  net_http_Header local_88;
  void *local_80;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_78;
  interface___ (*local_70) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_68;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_60;
  string (*local_58) [1];
  string (*local_50) [1];
  char *local_48;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_40;
  error local_38;
  uint8 *local_28;
  int local_20;
  int iStack_18;
  context_CancelFunc *local_10;
  
  uVar7 = 0;
  uVar8 = 0;
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string token@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???] */
  while (&local_a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_28 = (uint8 *)0x0;
  local_38.data = (void *)uVar8;
  local_38.tab = (runtime_itab *)uVar7;
  local_20 = uVar7;
  iStack_18 = uVar8;
  local_10 = (context_CancelFunc *)uVar7;
  if (param_4) {
    sVar9 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  }
  else {
    sVar9.len = 0x35;
    sVar9.str = &DAT_0112bfe8;
  }
  local_a0 = sVar9.str;
  scene.len = 0xd;
  scene.str = &DAT_010fb479;
  timeout = app_internal_web_repository_api_repo_llm_model_repo_getTimeout(scene);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar12 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar12.~r1;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_40 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar12.~r0,(string)ZEXT816(0),method);
  runtime::runtime_convTslice((__byte)param_3);
  self_00 = github.com/beego/beego/v2/client/httplib::
            github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                      ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_40);
  local_88 = self_00->req->Header;
  sVar10.len = 0xc;
  sVar10.str = "Content-Type";
  sVar10 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar10);
  local_48 = sVar10.str;
  local_50 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_50)[0].len = 0x10;
  (*local_50)[0].str = "application/json";
  s.len = sVar10.len;
  s.str = local_48;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_88,s
                     );
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_50;
  a1.len = sVar9.len;
  a1.str = (char *)local_a0;
  a0.len = 7;
  a0.str = "Bearer ";
  sVar10 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
  local_a8 = sVar10.str;
  local_90 = self_00->req->Header;
  sVar11.len = 0xd;
  sVar11.str = "Authorization";
  sVar11 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar11);
  local_48 = sVar11.str;
  local_58 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_58)[0].len = sVar10.len;
  (*local_58)[0].str = local_a8;
  s_00.len = sVar11.len;
  s_00.str = local_48;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_90,
                      s_00);
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_58;
  pvVar2 = net_http_DefaultTransport.data;
  (self_00->setting).Transport.tab = net_http_DefaultTransport.tab;
  (self_00->setting).Transport.data = pvVar2;
  local_78 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_60 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_60->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar4 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar4->Api).str = (char *)0x0;
  (paVar4->Module).len = 0xd;
  (paVar4->Module).str = &DAT_010fb479;
  local_60->R = paVar4;
  local_78 = local_60;
  iVar1 = (self_00->setting).FilterChains.len;
  newLen = iVar1 + 1;
  oldCap = (self_00->setting).FilterChains.cap;
  local_68 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (self_00->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var13 = runtime::runtime_growslice
                       (local_68,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var13.cap;
    newLen = _Var13.len;
    local_68 = _Var13.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_68 + (iVar1 << 3 & (int)(iVar1 - oldCap) >> 0x3f)),
             newLen - iVar1,&local_78,1);
  (self_00->setting).FilterChains.len = newLen;
  (self_00->setting).FilterChains.cap = oldCap;
  (self_00->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_68;
  mVar14 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)self_00);
  local_80 = mVar14.~r1.data;
  peVar6 = mVar14.~r1.tab;
  local_98 = mVar14.~r0.array;
  if (peVar6 == (error_itab *)0x0) {
    local_38.data = (void *)uVar8;
    local_38.tab = (runtime_itab *)uVar7;
    local_28 = local_98;
    local_20 = mVar14.~r0.len;
    iStack_18 = mVar14.~r0.cap;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar16.~r0.len = local_20;
    mVar16.~r0.array = local_28;
    mVar16.~r0.cap = iStack_18;
    mVar16.~r1.tab = (error_itab *)local_38.tab;
    mVar16.~r1.data = local_38.data;
    mVar16.~r2 = 0;
    return mVar16;
  }
  sVar10 = (*peVar6->Error)(local_80);
  val.len = sVar10.len;
  local_48 = sVar10.str;
  local_70 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_70)[0].tab = (interface____itab *)&string___String_type;
  (*local_70)[0].data = &gostr_llm_model_api_err;
  val.str = local_48;
  pvVar5 = runtime::runtime_convTstring(val);
  (*local_70)[1].tab = (interface____itab *)&string___String_type;
  (*local_70)[1].data = pvVar5;
  args.len = 2;
  args.array = (interface___ *)local_70;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
  err.data = local_80;
  err.tab = (runtime_itab *)peVar6;
  message.len = 0x11;
  message.str = (uint8 *)"llm model api err";
  local_38 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
  local_28 = local_98;
  local_20 = mVar14.~r0.len;
  iStack_18 = mVar14.~r0.cap;
  (*local_10->F)((context_CancelFunc *)local_38.tab);
  mVar15.~r0.len = local_20;
  mVar15.~r0.array = local_28;
  mVar15.~r0.cap = iStack_18;
  mVar15.~r2 = 0x27a0;
  mVar15.~r1.tab = (error_itab *)local_38.tab;
  mVar15.~r1.data = local_38.data;
  return mVar15;
}

