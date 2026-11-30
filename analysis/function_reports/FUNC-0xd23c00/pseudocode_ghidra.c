// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelRoute  (FUNC-0xd23c00, entry 0xd23c00)


/* WARNING: Removing unreachable block (ram,0x00d2489a) */
/* WARNING: Removing unreachable block (ram,0x00d24434) */
/* WARNING: Removing unreachable block (ram,0x00d24242) */
/* WARNING: Removing unreachable block (ram,0x00d2419b) */
/* WARNING: Removing unreachable block (ram,0x00d240f3) */
/* WARNING: Removing unreachable block (ram,0x00d2404f) */
/* WARNING: Removing unreachable block (ram,0x00d24155) */
/* WARNING: Removing unreachable block (ram,0x00d24209) */
/* WARNING: Removing unreachable block (ram,0x00d24338) */
/* WARNING: Removing unreachable block (ram,0x00d246ea) */
/* WARNING: Removing unreachable block (ram,0x00d2490c) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelRoute(app/internal/web/repository/api_repo/adm_manage_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, map[string]map[string]string ~r0,
   map[string]map[string]string ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c6350 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:519
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelRoute(8, struct? {8, 8})
   ???
   Golang signature [from_rtti_method]: func (*repo) GetModelRoute(core.Context)
   (map[string]map[string]string, error, int)
   Golang method in type {@address 0104b440 *adm_manage_api_repo.repo} */

multireturn_map_string_map_string_string_error_int_
app/internal/web/repository/api_repo/adm_manage_api_repo::
app_internal_web_repository_api_repo_adm_manage_api_repo___repo__GetModelRoute
          (app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2)

{
  void *pvVar1;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse
  *paVar2;
  internal_abi_Type *piVar3;
  int extraout_RAX;
  time_Duration timeout;
  undefined8 *puVar4;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar5;
  int iVar6;
  uint8 *puVar7;
  error_itab *peVar8;
  unsafe_Pointer pvVar9;
  uint oldCap;
  uint uVar10;
  int iVar11;
  int iVar12;
  int dstLen;
  context_CancelFunc *pcVar13;
  undefined8 uVar14;
  context_Context parent;
  string s;
  string s_00;
  string val;
  string val_00;
  error eVar15;
  string sVar16;
  string sVar17;
  __byte _Var18;
  time_Time tVar19;
  multireturn_context_Context_context_CancelFunc___ mVar20;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var21;
  multireturn_map_string_map_string_string_error_int_ mVar22;
  multireturn_map_string_map_string_string_error_int_ mVar23;
  multireturn_map_string_map_string_string_error_int_ mVar24;
  multireturn___uint8_error_ mVar25;
  string a1;
  interface___ iVar26;
  any v;
  any v_00;
  interface___ iVar27;
  string rawurl;
  string s_01;
  string s_02;
  string substr;
  multireturn_unsafe_Pointer_bool_ mVar28;
  interface___ iVar29;
  interface___ iVar30;
  interface___ iVar31;
  interface___ iVar32;
  interface___ iVar33;
  interface___ iVar34;
  multireturn_interface____bool_ mVar35;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  string method;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 auStackY_838 [128];
  string in_stack_fffffffffffff848;
  interface___ in_stack_fffffffffffff858;
  undefined1 local_738 [390];
  byte local_5b2;
  byte local_5b1;
  undefined8 local_5b0;
  int local_5a8;
  int local_5a0;
  int local_598;
  int local_590;
  int local_588;
  error_itab *local_580;
  error_itab *local_578;
  int local_570;
  int local_568;
  int local_560;
  int local_558;
  uint local_550;
  uint local_548;
  map_string_map_string_string local_540;
  uint8 *local_538;
  uint8 *local_530;
  net_http_Header local_528;
  net_http_Header local_520;
  void *local_518;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_510;
  uint8 *local_508;
  github_com_pkg_errors_stack *local_500;
  interface___ (*local_4f8) [2];
  interface___ (*local_4f0) [2];
  unsafe_Pointer local_4e8;
  interface___ (*local_4e0) [2];
  char *local_4d8;
  uint8 *local_4d0;
  github_com_beego_beego_v2_client_httplib_FilterChain **local_4c8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4c0;
  string (*local_4b8) [1];
  string (*local_4b0) [1];
  uint8 *local_4a8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_4a0;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse
  *local_498;
  runtime_itab *local_490;
  github_com_pkg_errors_fundamental *pgStack_488;
  string local_480;
  string local_470;
  string local_460;
  string local_450;
  uint local_440;
  int local_438;
  time_Location *local_430;
  uint local_428;
  int local_420;
  time_Location *local_418;
  undefined1 local_410 [248];
  runtime_hmap *local_318;
  undefined1 local_210 [512];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelRouteResponse
                       * &response@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelRouteResponse
                       * modelRouteRsp@[???]
                       Unresolved local var: int64 cacheTimestamp@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: int64 expireSecond@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: interface_{} tmpCacheVal@[???]
                       Unresolved local var: interface_{} tmpCacheTimestamp@[???]
                       Unresolved local var: error err2@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  pcVar13 = (context_CancelFunc *)0x0;
  uVar14 = 0;
  while (local_738 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_5b1 = 0;
  local_540 = (map_string_map_string_string)0x0;
  local_5b0 = 0;
  local_490 = (runtime_itab *)pcVar13;
  pgStack_488 = (github_com_pkg_errors_fundamental *)uVar14;
  local_10 = pcVar13;
  local_498 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse___Struct_type
                          .Type);
  paVar2 = app_internal_web_repository_api_repo_adm_manage_api_repo_ContextModelRoute
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (paVar2 != (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse
                 *)0x0) {
    mVar24.~r1.tab = (error_itab *)0x0;
    mVar24.~r0 = (map_string_map_string_string)paVar2->Data;
    mVar24.~r1.data = (unsafe_Pointer)0x0;
    mVar24.~r2 = 0;
    return mVar24;
  }
  local_450 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  iVar29.data = &local_450;
  iVar29.tab = (interface____itab *)&string___String_type;
  mVar35 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_ModelRouteFallback,iVar29);
  piVar3 = mVar35.~r0.tab;
  if (mVar35.~r1 == false) {
    local_530 = (uint8 *)0x0;
    local_590 = 0;
    local_598 = 0;
  }
  else if (((piVar3 == (internal_abi_Type *)0x0) || (piVar3->Hash != 0x778cdb8)) ||
          (piVar3 != &string___String_type)) {
    local_590 = 0;
    local_598 = 0;
    local_530 = (uint8 *)0x0;
  }
  else {
    _Var18 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar35.~r0.data);
    local_590 = _Var18.cap;
    local_598 = _Var18.len;
    local_530 = _Var18.array;
  }
  local_460 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  iVar30.data = &local_460;
  iVar30.tab = (interface____itab *)&string___String_type;
  mVar35 = sync::sync___Map__Load
                     ((sync_Map *)&app_internal_pkg_config_ModelRouteFallbackTimestamp,iVar30);
  piVar3 = mVar35.~r0.tab;
  if (mVar35.~r1 == false) {
    local_570 = 0;
  }
  else if (((piVar3 == (internal_abi_Type *)0x0) || (piVar3->Hash != 0x99d6dd43)) ||
          (piVar3 != &int64___Int64_type)) {
    local_570 = 0;
  }
  else {
    local_570 = *mVar35.~r0.data;
  }
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_838 + 0x80);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX == 0) {
    sVar16.len = 0x1e;
    sVar16.str = "modelroute_local_expire_second";
                    /* Unresolved local var: int expireSecondTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar28 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_318,sVar16);
    local_588 = 10;
    if (mVar28.~r1 != false) {
      local_588 = *(int *)mVar28.~r0;
    }
  }
  else {
    local_588 = 10;
  }
  tVar19 = time::time_Now();
  local_418 = tVar19.loc;
  local_420 = tVar19.ext;
  local_428 = tVar19.wall;
  iVar11 = local_420;
  if ((int)local_428 < 0) {
    iVar11 = ((local_428 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  if ((local_588 < (iVar11 - local_570) + -0xe7791f700) || (local_530 == (uint8 *)0x0)) {
    sVar17 = app_internal_web_repository_api_repo_adm_manage_api_repo_getDomain();
    a1.len = 0x1b;
    a1.str = "/llmsec/model/getModelRoute";
    sVar16 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar17,a1);
    local_568 = sVar16.len;
    local_508 = (uint8 *)sVar16.str;
    sVar17.len = 0xf;
    sVar17.str = (uint8 *)"adm_model_route";
    timeout = app_internal_web_repository_api_repo_adm_manage_api_repo_getTimeout(sVar17);
    parent.data = &runtime_zerobase;
    parent.tab = (context_Context_itab *)
                 &context::context_backgroundCtx__implements__context_Context__itab;
    mVar20 = context::context_WithTimeout(parent,timeout);
    local_10 = mVar20.~r1;
    local_5b1 = 1;
    rawurl.len = local_568;
    rawurl.str = local_508;
    method.len = 3;
    method.str = (uint8 *)"GET";
    local_510 = github.com/beego/beego/v2/client/httplib::
                github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                          ((context_Context)mVar20.~r0,rawurl,method);
    local_520 = local_510->req->Header;
    s.len = 0xc;
    s.str = "Content-Type";
    sVar16 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_548 = sVar16.len;
    local_4a8 = (uint8 *)sVar16.str;
    local_4b0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_4b0)[0].len = 0x10;
    (*local_4b0)[0].str = "application/json";
    s_01.len = local_548;
    s_01.str = (char *)local_4a8;
    puVar4 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,
                        (runtime_hmap *)local_520,s_01);
    puVar4[1] = 1;
    puVar4[2] = 1;
    *puVar4 = local_4b0;
    sVar17 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_5a0 = sVar17.len;
    local_538 = sVar17.str;
    local_528 = local_510->req->Header;
    s_00.len = 0xe;
    s_00.str = "x-aisg-api-key";
    sVar16 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
    local_548 = sVar16.len;
    local_4a8 = (uint8 *)sVar16.str;
    local_4b8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_4b8)[0].len = local_5a0;
    (*local_4b8)[0].str = (char *)local_538;
    s_02.len = local_548;
    s_02.str = (char *)local_4a8;
    puVar4 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,
                        (runtime_hmap *)local_528,s_02);
    puVar4[1] = 1;
    puVar4[2] = 1;
    *puVar4 = local_4b8;
    (local_510->setting).Retries = 1;
    pvVar1 = net_http_DefaultTransport.data;
    (local_510->setting).Transport.tab = net_http_DefaultTransport.tab;
    (local_510->setting).Transport.data = pvVar1;
    local_4a0 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
    local_4c0 = runtime::runtime_newobject
                          (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                            Type);
    local_4c0->F = (uintptr)app/internal/pkg/httplib_filter::
                            app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
    paVar5 = runtime::runtime_newobject
                       (&app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
    (paVar5->Api).len = local_568;
    (paVar5->Api).str = (char *)local_508;
    (paVar5->Module).len = 0xf;
    (paVar5->Module).str = "adm_model_route";
    local_4c0->R = paVar5;
    local_4a0 = local_4c0;
    local_548 = (local_510->setting).FilterChains.len;
    local_550 = local_548 + 1;
    oldCap = (local_510->setting).FilterChains.cap;
    local_4c8 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
                (local_510->setting).FilterChains.array;
    if (oldCap < local_550) {
      _Var21 = runtime::runtime_growslice
                         (local_4c8,local_550,oldCap,1,
                          &github.com/beego/beego/v2/client/httplib::
                           github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
      oldCap = _Var21.cap;
      local_550 = _Var21.len;
      local_4c8 = _Var21.array;
    }
    iVar11 = local_548 - oldCap;
    dstLen = local_550 - local_548;
    uVar10 = local_548 << 3;
    local_548 = oldCap;
    runtime::runtime_typedslicecopy
              (&github.com/beego/beego/v2/client/httplib::
                github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
               (unsafe_Pointer)((int)local_4c8 + (uVar10 & iVar11 >> 0x3f)),dstLen,&local_4a0,1);
    (local_510->setting).FilterChains.len = local_550;
    (local_510->setting).FilterChains.cap = local_548;
    (local_510->setting).FilterChains.array =
         (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_4c8;
    mVar25 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_510);
    peVar8 = mVar25.~r1.tab;
    puVar7 = mVar25.~r0.array;
    iVar6 = mVar25.~r0.cap;
    iVar12 = mVar25.~r0.len;
    if (peVar8 != (error_itab *)0x0) {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} tmpVal@[???] */
      local_578 = peVar8;
      local_560 = mVar25.~r0.len;
      local_558 = mVar25.~r0.cap;
      local_518 = mVar25.~r1.data;
      local_4d0 = mVar25.~r0.array;
      sVar16 = (*peVar8->Error)(mVar25.~r1.data);
      substr.len = 0x10;
      substr.str = "context canceled";
      iVar6 = strings::strings_Index(sVar16,substr);
      if (iVar6 < 0) {
        sVar16 = (*local_578->Error)(local_518);
        local_548 = sVar16.len;
        local_4d8 = sVar16.str;
        local_4e0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_4e0)[0].tab = (interface____itab *)&string___String_type;
        (*local_4e0)[0].data = &gostr_get_adm_model_route_api_err;
        val.len = local_548;
        val.str = local_4d8;
        pvVar9 = runtime::runtime_convTstring(val);
        (*local_4e0)[1].tab = (interface____itab *)&string___String_type;
        (*local_4e0)[1].data = pvVar9;
        args.len = 2;
        args.array = (interface___ *)local_4e0;
        args.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error
                  ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
      }
      local_470 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      iVar31.data = &local_470;
      iVar31.tab = (interface____itab *)&string___String_type;
      mVar35 = sync::sync___Map__Load
                         ((sync_Map *)&app_internal_pkg_config_ModelRouteFallback,iVar31);
      piVar3 = mVar35.~r0.tab;
      puVar7 = local_4d0;
      iVar6 = local_558;
      iVar12 = local_560;
      if ((((mVar35.~r1 != false) && (piVar3 != (internal_abi_Type *)0x0)) &&
          (piVar3->Hash == 0x778cdb8)) && (piVar3 == &string___String_type)) {
        _Var18 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar35.~r0.data);
        puVar7 = _Var18.array;
        iVar6 = _Var18.cap;
        iVar12 = _Var18.len;
      }
    }
    local_598 = iVar12;
    local_590 = iVar6;
    local_530 = puVar7;
    sVar17 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_548 = sVar17.len;
    local_4a8 = sVar17.str;
    tVar19 = time::time_Now();
    local_430 = tVar19.loc;
    local_438 = tVar19.ext;
    local_440 = tVar19.wall;
    local_5a8 = local_438;
    if ((int)local_440 < 0) {
      local_5a8 = ((local_440 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    }
    val_00.len = local_548;
    val_00.str = (char *)local_4a8;
    local_4e8 = runtime::runtime_convTstring(val_00);
    pvVar9 = runtime::runtime_convT64(local_5a8 - 0xe7791f700);
    iVar26.data = pvVar9;
    iVar26.tab = (interface____itab *)&int64___Int64_type;
    iVar32.data = local_4e8;
    iVar32.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Store
              ((sync_Map *)&app_internal_pkg_config_ModelRouteFallbackTimestamp,iVar32,iVar26);
    local_5b2 = 1;
  }
  else {
    local_5b2 = 0;
  }
  _Var18.len = local_598;
  _Var18.array = local_530;
  _Var18.cap = local_590;
  v.data = local_498;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
           _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse___Pointer_type
  ;
  eVar15 = encoding/json::encoding_json_Unmarshal(_Var18,v);
  peVar8 = eVar15.tab;
  local_580 = peVar8;
  if (peVar8 == (error_itab *)0x0) {
    if (local_498->Data == (map_string_map_string_string)0x0) {
      iVar6 = 0;
    }
    else {
      iVar6 = local_498->Data->count;
    }
    if (iVar6 != 0) goto LAB_00d24820;
  }
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} tmpVal@[???] */
  local_4f0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_4f0)[0].tab = (interface____itab *)&string___String_type;
  (*local_4f0)[0].data = &gostr_unmarshal_adm_model_route_respon;
  sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_530,local_598);
  pvVar9 = runtime::runtime_convTstring(sVar16);
  (*local_4f0)[1].tab = (interface____itab *)&string___String_type;
  (*local_4f0)[1].data = pvVar9;
  args_00.len = 2;
  args_00.array = (interface___ *)local_4f0;
  args_00.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  local_480 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  iVar33.data = &local_480;
  iVar33.tab = (interface____itab *)&string___String_type;
  mVar35 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_ModelRouteFallback,iVar33);
  piVar3 = mVar35.~r0.tab;
  peVar8 = local_580;
  if (mVar35.~r1 == false) {
  }
  else if (((piVar3 == (internal_abi_Type *)0x0) || (piVar3->Hash != 0x778cdb8)) ||
          (piVar3 != &string___String_type)) {
  }
  else {
    _Var18 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar35.~r0.data);
    local_598 = _Var18.len;
    local_530 = _Var18.array;
    v_00.data = local_498;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelRouteResponse___Pointer_type
    ;
    eVar15 = encoding/json::encoding_json_Unmarshal(_Var18,v_00);
    peVar8 = eVar15.tab;
  }
LAB_00d24820:
  if (peVar8 == (error_itab *)0x0) {
    (*(param_2.tab)->Set)(param_2.data,in_stack_fffffffffffff848,in_stack_fffffffffffff858);
    sVar17 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_4e8 = runtime::runtime_convTstring((string)sVar17);
    sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_530,local_598);
    pvVar9 = runtime::runtime_convTstring(sVar16);
    iVar27.data = pvVar9;
    iVar27.tab = (interface____itab *)&string___String_type;
    iVar34.data = local_4e8;
    iVar34.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Store((sync_Map *)&app_internal_pkg_config_ModelRouteFallback,iVar34,iVar27);
    local_540 = local_498->Data;
    local_5b0 = 0;
    local_490 = (runtime_itab *)pcVar13;
    pgStack_488 = (github_com_pkg_errors_fundamental *)uVar14;
    if ((local_5b2 & 1) != 0) {
      local_5b1 = local_5b2 & 0xfe;
      (*local_10->F)((context_CancelFunc *)local_10->F);
    }
    mVar23.~r1.tab = (error_itab *)local_490;
    mVar23.~r0 = local_540;
    mVar23.~r2 = local_5b0;
    mVar23.~r1.data = pgStack_488;
    return mVar23;
  }
  local_4f8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_4f8)[0].tab = (interface____itab *)&string___String_type;
  (*local_4f8)[0].data = &gostr_unmarshal_adm_model_route_respon;
  sVar16 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_530,local_598);
  pvVar9 = runtime::runtime_convTstring(sVar16);
  (*local_4f8)[1].tab = (interface____itab *)&string___String_type;
  (*local_4f8)[1].data = pvVar9;
  args_01.len = 2;
  args_01.array = (interface___ *)local_4f8;
  args_01.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
  local_500 = github.com/pkg/errors::github_com_pkg_errors_callers();
  pgStack_488 = runtime::runtime_newobject
                          (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                            Type);
  (pgStack_488->msg).len = 0x26;
  (pgStack_488->msg).str = &DAT_0111d252;
  pgStack_488->stack = (github_com_pkg_errors_stack *)local_500;
  local_540 = (map_string_map_string_string)0x0;
  local_490 = &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
  local_5b0 = 0x27c1;
  if ((local_5b2 & 1) != 0) {
    local_5b1 = local_5b2 & 0xfe;
    (*local_10->F)((context_CancelFunc *)local_10->F);
  }
  mVar22.~r1.tab = (error_itab *)local_490;
  mVar22.~r0 = local_540;
  mVar22.~r2 = local_5b0;
  mVar22.~r1.data = pgStack_488;
  return mVar22;
}

