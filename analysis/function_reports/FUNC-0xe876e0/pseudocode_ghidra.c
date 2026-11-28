// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessBrowser  (FUNC-0xe876e0, entry 0xe876e0)


/* WARNING: Removing unreachable block (ram,0x00e87993) */
/* WARNING: Removing unreachable block (ram,0x00e87de4) */
/* WARNING: Removing unreachable block (ram,0x00e87b44) */
/* WARNING: Removing unreachable block (ram,0x00e878b6) */
/* WARNING: Removing unreachable block (ram,0x00e877e3) */
/* WARNING: Removing unreachable block (ram,0x00e87a83) */
/* WARNING: Removing unreachable block (ram,0x00e87d02) */
/* WARNING: Removing unreachable block (ram,0x00e87ea5) */
/* WARNING: Removing unreachable block (ram,0x00e879d8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).doProcessBrowser(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f5378 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_browser.go:46
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).doProcessBrowser(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) doProcessBrowser(???)
   ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__doProcessBrowser
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  app_internal_web_service_chat_service_CompletionsParam *v;
  int iVar1;
  unsafe_Pointer pvVar2;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar3;
  string *psVar4;
  void *in_RCX;
  runtime_itab *prVar5;
  uint64 key;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  io_Reader r;
  runtime_iface rVar9;
  undefined1 auVar10 [16];
  string val;
  string val_00;
  any v_00;
  multireturn_int_int_string_ mVar11;
  multireturn_int_int_string_ mVar12;
  multireturn_int_int_string_ mVar13;
  multireturn_int_int_string_ mVar14;
  multireturn___byte_error_ mVar15;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 local_618 [120];
  undefined1 local_5a0 [216];
  char *local_4c8;
  undefined1 local_4c0 [360];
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
  
  uVar7 = 0;
  uVar8 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       replyNew@[???] */
  while (local_5a0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_2e8 = self;
  iVar1 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar1 + 0x40) == 0) {
    local_348 = 0;
    local_350 = 0;
    local_318 = (uint8 *)0x0;
    peVar6 = extraout_RDI;
  }
  else {
    iVar1 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_2f0 = *(char **)(iVar1 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar1 + 0x40));
    r.data = local_2f0;
    mVar15 = io::io_ReadAll(r);
    peVar6 = mVar15.~r1.tab;
    local_348 = mVar15.~r0.cap;
    local_350 = mVar15.~r0.len;
    local_318 = mVar15.~r0.array;
  }
  local_2f8 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_350,local_348,peVar6);
  local_320 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_320->buf).len = local_350;
  (local_320->buf).cap = local_348;
  (local_320->buf).array = local_318;
  rVar9.data = local_320;
  rVar9.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar9 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar9);
  if (rVar9.tab == (runtime_itab *)0x0) {
    local_2d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2d0 = local_320;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2d8);
    prVar5 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2c0 = local_320;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2c8);
    prVar5 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_2f8 + 0x40) = prVar5;
  *(unsafe_Pointer *)(local_2f8 + 0x48) = pvVar2;
  local_2e0 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
                    /* Unresolved local var: error err@[???] */
  auVar10 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/chat_service::
                        _app_internal_web_service_chat_service_CompletionsParam___Pointer_type,
                       local_2e0);
  if (auVar10._0_8_ != 0) {
    auVar10 = (**(code **)(auVar10._0_8_ + 0x18))(auVar10._8_8_);
    local_338 = auVar10._8_8_;
    local_2f0 = auVar10._0_8_;
    auVar10 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_340 = auVar10._8_8_;
    local_300 = auVar10._0_8_;
    local_308 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.len = local_338;
    val.str = local_2f0;
    pvVar2 = runtime::runtime_convTstring(val);
    (*local_308)[0].tab = (interface____itab *)&string___String_type;
    (*local_308)[0].data = pvVar2;
    val_00.len = local_340;
    val_00.str = local_300;
    pvVar2 = runtime::runtime_convTstring(val_00);
    (*local_308)[1].tab = (interface____itab *)&string___String_type;
    (*local_308)[1].data = pvVar2;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_308;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar11.~r1 = 0x3e9;
    mVar11.~r0 = 400;
    mVar11.~r2.len = 0x24;
    mVar11.~r2.str = (uint8 *)s__011199dc;
    return mVar11;
  }
  local_2f8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_328 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_328->buf).len = local_350;
  (local_328->buf).cap = local_348;
  (local_328->buf).array = local_318;
  i.data = local_328;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar9 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar9.tab == (runtime_itab *)0x0) {
    local_2d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2d0 = local_328;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2d8);
    prVar5 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2c0 = local_328;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2c8);
    prVar5 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_2f8 + 0x40) = prVar5;
  *(unsafe_Pointer *)(local_2f8 + 0x48) = pvVar2;
  local_160 = (char *)uVar7;
  auStack_158[0] = uVar8;
  runtime::runtime_duffzero_00474334(local_188);
  local_310 = &(local_2e0->Model).len;
  runtime::runtime_duffcopy_0047461a(local_618,local_310);
  pmVar3 = app_internal_router_middleware___middleware__updateParamByBrowser(local_2e8);
  local_160 = local_4c8;
  runtime::runtime_duffcopy_0047461a(auStack_158,local_4c0);
  local_2b8 = local_160;
  runtime::runtime_duffcopy_0047461a(local_2b0,auStack_158);
  v = local_2e0;
  if (pmVar3 != (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0
     ) {
    if (key == 0x277c) {
      psVar4 = runtime::runtime_mapaccess1_fast64
                         (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                          0x277c);
      mVar12.~r1 = 0x3e9;
      mVar12.~r0 = 400;
      mVar12.~r2 = *psVar4;
      return mVar12;
    }
    local_358 = key;
    psVar4 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key);
    mVar13.~r1 = local_358;
    mVar13.~r0 = 500;
    mVar13.~r2 = *psVar4;
    return mVar13;
  }
  (local_2e0->Model).str = local_2b8;
  runtime::runtime_duffcopy_0047461a(local_310,local_2b0);
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,v);
  v_00.data = pvVar2;
  v_00.tab = (interface____itab *)
             &app/internal/web/service/chat_service::
              app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar15 = encoding/json::encoding_json_Marshal(v_00);
  local_348 = mVar15.~r0.cap;
  local_350 = mVar15.~r0.len;
  local_318 = mVar15.~r0.array;
  local_2f8 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_350,local_348,mVar15.~r1.tab,mVar15.~r1.data)
  ;
  local_330 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_330->buf).len = local_350;
  (local_330->buf).cap = local_348;
  (local_330->buf).array = local_318;
  i_00.data = local_330;
  i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar9 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
  if (rVar9.tab == (runtime_itab *)0x0) {
    local_2d8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2d0 = local_330;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_2d8);
    prVar5 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_2c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_2c0 = local_330;
    pvVar2 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_2c8);
    prVar5 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_2f8 + 0x40) = prVar5;
  *(unsafe_Pointer *)(local_2f8 + 0x48) = pvVar2;
  mVar14.~r2 = (string)ZEXT816(0);
  mVar14.~r0 = 200;
  mVar14.~r1 = 0;
  return mVar14;
}

