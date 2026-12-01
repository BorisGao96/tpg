// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_tokenize_repo::app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResult  (FUNC-0xd54ae0, entry 0xd54ae0)


/* WARNING: Removing unreachable block (ram,0x00d55540) */
/* WARNING: Removing unreachable block (ram,0x00d55260) */
/* WARNING: Removing unreachable block (ram,0x00d5512c) */
/* WARNING: Removing unreachable block (ram,0x00d55048) */
/* WARNING: Removing unreachable block (ram,0x00d550ba) */
/* WARNING: Removing unreachable block (ram,0x00d55165) */
/* WARNING: Removing unreachable block (ram,0x00d554ca) */
/* WARNING: Removing unreachable block (ram,0x00d55349) */
/* WARNING: Removing unreachable block (ram,0x00d54e82) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResult(app/internal/web/repository/api_repo/so_model_tokenize_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType, string messages,
   int ~r0, int ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021caaa8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result.go:50
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string, string) (int,
   error, int)
   Golang method in type {@address 00fc8020 *so_model_tokenize_repo.repo} */

multireturn_int_error_int_
app/internal/web/repository/api_repo/so_model_tokenize_repo::
app_internal_web_repository_api_repo_so_model_tokenize_repo___repo__GetResult
          (app_internal_web_repository_api_repo_so_model_tokenize_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,string param_4)

{
  undefined1 auVar1 [32];
  void *pvVar2;
  bool bVar3;
  char cVar4;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar5;
  unsafe_Pointer pvVar6;
  time_Duration timeout;
  undefined8 *puVar7;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar8;
  int iVar9;
  uint uVar10;
  uint newLen;
  int iVar11;
  int dstLen;
  undefined8 uVar12;
  undefined8 uVar13;
  string sVar14;
  string sVar15;
  any v;
  string val;
  error eVar16;
  error err;
  context_Context parent;
  string s;
  string val_00;
  error eVar17;
  multireturn_context_Context_context_CancelFunc___ mVar18;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var19;
  __byte data;
  multireturn_int_error_int_ mVar20;
  multireturn_int_error_int_ mVar21;
  multireturn_int_error_int_ mVar22;
  multireturn_int_error_int_ mVar23;
  multireturn___byte_error_ mVar24;
  multireturn___uint8_error_ mVar25;
  string a1;
  any v_00;
  string message;
  string rawurl;
  string s_00;
  string substr;
  string message_00;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ _Var26;
  app_internal_web_repository_api_repo_so_model_tokenize_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string param_4_spill;
  undefined1 auStackY_5b0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffad0;
  string in_stack_fffffffffffffae0;
  undefined1 local_4b0 [239];
  undefined1 local_3c1;
  undefined8 local_3c0;
  int local_3b8;
  int local_3b0;
  int local_3a8;
  int local_3a0;
  int local_398;
  error_itab *local_390;
  int local_388;
  uint local_380;
  uint local_378;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_370;
  uint8 *local_368;
  uint8 *local_360;
  net_http_Header local_358;
  void *local_350;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_348;
  uint8 *local_340;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_338;
  github_com_pkg_errors_stack *local_330;
  interface___ (*local_328) [2];
  interface___ (*local_320) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_318;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_310;
  string (*local_308) [1];
  interface___ (*local_300) [2];
  char *local_2f8;
  go_uber_org_zap_SugaredLogger *local_2f0;
  app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenizeResponse
  *local_2e8;
  error local_2e0;
  char *local_2d0;
  int iStack_2c8;
  char *local_2c0;
  int iStack_2b8;
  internal_abi_Type *local_2b0;
  string *psStack_2a8;
  internal_abi_Type *local_2a0;
  unsafe_Pointer pvStack_298;
  undefined1 local_290 [304];
  char *local_160;
  int local_158;
  undefined1 local_150 [320];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity.SoModelTokenizeResponse
                       * &response@[???]
                       Unresolved local var: string domain@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: string tokenType@[DW_OP_reg5(RDI); DW_OP_piece: 8;
                       DW_OP_reg4(RSI); DW_OP_piece: 8]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity.SoModelTokenizeParams
                       param@[???] */
  uVar12 = 0;
  uVar13 = 0;
  while (local_4b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_3c1 = 0;
  local_3b8 = 0;
  local_2e0.data = (void *)uVar13;
  local_2e0.tab = (runtime_itab *)uVar12;
  local_3c0 = 0;
  local_10 = (context_CancelFunc *)uVar12;
  bVar3 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar3) {
    mVar23.~r1.data = (unsafe_Pointer)0x0;
    mVar23.~r2 = 0;
    mVar23.~r0 = 0;
    mVar23.~r1.tab = (error_itab *)0x0;
    return mVar23;
  }
  local_2f0 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2b0 = &string___String_type;
  psStack_2a8 = &gostr_get_so_model_tokenize_params_;
  local_2a0 = (internal_abi_Type *)uVar12;
  pvStack_298 = (unsafe_Pointer)uVar13;
  pvStack_298 = runtime::runtime_convTstring(param_4);
  local_2a0 = &string___String_type;
  _Var26.len = 2;
  _Var26.array = (interface___ *)&local_2b0;
  _Var26.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_2f0,_Var26);
  sVar14 = app_internal_web_repository_api_repo_so_model_tokenize_repo_getDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,(string)param_3);
  a1.len = 9;
  a1.str = "/tokenize";
  sVar15 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar14,a1);
  local_388 = sVar15.len;
  local_340 = (uint8 *)sVar15.str;
  if (param_3.len < 3) {
    cVar4 = '\0';
  }
  else {
    cVar4 = runtime::runtime_memequal(param_3.str,"gpt",3);
    sVar15.len = local_388;
    sVar15.str = (char *)local_340;
  }
  local_388 = sVar15.len;
  local_340 = (uint8 *)sVar15.str;
  if (cVar4 == '\0') {
                    /* Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
    runtime::runtime_duffzero_0047433d(local_150);
    pmVar5 = (*((self->admManageApi).tab)->GetModelConfig)
                       ((self->admManageApi).data,param_2.tab,in_stack_fffffffffffffad0,
                        in_stack_fffffffffffffae0);
    runtime::runtime_duffcopy_00474628(local_150,auStackY_5b0 + 0x80);
    runtime::runtime_duffcopy_00474628(local_290,local_150);
    sVar15.len = local_388;
    sVar15.str = (char *)local_340;
    if (pmVar5 == (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                   *)0x0) {
      if (local_158 == 0) {
        local_158 = 4;
        local_160 = &DAT_010eaa1b;
      }
    }
    else {
      local_158 = 4;
      local_160 = &DAT_010eaa1b;
    }
  }
  else {
    local_160 = param_3.str;
    local_158 = param_3.len;
  }
  local_388 = sVar15.len;
  local_340 = (uint8 *)sVar15.str;
  local_2d0 = param_4.str;
  iStack_2c8 = param_4.len;
  local_2c0 = local_160;
  iStack_2b8 = local_158;
  pvVar6 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity
                       ::
                       app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenizeParams___Struct_type
                       .Type,&local_2d0);
  v.data = pvVar6;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity::
           app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenizeParams___Struct_type
  ;
  mVar24 = encoding/json::encoding_json_Marshal(v);
  local_350 = mVar24.~r1.data;
  local_390 = mVar24.~r1.tab;
  local_398 = mVar24.~r0.cap;
  local_3a0 = mVar24.~r0.len;
  local_360 = mVar24.~r0.array;
  if (local_390 != (error_itab *)0x0) {
    sVar15 = (*local_390->Error)(local_350);
    local_378 = sVar15.len;
    local_2f8 = sVar15.str;
    local_300 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_300)[0].tab = (interface____itab *)&string___String_type;
    (*local_300)[0].data = &gostr_post_so_model_tokenize_marshal_p;
    val.len = local_378;
    val.str = local_2f8;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_300)[1].tab = (interface____itab *)&string___String_type;
    (*local_300)[1].data = pvVar6;
    args.len = 2;
    args.array = (interface___ *)local_300;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_350;
    err.tab = (runtime_itab *)local_390;
    message.len = 0x28;
    message.str = (uint8 *)"post so model tokenize marshal param err";
    eVar16 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_2e0.tab = eVar16.tab;
    auVar1._16_8_ = 0x27a6;
    auVar1._8_8_ = eVar16.data;
    auVar1._0_8_ = local_2e0.tab;
    auVar1._24_8_ = 0;
    return (multireturn_int_error_int_)(auVar1 << 0x40);
  }
  sVar14.len = 0x11;
  sVar14.str = (uint8 *)"so_model_tokenize";
  timeout = app_internal_web_repository_api_repo_so_model_tokenize_repo_getTimeout(sVar14);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar18 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar18.~r1;
  local_3c1 = 1;
  rawurl.len = local_388;
  rawurl.str = local_340;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_348 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar18.~r0,rawurl,method);
  local_358 = local_348->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar15 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_378 = sVar15.len;
  local_2f8 = sVar15.str;
  local_308 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_308)[0].len = 0x10;
  (*local_308)[0].str = "application/json";
  s_00.len = local_378;
  s_00.str = local_2f8;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_358,
                      s_00);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_308;
  val_01.len = local_3a0;
  val_01.array = local_360;
  val_01.cap = local_398;
  runtime::runtime_convTslice(val_01);
  local_370 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_348);
  (local_370->setting).Retries = 1;
  pvVar2 = net_http_DefaultTransport.data;
  (local_370->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_370->setting).Transport.data = pvVar2;
  local_338 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_310 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_310->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar8 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar8->Api).len = local_388;
  (paVar8->Api).str = (char *)local_340;
  (paVar8->Module).len = 0x11;
  (paVar8->Module).str = "so_model_tokenize";
  local_310->R = paVar8;
  local_338 = local_310;
  local_378 = (local_370->setting).FilterChains.len;
  newLen = local_378 + 1;
  local_380 = (local_370->setting).FilterChains.cap;
  local_318 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_370->setting).FilterChains.array;
  if (local_380 < newLen) {
    _Var19 = runtime::runtime_growslice
                       (local_318,newLen,local_380,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    local_380 = _Var19.cap;
    newLen = _Var19.len;
    local_318 = _Var19.array;
  }
  iVar11 = local_378 - local_380;
  dstLen = newLen - local_378;
  uVar10 = local_378 << 3;
  local_378 = newLen;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_318 + (uVar10 & iVar11 >> 0x3f)),dstLen,&local_338,1);
  (local_370->setting).FilterChains.len = local_378;
  (local_370->setting).FilterChains.cap = local_380;
  (local_370->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_318;
  mVar25 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_370);
  local_350 = mVar25.~r1.data;
  local_390 = mVar25.~r1.tab;
  local_3a8 = mVar25.~r0.cap;
  local_3b0 = mVar25.~r0.len;
  local_368 = mVar25.~r0.array;
  if (local_390 == (error_itab *)0x0) {
    local_2e8 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity
                            ::
                            app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenizeResponse___Struct_type
                            .Type);
    data.len = local_3b0;
    data.array = local_368;
    data.cap = local_3a8;
    v_00.data = local_2e8;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity
                ::
                _app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenizeResponse___Pointer_type
    ;
    eVar17 = encoding/json::encoding_json_Unmarshal(data,v_00);
    if (eVar17.tab == (error_itab *)0x0) {
      local_3b8 = local_2e8->TokenNum;
      local_3c0 = 0;
      local_3c1 = 0;
      local_2e0.tab = (runtime_itab *)uVar12;
      local_2e0.data = (void *)uVar13;
      (*local_10->F)((context_CancelFunc *)local_10->F);
      mVar22.~r1.tab = (error_itab *)local_2e0.tab;
      mVar22.~r0 = local_3b8;
      mVar22.~r2 = local_3c0;
      mVar22.~r1.data = local_2e0.data;
      return mVar22;
    }
    local_328 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_328)[0].tab = (interface____itab *)&string___String_type;
    (*local_328)[0].data = &gostr_unmarshal_so_model_tokenize_resp;
    sVar15 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_368,local_3b0);
    pvVar6 = runtime::runtime_convTstring(sVar15);
    (*local_328)[1].tab = (interface____itab *)&string___String_type;
    (*local_328)[1].data = pvVar6;
    args_01.len = 2;
    args_01.array = (interface___ *)local_328;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_330 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_2e0.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_2e0.data)->msg).len = 0x28;
    (((github_com_pkg_errors_fundamental *)local_2e0.data)->msg).str = &DAT_0111fe57;
    ((github_com_pkg_errors_fundamental *)local_2e0.data)->stack =
         (github_com_pkg_errors_stack *)local_330;
    local_3b8 = 0;
    local_2e0.tab =
         (runtime_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_3c0 = 0x27a8;
    local_3c1 = 0;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar21.~r1.tab = (error_itab *)local_2e0.tab;
    mVar21.~r0 = local_3b8;
    mVar21.~r2 = local_3c0;
    mVar21.~r1.data = local_2e0.data;
    return mVar21;
  }
  sVar15 = (*local_390->Error)(local_350);
  substr.len = 0x10;
  substr.str = "context canceled";
  iVar9 = strings::strings_Index(sVar15,substr);
  if (iVar9 < 0) {
    sVar15 = (*local_390->Error)(local_350);
    local_378 = sVar15.len;
    local_2f8 = sVar15.str;
    local_320 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_320)[0].tab = (interface____itab *)&string___String_type;
    (*local_320)[0].data = &gostr_post_so_model_tokenize_api_err;
    val_00.len = local_378;
    val_00.str = local_2f8;
    pvVar6 = runtime::runtime_convTstring(val_00);
    (*local_320)[1].tab = (interface____itab *)&string___String_type;
    (*local_320)[1].data = pvVar6;
    args_00.len = 2;
    args_00.array = (interface___ *)local_320;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  }
  eVar16.data = local_350;
  eVar16.tab = (runtime_itab *)local_390;
  message_00.len = 0x1e;
  message_00.str = (uint8 *)"post so model tokenize api err";
  local_2e0 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar16,message_00);
  local_3b8 = 0;
  local_3c0 = 0x27a7;
  local_3c1 = 0;
  (*local_10->F)((context_CancelFunc *)local_2e0.tab);
  mVar20.~r1.tab = (error_itab *)local_2e0.tab;
  mVar20.~r0 = local_3b8;
  mVar20.~r2 = local_3c0;
  mVar20.~r1.data = local_2e0.data;
  return mVar20;
}

