// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessPrompt  (FUNC-0xe89980, entry 0xe89980)


/* WARNING: Removing unreachable block (ram,0x00e89c33) */
/* WARNING: Removing unreachable block (ram,0x00e8a199) */
/* WARNING: Removing unreachable block (ram,0x00e89de4) */
/* WARNING: Removing unreachable block (ram,0x00e89b56) */
/* WARNING: Removing unreachable block (ram,0x00e89a83) */
/* WARNING: Removing unreachable block (ram,0x00e89d23) */
/* WARNING: Removing unreachable block (ram,0x00e8a00b) */
/* WARNING: Removing unreachable block (ram,0x00e8a262) */
/* WARNING: Removing unreachable block (ram,0x00e89c78) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).doProcessPrompt(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f5618 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_prompt.go:46
   Golang stacktrace signature: func app/internal/router/middleware.(*middleware).doProcessPrompt(8,
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) doProcessPrompt(???)
   ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__doProcessPrompt
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  app_internal_web_service_chat_service_CompletionsParam *paVar1;
  int iVar2;
  unsafe_Pointer pvVar3;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar4;
  string *psVar5;
  void *in_RCX;
  runtime_itab *prVar6;
  uint64 key;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  io_Reader r;
  runtime_iface rVar10;
  undefined1 auVar11 [16];
  string val;
  any v;
  string sVar12;
  any v_00;
  any v_01;
  multireturn_int_int_string_ mVar13;
  multireturn_int_int_string_ mVar14;
  multireturn_int_int_string_ mVar15;
  multireturn_int_int_string_ mVar16;
  multireturn___byte_error_ mVar17;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 local_620 [120];
  undefined1 local_5a8 [216];
  char *local_4d0;
  undefined1 local_4c8 [368];
  uint64 local_358;
  int local_350;
  int local_348;
  int local_340;
  int local_338;
  bytes_Buffer *local_330;
  bytes_Buffer *local_328;
  bytes_Buffer *local_320;
  uint8 *local_318;
  int *local_310;
  interface___ (*local_308) [2];
  char *local_300;
  int local_2f8;
  char *local_2f0;
  app_internal_router_middleware_middleware *local_2e8;
  app_internal_web_service_chat_service_CompletionsParam *local_2e0;
  runtime_itab *local_2d8;
  bytes_Buffer *pbStack_2d0;
  runtime_itab *local_2c8;
  bytes_Buffer *pbStack_2c0;
  char *local_2b8;
  undefined1 local_2b0 [296];
  undefined1 local_188 [40];
  char *local_160;
  undefined8 auStack_158 [42];
  
  uVar8 = 0;
  uVar9 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: []uint8 messagesOuterJson@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       replyNew@[???] */
  while (local_5a8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_2e8 = self;
  iVar2 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar2 + 0x40) == 0) {
    local_348 = 0;
    local_350 = 0;
    local_318 = (uint8 *)0x0;
    peVar7 = extraout_RDI;
  }
  else {
    iVar2 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_2f0 = *(char **)(iVar2 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar2 + 0x40));
    r.data = local_2f0;
    mVar17 = io::io_ReadAll(r);
    peVar7 = mVar17.~r1.tab;
    local_348 = mVar17.~r0.cap;
    local_350 = mVar17.~r0.len;
    local_318 = mVar17.~r0.array;
  }
  local_2f8 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_350,local_348,peVar7);
  local_320 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_320->buf).len = local_350;
  (local_320->buf).cap = local_348;
  (local_320->buf).array = local_318;
  rVar10.data = local_320;
  rVar10.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar10);
  if (rVar10.tab == (runtime_itab *)0x0) {
    local_2d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2d0 = local_320;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2d8);
    prVar6 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2c0 = local_320;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2c8);
    prVar6 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_2f8 + 0x40) = prVar6;
  *(unsafe_Pointer *)(local_2f8 + 0x48) = pvVar3;
  local_2e0 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
                    /* Unresolved local var: error err@[???] */
  auVar11 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsParam___Pointer_type,
                       local_2e0);
  if (auVar11._0_8_ != 0) {
    auVar11 = (**(code **)(auVar11._0_8_ + 0x18))(auVar11._8_8_);
    local_338 = auVar11._8_8_;
    local_2f0 = auVar11._0_8_;
    auVar11 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_340 = auVar11._8_8_;
    local_300 = auVar11._0_8_;
    local_308 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar12.len = local_338;
    sVar12.str = local_2f0;
    pvVar3 = runtime::runtime_convTstring(sVar12);
    (*local_308)[0].tab = (interface____itab *)&string___String_type;
    (*local_308)[0].data = pvVar3;
    val.len = local_340;
    val.str = local_300;
    pvVar3 = runtime::runtime_convTstring(val);
    (*local_308)[1].tab = (interface____itab *)&string___String_type;
    (*local_308)[1].data = pvVar3;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_308;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar13.~r1 = 0x3e9;
    mVar13.~r0 = 400;
    mVar13.~r2.len = 0x24;
    mVar13.~r2.str = (uint8 *)s__011199dc;
    return mVar13;
  }
  local_2f8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_328 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_328->buf).len = local_350;
  (local_328->buf).cap = local_348;
  (local_328->buf).array = local_318;
  i.data = local_328;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar10.tab == (runtime_itab *)0x0) {
    local_2d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2d0 = local_328;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2d8);
    prVar6 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2c0 = local_328;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2c8);
    prVar6 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_2f8 + 0x40) = prVar6;
  *(unsafe_Pointer *)(local_2f8 + 0x48) = pvVar3;
  pvVar3 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                      local_2e0);
  v.data = pvVar3;
  v.tab = (interface____itab *)
          &app/internal/web/service/chat_service::
           app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar17 = encoding/json::encoding_json_Marshal(v);
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar17.~r0.array,mVar17.~r0.len)
  ;
  pvVar3 = runtime::runtime_convTstring(sVar12);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"original_params",0xf,&string___String_type,pvVar3);
  local_160 = (char *)uVar8;
  auStack_158[0] = uVar9;
  runtime::runtime_duffzero_00474334(local_188);
  local_310 = &(local_2e0->Model).len;
  runtime::runtime_duffcopy_0047461a(local_620,local_310);
  pmVar4 = app_internal_router_middleware___middleware__updateParamByPrompt(local_2e8);
  local_160 = local_4d0;
  runtime::runtime_duffcopy_0047461a(auStack_158,local_4c8);
  local_2b8 = local_160;
  runtime::runtime_duffcopy_0047461a(local_2b0,auStack_158);
  paVar1 = local_2e0;
  if (pmVar4 == (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0
     ) {
    (local_2e0->Model).str = local_2b8;
    runtime::runtime_duffcopy_0047461a(local_310,local_2b0);
    pvVar3 = runtime::runtime_convTstring(paVar1->Model);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"request_model",0xd,&string___String_type,pvVar3);
    pvVar3 = runtime::runtime_convTslice((__byte)local_2e0->Messages);
    v_00.data = pvVar3;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
    ;
    mVar17 = encoding/json::encoding_json_Marshal(v_00);
    sVar12 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar17.~r0.array,mVar17.~r0.len);
    pvVar3 = runtime::runtime_convTstring(sVar12);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,&DAT_010fbddf,0xe,&string___String_type,pvVar3);
    pvVar3 = runtime::runtime_convT
                       (&app/internal/web/service/chat_service::
                         app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                        local_2e0);
    v_01.data = pvVar3;
    v_01.tab = (interface____itab *)
               &app/internal/web/service/chat_service::
                app_internal_web_service_chat_service_CompletionsParam___Struct_type;
    mVar17 = encoding/json::encoding_json_Marshal(v_01);
    local_348 = mVar17.~r0.cap;
    local_350 = mVar17.~r0.len;
    local_318 = mVar17.~r0.array;
    local_2f8 = (*(code *)prStack0000000000000010[10].inter)
                          (pvStack0000000000000018,local_350,local_348,mVar17.~r1.tab,
                           mVar17.~r1.data);
    local_330 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
    (local_330->buf).len = local_350;
    (local_330->buf).cap = local_348;
    (local_330->buf).array = local_318;
    i_00.data = local_330;
    i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
    if (rVar10.tab == (runtime_itab *)0x0) {
      local_2d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      pbStack_2d0 = local_330;
      pvVar3 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2d8);
      prVar6 = &io::io_nopCloser__implements__io_ReadCloser__itab;
    }
    else {
      local_2c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      pbStack_2c0 = local_330;
      pvVar3 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2c8);
      prVar6 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
    }
    *(runtime_itab **)(local_2f8 + 0x40) = prVar6;
    *(unsafe_Pointer *)(local_2f8 + 0x48) = pvVar3;
    mVar16.~r2 = (string)ZEXT816(0);
    mVar16.~r0 = 200;
    mVar16.~r1 = 0;
    return mVar16;
  }
  if (((key == 0x2790) || (key == 0x2780)) || (key == 0x2781)) {
    psVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key);
    mVar14.~r1 = 0x3e9;
    mVar14.~r0 = 400;
    mVar14.~r2 = *psVar5;
    return mVar14;
  }
  local_358 = key;
  psVar5 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,key)
  ;
  mVar15.~r1 = local_358;
  mVar15.~r0 = 500;
  mVar15.~r2 = *psVar5;
  return mVar15;
}

