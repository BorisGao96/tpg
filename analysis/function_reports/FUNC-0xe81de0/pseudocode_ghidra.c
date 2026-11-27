// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateThread  (FUNC-0xe81de0, entry 0xe81de0)


/* WARNING: Removing unreachable block (ram,0x00e821ba) */
/* WARNING: Removing unreachable block (ram,0x00e823a0) */
/* WARNING: Removing unreachable block (ram,0x00e820fa) */
/* WARNING: Removing unreachable block (ram,0x00e81f90) */
/* WARNING: Removing unreachable block (ram,0x00e81ec9) */
/* WARNING: Removing unreachable block (ram,0x00e82040) */
/* WARNING: Removing unreachable block (ram,0x00e8245a) */
/* WARNING: Removing unreachable block (ram,0x00e822b5) */
/* WARNING: Removing unreachable block (ram,0x00e82202) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForCreateThread(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f4b90 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3713
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForCreateThread(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForCreateThread(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForCreateThread
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
  int *piVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  bool bVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  int iVar6;
  bytes_Buffer *pbVar7;
  unsafe_Pointer pvVar8;
  interface___ (*paiVar9) [2];
  void *in_RCX;
  int iVar10;
  runtime_itab *prVar11;
  runtime_itab *in_RBX;
  app_internal_web_service_assistants_service_entity_CreateMessageParam *paVar12;
  error_itab *extraout_RDI;
  error_itab *peVar13;
  char *pcVar14;
  io_Reader r;
  runtime_iface rVar15;
  undefined1 auVar16 [16];
  string val;
  string val_00;
  string val_01;
  any v;
  __byte val_02;
  multireturn_int_int_string_ mVar17;
  multireturn_int_int_string_ mVar18;
  multireturn_int_int_string_ mVar19;
  multireturn___byte_error_ mVar20;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  __interface___ args_00;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  interface___ (*local_68) [2];
  char *local_60;
  int local_58;
  char *local_50;
  app_internal_web_service_assistants_service_entity_CreateThreadParam *local_48;
  runtime_itab *local_40;
  bytes_Buffer *pbStack_38;
  runtime_itab *local_30;
  bytes_Buffer *pbStack_28;
  app_internal_web_service_assistants_service_entity_CreateMessageParam *local_20;
  int local_18;
  int local_10;
  
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: bool hitRange@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.CreateThreadParam *
                       &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: uint8 * ~R2.ptr@[???]
                       Unresolved local var: int ~R2.len@[???] */
  while (&local_68 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar6 + 0x40) == 0) {
    iVar10 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar13 = extraout_RDI;
  }
  else {
    iVar6 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_50 = *(char **)(iVar6 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar6 + 0x40));
    r.data = local_50;
    mVar20 = io::io_ReadAll(r);
    peVar13 = mVar20.~r1.tab;
    iVar10 = mVar20.~r0.cap;
    r.data = mVar20.~r0.len;
    r.tab = mVar20.~r0.array;
  }
  local_58 = (*(code *)prStack0000000000000010[10].inter)
                       (pvStack0000000000000018,r.data,iVar10,peVar13);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar10;
  (pbVar7->buf).array = r.tab;
  rVar15.data = pbVar7;
  rVar15.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar15);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_40 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_38 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_40);
    prVar11 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_30 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_28 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_30);
    prVar11 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_58 + 0x40) = prVar11;
  *(unsafe_Pointer *)(local_58 + 0x48) = pvVar8;
  local_48 = runtime::runtime_newobject
                       (&app/internal/web/service/assistants_service/entity::
                         app_internal_web_service_assistants_service_entity_CreateThreadParam___Struct_type
                         .Type);
  (local_48->Messages).array =
       (app_internal_web_service_assistants_service_entity_CreateMessageParam *)0x0;
                    /* Unresolved local var: error err@[???] */
  auVar16 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/assistants_service/entity::
                        _app_internal_web_service_assistants_service_entity_CreateThreadParam___Pointer_type
                       ,local_48);
  if (auVar16._0_8_ != 0) {
    auVar16 = (**(code **)(auVar16._0_8_ + 0x18))(auVar16._8_8_);
    val.len = auVar16._8_8_;
    local_50 = auVar16._0_8_;
    auVar16 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    val_00.len = auVar16._8_8_;
    local_60 = auVar16._0_8_;
    local_68 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.str = local_50;
    pvVar8 = runtime::runtime_convTstring(val);
    (*local_68)[0].tab = (interface____itab *)&string___String_type;
    (*local_68)[0].data = pvVar8;
    val_00.str = local_60;
    pvVar8 = runtime::runtime_convTstring(val_00);
    (*local_68)[1].tab = (interface____itab *)&string___String_type;
    (*local_68)[1].data = pvVar8;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_68;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar17.~r1 = 0x3e9;
    mVar17.~r0 = 400;
    mVar17.~r2.len = 0x24;
    mVar17.~r2.str = (uint8 *)s__011199dc;
    return mVar17;
  }
  local_58 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = r.data;
  (pbVar7->buf).cap = iVar10;
  (pbVar7->buf).array = r.tab;
  i.data = pbVar7;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_40 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_38 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_40);
    prVar11 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_30 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_28 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_30);
    prVar11 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_58 + 0x40) = prVar11;
  *(unsafe_Pointer *)(local_58 + 0x48) = pvVar8;
  local_18 = (local_48->Messages).len;
  local_20 = (local_48->Messages).array;
  uVar4 = (local_48->Messages).array;
  uVar5 = (local_48->Messages).len;
  val_02.len = uVar5;
  val_02.array = (uint8 *)uVar4;
  if (local_18 == 0) {
    bVar3 = false;
    iVar6 = 0;
    pcVar14 = (char *)0x0;
  }
  else {
    paVar12 = local_20;
    for (iVar6 = 0; iVar6 < local_18; iVar6 = iVar6 + 1) {
      iVar1 = (paVar12->Role).len;
      piVar2 = (int *)(paVar12->Role).str;
      if (((iVar1 != 4) || ((sdword)*piVar2 != 0x72657375)) &&
         ((iVar1 != 9 || ((*piVar2 != 0x6e61747369737361 || ((char)piVar2[1] != 't')))))) {
        bVar3 = true;
        iVar6 = 0x26;
        pcVar14 = s_role_user_assistant_0111c944;
        goto LAB_00e82255;
      }
      if ((paVar12->Content).len == 0) {
        bVar3 = true;
        iVar6 = 0x19;
        pcVar14 = &DAT_01109d42;
        goto LAB_00e82255;
      }
      paVar12 = paVar12 + 1;
    }
    bVar3 = false;
    iVar6 = 0;
    pcVar14 = (char *)0x0;
  }
LAB_00e82255:
  if (bVar3) {
    paiVar9 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar9)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar9)[0].data = &gostr_check_param_range_not_allow;
    val_01.len = iVar6;
    val_01.str = pcVar14;
    pvVar8 = runtime::runtime_convTstring(val_01);
    (*paiVar9)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar9)[1].data = pvVar8;
    c_00.data = pvStack0000000000000018;
    c_00.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar9;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args_00);
    mVar18.~r1 = 0x3e9;
    mVar18.~r0 = 400;
    mVar18.~r2.len = iVar6;
    mVar18.~r2.str = (uint8 *)pcVar14;
    return mVar18;
  }
  local_10 = (local_48->Messages).cap;
  val_02.cap = local_10;
  pvVar8 = runtime::runtime_convTslice(val_02);
  v.data = pvVar8;
  v.tab = (interface____itab *)
          &app/internal/web/service/assistants_service/entity::
           app_internal_web_service_assistants_service_entity_CreateThreadParam___Struct_type;
  mVar20 = encoding/json::encoding_json_Marshal(v);
  local_58 = (*(code *)prStack0000000000000010[10].inter)
                       (pvStack0000000000000018,mVar20.~r0.len,mVar20.~r0.cap,mVar20.~r1.tab,
                        mVar20.~r1.data);
  pbVar7 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar7->buf).len = mVar20.~r0.len;
  (pbVar7->buf).cap = mVar20.~r0.cap;
  (pbVar7->buf).array = mVar20.~r0.array;
  i_00.data = pbVar7;
  i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_40 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_38 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_40);
    prVar11 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_30 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_28 = pbVar7;
    pvVar8 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_30);
    prVar11 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_58 + 0x40) = prVar11;
  *(unsafe_Pointer *)(local_58 + 0x48) = pvVar8;
  mVar19.~r2 = (string)ZEXT816(0);
  mVar19.~r0 = 200;
  mVar19.~r1 = 0;
  return mVar19;
}

