// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doModelRedirectForEvaluate  (FUNC-0xe5e2c0, entry 0xe5e2c0)


/* WARNING: Removing unreachable block (ram,0x00e5e6d5) */
/* WARNING: Removing unreachable block (ram,0x00e5e560) */
/* WARNING: Removing unreachable block (ram,0x00e5e8c7) */
/* WARNING: Removing unreachable block (ram,0x00e5e496) */
/* WARNING: Removing unreachable block (ram,0x00e5e3c3) */
/* WARNING: Removing unreachable block (ram,0x00e5e882) */
/* WARNING: Removing unreachable block (ram,0x00e5e506) */
/* WARNING: Removing unreachable block (ram,0x00e5e62b) */
/* WARNING: Removing unreachable block (ram,0x00e5e796) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).doModelRedirectForEvaluate(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f2778 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_model_redirect.go:109
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).doModelRedirectForEvaluate(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   doModelRedirectForEvaluate(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__doModelRedirectForEvaluate
          (app_internal_router_middleware_middleware *self)

{
  char *pcVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  net_http_Request *pnVar3;
  unsafe_Pointer pvVar4;
  int extraout_RAX;
  string *psVar5;
  void *in_RCX;
  runtime_itab *prVar6;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  io_Reader r;
  runtime_iface rVar7;
  error eVar8;
  any v;
  string sVar9;
  string val;
  multireturn_int_int_string_ mVar10;
  multireturn_int_int_string_ mVar11;
  multireturn_int_int_string_ mVar12;
  multireturn_string_error_int_ mVar13;
  multireturn___byte_error_ mVar14;
  string sVar15;
  runtime_iface i;
  __interface___ args;
  multireturn_unsafe_Pointer_bool_ mVar16;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_718 [128];
  interface___ in_stack_fffffffffffff968;
  undefined1 local_618 [384];
  uint64 local_498;
  int local_490;
  int local_488;
  int local_480;
  int local_478;
  bytes_Buffer *local_470;
  bytes_Buffer *local_468;
  uint8 *local_460;
  char *local_458;
  app_internal_router_middleware_middleware *local_450;
  interface___ (*local_448) [2];
  char *local_440;
  net_http_Request *local_438;
  app_internal_web_service_chat_service_CompletionsEvalParam *local_430;
  runtime_itab *local_428;
  bytes_Buffer *pbStack_420;
  runtime_itab *local_418;
  bytes_Buffer *pbStack_410;
  undefined1 local_408 [88];
  runtime_hmap *local_3b0;
  undefined1 local_208 [512];
  
  pvStack0000000000000018 = in_RCX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvalParam * &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string modelNew@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_618 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_450 = self;
  pnVar3 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  if ((pnVar3->Body).tab == (io_ReadCloser_itab *)0x0) {
    local_488 = 0;
    local_490 = 0;
    local_460 = (uint8 *)0x0;
  }
  else {
    pnVar3 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
    local_458 = (pnVar3->Body).data;
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,(runtime_itab *)(pnVar3->Body).tab);
    r.data = local_458;
    mVar14 = io::io_ReadAll(r);
    local_488 = mVar14.~r0.cap;
    local_490 = mVar14.~r0.len;
    local_460 = mVar14.~r0.array;
  }
  local_438 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  local_468 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_468->buf).len = local_490;
  (local_468->buf).cap = local_488;
  (local_468->buf).array = local_460;
  rVar7.data = local_468;
  rVar7.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar7 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar7);
  if (rVar7.tab == (runtime_itab *)0x0) {
    local_428 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_420 = local_468;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_428);
    prVar6 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_418 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_410 = local_468;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_418);
    prVar6 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  (local_438->Body).tab = (io_ReadCloser_itab *)prVar6;
  (local_438->Body).data = pvVar4;
  local_430 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsEvalParam___Struct_type.
                          Type);
                    /* Unresolved local var: error err@[???] */
  eVar8 = (*pvStack0000000000000010->ShouldBindJSON)
                    (pvStack0000000000000018,in_stack_fffffffffffff968);
  if (eVar8.tab != (error_itab *)0x0) {
    sVar9 = (*(eVar8.tab)->Error)(eVar8.data);
    local_478 = sVar9.len;
    local_458 = sVar9.str;
    sVar9 = (*pvStack0000000000000010->Mid)(pvStack0000000000000018);
    local_480 = sVar9.len;
    local_440 = sVar9.str;
    local_448 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar9.len = local_478;
    sVar9.str = local_458;
    pvVar4 = runtime::runtime_convTstring(sVar9);
    (*local_448)[0].tab = (interface____itab *)&string___String_type;
    (*local_448)[0].data = pvVar4;
    val.len = local_480;
    val.str = local_440;
    pvVar4 = runtime::runtime_convTstring(val);
    (*local_448)[1].tab = (interface____itab *)&string___String_type;
    (*local_448)[1].data = pvVar4;
    c.data = pvStack0000000000000018;
    c.tab = (runtime_itab *)pvStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_448;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar12.~r1 = 0x3e9;
    mVar12.~r0 = 400;
    mVar12.~r2.len = 0x24;
    mVar12.~r2.str = (uint8 *)s__011199dc;
    return mVar12;
  }
  (local_430->Model).len = 10;
  (local_430->Model).str = "360gpt-pro";
  vVar2.data = pvStack0000000000000018;
  vVar2.tab = pvStack0000000000000010;
  sVar15.len = 10;
  sVar15.str = "360gpt-pro";
  mVar13 = app_internal_router_middleware___middleware__getModelRedirect(local_450,vVar2,sVar15);
  local_498 = mVar13.~r2;
  if (mVar13.~r1.tab != (error_itab *)0x0) {
    psVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        local_498);
    mVar11.~r1 = local_498;
    mVar11.~r0 = 500;
    mVar11.~r2 = *psVar5;
    return mVar11;
  }
  (local_430->Model).len = mVar13.~r0.len;
  (local_430->Model).str = mVar13.~r0.str;
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_718 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string]string aliasMap@[???] */
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: string val@[???] */
    mVar16 = runtime::runtime_mapaccess2_faststr
                       (&map_string_string___Map_type,local_3b0,local_430->Model);
    if (mVar16.~r1 != false) {
      pcVar1 = *(char **)mVar16.~r0;
      (local_430->Model).len = *(int *)((int)mVar16.~r0 + 8);
      (local_430->Model).str = pcVar1;
    }
  }
  pvVar4 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsEvalParam___Struct_type.Type
                      ,local_430);
  v.data = pvVar4;
  v.tab = (interface____itab *)
          &app/internal/web/service/chat_service::
           app_internal_web_service_chat_service_CompletionsEvalParam___Struct_type;
  mVar14 = encoding/json::encoding_json_Marshal(v);
  local_488 = mVar14.~r0.cap;
  local_490 = mVar14.~r0.len;
  local_460 = mVar14.~r0.array;
  local_438 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  local_470 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_470->buf).len = local_490;
  (local_470->buf).cap = local_488;
  (local_470->buf).array = local_460;
  i.data = local_470;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar7 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar7.tab == (runtime_itab *)0x0) {
    local_428 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_420 = local_470;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_428);
    prVar6 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_418 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_410 = local_470;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_418);
    prVar6 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  (local_438->Body).tab = (io_ReadCloser_itab *)prVar6;
  (local_438->Body).data = pvVar4;
  mVar10.~r2 = (string)ZEXT816(0);
  mVar10.~r0 = 200;
  mVar10.~r1 = 0;
  return mVar10;
}

