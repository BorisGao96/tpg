// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).preReportUse  (FUNC-0xdff2e0, entry 0xdff2e0)


/* WARNING: Removing unreachable block (ram,0x00dffaed) */
/* WARNING: Removing unreachable block (ram,0x00dffbd0) */
/* WARNING: Removing unreachable block (ram,0x00dff7e3) */
/* WARNING: Removing unreachable block (ram,0x00dffcb0) */
/* WARNING: Removing unreachable block (ram,0x00dffd90) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).preReportUse(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, sync.Map * dispatchMap, int ~r0, int
   ~r1, string ~r2)
   Golang function info: {@address 021e89f0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:953
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).preReportUse(8, struct? {8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*service) preReportUse(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_int_int_string_
app/internal/web/service/chat_service::app_internal_web_service_chat_service___service__preReportUse
          (app_internal_web_service_chat_service_service *self)

{
  void *self_00;
  PreReportUse *pPVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  uint64 val;
  int iVar6;
  unsafe_Pointer pvVar7;
  go_uber_org_zap_SugaredLogger *pgVar8;
  string *psVar9;
  interface___ (*paiVar10) [2];
  void *in_RCX;
  runtime_itab *in_RBX;
  sync_Map *in_RDI;
  undefined8 uVar11;
  undefined8 uVar12;
  string sVar13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  string sVar14;
  string sVar15;
  string sVar16;
  any v;
  any v_00;
  multireturn_int_int_string_ mVar17;
  multireturn_int_int_string_ mVar18;
  multireturn_int_int_string_ mVar19;
  multireturn_int_int_string_ mVar20;
  multireturn_int_int_string_ mVar21;
  multireturn_int_int_string_ mVar22;
  multireturn_int_int_string_ mVar23;
  multireturn_int_int_string_ mVar24;
  multireturn_int_int_string_ mVar25;
  multireturn___byte_error_ mVar26;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseResponse_error_int_
  mVar27;
  interface___ iVar28;
  interface___ iVar29;
  interface___ iVar30;
  interface___ iVar31;
  interface___ iVar32;
  interface___ iVar33;
  interface___ iVar34;
  interface___ iVar35;
  interface___ iVar36;
  string substr;
  string substr_00;
  interface___ iVar37;
  interface___ iVar38;
  interface___ iVar39;
  interface___ iVar40;
  interface___ iVar41;
  interface___ iVar42;
  interface___ iVar43;
  interface___ iVar44;
  interface___ iVar45;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  __interface___ _Var46;
  __interface___ _Var47;
  __interface___ _Var48;
  __interface___ _Var49;
  app_internal_web_service_chat_service_service *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined1 auStackY_2a8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffdd8;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam
  in_stack_fffffffffffffde8;
  undefined1 auStack_186 [190];
  internal_abi_Type *local_c8;
  string *psStack_c0;
  internal_abi_Type *local_b8;
  string *psStack_b0;
  internal_abi_SliceType *local_a8;
  unsafe_Pointer pvStack_a0;
  string local_98;
  string local_88;
  int local_78;
  int local_70;
  string local_50;
  string local_40;
  
  uVar11 = 0;
  uVar12 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int length@[???]
                       Unresolved local var: int n@[???]
                       Unresolved local var: int defaultMaxTokens@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string apiKey@[???]
                       Unresolved local var: string userId@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PreReportUseParam
                       preReportParam@[???] */
  while (auStack_186 + -0x22 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  c_12.data = pvStack0000000000000018;
  c_12.tab = prStack0000000000000010;
  sVar13 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_12);
  c.data = pvStack0000000000000018;
  c.tab = prStack0000000000000010;
  iVar3 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c);
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionsParamNInt(c_00);
  c_01.data = pvStack0000000000000018;
  c_01.tab = prStack0000000000000010;
  sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_ParamUserString(c_01);
  c_02.data = pvStack0000000000000018;
  c_02.tab = prStack0000000000000010;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionsDefaultMaxTokens(c_02);
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  sVar15 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_03);
  c_04.data = pvStack0000000000000018;
  c_04.tab = prStack0000000000000010;
  sVar16 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_04);
  runtime::runtime_duffzero_00474379(&local_c8);
  self_00 = (self->admManageApi).data;
  pPVar1 = ((self->admManageApi).tab)->PreReportUse;
  local_78 = iVar3;
  local_70 = iVar4 * iVar5;
  local_50 = sVar16;
  local_98 = sVar13;
  local_40 = sVar14;
  local_88 = sVar15;
  runtime::runtime_duffcopy_004746c2(auStackY_2a8 + 0x80,&local_98);
  mVar27 = (*pPVar1)(self_00,in_stack_fffffffffffffdd8,in_stack_fffffffffffffde8);
  val = mVar27.~r0.Errno;
  if (mVar27.~r1.tab != (error_itab *)0x0) {
    if (local_88.len < 6) {
      cVar2 = '\0';
    }
    else {
      cVar2 = runtime::runtime_memequal
                        (local_88.str,"360GPT",6,mVar27.~r0.Data.Pid,mVar27.~r1.tab,mVar27.~r1.data)
      ;
    }
    if (cVar2 == '\0') {
      substr.len = 6;
      substr.str = "360gpt";
      iVar6 = strings::strings_Index((string)local_88,substr);
      if (iVar6 < 0) {
        iVar29.data = runtime_staticuint64s + 1;
        iVar29.tab = (interface____itab *)&bool___Bool_type;
        iVar38.data = &gostr_1_0;
        iVar38.tab = (interface____itab *)&string___String_type;
        sync::sync___Map__Swap(in_RDI,iVar38,iVar29);
        psVar9 = runtime::runtime_mapaccess1_fast64
                           (&map_int_string___Map_type,
                            (runtime_hmap *)app_internal_web_code_codeText,mVar27.~r2);
        mVar18.~r1 = mVar27.~r2;
        mVar18.~r0 = 500;
        mVar18.~r2 = *psVar9;
        return mVar18;
      }
    }
                    /* Unresolved local var: []uint8 tmpPreReportParamJson@[???] */
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
                         .Type,&local_98);
    v.data = pvVar7;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
    ;
    mVar26 = encoding/json::encoding_json_Marshal(v);
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    pgVar8 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_05);
    local_b8 = &string___String_type;
    psStack_b0 = &gostr_request_param;
    local_a8 = (internal_abi_SliceType *)uVar11;
    pvStack_a0 = (unsafe_Pointer)uVar12;
    pvStack_a0 = runtime::runtime_convTslice(mVar26.~r0);
    local_a8 = &__uint8___Slice_type;
    _Var46.len = 2;
    _Var46.array = (interface___ *)&local_b8;
    _Var46.cap = 2;
    pgVar8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(pgVar8,_Var46);
    local_c8 = &string___String_type;
    psStack_c0 = &gostr_PreReportUse_fallback;
    _Var47.len = 1;
    _Var47.array = (interface___ *)&local_c8;
    _Var47.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar8,_Var47);
    iVar28.data = runtime_staticuint64s + 1;
    iVar28.tab = (interface____itab *)&bool___Bool_type;
    iVar37.data = &gostr_1_1;
    iVar37.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(in_RDI,iVar37,iVar28);
    mVar17.~r2 = (string)ZEXT816(0);
    mVar17.~r0 = 200;
    mVar17.~r1 = 0;
    return mVar17;
  }
  if (val == 0x7598) {
    paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar10)[0].data = &gostr_pre_report_apikey_not_enough;
    pvVar7 = runtime::runtime_convT64(0x7598);
    (*paiVar10)[1].tab = (interface____itab *)&int___Int_type;
    (*paiVar10)[1].data = pvVar7;
    c_11.data = pvStack0000000000000018;
    c_11.tab = prStack0000000000000010;
    args_03.len = 2;
    args_03.array = (interface___ *)paiVar10;
    args_03.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_11,args_03);
    iVar36.data = runtime_staticuint64s + 1;
    iVar36.tab = (interface____itab *)&bool___Bool_type;
    iVar45.data = &gostr_1_0;
    iVar45.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(in_RDI,iVar45,iVar36);
    psVar9 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ec);
    mVar25.~r1 = 0x3ec;
    mVar25.~r0 = 0x191;
    mVar25.~r2 = *psVar9;
    return mVar25;
  }
  if (val == 0x7597) {
    paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar10)[0].data = &gostr_pre_report_apikey_day_limit;
    pvVar7 = runtime::runtime_convT64(0x7597);
    (*paiVar10)[1].tab = (interface____itab *)&int___Int_type;
    (*paiVar10)[1].data = pvVar7;
    c_10.data = pvStack0000000000000018;
    c_10.tab = prStack0000000000000010;
    args_02.len = 2;
    args_02.array = (interface___ *)paiVar10;
    args_02.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_10,args_02);
    iVar35.data = runtime_staticuint64s + 1;
    iVar35.tab = (interface____itab *)&bool___Bool_type;
    iVar44.data = &gostr_1_0;
    iVar44.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(in_RDI,iVar44,iVar35);
    psVar9 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ee);
    mVar24.~r1 = 0x3ee;
    mVar24.~r0 = 0x191;
    mVar24.~r2 = *psVar9;
    return mVar24;
  }
  if (val == 0x7595) {
    paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar10)[0].data = &gostr_pre_report_apikey_not_exist;
    pvVar7 = runtime::runtime_convT64(0x7595);
    (*paiVar10)[1].tab = (interface____itab *)&int___Int_type;
    (*paiVar10)[1].data = pvVar7;
    c_09.data = pvStack0000000000000018;
    c_09.tab = prStack0000000000000010;
    args_01.len = 2;
    args_01.array = (interface___ *)paiVar10;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_09,args_01);
    iVar34.data = runtime_staticuint64s + 1;
    iVar34.tab = (interface____itab *)&bool___Bool_type;
    iVar43.data = &gostr_1_0;
    iVar43.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(in_RDI,iVar43,iVar34);
    psVar9 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3ef);
    mVar23.~r1 = 0x3ef;
    mVar23.~r0 = 0x191;
    mVar23.~r2 = *psVar9;
    return mVar23;
  }
  if (val == 0x7596) {
    paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar10)[0].data = &gostr_pre_report_apikey_expire;
    pvVar7 = runtime::runtime_convT64(0x7596);
    (*paiVar10)[1].tab = (interface____itab *)&int___Int_type;
    (*paiVar10)[1].data = pvVar7;
    c_08.data = pvStack0000000000000018;
    c_08.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)paiVar10;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_08,args_00);
    iVar33.data = runtime_staticuint64s + 1;
    iVar33.tab = (interface____itab *)&bool___Bool_type;
    iVar42.data = &gostr_1_0;
    iVar42.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(in_RDI,iVar42,iVar33);
    psVar9 = runtime::runtime_mapaccess1_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                        0x3f0);
    mVar22.~r1 = 0x3f0;
    mVar22.~r0 = 0x191;
    mVar22.~r2 = *psVar9;
    return mVar22;
  }
  if (val == 0) {
    pvVar7 = runtime::runtime_convT64(mVar27.~r0.Data.Pid);
    (**(code **)&prStack0000000000000010[0xb].hash)
              (pvStack0000000000000018,"adm_pre_report_use_pid",0x16,&int___Int_type,pvVar7);
    iVar32.data = runtime_staticuint64s + 1;
    iVar32.tab = (interface____itab *)&bool___Bool_type;
    iVar41.data = &gostr_1_1;
    iVar41.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(in_RDI,iVar41,iVar32);
    mVar21.~r2 = (string)ZEXT816(0);
    mVar21.~r0 = 200;
    mVar21.~r1 = 0;
    return mVar21;
  }
  paiVar10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*paiVar10)[0].tab = (interface____itab *)&string___String_type;
  (*paiVar10)[0].data = &gostr_pre_report_error_unknown;
  pvVar7 = runtime::runtime_convT64(val);
  (*paiVar10)[1].tab = (interface____itab *)&int___Int_type;
  (*paiVar10)[1].data = pvVar7;
  c_06.data = pvStack0000000000000018;
  c_06.tab = prStack0000000000000010;
  args.len = 2;
  args.array = (interface___ *)paiVar10;
  args.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args);
  if (local_88.len < 6) {
    cVar2 = '\0';
  }
  else {
    cVar2 = runtime::runtime_memequal(local_88.str,"360GPT",6);
  }
  if (cVar2 == '\0') {
    substr_00.len = 6;
    substr_00.str = "360gpt";
    iVar6 = strings::strings_Index((string)local_88,substr_00);
    if (iVar6 < 0) {
      iVar31.data = runtime_staticuint64s + 1;
      iVar31.tab = (interface____itab *)&bool___Bool_type;
      iVar40.data = &gostr_1_0;
      iVar40.tab = (interface____itab *)&string___String_type;
      sync::sync___Map__Swap(in_RDI,iVar40,iVar31);
      psVar9 = runtime::runtime_mapaccess1_fast64
                         (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                          0x3eb);
      mVar20.~r1 = 0x3eb;
      mVar20.~r0 = 500;
      mVar20.~r2 = *psVar9;
      return mVar20;
    }
  }
                    /* Unresolved local var: []uint8 tmpPreReportParamJson@[???] */
  pvVar7 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                       ::
                       app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
                       .Type,&local_98);
  v_00.data = pvVar7;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
              app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PreReportUseParam___Struct_type
  ;
  mVar26 = encoding/json::encoding_json_Marshal(v_00);
  c_07.data = pvStack0000000000000018;
  c_07.tab = prStack0000000000000010;
  pgVar8 = (go_uber_org_zap_SugaredLogger *)
           app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_07);
  local_b8 = &string___String_type;
  psStack_b0 = &gostr_request_param;
  local_a8 = (internal_abi_SliceType *)uVar11;
  pvStack_a0 = (unsafe_Pointer)uVar12;
  pvStack_a0 = runtime::runtime_convTslice(mVar26.~r0);
  local_a8 = &__uint8___Slice_type;
  _Var48.len = 2;
  _Var48.array = (interface___ *)&local_b8;
  _Var48.cap = 2;
  pgVar8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(pgVar8,_Var48);
  local_c8 = &string___String_type;
  psStack_c0 = &gostr_PreReportUse_fallback;
  _Var49.len = 1;
  _Var49.array = (interface___ *)&local_c8;
  _Var49.cap = 1;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar8,_Var49);
  iVar30.data = runtime_staticuint64s + 1;
  iVar30.tab = (interface____itab *)&bool___Bool_type;
  iVar39.data = &gostr_1_1;
  iVar39.tab = (interface____itab *)&string___String_type;
  sync::sync___Map__Swap(in_RDI,iVar39,iVar30);
  mVar19.~r2 = (string)ZEXT816(0);
  mVar19.~r0 = 200;
  mVar19.~r1 = 0;
  return mVar19;
}

