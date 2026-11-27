// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateRun  (FUNC-0xe83d80, entry 0xe83d80)


/* WARNING: Removing unreachable block (ram,0x00e84033) */
/* WARNING: Removing unreachable block (ram,0x00e848b9) */
/* WARNING: Removing unreachable block (ram,0x00e84730) */
/* WARNING: Removing unreachable block (ram,0x00e84123) */
/* WARNING: Removing unreachable block (ram,0x00e83e83) */
/* WARNING: Removing unreachable block (ram,0x00e83f56) */
/* WARNING: Removing unreachable block (ram,0x00e841e4) */
/* WARNING: Removing unreachable block (ram,0x00e847f5) */
/* WARNING: Removing unreachable block (ram,0x00e84645) */
/* WARNING: Removing unreachable block (ram,0x00e84078) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForCreateRun(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f4ea8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3876
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForCreateRun(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForCreateRun(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__checkParamForCreateRun
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string sVar3;
  char cVar4;
  int iVar5;
  unsafe_Pointer pvVar6;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar7;
  interface___ (*paiVar8) [2];
  string *psVar9;
  void *in_RCX;
  runtime_itab *prVar10;
  uint64 key;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar11;
  app_internal_web_service_assistants_service_entity_CreateRunParam *paVar12;
  bool bVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  io_Reader r;
  runtime_iface rVar16;
  undefined1 auVar17 [16];
  string val;
  string val_00;
  string sVar18;
  string val_01;
  any v;
  multireturn_int_int_string_ mVar19;
  multireturn_int_int_string_ mVar20;
  multireturn_int_int_string_ mVar21;
  multireturn_int_int_string_ mVar22;
  multireturn_int_int_string_ mVar23;
  multireturn_int_int_string_ mVar24;
  multireturn_int_int_string_ mVar25;
  multireturn___byte_error_ mVar26;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_3a0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffce0;
  unsafe_Pointer in_stack_fffffffffffffce8;
  char *in_stack_fffffffffffffcf0;
  int in_stack_fffffffffffffcf8;
  char local_2d8;
  uint8 *local_2d0;
  int local_2c8;
  int local_2c0;
  uint64 local_2b0;
  undefined1 local_2a0 [48];
  int local_270;
  uint64 local_268;
  uint64 local_260;
  int local_258;
  int local_250;
  int local_248;
  int local_240;
  int local_238;
  bytes_Buffer *local_230;
  bytes_Buffer *local_228;
  bytes_Buffer *local_220;
  uint8 *local_218;
  uint8 *local_210;
  interface___ (*local_208) [2];
  interface___ (*local_200) [2];
  undefined8 *local_1f8;
  interface___ (*local_1f0) [2];
  char *local_1e8;
  int local_1e0;
  char *local_1d8;
  app_internal_web_service_assistants_service_entity_CreateRunParam *local_1d0;
  runtime_itab *local_1c8;
  bytes_Buffer *pbStack_1c0;
  runtime_itab *local_1b8;
  bytes_Buffer *pbStack_1b0;
  multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
  *local_1a8 [9];
  multireturn_app_internal_web_service_assistants_service_entity_CreateRunParam_bool_string_error_int__x86_64
  *local_160;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [40];
  undefined8 *local_e8;
  int local_e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  uVar14 = 0;
  uVar15 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.CreateRunParam *
                       &reply@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.CreateRunParam
                       replyNew@[???] */
  while (local_2a0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar5 + 0x40) == 0) {
    local_250 = 0;
    local_258 = 0;
    local_210 = (uint8 *)0x0;
    peVar11 = extraout_RDI;
  }
  else {
    iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_1d8 = *(char **)(iVar5 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar5 + 0x40));
    r.data = local_1d8;
    mVar26 = io::io_ReadAll(r);
    peVar11 = mVar26.~r1.tab;
    local_250 = mVar26.~r0.cap;
    local_258 = mVar26.~r0.len;
    local_210 = mVar26.~r0.array;
  }
  local_1e0 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_258,local_250,peVar11);
  local_220 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_220->buf).len = local_258;
  (local_220->buf).cap = local_250;
  (local_220->buf).array = local_210;
  rVar16.data = local_220;
  rVar16.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar16 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar16);
  if (rVar16.tab == (runtime_itab *)0x0) {
    local_1c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1c0 = local_220;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1c8);
    prVar10 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_1b8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1b0 = local_220;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_1b8);
    prVar10 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_1e0 + 0x40) = prVar10;
  *(unsafe_Pointer *)(local_1e0 + 0x48) = pvVar6;
  local_1d0 = runtime::runtime_newobject
                        (&app/internal/web/service/assistants_service/entity::
                          app_internal_web_service_assistants_service_entity_CreateRunParam___Struct_type
                          .Type);
                    /* Unresolved local var: error err@[???] */
  auVar17 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/assistants_service/entity::
                        _app_internal_web_service_assistants_service_entity_CreateRunParam___Pointer_type
                       ,local_1d0);
  if (auVar17._0_8_ != 0) {
    auVar17 = (**(code **)(auVar17._0_8_ + 0x18))(auVar17._8_8_);
    local_238 = auVar17._8_8_;
    local_1d8 = auVar17._0_8_;
    auVar17 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_240 = auVar17._8_8_;
    local_1e8 = auVar17._0_8_;
    local_1f0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.len = local_238;
    val.str = local_1d8;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_1f0)[0].tab = (interface____itab *)&string___String_type;
    (*local_1f0)[0].data = pvVar6;
    val_00.len = local_240;
    val_00.str = local_1e8;
    pvVar6 = runtime::runtime_convTstring(val_00);
    (*local_1f0)[1].tab = (interface____itab *)&string___String_type;
    (*local_1f0)[1].data = pvVar6;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_1f0;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar19.~r1 = 0x3e9;
    mVar19.~r0 = 400;
    mVar19.~r2.len = 0x24;
    mVar19.~r2.str = (uint8 *)s__011199dc;
    return mVar19;
  }
  local_1e0 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_228 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_228->buf).len = local_258;
  (local_228->buf).cap = local_250;
  (local_228->buf).array = local_210;
  i.data = local_228;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar16 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar16.tab == (runtime_itab *)0x0) {
    local_1c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1c0 = local_228;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1c8);
    prVar10 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_1b8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1b0 = local_228;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_1b8);
    prVar10 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_1e0 + 0x40) = prVar10;
  *(unsafe_Pointer *)(local_1e0 + 0x48) = pvVar6;
  if ((local_1d0->Model).len != 0) {
    c_00.data = pvStack0000000000000018;
    c_00.tab = prStack0000000000000010;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???] */
    app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
    local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar14;
    auStack_88[0] = uVar15;
    runtime::runtime_duffzero_00474382(auStack_88);
    vVar2.data = in_stack_fffffffffffffce8;
    vVar2.tab = in_stack_fffffffffffffce0;
    sVar3.len = in_stack_fffffffffffffcf8;
    sVar3.str = in_stack_fffffffffffffcf0;
    pmVar7 = (*((self->admManageApi).tab)->GetKeyInfo)
                       ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar3);
    local_90 = in_stack_fffffffffffffce0;
    runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_3a0 + 0x88);
    local_118 = local_90;
    runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
    if (pmVar7 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                   *)0x0) {
      local_260 = key;
      psVar9 = runtime::runtime_mapaccess1_fast64
                         (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                          key);
      mVar20.~r1 = local_260;
      mVar20.~r0 = 500;
      mVar20.~r2 = *psVar9;
      return mVar20;
    }
    local_238 = local_e0;
    iVar5 = 0;
    paVar12 = local_1d0;
    while( true ) {
      bVar13 = SBORROW8(iVar5,local_e0);
      iVar1 = iVar5 - local_e0;
      if (local_e0 <= iVar5) break;
      local_248 = local_e8[1];
      local_1d8 = (char *)*local_e8;
      local_240 = iVar5;
      local_1f8 = local_e8;
      if ((paVar12->Model).len == local_248) {
        cVar4 = runtime::runtime_memequal((paVar12->Model).str);
        local_e0 = local_238;
        paVar12 = local_1d0;
      }
      else {
        cVar4 = '\0';
      }
      if (cVar4 == '\0') {
        c_01.data = pvStack0000000000000018;
        c_01.tab = prStack0000000000000010;
        sVar18 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_01);
        if (sVar18.len == local_248) {
          cVar4 = runtime::runtime_memequal(sVar18.str,local_1d8,sVar18.len);
        }
        else {
          cVar4 = '\0';
        }
        local_e0 = local_238;
        paVar12 = local_1d0;
      }
      else {
        cVar4 = '\x01';
      }
      if (cVar4 != '\0') {
        bVar13 = SBORROW8(local_240,local_e0);
        iVar1 = local_240 - local_e0;
        break;
      }
      local_e8 = local_1f8 + 4;
      iVar5 = local_240 + 1;
    }
    if (bVar13 == iVar1 < 0) {
      local_208 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_208)[0].tab = (interface____itab *)&string___String_type;
      (*local_208)[0].data = &gostr_check_param_model_not_allow_;
      pvVar6 = runtime::runtime_convTstring(local_1d0->Model);
      (*local_208)[1].tab = (interface____itab *)&string___String_type;
      (*local_208)[1].data = pvVar6;
      c_04.data = pvStack0000000000000018;
      c_04.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)local_208;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_04,args_02);
      mVar25.~r1 = 0x3e9;
      mVar25.~r0 = 400;
      mVar25.~r2.len = 0x20;
      mVar25.~r2.str = (uint8 *)s_model_011139c5;
      return mVar25;
    }
    if ((paVar12->ContentFilter != (bool *)0x0) && (*paVar12->ContentFilter == false)) {
      paiVar8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar8)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar8)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar8)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar8)[1].data = &gostr_content_filter;
      c_02.data = pvStack0000000000000018;
      c_02.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar8;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_00);
      mVar21.~r1 = 0x3e9;
      mVar21.~r0 = 400;
      mVar21.~r2.len = 0x1a;
      mVar21.~r2.str = (uint8 *)s_content_filter_0110b195;
      return mVar21;
    }
  }
  local_1a8[0] = app_internal_router_middleware___middleware__checkParamRangeForCreateRun(self);
  local_160 = local_1a8[0];
  if (local_2c0 != 0) {
    local_268 = local_2b0;
    psVar9 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        local_2b0);
    mVar24.~r1 = local_268;
    mVar24.~r0 = 500;
    mVar24.~r2 = *psVar9;
    return mVar24;
  }
  if (local_2d8 != '\0') {
    local_218 = local_2d0;
    local_270 = local_2c8;
    local_200 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_200)[0].tab = (interface____itab *)&string___String_type;
    (*local_200)[0].data = &gostr_check_param_range_not_allow;
    val_01.len = local_270;
    val_01.str = (char *)local_218;
    pvVar6 = runtime::runtime_convTstring(val_01);
    (*local_200)[1].tab = (interface____itab *)&string___String_type;
    (*local_200)[1].data = pvVar6;
    c_03.data = pvStack0000000000000018;
    c_03.tab = prStack0000000000000010;
    args_01.len = 2;
    args_01.array = (interface___ *)local_200;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
    mVar22.~r1 = 0x3e9;
    mVar22.~r0 = 400;
    mVar22.~r2.len = local_270;
    mVar22.~r2.str = local_218;
    return mVar22;
  }
  pvVar6 = runtime::runtime_convT
                     (&app/internal/web/service/assistants_service/entity::
                       app_internal_web_service_assistants_service_entity_CreateRunParam___Struct_type
                       .Type,local_1a8);
  v.data = pvVar6;
  v.tab = (interface____itab *)
          &app/internal/web/service/assistants_service/entity::
           app_internal_web_service_assistants_service_entity_CreateRunParam___Struct_type;
  mVar26 = encoding/json::encoding_json_Marshal(v);
  local_250 = mVar26.~r0.cap;
  local_258 = mVar26.~r0.len;
  local_210 = mVar26.~r0.array;
  local_1e0 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_258,local_250,mVar26.~r1.tab,mVar26.~r1.data)
  ;
  local_230 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_230->buf).len = local_258;
  (local_230->buf).cap = local_250;
  (local_230->buf).array = local_210;
  i_00.data = local_230;
  i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar16 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
  if (rVar16.tab == (runtime_itab *)0x0) {
    local_1c8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1c0 = local_230;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1c8);
    prVar10 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_1b8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1b0 = local_230;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_1b8);
    prVar10 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_1e0 + 0x40) = prVar10;
  *(unsafe_Pointer *)(local_1e0 + 0x48) = pvVar6;
  mVar23.~r2 = (string)ZEXT816(0);
  mVar23.~r0 = 200;
  mVar23.~r1 = 0;
  return mVar23;
}

