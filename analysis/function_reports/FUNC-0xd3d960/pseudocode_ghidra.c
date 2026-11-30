// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).ListFiles  (FUNC-0xd3d960, entry 0xd3d960)


/* WARNING: Removing unreachable block (ram,0x00d3df6b) */
/* WARNING: Removing unreachable block (ram,0x00d3df22) */
/* WARNING: Removing unreachable block (ram,0x00d3dc85) */
/* WARNING: Removing unreachable block (ram,0x00d3dc4c) */
/* WARNING: Removing unreachable block (ram,0x00d3dfe0) */
/* WARNING: Removing unreachable block (ram,0x00d3ddd5) */
/* WARNING: Removing unreachable block (ram,0x00d3e175) */
/* WARNING: Removing unreachable block (ram,0x00d3e32a) */
/* WARNING: Removing unreachable block (ram,0x00d3db11) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).ListFiles(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string purpose,
   encoding/json.RawMessage ~r0, encoding/json.RawMessage ~r0, error ~r1, error ~r1, int ~r2, int
   ~r2)
   Golang function info: {@address 021c8b48 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:651
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).ListFiles(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) ListFiles(core.Context, string)
   (json.RawMessage, error, int)
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo___repo__ListFiles
          (app_internal_web_repository_api_repo_openai_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  unsafe_Pointer pvVar1;
  undefined8 *puVar2;
  string *oldPtr;
  uint newLen;
  error_itab *peVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  context_Context ctx;
  string sVar6;
  string val;
  error eVar7;
  string s;
  io_Reader r;
  string val_00;
  error err;
  string val_01;
  io_Reader r_00;
  string val_02;
  error err_00;
  string val_03;
  multireturn_net_http_Request___error_ mVar8;
  __string _Var9;
  multireturn_net_http_Response___error_ mVar10;
  multireturn___byte_error_ mVar11;
  multireturn_encoding_json_RawMessage_error_int_ mVar12;
  multireturn_encoding_json_RawMessage_error_int_ mVar13;
  multireturn_encoding_json_RawMessage_error_int_ mVar14;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  __interface___ _Var18;
  string url;
  string method;
  string message;
  string message_00;
  string message_01;
  string message_02;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  net_http_Request *local_118;
  net_http_Response *local_110;
  unsafe_Pointer local_108;
  runtime_hmap *local_100;
  void *local_f8;
  void *local_f0;
  net_http_Client *local_e8;
  uint8 *local_e0;
  interface___ (*local_d8) [2];
  interface___ (*local_d0) [2];
  github_com_pkg_errors_stack *local_c8;
  interface___ (*local_c0) [3];
  interface___ (*local_b8) [2];
  undefined8 *local_b0;
  interface___ (*local_a8) [2];
  char *local_a0;
  go_uber_org_zap_SugaredLogger *local_98;
  error local_90;
  uint8 *local_80;
  int iStack_78;
  int iStack_70;
  code *local_68;
  io_ReadCloser_itab *local_60;
  unsafe_Pointer pvStack_58;
  code *local_50;
  io_ReadCloser_itab *local_48;
  unsafe_Pointer pvStack_40;
  internal_abi_Type *local_38;
  string *psStack_30;
  internal_abi_Type *local_28;
  unsafe_Pointer pvStack_20;
  code **local_18;
  code **ppcStack_10;
  
                    /* Unresolved local var: net/http.Response * res@[???]
                       Unresolved local var: net/http.Client * client@[???]
                       Unresolved local var: net/http.Request * req@[???]
                       Unresolved local var: []uint8 body@[???]
                       Unresolved local var: string urlList@[???]
                       Unresolved local var: string method@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  uVar4 = 0;
  uVar5 = 0;
  while (&local_118 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_80 = (uint8 *)0x0;
  local_90.data = (void *)uVar5;
  local_90.tab = (runtime_itab *)uVar4;
  iStack_78 = uVar4;
  iStack_70 = uVar5;
  local_18 = (code **)uVar4;
  ppcStack_10 = (code **)uVar5;
  local_98 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_38 = &string___String_type;
  psStack_30 = &gostr_get_moonshot_list_files_params__;
  sVar6.len = 0x20;
  sVar6.str = "https://api.moonshot.cn/v1/files";
  local_28 = (internal_abi_Type *)uVar4;
  pvStack_20 = (unsafe_Pointer)uVar5;
  pvStack_20 = runtime::runtime_convTstring(sVar6);
  local_28 = &string___String_type;
  _Var18.len = 2;
  _Var18.array = (interface___ *)&local_38;
  _Var18.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_98,_Var18);
  local_e8 = runtime::runtime_newobject(&net/http::net_http_Client___Struct_type.Type);
  ctx.data = &runtime_zerobase;
  ctx.tab = (context_Context_itab *)
            &context::context_backgroundCtx__implements__context_Context__itab;
  url.len = 0x20;
  url.str = "https://api.moonshot.cn/v1/files";
  method.len = 3;
  method.str = "GET";
  mVar8 = net/http::net_http_NewRequestWithContext(ctx,method,url,(io_Reader)ZEXT816(0));
  local_118 = mVar8.~r0;
  if (mVar8.~r1.tab != (error_itab *)0x0) {
    sVar6 = (*(mVar8.~r1.tab)->Error)(mVar8.~r1.data);
    val.len = sVar6.len;
    local_a0 = sVar6.str;
    local_a8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_a8)[0].tab = (interface____itab *)&string___String_type;
    (*local_a8)[0].data = &gostr_file_list_request_list_interface;
    val.str = local_a0;
    pvVar1 = runtime::runtime_convTstring(val);
    (*local_a8)[1].tab = (interface____itab *)&string___String_type;
    (*local_a8)[1].data = pvVar1;
    args.len = 2;
    args.array = (interface___ *)local_a8;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    message.len = 0x32;
    message.str = (uint8 *)"file list request list interface new request error";
    eVar7 = github.com/pkg/errors::github_com_pkg_errors_Wrap((error)mVar8.~r1,message);
    mVar12.~r0.len = uVar5;
    mVar12.~r0.array = (uint8 *)uVar4;
    mVar12.~r0.cap = 0;
    mVar12.~r2 = 0x2a36;
    mVar12.~r1.tab = (error_itab *)eVar7.tab;
    mVar12.~r1.data = eVar7.data;
    return mVar12;
  }
  local_100 = local_118->Header;
  s.len = 0xd;
  s.str = "Authorization";
  sVar6 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_100,sVar6);
  newLen = puVar2[1] + 1;
  oldPtr = (string *)*puVar2;
  if ((uint)puVar2[2] < newLen) {
    local_b0 = puVar2;
    _Var9 = runtime::runtime_growslice(oldPtr,newLen,puVar2[2],1,&string___String_type);
    newLen = _Var9.len;
    oldPtr = _Var9.array;
    local_b0[2] = _Var9.cap;
    *local_b0 = oldPtr;
    puVar2 = local_b0;
  }
  puVar2[1] = newLen;
  oldPtr[newLen - 1].len = 0x3a;
  oldPtr[newLen - 1].str = &DAT_0112fa40;
  mVar10 = net/http::net_http___Client__do(local_e8,local_118);
  local_f0 = mVar10.~r1.data;
  peVar3 = mVar10.~r1.tab;
  local_110 = mVar10.~r0;
  if (peVar3 != (error_itab *)0x0) {
    sVar6 = (*peVar3->Error)(local_f0);
    val_03.len = sVar6.len;
    local_a0 = sVar6.str;
    local_d8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_d8)[0].tab = (interface____itab *)&string___String_type;
    (*local_d8)[0].data = &gostr_file_list_request_list_interface;
    val_03.str = local_a0;
    pvVar1 = runtime::runtime_convTstring(val_03);
    (*local_d8)[1].tab = (interface____itab *)&string___String_type;
    (*local_d8)[1].data = pvVar1;
    args_03.len = 2;
    args_03.array = (interface___ *)local_d8;
    args_03.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_03);
    eVar7.data = local_f0;
    eVar7.tab = (runtime_itab *)peVar3;
    message_02.len = 0x31;
    message_02.str = (uint8 *)"file list request list interface do request error";
    eVar7 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar7,message_02);
    mVar17.~r0.len = uVar5;
    mVar17.~r0.array = (uint8 *)uVar4;
    mVar17.~r0.cap = 0;
    mVar17.~r2 = 0x2a37;
    mVar17.~r1.tab = (error_itab *)eVar7.tab;
    mVar17.~r1.data = eVar7.data;
    return mVar17;
  }
  if (local_110->StatusCode == 200) {
    pvStack_58 = (local_110->Body).data;
    local_60 = (local_110->Body).tab;
    local_68 = app_internal_web_repository_api_repo_openai_model_repo___repo__ListFiles_func2;
    local_18 = &local_68;
    local_108 = (local_110->Body).data;
    r_00.tab = (io_Reader_itab *)
               runtime::runtime_convI2I
                         (&io::io_Reader___Interface_type,(runtime_itab *)(local_110->Body).tab);
    r_00.data = local_108;
    mVar11 = io::io_ReadAll(r_00);
    local_f0 = mVar11.~r1.data;
    peVar3 = mVar11.~r1.tab;
    if (peVar3 == (error_itab *)0x0) {
      local_90.data = (void *)uVar5;
      local_90.tab = (runtime_itab *)uVar4;
      local_80 = mVar11.~r0.array;
      iStack_78 = mVar11.~r0.len;
      iStack_70 = mVar11.~r0.cap;
      (**local_18)();
      mVar16.~r0.len = iStack_78;
      mVar16.~r0.array = local_80;
      mVar16.~r0.cap = iStack_70;
      mVar16.~r1.tab = (error_itab *)local_90.tab;
      mVar16.~r1.data = local_90.data;
      mVar16.~r2 = 0;
      return mVar16;
    }
    sVar6 = (*peVar3->Error)(local_f0);
    val_02.len = sVar6.len;
    local_a0 = sVar6.str;
    local_d0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_d0)[0].tab = (interface____itab *)&string___String_type;
    (*local_d0)[0].data = &gostr_file_list_request_list_get_respo;
    val_02.str = local_a0;
    pvVar1 = runtime::runtime_convTstring(val_02);
    (*local_d0)[1].tab = (interface____itab *)&string___String_type;
    (*local_d0)[1].data = pvVar1;
    args_02.len = 2;
    args_02.array = (interface___ *)local_d0;
    args_02.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
    err_00.data = local_f0;
    err_00.tab = (runtime_itab *)peVar3;
    message_01.len = 0x29;
    message_01.str = (uint8 *)"file list request list get response error";
    local_90 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_01);
    iStack_70 = 0;
    local_80 = (uint8 *)uVar4;
    iStack_78 = uVar5;
    (**local_18)();
    mVar15.~r0.len = iStack_78;
    mVar15.~r0.array = local_80;
    mVar15.~r0.cap = iStack_70;
    mVar15.~r2 = 0x2a38;
    mVar15.~r1.tab = (error_itab *)local_90.tab;
    mVar15.~r1.data = local_90.data;
    return mVar15;
  }
                    /* Unresolved local var: []uint8 body@[???]
                       Unresolved local var: error err@[???] */
  pvStack_40 = (local_110->Body).data;
  local_48 = (local_110->Body).tab;
  local_50 = app_internal_web_repository_api_repo_openai_model_repo___repo__ListFiles_func1;
  ppcStack_10 = &local_50;
  local_a0 = (local_110->Body).data;
  r.tab = (io_Reader_itab *)
          runtime::runtime_convI2I
                    (&io::io_Reader___Interface_type,(runtime_itab *)(local_110->Body).tab);
  r.data = local_a0;
  mVar11 = io::io_ReadAll(r);
  local_f8 = mVar11.~r1.data;
  peVar3 = mVar11.~r1.tab;
  local_e0 = mVar11.~r0.array;
  if (peVar3 == (error_itab *)0x0) {
    sVar6 = net/http::net_http_StatusText(local_110->StatusCode);
    val_01.len = sVar6.len;
    local_a0 = sVar6.str;
    local_c0 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_c0)[0].tab = (interface____itab *)&string___String_type;
    (*local_c0)[0].data = &gostr_file_list_request_list_interface;
    val_01.str = local_a0;
    pvVar1 = runtime::runtime_convTstring(val_01);
    (*local_c0)[1].tab = (interface____itab *)&string___String_type;
    (*local_c0)[1].data = pvVar1;
    sVar6 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_e0,mVar11.~r0.len);
    pvVar1 = runtime::runtime_convTstring(sVar6);
    (*local_c0)[2].tab = (interface____itab *)&string___String_type;
    (*local_c0)[2].data = pvVar1;
    args_01.len = 3;
    args_01.array = (interface___ *)local_c0;
    args_01.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_90.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_90.data)->msg).len = 0x2e;
    (((github_com_pkg_errors_fundamental *)local_90.data)->msg).str =
         "file list request list interface code not 200 ";
    ((github_com_pkg_errors_fundamental *)local_90.data)->stack =
         (github_com_pkg_errors_stack *)local_c8;
    iStack_70 = 0;
    local_90.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    local_80 = (uint8 *)uVar4;
    iStack_78 = uVar5;
    (**ppcStack_10)();
    mVar14.~r0.len = iStack_78;
    mVar14.~r0.array = local_80;
    mVar14.~r0.cap = iStack_70;
    mVar14.~r2 = 0x2a38;
    mVar14.~r1.tab = (error_itab *)local_90.tab;
    mVar14.~r1.data = local_90.data;
    return mVar14;
  }
  sVar6 = (*peVar3->Error)(local_f8);
  val_00.len = sVar6.len;
  local_a0 = sVar6.str;
  local_b8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_b8)[0].tab = (interface____itab *)&string___String_type;
  (*local_b8)[0].data = &gostr_file_list_request_list_get_respo;
  val_00.str = local_a0;
  pvVar1 = runtime::runtime_convTstring(val_00);
  (*local_b8)[1].tab = (interface____itab *)&string___String_type;
  (*local_b8)[1].data = pvVar1;
  args_00.len = 2;
  args_00.array = (interface___ *)local_b8;
  args_00.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  err.data = local_f8;
  err.tab = (runtime_itab *)peVar3;
  message_00.len = 0x29;
  message_00.str = (uint8 *)"file list request list get response error";
  local_90 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message_00);
  iStack_70 = 0;
  local_80 = (uint8 *)uVar4;
  iStack_78 = uVar5;
  (**ppcStack_10)();
  mVar13.~r0.len = iStack_78;
  mVar13.~r0.array = local_80;
  mVar13.~r0.cap = iStack_70;
  mVar13.~r2 = 0x2a38;
  mVar13.~r1.tab = (error_itab *)local_90.tab;
  mVar13.~r1.data = local_90.data;
  return mVar13;
}

