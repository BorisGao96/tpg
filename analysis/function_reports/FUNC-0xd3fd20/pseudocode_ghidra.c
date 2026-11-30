// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent  (FUNC-0xd3fd20, entry 0xd3fd20)


/* WARNING: Removing unreachable block (ram,0x00d4036b) */
/* WARNING: Removing unreachable block (ram,0x00d40322) */
/* WARNING: Removing unreachable block (ram,0x00d40086) */
/* WARNING: Removing unreachable block (ram,0x00d4004d) */
/* WARNING: Removing unreachable block (ram,0x00d403e0) */
/* WARNING: Removing unreachable block (ram,0x00d401d5) */
/* WARNING: Removing unreachable block (ram,0x00d40575) */
/* WARNING: Removing unreachable block (ram,0x00d4072a) */
/* WARNING: Removing unreachable block (ram,0x00d3ff14) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string fileId,
   encoding/json.RawMessage ~r0, encoding/json.RawMessage ~r0, error ~r1, error ~r1, int ~r2, int
   ~r2)
   Golang function info: {@address 021c8dd0 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:764
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent(8, struct? {8,
   8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) RetrieveFileContent(core.Context, string)
   (json.RawMessage, error, int)
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo___repo__RetrieveFileContent
          (app_internal_web_repository_api_repo_openai_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  unsafe_Pointer pvVar1;
  undefined8 *puVar2;
  string *oldPtr;
  uint newLen;
  undefined8 uVar3;
  undefined8 uVar4;
  string sVar5;
  context_Context ctx;
  string val;
  error eVar6;
  string s;
  io_Reader r;
  string val_00;
  error err;
  string val_01;
  io_Reader r_00;
  string val_02;
  error err_00;
  string val_03;
  error err_01;
  multireturn_net_http_Request___error_ mVar7;
  __string _Var8;
  multireturn_net_http_Response___error_ mVar9;
  multireturn___byte_error_ mVar10;
  multireturn_encoding_json_RawMessage_error_int_ mVar11;
  multireturn_encoding_json_RawMessage_error_int_ mVar12;
  multireturn_encoding_json_RawMessage_error_int_ mVar13;
  multireturn_encoding_json_RawMessage_error_int_ mVar14;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  string a0;
  __interface___ _Var17;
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
  string a2;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  void *local_128;
  net_http_Response *local_120;
  net_http_Request *local_118;
  char *local_110;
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
  
                    /* Unresolved local var: net/http.Client * client@[???]
                       Unresolved local var: net/http.Request * req@[???]
                       Unresolved local var: net/http.Response * res@[???]
                       Unresolved local var: []uint8 body@[???]
                       Unresolved local var: string url@[???]
                       Unresolved local var: string method@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R1.data@[???]
                       Unresolved local var: uintptr ~R1.itab@[???] */
  uVar3 = 0;
  uVar4 = 0;
  while (&local_128 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_80 = (uint8 *)0x0;
  local_90.data = (void *)uVar4;
  local_90.tab = (runtime_itab *)uVar3;
  a0.len = 0x21;
  a0.str = "https://api.moonshot.cn/v1/files/";
  a2.len = 8;
  a2.str = "/content";
  iStack_78 = uVar3;
  iStack_70 = uVar4;
  local_18 = (code **)uVar3;
  ppcStack_10 = (code **)uVar4;
  sVar5 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0,param_3,a2);
  local_110 = sVar5.str;
  local_98 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_38 = &string___String_type;
  psStack_30 = &gostr_get_moonshot_file_retrieve_conte;
  sVar5.str = local_110;
  local_28 = (internal_abi_Type *)uVar3;
  pvStack_20 = (unsafe_Pointer)uVar4;
  pvStack_20 = runtime::runtime_convTstring(sVar5);
  local_28 = &string___String_type;
  _Var17.len = 2;
  _Var17.array = (interface___ *)&local_38;
  _Var17.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_98,_Var17);
  local_e8 = runtime::runtime_newobject(&net/http::net_http_Client___Struct_type.Type);
  ctx.data = &runtime_zerobase;
  ctx.tab = (context_Context_itab *)
            &context::context_backgroundCtx__implements__context_Context__itab;
  url.len = sVar5.len;
  url.str = local_110;
  method.len = 3;
  method.str = "GET";
  mVar7 = net/http::net_http_NewRequestWithContext(ctx,method,url,(io_Reader)ZEXT816(0));
  local_128 = mVar7.~r1.data;
  ctx.data = mVar7.~r1.tab;
  local_118 = mVar7.~r0;
  if (ctx.data != (error_itab *)0x0) {
    sVar5 = (*(ctx.data)->Error)(local_128);
    val.len = sVar5.len;
    local_a0 = sVar5.str;
    local_a8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_a8)[0].tab = (interface____itab *)&string___String_type;
    (*local_a8)[0].data = &gostr_file_retrieve_content_request_re;
    val.str = local_a0;
    pvVar1 = runtime::runtime_convTstring(val);
    (*local_a8)[1].tab = (interface____itab *)&string___String_type;
    (*local_a8)[1].data = pvVar1;
    args.len = 2;
    args.array = (interface___ *)local_a8;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    eVar6.data = local_128;
    eVar6.tab = (runtime_itab *)ctx.data;
    message.len = 0x42;
    message.str = (uint8 *)"file retrieve content request retrieve interface new request error";
    eVar6 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar6,message);
    mVar11.~r0.len = uVar4;
    mVar11.~r0.array = (uint8 *)uVar3;
    mVar11.~r0.cap = 0;
    mVar11.~r2 = 0x2a3f;
    mVar11.~r1.tab = (error_itab *)eVar6.tab;
    mVar11.~r1.data = eVar6.data;
    return mVar11;
  }
  local_100 = local_118->Header;
  s.len = 0xd;
  s.str = "Authorization";
  sVar5 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_100,sVar5);
  newLen = puVar2[1] + 1;
  oldPtr = (string *)*puVar2;
  if ((uint)puVar2[2] < newLen) {
    local_b0 = puVar2;
    _Var8 = runtime::runtime_growslice(oldPtr,newLen,puVar2[2],1,&string___String_type);
    newLen = _Var8.len;
    oldPtr = _Var8.array;
    local_b0[2] = _Var8.cap;
    *local_b0 = oldPtr;
    puVar2 = local_b0;
  }
  puVar2[1] = newLen;
  oldPtr[newLen - 1].len = 0x3a;
  oldPtr[newLen - 1].str = &DAT_0112fa40;
  mVar9 = net/http::net_http___Client__do(local_e8,local_118);
  local_f0 = mVar9.~r1.data;
  ctx.data = mVar9.~r1.tab;
  local_120 = mVar9.~r0;
  if (ctx.data != (error_itab *)0x0) {
    sVar5 = (*(ctx.data)->Error)(local_f0);
    val_03.len = sVar5.len;
    local_a0 = sVar5.str;
    local_d8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_d8)[0].tab = (interface____itab *)&string___String_type;
    (*local_d8)[0].data = &gostr_file_retrieve_content_request_re;
    val_03.str = local_a0;
    pvVar1 = runtime::runtime_convTstring(val_03);
    (*local_d8)[1].tab = (interface____itab *)&string___String_type;
    (*local_d8)[1].data = pvVar1;
    args_03.len = 2;
    args_03.array = (interface___ *)local_d8;
    args_03.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_03);
    err_01.data = local_f0;
    err_01.tab = (runtime_itab *)ctx.data;
    message_02.len = 0x41;
    message_02.str = (uint8 *)"file retrieve content request retrieve interface do request error";
    eVar6 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_01,message_02);
    mVar16.~r0.len = uVar4;
    mVar16.~r0.array = (uint8 *)uVar3;
    mVar16.~r0.cap = 0;
    mVar16.~r2 = 0x2a40;
    mVar16.~r1.tab = (error_itab *)eVar6.tab;
    mVar16.~r1.data = eVar6.data;
    return mVar16;
  }
  if (local_120->StatusCode == 200) {
    pvStack_58 = (local_120->Body).data;
    local_60 = (local_120->Body).tab;
    local_68 = 
    app_internal_web_repository_api_repo_openai_model_repo___repo__RetrieveFileContent_func2;
    local_18 = &local_68;
    local_108 = (local_120->Body).data;
    r_00.tab = (io_Reader_itab *)
               runtime::runtime_convI2I
                         (&io::io_Reader___Interface_type,(runtime_itab *)(local_120->Body).tab);
    r_00.data = local_108;
    mVar10 = io::io_ReadAll(r_00);
    local_f0 = mVar10.~r1.data;
    ctx.data = mVar10.~r1.tab;
    if (ctx.data == (error_itab *)0x0) {
      local_90.data = (void *)uVar4;
      local_90.tab = (runtime_itab *)uVar3;
      local_80 = mVar10.~r0.array;
      iStack_78 = mVar10.~r0.len;
      iStack_70 = mVar10.~r0.cap;
      (**local_18)();
      mVar15.~r0.len = iStack_78;
      mVar15.~r0.array = local_80;
      mVar15.~r0.cap = iStack_70;
      mVar15.~r1.tab = (error_itab *)local_90.tab;
      mVar15.~r1.data = local_90.data;
      mVar15.~r2 = 0;
      return mVar15;
    }
    sVar5 = (*(ctx.data)->Error)(local_f0);
    val_02.len = sVar5.len;
    local_a0 = sVar5.str;
    local_d0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_d0)[0].tab = (interface____itab *)&string___String_type;
    (*local_d0)[0].data = &gostr_file_retrieve_content_request_re;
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
    err_00.tab = (runtime_itab *)ctx.data;
    message_01.len = 0x39;
    message_01.str = (uint8 *)"file retrieve content request retrieve get response error";
    local_90 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message_01);
    iStack_70 = 0;
    local_80 = (uint8 *)uVar3;
    iStack_78 = uVar4;
    (**local_18)();
    mVar14.~r0.len = iStack_78;
    mVar14.~r0.array = local_80;
    mVar14.~r0.cap = iStack_70;
    mVar14.~r2 = 0x2a41;
    mVar14.~r1.tab = (error_itab *)local_90.tab;
    mVar14.~r1.data = local_90.data;
    return mVar14;
  }
                    /* Unresolved local var: []uint8 body@[???]
                       Unresolved local var: error err@[???] */
  pvStack_40 = (local_120->Body).data;
  local_48 = (local_120->Body).tab;
  local_50 = 
  app_internal_web_repository_api_repo_openai_model_repo___repo__RetrieveFileContent_func1;
  ppcStack_10 = &local_50;
  local_a0 = (local_120->Body).data;
  r.tab = (io_Reader_itab *)
          runtime::runtime_convI2I
                    (&io::io_Reader___Interface_type,(runtime_itab *)(local_120->Body).tab);
  r.data = local_a0;
  mVar10 = io::io_ReadAll(r);
  local_f8 = mVar10.~r1.data;
  ctx.data = mVar10.~r1.tab;
  local_e0 = mVar10.~r0.array;
  if (ctx.data == (error_itab *)0x0) {
    sVar5 = net/http::net_http_StatusText(local_120->StatusCode);
    val_01.len = sVar5.len;
    local_a0 = sVar5.str;
    local_c0 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_c0)[0].tab = (interface____itab *)&string___String_type;
    (*local_c0)[0].data = &gostr_file_retrieve_content_request_re;
    val_01.str = local_a0;
    pvVar1 = runtime::runtime_convTstring(val_01);
    (*local_c0)[1].tab = (interface____itab *)&string___String_type;
    (*local_c0)[1].data = pvVar1;
    sVar5 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_e0,mVar10.~r0.len);
    pvVar1 = runtime::runtime_convTstring(sVar5);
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
    (((github_com_pkg_errors_fundamental *)local_90.data)->msg).len = 0x3e;
    (((github_com_pkg_errors_fundamental *)local_90.data)->msg).str =
         "file retrieve content request retrieve interface code not 200 ";
    ((github_com_pkg_errors_fundamental *)local_90.data)->stack =
         (github_com_pkg_errors_stack *)local_c8;
    iStack_70 = 0;
    local_90.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    local_80 = (uint8 *)uVar3;
    iStack_78 = uVar4;
    (**ppcStack_10)();
    mVar13.~r0.len = iStack_78;
    mVar13.~r0.array = local_80;
    mVar13.~r0.cap = iStack_70;
    mVar13.~r2 = 0x2a41;
    mVar13.~r1.tab = (error_itab *)local_90.tab;
    mVar13.~r1.data = local_90.data;
    return mVar13;
  }
  sVar5 = (*(ctx.data)->Error)(local_f8);
  val_00.len = sVar5.len;
  local_a0 = sVar5.str;
  local_b8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_b8)[0].tab = (interface____itab *)&string___String_type;
  (*local_b8)[0].data = &gostr_file_retrieve_content_request_re;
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
  err.tab = (runtime_itab *)ctx.data;
  message_00.len = 0x31;
  message_00.str = (uint8 *)"file retrieve request retrieve get response error";
  local_90 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message_00);
  iStack_70 = 0;
  local_80 = (uint8 *)uVar3;
  iStack_78 = uVar4;
  (**ppcStack_10)();
  mVar12.~r0.len = iStack_78;
  mVar12.~r0.array = local_80;
  mVar12.~r0.cap = iStack_70;
  mVar12.~r2 = 0x2a41;
  mVar12.~r1.tab = (error_itab *)local_90.tab;
  mVar12.~r1.data = local_90.data;
  return mVar12;
}

