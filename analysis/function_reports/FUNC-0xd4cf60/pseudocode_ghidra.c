// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).getApiResult  (FUNC-0xd4cf60, entry 0xd4cf60)


/* WARNING: Removing unreachable block (ram,0x00d4d430) */
/* WARNING: Removing unreachable block (ram,0x00d4dba2) */
/* WARNING: Removing unreachable block (ram,0x00d4db18) */
/* WARNING: Removing unreachable block (ram,0x00d4d634) */
/* WARNING: Removing unreachable block (ram,0x00d4da03) */
/* WARNING: Removing unreachable block (ram,0x00d4d90a) */
/* WARNING: Removing unreachable block (ram,0x00d4d2a6) */
/* WARNING: Removing unreachable block (ram,0x00d4d202) */
/* WARNING: Removing unreachable block (ram,0x00d4d1a0) */
/* WARNING: Removing unreachable block (ram,0x00d4d26d) */
/* WARNING: Removing unreachable block (ram,0x00d4d383) */
/* WARNING: Removing unreachable block (ram,0x00d4d94c) */
/* WARNING: Removing unreachable block (ram,0x00d4d993) */
/* WARNING: Removing unreachable block (ram,0x00d4d682) */
/* WARNING: Removing unreachable block (ram,0x00d4db5a) */
/* WARNING: Removing unreachable block (ram,0x00d4dc11) */
/* WARNING: Removing unreachable block (ram,0x00d4d472) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).getApiResult(app/internal/web/repository/api_repo/sensitive_word_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string word, bool ~r0, bool ~r0, bool
   ~r1, bool ~r1, string ~r2, string ~r2, error ~r3, error ~r3, int ~r4, int ~r4)
   Golang function info: {@address 021ca2d0 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:620
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).getApiResult(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*repo) getApiResult(???) ???
   Golang method in type {@address 01058d00 *sensitive_word_repo.repo} */

multireturn_bool_bool_string_error_int_
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo___repo__getApiResult
          (app_internal_web_repository_api_repo_sensitive_word_repo_repo *self)

{
  int iVar1;
  app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_SensitiveWordResponse
  *paVar2;
  int iVar3;
  char *pcVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  void *pvVar5;
  time_Duration timeout;
  undefined8 *puVar6;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *self_00;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar7;
  unsafe_Pointer pvVar8;
  context_CancelFunc *_context;
  void *in_RCX;
  int iVar9;
  uint oldCap;
  runtime_itab *in_RBX;
  uint newLen;
  int in_RSI;
  char *in_RDI;
  error_itab *peVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  string sVar13;
  string sVar14;
  context_Context parent;
  string sVar15;
  string val;
  string val_00;
  string val_01;
  error err;
  error eVar16;
  string val_02;
  string val_03;
  string val_04;
  multireturn_context_Context_context_CancelFunc___ mVar17;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var18;
  __byte data;
  __byte _Var19;
  __byte val_05;
  multireturn___uint8_error_ mVar20;
  any v;
  string rawurl;
  string s;
  string message;
  string s_00;
  string s_01;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  string method;
  multireturn_bool_bool_string_error_int_ mVar21;
  multireturn_bool_bool_string_error_int_ mVar22;
  multireturn_bool_bool_string_error_int_ mVar23;
  multireturn_bool_bool_string_error_int_ mVar24;
  multireturn_bool_bool_string_error_int_ mVar25;
  multireturn_bool_bool_string_error_int_ mVar26;
  multireturn_bool_bool_string_error_int_ mVar27;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *pcStack0000000000000020;
  int iStack0000000000000028;
  uint8 *local_b8;
  uint8 *local_b0;
  net_http_Header local_a8;
  void *local_a0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_98;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_90;
  interface___ (*local_88) [4];
  github_com_pkg_errors_stack *local_80;
  interface___ (*local_78) [4];
  interface___ (*local_70) [3];
  interface___ (*local_68) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_60;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_58;
  string (*local_50) [1];
  uint8 *local_48;
  char *local_40;
  __app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_SensitiveWordResponse
  *local_38;
  error local_30;
  char *local_20;
  int iStack_18;
  context_CancelFunc *local_10;
  
  uVar11 = 0;
  uVar12 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  iStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
                    /* Unresolved local var: int resType@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity.SensitiveWordResponse
                       * &response@[???]
                       Unresolved local var: string sensitiveUrl@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string hitWord@[???] */
  while (&local_b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_30.data = (void *)uVar12;
  local_30.tab = (runtime_itab *)uVar11;
  local_20 = (char *)uVar11;
  iStack_18 = uVar12;
  local_10 = (context_CancelFunc *)uVar11;
  sVar13 = app_internal_web_repository_api_repo_sensitive_word_repo_getSoSensitiveDomain();
  sVar14.len = 0x61;
  sVar14.str = 
  "/mod_sensitiveword/Match/?pid=18&pd=1&b=1&product=inner_check&client=gpt&aiso_dbg_json=1&is_one=1"
  ;
  sVar14 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar13,sVar14);
  local_b8 = (uint8 *)sVar14.str;
  if (iStack0000000000000028 < 0x401) {
    iVar9 = iStack0000000000000028;
  }
  else {
    pcStack0000000000000020 = pcStack0000000000000020 + iStack0000000000000028 + -0x400;
    iVar9 = 0x400;
  }
  if ((iVar9 == 0) || ((iVar9 == 1 && (*pcStack0000000000000020 == '\n')))) {
    return (multireturn_bool_bool_string_error_int_)
           ZEXT3242(CONCAT824(uVar12,CONCAT816(uVar11,ZEXT816(0))));
  }
  sVar13.len = 0x14;
  sVar13.str = (uint8 *)"api_sensitive_result";
  local_40 = pcStack0000000000000020;
  timeout = app_internal_web_repository_api_repo_sensitive_word_repo_getTimeout(sVar13);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar17 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar17.~r1;
  rawurl.len = sVar14.len;
  rawurl.str = local_b8;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_98 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar17.~r0,rawurl,method);
  local_a8 = local_98->req->Header;
  sVar15.len = 0xc;
  sVar15.str = "Content-Type";
  sVar15 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar15);
  local_48 = (uint8 *)sVar15.str;
  local_50 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_50)[0].len = 10;
  (*local_50)[0].str = "text/plain";
  s.len = sVar15.len;
  s.str = (char *)local_48;
  puVar6 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_a8,s
                     );
  puVar6[1] = 1;
  puVar6[2] = 1;
  *puVar6 = local_50;
  val.len = iVar9;
  val.str = local_40;
  runtime::runtime_convTstring(val);
  self_00 = github.com/beego/beego/v2/client/httplib::
            github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                      ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_98);
  pvVar5 = net_http_DefaultTransport.data;
  (self_00->setting).Transport.tab = net_http_DefaultTransport.tab;
  (self_00->setting).Transport.data = pvVar5;
  local_90 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_58 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_58->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar7 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar7->Api).len = sVar14.len;
  (paVar7->Api).str = (char *)local_b8;
  (paVar7->Module).len = 0x10;
  (paVar7->Module).str = "sensitive_result";
  local_58->R = paVar7;
  local_90 = local_58;
  iVar1 = (self_00->setting).FilterChains.len;
  newLen = iVar1 + 1;
  oldCap = (self_00->setting).FilterChains.cap;
  local_60 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (self_00->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var18 = runtime::runtime_growslice
                       (local_60,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var18.cap;
    newLen = _Var18.len;
    local_60 = _Var18.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)(((int)(iVar1 - oldCap) >> 0x3f & iVar1 << 3) + (int)local_60),
             newLen - iVar1,&local_90,1);
  (self_00->setting).FilterChains.len = newLen;
  (self_00->setting).FilterChains.cap = oldCap;
  (self_00->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_60;
  mVar20 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)self_00);
  local_a0 = mVar20.~r1.data;
  peVar10 = mVar20.~r1.tab;
  data.cap = mVar20.~r0.cap;
  data.len = mVar20.~r0.len;
  local_b0 = mVar20.~r0.array;
  if (peVar10 != (error_itab *)0x0) {
    sVar14 = (*peVar10->Error)(local_a0);
    val_00.len = sVar14.len;
    local_48 = (uint8 *)sVar14.str;
    local_68 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_68)[0].tab = (interface____itab *)&string___String_type;
    (*local_68)[0].data = &gostr_get_api_sensitive_word_api_err;
    val_00.str = (char *)local_48;
    pvVar8 = runtime::runtime_convTstring(val_00);
    (*local_68)[1].tab = (interface____itab *)&string___String_type;
    (*local_68)[1].data = pvVar8;
    val_01.len = iVar9;
    val_01.str = local_40;
    pvVar8 = runtime::runtime_convTstring(val_01);
    (*local_68)[2].tab = (interface____itab *)&string___String_type;
    (*local_68)[2].data = pvVar8;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 3;
    args.array = (interface___ *)local_68;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    err.data = local_a0;
    err.tab = (runtime_itab *)peVar10;
    message.len = 0x1a;
    message.str = (uint8 *)"get sensitive word api err";
    local_30 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_20 = (char *)uVar11;
    iStack_18 = uVar12;
    (*local_10->F)((context_CancelFunc *)local_30.tab);
    mVar21._32_8_ = local_30.tab;
    mVar21.~r3._6_8_ = iStack_18;
    mVar21._16_8_ = local_20;
    mVar21._0_16_ = ZEXT816(0);
    mVar21.~r4._6_2_ = local_30.data._0_2_;
    return mVar21;
  }
  local_38 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity
                         ::
                         __app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_SensitiveWordResponse___Slice_type
                         .Type);
  local_38->array =
       (app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_SensitiveWordResponse
        *)&runtime_zerobase;
  data.array = local_b0;
  v.data = local_38;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity::
           ___app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_SensitiveWordResponse___Pointer_type
  ;
  eVar16 = encoding/json::encoding_json_Unmarshal(data,v);
  if (eVar16.tab != (error_itab *)0x0) {
    s_01.len = iVar9;
    s_01.str = local_40;
    _Var19 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_01);
    local_48 = _Var19.array;
    local_88 = runtime::runtime_newobject(&_4_interface______Array_type.Type);
    (*local_88)[0].tab = (interface____itab *)&string___String_type;
    (*local_88)[0].data = &gostr_unmarshal_sensitive_word_respons;
    sVar14 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b0,data.len);
    pvVar8 = runtime::runtime_convTstring(sVar14);
    (*local_88)[1].tab = (interface____itab *)&string___String_type;
    (*local_88)[1].data = pvVar8;
    val_04.len = iVar9;
    val_04.str = local_40;
    pvVar8 = runtime::runtime_convTstring(val_04);
    (*local_88)[2].tab = (interface____itab *)&string___String_type;
    (*local_88)[2].data = pvVar8;
    _Var19.array = local_48;
    pvVar8 = runtime::runtime_convTslice(_Var19);
    (*local_88)[3].tab = (interface____itab *)&__uint8___Slice_type;
    (*local_88)[3].data = pvVar8;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    args_02.len = 4;
    args_02.array = (interface___ *)local_88;
    args_02.cap = 4;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_02);
    local_80 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_30.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_30.data)->msg).len = 0x25;
    (((github_com_pkg_errors_fundamental *)local_30.data)->msg).str = &DAT_0111c065;
    ((github_com_pkg_errors_fundamental *)local_30.data)->stack =
         (github_com_pkg_errors_stack *)local_80;
    local_30.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    local_20 = (char *)uVar11;
    iStack_18 = uVar12;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar27._32_8_ = local_30.tab;
    mVar27.~r3._6_8_ = iStack_18;
    mVar27._16_8_ = local_20;
    mVar27._0_16_ = ZEXT816(0);
    mVar27.~r4._6_2_ = SUB82(local_30.data,0);
    return mVar27;
  }
  if (local_38->len == 0) {
    s_00.len = iVar9;
    s_00.str = local_40;
    _Var19 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_00);
    val_05.cap = _Var19.cap;
    val_05.len = _Var19.len;
    local_48 = _Var19.array;
    local_78 = runtime::runtime_newobject(&_4_interface______Array_type.Type);
    (*local_78)[0].tab = (interface____itab *)&string___String_type;
    (*local_78)[0].data = &gostr_unmarshal_sensitive_word_respons;
    sVar14 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b0,data.len);
    pvVar8 = runtime::runtime_convTstring(sVar14);
    (*local_78)[1].tab = (interface____itab *)&string___String_type;
    (*local_78)[1].data = pvVar8;
    val_03.len = iVar9;
    val_03.str = local_40;
    pvVar8 = runtime::runtime_convTstring(val_03);
    (*local_78)[2].tab = (interface____itab *)&string___String_type;
    (*local_78)[2].data = pvVar8;
    val_05.array = local_48;
    pvVar8 = runtime::runtime_convTslice(val_05);
    (*local_78)[3].tab = (interface____itab *)&__uint8___Slice_type;
    (*local_78)[3].data = pvVar8;
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    args_01.len = 4;
    args_01.array = (interface___ *)local_78;
    args_01.cap = 4;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_01);
    local_80 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_30.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_30.data)->msg).len = 0x25;
    (((github_com_pkg_errors_fundamental *)local_30.data)->msg).str = &DAT_0111c065;
    ((github_com_pkg_errors_fundamental *)local_30.data)->stack =
         (github_com_pkg_errors_stack *)local_80;
    local_30.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    local_20 = (char *)uVar11;
    iStack_18 = uVar12;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar26._32_8_ = local_30.tab;
    mVar26.~r3._6_8_ = iStack_18;
    mVar26._16_8_ = local_20;
    mVar26._0_16_ = ZEXT816(0);
    mVar26.~r4._6_2_ = SUB82(local_30.data,0);
    return mVar26;
  }
  paVar2 = local_38->array;
  iVar1 = paVar2->Action;
  iVar3 = (paVar2->HitWord).len;
  pcVar4 = (paVar2->HitWord).str;
  local_30.tab = (runtime_itab *)uVar11;
  local_30.data = (void *)uVar12;
  if (iVar1 == 0) {
    local_20 = pcVar4;
    iStack_18 = iVar3;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar25._32_8_ = local_30.tab;
    mVar25.~r3._6_8_ = iStack_18;
    mVar25._16_8_ = local_20;
    mVar25._0_16_ = ZEXT816(0);
    mVar25.~r4._6_2_ = SUB82(local_30.data,0);
    return mVar25;
  }
  if (iVar1 == 100) {
    local_20 = pcVar4;
    iStack_18 = iVar3;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar24.~r2._7_7_ = 0;
    mVar24._0_9_ = (unkuint9)1 << 0x40;
    mVar24._32_8_ = local_30.tab;
    mVar24.~r3._6_8_ = iStack_18;
    mVar24._16_8_ = local_20;
    mVar24.~r4._6_2_ = SUB82(local_30.data,0);
    return mVar24;
  }
  if (iVar1 == 1) {
    local_20 = pcVar4;
    iStack_18 = iVar3;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar23._32_8_ = local_30.tab;
    mVar23.~r3._6_8_ = iStack_18;
    mVar23._16_8_ = local_20;
    mVar23._0_16_ = ZEXT816(1);
    mVar23.~r4._6_2_ = SUB82(local_30.data,0);
    return mVar23;
  }
  local_70 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  (*local_70)[0].tab = (interface____itab *)&string___String_type;
  (*local_70)[0].data = &gostr_sensitive_type_err;
  val_02.len = iVar9;
  val_02.str = local_40;
  pvVar8 = runtime::runtime_convTstring(val_02);
  (*local_70)[1].tab = (interface____itab *)&string___String_type;
  (*local_70)[1].data = pvVar8;
  sVar14 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b0,data.len);
  pvVar8 = runtime::runtime_convTstring(sVar14);
  (*local_70)[2].tab = (interface____itab *)&string___String_type;
  (*local_70)[2].data = pvVar8;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  args_00.len = 3;
  args_00.array = (interface___ *)local_70;
  args_00.cap = 3;
  app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args_00);
  local_20 = (char *)uVar11;
  iStack_18 = uVar12;
  local_30.tab = (runtime_itab *)uVar11;
  local_30.data = (void *)uVar12;
  (*local_10->F)(_context);
  mVar22._32_8_ = local_30.tab;
  mVar22.~r3._6_8_ = iStack_18;
  mVar22._16_8_ = local_20;
  mVar22._0_16_ = ZEXT816(1);
  mVar22.~r4._6_2_ = SUB82(local_30.data,0);
  return mVar22;
}

