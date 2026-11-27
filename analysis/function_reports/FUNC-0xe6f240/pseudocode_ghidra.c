// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkParamForImagesAdsPicture  (FUNC-0xe6f240, entry 0xe6f240)


/* WARNING: Removing unreachable block (ram,0x00e6f4f3) */
/* WARNING: Removing unreachable block (ram,0x00e6f6a4) */
/* WARNING: Removing unreachable block (ram,0x00e6f416) */
/* WARNING: Removing unreachable block (ram,0x00e6f343) */
/* WARNING: Removing unreachable block (ram,0x00e6f5e3) */
/* WARNING: Removing unreachable block (ram,0x00e700f9) */
/* WARNING: Removing unreachable block (ram,0x00e6f538) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkParamForImagesAdsPicture(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f3af0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1795
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkParamForImagesAdsPicture(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkParamForImagesAdsPicture(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkParamForImagesAdsPicture
          (app_internal_router_middleware_middleware *self)

{
  void *self_00;
  PreReportUse *pPVar1;
  int iVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar4;
  string sVar5;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  aVar6;
  char cVar7;
  uint32 uVar8;
  int iVar9;
  unsafe_Pointer pvVar10;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar11;
  interface___ (*paiVar12) [2];
  undefined1 *puVar13;
  string *psVar14;
  interface___ (*paiVar15) [1];
  void *in_RCX;
  runtime_itab *prVar16;
  uint64 val;
  runtime_itab *in_RBX;
  undefined8 extraout_RBX;
  app_internal_web_service_images_service_entity_ImagesAdsPictureParam *paVar17;
  error_itab *extraout_RDI;
  error_itab *peVar18;
  bool bVar19;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar20;
  runtime_mapextra *prVar21;
  io_Reader r;
  runtime_iface rVar22;
  undefined1 auVar23 [16];
  string val_00;
  string sVar24;
  any v;
  any v_00;
  string sVar25;
  multireturn_int_int_string_ mVar26;
  multireturn_int_int_string_ mVar27;
  multireturn_int_int_string_ mVar28;
  multireturn_int_int_string_ mVar29;
  multireturn_int_int_string_ mVar30;
  multireturn_int_int_string_ mVar31;
  multireturn_int_int_string_ mVar32;
  multireturn___byte_error_ mVar33;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar34;
  runtime_iface i;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  multireturn_unsafe_Pointer_bool_ mVar35;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_5b0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffad0;
  runtime_mapextra *in_stack_fffffffffffffad8;
  char *in_stack_fffffffffffffae0;
  int in_stack_fffffffffffffae8;
  undefined1 in_stack_fffffffffffffaf0 [128];
  undefined1 auStack_48e [54];
  int local_458;
  int local_450;
  int local_448;
  int local_440;
  int local_438;
  undefined1 local_430 [296];
  undefined8 uStack_308;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_300;
  runtime_mapextra *prStack_2f8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_2f0;
  runtime_mapextra *prStack_2e8;
  internal_abi_Type *local_2e0;
  string *local_2d8;
  internal_abi_Type *local_2d0;
  unsafe_Pointer local_2c8;
  internal_abi_Type *local_2c0;
  string *local_2b8;
  runtime__type *local_2b0;
  unsafe_Pointer local_2a8;
  internal_abi_Type *local_2a0;
  string *local_298;
  internal_abi_Type *local_290;
  unsafe_Pointer local_288;
  internal_abi_Type *local_280;
  string *local_278;
  internal_abi_Type *local_270;
  unsafe_Pointer local_268;
  internal_abi_Type *local_260;
  string *local_258;
  string *local_250;
  undefined8 local_248;
  internal_abi_Type *local_240;
  string *local_238;
  internal_abi_Type *local_230;
  unsafe_Pointer local_228;
  char *local_220;
  undefined1 local_218 [24];
  uint64 *local_200;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1a8;
  undefined1 local_1a0 [40];
  undefined8 *local_178;
  int local_170;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_120;
  runtime_mapextra *aprStack_118 [10];
  undefined1 local_c8 [48];
  uint8 *local_98;
  int local_90;
  char *local_88;
  int local_80;
  undefined8 local_68;
  undefined8 local_60;
  undefined8 local_58;
  string local_30;
  
  pvVar20 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)0x0;
  prVar21 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int samples@[???]
                       Unresolved local var:
                       app/internal/web/service/images_service/entity.ImagesAdsPictureParam *
                       &reply@[???]
                       Unresolved local var: bool modelCheckOk@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool hitRange@[???]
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
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseResponse
                       preReportRet@[???]
                       Unresolved local var: uint8 * ~R1.ptr@[???]
                       Unresolved local var: int ~R1.len@[???] */
  while (auStack_48e + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar9 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  if (*(int *)(iVar9 + 0x40) == 0) {
    local_450 = 0;
    local_458 = 0;
    local_430._152_8_ = (uint8 *)0x0;
    peVar18 = extraout_RDI;
  }
  else {
    iVar9 = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
    local_430._208_8_ = *(undefined8 *)(iVar9 + 0x48);
    r.tab = (io_Reader_itab *)
            runtime::runtime_convI2I
                      (&io::io_Reader___Interface_type,*(runtime_itab **)(iVar9 + 0x40));
    r.data = (unsafe_Pointer)local_430._208_8_;
    mVar33 = io::io_ReadAll(r);
    peVar18 = mVar33.~r1.tab;
    local_450 = mVar33.~r0.cap;
    local_458 = mVar33.~r0.len;
    local_430._152_8_ = mVar33.~r0.array;
  }
  local_430._200_8_ =
       (*(code *)prStack0000000000000010[10].inter)
                 (pvStack0000000000000018,local_458,local_450,peVar18);
  local_430._104_8_ = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (((bytes_Buffer *)local_430._104_8_)->buf).len = local_458;
  (((bytes_Buffer *)local_430._104_8_)->buf).cap = local_450;
  (((bytes_Buffer *)local_430._104_8_)->buf).array = (uint8 *)local_430._152_8_;
  rVar22.data = (unsafe_Pointer)local_430._104_8_;
  rVar22.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar22 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,rVar22);
  if (rVar22.tab == (runtime_itab *)0x0) {
    local_430._224_8_ = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    local_430._232_8_ = local_430._104_8_;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,local_430 + 0xe0);
    prVar16 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_430._240_8_ = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    local_430._248_8_ = local_430._104_8_;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,local_430 + 0xf0);
    prVar16 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_430._200_8_ + 0x40) = prVar16;
  *(unsafe_Pointer *)(local_430._200_8_ + 0x48) = pvVar10;
  local_430._216_8_ =
       runtime::runtime_newobject
                 (&app/internal/web/service/images_service/entity::
                   app_internal_web_service_images_service_entity_ImagesAdsPictureParam___Struct_type
                   .Type);
                    /* Unresolved local var: error err@[???] */
  auVar23 = (*(code *)prStack0000000000000010[0xd]._type)
                      (pvStack0000000000000018,
                       &app/internal/web/service/images_service/entity::
                        _app_internal_web_service_images_service_entity_ImagesAdsPictureParam___Pointer_type
                       ,local_430._216_8_);
  if (auVar23._0_8_ != 0) {
    auVar23 = (**(code **)(auVar23._0_8_ + 0x18))(auVar23._8_8_);
    local_438 = auVar23._8_8_;
    local_430._208_8_ = auVar23._0_8_;
    auVar23 = (**(code **)&prStack0000000000000010[7].hash)(pvStack0000000000000018);
    local_440 = auVar23._8_8_;
    local_430._192_8_ = auVar23._0_8_;
    local_430._184_8_ = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    sVar25.len = local_438;
    sVar25.str = (char *)local_430._208_8_;
    pvVar10 = runtime::runtime_convTstring(sVar25);
    ((interface___ *)local_430._184_8_)->tab = (interface____itab *)&string___String_type;
    ((interface___ *)local_430._184_8_)->data = pvVar10;
    val_00.len = local_440;
    val_00.str = (char *)local_430._192_8_;
    pvVar10 = runtime::runtime_convTstring(val_00);
    ((interface___ *)local_430._184_8_)[1].tab = (interface____itab *)&string___String_type;
    ((interface___ *)local_430._184_8_)[1].data = pvVar10;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_430._184_8_;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    mVar26.~r1 = 0x3e9;
    mVar26.~r0 = 400;
    mVar26.~r2.len = 0x24;
    mVar26.~r2.str = (uint8 *)s__011199dc;
    return mVar26;
  }
  local_430._200_8_ = (*(code *)prStack0000000000000010[10].inter)(pvStack0000000000000018);
  local_430._96_8_ = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (((bytes_Buffer *)local_430._96_8_)->buf).len = local_458;
  (((bytes_Buffer *)local_430._96_8_)->buf).cap = local_450;
  (((bytes_Buffer *)local_430._96_8_)->buf).array = (uint8 *)local_430._152_8_;
  i.data = (unsafe_Pointer)local_430._96_8_;
  i.tab = &bytes::_bytes_Buffer__implements__io_Reader__itab;
  rVar22 = runtime::runtime_assertI2I2(&io::io_WriterTo___Interface_type,i);
  if (rVar22.tab == (runtime_itab *)0x0) {
    local_430._224_8_ = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    local_430._232_8_ = local_430._96_8_;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloser___Struct_type.Type,local_430 + 0xe0);
    prVar16 = &io::io_nopCloser__implements__io_ReadCloser__itab;
  }
  else {
    local_430._240_8_ = &bytes::_bytes_Buffer__implements__io_Reader__itab;
    local_430._248_8_ = local_430._96_8_;
    pvVar10 = runtime::runtime_convT(&io::io_nopCloserWriterTo___Struct_type.Type,local_430 + 0xf0);
    prVar16 = &io::io_nopCloserWriterTo__implements__io_ReadCloser__itab;
  }
  *(runtime_itab **)(local_430._200_8_ + 0x40) = prVar16;
  *(unsafe_Pointer *)(local_430._200_8_ + 0x48) = pvVar10;
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  sVar24 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  local_448 = sVar24.len;
  local_430._160_8_ = sVar24.str;
  local_120 = pvVar20;
  aprStack_118[0] = prVar21;
  runtime::runtime_duffzero_00474382(aprStack_118);
  vVar3.data = in_stack_fffffffffffffad8;
  vVar3.tab = in_stack_fffffffffffffad0;
  sVar5.len = in_stack_fffffffffffffae8;
  sVar5.str = in_stack_fffffffffffffae0;
  pmVar11 = (*((self->admManageApi).tab)->GetKeyInfo)
                      ((self->admManageApi).data,prStack0000000000000010,vVar3,sVar5);
  local_120 = in_stack_fffffffffffffad0;
  runtime::runtime_duffcopy_004746d0(aprStack_118,auStackY_5b0 + 0x88);
  local_1a8 = local_120;
  runtime::runtime_duffcopy_004746d0(local_1a0,aprStack_118);
  if (pmVar11 ==
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
       *)0x0) {
    if (*(bool **)(local_430._216_8_ + 0x40) != (bool *)0x0) {
      paiVar12 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*paiVar12)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[0].data = &gostr_check_param_part_param_not_allow;
      (*paiVar12)[1].tab = (interface____itab *)&string___String_type;
      (*paiVar12)[1].data = &gostr_safety_checker;
      c_01.data = pvStack0000000000000018;
      c_01.tab = prStack0000000000000010;
      args_00.len = 2;
      args_00.array = (interface___ *)paiVar12;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
      mVar27.~r1 = 0x3e9;
      mVar27.~r0 = 400;
      mVar27.~r2.len = 0x1a;
      mVar27.~r2.str = (uint8 *)s_safety_checker_0110b1e3;
      return mVar27;
    }
    local_438 = local_170;
    iVar9 = 0;
    paVar17 = (app_internal_web_service_images_service_entity_ImagesAdsPictureParam *)
              local_430._216_8_;
    while( true ) {
      bVar19 = SBORROW8(iVar9,local_170);
      iVar2 = iVar9 - local_170;
      if (local_170 <= iVar9) break;
      if (local_178[1] == (paVar17->Model).len) {
        local_440 = iVar9;
        local_430._176_8_ = local_178;
        cVar7 = runtime::runtime_memequal((paVar17->Model).str,*local_178);
        if (cVar7 != '\0') {
          bVar19 = SBORROW8(local_440,local_438);
          iVar2 = local_440 - local_438;
          break;
        }
        iVar9 = local_440;
        local_178 = (undefined8 *)local_430._176_8_;
        paVar17 = (app_internal_web_service_images_service_entity_ImagesAdsPictureParam *)
                  local_430._216_8_;
        local_170 = local_438;
      }
      local_178 = local_178 + 4;
      iVar9 = iVar9 + 1;
    }
    if (bVar19 == iVar2 < 0) {
      local_430._168_8_ = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*(interface___ (*) [2])local_430._168_8_)[0].tab = (interface____itab *)&string___String_type
      ;
      (*(interface___ (*) [2])local_430._168_8_)[0].data = &gostr_check_param_model_not_allow_;
      pvVar10 = runtime::runtime_convTstring(*(string *)local_430._216_8_);
      ((interface___ *)local_430._168_8_)[1].tab = (interface____itab *)&string___String_type;
      ((interface___ *)local_430._168_8_)[1].data = pvVar10;
      c_06.data = pvStack0000000000000018;
      c_06.tab = prStack0000000000000010;
      args_02.len = 2;
      args_02.array = (interface___ *)local_430._168_8_;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_02);
      mVar32.~r1 = 0x3e9;
      mVar32.~r0 = 400;
      mVar32.~r2.len = 0x20;
      mVar32.~r2.str = (uint8 *)s_model_011139c5;
      return mVar32;
    }
  }
  else {
    local_430._144_8_ = extraout_RBX;
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar10 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
                          .Type,&local_1a8);
    v.data = pvVar10;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse___Struct_type
    ;
    mVar33 = encoding/json::encoding_json_Marshal(v);
    local_430._136_8_ = mVar33.~r0.array;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    local_430._120_8_ = app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
    runtime::runtime_duffzero_0047438b(&local_2a0);
    local_280 = &string___String_type;
    local_278 = &gostr_admManageApi_GetKeyInfo_response;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,(uint8 *)local_430._136_8_,mVar33.~r0.len);
    local_268 = runtime::runtime_convTstring(sVar25);
    local_270 = &string___String_type;
    local_260 = &string___String_type;
    local_258 = &gostr_err;
    if (pmVar11 ==
        (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
         *)0x0) {
      local_250 = (string *)0x0;
    }
    else {
      local_250 = (pmVar11->~r0).Message.array;
    }
    local_248 = local_430._144_8_;
    local_240 = &string___String_type;
    local_238 = &gostr_errCode;
    local_228 = runtime::runtime_convT64(val);
    local_230 = &int___Int_type;
    in_stack_fffffffffffffae0 = (char *)0x0;
    in_stack_fffffffffffffad0 = pvVar20;
    in_stack_fffffffffffffad8 = prVar21;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log
              ((go_uber_org_zap_SugaredLogger *)local_430._120_8_);
  }
  local_220 = ((string *)local_430._216_8_)->str;
  runtime::runtime_duffcopy_004746de(local_218,&((string *)local_430._216_8_)->len);
                    /* Unresolved local var: map[int]bool whratioArr@[???]
                       Unresolved local var: bool isOk@[???] */
  local_430._0_8_ = pvVar20;
  local_430._8_8_ = prVar21;
  local_430._288_8_ = pvVar20;
  uStack_308 = prVar21;
  local_300 = pvVar20;
  prStack_2f8 = prVar21;
  local_2f0 = pvVar20;
  prStack_2e8 = prVar21;
  runtime::runtime_duffzero_00474390(&local_458);
  local_300 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)local_430;
  uVar8 = runtime::runtime_fastrand();
  uStack_308 = (runtime_mapextra *)CONCAT44(uVar8,(undefined4)uStack_308);
  puVar13 = runtime::runtime_mapassign_fast64
                      (&map_int_bool___Map_type,(runtime_hmap *)(local_430 + 0x120),0);
  *puVar13 = 1;
  puVar13 = runtime::runtime_mapassign_fast64
                      (&map_int_bool___Map_type,(runtime_hmap *)(local_430 + 0x120),0xa1);
  *puVar13 = 1;
  puVar13 = runtime::runtime_mapassign_fast64
                      (&map_int_bool___Map_type,(runtime_hmap *)(local_430 + 0x120),0x38);
  *puVar13 = 1;
  puVar13 = runtime::runtime_mapassign_fast64
                      (&map_int_bool___Map_type,(runtime_hmap *)(local_430 + 0x120),100);
  *puVar13 = 1;
  puVar13 = runtime::runtime_mapassign_fast64
                      (&map_int_bool___Map_type,(runtime_hmap *)(local_430 + 0x120),0xb2);
  *puVar13 = 1;
  puVar13 = runtime::runtime_mapassign_fast64
                      (&map_int_bool___Map_type,(runtime_hmap *)(local_430 + 0x120),0xeb);
  *puVar13 = 1;
  if ((local_200 == (uint64 *)0x0) ||
     (mVar35 = runtime::runtime_mapaccess2_fast64
                         (&map_int_bool___Map_type,(runtime_hmap *)(local_430 + 0x120),*local_200),
     mVar35.~r1 != false)) {
    bVar19 = false;
    iVar9 = 0;
    local_430._88_8_ = (uint8 *)0x0;
  }
  else {
    bVar19 = true;
    iVar9 = 0x36;
    local_430._88_8_ = &DAT_0112c8da;
  }
  if (bVar19) {
    paiVar15 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar15)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar15)[0].data = &gostr_check_param_range_not_allow_;
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    args_01.len = 1;
    args_01.array = (interface___ *)paiVar15;
    args_01.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args_01);
    mVar31.~r1 = 0x3e9;
    mVar31.~r0 = 400;
    mVar31.~r2.len = iVar9;
    mVar31.~r2.str = (uint8 *)local_430._88_8_;
    return mVar31;
  }
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar24 = app/internal/web/repository/api_repo/adm_manage_api_repo::
           app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction(c_03);
  runtime::runtime_duffzero_00474379(local_c8);
  local_98 = (uint8 *)local_430._160_8_;
  local_90 = local_448;
  local_88 = ((string *)local_430._216_8_)->str;
  local_80 = ((string *)local_430._216_8_)->len;
  local_68 = 1;
  local_58 = 0x200;
  local_60 = 0x200;
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_30 = sVar24;
  runtime::runtime_duffcopy_004746c2(auStackY_5b0 + 0x80,&local_98);
  vVar4.data = in_stack_fffffffffffffad8;
  vVar4.tab = in_stack_fffffffffffffad0;
  aVar6.KeyVal.len = in_stack_fffffffffffffae8;
  aVar6.KeyVal.str = in_stack_fffffffffffffae0;
  aVar6.Model.str = (char *)in_stack_fffffffffffffaf0._0_8_;
  aVar6.Model.len = in_stack_fffffffffffffaf0._8_8_;
  aVar6.UseTokensReq = in_stack_fffffffffffffaf0._16_8_;
  aVar6.UseTokensRep = in_stack_fffffffffffffaf0._24_8_;
  aVar6.Images = in_stack_fffffffffffffaf0._32_8_;
  aVar6.ImgW = in_stack_fffffffffffffaf0._40_8_;
  aVar6.ImgH = in_stack_fffffffffffffaf0._48_8_;
  aVar6.ReqId.str = (char *)in_stack_fffffffffffffaf0._56_8_;
  aVar6.ReqId.len = in_stack_fffffffffffffaf0._64_8_;
  aVar6.UserId.str = (char *)in_stack_fffffffffffffaf0._72_8_;
  aVar6.UserId.len = in_stack_fffffffffffffaf0._80_8_;
  aVar6.Action.str = (char *)in_stack_fffffffffffffaf0._88_8_;
  aVar6.Action.len = in_stack_fffffffffffffaf0._96_8_;
  aVar6.Quality.str = (char *)in_stack_fffffffffffffaf0._104_8_;
  aVar6.Quality.len = in_stack_fffffffffffffaf0._112_8_;
  aVar6.OrgId = in_stack_fffffffffffffaf0._120_8_;
  mVar34 = (*pPVar1)(self_00,vVar4,aVar6);
  local_430._144_8_ = mVar34.~r1.data;
  peVar18 = mVar34.~r1.tab;
  local_430._280_8_ = mVar34.~r0.Data.Pid;
  local_430._272_8_ = mVar34.~r0.Message.len;
  local_430._264_8_ = mVar34.~r0.Message.str;
  local_430._256_8_ = mVar34.~r0.Errno;
  if (peVar18 == (error_itab *)0x0) {
    if (local_430._256_8_ == 0x7598) {
      psVar14 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ec);
      mVar29.~r1 = 0x3ec;
      mVar29.~r0 = 0x191;
      mVar29.~r2 = *psVar14;
      return mVar29;
    }
    if (local_430._256_8_ == 0x7597) {
      psVar14 = runtime::runtime_mapaccess1_fast64
                          (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText
                           ,0x3ee);
      mVar28.~r1 = 0x3ee;
      mVar28.~r0 = 0x191;
      mVar28.~r2 = *psVar14;
      return mVar28;
    }
    pvVar10 = runtime::runtime_convT64(local_430._280_8_);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar10);
  }
  else {
                    /* Unresolved local var: []uint8 keyInfoByte@[???] */
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    pvVar10 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
                          .Type,local_430 + 0x100);
    v_00.data = pvVar10;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse___Struct_type
    ;
    mVar33 = encoding/json::encoding_json_Marshal(v_00);
    local_430._128_8_ = mVar33.~r0.array;
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    local_430._112_8_ = app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_04);
    runtime::runtime_duffzero_0047438b(&local_300);
    local_2e0 = &string___String_type;
    local_2d8 = &gostr_admManageApi_PreReportUse_respon;
    sVar25 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,(uint8 *)local_430._128_8_,mVar33.~r0.len);
    local_2c8 = runtime::runtime_convTstring(sVar25);
    local_2d0 = &string___String_type;
    local_2c0 = &string___String_type;
    local_2b8 = &gostr_err;
    if (peVar18 == (error_itab *)0x0) {
      local_2b0 = (runtime__type *)0x0;
    }
    else {
      local_2b0 = peVar18->_type;
    }
    local_2a8 = (unsafe_Pointer)local_430._144_8_;
    local_2a0 = &string___String_type;
    local_298 = &gostr_errCode;
    local_288 = runtime::runtime_convT64(mVar34.~r2);
    local_290 = &int___Int_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log
              ((go_uber_org_zap_SugaredLogger *)local_430._112_8_);
  }
  mVar30.~r2 = (string)ZEXT816(0);
  mVar30.~r0 = 200;
  mVar30.~r1 = 0;
  return mVar30;
}

