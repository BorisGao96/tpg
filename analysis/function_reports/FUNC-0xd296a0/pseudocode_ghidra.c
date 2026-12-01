// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/freq_limit_info_repo::app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).GetRandomRejectLibrary  (FUNC-0xd296a0, entry 0xd296a0)


/* WARNING: Removing unreachable block (ram,0x00d29d16) */
/* WARNING: Removing unreachable block (ram,0x00d29fa7) */
/* WARNING: Removing unreachable block (ram,0x00d29c30) */
/* WARNING: Removing unreachable block (ram,0x00d29b02) */
/* WARNING: Removing unreachable block (ram,0x00d29a4e) */
/* WARNING: Removing unreachable block (ram,0x00d2994d) */
/* WARNING: Removing unreachable block (ram,0x00d299ec) */
/* WARNING: Removing unreachable block (ram,0x00d29a8b) */
/* WARNING: Removing unreachable block (ram,0x00d29b40) */
/* WARNING: Removing unreachable block (ram,0x00d2a046) */
/* WARNING: Removing unreachable block (ram,0x00d2a0c2) */
/* WARNING: Removing unreachable block (ram,0x00d29d8c) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).GetRandomRejectLibrary(app/internal/web/repository/api_repo/freq_limit_info_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity.GetRandomRejectLibraryParam
   param, 
   app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity.GetRandomRejectLibraryResponse
   ~r0, 
   app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity.GetRandomRejectLibraryResponse
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c6a30 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/freq_limit_info_repo/repo_result.go:93
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/freq_limit_info_repo.(*repo).GetRandomRejectLibrary(8,
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetRandomRejectLibrary(core.Context,
   freq_limit_info_entity.GetRandomRejectLibraryParam)
   (freq_limit_info_entity.GetRandomRejectLibraryResponse, error, int)
   Golang method in type {@address 00fdf9c0 *freq_limit_info_repo.repo} */

multireturn_app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse_error_int_
 app/internal/web/repository/api_repo/freq_limit_info_repo::
 app_internal_web_repository_api_repo_freq_limit_info_repo___repo__GetRandomRejectLibrary
           (app_internal_web_repository_api_repo_freq_limit_info_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
           app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryParam
           param_3)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  void *pvVar6;
  unsafe_Pointer pvVar7;
  time_Duration timeout;
  undefined8 *puVar8;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar9;
  int iVar10;
  uint oldCap;
  uint uVar11;
  uint newLen;
  int iVar12;
  error_itab *peVar13;
  int dstLen;
  undefined8 uVar14;
  undefined8 uVar15;
  any v;
  error eVar16;
  string sVar17;
  string sVar18;
  context_Context parent;
  string sVar19;
  string s;
  string val;
  __byte _Var20;
  multireturn_context_Context_context_CancelFunc___ mVar21;
  __byte val_00;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var22;
  multireturn_string_error_ mVar23;
  multireturn___byte_error_ mVar24;
  multireturn___uint8_error_ mVar25;
  multireturn_app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse_error_int_
  mVar26;
  multireturn_app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse_error_int_
  mVar27;
  multireturn_app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse_error_int_
  mVar28;
  multireturn_app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse_error_int_
  mVar29;
  any v_00;
  string a1;
  any v_01;
  string a1_00;
  string rawurl;
  string s_00;
  string s_01;
  string substr;
  string a0;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ _Var30;
  app_internal_web_repository_api_repo_freq_limit_info_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string in_stack_fffffffffffffe60;
  string in_stack_fffffffffffffe70;
  uint local_120;
  uint8 *local_118;
  uint8 *local_110;
  uint8 *local_108;
  net_http_Header local_100;
  net_http_Header local_f8;
  void *local_f0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_e8;
  uint8 *local_e0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_d8;
  interface___ (*local_d0) [2];
  interface___ (*local_c8) [2];
  go_uber_org_zap_SugaredLogger *local_c0;
  github_com_pkg_errors_stack *local_b8;
  interface___ (*local_b0) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_a8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_a0;
  string (*local_98) [1];
  string (*local_90) [1];
  char *local_88;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_80;
  app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse
  *local_78;
  runtime_itab *local_70;
  github_com_pkg_errors_fundamental *pgStack_68;
  internal_abi_Type *local_60;
  string *psStack_58;
  internal_abi_Type *local_50;
  unsafe_Pointer pvStack_48;
  int local_40;
  string *psStack_38;
  int local_30;
  int iStack_28;
  char *local_20;
  int iStack_18;
  context_CancelFunc *local_10;
  
  uVar14 = 0;
  uVar15 = 0;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity.GetRandomRejectLibraryResponse
                       * &response@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: string rejectLibrary@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???] */
  while (&local_120 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_70 = (runtime_itab *)uVar14;
  pgStack_68 = (github_com_pkg_errors_fundamental *)uVar15;
  local_40 = uVar14;
  psStack_38 = (string *)uVar15;
  local_30 = uVar14;
  iStack_28 = uVar15;
  local_20 = (char *)uVar14;
  iStack_18 = uVar15;
  local_10 = (context_CancelFunc *)uVar14;
  local_78 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity
                         ::
                         app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse___Struct_type
                         .Type);
  pvVar7 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity
                       ::
                       app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryParam___Struct_type
                       .Type,&param_3);
  v.data = pvVar7;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity::
           app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryParam___Struct_type
  ;
  mVar24 = encoding/json::encoding_json_Marshal(v);
  val_00.cap = mVar24.~r0.cap;
  val_00.len = mVar24.~r0.len;
  local_108 = mVar24.~r0.array;
  sVar18.len = 0x16;
  sVar18.str = "random_reject_library_";
  runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,sVar18,mVar24.~r0._0_16_);
  mVar23 = (*((self->cache).tab)->Get)((self->cache).data,in_stack_fffffffffffffe60);
  if (mVar23.~r0.len != 0) {
                    /* Unresolved local var: error err@[???] */
    _Var20 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,mVar23.~r0);
    v_00.data = local_78;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity::
                _app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse___Pointer_type
    ;
    eVar16 = encoding/json::encoding_json_Unmarshal(_Var20,v_00);
    if (eVar16.tab == (error_itab *)0x0) {
      uVar1 = local_78->StatusCode;
      uVar2 = (local_78->Messages).array;
      uVar3 = (local_78->Messages).len;
      uVar4 = (local_78->Messages).cap;
      mVar29.~r0.Messages.cap = uVar4;
      mVar29.~r0.Messages.len = uVar3;
      mVar29.~r0.Messages.array = (string *)uVar2;
      uVar5 = (local_78->Data).str;
      mVar29.~r0.Data.str = (char *)uVar5;
      mVar29.~r0.StatusCode = uVar1;
      mVar29.~r1.tab = (error_itab *)0x0;
      mVar29.~r0.Data.len = (local_78->Data).len;
      mVar29.~r1.data = (unsafe_Pointer)0x0;
      mVar29.~r2 = 0;
      return mVar29;
    }
  }
  sVar17 = app_internal_web_repository_api_repo_freq_limit_info_repo___repo__getDomain(self);
  a1.len = 0x2d;
  a1.str = "/llmsec/reject-library/getRandomRejectLibrary";
  sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar17,a1);
  local_e0 = (uint8 *)sVar18.str;
  sVar17.len = 0x15;
  sVar17.str = (uint8 *)"random_reject_library";
  timeout = app_internal_web_repository_api_repo_freq_limit_info_repo_getTimeout(sVar17);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar21 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar21.~r1;
  rawurl.len = sVar18.len;
  rawurl.str = local_e0;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_80 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                       ((context_Context)mVar21.~r0,rawurl,method);
  val_00.array = local_108;
  runtime::runtime_convTslice(val_00);
  local_e8 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_80);
  local_f8 = local_e8->req->Header;
  sVar19.len = 0xc;
  sVar19.str = "Content-Type";
  sVar19 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar19);
  local_120 = sVar19.len;
  local_88 = sVar19.str;
  local_90 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_90)[0].len = 0x10;
  (*local_90)[0].str = "application/json";
  s_00.len = local_120;
  s_00.str = local_88;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_f8,
                      s_00);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_90;
  sVar17 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_118 = sVar17.str;
  local_100 = local_e8->req->Header;
  s.len = 0xe;
  s.str = "x-aisg-api-key";
  sVar19 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_120 = sVar19.len;
  local_88 = sVar19.str;
  local_98 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_98)[0].len = sVar17.len;
  (*local_98)[0].str = (char *)local_118;
  s_01.len = local_120;
  s_01.str = local_88;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_100,
                      s_01);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_98;
  pvVar6 = net_http_DefaultTransport.data;
  (local_e8->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_e8->setting).Transport.data = pvVar6;
  (local_e8->setting).Retries = 1;
  local_d8 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_a0 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_a0->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar9 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar9->Api).len = sVar18.len;
  (paVar9->Api).str = (char *)local_e0;
  (paVar9->Module).len = 0x15;
  (paVar9->Module).str = "random_reject_library";
  local_a0->R = paVar9;
  local_d8 = local_a0;
  local_120 = (local_e8->setting).FilterChains.len;
  newLen = local_120 + 1;
  oldCap = (local_e8->setting).FilterChains.cap;
  local_a8 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_e8->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var22 = runtime::runtime_growslice
                       (local_a8,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var22.cap;
    newLen = _Var22.len;
    local_a8 = _Var22.array;
  }
  iVar12 = local_120 - oldCap;
  dstLen = newLen - local_120;
  uVar11 = local_120 << 3;
  local_120 = oldCap;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_a8 + (uVar11 & iVar12 >> 0x3f)),dstLen,&local_d8,1);
  (local_e8->setting).FilterChains.len = newLen;
  (local_e8->setting).FilterChains.cap = local_120;
  (local_e8->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_a8;
  mVar25 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_e8);
  local_f0 = mVar25.~r1.data;
  peVar13 = mVar25.~r1.tab;
  _Var20.cap = mVar25.~r0.cap;
  _Var20.len = mVar25.~r0.len;
  local_110 = mVar25.~r0.array;
  if (peVar13 != (error_itab *)0x0) {
    sVar18 = (*peVar13->Error)(local_f0);
    substr.len = 0x10;
    substr.str = "context canceled";
    iVar10 = strings::strings_Index(sVar18,substr);
    if (iVar10 < 0) {
      sVar18 = (*peVar13->Error)(local_f0);
      local_120 = sVar18.len;
      local_88 = sVar18.str;
      local_b0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_b0)[0].tab = (interface____itab *)&string___String_type;
      (*local_b0)[0].data = &gostr_get_random_reject_library_api_er;
      val.len = local_120;
      val.str = local_88;
      pvVar7 = runtime::runtime_convTstring(val);
      (*local_b0)[1].tab = (interface____itab *)&string___String_type;
      (*local_b0)[1].data = pvVar7;
      args.len = 2;
      args.array = (interface___ *)local_b0;
      args.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    }
    local_b8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgStack_68 = runtime::runtime_newobject
                           (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                             Type);
    (pgStack_68->msg).len = 0x2c;
    (pgStack_68->msg).str = &DAT_01124584;
    pgStack_68->stack = (github_com_pkg_errors_stack *)local_b8;
    local_40 = local_78->StatusCode;
    psStack_38 = (local_78->Messages).array;
    local_30 = (local_78->Messages).len;
    iStack_28 = (local_78->Messages).cap;
    local_20 = (local_78->Data).str;
    iStack_18 = (local_78->Data).len;
    local_70 = &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar26.~r0.Messages.array = psStack_38;
    mVar26.~r0.StatusCode = local_40;
    mVar26.~r0.Messages.len = local_30;
    mVar26.~r0.Messages.cap = iStack_28;
    mVar26.~r0.Data.str = local_20;
    mVar26.~r1.tab = (error_itab *)local_70;
    mVar26.~r0.Data.len = iStack_18;
    mVar26.~r2 = 0x27cd;
    mVar26.~r1.data = pgStack_68;
    return mVar26;
  }
  local_c0 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_60 = &string___String_type;
  psStack_58 = &gostr_request_random_reject_library_re;
  local_50 = (internal_abi_Type *)uVar14;
  pvStack_48 = (unsafe_Pointer)uVar15;
  sVar18 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_110,_Var20.len);
  pvStack_48 = runtime::runtime_convTstring(sVar18);
  local_50 = &string___String_type;
  _Var30.len = 2;
  _Var30.array = (interface___ *)&local_60;
  _Var30.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_c0,_Var30);
  _Var20.array = local_110;
  v_01.data = local_78;
  v_01.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity::
              _app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse___Pointer_type
  ;
  eVar16 = encoding/json::encoding_json_Unmarshal(_Var20,v_01);
  if (eVar16.tab == (error_itab *)0x0) {
    if (local_78->StatusCode == 0) {
      a1_00.len = val_00.len;
      a1_00.str = (char *)local_108;
      a0.len = 0x16;
      a0.str = "random_reject_library_";
      sVar18 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1_00);
      local_120 = sVar18.len;
      local_88 = sVar18.str;
      runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_110,_Var20.len);
      eVar16 = (*((self->cache).tab)->Set)
                         ((self->cache).data,in_stack_fffffffffffffe60,in_stack_fffffffffffffe70,
                          (time_Duration)local_88);
      local_40 = local_78->StatusCode;
      psStack_38 = (local_78->Messages).array;
      local_30 = (local_78->Messages).len;
      iStack_28 = (local_78->Messages).cap;
      local_20 = (local_78->Data).str;
      iStack_18 = (local_78->Data).len;
      local_70 = (runtime_itab *)uVar14;
      pgStack_68 = (github_com_pkg_errors_fundamental *)uVar15;
      (*local_10->F)((context_CancelFunc *)eVar16.tab);
      mVar28.~r0.Messages.array = psStack_38;
      mVar28.~r0.StatusCode = local_40;
      mVar28.~r0.Messages.len = local_30;
      mVar28.~r0.Messages.cap = iStack_28;
      mVar28.~r0.Data.str = local_20;
      mVar28.~r1.tab = (error_itab *)local_70;
      mVar28.~r0.Data.len = iStack_18;
      mVar28.~r1.data = pgStack_68;
      mVar28.~r2 = 0;
      return mVar28;
    }
    if (local_78->StatusCode != 0) {
      local_d0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_d0)[0].tab = (interface____itab *)&string___String_type;
      (*local_d0)[0].data = &gostr_random_reject_library_response_n;
      pvVar7 = runtime::runtime_convT64(local_78->StatusCode);
      (*local_d0)[1].tab = (interface____itab *)&int___Int_type;
      (*local_d0)[1].data = pvVar7;
      args_01.len = 2;
      args_01.array = (interface___ *)local_d0;
      args_01.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    }
  }
  else {
    local_c8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_c8)[0].tab = (interface____itab *)&string___String_type;
    (*local_c8)[0].data = &gostr_unmarshal_random_reject_library_r;
    sVar18 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_110,_Var20.len);
    pvVar7 = runtime::runtime_convTstring(sVar18);
    (*local_c8)[1].tab = (interface____itab *)&string___String_type;
    (*local_c8)[1].data = pvVar7;
    args_00.len = 2;
    args_00.array = (interface___ *)local_c8;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  }
  local_b8 = github.com/pkg/errors::github_com_pkg_errors_callers();
  pgStack_68 = runtime::runtime_newobject
                         (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                           Type);
  (pgStack_68->msg).len = 0x2c;
  (pgStack_68->msg).str = &DAT_01124584;
  pgStack_68->stack = (github_com_pkg_errors_stack *)local_b8;
  local_40 = local_78->StatusCode;
  psStack_38 = (local_78->Messages).array;
  local_30 = (local_78->Messages).len;
  iStack_28 = (local_78->Messages).cap;
  local_20 = (local_78->Data).str;
  iStack_18 = (local_78->Data).len;
  local_70 = &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
  (*local_10->F)((context_CancelFunc *)local_10->F);
  mVar27.~r0.Messages.array = psStack_38;
  mVar27.~r0.StatusCode = local_40;
  mVar27.~r0.Messages.len = local_30;
  mVar27.~r0.Messages.cap = iStack_28;
  mVar27.~r0.Data.str = local_20;
  mVar27.~r1.tab = (error_itab *)local_70;
  mVar27.~r0.Data.len = iStack_18;
  mVar27.~r2 = 0x27ce;
  mVar27.~r1.data = pgStack_68;
  return mVar27;
}

