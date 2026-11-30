// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1  (FUNC-0xd2ab80, entry 0xd2ab80)


/* WARNING: Removing unreachable block (ram,0x00d2b3ea) */
/* WARNING: Removing unreachable block (ram,0x00d2b100) */
/* WARNING: Removing unreachable block (ram,0x00d2b055) */
/* WARNING: Removing unreachable block (ram,0x00d2b00f) */
/* WARNING: Removing unreachable block (ram,0x00d2b0c4) */
/* WARNING: Removing unreachable block (ram,0x00d2b1f6) */
/* WARNING: Removing unreachable block (ram,0x00d2b2e2) */
/* WARNING: Removing unreachable block (ram,0x00d2ad73) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1(void)
   Golang function info: {@address 021c6be8 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:96
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/gpu_usage_api_repo::
     app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1
               (struct___F_uintptr__X0__sync_WaitGroup__X1_string__X2__gpu_usage_api_repo_repo__X3_core_Context__
                *_context)

{
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar1;
  unsafe_Pointer pvVar2;
  void *pvVar3;
  time_Duration timeout;
  undefined8 *puVar4;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar5;
  int iVar6;
  context_CancelFunc *_context_00;
  uint uVar7;
  uint uVar8;
  undefined8 extraout_RBX;
  int iVar9;
  char *pcVar10;
  int dstLen;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined1 auVar13 [16];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string sVar15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  string val;
  context_Context parent;
  string s;
  string val_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  error eVar16;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  string val_01;
  string val_02;
  multireturn_context_Context_context_CancelFunc___ mVar17;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var18;
  time_Time tVar19;
  multireturn___uint8_error_ mVar20;
  string a1;
  any v;
  interface___ iVar21;
  interface___ iVar22;
  string rawurl;
  string s_00;
  string substr;
  interface___ iVar23;
  interface___ iVar24;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ _Var25;
  __interface___ _Var26;
  string a2;
  string a3;
  multireturn_interface____bool_ mVar27;
  undefined1 auStackY_5b0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffad0;
  string in_stack_fffffffffffffae0;
  undefined1 local_4b0 [239];
  undefined1 local_3c1;
  int local_3c0;
  int local_3b8;
  int local_3b0;
  error_itab *local_3a8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_3a0;
  int local_398;
  uint local_390;
  uint local_388;
  uint8 *local_380;
  app_internal_web_repository_api_repo_gpu_usage_api_repo_repo *local_378;
  char *local_370;
  net_http_Header local_368;
  void *local_360;
  unsafe_Pointer local_358;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_350;
  uint8 *local_348;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_340;
  unsafe_Pointer local_338;
  interface___ (*local_330) [2];
  interface___ (*local_328) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_320;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_318;
  string (*local_310) [1];
  go_uber_org_zap_SugaredLogger *local_308;
  interface___ (*local_300) [2];
  char *local_2f8;
  app_internal_web_repository_api_repo_gpu_usage_api_repo_gpu_usage_api_entity_GpuUsageResponse
  *local_2f0;
  code *local_2e8;
  sync_WaitGroup *psStack_2e0;
  uint local_2d8;
  int local_2d0;
  time_Location *local_2c8;
  internal_abi_Type *local_2c0;
  string *psStack_2b8;
  internal_abi_Type *local_2b0;
  unsafe_Pointer pvStack_2a8;
  undefined1 local_2a0 [16];
  char *local_290;
  int local_288;
  undefined1 local_160 [320];
  context_CancelFunc *local_20;
  code **ppcStack_18;
  undefined **local_10;
  
                    /* Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/gpu_usage_api_repo.repo * r@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity.GpuUsageResponse
                       * &responseTmp@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string modelType@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: string innerModelType@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
  uVar11 = 0;
  uVar12 = 0;
  while (local_4b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  psStack_2e0 = _context->X0;
  local_378 = _context->X2;
  local_3a0 = (_context->X3).tab;
  local_358 = (_context->X3).data;
  local_370 = (_context->X1).str;
  local_3b0 = (_context->X1).len;
  local_10 = &
             PTR_app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1_1_019c0a98
  ;
  local_2e8 = app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1_2;
  ppcStack_18 = &local_2e8;
  local_3c1 = 3;
  local_20 = (context_CancelFunc *)uVar11;
  local_2f0 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity
                          ::
                          app_internal_web_repository_api_repo_gpu_usage_api_repo_gpu_usage_api_entity_GpuUsageResponse___Struct_type
                          .Type);
  (local_2f0->Model).str = (char *)0x0;
  runtime::runtime_duffzero_0047433d(local_160);
  pmVar1 = (*((local_378->admManageApi).tab)->GetModelConfig)
                     ((local_378->admManageApi).data,local_3a0,in_stack_fffffffffffffad0,
                      in_stack_fffffffffffffae0);
  runtime::runtime_duffcopy_00474628(local_160,auStackY_5b0 + 0x80);
  runtime::runtime_duffcopy_00474628(local_2a0,local_160);
  if (pmVar1 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                 *)0x0) {
    auVar13 = (*(code *)(pmVar1->~r0).InnerModel.len)(extraout_RBX);
    local_388 = auVar13._8_8_;
    local_2f8 = auVar13._0_8_;
    local_300 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_300)[0].tab = (interface____itab *)&string___String_type;
    (*local_300)[0].data = &gostr_get_model_config_err_;
    sVar15.len = local_388;
    sVar15.str = local_2f8;
    pvVar2 = runtime::runtime_convTstring(sVar15);
    (*local_300)[1].tab = (interface____itab *)&string___String_type;
    (*local_300)[1].data = pvVar2;
    c.data = local_358;
    c.tab = (runtime_itab *)local_3a0;
    args.len = 2;
    args.array = (interface___ *)local_300;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    local_3c1 = 1;
    pvVar3 = (void *)(**ppcStack_18)();
    local_3c1 = 0;
    app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1_1(pvVar3);
    return;
  }
  local_388 = local_288;
  local_2f8 = local_290;
  c_00.data = local_358;
  c_00.tab = (runtime_itab *)local_3a0;
  sVar14 = app_internal_web_repository_api_repo_gpu_usage_api_repo_getDomain(c_00);
  pcVar10 = local_370;
  uVar7 = local_3b0;
  if (local_388 != 0) {
    pcVar10 = local_2f8;
    uVar7 = local_388;
  }
  a1.len = 9;
  a1.str = &DAT_010f707c;
  a2.len = 7;
  a2.str = "?model=";
  a3.len = uVar7;
  a3.str = pcVar10;
  sVar15 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,(string)sVar14,a1,a2,a3);
  local_398 = sVar15.len;
  local_348 = (uint8 *)sVar15.str;
  c_01.data = local_358;
  c_01.tab = (runtime_itab *)local_3a0;
  local_308 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
  local_2c0 = &string___String_type;
  psStack_2b8 = &gostr_get_model_gpu_usage_api_;
  val.len = local_398;
  val.str = (char *)local_348;
  local_2b0 = (internal_abi_Type *)uVar11;
  pvStack_2a8 = (unsafe_Pointer)uVar12;
  pvStack_2a8 = runtime::runtime_convTstring(val);
  local_2b0 = &string___String_type;
  _Var25.len = 2;
  _Var25.array = (interface___ *)&local_2c0;
  _Var25.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_308,_Var25);
  sVar14.len = 0xd;
  sVar14.str = (uint8 *)"get_gpu_usage";
  timeout = app_internal_web_repository_api_repo_gpu_usage_api_repo_getTimeout(sVar14);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar17 = context::context_WithTimeout(parent,timeout);
  local_20 = mVar17.~r1;
  local_3c1 = 7;
  rawurl.len = local_398;
  rawurl.str = local_348;
  method.len = 3;
  method.str = (uint8 *)"GET";
  local_350 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar17.~r0,rawurl,method);
  local_368 = local_350->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar15 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_388 = sVar15.len;
  local_2f8 = sVar15.str;
  local_310 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_310)[0].len = 0x10;
  (*local_310)[0].str = "application/json";
  s_00.len = local_388;
  s_00.str = local_2f8;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_368,
                      s_00);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = local_310;
  (local_350->setting).Retries = 1;
  pvVar3 = net_http_DefaultTransport.data;
  (local_350->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_350->setting).Transport.data = pvVar3;
  local_340 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_318 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_318->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar5 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar5->Api).len = local_398;
  (paVar5->Api).str = (char *)local_348;
  (paVar5->Module).len = 0xd;
  (paVar5->Module).str = "get_gpu_usage";
  local_318->R = paVar5;
  local_340 = local_318;
  local_388 = (local_350->setting).FilterChains.len;
  local_390 = local_388 + 1;
  uVar7 = (local_350->setting).FilterChains.cap;
  local_320 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_350->setting).FilterChains.array;
  if (uVar7 < local_390) {
    _Var18 = runtime::runtime_growslice
                       (local_320,local_390,uVar7,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar7 = _Var18.cap;
    local_390 = _Var18.len;
    local_320 = _Var18.array;
  }
  iVar9 = local_388 - uVar7;
  dstLen = local_390 - local_388;
  uVar8 = local_388 << 3;
  local_388 = uVar7;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_320 + (uVar8 & iVar9 >> 0x3f)),dstLen,&local_340,1);
  (local_350->setting).FilterChains.len = local_390;
  (local_350->setting).FilterChains.cap = local_388;
  (local_350->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_320;
  mVar20 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_350);
  local_360 = mVar20.~r1.data;
  local_3a8 = mVar20.~r1.tab;
  local_3b8 = mVar20.~r0.len;
  local_380 = mVar20.~r0.array;
  if (local_3a8 != (error_itab *)0x0) {
    sVar15 = (*local_3a8->Error)(local_360);
    substr.len = 0x10;
    substr.str = "context canceled";
    iVar6 = strings::strings_Index(sVar15,substr);
    if (iVar6 < 0) {
      sVar15 = (*local_3a8->Error)(local_360);
      local_388 = sVar15.len;
      local_2f8 = sVar15.str;
      local_328 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_328)[0].tab = (interface____itab *)&string___String_type;
      (*local_328)[0].data = &gostr_get_gpu_usage_api_err_;
      val_00.len = local_388;
      val_00.str = local_2f8;
      pvVar2 = runtime::runtime_convTstring(val_00);
      (*local_328)[1].tab = (interface____itab *)&string___String_type;
      (*local_328)[1].data = pvVar2;
      c_02.data = local_358;
      c_02.tab = (runtime_itab *)local_3a0;
      args_00.len = 2;
      args_00.array = (interface___ *)local_328;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_00);
    }
    local_3c1 = 3;
    (*local_20->F)((context_CancelFunc *)local_20->F);
    local_3c1 = 1;
    pvVar3 = (void *)(**ppcStack_18)();
    local_3c1 = 0;
    app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1_1(pvVar3);
    return;
  }
  v.data = local_2f0;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/gpu_usage_api_repo/gpu_usage_api_entity::
           _app_internal_web_repository_api_repo_gpu_usage_api_repo_gpu_usage_api_entity_GpuUsageResponse___Pointer_type
  ;
  eVar16 = encoding/json::encoding_json_Unmarshal((__byte)mVar20.~r0,v);
  if (eVar16.tab != (error_itab *)0x0) {
    local_330 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_330)[0].tab = (interface____itab *)&string___String_type;
    (*local_330)[0].data = &gostr_unmarshal_gpu_usage_response_err;
    sVar15 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_380,local_3b8);
    pvVar2 = runtime::runtime_convTstring(sVar15);
    (*local_330)[1].tab = (interface____itab *)&string___String_type;
    (*local_330)[1].data = pvVar2;
    c_03.data = local_358;
    c_03.tab = (runtime_itab *)local_3a0;
    args_01.len = 2;
    args_01.array = (interface___ *)local_330;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
    local_3c1 = 3;
    (*local_20->F)(_context_00);
    local_3c1 = 1;
    pvVar3 = (void *)(**ppcStack_18)();
    local_3c1 = 0;
    app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1_1(pvVar3);
    return;
  }
  c_04.data = local_358;
  c_04.tab = (runtime_itab *)local_3a0;
  local_308 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
  local_2c0 = &string___String_type;
  psStack_2b8 = &gostr_get_gpu_usage_;
  local_2b0 = (internal_abi_Type *)uVar11;
  pvStack_2a8 = (unsafe_Pointer)uVar12;
  sVar15 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_380,local_3b8);
  pvStack_2a8 = runtime::runtime_convTstring(sVar15);
  local_2b0 = &string___String_type;
  _Var26.len = 2;
  _Var26.array = (interface___ *)&local_2c0;
  _Var26.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_308,_Var26);
  if (1.0 < (double)local_2f0->Usage) {
    local_2f0->Usage = 1.0;
  }
  val_01.len = local_3b0;
  val_01.str = local_370;
  local_338 = runtime::runtime_convTstring(val_01);
  pvVar2 = runtime::runtime_convT64((uint64)local_2f0->Usage);
  iVar21.data = pvVar2;
  iVar21.tab = (interface____itab *)&float64___Float64_type;
  iVar23.data = local_338;
  iVar23.tab = (interface____itab *)&string___String_type;
  sync::sync___Map__Swap((sync_Map *)&app_internal_pkg_config_ModelGpuUsageFallback,iVar23,iVar21);
  tVar19 = time::time_Now();
  local_2c8 = tVar19.loc;
  local_2d0 = tVar19.ext;
  local_2d8 = tVar19.wall;
  local_3c0 = local_2d0;
  if ((int)local_2d8 < 0) {
    local_3c0 = ((local_2d8 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  val_02.len = local_3b0;
  val_02.str = local_370;
  local_338 = runtime::runtime_convTstring(val_02);
  pvVar2 = runtime::runtime_convT64(local_3c0 - 0xe7791f700);
  iVar22.data = pvVar2;
  iVar22.tab = (interface____itab *)&int64___Int64_type;
  iVar24.data = local_338;
  iVar24.tab = (interface____itab *)&string___String_type;
  mVar27 = sync::sync___Map__Swap
                     ((sync_Map *)&app_internal_pkg_config_ModelGpuUsageFallbackTimestamp,iVar24,
                      iVar22);
  local_3c1 = 3;
  (*local_20->F)((context_CancelFunc *)mVar27.~r0.tab);
  local_3c1 = 1;
  pvVar3 = (void *)(**ppcStack_18)();
  local_3c1 = 0;
  app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1_1(pvVar3);
  return;
}

