// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateAssistant  (FUNC-0xe7e4e0, entry 0xe7e4e0)


/* WARNING: Removing unreachable block (ram,0x00e7e793) */
/* WARNING: Removing unreachable block (ram,0x00e7ef45) */
/* WARNING: Removing unreachable block (ram,0x00e7edc0) */
/* WARNING: Removing unreachable block (ram,0x00e7e883) */
/* WARNING: Removing unreachable block (ram,0x00e7e5e3) */
/* WARNING: Removing unreachable block (ram,0x00e7e6b6) */
/* WARNING: Removing unreachable block (ram,0x00e7e944) */
/* WARNING: Removing unreachable block (ram,0x00e7ee82) */
/* WARNING: Removing unreachable block (ram,0x00e7ecd3) */
/* WARNING: Removing unreachable block (ram,0x00e7e7d8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForCreateAssistant(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f47c8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3429
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForCreateAssistant(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForCreateAssistant(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForCreateAssistant
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string sVar3;
  char cVar4;
  int iVar5;
  unsafe_Pointer pvVar6;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar7;
  string *psVar8;
  void *in_RCX;
  runtime_itab *prVar9;
  uint64 key;
  runtime_itab *in_RBX;
  error_itab *extraout_RDI;
  error_itab *peVar10;
  app_internal_web_service_assistants_service_entity_CreateAssistantParam *paVar11;
  char extraout_R10B;
  uint64 key_00;
  bool bVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  io_Reader r;
  runtime_iface rVar15;
  undefined1 auVar16 [16];
  string val;
  string val_00;
  string sVar17;
  string val_01;
  any v;
  multireturn_int_int_string_ mVar18;
  multireturn_int_int_string_ mVar19;
  multireturn_int_int_string_ mVar20;
  multireturn_int_int_string_ mVar21;
  multireturn_int_int_string_ mVar22;
  multireturn_int_int_string_ mVar23;
  multireturn___byte_error_ mVar24;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_380 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffd00;
  unsafe_Pointer in_stack_fffffffffffffd08;
  char *in_stack_fffffffffffffd10;
  int in_stack_fffffffffffffd18;
  uint8 *local_2c8;
  int local_2c0;
  int local_2b8;
  undefined1 local_280 [48];
  int local_250;
  uint64 local_248;
  uint64 local_240;
  int local_238;
  int local_230;
  int local_228;
  int local_220;
  int local_218;
  bytes_Buffer *local_210;
  bytes_Buffer *local_208;
  bytes_Buffer *local_200;
  uint8 *local_1f8;
  uint8 *local_1f0;
  interface___ (*local_1e8) [2];
  interface___ (*local_1e0) [2];
  undefined8 *local_1d8;
  interface___ (*local_1d0) [2];
  char *local_1c8;
  int local_1c0;
  char *local_1b8;
  app_internal_web_service_assistants_service_entity_CreateAssistantParam *local_1b0;
  runtime_itab *local_1a8;
  bytes_Buffer *pbStack_1a0;
  runtime_itab *local_198;
  bytes_Buffer *pbStack_190;
  multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
  *local_188 [7];
  multireturn_app_internal_web_service_assistants_service_entity_CreateAssistantParam_bool_string_error_int__x86_64
  *local_150;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_118;
  undefined1 local_110 [40];
  undefined8 *local_e8;
  int local_e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_90;
  undefined8 auStack_88 [16];
  
  uVar13 = 0;
  uVar14 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.CreateAssistantParam *
                       &reply@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.CreateAssistantParam
                       replyNew@[???] */
  while (local_280 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar5 + 0x40) == 0) {
    local_230 = 0;
    local_238 = 0;
    local_1f0 = (uint8 *)0x0;
    peVar10 = extraout_RDI;
  }
  else {
    iVar5 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_1b8 = *(char **)(iVar5 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar5 + 0x40));
    r.data = local_1b8;
    mVar24 = io::io_ReadAll(r);
    peVar10 = mVar24.~r1.tab;
    local_230 = mVar24.~r0.cap;
    local_238 = mVar24.~r0.len;
    local_1f0 = mVar24.~r0.array;
  }
  local_1c0 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_238,local_230,peVar10);
  local_200 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_200->buf).len = local_238;
  (local_200->buf).cap = local_230;
  (local_200->buf).array = local_1f0;
  rVar15.data = local_200;
  rVar15.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar15);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_1a8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1a0 = local_200;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1a8);
    prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_198 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_190 = local_200;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_198);
    prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_1c0 + 0x40) = prVar9;
  *(unsafe_Pointer *)(local_1c0 + 0x48) = pvVar6;
  local_1b0 = runtime::runtime_newobject
                        (&app/internal/web/service/assistants_service/entity::
                          app_internal_web_service_assistants_service_entity_CreateAssistantParam___Struct_type
                          .Type);
                    /* Unresolved local var: error err@[???] */
  auVar16 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/assistants_service/entity::
                        _app_internal_web_service_assistants_service_entity_CreateAssistantParam___Pointer_type
                       ,local_1b0);
  if (auVar16._0_8_ != 0) {
    auVar16 = (**(code **)(auVar16._0_8_ + 0x18))(auVar16._8_8_);
    local_218 = auVar16._8_8_;
    local_1b8 = auVar16._0_8_;
    auVar16 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_220 = auVar16._8_8_;
    local_1c8 = auVar16._0_8_;
    local_1d0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.len = local_218;
    val.str = local_1b8;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_1d0)[0].tab = (interface____itab *)&string___String_type;
    (*local_1d0)[0].data = pvVar6;
    val_00.len = local_220;
    val_00.str = local_1c8;
    pvVar6 = runtime::runtime_convTstring(val_00);
    (*local_1d0)[1].tab = (interface____itab *)&string___String_type;
    (*local_1d0)[1].data = pvVar6;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_1d0;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar18.~r1 = 0x3e9;
    mVar18.~r0 = 400;
    mVar18.~r2.len = 0x24;
    mVar18.~r2.str = (uint8 *)s__011199dc;
    return mVar18;
  }
  local_1c0 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_208 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_208->buf).len = local_238;
  (local_208->buf).cap = local_230;
  (local_208->buf).array = local_1f0;
  i.data = local_208;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_1a8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1a0 = local_208;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1a8);
    prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_198 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_190 = local_208;
    pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_198);
    prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_1c0 + 0x40) = prVar9;
  *(unsafe_Pointer *)(local_1c0 + 0x48) = pvVar6;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar13;
  auStack_88[0] = uVar14;
  runtime::runtime_duffzero_00474382(auStack_88);
  vVar2.data = in_stack_fffffffffffffd08;
  vVar2.tab = in_stack_fffffffffffffd00;
  sVar3.len = in_stack_fffffffffffffd18;
  sVar3.str = in_stack_fffffffffffffd10;
  pmVar7 = (*((self->admManageApi).tab)->GetKeyInfo)
                     ((self->admManageApi).data,prStack0000000000000010,vVar2,sVar3);
  local_90 = in_stack_fffffffffffffd00;
  runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_380 + 0x88);
  local_118 = local_90;
  runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
  if (pmVar7 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                 *)0x0) {
    local_248 = key;
    psVar8 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key);
    mVar19.~r1 = local_248;
    mVar19.~r0 = 500;
    mVar19.~r2 = *psVar8;
    return mVar19;
  }
  local_218 = local_e0;
  iVar5 = 0;
  paVar11 = local_1b0;
  do {
    bVar12 = SBORROW8(iVar5,local_e0);
    iVar1 = iVar5 - local_e0;
    if (local_e0 <= iVar5) {
LAB_00e7eb8b:
      if (bVar12 == iVar1 < 0) {
        local_1e8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_1e8)[0].tab = (interface____itab *)&string___String_type;
        (*local_1e8)[0].data = &gostr_check_param_model_not_allow_;
        pvVar6 = runtime::runtime_convTstring(local_1b0->Model);
        (*local_1e8)[1].tab = (interface____itab *)&string___String_type;
        (*local_1e8)[1].data = pvVar6;
        c_03.data = pvStack0000000000000018;
        c_03.tab = prStack0000000000000010;
        args_01.len = 2;
        args_01.array = (interface___ *)local_1e8;
        args_01.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
        mVar23.~r1 = 0x3e9;
        mVar23.~r0 = 400;
        mVar23.~r2.len = 0x20;
        mVar23.~r2.str = (uint8 *)s_model_011139c5;
        return mVar23;
      }
      local_188[0] = app_internal_router_middleware___middleware__checkParamRangeForCreateAssistant
                               (self);
      local_150 = local_188[0];
      if (local_2b8 != 0) {
        local_240 = key_00;
        psVar8 = runtime::runtime_mapaccess1_fast64
                           (&map_int_string___Map_type,
                            (runtime_hmap *)app_internal_web_code_codeText,key_00);
        mVar22.~r1 = local_240;
        mVar22.~r0 = 500;
        mVar22.~r2 = *psVar8;
        return mVar22;
      }
      if (extraout_R10B != '\0') {
        local_1f8 = local_2c8;
        local_250 = local_2c0;
        local_1e0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_1e0)[0].tab = (interface____itab *)&string___String_type;
        (*local_1e0)[0].data = &gostr_check_param_range_not_allow;
        val_01.len = local_250;
        val_01.str = (char *)local_1f8;
        pvVar6 = runtime::runtime_convTstring(val_01);
        (*local_1e0)[1].tab = (interface____itab *)&string___String_type;
        (*local_1e0)[1].data = pvVar6;
        c_02.data = pvStack0000000000000018;
        c_02.tab = prStack0000000000000010;
        args_00.len = 2;
        args_00.array = (interface___ *)local_1e0;
        args_00.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_00);
        mVar20.~r1 = 0x3e9;
        mVar20.~r0 = 400;
        mVar20.~r2.len = local_250;
        mVar20.~r2.str = local_1f8;
        return mVar20;
      }
      pvVar6 = runtime::runtime_convT
                         (&app/internal/web/service/assistants_service/entity::
                           app_internal_web_service_assistants_service_entity_CreateAssistantParam___Struct_type
                           .Type,local_188);
      v.data = pvVar6;
      v.tab = (interface____itab *)
              &app/internal/web/service/assistants_service/entity::
               app_internal_web_service_assistants_service_entity_CreateAssistantParam___Struct_type
      ;
      mVar24 = encoding/json::encoding_json_Marshal(v);
      local_230 = mVar24.~r0.cap;
      local_238 = mVar24.~r0.len;
      local_1f0 = mVar24.~r0.array;
      local_1c0 = (*(code *)prStack0000000000000010[10].inter)
                            (pvStack0000000000000018,local_238,local_230,mVar24.~r1.tab,
                             mVar24.~r1.data);
      local_210 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
      (local_210->buf).len = local_238;
      (local_210->buf).cap = local_230;
      (local_210->buf).array = local_1f0;
      i_00.data = local_210;
      i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
      rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
      if (rVar15.tab == (runtime_itab *)0x0) {
        local_1a8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
        pbStack_1a0 = local_210;
        pvVar6 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1a8);
        prVar9 = &io::io_nopCloser__implements__io_ReadCloser__itab;
      }
      else {
        local_198 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
        pbStack_190 = local_210;
        pvVar6 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_198);
        prVar9 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
      }
      *(runtime_itab **)(local_1c0 + 0x40) = prVar9;
      *(unsafe_Pointer *)(local_1c0 + 0x48) = pvVar6;
      mVar21.~r2 = (string)ZEXT816(0);
      mVar21.~r0 = 200;
      mVar21.~r1 = 0;
      return mVar21;
    }
    local_228 = local_e8[1];
    local_1b8 = (char *)*local_e8;
    local_220 = iVar5;
    local_1d8 = local_e8;
    if ((paVar11->Model).len == local_228) {
      cVar4 = runtime::runtime_memequal((paVar11->Model).str);
      local_e0 = local_218;
      paVar11 = local_1b0;
    }
    else {
      cVar4 = '\0';
    }
    if (cVar4 == '\0') {
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      sVar17 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_01);
      if (sVar17.len == local_228) {
        cVar4 = runtime::runtime_memequal(sVar17.str,local_1b8,sVar17.len);
      }
      else {
        cVar4 = '\0';
      }
      local_e0 = local_218;
      paVar11 = local_1b0;
    }
    else {
      cVar4 = '\x01';
    }
    if (cVar4 != '\0') {
      bVar12 = SBORROW8(local_220,local_e0);
      iVar1 = local_220 - local_e0;
      goto LAB_00e7eb8b;
    }
    local_e8 = local_1d8 + 4;
    iVar5 = local_220 + 1;
  } while( true );
}

