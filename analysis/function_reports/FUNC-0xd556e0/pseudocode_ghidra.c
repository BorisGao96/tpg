// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_tokenize_repo::app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResultTokenize360  (FUNC-0xd556e0, entry 0xd556e0)


/* WARNING: Removing unreachable block (ram,0x00d56180) */
/* WARNING: Removing unreachable block (ram,0x00d55ea0) */
/* WARNING: Removing unreachable block (ram,0x00d55d6c) */
/* WARNING: Removing unreachable block (ram,0x00d55c88) */
/* WARNING: Removing unreachable block (ram,0x00d55cfa) */
/* WARNING: Removing unreachable block (ram,0x00d55da5) */
/* WARNING: Removing unreachable block (ram,0x00d5610a) */
/* WARNING: Removing unreachable block (ram,0x00d55f89) */
/* WARNING: Removing unreachable block (ram,0x00d55ac2) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResultTokenize360(app/internal/web/repository/api_repo/so_model_tokenize_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage messages, int ~r0, int ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021cab00 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/so_model_tokenize_repo/repo_result.go:103
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_tokenize_repo.(*repo).GetResultTokenize360(8,
   struct? {8, 8}, struct? {8, 8}, struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResultTokenize360(core.Context, string,
   json.RawMessage) (int, error, int)
   Golang method in type {@address 00fc8020 *so_model_tokenize_repo.repo} */

multireturn_int_error_int_
app/internal/web/repository/api_repo/so_model_tokenize_repo::
app_internal_web_repository_api_repo_so_model_tokenize_repo___repo__GetResultTokenize360
          (app_internal_web_repository_api_repo_so_model_tokenize_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4)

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
  context_CancelFunc *_context;
  uint uVar10;
  uint newLen;
  int iVar11;
  uint8 *ptr;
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
  encoding_json_RawMessage param_4_spill;
  undefined1 auStackY_5d8 [128];
  string in_stack_fffffffffffffaa8;
  string in_stack_fffffffffffffab8;
  undefined1 local_4d8 [239];
  undefined1 local_3e9;
  undefined8 local_3e8;
  int local_3e0;
  int local_3d8;
  int local_3d0;
  int local_3c8;
  int local_3c0;
  error_itab *local_3b8;
  int local_3b0;
  uint local_3a8;
  uint local_3a0;
  uint8 local_398 [32];
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_378;
  uint8 *local_370;
  uint8 *local_368;
  net_http_Header local_360;
  void *local_358;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_350;
  uint8 *local_348;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_340;
  github_com_pkg_errors_stack *local_338;
  interface___ (*local_330) [2];
  interface___ (*local_328) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_320;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_318;
  string (*local_310) [1];
  interface___ (*local_308) [2];
  char *local_300;
  go_uber_org_zap_SugaredLogger *local_2f8;
  app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenize360Response
  *local_2f0;
  error local_2e8;
  internal_abi_Type *local_2d8;
  string *psStack_2d0;
  internal_abi_Type *local_2c8;
  unsafe_Pointer pvStack_2c0;
  uint8 *local_2b8;
  int iStack_2b0;
  int local_2a8;
  char *local_2a0;
  int iStack_298;
  undefined1 local_290 [304];
  char *local_160;
  int local_158;
  undefined1 local_150 [320];
  context_CancelFunc *local_10;
  
  iVar9 = param_4.len;
  ptr = param_4.array;
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity.SoModelTokenize360Response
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
                       app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity.SoModelTokenize360Params
                       param@[???] */
  uVar12 = 0;
  uVar13 = 0;
  while (local_4d8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_3e9 = 0;
  local_3e0 = 0;
  local_2e8.data = (void *)uVar13;
  local_2e8.tab = (runtime_itab *)uVar12;
  local_3e8 = 0;
  local_10 = (context_CancelFunc *)uVar12;
  bVar3 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar3) {
    sVar14 = runtime::runtime_slicebytetostring(&local_398,ptr,iVar9);
    mVar23.~r0 = runtime::runtime_countrunes(sVar14);
    mVar23.~r1.tab = (error_itab *)0x0;
    mVar23.~r1.data = (unsafe_Pointer)0x0;
    mVar23.~r2 = 0;
    return mVar23;
  }
  local_2f8 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2d8 = &string___String_type;
  psStack_2d0 = &gostr_get_so_model_tokenize_360_params;
  local_2c8 = (internal_abi_Type *)uVar12;
  pvStack_2c0 = (unsafe_Pointer)uVar13;
  sVar14 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,ptr,iVar9);
  pvStack_2c0 = runtime::runtime_convTstring(sVar14);
  local_2c8 = &string___String_type;
  _Var26.len = 2;
  _Var26.array = (interface___ *)&local_2d8;
  _Var26.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_2f8,_Var26);
  sVar15 = app_internal_web_repository_api_repo_so_model_tokenize_repo_getDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,(string)param_3);
  a1.len = 0xb;
  a1.str = "/360_tokens";
  sVar14 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar15,a1);
  local_3b0 = sVar14.len;
  local_348 = (uint8 *)sVar14.str;
  if (param_3.len < 3) {
    cVar4 = '\0';
  }
  else {
    cVar4 = runtime::runtime_memequal(param_3.str,"gpt",3);
    sVar14.len = local_3b0;
    sVar14.str = (char *)local_348;
  }
  local_3b0 = sVar14.len;
  local_348 = (uint8 *)sVar14.str;
  if (cVar4 == '\0') {
                    /* Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
    runtime::runtime_duffzero_0047433d(local_150);
    pmVar5 = (*((self->admManageApi).tab)->GetModelConfig)
                       ((self->admManageApi).data,param_2.tab,
                        (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)
                        in_stack_fffffffffffffaa8,in_stack_fffffffffffffab8);
    runtime::runtime_duffcopy_00474628(local_150,auStackY_5d8 + 0x80);
    runtime::runtime_duffcopy_00474628(local_290,local_150);
    sVar14.len = local_3b0;
    sVar14.str = (char *)local_348;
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
  local_3b0 = sVar14.len;
  local_348 = (uint8 *)sVar14.str;
  local_2b8 = ptr;
  iStack_2b0 = iVar9;
  local_2a8 = param_4.cap;
  local_2a0 = local_160;
  iStack_298 = local_158;
  pvVar6 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity
                       ::
                       app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenize360Params___Struct_type
                       .Type,&local_2b8);
  v.data = pvVar6;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity::
           app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenize360Params___Struct_type
  ;
  mVar24 = encoding/json::encoding_json_Marshal(v);
  local_358 = mVar24.~r1.data;
  local_3b8 = mVar24.~r1.tab;
  local_3c0 = mVar24.~r0.cap;
  local_3c8 = mVar24.~r0.len;
  local_368 = mVar24.~r0.array;
  if (local_3b8 != (error_itab *)0x0) {
    sVar14 = (*local_3b8->Error)(local_358);
    local_3a0 = sVar14.len;
    local_300 = sVar14.str;
    local_308 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_308)[0].tab = (interface____itab *)&string___String_type;
    (*local_308)[0].data = &gostr_post_so_model_tokenize_360_marsh;
    val.len = local_3a0;
    val.str = local_300;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_308)[1].tab = (interface____itab *)&string___String_type;
    (*local_308)[1].data = pvVar6;
    args.len = 2;
    args.array = (interface___ *)local_308;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_358;
    err.tab = (runtime_itab *)local_3b8;
    message.len = 0x2c;
    message.str = (uint8 *)"post so model tokenize 360 marshal param err";
    eVar16 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_2e8.tab = eVar16.tab;
    auVar1._16_8_ = 0x27a6;
    auVar1._8_8_ = eVar16.data;
    auVar1._0_8_ = local_2e8.tab;
    auVar1._24_8_ = 0;
    return (multireturn_int_error_int_)(auVar1 << 0x40);
  }
  sVar15.len = 0x15;
  sVar15.str = (uint8 *)"so_model_tokenize_360";
  timeout = app_internal_web_repository_api_repo_so_model_tokenize_repo_getTimeout(sVar15);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar18 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar18.~r1;
  local_3e9 = 1;
  rawurl.len = local_3b0;
  rawurl.str = local_348;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_350 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar18.~r0,rawurl,method);
  local_360 = local_350->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_3a0 = sVar14.len;
  local_300 = sVar14.str;
  local_310 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_310)[0].len = 0x10;
  (*local_310)[0].str = "application/json";
  s_00.len = local_3a0;
  s_00.str = local_300;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_360,
                      s_00);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_310;
  val_01.len = local_3c8;
  val_01.array = local_368;
  val_01.cap = local_3c0;
  runtime::runtime_convTslice(val_01);
  local_378 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_350);
  (local_378->setting).Retries = 1;
  pvVar2 = net_http_DefaultTransport.data;
  (local_378->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_378->setting).Transport.data = pvVar2;
  local_340 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_318 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_318->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar8 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar8->Api).len = local_3b0;
  (paVar8->Api).str = (char *)local_348;
  (paVar8->Module).len = 0x15;
  (paVar8->Module).str = "so_model_tokenize_360";
  local_318->R = paVar8;
  local_340 = local_318;
  local_3a0 = (local_378->setting).FilterChains.len;
  newLen = local_3a0 + 1;
  local_3a8 = (local_378->setting).FilterChains.cap;
  local_320 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_378->setting).FilterChains.array;
  if (local_3a8 < newLen) {
    _Var19 = runtime::runtime_growslice
                       (local_320,newLen,local_3a8,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    local_3a8 = _Var19.cap;
    newLen = _Var19.len;
    local_320 = _Var19.array;
  }
  iVar11 = local_3a0 - local_3a8;
  dstLen = newLen - local_3a0;
  uVar10 = local_3a0 << 3;
  local_3a0 = newLen;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_320 + (uVar10 & iVar11 >> 0x3f)),dstLen,&local_340,1);
  (local_378->setting).FilterChains.len = local_3a0;
  (local_378->setting).FilterChains.cap = local_3a8;
  (local_378->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_320;
  mVar25 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_378);
  local_358 = mVar25.~r1.data;
  local_3b8 = mVar25.~r1.tab;
  local_3d0 = mVar25.~r0.cap;
  local_3d8 = mVar25.~r0.len;
  local_370 = mVar25.~r0.array;
  if (local_3b8 == (error_itab *)0x0) {
    local_2f0 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity
                            ::
                            app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenize360Response___Struct_type
                            .Type);
    data.len = local_3d8;
    data.array = local_370;
    data.cap = local_3d0;
    v_00.data = local_2f0;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/so_model_tokenize_repo/so_model_tokenize_entity
                ::
                _app_internal_web_repository_api_repo_so_model_tokenize_repo_so_model_tokenize_entity_SoModelTokenize360Response___Pointer_type
    ;
    eVar17 = encoding/json::encoding_json_Unmarshal(data,v_00);
    if (eVar17.tab == (error_itab *)0x0) {
      runtime::runtime_convT64(local_2f0->InputTokenNumOrg);
      _context = (context_CancelFunc *)
                 (*(param_2.tab)->Set)
                           (param_2.data,in_stack_fffffffffffffaa8,
                            (interface___)in_stack_fffffffffffffab8);
      local_3e0 = local_2f0->InputTokenNum;
      local_3e8 = 0;
      local_3e9 = 0;
      local_2e8.tab = (runtime_itab *)uVar12;
      local_2e8.data = (void *)uVar13;
      (*local_10->F)(_context);
      mVar22.~r1.tab = (error_itab *)local_2e8.tab;
      mVar22.~r0 = local_3e0;
      mVar22.~r2 = local_3e8;
      mVar22.~r1.data = local_2e8.data;
      return mVar22;
    }
    local_330 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_330)[0].tab = (interface____itab *)&string___String_type;
    (*local_330)[0].data = &gostr_unmarshal_so_model_tokenize_360_r;
    sVar14 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_370,local_3d8);
    pvVar6 = runtime::runtime_convTstring(sVar14);
    (*local_330)[1].tab = (interface____itab *)&string___String_type;
    (*local_330)[1].data = pvVar6;
    args_01.len = 2;
    args_01.array = (interface___ *)local_330;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_338 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_2e8.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_2e8.data)->msg).len = 0x2c;
    (((github_com_pkg_errors_fundamental *)local_2e8.data)->msg).str = &DAT_011245dc;
    ((github_com_pkg_errors_fundamental *)local_2e8.data)->stack =
         (github_com_pkg_errors_stack *)local_338;
    local_3e0 = 0;
    local_2e8.tab =
         (runtime_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_3e8 = 0x27a8;
    local_3e9 = 0;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar21.~r1.tab = (error_itab *)local_2e8.tab;
    mVar21.~r0 = local_3e0;
    mVar21.~r2 = local_3e8;
    mVar21.~r1.data = local_2e8.data;
    return mVar21;
  }
  sVar14 = (*local_3b8->Error)(local_358);
  substr.len = 0x10;
  substr.str = "context canceled";
  iVar9 = strings::strings_Index(sVar14,substr);
  if (iVar9 < 0) {
    sVar14 = (*local_3b8->Error)(local_358);
    local_3a0 = sVar14.len;
    local_300 = sVar14.str;
    local_328 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_328)[0].tab = (interface____itab *)&string___String_type;
    (*local_328)[0].data = &gostr_post_so_model_tokenize_360_api_e;
    val_00.len = local_3a0;
    val_00.str = local_300;
    pvVar6 = runtime::runtime_convTstring(val_00);
    (*local_328)[1].tab = (interface____itab *)&string___String_type;
    (*local_328)[1].data = pvVar6;
    args_00.len = 2;
    args_00.array = (interface___ *)local_328;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  }
  eVar16.data = local_358;
  eVar16.tab = (runtime_itab *)local_3b8;
  message_00.len = 0x22;
  message_00.str = (uint8 *)"post so model tokenize 360 api err";
  local_2e8 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar16,message_00);
  local_3e0 = 0;
  local_3e8 = 0x27a7;
  local_3e9 = 0;
  (*local_10->F)((context_CancelFunc *)local_2e8.tab);
  mVar20.~r1.tab = (error_itab *)local_2e8.tab;
  mVar20.~r0 = local_3e0;
  mVar20.~r2 = local_3e8;
  mVar20.~r1.data = local_2e8.data;
  return mVar20;
}

