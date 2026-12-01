// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/pot_api_repo::app/internal/web/repository/api_repo/pot_api_repo.(*repo).GetResult  (FUNC-0xd41a00, entry 0xd41a00)


/* WARNING: Removing unreachable block (ram,0x00d41eb6) */
/* WARNING: Removing unreachable block (ram,0x00d4222f) */
/* WARNING: Removing unreachable block (ram,0x00d420ca) */
/* WARNING: Removing unreachable block (ram,0x00d41ce0) */
/* WARNING: Removing unreachable block (ram,0x00d41bf9) */
/* WARNING: Removing unreachable block (ram,0x00d41ca2) */
/* WARNING: Removing unreachable block (ram,0x00d41dd0) */
/* WARNING: Removing unreachable block (ram,0x00d42140) */
/* WARNING: Removing unreachable block (ram,0x00d422a3) */
/* WARNING: Removing unreachable block (ram,0x00d41efb) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/pot_api_repo.(*repo).GetResult(app/internal/web/repository/api_repo/pot_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string prams,
   encoding/json.RawMessage ~r0, encoding/json.RawMessage ~r0, error ~r1, error ~r1, int ~r2, int
   ~r2)
   Golang function info: {@address 021c9188 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/pot_api_repo/repo_result.go:56
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/pot_api_repo.(*repo).GetResult(8, struct? {8, 8}, struct?
   {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string)
   (json.RawMessage, error, int)
   Golang method in type {@address 00fae3a0 *pot_api_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/pot_api_repo::
app_internal_web_repository_api_repo_pot_api_repo___repo__GetResult
          (app_internal_web_repository_api_repo_pot_api_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  runtime_hmap *h;
  unsafe_Pointer pvVar1;
  time_Duration timeout;
  undefined8 *puVar2;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar3;
  int iVar4;
  uint oldCap;
  uint newLen;
  int iVar5;
  error_itab *peVar6;
  int dstLen;
  uint uVar7;
  undefined8 uVar8;
  int iVar9;
  any v;
  string sVar10;
  string sVar11;
  context_Context parent;
  string sVar12;
  string val;
  error err;
  error eVar13;
  multireturn_context_Context_context_CancelFunc___ mVar14;
  __byte val_00;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var15;
  __byte data;
  multireturn___byte_error_ mVar16;
  multireturn___uint8_error_ mVar17;
  multireturn_encoding_json_RawMessage_error_int_ mVar18;
  multireturn_encoding_json_RawMessage_error_int_ mVar19;
  multireturn_encoding_json_RawMessage_error_int_ mVar20;
  multireturn_encoding_json_RawMessage_error_int_ mVar21;
  any v_00;
  string a1;
  string scene;
  string rawurl;
  string s;
  string substr;
  string message;
  string a0;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  app_internal_web_repository_api_repo_pot_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string in_stack_fffffffffffffe38;
  interface___ in_stack_fffffffffffffe48;
  uint local_148;
  uint8 *local_140;
  uint8 *local_138;
  char *local_130;
  net_http_Header local_128;
  void *local_120;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_118;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_110;
  uint8 *local_108;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_100;
  unsafe_Pointer local_f8;
  interface___ (*local_f0) [2];
  github_com_pkg_errors_stack *local_e8;
  interface___ (*local_e0) [2];
  interface___ (*local_d8) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_d0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_c8;
  string (*local_c0) [1];
  char *local_b8;
  map_string_string *local_b0;
  error local_a8;
  char *local_98;
  int local_90;
  undefined8 local_88;
  int iStack_80;
  int local_78;
  runtime_hiter local_70;
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: map[string]string * &response@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity.PotApiParam
                       paramStu@[DW_OP_reg5(RDI); DW_OP_piece: 8; DW_OP_reg4(RSI); DW_OP_piece: 8]
                        */
  uVar8 = 0;
  iVar9 = 0;
  while (&local_148 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_78 = 0;
  local_a8.data = (void *)iVar9;
  local_a8.tab = (runtime_itab *)uVar8;
  local_98 = param_3.str;
  local_90 = param_3.len;
  local_88 = uVar8;
  iStack_80 = iVar9;
  local_10 = (context_CancelFunc *)uVar8;
  pvVar1 = runtime::runtime_convTstring(param_3);
  v.data = pvVar1;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/pot_api_repo/pot_api_entity::
           app_internal_web_repository_api_repo_pot_api_repo_pot_api_entity_PotApiParam___Struct_type
  ;
  mVar16 = encoding/json::encoding_json_Marshal(v);
  val_00.cap = mVar16.~r0.cap;
  val_00.len = mVar16.~r0.len;
  local_138 = mVar16.~r0.array;
  scene.len = 7;
  scene.str = (uint8 *)"pot_api";
  sVar10 = app_internal_web_repository_api_repo_pot_api_repo_getDomain
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,scene);
  sVar11.len = 10;
  sVar11.str = "/parse-pot";
  sVar11 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar10,sVar11);
  local_108 = (uint8 *)sVar11.str;
  sVar10.len = 7;
  sVar10.str = (uint8 *)"pot_api";
  timeout = app_internal_web_repository_api_repo_pot_api_repo_getTimeout(sVar10);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar14 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar14.~r1;
  rawurl.len = sVar11.len;
  rawurl.str = local_108;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_110 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar14.~r0,rawurl,method);
  local_128 = local_110->req->Header;
  sVar12.len = 0xc;
  sVar12.str = "Content-Type";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar12);
  local_148 = sVar12.len;
  local_b8 = sVar12.str;
  local_c0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_c0)[0].len = 0x10;
  (*local_c0)[0].str = "application/json";
  s.len = local_148;
  s.str = local_b8;
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_128,
                      s);
  puVar2[1] = 1;
  puVar2[2] = 1;
  *puVar2 = local_c0;
  val_00.array = local_138;
  runtime::runtime_convTslice(val_00);
  local_118 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_110);
  local_100 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_c8 = runtime::runtime_newobject
                       (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                         Type);
  local_c8->F = (uintptr)app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar3 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar3->Api).len = sVar11.len;
  (paVar3->Api).str = (char *)local_108;
  (paVar3->Module).len = 7;
  (paVar3->Module).str = "pot_api";
  local_c8->R = paVar3;
  local_100 = local_c8;
  local_148 = (local_118->setting).FilterChains.len;
  newLen = local_148 + 1;
  oldCap = (local_118->setting).FilterChains.cap;
  local_d0 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
             (local_118->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var15 = runtime::runtime_growslice
                       (local_d0,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var15.cap;
    newLen = _Var15.len;
    local_d0 = _Var15.array;
  }
  dstLen = newLen - local_148;
  iVar5 = local_148 - oldCap;
  uVar7 = local_148 << 3;
  local_148 = oldCap;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_d0 + (uVar7 & iVar5 >> 0x3f)),dstLen,&local_100,1);
  (local_118->setting).FilterChains.len = newLen;
  (local_118->setting).FilterChains.cap = local_148;
  (local_118->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_d0;
  mVar17 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_118);
  local_120 = mVar17.~r1.data;
  peVar6 = mVar17.~r1.tab;
  data.cap = mVar17.~r0.cap;
  data.len = mVar17.~r0.len;
  local_140 = mVar17.~r0.array;
  if (peVar6 != (error_itab *)0x0) {
    sVar11 = (*peVar6->Error)(local_120);
    substr.len = 0x10;
    substr.str = "context canceled";
    iVar4 = strings::strings_Index(sVar11,substr);
    if (iVar4 < 0) {
      sVar11 = (*peVar6->Error)(local_120);
      local_148 = sVar11.len;
      local_b8 = sVar11.str;
      local_d8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
      (*local_d8)[0].tab = (interface____itab *)&string___String_type;
      (*local_d8)[0].data = &gostr_pot_api_err;
      val.len = local_148;
      val.str = local_b8;
      pvVar1 = runtime::runtime_convTstring(val);
      (*local_d8)[1].tab = (interface____itab *)&string___String_type;
      (*local_d8)[1].data = pvVar1;
      pvVar1 = runtime::runtime_convTstring(param_3);
      (*local_d8)[2].tab = (interface____itab *)&string___String_type;
      (*local_d8)[2].data = pvVar1;
      args.len = 3;
      args.array = (interface___ *)local_d8;
      args.cap = 3;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    }
    err.data = local_120;
    err.tab = (runtime_itab *)peVar6;
    message.len = 0xb;
    message.str = (uint8 *)"pot api err";
    local_a8 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    local_88 = 0;
    iStack_80 = uVar8;
    local_78 = iVar9;
    (*local_10->F)((context_CancelFunc *)local_a8.tab);
    mVar18.~r0.len = iStack_80;
    mVar18.~r0.array = (uint8 *)local_88;
    mVar18.~r0.cap = local_78;
    mVar18.~r2 = 0x27cb;
    mVar18.~r1.tab = (error_itab *)local_a8.tab;
    mVar18.~r1.data = local_a8.data;
    return mVar18;
  }
  local_b0 = runtime::runtime_newobject(&map_string_string___Map_type.Type);
  data.array = local_140;
  v_00.data = local_b0;
  v_00.tab = (interface____itab *)&_map_string_string___Pointer_type;
  eVar13 = encoding/json::encoding_json_Unmarshal(data,v_00);
  if (eVar13.tab != (error_itab *)0x0) {
    local_f0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_f0)[0].tab = (interface____itab *)&string___String_type;
    (*local_f0)[0].data = &gostr_unmarshal_pot_response_err_res_;
    sVar11 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_140,data.len);
    pvVar1 = runtime::runtime_convTstring(sVar11);
    (*local_f0)[1].tab = (interface____itab *)&string___String_type;
    (*local_f0)[1].data = pvVar1;
    args_01.len = 2;
    args_01.array = (interface___ *)local_f0;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_e8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_a8.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_a8.data)->msg).len = 0x1a;
    (((github_com_pkg_errors_fundamental *)local_a8.data)->msg).str = &DAT_0110bf4b;
    ((github_com_pkg_errors_fundamental *)local_a8.data)->stack =
         (github_com_pkg_errors_stack *)local_e8;
    local_78 = 0;
    local_a8.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    local_88 = uVar8;
    iStack_80 = iVar9;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar20.~r0.len = iStack_80;
    mVar20.~r0.array = (uint8 *)local_88;
    mVar20.~r0.cap = local_78;
    mVar20.~r2 = 0x27cc;
    mVar20.~r1.tab = (error_itab *)local_a8.tab;
    mVar20.~r1.data = local_a8.data;
    return mVar20;
  }
  h = *local_b0;
  if (h == (runtime_hmap *)0x0) {
    iVar4 = 0;
  }
  else {
    iVar4 = h->count;
  }
  if (iVar4 == 0) {
    local_e0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_e0)[0].tab = (interface____itab *)&string___String_type;
    (*local_e0)[0].data = &gostr_pot_response_empty_res_;
    sVar11 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_138,val_00.len);
    pvVar1 = runtime::runtime_convTstring(sVar11);
    (*local_e0)[1].tab = (interface____itab *)&string___String_type;
    (*local_e0)[1].data = pvVar1;
    args_00.len = 2;
    args_00.array = (interface___ *)local_e0;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    local_e8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_a8.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_a8.data)->msg).len = 0x16;
    (((github_com_pkg_errors_fundamental *)local_a8.data)->msg).str = &DAT_01106a6c;
    ((github_com_pkg_errors_fundamental *)local_a8.data)->stack =
         (github_com_pkg_errors_stack *)local_e8;
    local_78 = 0;
    local_a8.tab = (runtime_itab *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
    local_88 = uVar8;
    iStack_80 = iVar9;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar19.~r0.len = iStack_80;
    mVar19.~r0.array = (uint8 *)local_88;
    mVar19.~r0.cap = local_78;
    mVar19.~r2 = 0x27cc;
    mVar19.~r1.tab = (error_itab *)local_a8.tab;
    mVar19.~r1.data = local_a8.data;
    return mVar19;
  }
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string val@[???] */
  runtime::runtime_duffzero_0047438b(&local_90);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,h,&local_70);
  while (local_70.key != (undefined8 *)0x0) {
    local_130 = *(char **)local_70.key;
    iVar5 = *(int *)((int)local_70.key + 8);
    local_f8 = runtime::runtime_convTstring(*(string *)local_70.elem);
    a1.len = iVar5;
    a1.str = local_130;
    a0.len = 4;
    a0.str = "pot_";
    runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
    (*(param_2.tab)->Set)(param_2.data,in_stack_fffffffffffffe38,in_stack_fffffffffffffe48);
    runtime::runtime_mapiternext(&local_70);
  }
  local_88 = 0;
  local_a8.data = (void *)iVar9;
  local_a8.tab = (runtime_itab *)uVar8;
  iStack_80 = uVar8;
  local_78 = iVar9;
  (*local_10->F)((context_CancelFunc *)local_10->F);
  mVar21.~r0.len = iStack_80;
  mVar21.~r0.array = (uint8 *)local_88;
  mVar21.~r0.cap = local_78;
  mVar21.~r1.tab = (error_itab *)local_a8.tab;
  mVar21.~r1.data = local_a8.data;
  mVar21.~r2 = 0;
  return mVar21;
}

