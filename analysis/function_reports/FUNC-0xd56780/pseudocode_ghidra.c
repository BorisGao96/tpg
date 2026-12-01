// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/vector_model_repo::app/internal/web/repository/api_repo/vector_model_repo.(*repo).GetResult  (FUNC-0xd56780, entry 0xd56780)


/* WARNING: Removing unreachable block (ram,0x00d573d0) */
/* WARNING: Removing unreachable block (ram,0x00d57640) */
/* WARNING: Removing unreachable block (ram,0x00d57582) */
/* WARNING: Removing unreachable block (ram,0x00d57240) */
/* WARNING: Removing unreachable block (ram,0x00d57191) */
/* WARNING: Removing unreachable block (ram,0x00d56eee) */
/* WARNING: Removing unreachable block (ram,0x00d56e28) */
/* WARNING: Removing unreachable block (ram,0x00d5697c) */
/* WARNING: Removing unreachable block (ram,0x00d568eb) */
/* WARNING: Removing unreachable block (ram,0x00d568a5) */
/* WARNING: Removing unreachable block (ram,0x00d56936) */
/* WARNING: Removing unreachable block (ram,0x00d56de2) */
/* WARNING: Removing unreachable block (ram,0x00d56e6e) */
/* WARNING: Removing unreachable block (ram,0x00d570d5) */
/* WARNING: Removing unreachable block (ram,0x00d57202) */
/* WARNING: Removing unreachable block (ram,0x00d57326) */
/* WARNING: Removing unreachable block (ram,0x00d575c7) */
/* WARNING: Removing unreachable block (ram,0x00d57415) */
/* WARNING: Removing unreachable block (ram,0x00d56c77) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/vector_model_repo.(*repo).GetResult(app/internal/web/repository/api_repo/vector_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string vectorId, string input,
   app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity.VectorModelResponse
   ~r0, 
   app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity.VectorModelResponse
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021cac98 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/vector_model_repo/repo_result.go:58
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/vector_model_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string, string)
   (vector_model_entity.VectorModelResponse, error, int)
   Golang method in type {@address 00fae520 *vector_model_repo.repo} */

multireturn_app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResponse_error_int_
 app/internal/web/repository/api_repo/vector_model_repo::
 app_internal_web_repository_api_repo_vector_model_repo___repo__GetResult
           (app_internal_web_repository_api_repo_vector_model_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,string param_4
           )

{
  int iVar1;
  bool bVar2;
  uint32 uVar3;
  undefined8 *puVar4;
  unsafe_Pointer pvVar5;
  unsafe_Pointer pvVar6;
  time_Duration timeout;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar7;
  uint oldCap;
  uint newLen;
  error_itab *peVar8;
  int iVar9;
  runtime_mapextra *prVar10;
  string sVar11;
  any v;
  string sVar12;
  string val;
  error eVar13;
  error err;
  context_Context parent;
  string s;
  string s_00;
  string val_00;
  error eVar14;
  multireturn_context_Context_context_CancelFunc___ mVar15;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var16;
  multireturn___byte_error_ mVar17;
  multireturn___uint8_error_ mVar18;
  multireturn_app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResponse_error_int_
  mVar19;
  multireturn_app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResponse_error_int_
  mVar20;
  multireturn_app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResponse_error_int_
  mVar21;
  multireturn_app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResponse_error_int_
  mVar22;
  string a1;
  string a1_00;
  any v_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  string message;
  string s_08;
  string s_09;
  string s_10;
  string s_11;
  string rawurl;
  string s_12;
  string s_13;
  string message_00;
  multireturn_unsafe_Pointer_bool_ mVar23;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  app_internal_web_repository_api_repo_vector_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string param_4_spill;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_4b8;
  uint8 *local_4b0;
  uint8 *local_4a8;
  net_http_Header local_4a0;
  net_http_Header local_498;
  void *local_490;
  uint8 *local_488;
  uint8 *local_480;
  github_com_pkg_errors_stack *local_478;
  interface___ (*local_470) [3];
  interface___ (*local_468) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_460;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_458;
  string (*local_450) [1];
  string (*local_448) [1];
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_440;
  interface___ (*local_438) [2];
  uint8 *local_430;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_428;
  __app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResult
  *local_420;
  error local_418;
  app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResult
  *local_408;
  runtime_mapextra *prStack_400;
  int local_3f8;
  undefined1 local_3f0 [12];
  uint32 uStack_3e4;
  undefined1 *local_3e0;
  runtime_mapextra *prStack_3d8;
  unsafe_Pointer local_3d0;
  runtime_mapextra *prStack_3c8;
  undefined1 local_3c0 [12];
  uint32 uStack_3b4;
  undefined1 *local_3b0;
  runtime_mapextra *prStack_3a8;
  unsafe_Pointer local_3a0;
  runtime_mapextra *prStack_398;
  undefined1 local_390 [12];
  uint32 uStack_384;
  undefined1 *local_380;
  runtime_mapextra *prStack_378;
  unsafe_Pointer local_370;
  runtime_mapextra *prStack_368;
  undefined1 local_360 [16];
  char *local_350;
  int local_348;
  undefined8 local_338;
  undefined8 local_330;
  undefined8 local_328;
  undefined *local_320;
  undefined8 local_318;
  uint8 *local_310;
  int local_308;
  undefined1 local_300 [160];
  undefined1 local_260 [48];
  undefined1 local_230 [224];
  undefined1 local_150 [48];
  undefined1 local_120 [272];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity.VectorModelResponse
                       * &response@[???]
                       Unresolved local var: map[string]string modelMap@[???]
                       Unresolved local var: map[string]float64 topScore@[???]
                       Unresolved local var: map[string]string apiMap@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string apiKeyPart@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: string domain@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity.VectorModelParam
                       param@[???] */
  pvVar6 = (unsafe_Pointer)0x0;
  prVar10 = (runtime_mapextra *)0x0;
  while (&local_4b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_3f8 = 0;
  local_418.data = prVar10;
  local_418.tab = pvVar6;
  local_408 = pvVar6;
  prStack_400 = prVar10;
  local_10 = pvVar6;
  local_420 = &runtime::runtime_newobject
                         (&app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity
                           ::
                           app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResponse___Struct_type
                           .Type)->Result;
  local_420->array =
       (app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResult
        *)0x0;
  local_390._0_8_ = pvVar6;
  unique0x10001508 = prVar10;
  local_380 = pvVar6;
  prStack_378 = prVar10;
  local_370 = pvVar6;
  prStack_368 = prVar10;
  runtime::runtime_duffzero_0047434b(local_260);
  local_380 = local_230;
  uVar3 = runtime::runtime_fastrand();
  uStack_384 = uVar3;
  sVar12.len = 0xe;
  sVar12.str = "360GPT_S2_V9.5";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_390,sVar12);
  puVar4[1] = 0x16;
  *puVar4 = &DAT_01106a82;
  s_01.len = 0xe;
  s_01.str = "360GPT_S2_V9.6";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_390,s_01);
  puVar4[1] = 0x15;
  *puVar4 = &DAT_0110552a;
  s_02.len = 0xe;
  s_02.str = "360GPT_S2_V9.8";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_390,s_02);
  puVar4[1] = 0x11;
  *puVar4 = &DAT_011001e2;
  s_03.len = 0xc;
  s_03.str = "360GPT_S2_V9";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_390,s_03);
  puVar4[1] = 0x11;
  *puVar4 = &DAT_011001e2;
  local_3c0._0_8_ = pvVar6;
  unique0x100014d8 = prVar10;
  local_3b0 = pvVar6;
  prStack_3a8 = prVar10;
  local_3a0 = pvVar6;
  prStack_398 = prVar10;
  runtime::runtime_duffzero_00474362(&local_330);
  local_3b0 = local_300;
  uVar3 = runtime::runtime_fastrand();
  uStack_3b4 = uVar3;
  s_04.len = 0xe;
  s_04.str = "360GPT_S2_V9.5";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_float64___Map_type,(runtime_hmap *)local_3c0,s_04);
  *puVar4 = 0x3feccccccccccccd;
  s_05.len = 0xe;
  s_05.str = "360GPT_S2_V9.6";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_float64___Map_type,(runtime_hmap *)local_3c0,s_05);
  *puVar4 = 0x3feccccccccccccd;
  s_06.len = 0xe;
  s_06.str = "360GPT_S2_V9.8";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_float64___Map_type,(runtime_hmap *)local_3c0,s_06);
  *puVar4 = 0x3fee666666666666;
  s_07.len = 0xc;
  s_07.str = "360GPT_S2_V9";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_float64___Map_type,(runtime_hmap *)local_3c0,s_07);
  *puVar4 = 0x3fee666666666666;
  sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_308 = sVar11.len;
  local_488 = sVar11.str;
  if (5 < local_308) {
    local_308 = 6;
  }
  runtime::runtime_duffcopy_004746ec(local_360,&gostr_zhinao);
  local_350 = param_4.str;
  local_348 = param_4.len;
  puVar4 = runtime::runtime_mapaccess1_faststr
                     (&map_string_float64___Map_type,(runtime_hmap *)local_3c0,param_3);
  local_338 = *puVar4;
  puVar4 = runtime::runtime_mapaccess1_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_390,param_3);
  local_330 = *puVar4;
  local_328 = puVar4[1];
  local_310 = local_488;
  bVar2 = app/internal/pkg/intid::app_internal_pkg_intid_IsSafeBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar2) {
    local_320 = &DAT_011043a8;
    local_318 = 0x14;
  }
  pvVar5 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity::
                       app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelParam___Struct_type
                       .Type,local_360);
  v.data = pvVar5;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity::
           app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelParam___Struct_type
  ;
  mVar17 = encoding/json::encoding_json_Marshal(v);
  local_490 = mVar17.~r1.data;
  peVar8 = mVar17.~r1.tab;
  val_01.cap = mVar17.~r0.cap;
  val_01.len = mVar17.~r0.len;
  local_4a8 = mVar17.~r0.array;
  if (peVar8 != (error_itab *)0x0) {
    sVar12 = (*peVar8->Error)(local_490);
    val.len = sVar12.len;
    local_430 = (uint8 *)sVar12.str;
    local_438 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_438)[0].tab = (interface____itab *)&string___String_type;
    (*local_438)[0].data = &gostr_post_vector_model_marshal_param_e;
    val.str = (char *)local_430;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_438)[1].tab = (interface____itab *)&string___String_type;
    (*local_438)[1].data = pvVar6;
    args.len = 2;
    args.array = (interface___ *)local_438;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    err.data = local_490;
    err.tab = (runtime_itab *)peVar8;
    message.len = 0x23;
    message.str = (uint8 *)"post vector model marshal param err";
    eVar13 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    mVar19.~r2 = 0x27dc;
    mVar19.~r1.tab = (error_itab *)eVar13.tab;
    mVar19.~r1.data = eVar13.data;
    mVar19.~r0.Result = *local_420;
    return mVar19;
  }
  local_3f0._0_8_ = pvVar6;
  unique0x100014a8 = prVar10;
  local_3e0 = pvVar6;
  prStack_3d8 = prVar10;
  local_3d0 = pvVar6;
  prStack_3c8 = prVar10;
  runtime::runtime_duffzero_0047434b(local_150);
  local_3e0 = local_120;
  uVar3 = runtime::runtime_fastrand();
  uStack_3e4 = uVar3;
  s_08.len = 0xe;
  s_08.str = "360GPT_S2_V9.5";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_3f0,s_08);
  puVar4[1] = 0x50;
  *puVar4 = &DAT_0113713d;
  s_09.len = 0xe;
  s_09.str = "360GPT_S2_V9.6";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_3f0,s_09);
  puVar4[1] = 0x68;
  *puVar4 = &DAT_0113901f;
  s_10.len = 0xe;
  s_10.str = "360GPT_S2_V9.8";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_3f0,s_10);
  puVar4[1] = 0x32;
  *puVar4 = &DAT_0112a153;
  sVar11 = app_internal_web_repository_api_repo_vector_model_repo_getDomain();
  a1.len = 0x19;
  a1.str = "/v1/intervene/moderations";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar11,a1);
  local_430 = (uint8 *)sVar12.str;
  s_11.len = 0xc;
  s_11.str = "360GPT_S2_V9";
  puVar4 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_3f0,s_11);
  puVar4[1] = sVar12.len;
  *puVar4 = local_430;
  sVar11 = app_internal_web_repository_api_repo_vector_model_repo_getDomain();
  a1_00.len = 0x19;
  a1_00.str = "/v1/intervene/moderations";
  sVar12 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar11,a1_00);
  local_480 = (uint8 *)sVar12.str;
  mVar23 = runtime::runtime_mapaccess2_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_3f0,param_3);
  local_430 = *(uint8 **)mVar23.~r0;
  iVar1 = *(int *)((int)mVar23.~r0 + 8);
  sVar11.len = 0xc;
  sVar11.str = (uint8 *)"vector_model";
  timeout = app_internal_web_repository_api_repo_vector_model_repo_getTimeout(sVar11);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar15 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar15.~r1;
  iVar9 = sVar12.len;
  if (mVar23.~r1 != false) {
    iVar9 = iVar1;
    local_480 = local_430;
  }
  rawurl.len = iVar9;
  rawurl.str = local_480;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_440 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar15.~r0,rawurl,method);
  val_01.array = local_4a8;
  runtime::runtime_convTslice(val_01);
  local_4b8 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_440);
  (local_4b8->setting).Retries = 1;
  local_498 = local_4b8->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_430 = (uint8 *)sVar12.str;
  local_448 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_448)[0].len = 0x10;
  (*local_448)[0].str = "application/json";
  s_12.len = sVar12.len;
  s_12.str = (char *)local_430;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_498,
                      s_12);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_448;
  local_4a0 = local_4b8->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar12 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_430 = (uint8 *)sVar12.str;
  local_450 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_450)[0].len = 0x1d6;
  (*local_450)[0].str = &DAT_0113f51f;
  s_13.len = sVar12.len;
  s_13.str = (char *)local_430;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_4a0,
                      s_13);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_450;
  local_428 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_458 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_458->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar7 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar7->Api).len = iVar9;
  (paVar7->Api).str = (char *)local_480;
  (paVar7->Module).len = 0xc;
  (paVar7->Module).str = "vector_model";
  local_458->R = paVar7;
  local_428 = local_458;
  iVar1 = (local_4b8->setting).FilterChains.len;
  newLen = iVar1 + 1;
  oldCap = (local_4b8->setting).FilterChains.cap;
  local_460 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_4b8->setting).FilterChains.array;
  if (oldCap < newLen) {
    _Var16 = runtime::runtime_growslice
                       (local_460,newLen,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var16.cap;
    newLen = _Var16.len;
    local_460 = _Var16.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_460 + (iVar1 << 3 & (int)(iVar1 - oldCap) >> 0x3f)),
             newLen - iVar1,&local_428,1);
  (local_4b8->setting).FilterChains.len = newLen;
  (local_4b8->setting).FilterChains.cap = oldCap;
  (local_4b8->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_460;
  mVar18 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_4b8);
  local_490 = mVar18.~r1.data;
  peVar8 = mVar18.~r1.tab;
  local_4b0 = mVar18.~r0.array;
  if (peVar8 != (error_itab *)0x0) {
    sVar12 = (*peVar8->Error)(local_490);
    val_00.len = sVar12.len;
    local_430 = (uint8 *)sVar12.str;
    local_468 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_468)[0].tab = (interface____itab *)&string___String_type;
    (*local_468)[0].data = &gostr_vector_model_api_err;
    val_00.str = (char *)local_430;
    pvVar6 = runtime::runtime_convTstring(val_00);
    (*local_468)[1].tab = (interface____itab *)&string___String_type;
    (*local_468)[1].data = pvVar6;
    pvVar6 = runtime::runtime_convTstring(param_4);
    (*local_468)[2].tab = (interface____itab *)&string___String_type;
    (*local_468)[2].data = pvVar6;
    args_00.len = 3;
    args_00.array = (interface___ *)local_468;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    eVar13.data = local_490;
    eVar13.tab = (runtime_itab *)peVar8;
    message_00.len = 0x14;
    message_00.str = (uint8 *)"vector model api err";
    local_418 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar13,message_00);
    local_408 = local_420->array;
    prStack_400 = (runtime_mapextra *)local_420->len;
    local_3f8 = local_420->cap;
    (*local_10->F)((context_CancelFunc *)local_418.tab);
    mVar20.~r0.Result.len = (int)prStack_400;
    mVar20.~r0.Result.array = local_408;
    mVar20.~r0.Result.cap = local_3f8;
    mVar20.~r2 = 0x27dd;
    mVar20.~r1.tab = (error_itab *)local_418.tab;
    mVar20.~r1.data = local_418.data;
    return mVar20;
  }
  v_00.data = local_420;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/vector_model_repo/vector_model_entity::
              _app_internal_web_repository_api_repo_vector_model_repo_vector_model_entity_VectorModelResponse___Pointer_type
  ;
  eVar14 = encoding/json::encoding_json_Unmarshal((__byte)mVar18.~r0,v_00);
  if (eVar14.tab == (error_itab *)0x0) {
    local_408 = local_420->array;
    prStack_400 = (runtime_mapextra *)local_420->len;
    local_3f8 = local_420->cap;
    local_418.data = prVar10;
    local_418.tab = pvVar6;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar22.~r0.Result.len = (int)prStack_400;
    mVar22.~r0.Result.array = local_408;
    mVar22.~r0.Result.cap = local_3f8;
    mVar22.~r1.tab = (error_itab *)local_418.tab;
    mVar22.~r1.data = local_418.data;
    mVar22.~r2 = 0;
    return mVar22;
  }
  local_470 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
  (*local_470)[0].tab = (interface____itab *)&string___String_type;
  (*local_470)[0].data = &gostr_unmarshal_vector_model_response_e;
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_4b0,mVar18.~r0.len);
  pvVar6 = runtime::runtime_convTstring(sVar12);
  (*local_470)[1].tab = (interface____itab *)&string___String_type;
  (*local_470)[1].data = pvVar6;
  pvVar6 = runtime::runtime_convTstring(param_4);
  (*local_470)[2].tab = (interface____itab *)&string___String_type;
  (*local_470)[2].data = pvVar6;
  args_01.len = 3;
  args_01.array = (interface___ *)local_470;
  args_01.cap = 3;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
  local_478 = github.com/pkg/errors::github_com_pkg_errors_callers();
  local_418.data =
       runtime::runtime_newobject
                 (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
  (((github_com_pkg_errors_fundamental *)local_418.data)->msg).len = 0x23;
  (((github_com_pkg_errors_fundamental *)local_418.data)->msg).str = &DAT_01118f8c;
  ((github_com_pkg_errors_fundamental *)local_418.data)->stack =
       (github_com_pkg_errors_stack *)local_478;
  local_408 = local_420->array;
  prStack_400 = (runtime_mapextra *)local_420->len;
  local_3f8 = local_420->cap;
  local_418.tab =
       (runtime_itab *)
       &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
  (*local_10->F)((context_CancelFunc *)local_10->F);
  mVar21.~r0.Result.len = (int)prStack_400;
  mVar21.~r0.Result.array = local_408;
  mVar21.~r0.Result.cap = local_3f8;
  mVar21.~r2 = 0x27de;
  mVar21.~r1.tab = (error_itab *)local_418.tab;
  mVar21.~r1.data = local_418.data;
  return mVar21;
}

