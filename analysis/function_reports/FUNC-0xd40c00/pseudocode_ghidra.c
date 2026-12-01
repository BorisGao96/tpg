// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_tokenize_repo::app/internal/web/repository/api_repo/openai_tokenize_repo.(*repo).GetResult  (FUNC-0xd40c00, entry 0xd40c00)


/* WARNING: Removing unreachable block (ram,0x00d41603) */
/* WARNING: Removing unreachable block (ram,0x00d41375) */
/* WARNING: Removing unreachable block (ram,0x00d4124c) */
/* WARNING: Removing unreachable block (ram,0x00d411a8) */
/* WARNING: Removing unreachable block (ram,0x00d41285) */
/* WARNING: Removing unreachable block (ram,0x00d4158c) */
/* WARNING: Removing unreachable block (ram,0x00d41429) */
/* WARNING: Removing unreachable block (ram,0x00d41002) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_tokenize_repo.(*repo).GetResult(app/internal/web/repository/api_repo/openai_tokenize_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage messages, string text, string source, int ~r0, int ~r0, error ~r1, error
   ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c9080 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/openai_tokenize_repo/repo_result.go:46
   Golang stacktrace signature: [partial] func
   app/internal/web/repository/api_repo/openai_tokenize_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8, 8}, struct? {8, 8}, ...) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string,
   json.RawMessage, string, string) (int, error, int)
   Golang method in type {@address 00faa320 *openai_tokenize_repo.repo} */

multireturn_int_error_int_
app/internal/web/repository/api_repo/openai_tokenize_repo::
app_internal_web_repository_api_repo_openai_tokenize_repo___repo__GetResult
          (app_internal_web_repository_api_repo_openai_tokenize_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4,string param_5,string param_6)

{
  int iVar1;
  undefined1 auVar2 [32];
  undefined1 auVar3 [32];
  undefined1 auVar4 [32];
  char cVar5;
  uint uVar6;
  unsafe_Pointer pvVar7;
  time_Duration timeout;
  undefined8 *puVar8;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar9;
  char *pcVar10;
  uint oldCap;
  uint uVar11;
  int iVar12;
  error_itab *peVar13;
  int dstLen;
  uint8 *puVar14;
  int iVar15;
  string sVar16;
  string a0;
  any v;
  string val;
  error eVar17;
  error err;
  string scene;
  context_Context parent;
  string sVar18;
  string val_00;
  error eVar19;
  multireturn_context_Context_context_CancelFunc___ mVar20;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var21;
  __byte data;
  multireturn_int_error_int_ mVar22;
  multireturn___byte_error_ mVar23;
  multireturn___uint8_error_ mVar24;
  any v_00;
  string message;
  string rawurl;
  string s;
  string message_00;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ _Var25;
  __interface___ _Var26;
  app_internal_web_repository_api_repo_openai_tokenize_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  encoding_json_RawMessage param_4_spill;
  uint local_120;
  uint8 *local_118;
  uint8 *local_110;
  net_http_Header local_108;
  void *local_100;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_f8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_f0;
  uint8 *local_e8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_e0;
  github_com_pkg_errors_stack *local_d8;
  interface___ (*local_d0) [2];
  interface___ (*local_c8) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_c0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_b8;
  string (*local_b0) [1];
  interface___ (*local_a8) [2];
  char *local_a0;
  go_uber_org_zap_SugaredLogger *local_98;
  app_internal_web_repository_api_repo_openai_tokenize_repo_openai_tokenize_entity_OpenaiTokenizeResponse
  *local_90;
  error local_88;
  internal_abi_Type *local_78;
  string *psStack_70;
  internal_abi_Type *local_68;
  unsafe_Pointer pvStack_60;
  uint8 *local_58;
  uint8 *puStack_50;
  int local_48;
  uint8 *local_40;
  int iStack_38;
  char *local_30;
  int iStack_28;
  char *local_20;
  uint uStack_18;
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity.OpenaiTokenizeResponse
                       * &response@[???]
                       Unresolved local var: string domain@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity.OpenaiTokenizeParams
                       param@[???] */
  uVar6 = param_3.len;
  pcVar10 = param_3.str;
  puVar14 = (uint8 *)0x0;
  iVar15 = 0;
  while (&local_120 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_88.data = (void *)iVar15;
  local_88.tab = (runtime_itab *)puVar14;
  local_10 = (context_CancelFunc *)puVar14;
  if ((param_6.len == 8) && (*(int *)param_6.str == 0x736567617373656d)) {
    local_98 = (go_uber_org_zap_SugaredLogger *)
               app/internal/pkg/log::app_internal_pkg_log_NewLogger
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_78 = &string___String_type;
    psStack_70 = &gostr_get_openai_tokenize_params_;
    local_68 = (internal_abi_Type *)puVar14;
    pvStack_60 = (unsafe_Pointer)iVar15;
    sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,param_4.array,param_4.len);
    pvStack_60 = runtime::runtime_convTstring(sVar16);
    local_68 = &string___String_type;
    _Var25.len = 2;
    _Var25.array = (interface___ *)&local_78;
    _Var25.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_98,_Var25);
  }
  else {
    local_98 = (go_uber_org_zap_SugaredLogger *)
               app/internal/pkg/log::app_internal_pkg_log_NewLogger
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_78 = &string___String_type;
    psStack_70 = &gostr_get_openai_tokenize_params_;
    local_68 = (internal_abi_Type *)puVar14;
    pvStack_60 = (unsafe_Pointer)iVar15;
    pvStack_60 = runtime::runtime_convTstring(param_5);
    local_68 = &string___String_type;
    _Var26.len = 2;
    _Var26.array = (interface___ *)&local_78;
    _Var26.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_98,_Var26);
  }
  if (((int)uVar6 < 3) || (cVar5 = runtime::runtime_memequal(pcVar10,"gpt",3), cVar5 == '\0')) {
    uVar6 = 0xd;
    pcVar10 = "gpt-3.5-turbo";
  }
  local_120 = uVar6;
  local_a0 = pcVar10;
  a0 = app_internal_web_repository_api_repo_openai_tokenize_repo_getDomain();
  if (a0.len == 0) {
    a0.len = 0x19;
    a0.str = &DAT_0110a4c7;
  }
  sVar16.len = 6;
  sVar16.str = "/count";
  sVar16 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)a0,sVar16);
  local_e8 = (uint8 *)sVar16.str;
  local_30 = param_6.str;
  iStack_28 = param_6.len;
  local_20 = local_a0;
  uStack_18 = local_120;
  if ((param_6.len == 8) && (*(int *)param_6.str == 0x736567617373656d)) {
    local_58 = param_4.array;
    puStack_50 = (uint8 *)param_4.len;
    local_48 = param_4.cap;
    local_40 = puVar14;
    iStack_38 = iVar15;
  }
  else {
    local_40 = (uint8 *)param_5.str;
    iStack_38 = param_5.len;
    local_58 = puVar14;
    puStack_50 = puVar14;
    local_48 = iVar15;
  }
  pvVar7 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity
                       ::
                       app_internal_web_repository_api_repo_openai_tokenize_repo_openai_tokenize_entity_OpenaiTokenizeParams___Struct_type
                       .Type,&local_58);
  v.data = pvVar7;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity::
           app_internal_web_repository_api_repo_openai_tokenize_repo_openai_tokenize_entity_OpenaiTokenizeParams___Struct_type
  ;
  mVar23 = encoding/json::encoding_json_Marshal(v);
  local_100 = mVar23.~r1.data;
  peVar13 = mVar23.~r1.tab;
  val_01.cap = mVar23.~r0.cap;
  val_01.len = mVar23.~r0.len;
  local_110 = mVar23.~r0.array;
  if (peVar13 != (error_itab *)0x0) {
    sVar16 = (*peVar13->Error)(local_100);
    local_120 = sVar16.len;
    local_a0 = sVar16.str;
    local_a8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_a8)[0].tab = (interface____itab *)&string___String_type;
    (*local_a8)[0].data = &gostr_post_openai_tokenize_marshal_par;
    val.len = local_120;
    val.str = local_a0;
    pvVar7 = runtime::runtime_convTstring(val);
    (*local_a8)[1].tab = (interface____itab *)&string___String_type;
    (*local_a8)[1].data = pvVar7;
    args.len = 2;
    args.array = (interface___ *)local_a8;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_100;
    err.tab = (runtime_itab *)peVar13;
    message.len = 0x26;
    message.str = (uint8 *)"post openai tokenize marshal param err";
    eVar17 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_88.tab = eVar17.tab;
    auVar2._16_8_ = 0x27ba;
    auVar2._8_8_ = eVar17.data;
    auVar2._0_8_ = local_88.tab;
    auVar2._24_8_ = 0;
    return (multireturn_int_error_int_)(auVar2 << 0x40);
  }
  scene.len = 0xf;
  scene.str = (uint8 *)"openai_tokenize";
  timeout = app_internal_web_repository_api_repo_openai_tokenize_repo_getTimeout(scene);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar20 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar20.~r1;
  rawurl.len = sVar16.len;
  rawurl.str = local_e8;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_f0 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar20.~r0,rawurl,method);
  local_108 = local_f0->req->Header;
  sVar18.len = 0xc;
  sVar18.str = "Content-Type";
  sVar18 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar18);
  local_120 = sVar18.len;
  local_a0 = sVar18.str;
  local_b0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_b0)[0].len = 0x10;
  (*local_b0)[0].str = "application/json";
  s.len = local_120;
  s.str = local_a0;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_108,
                      s);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_b0;
  val_01.array = local_110;
  runtime::runtime_convTslice(val_01);
  local_f8 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_f0);
  local_e0 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_b8 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_b8->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar9 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar9->Api).len = sVar16.len;
  (paVar9->Api).str = (char *)local_e8;
  (paVar9->Module).len = 0xf;
  (paVar9->Module).str = "openai_tokenize";
  local_b8->R = paVar9;
  local_e0 = local_b8;
  local_120 = (local_f8->setting).FilterChains.len;
  uVar6 = local_120 + 1;
  oldCap = (local_f8->setting).FilterChains.cap;
  local_c0 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_f8->setting).FilterChains.array;
  if (oldCap < uVar6) {
    _Var21 = runtime::runtime_growslice
                       (local_c0,uVar6,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var21.cap;
    uVar6 = _Var21.len;
    local_c0 = _Var21.array;
  }
  iVar12 = local_120 - oldCap;
  dstLen = uVar6 - local_120;
  uVar11 = local_120 << 3;
  local_120 = oldCap;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_c0 + (uVar11 & iVar12 >> 0x3f)),dstLen,&local_e0,1);
  (local_f8->setting).FilterChains.len = uVar6;
  (local_f8->setting).FilterChains.cap = local_120;
  (local_f8->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_c0;
  mVar24 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_f8);
  local_100 = mVar24.~r1.data;
  peVar13 = mVar24.~r1.tab;
  data.cap = mVar24.~r0.cap;
  data.len = mVar24.~r0.len;
  local_118 = mVar24.~r0.array;
  if (peVar13 != (error_itab *)0x0) {
    sVar16 = (*peVar13->Error)(local_100);
    local_120 = sVar16.len;
    local_a0 = sVar16.str;
    local_c8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_c8)[0].tab = (interface____itab *)&string___String_type;
    (*local_c8)[0].data = &gostr_post_openai_tokenize_api_err;
    val_00.len = local_120;
    val_00.str = local_a0;
    pvVar7 = runtime::runtime_convTstring(val_00);
    (*local_c8)[1].tab = (interface____itab *)&string___String_type;
    (*local_c8)[1].data = pvVar7;
    args_00.len = 2;
    args_00.array = (interface___ *)local_c8;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    eVar17.data = local_100;
    eVar17.tab = (runtime_itab *)peVar13;
    message_00.len = 0x1c;
    message_00.str = (uint8 *)"post openai tokenize api err";
    local_88 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar17,message_00);
    (*local_10->F)((context_CancelFunc *)local_88.tab);
    auVar3._16_8_ = 0x27bb;
    auVar3._8_8_ = local_88.data;
    auVar3._0_8_ = local_88.tab;
    auVar3._24_8_ = 0;
    return (multireturn_int_error_int_)(auVar3 << 0x40);
  }
  local_90 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity
                         ::
                         app_internal_web_repository_api_repo_openai_tokenize_repo_openai_tokenize_entity_OpenaiTokenizeResponse___Struct_type
                         .Type);
  (local_90->TokenModel).str = (char *)0x0;
  data.array = local_118;
  v_00.data = local_90;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_tokenize_repo/openai_tokenize_entity::
              _app_internal_web_repository_api_repo_openai_tokenize_repo_openai_tokenize_entity_OpenaiTokenizeResponse___Pointer_type
  ;
  eVar19 = encoding/json::encoding_json_Unmarshal(data,v_00);
  if (eVar19.tab == (error_itab *)0x0) {
    iVar1 = local_90->TokenNum;
    local_88.tab = (runtime_itab *)puVar14;
    local_88.data = (void *)iVar15;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar22.~r1.tab = (error_itab *)local_88.tab;
    mVar22.~r0 = iVar1;
    mVar22.~r1.data = local_88.data;
    mVar22.~r2 = 0;
    return mVar22;
  }
  local_d0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_d0)[0].tab = (interface____itab *)&string___String_type;
  (*local_d0)[0].data = &gostr_unmarshal_openai_tokenize_respon;
  sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_118,data.len);
  pvVar7 = runtime::runtime_convTstring(sVar16);
  (*local_d0)[1].tab = (interface____itab *)&string___String_type;
  (*local_d0)[1].data = pvVar7;
  args_01.len = 2;
  args_01.array = (interface___ *)local_d0;
  args_01.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
  local_d8 = github.com/pkg/errors::github_com_pkg_errors_callers();
  local_88.data =
       runtime::runtime_newobject
                 (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
  (((github_com_pkg_errors_fundamental *)local_88.data)->msg).len = 0x26;
  (((github_com_pkg_errors_fundamental *)local_88.data)->msg).str = &DAT_0111d336;
  ((github_com_pkg_errors_fundamental *)local_88.data)->stack =
       (github_com_pkg_errors_stack *)local_d8;
  local_88.tab = (runtime_itab *)
                 &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab
  ;
  (*local_10->F)((context_CancelFunc *)local_10->F);
  auVar4._16_8_ = 0x27bc;
  auVar4._8_8_ = local_88.data;
  auVar4._0_8_ = local_88.tab;
  auVar4._24_8_ = 0;
  return (multireturn_int_error_int_)(auVar4 << 0x40);
}

