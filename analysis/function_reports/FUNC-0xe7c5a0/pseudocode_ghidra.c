// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForModerations  (FUNC-0xe7c5a0, entry 0xe7c5a0)


/* WARNING: Removing unreachable block (ram,0x00e7c853) */
/* WARNING: Removing unreachable block (ram,0x00e7cda2) */
/* WARNING: Removing unreachable block (ram,0x00e7ca38) */
/* WARNING: Removing unreachable block (ram,0x00e7c943) */
/* WARNING: Removing unreachable block (ram,0x00e7c6a3) */
/* WARNING: Removing unreachable block (ram,0x00e7c776) */
/* WARNING: Removing unreachable block (ram,0x00e7ca04) */
/* WARNING: Removing unreachable block (ram,0x00e7d022) */
/* WARNING: Removing unreachable block (ram,0x00e7ccd8) */
/* WARNING: Removing unreachable block (ram,0x00e7c898) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForModerations(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f42a0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3229
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForModerations(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForModerations(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForModerations
          (app_internal_router_middleware_middleware *self)

{
  void *self_00;
  PreReportUse *pPVar1;
  bool bVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar4;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar5;
  char cVar6;
  int iVar7;
  bytes_Buffer *pbVar8;
  unsafe_Pointer pvVar9;
  app_internal_web_service_moderations_service_ModerationsParam *paVar10;
  interface___ (*paiVar11) [2];
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar12;
  string *psVar13;
  int iVar14;
  void *in_RCX;
  runtime_itab *prVar15;
  uint64 key;
  undefined8 *puVar16;
  runtime_itab *in_RBX;
  uint8 *puVar17;
  error_itab *extraout_RDI;
  error_itab *peVar18;
  undefined8 uVar19;
  undefined8 uVar20;
  io_Reader r;
  runtime_iface rVar21;
  undefined1 auVar22 [16];
  string sVar23;
  string sVar24;
  string sVar25;
  multireturn_int_int_string_ mVar26;
  multireturn_int_int_string_ mVar27;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn_int_int_string_ mVar33;
  multireturn___byte_error_ mVar34;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar35;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_410 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffc70;
  unsafe_Pointer in_stack_fffffffffffffc78;
  string in_stack_fffffffffffffc80;
  undefined1 in_stack_fffffffffffffc90 [128];
  undefined1 auStack_2ee [190];
  runtime_itab *local_230;
  bytes_Buffer *pbStack_228;
  runtime_itab *local_220;
  bytes_Buffer *pbStack_218;
  char *local_210;
  undefined1 local_208 [8];
  undefined8 *local_200;
  int local_1f8;
  int *local_1c8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1a8;
  undefined1 local_1a0 [40];
  undefined8 *local_178;
  int local_170;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_120;
  undefined8 auStack_118 [10];
  undefined1 local_c8 [48];
  string local_98;
  char *local_88;
  int local_80;
  int local_78;
  
  uVar19 = 0;
  uVar20 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var:
                       app/internal/web/service/moderations_service.ModerationsParam * &reply@[???]
                       Unresolved local var: bool hitRange@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: int length@[???]
                       Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: []uint8 bodyBytes@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
                       preReportParam@[???]
                       Unresolved local var: uint8 * ~R1.ptr@[???]
                       Unresolved local var: int ~R1.len@[???] */
  while (auStack_2ee + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar7 + 0x40) == 0) {
    iVar14 = 0;
    r.data = 0;
    r.tab = (uint8 *)0x0;
    peVar18 = extraout_RDI;
  }
  else {
    iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    pvVar9 = *(unsafe_Pointer *)(iVar7 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar7 + 0x40));
    r.data = pvVar9;
    mVar34 = io::io_ReadAll(r);
    peVar18 = mVar34.~r1.tab;
    iVar14 = mVar34.~r0.cap;
    r.data = mVar34.~r0.len;
    r.tab = mVar34.~r0.array;
  }
  iVar7 = (*(code *)prStack0000000000000010[10].inter)
                    (pvStack0000000000000018,r.data,iVar14,peVar18);
  pbVar8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar8->buf).len = r.data;
  (pbVar8->buf).cap = iVar14;
  (pbVar8->buf).array = r.tab;
  rVar21.data = pbVar8;
  rVar21.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar21 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar21);
  if (rVar21.tab == (runtime_itab *)0x0) {
    local_230 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_228 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_230);
    prVar15 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_220 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_218 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_220);
    prVar15 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar7 + 0x40) = prVar15;
  *(unsafe_Pointer *)(iVar7 + 0x48) = pvVar9;
  paVar10 = runtime::runtime_newobject
                      (&app/internal/web/service/moderations_service::
                        app_internal_web_service_moderations_service_ModerationsParam___Struct_type.
                        Type);
                    /* Unresolved local var: error err@[???] */
  auVar22 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/moderations_service::
                        _app_internal_web_service_moderations_service_ModerationsParam___Pointer_type
                       ,paVar10);
  if (auVar22._0_8_ != 0) {
    sVar23 = (string)(**(code **)(auVar22._0_8_ + 0x18))(auVar22._8_8_);
    sVar24 = (string)(**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    pvVar9 = runtime::runtime_convTstring(sVar23);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = pvVar9;
    pvVar9 = runtime::runtime_convTstring(sVar24);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar9;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)paiVar11;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar26.~r1 = 0x3e9;
    mVar26.~r0 = 400;
    mVar26.~r2.len = 0x24;
    mVar26.~r2.str = (uint8 *)s__011199dc;
    return mVar26;
  }
  iVar7 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  pbVar8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar8->buf).len = r.data;
  (pbVar8->buf).cap = iVar14;
  (pbVar8->buf).array = r.tab;
  i.data = pbVar8;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar21 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar21.tab == (runtime_itab *)0x0) {
    local_230 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_228 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,&local_230);
    prVar15 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_220 = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    pbStack_218 = pbVar8;
    pvVar9 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,&local_220);
    prVar15 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(iVar7 + 0x40) = prVar15;
  *(unsafe_Pointer *)(iVar7 + 0x48) = pvVar9;
  if ((paVar10->Model).len == 0) {
    (paVar10->Model).len = 0x1a;
    (paVar10->Model).str = &DAT_0110b161;
  }
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar25 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_120 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar19;
  auStack_118[0] = uVar20;
  runtime::runtime_duffzero_00474382(auStack_118);
  vVar3.data = in_stack_fffffffffffffc78;
  vVar3.tab = in_stack_fffffffffffffc70;
  pmVar12 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar3,
                       in_stack_fffffffffffffc80);
  local_120 = in_stack_fffffffffffffc70;
  runtime::runtime_duffcopy_004746d0(auStack_118,auStackY_410 + 0x88);
  local_1a8 = local_120;
  runtime::runtime_duffcopy_004746d0(local_1a0,auStack_118);
  if (pmVar12 !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    psVar13 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         key);
    mVar27.~r1 = key;
    mVar27.~r0 = 500;
    mVar27.~r2 = *psVar13;
    return mVar27;
  }
  iVar7 = 0;
  puVar16 = local_178;
  while ((iVar7 < local_170 &&
         ((puVar16[1] != (paVar10->Model).len ||
          (cVar6 = runtime::runtime_memequal((paVar10->Model).str,*puVar16), cVar6 == '\0'))))) {
    puVar16 = puVar16 + 4;
    iVar7 = iVar7 + 1;
  }
  if (local_170 <= iVar7) {
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = &gostr_check_param_model_not_allow_;
    pvVar9 = runtime::runtime_convTstring(paVar10->Model);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar9;
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar11;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
    mVar28.~r1 = 0x3e9;
    mVar28.~r0 = 400;
    mVar28.~r2.len = 0x20;
    mVar28.~r2.str = (uint8 *)s_model_011139c5;
    return mVar28;
  }
  local_210 = (paVar10->Model).str;
  runtime::runtime_duffcopy_004746ec(local_208,&(paVar10->Model).len);
                    /* Unresolved local var: string val@[???]
                       Unresolved local var: int level@[???] */
  if ((local_1f8 == 0) || (1 < local_1f8)) {
    bVar2 = true;
    iVar7 = 0x19;
    puVar17 = &DAT_01109d29;
  }
  else {
    puVar16 = local_200;
    for (iVar7 = 0; iVar7 < 1; iVar7 = iVar7 + 1) {
      if (puVar16[1] == 0) {
        bVar2 = true;
      }
      else {
        sVar23.len = puVar16[1];
        sVar23.str = (char *)*puVar16;
        iVar14 = runtime::runtime_countrunes(sVar23);
        bVar2 = 1000 < iVar14;
      }
      if (bVar2) {
        bVar2 = true;
        iVar7 = 0x2b;
        puVar17 = &DAT_01122e7d;
        goto LAB_00e7cd2b;
      }
      puVar16 = puVar16 + 2;
    }
    if (local_1c8 == (int *)0x0) {
      bVar2 = false;
      iVar7 = 0;
      puVar17 = (uint8 *)0x0;
    }
    else {
      iVar7 = *local_1c8;
      if (((iVar7 == 0) || (iVar7 == 1)) || (iVar7 == 2)) {
        bVar2 = false;
        iVar7 = 0;
        puVar17 = (uint8 *)0x0;
      }
      else {
        bVar2 = true;
        iVar7 = 0x1e;
        puVar17 = &DAT_01110e57;
      }
    }
  }
LAB_00e7cd2b:
  if (bVar2) {
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = &gostr_check_param_range_not_allow_;
    sVar24.len = iVar7;
    sVar24.str = (char *)puVar17;
    pvVar9 = runtime::runtime_convTstring(sVar24);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar9;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    args_01.len = 2;
    args_01.array = (interface___ *)paiVar11;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_01);
    mVar29.~r1 = 0x3e9;
    mVar29.~r0 = 400;
    mVar29.~r2.len = iVar7;
    mVar29.~r2.str = puVar17;
    return mVar29;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  iVar7 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_03);
  runtime::runtime_duffzero_00474379(local_c8);
  local_88 = (paVar10->Model).str;
  local_80 = (paVar10->Model).len;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_78 = iVar7;
  local_98 = sVar25;
  runtime::runtime_duffcopy_004746c2(auStackY_410 + 0x80,&local_98);
  vVar4.data = in_stack_fffffffffffffc78;
  vVar4.tab = in_stack_fffffffffffffc70;
  aVar5.Model.str = (char *)in_stack_fffffffffffffc90._0_8_;
  aVar5.Model.len = in_stack_fffffffffffffc90._8_8_;
  aVar5.UseTokensReq = in_stack_fffffffffffffc90._16_8_;
  aVar5.UseTokensRep = in_stack_fffffffffffffc90._24_8_;
  aVar5.Images = in_stack_fffffffffffffc90._32_8_;
  aVar5.ImgW = in_stack_fffffffffffffc90._40_8_;
  aVar5.ImgH = in_stack_fffffffffffffc90._48_8_;
  aVar5.ReqId.str = (char *)in_stack_fffffffffffffc90._56_8_;
  aVar5.ReqId.len = in_stack_fffffffffffffc90._64_8_;
  aVar5.UserId.str = (char *)in_stack_fffffffffffffc90._72_8_;
  aVar5.UserId.len = in_stack_fffffffffffffc90._80_8_;
  aVar5.Action.str = (char *)in_stack_fffffffffffffc90._88_8_;
  aVar5.Action.len = in_stack_fffffffffffffc90._96_8_;
  aVar5.Quality.str = (char *)in_stack_fffffffffffffc90._104_8_;
  aVar5.Quality.len = in_stack_fffffffffffffc90._112_8_;
  aVar5.OrgId = in_stack_fffffffffffffc90._120_8_;
  aVar5.KeyVal = in_stack_fffffffffffffc80;
  mVar35 = (*pPVar1)(self_00,vVar4,aVar5);
  if (mVar35.~r1.tab != (error_itab *)0x0) {
    sVar23 = (*(mVar35.~r1.tab)->Error)(mVar35.~r1.data);
    paiVar11 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar11)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[0].data = &gostr_moderations_preReport_error_;
    pvVar9 = runtime::runtime_convTstring(sVar23);
    (*paiVar11)[1].tab = (interface____itab *)&string___String_type;
    (*paiVar11)[1].data = pvVar9;
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    args_02.len = 2;
    args_02.array = (interface___ *)paiVar11;
    args_02.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_04,args_02);
    psVar13 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         mVar35.~r2);
    mVar33.~r1 = mVar35.~r2;
    mVar33.~r0 = 500;
    mVar33.~r2 = *psVar13;
    return mVar33;
  }
  if (mVar35.~r0.Errno == 0x7598) {
    psVar13 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x3ec);
    mVar32.~r1 = 0x3ec;
    mVar32.~r0 = 0x191;
    mVar32.~r2 = *psVar13;
    return mVar32;
  }
  if (mVar35.~r0.Errno == 0x7597) {
    psVar13 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x3ee);
    mVar30.~r1 = 0x3ee;
    mVar30.~r0 = 0x191;
    mVar30.~r2 = *psVar13;
    return mVar30;
  }
  pvVar9 = runtime::runtime_convT64(mVar35.~r0.Data.Pid);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar9);
  mVar31.~r2 = (string)ZEXT816(0);
  mVar31.~r0 = 200;
  mVar31.~r1 = 0;
  return mVar31;
}

