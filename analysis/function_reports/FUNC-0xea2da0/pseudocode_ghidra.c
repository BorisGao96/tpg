// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/crontab_service::app/internal/web/service/crontab_service.(*service).checkLicense  (FUNC-0xea2da0, entry 0xea2da0)


/* WARNING: Removing unreachable block (ram,0x00ea33a0) */
/* WARNING: Removing unreachable block (ram,0x00ea3320) */
/* WARNING: Removing unreachable block (ram,0x00ea3222) */
/* WARNING: Removing unreachable block (ram,0x00ea3124) */
/* WARNING: Removing unreachable block (ram,0x00ea3064) */
/* WARNING: Removing unreachable block (ram,0x00ea2f43) */
/* WARNING: Removing unreachable block (ram,0x00ea30d7) */
/* WARNING: Removing unreachable block (ram,0x00ea3188) */
/* WARNING: Removing unreachable block (ram,0x00ea3290) */
/* WARNING: Removing unreachable block (ram,0x00ea336d) */
/* WARNING: Removing unreachable block (ram,0x00ea33e0) */
/* DWARF original prototype: void
   app/internal/web/service/crontab_service.(*service).checkLicense(app/internal/web/service/crontab_service.service
   * s, bool ~r0, bool ~r0)
   Golang function info: {@address 021f6a80 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/service/crontab_service/service_sync_redis_freqlimit_info.go:69
   Golang stacktrace signature: func
   app/internal/web/service/crontab_service.(*service).checkLicense(8) ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*service)
   checkLicense(???) ???
   Golang method in type *service */

bool app/internal/web/service/crontab_service::
     app_internal_web_service_crontab_service___service__checkLicense(void *self)

{
  char cVar1;
  int extraout_RAX;
  undefined8 *puVar2;
  string *oldPtr;
  crypto_tls_Config *pcVar3;
  uint oldCap;
  int iVar4;
  uint newLen;
  undefined8 uVar5;
  undefined8 uVar6;
  string sVar7;
  context_Context parent;
  error eVar8;
  string val;
  time_Time tVar9;
  multireturn_context_Context_context_CancelFunc___ mVar10;
  __string _Var11;
  __byte data;
  multireturn___byte_error_ mVar12;
  multireturn___uint8_error_ mVar13;
  any v;
  string rawurl;
  string ky;
  string s;
  string s_00;
  string ky_00;
  string s_01;
  string s_02;
  multireturn_unsafe_Pointer_bool_ mVar14;
  string method;
  __uint8 _Var15;
  __interface___ _Var16;
  __interface___ _Var17;
  __interface___ _Var18;
  void *self_spill;
  undefined1 auStack_758 [128];
  undefined1 local_6d8 [390];
  undefined1 local_552;
  undefined1 local_551;
  int local_550;
  int local_548;
  int local_540;
  int local_538;
  int local_530;
  error_itab *local_528;
  int local_520;
  uint local_518;
  uint local_510;
  uint8 *local_508;
  go_uber_org_zap_SugaredLogger *local_500;
  go_uber_org_zap_SugaredLogger *local_4f8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_4f0;
  crypto_x509_CertPool *local_4e8;
  go_uber_org_zap_SugaredLogger *local_4e0;
  char *local_4d8;
  uint8 *local_4d0;
  void *local_4c8;
  uint8 *local_4c0;
  char *local_4b8;
  net_http_Transport *local_4b0;
  string (*local_4a8) [1];
  string (*local_4a0) [1];
  string *local_498;
  runtime_hmap *local_490;
  runtime_hmap *local_488;
  struct___Code_int__json___code_____Timestamp_string__json___timestamp_____Msg_string__json___msg_____
  *local_480;
  uint local_478;
  int local_470;
  time_Location *local_468;
  internal_abi_Type *local_460;
  string *psStack_458;
  internal_abi_Type *local_450;
  unsafe_Pointer pvStack_448;
  internal_abi_Type *local_440;
  string *psStack_438;
  internal_abi_Type *local_430;
  unsafe_Pointer pvStack_428;
  internal_abi_Type *local_420;
  unsafe_Pointer pvStack_418;
  undefined1 local_410 [472];
  uint8 *local_238;
  int local_230;
  undefined1 local_210 [512];
  context_CancelFunc *local_10;
  
  uVar5 = 0;
  uVar6 = 0;
                    /* Unresolved local var: crypto/x509.CertPool * caCertPool@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       struct_{_Code_int_"json:\"code\"";_Timestamp_string_"json:\"timestamp\"";_Msg_string_"json:\"msg\""_}
                       * &response@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: []uint8 caCert@[???]
                       Unresolved local var: string timestamp@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.cap@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_6d8 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack_noctxt(self);
  }
  local_551 = 0;
  local_552 = 0;
  local_10 = (context_CancelFunc *)uVar5;
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStack_758);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX != 0) {
    local_230 = 0;
    local_238 = (uint8 *)0x0;
  }
  sVar7.len = 0x14;
  sVar7.str = "/go/src/certs/ca.crt";
  local_520 = local_230;
  local_4c0 = local_238;
  mVar12 = os::os_ReadFile(sVar7);
  local_4c8 = mVar12.~r1.data;
  local_528 = mVar12.~r1.tab;
  local_548 = mVar12.~r0.cap;
  local_550 = mVar12.~r0.len;
  local_508 = mVar12.~r0.array;
  if (local_528 != (error_itab *)0x0) {
    local_4e0 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    sVar7 = (*local_528->Error)(local_4c8);
    local_460 = &string___String_type;
    psStack_458 = &gostr_check_license_read_crt_file_fail;
    local_450 = (internal_abi_Type *)uVar5;
    pvStack_448 = (unsafe_Pointer)uVar6;
    pvStack_448 = runtime::runtime_convTstring(sVar7);
    local_450 = &string___String_type;
    _Var18.len = 2;
    _Var18.array = (interface___ *)&local_460;
    _Var18.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(local_4e0,_Var18);
    return false;
  }
  tVar9 = time::time_Now();
  local_468 = tVar9.loc;
  local_470 = tVar9.ext;
  local_478 = tVar9.wall;
  iVar4 = local_470;
  if ((int)local_478 < 0) {
    iVar4 = ((local_478 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  sVar7 = strconv::strconv_FormatInt(iVar4 + -0xe7791f700,10);
  local_540 = sVar7.len;
  local_4d8 = sVar7.str;
                    /* Unresolved local var: []string param@[???]
                       Unresolved local var: bool ok@[???] */
  local_488 = runtime::runtime_makemap_small();
  local_490 = runtime::runtime_makemap_small();
  local_4e8 = runtime::runtime_newobject(&crypto/x509::crypto_x509_CertPool___Struct_type.Type);
  local_4e8->byName = (map_string___int)local_488;
  local_4e8->haveSum = (map_x509_sum224_bool)local_490;
  _Var15.len = local_550;
  _Var15.array = local_508;
  _Var15.cap = local_548;
  crypto/x509::crypto_x509___CertPool__AppendCertsFromPEM(local_4e8,_Var15);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar10 = context::context_WithTimeout(parent,1000000000);
  local_10 = mVar10.~r1;
  local_551 = 1;
  rawurl.len = local_520;
  rawurl.str = local_4c0;
  method.len = 3;
  method.str = (uint8 *)"GET";
  local_4f0 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar10.~r0,rawurl,method);
  ky.len = 9;
  ky.str = "timestamp";
  mVar14 = runtime::runtime_mapaccess2_faststr
                     (&map_string___string___Map_type,(runtime_hmap *)local_4f0->params,ky);
  puVar2 = mVar14.~r0;
  if (mVar14.~r1 == false) {
    local_4a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_4a0)[0].len = local_540;
    (*local_4a0)[0].str = local_4d8;
    s_00.len = 9;
    s_00.str = "timestamp";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string___string___Map_type,(runtime_hmap *)local_4f0->params,s_00);
    puVar2[1] = 1;
    puVar2[2] = 1;
    *puVar2 = local_4a0;
  }
  else {
    local_518 = puVar2[2];
    local_510 = puVar2[1] + 1;
    local_498 = (string *)*puVar2;
    if (local_518 < local_510) {
      _Var11 = runtime::runtime_growslice(local_498,local_510,local_518,1,&string___String_type);
      local_518 = _Var11.cap;
      local_510 = _Var11.len;
      local_498 = _Var11.array;
    }
    local_498[local_510 - 1].len = local_540;
    local_498[local_510 - 1].str = local_4d8;
    s.len = 9;
    s.str = "timestamp";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string___string___Map_type,(runtime_hmap *)local_4f0->params,s);
    puVar2[1] = local_510;
    puVar2[2] = local_518;
    *puVar2 = local_498;
  }
                    /* Unresolved local var: []string param@[???]
                       Unresolved local var: bool ok@[???] */
  ky_00.len = 0xb;
  ky_00.str = "server_name";
  mVar14 = runtime::runtime_mapaccess2_faststr
                     (&map_string___string___Map_type,(runtime_hmap *)local_4f0->params,ky_00);
  puVar2 = mVar14.~r0;
  if (mVar14.~r1 == false) {
    local_4a8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_4a8)[0].len = 7;
    (*local_4a8)[0].str = &DAT_010f3cf1;
    s_02.len = 0xb;
    s_02.str = "server_name";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string___string___Map_type,(runtime_hmap *)local_4f0->params,s_02);
    puVar2[1] = 1;
    puVar2[2] = 1;
    *puVar2 = local_4a8;
  }
  else {
    oldCap = puVar2[2];
    newLen = puVar2[1] + 1;
    oldPtr = (string *)*puVar2;
    if (oldCap < newLen) {
      _Var11 = runtime::runtime_growslice(oldPtr,newLen,oldCap,1,&string___String_type);
      oldCap = _Var11.cap;
      newLen = _Var11.len;
      oldPtr = _Var11.array;
    }
    oldPtr[newLen - 1].len = 7;
    oldPtr[newLen - 1].str = &DAT_010f3cf1;
    s_01.len = 0xb;
    s_01.str = "server_name";
    local_518 = oldCap;
    local_510 = newLen;
    local_498 = oldPtr;
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string___string___Map_type,(runtime_hmap *)local_4f0->params,s_01);
    puVar2[1] = local_510;
    puVar2[2] = local_518;
    *puVar2 = local_498;
  }
  local_4b0 = runtime::runtime_newobject(&net/http::net_http_Transport___Struct_type.Type);
  pcVar3 = runtime::runtime_newobject(&crypto/tls::crypto_tls_Config___Struct_type.Type);
  pcVar3->RootCAs = local_4e8;
  pcVar3->InsecureSkipVerify = true;
  local_4b0->TLSClientConfig = pcVar3;
  (local_4f0->setting).Transport.tab =
       (runtime_itab *)&net/http::_net_http_Transport__implements__http_RoundTripper__itab;
  (local_4f0->setting).Transport.data = local_4b0;
  mVar13 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_4f0);
  local_4c8 = mVar13.~r1.data;
  local_528 = mVar13.~r1.tab;
  local_530 = mVar13.~r0.cap;
  local_538 = mVar13.~r0.len;
  local_4d0 = mVar13.~r0.array;
  if (local_528 != (error_itab *)0x0) {
    local_4f8 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    sVar7 = (*local_528->Error)(local_4c8);
    local_460 = &string___String_type;
    psStack_458 = &gostr_request_license_check_fail;
    local_450 = (internal_abi_Type *)uVar5;
    pvStack_448 = (unsafe_Pointer)uVar6;
    pvStack_448 = runtime::runtime_convTstring(sVar7);
    local_450 = &string___String_type;
    _Var17.len = 2;
    _Var17.array = (interface___ *)&local_460;
    _Var17.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(local_4f8,_Var17);
    local_552 = 0;
    local_551 = 0;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    return (bool)local_552;
  }
  local_480 = runtime::runtime_newobject
                        (&struct___Code_int__json___code_____Timestamp_string__json___timestamp_____Msg_string__json___msg________Struct_type
                          .Type);
  data.len = local_538;
  data.array = local_4d0;
  data.cap = local_530;
  v.data = local_480;
  v.tab = (interface____itab *)
          &
          _struct___Code_int__json___code_____Timestamp_string__json___timestamp_____Msg_string__json___msg________Pointer_type
  ;
  eVar8 = encoding/json::encoding_json_Unmarshal(data,v);
  local_4c8 = eVar8.data;
  local_528 = eVar8.tab;
  if (local_528 != (error_itab *)0x0) {
    local_500 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    sVar7 = (*local_528->Error)(local_4c8);
    local_510 = sVar7.len;
    local_4b8 = sVar7.str;
    local_440 = &string___String_type;
    psStack_438 = &gostr_unmarshal_license_check_response;
    local_430 = (internal_abi_Type *)uVar5;
    pvStack_428 = (unsafe_Pointer)uVar6;
    local_420 = (internal_abi_Type *)uVar5;
    pvStack_418 = (unsafe_Pointer)uVar6;
    sVar7 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_4d0,local_538);
    pvStack_428 = runtime::runtime_convTstring(sVar7);
    local_430 = &string___String_type;
    val.len = local_510;
    val.str = local_4b8;
    pvStack_418 = runtime::runtime_convTstring(val);
    local_420 = &string___String_type;
    _Var16.len = 3;
    _Var16.array = (interface___ *)&local_440;
    _Var16.cap = 3;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(local_500,_Var16);
    local_552 = 0;
    local_551 = 0;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    return (bool)local_552;
  }
  if (local_480->Code == 0) {
    if (local_540 == (local_480->Timestamp).len) {
      cVar1 = runtime::runtime_memequal((local_480->Timestamp).str,local_4d8);
    }
    else {
      cVar1 = '\0';
    }
  }
  else {
    cVar1 = '\0';
  }
  if (cVar1 == '\0') {
    local_552 = 0;
    local_551 = 0;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    return (bool)local_552;
  }
  local_552 = 1;
  local_551 = 0;
  (*local_10->F)((context_CancelFunc *)local_10->F);
  return (bool)local_552;
}

