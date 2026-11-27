// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForCreateThreadAndRun  (FUNC-0xe85180, entry 0xe85180)


/* WARNING: Removing unreachable block (ram,0x00e85433) */
/* WARNING: Removing unreachable block (ram,0x00e85c66) */
/* WARNING: Removing unreachable block (ram,0x00e85ae0) */
/* WARNING: Removing unreachable block (ram,0x00e85523) */
/* WARNING: Removing unreachable block (ram,0x00e85283) */
/* WARNING: Removing unreachable block (ram,0x00e85356) */
/* WARNING: Removing unreachable block (ram,0x00e855e4) */
/* WARNING: Removing unreachable block (ram,0x00e85ba2) */
/* WARNING: Removing unreachable block (ram,0x00e859f3) */
/* WARNING: Removing unreachable block (ram,0x00e85478) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForCreateThreadAndRun(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f5008 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3967
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForCreateThreadAndRun(8, struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForCreateThreadAndRun(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForCreateThreadAndRun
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
  char cVar3;
  int iVar4;
  unsafe_Pointer pvVar5;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar6;
  interface___ (*paiVar7) [2];
  multireturn_app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam_bool_string_error_int_
  *pmVar8;
  string *psVar9;
  void *in_RCX;
  runtime_itab *prVar10;
  uint64 key;
  int extraout_RCX;
  runtime_itab *in_RBX;
  uint8 *extraout_RBX;
  app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam *src;
  error_itab *extraout_RDI;
  error_itab *peVar11;
  int extraout_RDI_00;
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
  multireturn_int_int_string_ mVar24;
  multireturn___byte_error_ mVar25;
  runtime_iface i;
  runtime_iface i_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_3f8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffc88;
  unsafe_Pointer in_stack_fffffffffffffc90;
  string in_stack_fffffffffffffc98;
  undefined1 local_318 [32];
  undefined1 local_2f8 [88];
  int local_2a0;
  uint64 local_298;
  uint64 local_290;
  int local_288;
  int local_280;
  int local_278;
  int local_270;
  int local_268;
  bytes_Buffer *local_260;
  bytes_Buffer *local_258;
  bytes_Buffer *local_250;
  uint8 *local_248;
  uint8 *local_240;
  interface___ (*local_238) [2];
  interface___ (*local_230) [2];
  undefined8 *local_228;
  interface___ (*local_220) [2];
  char *local_218;
  int local_210;
  char *local_208;
  app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam *local_200;
  runtime_itab *local_1f8;
  bytes_Buffer *pbStack_1f0;
  runtime_itab *local_1e8;
  bytes_Buffer *pbStack_1e0;
  undefined1 local_1d8 [64];
  undefined1 local_198 [32];
  undefined1 local_178 [96];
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
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.CreateThreadAndRunParam *
                       &reply@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/service/assistants_service/entity.CreateThreadAndRunParam
                       replyNew@[???] */
  while (local_2f8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar4 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar4 + 0x40) == 0) {
    local_280 = 0;
    local_288 = 0;
    local_240 = (uint8 *)0x0;
    peVar11 = extraout_RDI;
  }
  else {
    iVar4 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_208 = *(char **)(iVar4 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar4 + 0x40));
    r.data = local_208;
    mVar25 = io::io_ReadAll(r);
    peVar11 = mVar25.~r1.tab;
    local_280 = mVar25.~r0.cap;
    local_288 = mVar25.~r0.len;
    local_240 = mVar25.~r0.array;
  }
  local_210 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_288,local_280,peVar11);
  local_250 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_250->buf).len = local_288;
  (local_250->buf).cap = local_280;
  (local_250->buf).array = local_240;
  rVar15.data = local_250;
  rVar15.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar15);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_1f8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1f0 = local_250;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1f8);
    prVar10 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_1e8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1e0 = local_250;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_1e8);
    prVar10 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_210 + 0x40) = prVar10;
  *(unsafe_Pointer *)(local_210 + 0x48) = pvVar5;
  local_200 = runtime::runtime_newobject
                        (&app/internal/web/service/assistants_service/entity::
                          app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam___Struct_type
                          .Type);
                    /* Unresolved local var: error err@[???] */
  auVar16 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/assistants_service/entity::
                        _app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam___Pointer_type
                       ,local_200);
  if (auVar16._0_8_ != 0) {
    auVar16 = (**(code **)(auVar16._0_8_ + 0x18))(auVar16._8_8_);
    local_268 = auVar16._8_8_;
    local_208 = auVar16._0_8_;
    auVar16 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_270 = auVar16._8_8_;
    local_218 = auVar16._0_8_;
    local_220 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val.len = local_268;
    val.str = local_208;
    pvVar5 = runtime::runtime_convTstring(val);
    (*local_220)[0].tab = (interface____itab *)&string___String_type;
    (*local_220)[0].data = pvVar5;
    val_00.len = local_270;
    val_00.str = local_218;
    pvVar5 = runtime::runtime_convTstring(val_00);
    (*local_220)[1].tab = (interface____itab *)&string___String_type;
    (*local_220)[1].data = pvVar5;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_220;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar18.~r1 = 0x3e9;
    mVar18.~r0 = 400;
    mVar18.~r2.len = 0x24;
    mVar18.~r2.str = (uint8 *)s__011199dc;
    return mVar18;
  }
  local_210 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_258 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_258->buf).len = local_288;
  (local_258->buf).cap = local_280;
  (local_258->buf).array = local_240;
  i.data = local_258;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_1f8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1f0 = local_258;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1f8);
    prVar10 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_1e8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1e0 = local_258;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_1e8);
    prVar10 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_210 + 0x40) = prVar10;
  *(unsafe_Pointer *)(local_210 + 0x48) = pvVar5;
  src = local_200;
  if ((local_200->Model).len != 0) {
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
    local_90 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar13;
    auStack_88[0] = uVar14;
    runtime::runtime_duffzero_00474382(auStack_88);
    vVar2.data = in_stack_fffffffffffffc90;
    vVar2.tab = in_stack_fffffffffffffc88;
    pmVar6 = (*((self->admManageApi).tab)->GetKeyInfo)
                       ((self->admManageApi).data,prStack0000000000000010,vVar2,
                        in_stack_fffffffffffffc98);
    local_90 = in_stack_fffffffffffffc88;
    runtime::runtime_duffcopy_004746d0(auStack_88,auStackY_3f8 + 0x88);
    local_118 = local_90;
    runtime::runtime_duffcopy_004746d0(local_110,auStack_88);
    if (pmVar6 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                   *)0x0) {
      local_290 = key;
      psVar9 = runtime::runtime_mapaccess1_fast64
                         (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                          key);
      mVar19.~r1 = local_290;
      mVar19.~r0 = 500;
      mVar19.~r2 = *psVar9;
      return mVar19;
    }
    local_268 = local_e0;
    iVar4 = 0;
    src = local_200;
    while( true ) {
      bVar12 = SBORROW8(iVar4,local_e0);
      iVar1 = iVar4 - local_e0;
      if (local_e0 <= iVar4) break;
      local_278 = local_e8[1];
      local_208 = (char *)*local_e8;
      local_270 = iVar4;
      local_228 = local_e8;
      if ((src->Model).len == local_278) {
        cVar3 = runtime::runtime_memequal((src->Model).str);
        src = local_200;
        local_e0 = local_268;
      }
      else {
        cVar3 = '\0';
      }
      if (cVar3 == '\0') {
        c_01.data = pvStack0000000000000018;
        c_01.tab = prStack0000000000000010;
        sVar17 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_01);
        if (sVar17.len == local_278) {
          cVar3 = runtime::runtime_memequal(sVar17.str,local_208,sVar17.len);
        }
        else {
          cVar3 = '\0';
        }
        src = local_200;
        local_e0 = local_268;
      }
      else {
        cVar3 = '\x01';
      }
      if (cVar3 != '\0') {
        bVar12 = SBORROW8(local_270,local_e0);
        iVar1 = local_270 - local_e0;
        break;
      }
      local_e8 = local_228 + 4;
      iVar4 = local_270 + 1;
    }
    if (bVar12 == iVar1 < 0) {
      local_238 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_238)[0].tab = (interface____itab *)&string___String_type;
      (*local_238)[0].data = &gostr_check_param_model_not_allow_;
      pvVar5 = runtime::runtime_convTstring(local_200->Model);
      (*local_238)[1].tab = (interface____itab *)&string___String_type;
      (*local_238)[1].data = pvVar5;
      c_04.data = pvStack0000000000000018;
      c_04.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)local_238;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_04,args_02);
      mVar24.~r1 = 0x3e9;
      mVar24.~r0 = 400;
      mVar24.~r2.len = 0x20;
      mVar24.~r2.str = (uint8 *)s_model_011139c5;
      return mVar24;
    }
    if ((src->ContentFilter != (bool *)0x0) && (*src->ContentFilter == false)) {
      paiVar7 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar7)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar7)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar7)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar7)[1].data = &gostr_content_filter;
      c_02.data = pvStack0000000000000018;
      c_02.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar7;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_00);
      mVar20.~r1 = 0x3e9;
      mVar20.~r0 = 400;
      mVar20.~r2.len = 0x1a;
      mVar20.~r2.str = (uint8 *)s_content_filter_0110b195;
      return mVar20;
    }
  }
  runtime::runtime_duffzero_0047438b(local_198);
  runtime::runtime_duffcopy_004746ec(auStackY_3f8 + 0x80,src);
  pmVar8 = app_internal_router_middleware___middleware__checkParamRangeForCreateThreadAndRun(self);
  runtime::runtime_duffcopy_004746ec(local_178,local_318);
  runtime::runtime_duffcopy_004746ec(local_1d8,local_178);
  if (extraout_RDI_00 != 0) {
    local_298 = key_00;
    psVar9 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        key_00);
    mVar23.~r1 = local_298;
    mVar23.~r0 = 500;
    mVar23.~r2 = *psVar9;
    return mVar23;
  }
  if ((char)pmVar8 != '\0') {
    local_2a0 = extraout_RCX;
    local_248 = extraout_RBX;
    local_230 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_230)[0].tab = (interface____itab *)&string___String_type;
    (*local_230)[0].data = &gostr_check_param_range_not_allow;
    val_01.len = local_2a0;
    val_01.str = (char *)local_248;
    pvVar5 = runtime::runtime_convTstring(val_01);
    (*local_230)[1].tab = (interface____itab *)&string___String_type;
    (*local_230)[1].data = pvVar5;
    c_03.data = pvStack0000000000000018;
    c_03.tab = prStack0000000000000010;
    args_01.len = 2;
    args_01.array = (interface___ *)local_230;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_03,args_01);
    mVar21.~r1 = 0x3e9;
    mVar21.~r0 = 400;
    mVar21.~r2.len = local_2a0;
    mVar21.~r2.str = local_248;
    return mVar21;
  }
  pvVar5 = runtime::runtime_convT
                     (&app/internal/web/service/assistants_service/entity::
                       app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam___Struct_type
                       .Type,local_1d8);
  v.data = pvVar5;
  v.tab = (interface____itab *)
          &app/internal/web/service/assistants_service/entity::
           app_internal_web_service_assistants_service_entity_CreateThreadAndRunParam___Struct_type;
  mVar25 = encoding/json::encoding_json_Marshal(v);
  local_280 = mVar25.~r0.cap;
  local_288 = mVar25.~r0.len;
  local_240 = mVar25.~r0.array;
  local_210 = (*(code *)prStack0000000000000010[10].inter)
                        (pvStack0000000000000018,local_288,local_280,mVar25.~r1.tab,mVar25.~r1.data)
  ;
  local_260 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (local_260->buf).len = local_288;
  (local_260->buf).cap = local_280;
  (local_260->buf).array = local_240;
  i_00.data = local_260;
  i_00.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar15 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i_00);
  if (rVar15.tab == (runtime_itab *)0x0) {
    local_1f8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1f0 = local_260;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_1f8);
    prVar10 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_1e8 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_1e0 = local_260;
    pvVar5 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_1e8);
    prVar10 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_210 + 0x40) = prVar10;
  *(unsafe_Pointer *)(local_210 + 0x48) = pvVar5;
  mVar22.~r2 = (string)ZEXT816(0);
  mVar22.~r0 = 200;
  mVar22.~r1 = 0;
  return mVar22;
}

