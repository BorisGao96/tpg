// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessRetrieval  (FUNC-0xe8eea0, entry 0xe8eea0)


/* WARNING: Removing unreachable block (ram,0x00e8f153) */
/* WARNING: Removing unreachable block (ram,0x00e8f640) */
/* WARNING: Removing unreachable block (ram,0x00e8f325) */
/* WARNING: Removing unreachable block (ram,0x00e8efa3) */
/* WARNING: Removing unreachable block (ram,0x00e8f076) */
/* WARNING: Removing unreachable block (ram,0x00e8f557) */
/* WARNING: Removing unreachable block (ram,0x00e8f702) */
/* WARNING: Removing unreachable block (ram,0x00e8f198) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).doProcessRetrieval(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f5820 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_retrieval.go:48
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).doProcessRetrieval(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   doProcessRetrieval(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__doProcessRetrieval
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *paVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  app_internal_web_service_chat_service_CompletionsParam *paVar3;
  int iVar4;
  unsafe_Pointer pvVar5;
  int extraout_RAX;
  interface___ (*paiVar6) [1];
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar7;
  string *psVar8;
  void *in_RCX;
  runtime_itab *prVar9;
  uint64 key;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  io_Reader r;
  runtime_iface rVar13;
  undefined1 auVar14 [16];
  string val;
  string val_00;
  any v;
  __byte data;
  multireturn_int_int_string_ mVar15;
  multireturn_int_int_string_ mVar16;
  multireturn_int_int_string_ mVar17;
  multireturn_int_int_string_ mVar18;
  multireturn___byte_error_ mVar19;
  any v_00;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *local_a38;
  undefined1 local_a30 [120];
  undefined1 local_9b8 [216];
  char *local_8e0;
  undefined1 local_8d8 [360];
  undefined8 local_770;
  int local_768;
  uint64 local_760;
  int local_758;
  int local_750;
  int local_748;
  int local_740;
  bytes_Buffer *local_738;
  bytes_Buffer *local_730;
  int local_728;
  uint8 *local_720;
  int *local_718;
  interface___ (*local_710) [2];
  char *local_708;
  int local_700;
  char *local_6f8;
  app_internal_router_middleware_middleware *local_6f0;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *local_6e8
  ;
  app_internal_web_service_chat_service_CompletionsParam *local_6e0;
  runtime_itab *local_6d8;
  bytes_Buffer *pbStack_6d0;
  runtime_itab *local_6c8;
  bytes_Buffer *pbStack_6c0;
  char *local_6b8;
  undefined1 local_6b0 [296];
  undefined1 local_588 [40];
  char *local_560;
  undefined8 auStack_558 [42];
  undefined1 local_408 [312];
  int local_2d0;
  undefined8 local_2c8;
  int local_2c0;
  undefined1 local_208 [512];
  
  uVar11 = 0;
  uVar12 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       replyNew@[???] */
  while (local_9b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_6f0 = self;
  iVar4 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar4 + 0x40) == 0) {
    local_750 = 0;
    local_758 = 0;
    local_720 = (uint8 *)0x0;
    peVar10 = extraout_RDI;
  }
  else {
    iVar4 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_6f8 = *(char **)(iVar4 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar4 + 0x40));
    r.data = local_6f8;
    mVar19 = io::io_ReadAll(r);
    peVar10 = mVar19.~r1.tab;
    local_750 = mVar19.~r0.cap;
    local_758 = mVar19.~r0.len;
    local_720 = mVar19.~r0.array;
  }
  local_700 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_758,local_750,peVar10);
  local_730 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_730->buf).len = local_758;
  (local_730->buf).cap = local_750;
  (local_730->buf).array = local_720;
  rVar13.data = local_730;
  rVar13.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar13 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar13);
  if (rVar13.tab == (runtime_itab *)0x0) {
    local_6d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_6d0 = local_730;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_6d8);
    prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_6c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_6c0 = local_730;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_6c8);
    prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_700 + 0x40) = prVar9;
  *(unsafe_Pointer *)(local_700 + 0x48) = pvVar5;
  local_6e0 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
                    /* Unresolved local var: error err@[???] */
  auVar14 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsParam___Pointer_type,
                       local_6e0);
  if (auVar14._0_8_ != 0) {
    auVar14 = (**(code **)(auVar14._0_8_ + 0x18))(auVar14._8_8_);
    local_740 = auVar14._8_8_;
    local_6f8 = auVar14._0_8_;
    auVar14 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_748 = auVar14._8_8_;
    local_708 = auVar14._0_8_;
    local_710 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.len = local_740;
    val.str = local_6f8;
    pvVar5 = runtime::runtime_convTstring(val);
    (*local_710)[0].tab = (interface____itab *)&string___String_type;
    (*local_710)[0].data = pvVar5;
    val_00.len = local_748;
    val_00.str = local_708;
    pvVar5 = runtime::runtime_convTstring(val_00);
    (*local_710)[1].tab = (interface____itab *)&string___String_type;
    (*local_710)[1].data = pvVar5;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_710;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar15.~r1 = 0x3e9;
    mVar15.~r0 = 400;
    mVar15.~r2.len = 0x24;
    mVar15.~r2.str = (uint8 *)s__011199dc;
    return mVar15;
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,&local_a38);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: encoding/json.RawMessage tools@[???] */
    if (local_2d0 != 0) {
      local_728 = local_2d0;
      local_770 = local_2c8;
      local_768 = local_2c0;
                    /* Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       * &tmpTools@[???] */
      local_6e8 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct___Slice_type
                              .Type);
      local_6e8->array =
           (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
           &runtime_zerobase;
      data.len = local_770;
      data.array = (uint8 *)local_728;
      data.cap = local_768;
      v_00.data = local_6e8;
      v_00.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  ___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct___Pointer_type
      ;
      encoding/json::encoding_json_Unmarshal(data,v_00);
      if (local_6e8->len != 0) {
        iVar1 = local_6e8->cap;
        paVar2 = local_6e8->array;
        (local_6e0->Tools).len = local_6e8->len;
        (local_6e0->Tools).cap = iVar1;
        (local_6e0->Tools).array = paVar2;
      }
    }
  }
  else {
    paiVar6 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar6)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar6)[0].data = &gostr_tools_config_read_fail_;
    c_00.data = pvStack0000000000000018;
    c_00.tab = prStack0000000000000010;
    args_00.len = 1;
    args_00.array = (interface___ *)paiVar6;
    args_00.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args_00);
  }
  paVar3 = local_6e0;
  local_560 = (char *)uVar11;
  auStack_558[0] = uVar12;
  runtime::runtime_duffzero_00474334(local_588);
  local_a38 = (paVar3->Model).str;
  local_718 = &(paVar3->Model).len;
  runtime::runtime_duffcopy_0047461a(local_a30,local_718);
  pmVar7 = app_internal_router_middleware___middleware__updateParamByRetrieval(local_6f0);
  local_560 = local_8e0;
  runtime::runtime_duffcopy_0047461a(auStack_558,local_8d8);
  local_6b8 = local_560;
  runtime::runtime_duffcopy_0047461a(local_6b0,auStack_558);
  paVar3 = local_6e0;
  if (pmVar7 == (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0
     ) {
    (local_6e0->Model).str = local_6b8;
    runtime::runtime_duffcopy_0047461a(local_718,local_6b0);
    pvVar5 = runtime::runtime_convT
                       (&app/internal/web/service/chat_service::
                         app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                        paVar3);
    v.data = pvVar5;
    v.tab = (interface____itab *)
            &app/internal/web/service/chat_service::
             app_internal_web_service_chat_service_CompletionsParam___Struct_type;
    mVar19 = encoding/json::encoding_json_Marshal(v);
    local_750 = mVar19.~r0.cap;
    local_758 = mVar19.~r0.len;
    local_720 = mVar19.~r0.array;
    local_700 = (*(code *)prStack0000000000000010[10].inter)
                          (pvStack0000000000000018,local_758,local_750,mVar19.~r1.tab,
                           mVar19.~r1.data);
    local_738 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
    (local_738->buf).len = local_758;
    (local_738->buf).cap = local_750;
    (local_738->buf).array = local_720;
    i.data = local_738;
    i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    rVar13 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
    if (rVar13.tab == (runtime_itab *)0x0) {
      local_6d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      pbStack_6d0 = local_738;
      pvVar5 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_6d8);
      prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
    }
    else {
      local_6c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      pbStack_6c0 = local_738;
      pvVar5 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_6c8);
      prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
    }
    *(runtime_itab **)(local_700 + 0x40) = prVar9;
    *(unsafe_Pointer *)(local_700 + 0x48) = pvVar5;
    mVar18.~r2 = (string)ZEXT816(0);
    mVar18.~r0 = 200;
    mVar18.~r1 = 0;
    return mVar18;
  }
  if ((((key == 0x2786) || (key == 0x2785)) || (key == 0x2787)) ||
     (((key == 0x2778 || (key == 0x27a9)) || ((key == 0x27aa || (key == 0x2779)))))) {
    psVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key);
    mVar16.~r1 = 0x3e9;
    mVar16.~r0 = 400;
    mVar16.~r2 = *psVar8;
    return mVar16;
  }
  local_760 = key;
  psVar8 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,key)
  ;
  mVar17.~r1 = local_760;
  mVar17.~r0 = 500;
  mVar17.~r2 = *psVar8;
  return mVar17;
}

