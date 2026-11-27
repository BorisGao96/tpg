// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForListAssistants  (FUNC-0xe7fe20, entry 0xe7fe20)


/* WARNING: Removing unreachable block (ram,0x00e800a6) */
/* WARNING: Removing unreachable block (ram,0x00e80594) */
/* WARNING: Removing unreachable block (ram,0x00e80242) */
/* WARNING: Removing unreachable block (ram,0x00e7ffd1) */
/* WARNING: Removing unreachable block (ram,0x00e7ff0a) */
/* WARNING: Removing unreachable block (ram,0x00e8018a) */
/* WARNING: Removing unreachable block (ram,0x00e8064a) */
/* WARNING: Removing unreachable block (ram,0x00e804c2) */
/* WARNING: Removing unreachable block (ram,0x00e800e8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForListAssistants(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f4928 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3545
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForListAssistants(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForListAssistants(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForListAssistants
          (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  bool bVar1;
  int iVar2;
  bytes_Buffer *pbVar3;
  unsafe_Pointer pvVar4;
  interface___ (*paiVar5) [2];
  void *in_RCX;
  int iVar6;
  runtime_itab *prVar7;
  uint8 *puVar8;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar9;
  io_Reader r;
  runtime_iface rVar10;
  undefined1 auVar11 [16];
  string val;
  string val_00;
  string val_01;
  any v;
  multireturn_int_int_string_ mVar12;
  multireturn_int_int_string_ mVar13;
  multireturn_int_int_string_ mVar14;
  multireturn___byte_error_ mVar15;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  __interface___ args_00;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  interface___ (*local_f8) [2];
  char *local_f0;
  int local_e8;
  char *local_e0;
  app_internal_web_service_assistants_service_entity_ListAssistantsParam *local_d8;
  runtime_itab *local_d0;
  bytes_Buffer *pbStack_c8;
  runtime_itab *local_c0;
  bytes_Buffer *pbStack_b8;
  int local_b0;
  sdword *psStack_a8;
  int iStack_a0;
  char *local_98;
  int iStack_90;
  char *local_88;
  int iStack_80;
  int local_78;
  sdword *local_70;
  int iStack_68;
  char *local_60;
  int iStack_58;
  char *local_50;
  int iStack_48;
  int local_40;
  sdword *local_38;
  int iStack_30;
  char *local_28;
  int iStack_20;
  char *local_18;
  int iStack_10;
  
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: bool hitRange@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.ListAssistantsParam *
                       &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.ListAssistantsParam
                       replyNew@[???]
                       Unresolved local var: uint8 * ~R2.ptr@[???]
                       Unresolved local var: int ~R2.len@[???] */
  while (&local_f8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar2 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar2 + 0x40) == 0) {
    iVar6 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar9 = extraout_RDI;
  }
  else {
    iVar2 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_e0 = *(char **)(iVar2 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar2 + 0x40));
    r.data = local_e0;
    mVar15 = io::io_ReadAll(r);
    peVar9 = mVar15.~r1.tab;
    iVar6 = mVar15.~r0.cap;
    r.data = mVar15.~r0.len;
    r.tab = mVar15.~r0.array;
  }
  local_e8 = (*(code *)prStack0000000000000010[10].inter)
                       (pvStack0000000000000018,r.data,iVar6,peVar9);
  pbVar3 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar3->buf).len = r.data;
  (pbVar3->buf).cap = iVar6;
  (pbVar3->buf).array = r.tab;
  rVar10.data = pbVar3;
  rVar10.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar10);
  if (rVar10.tab == (runtime_itab *)0x0) {
    local_d0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_c8 = pbVar3;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_d0);
    prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_c0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_b8 = pbVar3;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_c0);
    prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_e8 + 0x40) = prVar7;
  *(unsafe_Pointer *)(local_e8 + 0x48) = pvVar4;
  local_d8 = runtime::runtime_newobject
                       (&app/internal/web/service/assistants_service/entity::
                         app_internal_web_service_assistants_service_entity_ListAssistantsParam___Struct_type
                         .Type);
                    /* Unresolved local var: error err@[???] */
  auVar11 = (*(code *)prStack0000000000000010[0xd].fun[0])
                      (pvStack0000000000000018,
                       &app/internal/web/service/assistants_service/entity::
                        _app_internal_web_service_assistants_service_entity_ListAssistantsParam___Pointer_type
                       ,local_d8);
  if (auVar11._0_8_ != 0) {
    auVar11 = (**(code **)(auVar11._0_8_ + 0x18))(auVar11._8_8_);
    val.len = auVar11._8_8_;
    local_e0 = auVar11._0_8_;
    auVar11 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    val_00.len = auVar11._8_8_;
    local_f0 = auVar11._0_8_;
    local_f8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.str = local_e0;
    pvVar4 = runtime::runtime_convTstring(val);
    (*local_f8)[0].tab = (interface____itab *)&string___String_type;
    (*local_f8)[0].data = pvVar4;
    val_00.str = local_f0;
    pvVar4 = runtime::runtime_convTstring(val_00);
    (*local_f8)[1].tab = (interface____itab *)&string___String_type;
    (*local_f8)[1].data = pvVar4;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_f8;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar12.~r1 = 0x3e9;
    mVar12.~r0 = 400;
    mVar12.~r2.len = 0x24;
    mVar12.~r2.str = (uint8 *)s__011199dc;
    return mVar12;
  }
  local_e8 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar3 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar3->buf).len = r.data;
  (pbVar3->buf).cap = iVar6;
  (pbVar3->buf).array = r.tab;
  i.data = pbVar3;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar10.tab == (runtime_itab *)0x0) {
    local_d0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_c8 = pbVar3;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_d0);
    prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_c0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_b8 = pbVar3;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_c0);
    prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_e8 + 0x40) = prVar7;
  *(unsafe_Pointer *)(local_e8 + 0x48) = pvVar4;
  local_40 = local_d8->Limit;
  local_38 = (sdword *)(local_d8->Order).str;
  iStack_30 = (local_d8->Order).len;
  local_98 = (local_d8->After).str;
  iStack_90 = (local_d8->After).len;
  local_88 = (local_d8->Before).str;
  iStack_80 = (local_d8->Before).len;
  if (local_40 == 0) {
    local_40 = 0x14;
  }
  if (local_40 - 1U < 100) {
    if (iStack_30 == 0) {
      local_38 = &DAT_010ea577;
      iStack_30 = 4;
    }
    if ((((iStack_30 == 3) && ((short)*local_38 == 0x7361)) && (*(char *)((int)local_38 + 2) == 'c')
        ) || ((iStack_30 == 4 && (*local_38 == 0x63736564)))) {
      bVar1 = false;
      iVar2 = 0;
      puVar8 = (uint8 *)0x0;
    }
    else {
      bVar1 = true;
      iVar2 = 0x21;
      puVar8 = &DAT_01115482;
    }
  }
  else {
    bVar1 = true;
    iVar2 = 0x2d;
    puVar8 = &DAT_01125275;
  }
  local_b0 = local_40;
  local_78 = local_40;
  local_70 = local_38;
  iStack_68 = iStack_30;
  psStack_a8 = local_38;
  iStack_a0 = iStack_30;
  local_60 = local_98;
  iStack_58 = iStack_90;
  local_50 = local_88;
  iStack_48 = iStack_80;
  local_28 = local_98;
  iStack_20 = iStack_90;
  local_18 = local_88;
  iStack_10 = iStack_80;
  if (bVar1) {
    paiVar5 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar5)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar5)[0].data = &gostr_check_param_range_not_allow;
    val_01.len = iVar2;
    val_01.str = (char *)puVar8;
    pvVar4 = runtime::runtime_convTstring(val_01);
    (*paiVar5)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar5)[1].data = pvVar4;
    c_00.data = pvStack0000000000000018;
    c_00.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar5;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args_00);
    mVar13.~r1 = 0x3e9;
    mVar13.~r0 = 400;
    mVar13.~r2.len = iVar2;
    mVar13.~r2.str = puVar8;
    return mVar13;
  }
  pvVar4 = runtime::runtime_convT
                     (&app/internal/web/service/assistants_service/entity::
                       app_internal_web_service_assistants_service_entity_ListAssistantsParam___Struct_type
                       .Type,&local_78);
  v.data = pvVar4;
  v.tab = (interface____itab *)
          &app/internal/web/service/assistants_service/entity::
           app_internal_web_service_assistants_service_entity_ListAssistantsParam___Struct_type;
  mVar15 = encoding/json::encoding_json_Marshal(v);
  local_e8 = (*(code *)prStack0000000000000010[10].inter)
                       (pvStack0000000000000018,mVar15.~r0.len,mVar15.~r0.cap,mVar15.~r1.tab,
                        mVar15.~r1.data);
  pbVar3 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar3->buf).len = mVar15.~r0.len;
  (pbVar3->buf).cap = mVar15.~r0.cap;
  (pbVar3->buf).array = mVar15.~r0.array;
  i_00.data = pbVar3;
  i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar10 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
  if (rVar10.tab == (runtime_itab *)0x0) {
    local_d0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_c8 = pbVar3;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_d0);
    prVar7 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_c0 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_b8 = pbVar3;
    pvVar4 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_c0);
    prVar7 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_e8 + 0x40) = prVar7;
  *(unsafe_Pointer *)(local_e8 + 0x48) = pvVar4;
  mVar14.~r2 = (string)ZEXT816(0);
  mVar14.~r0 = 200;
  mVar14.~r1 = 0;
  return mVar14;
}

