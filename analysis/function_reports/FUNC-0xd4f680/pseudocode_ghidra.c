// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult  (FUNC-0xd4f680, entry 0xd4f680)


/* WARNING: Removing unreachable block (ram,0x00d507a7) */
/* WARNING: Removing unreachable block (ram,0x00d50a0d) */
/* WARNING: Removing unreachable block (ram,0x00d505f9) */
/* WARNING: Removing unreachable block (ram,0x00d4ff79) */
/* WARNING: Removing unreachable block (ram,0x00d4feb6) */
/* WARNING: Removing unreachable block (ram,0x00d505c2) */
/* WARNING: Removing unreachable block (ram,0x00d50973) */
/* WARNING: Removing unreachable block (ram,0x00d50762) */
/* WARNING: Removing unreachable block (ram,0x00d50842) */
/* WARNING: Removing unreachable block (ram,0x00d4f88c) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult(app/internal/web/repository/api_repo/so_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage modelParam, chan_struct_{} replySig, chan_*app/pkg/r3labs/sse.Event
   replyChan, error ~r0, error ~r0, int ~r1, int ~r1)
   Golang function info: {@address 021ca578 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:90
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult(8, struct? {8, 8}, struct?
   {8, 8}, struct? {8, 8, 8}, 8, 8) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string,
   json.RawMessage, chan struct {}, chan *sse.Event) (error, int)
   Golang method in type {@address 00fdf7e0 *so_model_repo.repo} */

multireturn_error_int_
app/internal/web/repository/api_repo/so_model_repo::
app_internal_web_repository_api_repo_so_model_repo___repo__GetResult
          (app_internal_web_repository_api_repo_so_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4,chan_struct___ param_5,chan__sse_Event param_6)

{
  bool bVar1;
  interface___ (*paiVar2) [1];
  github_com_pkg_errors_fundamental *pgVar3;
  int iVar4;
  int iVar5;
  int extraout_RAX;
  time_Duration tVar6;
  int iVar7;
  unsafe_Pointer pvVar8;
  void *self_00;
  int extraout_RCX;
  unsafe_Pointer extraout_RBX;
  int iVar9;
  char *pcVar10;
  uint8 *ptr;
  internal_abi_Type *piVar11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string sVar13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  string val;
  string val_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  string url;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  string sVar14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  context_Context parent;
  error eVar15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  undefined1 auVar16 [16];
  string s_04;
  string format;
  string val_01;
  string val_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  string val_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  multireturn_error_int_ mVar17;
  time_Time tVar18;
  multireturn_context_Context_context_CancelFunc___ mVar19;
  multireturn_error_int_ mVar20;
  multireturn_error_int_ mVar21;
  multireturn_error_int_ mVar22;
  multireturn_error_int_ mVar23;
  multireturn_string_string_ mVar24;
  string a1;
  string substr;
  string substr_00;
  string old;
  string old_00;
  string ky;
  string substr_01;
  multireturn_unsafe_Pointer_bool_ mVar25;
  string new;
  string new_00;
  __interface___ args;
  __func__app_pkg_r3labs_sse_Client_ opts;
  __any a;
  __interface___ args_00;
  __interface___ args_01;
  string a0;
  __interface___ _Var26;
  __interface___ _Var27;
  string a2;
  time_Time tVar28;
  app_internal_web_repository_api_repo_so_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  encoding_json_RawMessage param_4_spill;
  chan_struct___ param_5_spill;
  undefined1 auStackY_ca8 [128];
  string in_stack_fffffffffffff3d8;
  string in_stack_fffffffffffff3e8;
  undefined1 local_ba8 [389];
  char local_a23 [3];
  int local_a20;
  int local_a18;
  int local_a10;
  int local_a08;
  uint64 local_a00;
  int local_9f8;
  int local_9f0;
  int local_9e8;
  runtime_itab *local_9e0;
  int local_9d8;
  int local_9d0;
  int local_9c8;
  int local_9c0;
  int local_9b8;
  int local_9b0;
  int64 local_9a8;
  uint64 local_9a0;
  uint8 local_998 [32];
  char *local_978;
  uint8 *local_970;
  uint8 *local_968;
  char *local_960;
  char *local_958;
  char *local_950;
  void *local_948;
  uint8 *local_940;
  unsafe_Pointer local_938;
  app_pkg_r3labs_sse_Client *local_930;
  uint8 *local_928;
  uint8 *local_920;
  interface___ (*local_918) [2];
  interface___ (*local_910) [2];
  char *local_908;
  uint8 (*local_900) [2];
  uint8 (*local_8f8) [3];
  context_Context_itab *local_8f0;
  time_Location *local_8e8;
  github_com_pkg_errors_stack *local_8e0;
  go_uber_org_zap_SugaredLogger *local_8d8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_8d0;
  app_pkg_r3labs_sse_Event *local_8c8;
  sync_Once *local_8c0;
  internal_abi_Type *local_8b8;
  github_com_pkg_errors_fundamental *pgStack_8b0;
  code *local_8a8;
  bytes_Buffer *pbStack_8a0;
  internal_abi_Type *local_898;
  unsafe_Pointer pvStack_890;
  uint64 local_888;
  int64 local_880;
  time_Location *local_878;
  undefined **local_870;
  code **ppcStack_868;
  code **local_860;
  code **ppcStack_858;
  internal_abi_Type *local_850;
  string *psStack_848;
  internal_abi_Type *local_840;
  unsafe_Pointer pvStack_838;
  code *local_830;
  char *pcStack_828;
  undefined8 local_820;
  string local_818;
  code *local_808;
  char *pcStack_800;
  undefined8 local_7f8;
  char *local_7f0;
  undefined8 uStack_7e8;
  undefined8 local_7e0;
  char *pcStack_7d8;
  int local_7d0;
  undefined *puStack_7c8;
  undefined8 local_7c0;
  unsafe_Pointer pvStack_7b8;
  internal_abi_Type *local_7b0;
  unsafe_Pointer pvStack_7a8;
  double local_7a0;
  char *pcStack_798;
  int local_790;
  char *pcStack_788;
  int local_780;
  uint8 *puStack_778;
  int local_770;
  undefined8 uStack_768;
  undefined8 local_760;
  char *pcStack_758;
  int local_750;
  char *pcStack_748;
  int local_740;
  string sStack_738;
  undefined8 uStack_728;
  code *local_720;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_718;
  void *local_710;
  char *local_708;
  int local_700;
  char *local_6f8;
  char *local_6f0;
  uint64 *local_6e8;
  uint8 *local_6e0;
  int local_6d8;
  uint64 *local_6d0;
  int local_6c8;
  uint8 *local_6c0;
  int local_6b8;
  undefined1 *local_6b0;
  sync_Once *local_6a8;
  chan_struct___ local_6a0;
  chan__sse_Event local_698;
  undefined1 local_690 [16];
  char *local_680;
  int local_678;
  undefined1 local_550 [320];
  undefined1 local_410 [248];
  runtime_hmap *local_318;
  undefined1 local_210 [512];
  internal_abi_Type *local_10;
  
  iVar7 = param_4.len;
  ptr = param_4.array;
  self_00 = param_2.data;
                    /* Unresolved local var: sync.Once * &once@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Client * client@[???]
                       Unresolved local var: int created@[???]
                       Unresolved local var: int timeout@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string domain@[???]
                       Unresolved local var: string path@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: string innerModelType@[DW_OP_reg5(RDI); DW_OP_piece: 8;
                       DW_OP_reg4(RSI); DW_OP_piece: 8]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string requestId@[???]
                       Unresolved local var: string apikeyShort@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???]
                       Unresolved local var: time.Time sTime@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfg@[???]
                       Unresolved local var: int64 modelWordMaxIntervalCost@[???]
                       Unresolved local var: bool isChinese@[???]
                       Unresolved local var: bool isFirst@[???] */
  iVar9 = param_3.len;
  pcVar10 = param_3.str;
  piVar11 = (internal_abi_Type *)0x0;
  pvVar8 = (unsafe_Pointer)0x0;
  while (local_ba8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_a23[2] = 0;
  local_a20 = 0;
  local_8d0 = param_2.tab;
  local_8b8 = piVar11;
  pgStack_8b0 = pvVar8;
  local_10 = piVar11;
  local_8c0 = runtime::runtime_newobject(&sync::sync_Once___Struct_type.Type);
  c.data = self_00;
  c.tab = (runtime_itab *)local_8d0;
  local_8d8 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
  local_850 = &string___String_type;
  psStack_848 = &gostr_get_so_model_params_;
  local_840 = piVar11;
  pvStack_838 = pvVar8;
  sVar12 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,ptr,iVar7);
  pvStack_838 = runtime::runtime_convTstring(sVar12);
  local_840 = &string___String_type;
  _Var26.len = 2;
  _Var26.array = (interface___ *)&local_850;
  _Var26.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_8d8,_Var26);
  c_00.data = self_00;
  c_00.tab = (runtime_itab *)local_8d0;
  sVar14.len = 8;
  sVar14.str = (uint8 *)"so_model";
  mVar24 = app_internal_web_repository_api_repo_so_model_repo_getDomain(c_00,sVar14,(string)param_3)
  ;
  local_a08 = mVar24.~r1.len;
  local_968 = mVar24.~r1.str;
  local_9d8 = mVar24.~r0.len;
  local_940 = mVar24.~r0.str;
  if (local_9d8 == 0) {
    paiVar2 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar2)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar2)[0].data = &gostr_get_model_type_domain_err_not_ex;
    c_01.data = self_00;
    c_01.tab = (runtime_itab *)local_8d0;
    args.len = 1;
    args.array = (interface___ *)paiVar2;
    args.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args);
    local_8e0 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar3 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar3->msg).len = 0x23;
    (pgVar3->msg).str = "get model type domain err,not exist";
    pgVar3->stack = (github_com_pkg_errors_stack *)local_8e0;
    mVar17.~r0.data = pgVar3;
    mVar17.~r0.tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    mVar17.~r1 = 0x279c;
    return mVar17;
  }
  sVar12.len = 7;
  sVar12.str = "?model=";
  sVar12 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,(string)mVar24.~r0,sVar12,param_3);
  if (local_a08 != 0) {
    a1.len = local_a08;
    a1.str = (char *)local_968;
    a0.len = local_9d8;
    a0.str = (char *)local_940;
    a2.len = 7;
    a2.str = "?model=";
    sVar12 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,a2,param_3);
  }
  local_9c0 = sVar12.len;
  local_920 = (uint8 *)sVar12.str;
  runtime::runtime_convTstring(sVar12);
  (*local_8d0->Set)(self_00,in_stack_fffffffffffff3d8,(interface___)in_stack_fffffffffffff3e8);
  runtime::runtime_duffzero_0047433d(local_550);
  mVar23.~r0.tab =
       (*((self->admManageApi).tab)->GetModelConfig)
                 ((self->admManageApi).data,local_8d0,
                  (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffff3d8,
                  in_stack_fffffffffffff3e8);
  runtime::runtime_duffcopy_00474628(local_550,auStackY_ca8 + 0x80);
  runtime::runtime_duffcopy_00474628(local_690,local_550);
  if (mVar23.~r0.tab !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
       *)0x0) {
    mVar23.~r0.data = extraout_RBX;
    mVar23.~r1 = extraout_RCX;
    return mVar23;
  }
  local_950 = pcVar10;
  local_9e8 = iVar9;
  if (local_678 != 0) {
    local_950 = local_680;
    local_9e8 = local_678;
  }
  s.len = local_9c0;
  s.str = (char *)local_920;
  new.len = local_9e8;
  new.str = local_950;
  sVar12 = strings::strings_Replace(s,param_3,new,-1);
  local_9c0 = sVar12.len;
  local_920 = (uint8 *)sVar12.str;
  s_00.len = local_9d8;
  s_00.str = (char *)local_940;
  substr.len = 7;
  substr.str = "mod_glm";
  iVar4 = strings::strings_Index(s_00,substr);
  if (iVar4 < 0) {
    sVar13.len = local_9c0;
    sVar13.str = (char *)local_920;
  }
  else {
    s_01.len = local_9e8;
    s_01.str = local_950;
    substr_00.len = 1;
    substr_00.str = "-";
    iVar4 = strings::strings_Index(s_01,substr_00);
    if (iVar4 < 0) {
      sVar13.len = local_9c0;
      sVar13.str = (char *)local_920;
    }
    else {
      s_02.len = local_9e8;
      s_02.str = local_950;
      old.len = 1;
      old.str = "-";
      new_00.len = 1;
      new_00.str = "_";
      sVar12 = strings::strings_Replace(s_02,old,new_00,-1);
      s_03.len = local_9c0;
      s_03.str = (char *)local_920;
      old_00.len = local_9e8;
      old_00.str = local_950;
      sVar13 = strings::strings_Replace(s_03,old_00,sVar12,-1);
    }
  }
  local_9c0 = sVar13.len;
  local_920 = (uint8 *)sVar13.str;
  c_02.data = self_00;
  c_02.tab = (runtime_itab *)local_8d0;
  local_8d8 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
  local_850 = &string___String_type;
  psStack_848 = &gostr_get_so_model_api_;
  val.len = local_9c0;
  val.str = (char *)local_920;
  local_840 = piVar11;
  pvStack_838 = pvVar8;
  pvStack_838 = runtime::runtime_convTstring(val);
  local_840 = &string___String_type;
  _Var27.len = 2;
  _Var27.array = (interface___ *)&local_850;
  _Var27.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_8d8,_Var27);
  runtime::runtime_convTstring(param_3);
  (*local_8d0->Set)(self_00,in_stack_fffffffffffff3d8,(interface___)in_stack_fffffffffffff3e8);
  val_00.len = local_9e8;
  val_00.str = local_950;
  runtime::runtime_convTstring(val_00);
  (*local_8d0->Set)(self_00,in_stack_fffffffffffff3d8,(interface___)in_stack_fffffffffffff3e8);
  c_03.data = self_00;
  c_03.tab = (runtime_itab *)local_8d0;
  sStack_738 = app/internal/pkg/intid::app_internal_pkg_intid_ModelString(c_03);
  local_760 = 0x3ff0000000000000;
  pcStack_748 = "Model Usage";
  local_740 = 0xb;
  uStack_728 = 1;
  pcStack_758 = pcVar10;
  local_750 = iVar9;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  local_808 = 
  app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_ClientRequestHeader_func3;
  local_7f8 = 0xc;
  pcStack_800 = "Content-Type";
  uStack_7e8 = 0x10;
  local_7f0 = "application/json";
  c_04.data = self_00;
  c_04.tab = (runtime_itab *)local_8d0;
  local_818 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_04);
  local_830 = 
  app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_ClientRequestHeader_func4;
  local_820 = 3;
  pcStack_828 = "sid";
  pbStack_8a0 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbStack_8a0->buf).len = iVar7;
  (pbStack_8a0->buf).cap = param_4.cap;
  (pbStack_8a0->buf).array = ptr;
  local_8a8 = 
  app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_ClientRequestBody_func5;
  local_870 = &
              PTR_app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_ClientRequestMethodPost_func2_019c0a48
  ;
  ppcStack_868 = &local_808;
  local_860 = &local_830;
  ppcStack_858 = &local_8a8;
  url.len = local_9c0;
  url.str = local_920;
  opts.len = 4;
  opts.array = (func__app_pkg_r3labs_sse_Client_ ***)&local_870;
  opts.cap = 4;
  local_930 = app/pkg/r3labs/sse::app_pkg_r3labs_sse_NewClient(url,opts);
  (local_930->ReconnectStrategy).tab =
       (runtime_itab *)
       &gopkg.in/cenkalti/backoff.v1::_backoff_StopBackOff__implements__backoff_BackOff__itab;
  (local_930->ReconnectStrategy).data = &runtime_zerobase;
  local_a23[0] = '\x01';
  tVar18 = time::time_Now();
  local_878 = tVar18.loc;
  local_880 = tVar18.ext;
  local_888 = tVar18.wall;
  tVar18 = time::time_Now();
  local_8e8 = tVar18.loc;
  local_9a8 = tVar18.ext;
  local_9a0 = tVar18.wall;
  local_a23[1] = 0;
  c_05.data = self_00;
  c_05.tab = (runtime_itab *)local_8d0;
  local_9d0 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_05);
  c_06.data = self_00;
  c_06.tab = (runtime_itab *)local_8d0;
  sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_06);
  local_a10 = sVar14.len;
  local_970 = sVar14.str;
  c_07.data = self_00;
  c_07.tab = (runtime_itab *)local_8d0;
  sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_07);
  local_9c8 = sVar14.len;
  local_928 = sVar14.str;
  local_a00 = 0;
  c_08.data = self_00;
  c_08.tab = (runtime_itab *)local_8d0;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_08);
  local_7a0 = (double)iVar5;
  pcStack_788 = "Token Usage";
  local_780 = 0xb;
  puStack_778 = local_928;
  local_770 = local_9c8;
  uStack_768 = 1;
  pcStack_798 = pcVar10;
  local_790 = iVar9;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_ca8 + 0x80);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX == 0) {
    ky.len = 0x17;
    ky.str = "so_model_stream_timeout";
                    /* Unresolved local var: int timeoutTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar25 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_318,ky);
    if ((mVar25.~r1 == false) || (iVar5 = *(int *)mVar25.~r0, iVar5 < 1)) {
      iVar5 = 600;
    }
  }
  else {
    iVar5 = 600;
  }
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar19 = context::context_WithTimeout(parent,iVar5 * 1000000000);
  local_10 = (internal_abi_Type *)mVar19.~r1;
  local_938 = mVar19.~r0.data;
  local_8f0 = mVar19.~r0.tab;
  local_a23[2] = 1;
  runtime::runtime_duffzero_00474379(&local_750);
  local_720 = app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_func1;
  local_718 = local_8d0;
  local_6f8 = local_a23 + 1;
  local_6f0 = local_a23;
  local_6e8 = &local_888;
  local_6d8 = local_9c8;
  local_6e0 = local_928;
  local_6d0 = &local_a00;
  local_6c8 = local_9d0;
  local_6b8 = local_a10;
  local_6c0 = local_970;
  local_6b0 = local_690;
  local_6a8 = local_8c0;
  local_698 = param_6;
  local_710 = self_00;
  local_708 = pcVar10;
  local_700 = iVar9;
  local_6a0 = param_5;
  runtime::runtime_slicebytetostring(&local_998,ptr,iVar7);
  eVar15 = app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__SubscribeWithContext
                     ((app_pkg_r3labs_sse_Client *)local_930);
  local_948 = eVar15.data;
  local_9e0 = eVar15.tab;
  tVar18 = time::time_Now();
  tVar28.ext = local_9a8;
  tVar28.wall = local_9a0;
  tVar28.loc = (time_Location *)local_8e8;
  tVar6 = time::time_Time_Sub((time_Time)tVar18,tVar28);
  runtime::runtime_convT64(tVar6 / 1000000);
  (*local_8d0->Set)(self_00,in_stack_fffffffffffff3d8,(interface___)in_stack_fffffffffffff3e8);
  runtime::runtime_convT64(local_a00);
  (*local_8d0->Set)(self_00,in_stack_fffffffffffff3d8,(interface___)in_stack_fffffffffffff3e8);
  if ((local_a23[0] != '\0') &&
     (ctx.data = self_00, ctx.tab = (runtime_itab *)local_8d0,
     bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx), !bVar1)) {
    local_7e0 = 0x3ff0000000000000;
    puStack_7c8 = &DAT_010fb438;
    local_7c0 = 0xd;
    pcStack_7d8 = pcVar10;
    local_7d0 = iVar9;
    pvStack_7b8 = pvVar8;
    local_7b0 = piVar11;
    pvStack_7a8 = pvVar8;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  }
  local_8f8 = runtime::runtime_newobject(&_3_uint8___Array_type.Type);
  *(uint8 *)((int)local_8f8 + 0) = 0x65;
  *(uint8 *)((int)local_8f8 + 1) = 0x6e;
  (*local_8f8)[2] = 100;
  local_900 = runtime::runtime_newobject(&_2_uint8___Array_type.Type);
  *local_900 = (uint8  [2])0x6b6f;
  local_8c8 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (local_8c8->Event).len = 3;
  (local_8c8->Event).cap = 3;
  (local_8c8->Event).array = *local_8f8;
  (local_8c8->Data).len = 2;
  (local_8c8->Data).cap = 2;
  (local_8c8->Data).array = *local_900;
  runtime::runtime_chansend1(param_6,&local_8c8);
  if (local_9e0 == (runtime_itab *)0x0) {
    local_a20 = 0;
    local_a23[2] = 0;
    local_8b8 = piVar11;
    pgStack_8b0 = pvVar8;
    (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
    mVar22.~r0.data = pgStack_8b0;
    mVar22.~r0.tab = (error_itab *)local_8b8;
    mVar22.~r1 = local_a20;
    return mVar22;
  }
  auVar16 = (*(code *)local_9e0->fun[0])(local_948);
  local_a18 = auVar16._8_8_;
  local_978 = auVar16._0_8_;
  sVar12 = net/http::net_http_StatusText(0x1ad);
  s_04.len = local_a18;
  s_04.str = local_978;
  iVar7 = strings::strings_Index(s_04,sVar12);
  if (-1 < iVar7) {
    local_898 = piVar11;
    pvStack_890 = pvVar8;
    pvStack_890 = runtime::runtime_convTstring(param_3);
    local_898 = &string___String_type;
    format.len = 0xb;
    format.str = "%s gpu busy";
    a.len = 1;
    a.array = (any *)&local_898;
    a.cap = 1;
    sVar12 = fmt::fmt_Sprintf(format,a);
    local_9b0 = sVar12.len;
    local_8f0 = (context_Context_itab *)sVar12.str;
    auVar16 = (*(code *)local_9e0->fun[0])(local_948);
    local_9b8 = auVar16._8_8_;
    local_908 = auVar16._0_8_;
    local_910 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val_01.len = local_9b0;
    val_01.str = (char *)local_8f0;
    pvVar8 = runtime::runtime_convTstring(val_01);
    (*local_910)[0].tab = (interface____itab *)&string___String_type;
    (*local_910)[0].data = pvVar8;
    val_02.len = local_9b8;
    val_02.str = local_908;
    pvVar8 = runtime::runtime_convTstring(val_02);
    (*local_910)[1].tab = (interface____itab *)&string___String_type;
    (*local_910)[1].data = pvVar8;
    c_09.data = self_00;
    c_09.tab = (runtime_itab *)local_8d0;
    args_00.len = 2;
    args_00.array = (interface___ *)local_910;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_09,args_00);
    auVar16 = (*(code *)local_9e0->fun[0])(local_948);
    local_9f0 = auVar16._8_8_;
    local_958 = auVar16._0_8_;
    local_8e0 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgStack_8b0 = runtime::runtime_newobject
                            (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type
                              .Type);
    (pgStack_8b0->msg).len = local_9f0;
    (pgStack_8b0->msg).str = local_958;
    pgStack_8b0->stack = (github_com_pkg_errors_stack *)local_8e0;
    local_8b8 = (internal_abi_Type *)
                &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_a20 = 0x279f;
    local_a23[2] = 0;
    (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
    mVar20.~r0.data = pgStack_8b0;
    mVar20.~r0.tab = (error_itab *)local_8b8;
    mVar20.~r1 = local_a20;
    return mVar20;
  }
  sVar12 = (string)(*(code *)local_9e0->fun[0])(local_948);
  substr_01.len = 0x10;
  substr_01.str = "context canceled";
  iVar7 = strings::strings_Index(sVar12,substr_01);
  if (iVar7 < 0) {
    auVar16 = (*(code *)local_9e0->fun[0])(local_948);
    local_9b0 = auVar16._8_8_;
    local_8f0 = auVar16._0_8_;
    local_918 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_918)[0].tab = (interface____itab *)&string___String_type;
    (*local_918)[0].data = &gostr_request_360so_err_;
    val_03.len = local_9b0;
    val_03.str = (char *)local_8f0;
    pvVar8 = runtime::runtime_convTstring(val_03);
    (*local_918)[1].tab = (interface____itab *)&string___String_type;
    (*local_918)[1].data = pvVar8;
    c_10.data = self_00;
    c_10.tab = (runtime_itab *)local_8d0;
    args_01.len = 2;
    args_01.array = (interface___ *)local_918;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_10,args_01);
  }
  auVar16 = (*(code *)local_9e0->fun[0])(local_948);
  local_9f8 = auVar16._8_8_;
  local_960 = auVar16._0_8_;
  local_8e0 = github.com/pkg/errors::github_com_pkg_errors_callers();
  pgStack_8b0 = runtime::runtime_newobject
                          (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                            Type);
  (pgStack_8b0->msg).len = local_9f8;
  (pgStack_8b0->msg).str = local_960;
  pgStack_8b0->stack = (github_com_pkg_errors_stack *)local_8e0;
  local_8b8 = (internal_abi_Type *)
              &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
  local_a20 = 0x279d;
  local_a23[2] = 0;
  (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
  mVar21.~r0.data = pgStack_8b0;
  mVar21.~r0.tab = (error_itab *)local_8b8;
  mVar21.~r1 = local_a20;
  return mVar21;
}

