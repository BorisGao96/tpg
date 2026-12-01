// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetAiCloudImageResult  (FUNC-0xd4dd20, entry 0xd4dd20)


/* WARNING: Removing unreachable block (ram,0x00d4e3a3) */
/* WARNING: Removing unreachable block (ram,0x00d4e779) */
/* WARNING: Removing unreachable block (ram,0x00d4e66b) */
/* WARNING: Removing unreachable block (ram,0x00d4e0c2) */
/* WARNING: Removing unreachable block (ram,0x00d4dece) */
/* WARNING: Removing unreachable block (ram,0x00d4de02) */
/* WARNING: Removing unreachable block (ram,0x00d4de56) */
/* WARNING: Removing unreachable block (ram,0x00d4dfb5) */
/* WARNING: Removing unreachable block (ram,0x00d4e27a) */
/* WARNING: Removing unreachable block (ram,0x00d4e6b4) */
/* WARNING: Removing unreachable block (ram,0x00d4e7ec) */
/* WARNING: Removing unreachable block (ram,0x00d4e3e8) */
/* WARNING: Removing unreachable block (ram,0x00d4e125) */
/* WARNING: Removing unreachable block (ram,0x00d4e2c0) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetAiCloudImageResult(app/internal/web/repository/api_repo/sensitive_word_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string image, string imageType, bool
   ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021ca328 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:667
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.(*repo).GetAiCloudImageResult(8, struct?
   {8, 8}, struct? {8, 8}, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetAiCloudImageResult(core.Context, string,
   string) (bool, error, int)
   Golang method in type {@address 01058d00 *sensitive_word_repo.repo} */

multireturn_bool_error_int_
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo___repo__GetAiCloudImageResult
          (app_internal_web_repository_api_repo_sensitive_word_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,string param_4)

{
  int iVar1;
  char *pcVar2;
  sdword *psVar3;
  undefined1 auVar4 [25];
  undefined1 auVar5 [25];
  undefined1 auVar6 [16];
  uint32 uVar7;
  undefined8 *puVar8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *pgVar9;
  map_string_string h;
  string *oldPtr;
  unsafe_Pointer pvVar10;
  github_com_pkg_errors_fundamental *pgVar11;
  uint newLen;
  error_itab *peVar12;
  bucket<string,string> *pbVar13;
  bucket<string,string> *pbVar14;
  string sVar15;
  context_Context ctx;
  string val;
  error eVar16;
  error eVar17;
  __string _Var18;
  __byte data;
  multireturn___uint8_error_ mVar19;
  string sk;
  any v;
  string s;
  string s_00;
  string s_01;
  string rawurl;
  string s_02;
  string s_03;
  string message;
  string message_00;
  string ak;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  string method;
  __interface___ _Var20;
  multireturn_bool_error_int_ mVar21;
  multireturn_bool_error_int_ mVar22;
  multireturn_bool_error_int_ mVar23;
  app_internal_web_repository_api_repo_sensitive_word_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string param_4_spill;
  char *local_3e0;
  uint8 *local_3d8;
  net_http_Header local_3d0;
  net_http_Header local_3c8;
  void *local_3c0;
  github_com_pkg_errors_stack *local_3b8;
  interface___ (*local_3b0) [2];
  interface___ (*local_3a8) [3];
  go_uber_org_zap_SugaredLogger *local_3a0;
  interface___ (*local_398) [3];
  undefined8 *local_390;
  string (*local_388) [1];
  string (*local_380) [1];
  char *local_378;
  app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_RespImageFormat
  *local_370;
  undefined1 local_368 [12];
  uint32 uStack_35c;
  bucket<string,string> *local_358;
  bucket<string,string> *pbStack_350;
  bucket<string,string> *local_348;
  bucket<string,string> *pbStack_340;
  undefined1 local_338 [12];
  uint32 uStack_32c;
  bucket<string,string> *local_328;
  bucket<string,string> *pbStack_320;
  bucket<string,string> *local_318;
  bucket<string,string> *pbStack_310;
  internal_abi_Type *local_308;
  string *psStack_300;
  bucket<string,string> *local_2f8;
  bucket<string,string> *pbStack_2f0;
  bucket<string,string> *local_2e8;
  bucket<string,string> *pbStack_2e0;
  bucket<string,string> *local_2d8;
  bucket<string,string> *pbStack_2d0;
  runtime_hiter local_2c8;
  bucket<string,string> local_268;
  undefined1 local_158 [336];
  
                    /* Unresolved local var: map[string]string params@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity.RespImageFormat
                       * &response@[???]
                       Unresolved local var: net/url.Values uVals@[???]
                       Unresolved local var:
                       github.com/beego/beego/v2/client/httplib.BeegoHTTPRequest * req@[???]
                       Unresolved local var: map[string]string headers@[???]
                       Unresolved local var: string sensitiveUrl@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???] */
  pbVar13 = (bucket<string,string> *)0x0;
  pbVar14 = (bucket<string,string> *)0x0;
  while (&local_3e0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_338._0_8_ = pbVar13;
  unique0x10000e8f = pbVar14;
  local_328 = pbVar13;
  pbStack_320 = pbVar14;
  local_318 = pbVar13;
  pbStack_310 = pbVar14;
  runtime::runtime_duffzero_0047434b(&local_2c8.overflow);
  local_328 = &local_268;
  uVar7 = runtime::runtime_fastrand();
  uStack_32c = uVar7;
  s.len = 0xb;
  s.str = "template_id";
  puVar8 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_338,s);
  puVar8[1] = 0x18;
  *puVar8 = &DAT_011095b4;
  s_00.len = 5;
  s_00.str = "image";
  puVar8 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_338,s_00);
  puVar8[1] = param_3.len;
  *puVar8 = param_3.str;
  sVar15 = strings::strings_ToUpper(param_4);
  local_378 = sVar15.str;
  s_01.len = 10;
  s_01.str = "image_type";
  puVar8 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_338,s_01);
  puVar8[1] = sVar15.len;
  *puVar8 = local_378;
  ctx.data = &runtime_zerobase;
  ctx.tab = (runtime_itab *)&context::context_backgroundCtx__implements__context_Context__itab;
  rawurl.len = 0x25;
  rawurl.str = (uint8 *)"http://ai.zyun.360.cn/v1/verify/image";
  method.len = 4;
  method.str = (uint8 *)"POST";
  pgVar9 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx(ctx,rawurl,method);
  local_3c8 = pgVar9->req->Header;
  sVar15.len = 0xc;
  sVar15.str = "Content-Type";
  sVar15 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar15);
  local_378 = sVar15.str;
  local_380 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_380)[0].len = 0x21;
  (*local_380)[0].str = "application/x-www-form-urlencoded";
  s_02.len = sVar15.len;
  s_02.str = local_378;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_3c8,
                      s_02);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_380;
  sk.len = 0x20;
  sk.str = &DAT_01114925;
  ak.len = 0x20;
  ak.str = (uint8 *)"<redacted:32B@0x1114905>";
  h = app_internal_web_repository_api_repo_sensitive_word_repo_getAuthHeader
                ((map_string_string)local_338,ak,sk);
                    /* Unresolved local var: string k@[???]
                       Unresolved local var: string v@[???] */
  runtime::runtime_duffzero_0047438b(&local_2e8);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,(runtime_hmap *)h,&local_2c8);
  while (local_2c8.key != (string *)0x0) {
    iVar1 = *(int *)((int)local_2c8.elem + 8);
    local_3e0 = *(char **)local_2c8.elem;
    local_3d0 = pgVar9->req->Header;
    sVar15 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(*(string *)local_2c8.key);
    local_378 = sVar15.str;
    local_388 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_388)[0].len = iVar1;
    (*local_388)[0].str = local_3e0;
    s_03.len = sVar15.len;
    s_03.str = local_378;
    puVar8 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,
                        (runtime_hmap *)local_3d0,s_03);
    puVar8[1] = 1;
    puVar8[2] = 1;
    *puVar8 = local_388;
    runtime::runtime_mapiternext(&local_2c8);
  }
  local_368._0_8_ = pbVar13;
  unique0x10000e5f = pbVar14;
  local_358 = pbVar13;
  pbStack_350 = pbVar14;
  local_348 = pbVar13;
  pbStack_340 = pbVar14;
  runtime::runtime_duffzero_00474334(&local_268.values[5].len);
  local_358 = (bucket<string,string> *)local_158;
  uVar7 = runtime::runtime_fastrand();
  uStack_35c = uVar7;
                    /* Unresolved local var: string k@[???]
                       Unresolved local var: string v@[???] */
  runtime::runtime_duffzero_0047438b(&local_2e8);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,(runtime_hmap *)local_338,&local_2c8);
  while (local_2c8.key != (string *)0x0) {
    pcVar2 = *(char **)local_2c8.elem;
    iVar1 = *(int *)((int)local_2c8.elem + 8);
    puVar8 = runtime::runtime_mapassign_faststr
                       (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_368,
                        *(string *)local_2c8.key);
    newLen = puVar8[1] + 1;
    oldPtr = (string *)*puVar8;
    if ((uint)puVar8[2] < newLen) {
      local_390 = puVar8;
      _Var18 = runtime::runtime_growslice(oldPtr,newLen,puVar8[2],1,&string___String_type);
      newLen = _Var18.len;
      oldPtr = _Var18.array;
      local_390[2] = _Var18.cap;
      *local_390 = oldPtr;
      puVar8 = local_390;
    }
    puVar8[1] = newLen;
    oldPtr[newLen - 1].len = iVar1;
    oldPtr[newLen - 1].str = pcVar2;
    runtime::runtime_mapiternext(&local_2c8);
  }
  sVar15 = net/url::net_url_Values_Encode((net_url_Values)local_368);
  runtime::runtime_convTstring(sVar15);
  pgVar9 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)pgVar9);
  (pgVar9->setting).ConnectTimeout = 10000000000;
  (pgVar9->setting).ReadWriteTimeout = 10000000000;
  mVar19 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)pgVar9);
  local_3c0 = mVar19.~r1.data;
  peVar12 = mVar19.~r1.tab;
  data.cap = mVar19.~r0.cap;
  data.len = mVar19.~r0.len;
  local_3d8 = mVar19.~r0.array;
  if (peVar12 != (error_itab *)0x0) {
    sVar15 = (*peVar12->Error)(local_3c0);
    val.len = sVar15.len;
    local_378 = sVar15.str;
    local_398 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_398)[0].tab = (interface____itab *)&string___String_type;
    (*local_398)[0].data = &gostr_get_aicloud_image_sensitive_api_e;
    val.str = local_378;
    pvVar10 = runtime::runtime_convTstring(val);
    (*local_398)[1].tab = (interface____itab *)&string___String_type;
    (*local_398)[1].data = pvVar10;
    pvVar10 = runtime::runtime_convTstring(param_3);
    (*local_398)[2].tab = (interface____itab *)&string___String_type;
    (*local_398)[2].data = pvVar10;
    args.len = 3;
    args.array = (interface___ *)local_398;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    eVar16.data = local_3c0;
    eVar16.tab = (runtime_itab *)peVar12;
    message.len = 0x23;
    message.str = (uint8 *)"get aicloud image sensitive api err";
    eVar16 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar16,message);
    auVar4._16_8_ = 0x28d2;
    auVar4._8_8_ = eVar16.data;
    auVar4._0_8_ = eVar16.tab;
    auVar4[0x18] = 0;
    return (multireturn_bool_error_int_)(auVar4 << 8);
  }
  local_370 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity
                          ::
                          app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_RespImageFormat___Struct_type
                          .Type);
  data.array = local_3d8;
  v.data = local_370;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/sensitive_word_repo/sensitive_word_entity::
           _app_internal_web_repository_api_repo_sensitive_word_repo_sensitive_word_entity_RespImageFormat___Pointer_type
  ;
  eVar17 = encoding/json::encoding_json_Unmarshal(data,v);
  local_3c0 = eVar17.data;
  if (eVar17.tab != (error_itab *)0x0) {
    local_3b0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_3b0)[0].tab = (interface____itab *)&string___String_type;
    (*local_3b0)[0].data = &gostr_unmarshal_aicloud_image_sensitiv;
    sVar15 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_3d8,data.len);
    pvVar10 = runtime::runtime_convTstring(sVar15);
    (*local_3b0)[1].tab = (interface____itab *)&string___String_type;
    (*local_3b0)[1].data = pvVar10;
    args_01.len = 2;
    args_01.array = (interface___ *)local_3b0;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_3b8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar11 = runtime::runtime_newobject
                        (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                          Type);
    (pgVar11->msg).len = 0x2e;
    (pgVar11->msg).str = &DAT_01126d24;
    pgVar11->stack = (github_com_pkg_errors_stack *)local_3b8;
    mVar23.~r2 = 0x28d3;
    mVar23.~r1.data = pgVar11;
    mVar23.~r0 = (bool)(char)((unkuint9)0x1af6520 << 8);
    mVar23.~r1.tab = (error_itab *)(int)(((unkuint9)0x1af6520 << 8) >> 8);
    return mVar23;
  }
  if (local_370->Errcode != 0) {
    local_3a8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_3a8)[0].tab = (interface____itab *)&string___String_type;
    (*local_3a8)[0].data = &gostr_get_aicloud_image_sensitive_api_c;
    pvVar10 = runtime::runtime_convTstring(param_3);
    (*local_3a8)[1].tab = (interface____itab *)&string___String_type;
    (*local_3a8)[1].data = pvVar10;
    sVar15 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_3d8,data.len);
    pvVar10 = runtime::runtime_convTstring(sVar15);
    (*local_3a8)[2].tab = (interface____itab *)&string___String_type;
    (*local_3a8)[2].data = pvVar10;
    args_00.len = 3;
    args_00.array = (interface___ *)local_3a8;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    auVar6._8_8_ = 0;
    auVar6._0_8_ = local_3c0;
    message_00.len = 0x2e;
    message_00.str = (uint8 *)"get aicloud image sensitive api code not zero ";
    eVar16 = github.com/pkg/errors::github_com_pkg_errors_Wrap((error)(auVar6 << 0x40),message_00);
    auVar5._16_8_ = 0x28d2;
    auVar5._8_8_ = eVar16.data;
    auVar5._0_8_ = eVar16.tab;
    auVar5[0x18] = 0;
    return (multireturn_bool_error_int_)(auVar5 << 8);
  }
  iVar1 = (local_370->Data).Body.SuggestSummary.len;
  psVar3 = (sdword *)(local_370->Data).Body.SuggestSummary.str;
  if (((iVar1 == 4) && (*psVar3 == 0x53534150)) ||
     ((iVar1 == 6 && ((*psVar3 == 0x49564552 && ((short)psVar3[1] == 0x5745)))))) {
    mVar21.~r1.data = (unsafe_Pointer)0x0;
    mVar21.~r2 = 0;
    mVar21.~r0 = false;
    mVar21.~r1.tab = (error_itab *)0x0;
    return mVar21;
  }
  local_3a0 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_308 = &string___String_type;
  psStack_300 = &gostr_aicloud_image_hit_sensitive_imag;
  local_2f8 = pbVar13;
  pbStack_2f0 = pbVar14;
  local_2e8 = pbVar13;
  pbStack_2e0 = pbVar14;
  local_2d8 = pbVar13;
  pbStack_2d0 = pbVar14;
  pbStack_2f0 = runtime::runtime_convTstring((local_370->Data).Body.Image);
  local_2f8 = (bucket<string,string> *)&string___String_type;
  local_2e8 = (bucket<string,string> *)&string___String_type;
  pbStack_2e0 = (bucket<string,string> *)&gostr_SuggestSuggestModelDesc_;
  pbStack_2d0 = runtime::runtime_convTstring((local_370->Data).Body.SuggestSuggestModelDesc);
  local_2d8 = (bucket<string,string> *)&string___String_type;
  _Var20.len = 4;
  _Var20.array = (interface___ *)&local_308;
  _Var20.cap = 4;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_3a0,_Var20);
  mVar22.~r1.data = (unsafe_Pointer)0x0;
  mVar22.~r2 = 0;
  mVar22.~r0 = true;
  mVar22.~r1.tab = (error_itab *)0x0;
  return mVar22;
}

