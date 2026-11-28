// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval  (FUNC-0xe9d4a0, entry 0xe9d4a0)


/* WARNING: Removing unreachable block (ram,0x00e9d73a) */
/* WARNING: Removing unreachable block (ram,0x00e9de78) */
/* WARNING: Removing unreachable block (ram,0x00e9dd9e) */
/* WARNING: Removing unreachable block (ram,0x00e9daf6) */
/* WARNING: Removing unreachable block (ram,0x00e9da0f) */
/* WARNING: Removing unreachable block (ram,0x00e9d82c) */
/* WARNING: Removing unreachable block (ram,0x00e9d597) */
/* WARNING: Removing unreachable block (ram,0x00e9d663) */
/* WARNING: Removing unreachable block (ram,0x00e9d8e4) */
/* WARNING: Removing unreachable block (ram,0x00e9da87) */
/* WARNING: Removing unreachable block (ram,0x00e9db79) */
/* WARNING: Removing unreachable block (ram,0x00e9dd32) */
/* WARNING: Removing unreachable block (ram,0x00e9df30) */
/* WARNING: Removing unreachable block (ram,0x00e9d782) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f6010 "Flags: []"}
   Golang source:
   /go/src/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:40
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   doProcessWebSearchAndRetrieval(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__doProcessWebSearchAndRetrieval
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  app_internal_web_service_chat_service_CompletionsParam *v;
  bool bVar1;
  net_http_Request *pnVar2;
  unsafe_Pointer pvVar3;
  unsafe_Pointer pvVar4;
  struct___F_uintptr__X0__chat_service_CompletionsParam__X1__chat_service_CompletionsParam__X2__error__X3__int__X4__middleware_middleware__X5_core_Context__X6_chan_bool__
  *fn;
  struct___F_uintptr__X0__chat_service_CompletionsParam__X1__chat_service_CompletionsParam__X2__error__X3__int__X4__middleware_middleware__X5_core_Context__X6_chan_bool__X7_chan_bool__
  *fn_00;
  string *psVar5;
  void *in_RCX;
  int iVar6;
  runtime_itab *prVar7;
  error_itab *peVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  uint64 key;
  io_Reader r;
  runtime_iface rVar9;
  error eVar10;
  string sVar11;
  string val;
  any v_00;
  multireturn_int_int_string_ mVar12;
  multireturn_int_int_string_ mVar13;
  multireturn_int_int_string_ mVar14;
  multireturn_int_int_string_ mVar15;
  multireturn___byte_error_ mVar16;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  multireturn_int_bool_ mVar17;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000010;
  void *pvStack0000000000000018;
  interface___ in_stack_fffffffffffffec8;
  uint16 local_f0 [4];
  int local_e8;
  int local_e0;
  bytes_Buffer *local_d8;
  bytes_Buffer *local_d0;
  bytes_Buffer *local_c8;
  runtime_hchan *local_c0;
  runtime_hchan *local_b8;
  runtime_hchan *local_b0;
  uint8 *local_a8;
  interface___ (*local_a0) [2];
  char *local_98;
  net_http_Request *local_90;
  char *local_88;
  app_internal_web_service_chat_service_CompletionsParam *local_80;
  app_internal_web_service_chat_service_CompletionsParam *local_78;
  app_internal_web_service_chat_service_CompletionsParam *local_70;
  error *local_68;
  error *local_60;
  uint64 *local_58;
  uint64 *local_50;
  runtime_itab *local_48;
  bytes_Buffer *pbStack_40;
  runtime_itab *local_38;
  bytes_Buffer *pbStack_30;
  runtime_scase local_28;
  runtime_hchan *local_18;
  unsafe_Pointer pvStack_10;
  
  peVar8 = (error_itab *)0x0;
  pvVar4 = (unsafe_Pointer)0x0;
  pvStack0000000000000018 = in_RCX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &replyWebSearch@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &replyRetrieval@[???]
                       Unresolved local var: error * &errWebSearch@[???]
                       Unresolved local var: error * &errRetrieval@[???]
                       Unresolved local var: int * &errCodeWebSearch@[???]
                       Unresolved local var: int * &errCodeRetrieval@[???]
                       Unresolved local var: chan_bool chSearch@[???]
                       Unresolved local var: chan_bool chRetrieve@[???]
                       Unresolved local var: chan_bool chRetrieveHit@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: error err@[???] */
  while (&local_b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pnVar2 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  if ((pnVar2->Body).tab == (io_ReadCloser_itab *)0x0) {
    iVar6 = 0;
    r.data = 0;
    local_a8 = (uint8 *)0x0;
  }
  else {
    pnVar2 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
    local_88 = (pnVar2->Body).data;
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,(runtime_itab *)(pnVar2->Body).tab);
    r.data = local_88;
    mVar16 = io::io_ReadAll(r);
    iVar6 = mVar16.~r0.cap;
    r.data = mVar16.~r0.len;
    local_a8 = mVar16.~r0.array;
  }
  local_90 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  local_c8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_c8->buf).len = r.data;
  (local_c8->buf).cap = iVar6;
  (local_c8->buf).array = local_a8;
  rVar9.data = local_c8;
  rVar9.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar9 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar9);
  if (rVar9.tab == (runtime_itab *)0x0) {
    local_48 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_40 = local_c8;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_48);
    prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_38 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_30 = local_c8;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_38);
    prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  (local_90->Body).tab = (io_ReadCloser_itab *)prVar7;
  (local_90->Body).data = pvVar3;
  local_70 = runtime::runtime_newobject
                       (&app/internal/web/service/chat_service::
                         app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
                    /* Unresolved local var: error err@[???] */
  eVar10 = (*pvStack0000000000000010->ShouldBindJSON)
                     (pvStack0000000000000018,in_stack_fffffffffffffec8);
  if (eVar10.tab != (error_itab *)0x0) {
    sVar11 = (*(eVar10.tab)->Error)(eVar10.data);
    local_e0 = sVar11.len;
    local_88 = sVar11.str;
    sVar11 = (*pvStack0000000000000010->Mid)(pvStack0000000000000018);
    local_e8 = sVar11.len;
    local_98 = sVar11.str;
    local_a0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar11.len = local_e0;
    sVar11.str = local_88;
    pvVar4 = runtime::runtime_convTstring(sVar11);
    (*local_a0)[0].tab = (interface____itab *)&string___String_type;
    (*local_a0)[0].data = pvVar4;
    val.len = local_e8;
    val.str = local_98;
    pvVar4 = runtime::runtime_convTstring(val);
    (*local_a0)[1].tab = (interface____itab *)&string___String_type;
    (*local_a0)[1].data = pvVar4;
    c.data = pvStack0000000000000018;
    c.tab = (runtime_itab *)pvStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_a0;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar12.~r1 = 0x3e9;
    mVar12.~r0 = 400;
    mVar12.~r2.len = 0x24;
    mVar12.~r2.str = (uint8 *)s__011199dc;
    return mVar12;
  }
  local_90 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
  local_d0 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_d0->buf).len = r.data;
  (local_d0->buf).cap = iVar6;
  (local_d0->buf).array = local_a8;
  i.data = local_d0;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar9 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar9.tab == (runtime_itab *)0x0) {
    local_48 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_40 = local_d0;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_48);
    prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_38 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_30 = local_d0;
    pvVar3 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_38);
    prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  (local_90->Body).tab = (io_ReadCloser_itab *)prVar7;
  (local_90->Body).data = pvVar3;
  local_80 = runtime::runtime_newobject
                       (&app/internal/web/service/chat_service::
                         app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  local_78 = runtime::runtime_newobject
                       (&app/internal/web/service/chat_service::
                         app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  local_68 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_68->tab = peVar8;
  local_68->data = pvVar4;
  local_60 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_60->tab = peVar8;
  local_60->data = pvVar4;
  local_58 = (uint64 *)runtime::runtime_newobject(&int___Int_type);
  local_50 = (uint64 *)runtime::runtime_newobject(&int___Int_type);
  local_c0 = runtime::runtime_makechan(&chan_bool___Chan_type,1);
  local_b0 = runtime::runtime_makechan(&chan_bool___Chan_type,1);
  local_b8 = runtime::runtime_makechan(&chan_bool___Chan_type,1);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__chat_service_CompletionsParam__X1__chat_service_CompletionsParam__X2__error__X3__int__X4__middleware_middleware__X5_core_Context__X6_chan_bool_____Struct_type
                   .Type);
  fn->F = (uintptr)app_internal_router_middleware___middleware__doProcessWebSearchAndRetrieval_func1
  ;
  fn->X0 = local_70;
  fn->X1 = local_80;
  fn->X2 = local_68;
  fn->X3 = (int *)local_58;
  fn->X4 = self;
  (fn->X5).tab = pvStack0000000000000010;
  (fn->X5).data = pvStack0000000000000018;
  fn->X6 = local_c0;
  runtime::runtime_newproc((runtime_funcval *)fn);
  fn_00 = runtime::runtime_newobject
                    (&struct___F_uintptr__X0__chat_service_CompletionsParam__X1__chat_service_CompletionsParam__X2__error__X3__int__X4__middleware_middleware__X5_core_Context__X6_chan_bool__X7_chan_bool_____Struct_type
                      .Type);
  fn_00->F = (uintptr)
             app_internal_router_middleware___middleware__doProcessWebSearchAndRetrieval_func2;
  fn_00->X0 = local_70;
  fn_00->X1 = local_78;
  fn_00->X2 = local_60;
  fn_00->X3 = (int *)local_50;
  fn_00->X4 = self;
  (fn_00->X5).tab = pvStack0000000000000010;
  (fn_00->X5).data = pvStack0000000000000018;
  fn_00->X6 = local_b8;
  fn_00->X7 = local_b0;
  runtime::runtime_newproc((runtime_funcval *)fn_00);
  local_18 = local_b8;
  local_28.c = local_b0;
  local_28.elem = pvVar4;
  pvStack_10 = pvVar4;
  mVar17 = runtime::runtime_selectgo(&local_28,local_f0,(uintptr *)0x0,0,2,true);
  if (mVar17.~r0 == 0) {
    runtime::runtime_chanrecv1(local_c0,(unsafe_Pointer)0x0);
  }
  peVar8 = local_68->tab;
  key = *local_58;
  if (local_60->tab != (error_itab *)0x0) {
    key = *local_50;
    peVar8 = local_60->tab;
  }
  if (peVar8 == (error_itab *)0x0) {
    c_00.data = pvStack0000000000000018;
    c_00.tab = (runtime_itab *)pvStack0000000000000010;
    bVar1 = app/internal/pkg/intid::app_internal_pkg_intid_IsRetrievalEmptyBool(c_00);
    v = local_70;
    if (bVar1) {
      (local_70->Model).str = (local_80->Model).str;
      runtime::runtime_duffcopy_0047461a(&(local_70->Model).len,&(local_80->Model).len);
    }
    else {
      (local_70->Model).str = (local_78->Model).str;
      runtime::runtime_duffcopy_0047461a(&(local_70->Model).len,&(local_78->Model).len);
    }
    pvVar4 = runtime::runtime_convT
                       (&app/internal/web/service/chat_service::
                         app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,v
                       );
    v_00.data = pvVar4;
    v_00.tab = (interface____itab *)
               &app/internal/web/service/chat_service::
                app_internal_web_service_chat_service_CompletionsParam___Struct_type;
    mVar16 = encoding/json::encoding_json_Marshal(v_00);
    local_a8 = mVar16.~r0.array;
    local_90 = (*pvStack0000000000000010->Request)(pvStack0000000000000018);
    local_d8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
    (local_d8->buf).len = mVar16.~r0.len;
    (local_d8->buf).cap = mVar16.~r0.cap;
    (local_d8->buf).array = local_a8;
    i_00.data = local_d8;
    i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    rVar9 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
    if (rVar9.tab == (runtime_itab *)0x0) {
      local_48 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      pbStack_40 = local_d8;
      pvVar4 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_48);
      prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
    }
    else {
      local_38 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      pbStack_30 = local_d8;
      pvVar4 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_38);
      prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
    }
    (local_90->Body).tab = (io_ReadCloser_itab *)prVar7;
    (local_90->Body).data = pvVar4;
    mVar15.~r2 = (string)ZEXT816(0);
    mVar15.~r0 = 200;
    mVar15.~r1 = 0;
    return mVar15;
  }
  if (((((key == 0x2784) || (key == 0x2785)) || (key == 0x2787)) ||
      ((key == 0x2778 || (key == 0x27a9)))) ||
     ((key == 0x27aa || ((key == 0x2779 || (key == 0x2786)))))) {
    psVar5 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key);
    mVar13.~r1 = 0x3e9;
    mVar13.~r0 = 400;
    mVar13.~r2 = *psVar5;
    return mVar13;
  }
  psVar5 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,key)
  ;
  mVar14.~r1 = key;
  mVar14.~r0 = 500;
  mVar14.~r2 = *psVar5;
  return mVar14;
}

