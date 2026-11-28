// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doModelRedirect  (FUNC-0xe5d680, entry 0xe5d680)


/* WARNING: Removing unreachable block (ram,0x00e5daec) */
/* WARNING: Removing unreachable block (ram,0x00e5dd35) */
/* WARNING: Removing unreachable block (ram,0x00e5dbc6) */
/* WARNING: Removing unreachable block (ram,0x00e5d9c6) */
/* WARNING: Removing unreachable block (ram,0x00e5d856) */
/* WARNING: Removing unreachable block (ram,0x00e5d783) */
/* WARNING: Removing unreachable block (ram,0x00e5d905) */
/* WARNING: Removing unreachable block (ram,0x00e5df17) */
/* WARNING: Removing unreachable block (ram,0x00e5dc8b) */
/* WARNING: Removing unreachable block (ram,0x00e5ddf6) */
/* WARNING: Removing unreachable block (ram,0x00e5db31) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).doModelRedirect(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f2670 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_model_redirect.go:39
   Golang stacktrace signature: func app/internal/router/middleware.(*middleware).doModelRedirect(8,
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) doModelRedirect(???)
   ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__doModelRedirect
          (app_internal_router_middleware_middleware *self)

{
  int *piVar1;
  char *pcVar2;
  internal_abi_Type *piVar3;
  undefined8 *puVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar5;
  bool bVar6;
  net_http_Request *pnVar7;
  unsafe_Pointer pvVar8;
  int extraout_RAX;
  string *psVar9;
  int iVar10;
  void *in_RCX;
  runtime_itab *prVar11;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *paVar12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  io_Reader r;
  runtime_iface rVar13;
  error eVar14;
  string sVar15;
  string val;
  any v;
  multireturn_int_int_string_ mVar16;
  multireturn_int_int_string_ mVar17;
  multireturn_int_int_string_ mVar18;
  multireturn_string_error_int_ mVar19;
  multireturn___byte_error_ mVar20;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  multireturn_unsafe_Pointer_bool_ mVar21;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_750 [128];
  string in_stack_fffffffffffff930;
  interface___ in_stack_fffffffffffff940;
  undefined1 local_650 [384];
  uint64 local_4d0;
  int local_4c8;
  int local_4c0;
  int local_4b8;
  int local_4b0;
  bytes_Buffer *local_4a8;
  bytes_Buffer *local_4a0;
  bytes_Buffer *local_498;
  uint8 *local_490;
  interface___ (*local_488) [2];
  char *local_480;
  net_http_Request *local_478;
  char *local_470;
  app_internal_router_middleware_middleware *local_468;
  app_internal_web_service_chat_service_CompletionsParam *local_460;
  runtime_itab *local_458;
  bytes_Buffer *pbStack_450;
  runtime_itab *local_448;
  bytes_Buffer *pbStack_440;
  int *local_438;
  int iStack_430;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct
  *local_428;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_WebSearchStruct
  *paStack_420;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_RetrievalStruct
  *local_418;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_BrowserStruct
  *paStack_410;
  undefined1 local_408 [88];
  runtime_hmap *local_3b0;
  undefined1 local_208 [512];
  
  pvStack0000000000000018 = in_RCX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string modelNew@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_650 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_468 = self;
  pnVar7 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  if ((pnVar7->Body).tab == (io_ReadCloser_itab *)0x0) {
    local_4c0 = 0;
    local_4c8 = 0;
    local_490 = (uint8 *)0x0;
  }
  else {
    pnVar7 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
    local_470 = (pnVar7->Body).data;
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,(runtime_itab *)(pnVar7->Body).tab);
    r.data = local_470;
    mVar20 = io::io_ReadAll(r);
    local_4c0 = mVar20.~r0.cap;
    local_4c8 = mVar20.~r0.len;
    local_490 = mVar20.~r0.array;
  }
  local_478 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  local_498 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_498->buf).len = local_4c8;
  (local_498->buf).cap = local_4c0;
  (local_498->buf).array = local_490;
  rVar13.data = local_498;
  rVar13.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar13 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar13);
  if (rVar13.tab == (runtime_itab *)0x0) {
    local_458 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_450 = local_498;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_458);
    prVar11 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_448 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_440 = local_498;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_448);
    prVar11 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  (local_478->Body).tab = (io_ReadCloser_itab *)prVar11;
  (local_478->Body).data = pvVar8;
  local_460 = runtime::runtime_newobject
                        (&app/internal/web/service/chat_service::
                          app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type)
  ;
                    /* Unresolved local var: error err@[???] */
  eVar14 = (*pvStack0000000000000010->ShouldBindJSON)
                     (pvStack0000000000000018,(interface___)in_stack_fffffffffffff930);
  if (eVar14.tab != (error_itab *)0x0) {
    sVar15 = (*(eVar14.tab)->Error)(eVar14.data);
    local_4b0 = sVar15.len;
    local_470 = sVar15.str;
    sVar15 = (*pvStack0000000000000010->Mid)(pvStack0000000000000018);
    local_4b8 = sVar15.len;
    local_480 = sVar15.str;
    local_488 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar15.len = local_4b0;
    sVar15.str = local_470;
    pvVar8 = runtime::runtime_convTstring(sVar15);
    (*local_488)[0].tab = (interface____itab *)&string___String_type;
    (*local_488)[0].data = pvVar8;
    val.len = local_4b8;
    val.str = local_480;
    pvVar8 = runtime::runtime_convTstring(val);
    (*local_488)[1].tab = (interface____itab *)&string___String_type;
    (*local_488)[1].data = pvVar8;
    c.data = pvStack0000000000000018;
    c.tab = (runtime_itab *)pvStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_488;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar16.~r1 = 0x3e9;
    mVar16.~r0 = 400;
    mVar16.~r2.len = 0x24;
    mVar16.~r2.str = (uint8 *)s__011199dc;
    return mVar16;
  }
  local_478 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  local_4a0 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_4a0->buf).len = local_4c8;
  (local_4a0->buf).cap = local_4c0;
  (local_4a0->buf).array = local_490;
  i.data = local_4a0;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar13 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar13.tab == (runtime_itab *)0x0) {
    local_458 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_450 = local_4a0;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_458);
    prVar11 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_448 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_440 = local_4a0;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_448);
    prVar11 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  (local_478->Body).tab = (io_ReadCloser_itab *)prVar11;
  (local_478->Body).data = pvVar8;
  runtime::runtime_convTstring(local_460->Model);
  (*pvStack0000000000000010->Set)
            (pvStack0000000000000018,in_stack_fffffffffffff930,in_stack_fffffffffffff940);
  if ((((local_460->Model).len == 10) &&
      (piVar1 = (int *)(local_460->Model).str, *piVar1 == 0x702d747067303633)) &&
     ((short)piVar1[1] == 0x6f72)) {
                    /* Unresolved local var: bool existToolsFunction@[???]
                       Unresolved local var: bool toolChoiceIsNone@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       val@[???] */
    paVar12 = (local_460->Tools).array;
    bVar6 = false;
    for (iVar10 = 0; iVar10 < (local_460->Tools).len; iVar10 = iVar10 + 1) {
      local_438 = (int *)(paVar12->Type).str;
      iStack_430 = (paVar12->Type).len;
      local_428 = paVar12->Function;
      paStack_420 = paVar12->WebSearch;
      local_418 = paVar12->Retrieval;
      paStack_410 = paVar12->Browser;
      if ((iStack_430 == 8) && (*local_438 == 0x6e6f6974636e7566)) {
        bVar6 = true;
      }
      paVar12 = paVar12 + 1;
    }
                    /* Unresolved local var: string tmp@[???] */
    if ((bVar6) &&
       (((piVar3 = (internal_abi_Type *)(local_460->ToolChoice).tab,
         piVar3 == (internal_abi_Type *)0x0 || (piVar3->Hash != 0x778cdb8)) ||
        ((piVar3 != &string___String_type ||
         ((puVar4 = (local_460->ToolChoice).data, puVar4[1] != 4 ||
          (*(sdword *)*puVar4 != 0x656e6f6e)))))))) {
      (local_460->Model).len = 0x16;
      (local_460->Model).str = "360gpt-turbo-32k-agent";
    }
  }
  vVar5.data = pvStack0000000000000018;
  vVar5.tab = pvStack0000000000000010;
  mVar19 = app_internal_router_middleware___middleware__getModelRedirect
                     (local_468,vVar5,local_460->Model);
  local_4d0 = mVar19.~r2;
  if (mVar19.~r1.tab != (error_itab *)0x0) {
    psVar9 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        local_4d0);
    mVar18.~r1 = local_4d0;
    mVar18.~r0 = 500;
    mVar18.~r2 = *psVar9;
    return mVar18;
  }
  (local_460->Model).len = mVar19.~r0.len;
  (local_460->Model).str = mVar19.~r0.str;
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_750 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string]string aliasMap@[???] */
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: string val@[???] */
    mVar21 = runtime::runtime_mapaccess2_faststr
                       (&map_string_string___Map_type,local_3b0,local_460->Model);
    if (mVar21.~r1 != false) {
      pcVar2 = *(char **)mVar21.~r0;
      (local_460->Model).len = *(int *)((int)mVar21.~r0 + 8);
      (local_460->Model).str = pcVar2;
    }
  }
  pvVar8 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                      local_460);
  v.data = pvVar8;
  v.tab = (interface____itab *)
          &app/internal/web/service/chat_service::
           app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar20 = encoding/json::encoding_json_Marshal(v);
  local_4c0 = mVar20.~r0.cap;
  local_4c8 = mVar20.~r0.len;
  local_490 = mVar20.~r0.array;
  local_478 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  local_4a8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_4a8->buf).len = local_4c8;
  (local_4a8->buf).cap = local_4c0;
  (local_4a8->buf).array = local_490;
  i_00.data = local_4a8;
  i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar13 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
  if (rVar13.tab == (runtime_itab *)0x0) {
    local_458 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_450 = local_4a8;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_458);
    prVar11 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_448 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_440 = local_4a8;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_448);
    prVar11 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  (local_478->Body).tab = (io_ReadCloser_itab *)prVar11;
  (local_478->Body).data = pvVar8;
  mVar17.~r2 = (string)ZEXT816(0);
  mVar17.~r0 = 200;
  mVar17.~r1 = 0;
  return mVar17;
}

