// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getCompletionTokens  (FUNC-0xe25480, entry 0xe25480)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).getCompletionTokens(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string model, string message, int
   ~r0)
   Golang function info: {@address 021e9bc8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4423
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).getCompletionTokens(8, struct? {8, 8}, struct?
   {8, 8}, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service) getCompletionTokens(???)
   ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

int app/internal/web/service/chat_service::
    app_internal_web_service_chat_service___service__getCompletionTokens
              (app_internal_web_service_chat_service_service *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string sVar3;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ReportUseParam
  aVar4;
  string sVar5;
  int iVar6;
  uint64 val;
  unsafe_Pointer pvVar7;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar8;
  go_uber_org_zap_SugaredLogger *self_00;
  time_Duration tVar9;
  void *in_RCX;
  runtime_itab *in_RBX;
  undefined8 uVar10;
  undefined8 uVar11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  any v;
  time_Time tVar12;
  __byte val_00;
  multireturn_int_error_int_ mVar13;
  multireturn___byte_error_ mVar14;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ReportUseResponse_error_int_
  mVar15;
  string field;
  string field_00;
  __interface___ _Var16;
  __interface___ _Var17;
  __interface___ _Var18;
  time_Time tVar19;
  app_internal_web_service_chat_service_service *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffffee8;
  unsafe_Pointer in_stack_fffffffffffffef0;
  char *in_stack_fffffffffffffef8;
  int in_stack_ffffffffffffff00;
  char *in_stack_ffffffffffffff08;
  int in_stack_ffffffffffffff10;
  string in_stack_ffffffffffffff20;
  int64 local_98;
  uint64 local_90;
  uint8 *local_88;
  time_Location *local_80;
  go_uber_org_zap_SugaredLogger *local_78;
  internal_abi_Type *local_70;
  string *psStack_68;
  internal_abi_Type *local_60;
  string *psStack_58;
  internal_abi_SliceType *local_50;
  unsafe_Pointer pvStack_48;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_40;
  unsafe_Pointer pvStack_38;
  uint64 local_30;
  int local_28;
  undefined8 uStack_20;
  string local_18;
  
  uVar10 = 0;
  uVar11 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
                    /* Unresolved local var: int tokenNum@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ReportUseParam
                       reportUseParams@[???] */
  while (&local_98 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  c_07.data = pvStack0000000000000018;
  c_07.tab = prStack0000000000000010;
  iVar6 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_07);
  if (iVar6 < 1) {
    vVar1.data = in_stack_fffffffffffffef0;
    vVar1.tab = in_stack_fffffffffffffee8;
    sVar3.len = in_stack_ffffffffffffff00;
    sVar3.str = in_stack_fffffffffffffef8;
    sVar5.len = in_stack_ffffffffffffff10;
    sVar5.str = in_stack_ffffffffffffff08;
    mVar13 = (*((self->soModelTokenize).tab)->GetResult)
                       ((self->soModelTokenize).data,vVar1,sVar3,sVar5);
    val = mVar13.~r0;
  }
  else {
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    val = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c);
  }
  pvVar7 = runtime::runtime_convT64(val);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"completion_tokens",0x11,&int___Int_type,pvVar7);
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  field.len = 0xd;
  field.str = (uint8 *)"prompt_tokens";
  iVar6 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_00,field);
  pvVar7 = runtime::runtime_convT64(iVar6 + val);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"total_tokens",0xc,&int___Int_type,pvVar7);
  c_01.data = pvStack0000000000000018;
  c_01.tab = prStack0000000000000010;
  local_78 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
  local_60 = &string___String_type;
  psStack_58 = &gostr_get_completion_tokenize_;
  local_50 = (internal_abi_SliceType *)uVar10;
  pvStack_48 = (unsafe_Pointer)uVar11;
  pvStack_48 = runtime::runtime_convT64(val);
  local_50 = (internal_abi_SliceType *)&int___Int_type;
  _Var16.len = 2;
  _Var16.array = (interface___ *)&local_60;
  _Var16.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_78,_Var16);
  tVar12 = time::time_Now();
  local_80 = tVar12.loc;
  local_98 = tVar12.ext;
  local_90 = tVar12.wall;
  c_02.data = pvStack0000000000000018;
  c_02.tab = prStack0000000000000010;
  pvVar8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
           app/internal/pkg/intid::app_internal_pkg_intid_AdmPreReportUsePidInt(c_02);
  c_03.data = pvStack0000000000000018;
  c_03.tab = prStack0000000000000010;
  field_00.len = 0xd;
  field_00.str = (uint8 *)"prompt_tokens";
  pvVar7 = (unsafe_Pointer)app_internal_web_service_chat_service_getTraceFieldDataInt(c_03,field_00)
  ;
  c_04.data = pvStack0000000000000018;
  c_04.tab = prStack0000000000000010;
  iVar6 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_04);
  c_05.data = pvStack0000000000000018;
  c_05.tab = prStack0000000000000010;
  local_18 = app/internal/pkg/intid::app_internal_pkg_intid_IpString(c_05);
  vVar2.data = pvVar7;
  vVar2.tab = pvVar8;
  aVar4.UseTokensReq = iVar6;
  aVar4.Pid = val;
  aVar4.UseTokensRep = uVar11;
  aVar4.PromptCacheHitTokens = (int)local_18.str;
  aVar4.Images = local_18.len;
  aVar4.IP = in_stack_ffffffffffffff20;
  local_40 = pvVar8;
  pvStack_38 = pvVar7;
  local_30 = val;
  local_28 = iVar6;
  uStack_20 = uVar11;
  mVar15 = (*((self->admManageApi).tab)->ReportUse)((self->admManageApi).data,vVar2,aVar4);
  if (mVar15.~r0._24_8_ != 0) {
                    /* Unresolved local var: []uint8 tmpReportParamJson@[???] */
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                         ::
                         app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ReportUseParam___Struct_type
                         .Type,&local_40);
    v.data = pvVar7;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
             app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ReportUseParam___Struct_type
    ;
    mVar14 = encoding/json::encoding_json_Marshal(v);
    val_00.cap = mVar14.~r0.cap;
    val_00.len = mVar14.~r0.len;
    local_88 = mVar14.~r0.array;
    c_06.data = pvStack0000000000000018;
    c_06.tab = prStack0000000000000010;
    local_78 = (go_uber_org_zap_SugaredLogger *)
               app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_06);
    local_60 = &string___String_type;
    psStack_58 = &gostr_request_param;
    val_00.array = local_88;
    local_50 = (internal_abi_SliceType *)uVar10;
    pvStack_48 = (unsafe_Pointer)uVar11;
    pvStack_48 = runtime::runtime_convTslice(val_00);
    local_50 = &__uint8___Slice_type;
    _Var17.len = 2;
    _Var17.array = (interface___ *)&local_60;
    _Var17.cap = 2;
    self_00 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_78,_Var17);
    local_70 = &string___String_type;
    psStack_68 = &gostr_ReportUse_fallback;
    _Var18.len = 1;
    _Var18.array = (interface___ *)&local_70;
    _Var18.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(self_00,_Var18);
  }
  tVar12 = time::time_Now();
  tVar19.ext = local_98;
  tVar19.wall = local_90;
  tVar19.loc = (time_Location *)local_80;
  tVar9 = time::time_Time_Sub((time_Time)tVar12,tVar19);
  pvVar7 = runtime::runtime_convT64(tVar9 / 1000000);
  (**(code **)&prStack0000000000000010[0xb].hash)
            (pvStack0000000000000018,"report_cost",0xb,&int64___Int64_type,pvVar7);
  return val;
}

