// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).UploadFile  (FUNC-0xd3c860, entry 0xd3c860)


/* WARNING: Removing unreachable block (ram,0x00d3ce03) */
/* WARNING: Removing unreachable block (ram,0x00d3d1e3) */
/* WARNING: Removing unreachable block (ram,0x00d3d3e0) */
/* WARNING: Removing unreachable block (ram,0x00d3d36b) */
/* WARNING: Removing unreachable block (ram,0x00d3d06c) */
/* WARNING: Removing unreachable block (ram,0x00d3cf7c) */
/* WARNING: Removing unreachable block (ram,0x00d3c9e5) */
/* WARNING: Removing unreachable block (ram,0x00d3c9b5) */
/* WARNING: Removing unreachable block (ram,0x00d3cf43) */
/* WARNING: Removing unreachable block (ram,0x00d3d00d) */
/* WARNING: Removing unreachable block (ram,0x00d3d5b5) */
/* WARNING: Removing unreachable block (ram,0x00d3d322) */
/* WARNING: Removing unreachable block (ram,0x00d3d78a) */
/* WARNING: Removing unreachable block (ram,0x00d3cc70) */
/* WARNING: Removing unreachable block (ram,0x00d3cb23) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).UploadFile(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string purpose, mime/multipart.File
   fileInfo, mime/multipart.FileHeader * fileHeader, encoding/json.RawMessage ~r0,
   encoding/json.RawMessage ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c8a70 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:598
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).UploadFile(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}, 8) ???
   Golang signature [from_rtti_method]: func (*repo) UploadFile(core.Context, string,
   multipart.File, *multipart.FileHeader) (json.RawMessage, error, int)
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo___repo__UploadFile
          (app_internal_web_repository_api_repo_openai_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          mime_multipart_File param_4,mime_multipart_FileHeader *param_5)

{
  sdword extraout_EAX;
  sdword extraout_EAX_00;
  io_Reader_itab *piVar1;
  unsafe_Pointer pvVar2;
  undefined8 *puVar3;
  string *oldPtr;
  uint newLen;
  undefined8 uVar4;
  undefined8 uVar5;
  string sVar6;
  string sVar7;
  io_Writer dst;
  string val;
  error err;
  error eVar8;
  string val_00;
  error err_00;
  context_Context ctx;
  string val_01;
  error err_01;
  string s;
  string sVar9;
  string s_00;
  io_Reader r;
  string val_02;
  error err_02;
  string val_03;
  io_Reader r_00;
  string val_04;
  error err_03;
  string val_05;
  error err_04;
  multireturn_int64_error_ mVar10;
  multireturn_net_http_Request___error_ mVar11;
  __string _Var12;
  multireturn_net_http_Response___error_ mVar13;
  multireturn_io_Writer_error_ mVar14;
  multireturn___byte_error_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  multireturn_encoding_json_RawMessage_error_int_ mVar18;
  multireturn_encoding_json_RawMessage_error_int_ mVar19;
  multireturn_encoding_json_RawMessage_error_int_ mVar20;
  multireturn_encoding_json_RawMessage_error_int_ mVar21;
  multireturn_encoding_json_RawMessage_error_int_ mVar22;
  multireturn_encoding_json_RawMessage_error_int_ mVar23;
  multireturn_encoding_json_RawMessage_error_int_ mVar24;
  multireturn_encoding_json_RawMessage_error_int_ mVar25;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  __interface___ args_04;
  __interface___ args_05;
  io_Reader src;
  string message;
  string method;
  string message_00;
  string s_01;
  string message_01;
  string message_02;
  string message_03;
  string sVar26;
  __interface___ _Var27;
  string url;
  io_Reader body;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  mime_multipart_File param_4_spill;
  mime_multipart_FileHeader *param_5_spill;
  runtime__defer local_1e8;
  runtime__defer local_1a0;
  net_http_Response *local_158;
  mime_multipart_Writer *local_150;
  char *local_148;
  net_http_Request *local_140;
  unsafe_Pointer local_138;
  bytes_Buffer *local_130;
  unsafe_Pointer local_128;
  net_http_Header local_120;
  runtime_hmap *local_118;
  void *local_110;
  void *local_108;
  void *local_100;
  net_http_Client *local_f8;
  uint8 *local_f0;
  interface___ (*local_e8) [2];
  interface___ (*local_e0) [2];
  github_com_pkg_errors_stack *local_d8;
  interface___ (*local_d0) [3];
  interface___ (*local_c8) [2];
  string (*local_c0) [1];
  undefined8 *local_b8;
  interface___ (*local_b0) [2];
  interface___ (*local_a8) [2];
  interface___ (*local_a0) [2];
  io_Writer_itab *local_98;
  go_uber_org_zap_SugaredLogger *local_90;
  mime_multipart_File_itab *local_88;
  error local_80;
  uint8 *local_70;
  int iStack_68;
  int local_60;
  func__ local_58;
  io_ReadCloser_itab *local_50;
  unsafe_Pointer pvStack_48;
  func__ local_40;
  io_ReadCloser_itab *local_38;
  unsafe_Pointer pvStack_30;
  internal_abi_Type *local_28;
  string *psStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: bytes.Buffer * payload@[???]
                       Unresolved local var: mime/multipart.Writer * writer@[???]
                       Unresolved local var: net/http.Client * client@[???]
                       Unresolved local var: net/http.Response * res@[???]
                       Unresolved local var: net/http.Request * req@[???]
                       Unresolved local var: []uint8 body@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: io.Writer part2@[???]
                       Unresolved local var: error errFile2@[???]
                       Unresolved local var: error err@[???] */
  uVar4 = 0;
  uVar5 = 0;
  while (&local_1e8.sp <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_60 = 0;
  local_80.data = (void *)uVar5;
  local_80.tab = (runtime_itab *)uVar4;
  local_88 = param_4.tab;
  local_70 = (uint8 *)uVar4;
  iStack_68 = uVar5;
  local_90 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_28 = &string___String_type;
  psStack_20 = &gostr_get_moonshot_file_upload_params__;
  local_18 = (internal_abi_Type *)uVar4;
  pvStack_10 = (unsafe_Pointer)uVar5;
  pvStack_10 = runtime::runtime_convTstring(param_5->Filename);
  local_18 = &string___String_type;
  _Var27.len = 2;
  _Var27.array = (interface___ *)&local_28;
  _Var27.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_90,_Var27);
  local_130 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  sVar6 = mime/multipart::mime_multipart_randomBoundary();
  local_98 = (io_Writer_itab *)sVar6.str;
  local_150 = runtime::runtime_newobject(&mime/multipart::mime_multipart_Writer___Struct_type.Type);
  (local_150->w).tab = (io_Writer_itab *)&bytes::_bytes_Buffer__implements__io_Writer__itab;
  (local_150->w).data = local_130;
  (local_150->boundary).len = sVar6.len;
  (local_150->boundary).str = (char *)local_98;
  sVar7.len = 0xc;
  sVar7.str = "file-extract";
  sVar9.len = 7;
  sVar9.str = "purpose";
  mime/multipart::mime_multipart___Writer__WriteField(local_150,sVar9,sVar7);
  sVar7 = path/filepath::path_filepath_Base(param_5->Filename);
  sVar26.len = 4;
  sVar26.str = "file";
  mVar14 = mime/multipart::mime_multipart___Writer__CreateFormFile(local_150,sVar26,sVar7);
  local_128 = mVar14.~r0.data;
  local_98 = mVar14.~r0.tab;
  piVar1 = (io_Reader_itab *)
           runtime::runtime_convI2I(&io::io_Reader___Interface_type,(runtime_itab *)local_88);
  dst.data = local_128;
  dst.tab = local_98;
  src.data = param_4.data;
  src.tab = piVar1;
  mVar10 = io::io_copyBuffer(dst,src,(__byte)ZEXT824(0));
  local_110 = mVar10.~r1.data;
  dst.data = mVar10.~r1.tab;
  if (dst.data != (error_itab *)0x0) {
    sVar7 = (*(dst.data)->Error)(local_110);
    val.len = sVar7.len;
    local_98 = (io_Writer_itab *)sVar7.str;
    local_a0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_a0)[0].tab = (interface____itab *)&string___String_type;
    (*local_a0)[0].data = &gostr_copy_file_info_to_part2_error;
    val.str = (char *)local_98;
    pvVar2 = runtime::runtime_convTstring(val);
    (*local_a0)[1].tab = (interface____itab *)&string___String_type;
    (*local_a0)[1].data = pvVar2;
    args.len = 2;
    args.array = (interface___ *)local_a0;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_110;
    err.tab = (runtime_itab *)dst.data;
    sVar6.len = 0x1d;
    sVar6.str = (uint8 *)"copy file info to part2 error";
    local_80 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,sVar6);
    local_60 = 0;
    local_70 = (uint8 *)uVar4;
    iStack_68 = uVar5;
    runtime::runtime_deferreturn();
    mVar16.~r0.len = iStack_68;
    mVar16.~r0.array = local_70;
    mVar16.~r0.cap = local_60;
    mVar16.~r2 = 0x2a31;
    mVar16.~r1.tab = (error_itab *)local_80.tab;
    mVar16.~r1.data = local_80.data;
    return mVar16;
  }
  eVar8 = mime/multipart::mime_multipart___Writer__Close(local_150);
  local_100 = eVar8.data;
  err_00.tab = eVar8.tab;
  if (err_00.tab != (error_itab *)0x0) {
    sVar7 = (*(err_00.tab)->Error)(local_100);
    val_00.len = sVar7.len;
    local_98 = (io_Writer_itab *)sVar7.str;
    local_a8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_a8)[0].tab = (interface____itab *)&string___String_type;
    (*local_a8)[0].data = &gostr_file_upload_writer_close_error;
    val_00.str = (char *)local_98;
    pvVar2 = runtime::runtime_convTstring(val_00);
    (*local_a8)[1].tab = (interface____itab *)&string___String_type;
    (*local_a8)[1].data = pvVar2;
    args_00.len = 2;
    args_00.array = (interface___ *)local_a8;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    err_00.data = local_100;
    message.len = 0x1e;
    message.str = (uint8 *)"file upload writer close error";
    local_80 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_00,message);
    local_60 = 0;
    local_70 = (uint8 *)uVar4;
    iStack_68 = uVar5;
    runtime::runtime_deferreturn();
    mVar17.~r0.len = iStack_68;
    mVar17.~r0.array = local_70;
    mVar17.~r0.cap = local_60;
    mVar17.~r2 = 0x2a32;
    mVar17.~r1.tab = (error_itab *)local_80.tab;
    mVar17.~r1.data = local_80.data;
    return mVar17;
  }
  local_f8 = runtime::runtime_newobject(&net/http::net_http_Client___Struct_type.Type);
  ctx.data = &runtime_zerobase;
  ctx.tab = (context_Context_itab *)
            &context::context_backgroundCtx__implements__context_Context__itab;
  method.len = 4;
  method.str = "POST";
  url.len = 0x20;
  url.str = "https://api.moonshot.cn/v1/files";
  body.data = local_130;
  body.tab = (io_Reader_itab *)&bytes::_bytes_Buffer__implements__io_Reader__itab;
  mVar11 = net/http::net_http_NewRequestWithContext(ctx,method,url,body);
  local_100 = mVar11.~r1.data;
  dst.data = mVar11.~r1.tab;
  local_140 = mVar11.~r0;
  if (dst.data != (error_itab *)0x0) {
    sVar7 = (*(dst.data)->Error)(local_100);
    val_01.len = sVar7.len;
    local_98 = (io_Writer_itab *)sVar7.str;
    local_b0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_b0)[0].tab = (interface____itab *)&string___String_type;
    (*local_b0)[0].data = &gostr_file_upload_request_upload_inter;
    val_01.str = (char *)local_98;
    pvVar2 = runtime::runtime_convTstring(val_01);
    (*local_b0)[1].tab = (interface____itab *)&string___String_type;
    (*local_b0)[1].data = pvVar2;
    args_01.len = 2;
    args_01.array = (interface___ *)local_b0;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    err_01.data = local_100;
    err_01.tab = (runtime_itab *)dst.data;
    message_00.len = 0x36;
    message_00.str = (uint8 *)"file upload request upload interface new request error";
    local_80 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_01,message_00);
    local_60 = 0;
    local_70 = (uint8 *)uVar4;
    iStack_68 = uVar5;
    runtime::runtime_deferreturn();
    mVar18.~r0.len = iStack_68;
    mVar18.~r0.array = local_70;
    mVar18.~r0.cap = local_60;
    mVar18.~r2 = 0x2a33;
    mVar18.~r1.tab = (error_itab *)local_80.tab;
    mVar18.~r1.data = local_80.data;
    return mVar18;
  }
  local_118 = local_140->Header;
  s.len = 0xd;
  s.str = "Authorization";
  sVar7 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_118,sVar7);
  newLen = puVar3[1] + 1;
  oldPtr = (string *)*puVar3;
  if ((uint)puVar3[2] < newLen) {
    local_b8 = puVar3;
    _Var12 = runtime::runtime_growslice(oldPtr,newLen,puVar3[2],1,&string___String_type);
    newLen = _Var12.len;
    oldPtr = _Var12.array;
    local_b8[2] = _Var12.cap;
    *local_b8 = oldPtr;
    puVar3 = local_b8;
  }
  puVar3[1] = newLen;
  oldPtr[newLen - 1].len = 0x3a;
  oldPtr[newLen - 1].str = &DAT_0112fa40;
  sVar7 = mime/multipart::mime_multipart___Writer__FormDataContentType(local_150);
  local_148 = sVar7.str;
  local_120 = local_140->Header;
  s_00.len = 0xc;
  s_00.str = "Content-Type";
  sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_98 = (io_Writer_itab *)sVar9.str;
  local_c0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_c0)[0].len = sVar7.len;
  (*local_c0)[0].str = local_148;
  s_01.len = sVar9.len;
  s_01.str = (char *)local_98;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_120,s_01);
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_c0;
  mVar13 = net/http::net_http___Client__do(local_f8,local_140);
  local_100 = mVar13.~r1.data;
  dst.data = mVar13.~r1.tab;
  local_158 = mVar13.~r0;
  if (dst.data != (error_itab *)0x0) {
    sVar7 = (*(dst.data)->Error)(local_100);
    val_05.len = sVar7.len;
    local_98 = (io_Writer_itab *)sVar7.str;
    local_e8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_e8)[0].tab = (interface____itab *)&string___String_type;
    (*local_e8)[0].data = &gostr_file_upload_request_upload_inter;
    val_05.str = (char *)local_98;
    pvVar2 = runtime::runtime_convTstring(val_05);
    (*local_e8)[1].tab = (interface____itab *)&string___String_type;
    (*local_e8)[1].data = pvVar2;
    args_05.len = 2;
    args_05.array = (interface___ *)local_e8;
    args_05.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_05);
    err_04.data = local_100;
    err_04.tab = (runtime_itab *)dst.data;
    message_03.len = 0x35;
    message_03.str = (uint8 *)"file upload request upload interface do request error";
    local_80 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_04,message_03);
    local_60 = 0;
    local_70 = (uint8 *)uVar4;
    iStack_68 = uVar5;
    runtime::runtime_deferreturn();
    mVar25.~r0.len = iStack_68;
    mVar25.~r0.array = local_70;
    mVar25.~r0.cap = local_60;
    mVar25.~r2 = 0x2a34;
    mVar25.~r1.tab = (error_itab *)local_80.tab;
    mVar25.~r1.data = local_80.data;
    return mVar25;
  }
  if (local_158->StatusCode == 200) {
    local_50 = (local_158->Body).tab;
    pvStack_48 = (local_158->Body).data;
    local_58.F = app_internal_web_repository_api_repo_openai_model_repo___repo__UploadFile_func2;
    local_1e8.fn = &local_58;
    runtime::runtime_deferprocStack(&local_1e8);
    if (extraout_EAX_00 != 0) {
      runtime::runtime_deferreturn();
      mVar24.~r0.len = iStack_68;
      mVar24.~r0.array = local_70;
      mVar24.~r0.cap = local_60;
      mVar24.~r1.tab = (error_itab *)local_80.tab;
      mVar24.~r1.data = local_80.data;
      mVar24.~r2 = 0;
      return mVar24;
    }
    local_138 = (local_158->Body).data;
    r_00.tab = (io_Reader_itab *)
               runtime::runtime_convI2I
                         (&io::io_Reader___Interface_type,(runtime_itab *)(local_158->Body).tab);
    r_00.data = local_138;
    mVar15 = io::io_ReadAll(r_00);
    local_100 = mVar15.~r1.data;
    dst.data = mVar15.~r1.tab;
    if (dst.data == (error_itab *)0x0) {
      local_80.data = (void *)uVar5;
      local_80.tab = (runtime_itab *)uVar4;
      local_70 = mVar15.~r0.array;
      iStack_68 = mVar15.~r0.len;
      local_60 = mVar15.~r0.cap;
      runtime::runtime_deferreturn();
      mVar23.~r0.len = iStack_68;
      mVar23.~r0.array = local_70;
      mVar23.~r0.cap = local_60;
      mVar23.~r1.tab = (error_itab *)local_80.tab;
      mVar23.~r1.data = local_80.data;
      mVar23.~r2 = 0;
      return mVar23;
    }
    sVar7 = (*(dst.data)->Error)(local_100);
    val_04.len = sVar7.len;
    local_98 = (io_Writer_itab *)sVar7.str;
    local_e0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_e0)[0].tab = (interface____itab *)&string___String_type;
    (*local_e0)[0].data = &gostr_file_upload_request_upload_inter;
    val_04.str = (char *)local_98;
    pvVar2 = runtime::runtime_convTstring(val_04);
    (*local_e0)[1].tab = (interface____itab *)&string___String_type;
    (*local_e0)[1].data = pvVar2;
    args_04.len = 2;
    args_04.array = (interface___ *)local_e0;
    args_04.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_04);
    err_03.data = local_100;
    err_03.tab = (runtime_itab *)dst.data;
    message_02.len = 0x37;
    message_02.str = (uint8 *)"file upload request upload interface get response error";
    local_80 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_03,message_02);
    local_60 = 0;
    local_70 = (uint8 *)uVar4;
    iStack_68 = uVar5;
    runtime::runtime_deferreturn();
    mVar22.~r0.len = iStack_68;
    mVar22.~r0.array = local_70;
    mVar22.~r0.cap = local_60;
    mVar22.~r2 = 0x2a35;
    mVar22.~r1.tab = (error_itab *)local_80.tab;
    mVar22.~r1.data = local_80.data;
    return mVar22;
  }
                    /* Unresolved local var: []uint8 body@[???]
                       Unresolved local var: error err@[???] */
  local_38 = (local_158->Body).tab;
  pvStack_30 = (local_158->Body).data;
  local_40.F = app_internal_web_repository_api_repo_openai_model_repo___repo__UploadFile_func1;
  local_1a0.fn = &local_40;
  runtime::runtime_deferprocStack(&local_1a0);
  if (extraout_EAX != 0) {
    runtime::runtime_deferreturn();
    mVar21.~r0.len = iStack_68;
    mVar21.~r0.array = local_70;
    mVar21.~r0.cap = local_60;
    mVar21.~r1.tab = (error_itab *)local_80.tab;
    mVar21.~r1.data = local_80.data;
    mVar21.~r2 = 0;
    return mVar21;
  }
  local_98 = (local_158->Body).data;
  r.tab = (io_Reader_itab *)
          runtime::runtime_convI2I
                    (&io::io_Reader___Interface_type,(runtime_itab *)(local_158->Body).tab);
  r.data = local_98;
  mVar15 = io::io_ReadAll(r);
  local_108 = mVar15.~r1.data;
  dst.data = mVar15.~r1.tab;
  local_f0 = mVar15.~r0.array;
  if (dst.data == (error_itab *)0x0) {
    sVar7 = net/http::net_http_StatusText(local_158->StatusCode);
    val_03.len = sVar7.len;
    local_98 = (io_Writer_itab *)sVar7.str;
    local_d0 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_d0)[0].tab = (interface____itab *)&string___String_type;
    (*local_d0)[0].data = &gostr_file_retrieve_request_upload_int;
    val_03.str = (char *)local_98;
    pvVar2 = runtime::runtime_convTstring(val_03);
    (*local_d0)[1].tab = (interface____itab *)&string___String_type;
    (*local_d0)[1].data = pvVar2;
    sVar7 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_f0,mVar15.~r0.len);
    pvVar2 = runtime::runtime_convTstring(sVar7);
    (*local_d0)[2].tab = (interface____itab *)&string___String_type;
    (*local_d0)[2].data = pvVar2;
    args_03.len = 3;
    args_03.array = (interface___ *)local_d0;
    args_03.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_03);
    local_d8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_80.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_80.data)->msg).len = 0x34;
    (((github_com_pkg_errors_fundamental *)local_80.data)->msg).str =
         "file retrieve request upload interface code not 200 ";
    ((github_com_pkg_errors_fundamental *)local_80.data)->stack =
         (github_com_pkg_errors_stack *)local_d8;
    local_60 = 0;
    local_80.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    local_70 = (uint8 *)uVar4;
    iStack_68 = uVar5;
    runtime::runtime_deferreturn();
    mVar20.~r0.len = iStack_68;
    mVar20.~r0.array = local_70;
    mVar20.~r0.cap = local_60;
    mVar20.~r2 = 0x2a35;
    mVar20.~r1.tab = (error_itab *)local_80.tab;
    mVar20.~r1.data = local_80.data;
    return mVar20;
  }
  sVar7 = (*(dst.data)->Error)(local_108);
  val_02.len = sVar7.len;
  local_98 = (io_Writer_itab *)sVar7.str;
  local_c8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_c8)[0].tab = (interface____itab *)&string___String_type;
  (*local_c8)[0].data = &gostr_file_upload_request_upload_inter;
  val_02.str = (char *)local_98;
  pvVar2 = runtime::runtime_convTstring(val_02);
  (*local_c8)[1].tab = (interface____itab *)&string___String_type;
  (*local_c8)[1].data = pvVar2;
  args_02.len = 2;
  args_02.array = (interface___ *)local_c8;
  args_02.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
  err_02.data = local_108;
  err_02.tab = (runtime_itab *)dst.data;
  message_01.len = 0x37;
  message_01.str = (uint8 *)"file upload request upload interface get response error";
  local_80 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err_02,message_01);
  local_60 = 0;
  local_70 = (uint8 *)uVar4;
  iStack_68 = uVar5;
  runtime::runtime_deferreturn();
  mVar19.~r0.len = iStack_68;
  mVar19.~r0.array = local_70;
  mVar19.~r0.cap = local_60;
  mVar19.~r2 = 0x2a35;
  mVar19.~r1.tab = (error_itab *)local_80.tab;
  mVar19.~r1.data = local_80.data;
  return mVar19;
}

