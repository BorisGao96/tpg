// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForEvaluate  (FUNC-0xe63400, entry 0xe63400)


/* WARNING: Removing unreachable block (ram,0x00e636b3) */
/* WARNING: Removing unreachable block (ram,0x00e63891) */
/* WARNING: Removing unreachable block (ram,0x00e637a3) */
/* WARNING: Removing unreachable block (ram,0x00e63503) */
/* WARNING: Removing unreachable block (ram,0x00e635d6) */
/* WARNING: Removing unreachable block (ram,0x00e63864) */
/* WARNING: Removing unreachable block (ram,0x00e643e2) */
/* WARNING: Removing unreachable block (ram,0x00e636f8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForEvaluate(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f2bf0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:438
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForEvaluate(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForEvaluate(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__checkParamForEvaluate
          (app_internal_router_middleware_middleware *self)

{
  string *psVar1;
  void *self_00;
  PreReportUse *pPVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar4;
  app_internal_web_service_chat_service_CompletionsEvaluateParam params;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar5;
  char cVar6;
  uint32 uVar7;
  int iVar8;
  bytes_Buffer *pbVar9;
  unsafe_Pointer pvVar10;
  app_internal_web_service_chat_service_CompletionsEvaluateParam *src;
  interface___ (*paiVar11) [2];
  unsafe_Pointer pvVar12;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar13;
  int64 i;
  undefined8 *puVar14;
  int *piVar15;
  int iVar16;
  string *psVar17;
  interface___ (*paiVar18) [1];
  void *in_RCX;
  runtime_itab *prVar19;
  uint64 key;
  int iVar20;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar21;
  int iVar22;
  char *pcVar23;
  bool bVar24;
  runtime_mapextra *prVar25;
  io_Reader r;
  runtime_iface rVar26;
  undefined1 auVar27 [16];
  string sVar28;
  string sVar29;
  string sVar30;
  string sVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn_int_int_string_ mVar34;
  multireturn_int_int_string_ mVar35;
  multireturn_int_int_string_ mVar36;
  multireturn_int_int_string_ mVar37;
  multireturn_int_int_string_ mVar38;
  multireturn_int_int_string_ mVar39;
  multireturn_int_int_string_ mVar40;
  multireturn_int_int_string_ mVar41;
  multireturn_int_int_string_ mVar42;
  multireturn_int_int_string_ mVar43;
  multireturn___byte_error_ mVar44;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar45;
  runtime_iface i_00;
  string a0;
  string a0_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  string s;
  string s_00;
  string s_01;
  string substr;
  multireturn_bool_string_ mVar46;
  multireturn_unsafe_Pointer_bool_ mVar47;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_5a8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffad8;
  unsafe_Pointer in_stack_fffffffffffffae0;
  string in_stack_fffffffffffffae8;
  undefined1 in_stack_fffffffffffffaf8 [128];
  undefined1 in_stack_fffffffffffffb78 [48];
  undefined1 auStack_456 [198];
  runtime_itab *local_390;
  bytes_Buffer *pbStack_388;
  runtime_itab *local_380;
  bytes_Buffer *pbStack_378;
  undefined1 local_370 [12];
  uint32 uStack_364;
  unsafe_Pointer *local_360;
  runtime_mapextra *prStack_358;
  unsafe_Pointer local_350;
  runtime_mapextra *prStack_348;
  undefined1 local_340 [12];
  uint32 uStack_334;
  undefined1 *local_330;
  runtime_mapextra *prStack_328;
  unsafe_Pointer local_320;
  runtime_mapextra *prStack_318;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_310;
  undefined1 local_308 [40];
  undefined8 *local_2e0;
  int local_2d8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_288;
  runtime_mapextra *aprStack_280 [10];
  undefined1 local_230 [48];
  string local_200;
  char *local_1f0;
  int local_1e8;
  int local_1e0;
  int local_1d8;
  string local_1b8;
  char *local_1a8;
  int local_1a0;
  undefined1 local_198 [40];
  unsafe_Pointer local_170;
  runtime_mapextra *prStack_168;
  undefined1 local_108 [48];
  undefined1 local_d8 [208];
  
  pvVar12 = (unsafe_Pointer)0x0;
  prVar25 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvaluateParam * &reply@[???]
                       Unresolved local var: map[string]bool vipQid@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var: int defaultMaxTokens@[???]
                       Unresolved local var: int maxTokensLimit@[???]
                       Unresolved local var: int promptTokenLimit@[???]
                       Unresolved local var: int length@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: string userId@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
                       preReportParam@[???] */
  while (auStack_456 + -0x52 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar8 + 0x40) == 0) {
    iVar22 = 0;
    iVar16 = 0;
    r.tab = (uint8 *)0x0;
    peVar21 = extraout_RDI;
  }
  else {
    iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar10 = *(unsafe_Pointer *)(iVar8 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar8 + 0x40));
    r.data = pvVar10;
    mVar44 = io::io_ReadAll(r);
    peVar21 = mVar44.~r1.tab;
    iVar22 = mVar44.~r0.cap;
    iVar16 = mVar44.~r0.len;
    r.tab = mVar44.~r0.array;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,iVar16,iVar22,peVar21);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = iVar16;
  (pbVar9->buf).cap = iVar22;
  (pbVar9->buf).array = r.tab;
  rVar26.data = pbVar9;
  rVar26.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar26 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar26);
  if (rVar26.tab == (runtime_itab *)0x0) {
    local_390 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_388 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_390);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_380 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_378 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_380);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  src = runtime::runtime_newobject
                  (&app/internal/web/service/chat_service::
                    app_internal_web_service_chat_service_CompletionsEvaluateParam___Struct_type.
                    Type);
                    /* Unresolved local var: error err@[???] */
  auVar27 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsEvaluateParam___Pointer_type
                       ,src);
  if (auVar27._0_8_ != 0) {
    sVar28 = (string)(**(code **)(auVar27._0_8_ + 0x18))(auVar27._8_8_);
    sVar29 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar12 = runtime::runtime_convTstring(sVar28);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = pvVar12;
    pvVar12 = runtime::runtime_convTstring(sVar29);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar12;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar11;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar32.~r1 = 0x3e9;
    mVar32.~r0 = 400;
    mVar32.~r2.len = 0x24;
    mVar32.~r2.str = (uint8 *)s__011199dc;
    return mVar32;
  }
  iVar8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar9 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar9->buf).len = iVar16;
  (pbVar9->buf).cap = iVar22;
  (pbVar9->buf).array = r.tab;
  i_00.data = pbVar9;
  i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar26 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
  if (rVar26.tab == (runtime_itab *)0x0) {
    local_390 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_388 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_390);
    prVar19 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_380 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_378 = pbVar9;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_380);
    prVar19 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar8 + 0x40) = prVar19;
  *(unsafe_Pointer *)(iVar8 + 0x48) = pvVar10;
  (src->Model).len = 0xc;
  (src->Model).str = "360GPT_S2_V9";
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_288 = pvVar12;
  aprStack_280[0] = prVar25;
  runtime::runtime_duffzero_00474382(aprStack_280);
  vVar3.data = in_stack_fffffffffffffae0;
  vVar3.tab = in_stack_fffffffffffffad8;
  pmVar13 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar3,
                       in_stack_fffffffffffffae8);
  local_288 = in_stack_fffffffffffffad8;
  runtime::runtime_duffcopy_004746d0(aprStack_280,auStackY_5a8 + 0x88);
  local_310 = local_288;
  runtime::runtime_duffcopy_004746d0(local_308,aprStack_280);
  if (pmVar13 !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    psVar17 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         key);
    mVar35.~r1 = key;
    mVar35.~r0 = 500;
    mVar35.~r2 = *psVar17;
    return mVar35;
  }
  if (src->ContentFilter != (bool *)0x0) {
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = &gostr_check_param_part_param_not_allow;
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = &gostr_content_filter;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    args_01.len = 2;
    args_01.array = (interface___ *)paiVar11;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_01);
    mVar34.~r1 = 0x3e9;
    mVar34.~r0 = 400;
    mVar34.~r2.len = 0x1a;
    mVar34.~r2.str = (uint8 *)s_content_filter_0110b195;
    return mVar34;
  }
  if (src->ContentFilterAzure != (bool *)0x0) {
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = &gostr_check_param_part_param_not_allow;
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = &gostr_content_filter_azure;
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar11;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
    mVar33.~r1 = 0x3e9;
    mVar33.~r0 = 400;
    mVar33.~r2.len = 0x20;
    mVar33.~r2.str = (uint8 *)s_content_filter_azure_011139e5;
    return mVar33;
  }
  iVar8 = 0;
  puVar14 = local_2e0;
  while ((iVar8 < local_2d8 &&
         ((puVar14[1] != (src->Model).len ||
          (cVar6 = runtime::runtime_memequal((src->Model).str,*puVar14), cVar6 == '\0'))))) {
    puVar14 = puVar14 + 4;
    iVar8 = iVar8 + 1;
  }
  if (local_2d8 <= iVar8) {
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = &gostr_check_param_model_not_allow_;
    pvVar12 = runtime::runtime_convTstring(src->Model);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar12;
    c_06.data = pvStack0000000000000018;
    c_06.tab = prStack0000000000000010;
    args_03.len = 2;
    args_03.array = (interface___ *)paiVar11;
    args_03.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_03);
    mVar43.~r1 = 0x3e9;
    mVar43.~r0 = 400;
    mVar43.~r2.len = 0x20;
    mVar43.~r2.str = (uint8 *)s_model_011139c5;
    return mVar43;
  }
  runtime::runtime_duffcopy_0047468a(auStackY_5a8 + 0x80,src);
  params.Model.len = (int)in_stack_fffffffffffffae0;
  params.Model.str = (uint8 *)in_stack_fffffffffffffad8;
  params.Messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
        *)in_stack_fffffffffffffae8.str;
  params.Messages.len = in_stack_fffffffffffffae8.len;
  params.Messages.cap = in_stack_fffffffffffffaf8._0_8_;
  params.Functions.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct *)
       in_stack_fffffffffffffaf8._8_8_;
  params.Functions.len = in_stack_fffffffffffffaf8._16_8_;
  params.Functions.cap = in_stack_fffffffffffffaf8._24_8_;
  params.FunctionCall._type = (internal_abi_Type *)in_stack_fffffffffffffaf8._32_8_;
  params.FunctionCall.data = (void *)in_stack_fffffffffffffaf8._40_8_;
  params.Temperature = (float64 *)in_stack_fffffffffffffaf8._48_8_;
  params.TopP = (float64 *)in_stack_fffffffffffffaf8._56_8_;
  params.N = (int *)in_stack_fffffffffffffaf8._64_8_;
  params.Stream = (bool *)in_stack_fffffffffffffaf8._72_8_;
  params.Stop = (interface___ *)in_stack_fffffffffffffaf8._80_8_;
  params.MaxTokens = (int *)in_stack_fffffffffffffaf8._88_8_;
  params.PresencePenalty = (float64 *)in_stack_fffffffffffffaf8._96_8_;
  params.FrequencyPenalty = (float64 *)in_stack_fffffffffffffaf8._104_8_;
  params.LogitBias = (map_int_int *)in_stack_fffffffffffffaf8._112_8_;
  params.User = (string *)in_stack_fffffffffffffaf8._120_8_;
  params.RepetitionPenalty = (float64 *)in_stack_fffffffffffffb78._0_8_;
  params.TopK = (int *)in_stack_fffffffffffffb78._8_8_;
  params.Beam = (int *)in_stack_fffffffffffffb78._16_8_;
  params.NumBeams = (int *)in_stack_fffffffffffffb78._24_8_;
  params.ContentFilter = (bool *)in_stack_fffffffffffffb78._32_8_;
  params.ContentFilterAzure = (bool *)in_stack_fffffffffffffb78._40_8_;
  mVar46 = app_internal_router_middleware_checkParamRangeForEvaluate(params);
  if (mVar46.~r0 != false) {
    paiVar18 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar18)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar18)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_02.len = 1;
    args_02.array = (interface___ *)paiVar18;
    args_02.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_02);
    mVar42.~r1 = 0x3e9;
    mVar42.~r0 = 400;
    mVar42.~r2 = mVar46.~r1;
    return mVar42;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  iVar8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_03);
  if (((src->Model).len < 6) ||
     (cVar6 = runtime::runtime_memequal((src->Model).str,"360GPT",6), cVar6 == '\0')) {
    sVar28.len = 6;
    sVar28.str = "360gpt";
    iVar22 = strings::strings_Index(src->Model,sVar28);
    bVar24 = -1 < iVar22;
  }
  else {
    bVar24 = true;
  }
  if (!bVar24) {
    if ((src->Model).len < 3) {
      cVar6 = '\0';
    }
    else {
      cVar6 = runtime::runtime_memequal((src->Model).str,"gpt",3);
    }
    if (cVar6 == '\0') {
      iVar22 = 4000;
      iVar20 = 0x800;
    }
    else {
                    /* Unresolved local var: map[string]int modelMaxTokensMap@[???] */
      local_340._0_8_ = pvVar12;
      unique0x10001854 = prVar25;
      local_330 = pvVar12;
      prStack_328 = prVar25;
      local_320 = pvVar12;
      prStack_318 = prVar25;
      runtime::runtime_duffzero_00474362(local_108);
      local_330 = local_d8;
      uVar7 = runtime::runtime_fastrand();
      uStack_334 = uVar7;
      sVar29.len = 0x11;
      sVar29.str = "gpt-3.5-turbo-16k";
      puVar14 = runtime::runtime_mapassign_faststr
                          (&map_string_int___Map_type,(runtime_hmap *)local_340,sVar29);
      *puVar14 = 0x4000;
      s.len = 0xd;
      s.str = "gpt-3.5-turbo";
      puVar14 = runtime::runtime_mapassign_faststr
                          (&map_string_int___Map_type,(runtime_hmap *)local_340,s);
      *puVar14 = 0x1000;
      s_00.len = 5;
      s_00.str = "gpt-4";
      puVar14 = runtime::runtime_mapassign_faststr
                          (&map_string_int___Map_type,(runtime_hmap *)local_340,s_00);
      *puVar14 = 0x2000;
      s_01.len = 9;
      s_01.str = "gpt-4-32k";
      puVar14 = runtime::runtime_mapassign_faststr
                          (&map_string_int___Map_type,(runtime_hmap *)local_340,s_01);
      *puVar14 = 0x8000;
      piVar15 = runtime::runtime_mapaccess1_faststr
                          (&map_string_int___Map_type,(runtime_hmap *)local_340,src->Model);
      iVar20 = *piVar15;
      iVar22 = iVar20 - iVar8;
    }
    i = 0x400;
    goto LAB_00e63ebb;
  }
  if ((src->Model).len < 0x13) {
    i = 0x800;
    iVar20 = 0x1000;
  }
  else {
    cVar6 = runtime::runtime_memequal((src->Model).str,"360GPT_S1_V9_PLUGIN",0x13);
    if (cVar6 == '\0') {
      i = 0x800;
      iVar20 = 0x1000;
    }
    else {
      i = 0x2000;
      iVar20 = 0x4000;
    }
  }
  if ((src->Model).len < 0x13) {
    cVar6 = '\0';
  }
  else {
    cVar6 = runtime::runtime_memequal((src->Model).str,"360GPT_S2_V10_AGENT",0x13);
  }
  if (cVar6 == '\0') {
    if ((src->Model).len < 0x15) {
      cVar6 = '\0';
    }
    else {
      cVar6 = runtime::runtime_memequal((src->Model).str,"360GPT_S2_V10.1_AGENT",0x15);
    }
    if (cVar6 != '\0') goto LAB_00e63d0b;
  }
  else {
LAB_00e63d0b:
    i = 5000;
    iVar20 = 7000;
  }
  iVar22 = -(iVar8 + -0x1000);
LAB_00e63ebb:
  if (src->MaxTokens != (int *)0x0) {
    iVar22 = *src->MaxTokens;
  }
  if (((src->Model).len < 6) ||
     (cVar6 = runtime::runtime_memequal((src->Model).str,"360GPT",6), cVar6 == '\0')) {
    substr.len = 6;
    substr.str = "360gpt";
    iVar16 = strings::strings_Index(src->Model,substr);
    bVar24 = -1 < iVar16;
  }
  else {
    bVar24 = true;
  }
  if ((bVar24) && (i < iVar8)) {
    sVar28 = strconv::strconv_FormatInt(i,10);
    a0.len = 0x31;
    a0.str = &DAT_011289fa;
    sVar30 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar28);
    mVar36.~r1 = 0x3e9;
    mVar36.~r0 = 400;
    mVar36.~r2 = sVar30;
    return mVar36;
  }
  if (iVar20 < iVar22 + iVar8) {
    sVar28 = strconv::strconv_FormatInt(iVar20,10);
    a0_00.len = 0x56;
    a0_00.str = &DAT_01137d7e;
    sVar30 = (string)runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,sVar28);
    mVar41.~r1 = 0x3e9;
    mVar41.~r0 = 400;
    mVar41.~r2 = sVar30;
    return mVar41;
  }
  psVar1 = src->User;
  if (psVar1 == (string *)0x0) {
    iVar20 = 0;
    pcVar23 = (char *)0x0;
  }
  else {
    pcVar23 = psVar1->str;
    iVar20 = psVar1->len;
  }
  c_04.data = pvStack0000000000000018;
  c_04.tab = prStack0000000000000010;
  sVar31 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_04);
  runtime::runtime_duffzero_00474379(local_230);
  local_1f0 = (src->Model).str;
  local_1e8 = (src->Model).len;
  self_00 = (self->admManageApi).data;
  pPVar2 = ((self->admManageApi).tab)->PreReportUse;
  local_1e0 = iVar8;
  local_1d8 = iVar22;
  local_1b8 = sVar31;
  local_1a8 = pcVar23;
  local_1a0 = iVar20;
  local_200 = sVar30;
  runtime::runtime_duffcopy_004746c2(auStackY_5a8 + 0x80,&local_200);
  vVar4.data = in_stack_fffffffffffffae0;
  vVar4.tab = in_stack_fffffffffffffad8;
  aVar5.Model.str = (char *)in_stack_fffffffffffffaf8._0_8_;
  aVar5.Model.len = in_stack_fffffffffffffaf8._8_8_;
  aVar5.UseTokensReq = in_stack_fffffffffffffaf8._16_8_;
  aVar5.UseTokensRep = in_stack_fffffffffffffaf8._24_8_;
  aVar5.Images = in_stack_fffffffffffffaf8._32_8_;
  aVar5.ImgW = in_stack_fffffffffffffaf8._40_8_;
  aVar5.ImgH = in_stack_fffffffffffffaf8._48_8_;
  aVar5.ReqId.str = (char *)in_stack_fffffffffffffaf8._56_8_;
  aVar5.ReqId.len = in_stack_fffffffffffffaf8._64_8_;
  aVar5.UserId.str = (char *)in_stack_fffffffffffffaf8._72_8_;
  aVar5.UserId.len = in_stack_fffffffffffffaf8._80_8_;
  aVar5.Action.str = (char *)in_stack_fffffffffffffaf8._88_8_;
  aVar5.Action.len = in_stack_fffffffffffffaf8._96_8_;
  aVar5.Quality.str = (char *)in_stack_fffffffffffffaf8._104_8_;
  aVar5.Quality.len = in_stack_fffffffffffffaf8._112_8_;
  aVar5.OrgId = in_stack_fffffffffffffaf8._120_8_;
  aVar5.KeyVal = in_stack_fffffffffffffae8;
  mVar45 = (*pPVar2)(self_00,vVar4,aVar5);
  if (mVar45.~r1.tab != (error_itab *)0x0) {
    psVar17 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         mVar45.~r2);
    mVar40.~r1 = mVar45.~r2;
    mVar40.~r0 = 500;
    mVar40.~r2 = *psVar17;
    return mVar40;
  }
  if (mVar45.~r0.Errno == 0x7598) {
    psVar17 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x3ec);
    mVar39.~r1 = 0x3ec;
    mVar39.~r0 = 0x191;
    mVar39.~r2 = *psVar17;
    return mVar39;
  }
  if (mVar45.~r0.Errno == 0x7597) {
    psVar17 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x3ee);
    mVar38.~r1 = 0x3ee;
    mVar38.~r0 = 0x191;
    mVar38.~r2 = *psVar17;
    return mVar38;
  }
  pvVar10 = runtime::runtime_convT64(mVar45.~r0.Data.Pid);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar10);
  local_370._0_8_ = pvVar12;
  unique0x10001824 = prVar25;
  local_360 = pvVar12;
  prStack_358 = prVar25;
  local_350 = pvVar12;
  prStack_348 = prVar25;
  local_170 = pvVar12;
  prStack_168 = prVar25;
  runtime::runtime_duffzero_00474379(local_198);
  local_360 = &local_170;
  uVar7 = runtime::runtime_fastrand();
  uStack_364 = uVar7;
  if (src->User != (string *)0x0) {
                    /* Unresolved local var: bool ok@[???] */
    mVar47 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_370,*src->User);
    if (mVar47.~r1 != false) {
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"is_vip_qid",10,&bool___Bool_type,0x2212ac8);
    }
  }
  mVar37.~r2 = (string)ZEXT816(0);
  mVar37.~r0 = 200;
  mVar37.~r1 = 0;
  return mVar37;
}

