// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult  (FUNC-0xd340c0, entry 0xd340c0)


/* WARNING: Removing unreachable block (ram,0x00d34938) */
/* WARNING: Removing unreachable block (ram,0x00d357c4) */
/* WARNING: Removing unreachable block (ram,0x00d3572a) */
/* WARNING: Removing unreachable block (ram,0x00d35fa7) */
/* WARNING: Removing unreachable block (ram,0x00d35b82) */
/* WARNING: Removing unreachable block (ram,0x00d35df9) */
/* WARNING: Removing unreachable block (ram,0x00d35c89) */
/* WARNING: Removing unreachable block (ram,0x00d35583) */
/* WARNING: Removing unreachable block (ram,0x00d35035) */
/* WARNING: Removing unreachable block (ram,0x00d34e8c) */
/* WARNING: Removing unreachable block (ram,0x00d34c96) */
/* WARNING: Removing unreachable block (ram,0x00d347ca) */
/* WARNING: Removing unreachable block (ram,0x00d343cd) */
/* WARNING: Removing unreachable block (ram,0x00d346c9) */
/* WARNING: Removing unreachable block (ram,0x00d347e9) */
/* WARNING: Removing unreachable block (ram,0x00d34c26) */
/* WARNING: Removing unreachable block (ram,0x00d34f64) */
/* WARNING: Removing unreachable block (ram,0x00d3554c) */
/* WARNING: Removing unreachable block (ram,0x00d35d23) */
/* WARNING: Removing unreachable block (ram,0x00d35e6d) */
/* WARNING: Removing unreachable block (ram,0x00d35ad3) */
/* WARNING: Removing unreachable block (ram,0x00d35f62) */
/* WARNING: Removing unreachable block (ram,0x00d36055) */
/* WARNING: Removing unreachable block (ram,0x00d356e5) */
/* WARNING: Removing unreachable block (ram,0x00d348f3) */
/* WARNING: Removing unreachable block (ram,0x00d349ac) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage modelParam, chan_struct_{} replySig, chan_*app/pkg/r3labs/sse.Event
   replyChan, error ~r0, error ~r0, int ~r1, int ~r1)
   Golang function info: {@address 021c8550 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:122
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8, 8}, 8, 8) ???
   Golang signature [from_rtti_method]: func (*repo) GetResult(core.Context, string,
   json.RawMessage, chan struct {}, chan *sse.Event) (error, int)
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_error_int_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult
          (app_internal_web_repository_api_repo_openai_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4,chan_struct___ param_5,chan__sse_Event param_6)

{
  int *piVar1;
  net_http_Transport *pnVar2;
  char cVar3;
  int extraout_RAX;
  uint8 *puVar4;
  int iVar5;
  net_http_Client *pnVar6;
  net_http_Header h;
  github_com_pkg_errors_fundamental *pgVar7;
  runtime_hmap *h_00;
  char *pcVar8;
  undefined8 *puVar9;
  int extraout_RAX_00;
  time_Duration tVar10;
  int iVar11;
  unsafe_Pointer pvVar12;
  void *self_00;
  string *dstPtr;
  uint uVar13;
  int iVar14;
  char *pcVar15;
  uint64 uVar16;
  internal_abi_Type *piVar17;
  runtime_mapextra *prVar18;
  string sVar19;
  any v;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  string val;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  context_Context parent;
  error eVar21;
  undefined1 auVar22 [16];
  string s;
  string format;
  string val_00;
  string val_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  string s_00;
  string format_00;
  error eVar23;
  string format_01;
  string val_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  string val_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  string val_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  string val_05;
  string val_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  multireturn_error_int_ mVar24;
  __string _Var25;
  time_Time tVar26;
  multireturn_context_Context_context_CancelFunc___ mVar27;
  multireturn_error_int_ mVar28;
  __byte _Var29;
  multireturn_error_int_ mVar30;
  multireturn_error_int_ mVar31;
  multireturn_error_int_ mVar32;
  multireturn_error_int_ mVar33;
  multireturn_error_int_ mVar34;
  multireturn___byte_error_ mVar35;
  any v_00;
  string a1;
  any v_01;
  string s_01;
  string s_02;
  string s_03;
  string ky;
  string a0;
  string a0_00;
  string s_04;
  string s_05;
  string s_06;
  multireturn_unsafe_Pointer_bool_ mVar36;
  __interface___ _Var37;
  __interface___ _Var38;
  __func__app_pkg_r3labs_sse_Client_ opts;
  __interface___ args;
  __any a;
  __interface___ args_00;
  __any a_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  __interface___ args_04;
  time_Time tVar39;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  encoding_json_RawMessage param_4_spill;
  chan_struct___ param_5_spill;
  undefined1 auStackY_cd8 [128];
  string in_stack_fffffffffffff3a8;
  interface___ in_stack_fffffffffffff3b8;
  undefined1 local_bd8 [390];
  undefined1 local_a52;
  undefined1 local_a51;
  int local_a50;
  uint local_a48;
  int local_a40;
  uint local_a38;
  int local_a30;
  uint local_a28;
  int local_a20;
  int local_a18;
  uint local_a10;
  uint local_a08;
  uint local_a00;
  uint64 local_9f8;
  int local_9f0;
  int local_9e8;
  int local_9e0;
  int local_9d8;
  uint local_9d0;
  int local_9c8;
  runtime_itab *local_9c0;
  int local_9b8;
  int local_9b0;
  int local_9a8;
  int local_9a0;
  int local_998;
  int64 local_990;
  uint64 local_988;
  int local_980;
  uint8 local_978 [32];
  uint8 local_958 [32];
  uint8 local_938 [32];
  char *local_918;
  undefined8 *local_910;
  string *local_908;
  char *local_900;
  char *local_8f8;
  char *local_8f0;
  char *local_8e8;
  char *local_8e0;
  char *local_8d8;
  char *local_8d0;
  char *local_8c8;
  char *local_8c0;
  char *local_8b8;
  net_http_Header local_8b0;
  void *local_8a8;
  unsafe_Pointer local_8a0;
  app_pkg_r3labs_sse_Client *local_898;
  uint8 *local_890;
  uint8 *local_888;
  uint8 *local_880;
  interface___ (*local_878) [3];
  interface___ (*local_870) [2];
  interface___ (*local_868) [2];
  interface___ (*local_860) [1];
  interface___ (*local_858) [2];
  char *local_850;
  uint8 (*local_848) [2];
  uint8 (*local_840) [3];
  time_Location *local_838;
  runtime_hmap *local_830;
  string *local_828;
  github_com_pkg_errors_stack *local_820;
  interface___ (*local_818) [3];
  context_Context_itab *local_810;
  go_uber_org_zap_SugaredLogger *local_808;
  app_internal_web_repository_api_repo_openai_model_repo_repo *local_800;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_7f8;
  app_pkg_r3labs_sse_Event *local_7f0;
  sync_Once *local_7e8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams
  *local_7e0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  *local_7d8;
  internal_abi_Type *local_7d0;
  runtime_mapextra *prStack_7c8;
  code *local_7c0;
  bytes_Buffer *pbStack_7b8;
  internal_abi_Type *local_7b0;
  runtime_mapextra *prStack_7a8;
  uint64 local_7a0;
  int64 local_798;
  time_Location *local_790;
  internal_abi_Type *local_788;
  string *psStack_780;
  internal_abi_Type *local_778;
  runtime_mapextra *prStack_770;
  code *local_768;
  char *pcStack_760;
  undefined8 local_758;
  string local_750;
  code *local_740;
  char *pcStack_738;
  undefined8 local_730;
  string local_728;
  code *local_718;
  char *pcStack_710;
  undefined8 local_708;
  string local_700;
  code *local_6f0;
  char *pcStack_6e8;
  undefined8 local_6e0;
  char *local_6d8;
  undefined8 uStack_6d0;
  undefined1 local_6c8 [16];
  internal_abi_Type *local_6b8;
  runtime_mapextra *prStack_6b0;
  internal_abi_Type *local_6a8;
  runtime_mapextra *prStack_6a0;
  undefined **local_698;
  code **ppcStack_690;
  code **local_688;
  code **ppcStack_680;
  code **local_678;
  code **ppcStack_670;
  double local_668;
  char *pcStack_660;
  int local_658;
  char *pcStack_650;
  int local_648;
  uint8 *puStack_640;
  int local_638;
  undefined8 uStack_630;
  runtime_hiter local_628;
  internal_abi_Type *local_5c8;
  runtime_mapextra *prStack_5c0;
  chan_struct___ local_5b8;
  undefined1 *local_5b0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_5a8;
  void *local_5a0;
  uint64 *local_598;
  char *local_590;
  int local_588;
  uint8 *local_580;
  int local_578;
  uint64 *local_570;
  chan__sse_Event local_568;
  internal_abi_Type local_560 [7];
  undefined1 local_410 [248];
  runtime_hmap *local_318;
  char *local_270;
  int local_268;
  char local_25f;
  undefined1 local_210 [512];
  internal_abi_Type *local_10;
  
  iVar11 = param_4.cap;
  v.data = param_4.len;
  puVar4 = param_4.array;
  self_00 = param_2.data;
                    /* Unresolved local var: sync.Once * &once@[???]
                       Unresolved local var: bool useAscendSafetyReplyModel@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Client * client@[???]
                       Unresolved local var: int timeout@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: string scene@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: string saasApikey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string apikeyShort@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfg@[???]
                       Unresolved local var: time.Time sTime@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int64 modelWordMaxIntervalCost@[???]
                       Unresolved local var: int ~R0.len@[???]
                       Unresolved local var: bool isFirst@[???] */
  iVar14 = param_3.len;
  pcVar15 = param_3.str;
  piVar17 = (internal_abi_Type *)0x0;
  prVar18 = (runtime_mapextra *)0x0;
  while (local_bd8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_a51 = 0;
  local_a50 = 0;
  local_800 = self;
  local_7f8 = param_2.tab;
  local_7d0 = piVar17;
  prStack_7c8 = prVar18;
  local_10 = piVar17;
  local_7e8 = runtime::runtime_newobject(&sync::sync_Once___Struct_type.Type);
  if (iVar14 == 0x1f) {
    runtime::runtime_memequal(pcVar15,"360gpt-turbo-32k-responsibility",0x1f);
  }
  sVar19 = app_internal_web_repository_api_repo_openai_model_repo___repo__getDomain(local_800);
  local_9a0 = sVar19.len;
  local_880 = sVar19.str;
  if (local_9a0 == 0) {
    c_03.data = self_00;
    c_03.tab = (runtime_itab *)local_7f8;
    sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_03);
    local_980 = sVar19.len;
    local_810 = (context_Context_itab *)sVar19.str;
    local_818 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_818)[0].tab = (interface____itab *)&string___String_type;
    (*local_818)[0].data = &gostr_request_openai_api_route_not_fou;
    pvVar12 = runtime::runtime_convTstring(param_3);
    (*local_818)[1].tab = (interface____itab *)&string___String_type;
    (*local_818)[1].data = pvVar12;
    sVar20.len = local_980;
    sVar20.str = (char *)local_810;
    pvVar12 = runtime::runtime_convTstring(sVar20);
    (*local_818)[2].tab = (interface____itab *)&string___String_type;
    (*local_818)[2].data = pvVar12;
    c_04.data = self_00;
    c_04.tab = (runtime_itab *)local_7f8;
    args.len = 3;
    args.array = (interface___ *)local_818;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_04,args);
    local_820 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar7 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar7->msg).len = 0x21;
    (pgVar7->msg).str = &DAT_01116397;
    pgVar7->stack = (github_com_pkg_errors_stack *)local_820;
    mVar24.~r0.data = pgVar7;
    mVar24.~r0.tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    mVar24.~r1 = 0x2794;
    return mVar24;
  }
  runtime::runtime_convTstring((string)sVar19);
  (*local_7f8->Set)(self_00,in_stack_fffffffffffff3a8,in_stack_fffffffffffff3b8);
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_cd8 + 0x80);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: string saasKey@[???] */
    local_a30 = 0;
    if (local_268 != 0) {
      local_a30 = local_268;
    }
    local_900 = (char *)0x0;
    if (local_268 != 0) {
      local_900 = local_270;
    }
  }
  else {
    local_25f = '\0';
    local_a30 = 0;
    local_900 = (char *)0x0;
  }
  if (local_25f != '\0') {
    if (iVar14 == 0x1f) {
      cVar3 = runtime::runtime_memequal(pcVar15,"360gpt-turbo-32k-responsibility",0x1f);
    }
    else {
      cVar3 = '\0';
    }
    if (cVar3 != '\0') {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiModelParams
                       * &modelParamStruct@[???] */
      local_7e0 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Struct_type
                              .Type);
      v_00.data = local_7e0;
      v_00.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Pointer_type
      ;
      encoding/json::encoding_json_Unmarshal((__byte)param_4,v_00);
      (local_7e0->Model).len = 0xe;
      (local_7e0->Model).str = &DAT_010fc691;
      pvVar12 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Struct_type
                            .Type,local_7e0);
      v.data = pvVar12;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Struct_type
      ;
      mVar35 = encoding/json::encoding_json_Marshal(v);
      iVar11 = mVar35.~r0.cap;
      v.data = mVar35.~r0.len;
      puVar4 = mVar35.~r0.array;
    }
  }
  c.data = self_00;
  c.tab = (runtime_itab *)local_7f8;
  local_9b8 = v.data;
  local_9b0 = iVar11;
  local_890 = puVar4;
  local_808 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
  local_788 = &string___String_type;
  psStack_780 = &gostr_get_openai_model_params_;
  local_778 = piVar17;
  prStack_770 = prVar18;
  sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_890,local_9b8);
  prStack_770 = runtime::runtime_convTstring(sVar20);
  local_778 = &string___String_type;
  _Var37.len = 2;
  _Var37.array = (interface___ *)&local_788;
  _Var37.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_808,_Var37);
  local_6f0 = 
  app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestHeader_func3
  ;
  local_6e0 = 0xc;
  pcStack_6e8 = "Content-Type";
  uStack_6d0 = 0x10;
  local_6d8 = "application/json";
  c_00.data = self_00;
  c_00.tab = (runtime_itab *)local_7f8;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
  a0.len = 7;
  a0.str = "Bearer ";
  local_700 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,(string)sVar19);
  local_718 = 
  app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestHeader_func4
  ;
  local_708 = 0xd;
  pcStack_710 = "Authorization";
  c_01.data = self_00;
  c_01.tab = (runtime_itab *)local_7f8;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_RealOrgIdInt(c_01);
  local_728 = strconv::strconv_FormatInt(iVar5,10);
  local_740 = 
  app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestHeader_func5
  ;
  local_730 = 0x13;
  pcStack_738 = "360GPT-Organization";
  c_02.data = self_00;
  c_02.tab = (runtime_itab *)local_7f8;
  local_750 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_02);
  local_768 = 
  app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestHeader_func6
  ;
  local_758 = 0xc;
  pcStack_760 = "u-request-id";
  pbStack_7b8 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbStack_7b8->buf).len = local_9b8;
  (pbStack_7b8->buf).cap = local_9b0;
  (pbStack_7b8->buf).array = local_890;
  local_7c0 = 
  app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestBody_func7;
  local_698 = &
              PTR_app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestMethodPost_func2_019c1268
  ;
  ppcStack_690 = &local_6f0;
  local_688 = &local_718;
  ppcStack_680 = &local_740;
  local_678 = &local_768;
  ppcStack_670 = &local_7c0;
  sVar19.len = local_9a0;
  sVar19.str = local_880;
  opts.len = 6;
  opts.array = (func__app_pkg_r3labs_sse_Client_ ***)&local_698;
  opts.cap = 6;
  local_898 = app/pkg/r3labs/sse::app_pkg_r3labs_sse_NewClient(sVar19,opts);
  pnVar6 = runtime::runtime_newobject(&net/http::net_http_Client___Struct_type.Type);
  pnVar2 = app_internal_web_repository_api_repo_openai_model_repo_modelTransport;
  (pnVar6->Transport).tab =
       (net_http_RoundTripper_itab *)
       &net/http::_net_http_Transport__implements__http_RoundTripper__itab;
  (pnVar6->Transport).data = pnVar2;
  local_898->Connection = (net_http_Client *)pnVar6;
                    /* Unresolved local var: string k@[???]
                       Unresolved local var: []string v@[???] */
  h = (*local_7f8->Header)(self_00);
                    /* Unresolved local var: int nv@[???]
                       Unresolved local var: []string vv@[???]
                       Unresolved local var: []string sv@[???]
                       Unresolved local var: net/http.Header h2@[???]
                       Unresolved local var: string k@[???]
                       Unresolved local var: int n@[???] */
  if (h == (net_http_Header)0x0) {
    h_00 = (runtime_hmap *)0x0;
  }
  else {
    local_8b0 = h;
    runtime::runtime_duffzero_0047438b(&local_648);
    runtime::runtime_mapiterinit(&net/http::net_http_Header___Map_type,h,&local_628);
    local_a08 = 0;
    while (local_628.key != (string *)0x0) {
      local_a40 = *(int *)((int)local_628.elem + 8);
      runtime::runtime_mapiternext(&local_628);
      local_a08 = local_a08 + local_a40;
    }
    _Var25 = runtime::runtime_makeslice(&string___String_type,local_a08,local_a08);
    local_828 = _Var25.array;
    iVar11 = local_8b0->count;
    local_6c8._0_8_ = piVar17;
    local_6c8._8_8_ = prVar18;
    local_6b8 = piVar17;
    prStack_6b0 = prVar18;
    local_6a8 = piVar17;
    prStack_6a0 = prVar18;
    if (iVar11 < 9) {
      runtime::runtime_duffzero_00474334(&local_590);
      local_6b8 = local_560;
    }
    local_830 = runtime::runtime_makemap
                          (&net/http::net_http_Header___Map_type,iVar11,(runtime_hmap *)local_6c8);
    runtime::runtime_duffzero_0047438b(&local_648);
    runtime::runtime_mapiterinit(&net/http::net_http_Header___Map_type,local_8b0,&local_628);
    uVar13 = local_a08;
    dstPtr = local_828;
    while (local_628.key != (string *)0x0) {
      local_a38 = uVar13;
      local_908 = dstPtr;
      if (*(unsafe_Pointer *)local_628.elem == (unsafe_Pointer)0x0) {
        puVar9 = runtime::runtime_mapassign_faststr
                           (&net/http::net_http_Header___Map_type,local_830,*(string *)local_628.key
                           );
        puVar9[1] = piVar17;
        puVar9[2] = prVar18;
        *puVar9 = 0;
      }
      else {
        local_9c8 = *(int *)((int)local_628.key + 8);
        local_8b8 = *(char **)local_628.key;
        uVar13 = runtime::runtime_typedslicecopy
                           (&string___String_type,dstPtr,uVar13,*(unsafe_Pointer *)local_628.elem,
                            *(int *)((int)local_628.elem + 8));
        if (local_a38 < uVar13) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicSlice3Acap();
        }
        s_01.len = local_9c8;
        s_01.str = local_8b8;
        local_a00 = uVar13;
        puVar9 = runtime::runtime_mapassign_faststr
                           (&net/http::net_http_Header___Map_type,local_830,s_01);
        puVar9[1] = local_a00;
        puVar9[2] = local_a00;
        *puVar9 = local_908;
        if (local_a38 < local_a00) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicSliceB(local_a00);
        }
        local_a38 = local_a38 - local_a00;
        local_908 = (string *)((int)&local_908->str + (local_a00 << 4 & (int)-local_a38 >> 0x3f));
      }
      runtime::runtime_mapiternext(&local_628);
      uVar13 = local_a38;
      dstPtr = local_908;
    }
    h_00 = local_830;
  }
  runtime::runtime_duffzero_0047438b(&local_648);
  runtime::runtime_mapiterinit(&net/http::net_http_Header___Map_type,h_00,&local_628);
  while (local_628.key != (string *)0x0) {
    local_9d0 = *(int *)((int)local_628.key + 8);
    local_8c0 = *(char **)local_628.key;
    local_910 = *(undefined8 **)local_628.elem;
    if ((int)local_9d0 < 0xc) {
      cVar3 = '\0';
      uVar16 = *(int *)((int)local_628.elem + 8);
    }
    else {
      local_988 = *(int *)((int)local_628.elem + 8);
      cVar3 = runtime::runtime_memequal(local_8c0,"Zhinaoextra-",0xc);
      uVar16 = local_988;
    }
    if ((cVar3 != '\0') && (uVar16 != 0)) {
      if ((int)local_9d0 < 0xc) {
        cVar3 = '\0';
      }
      else {
        cVar3 = runtime::runtime_memequal(local_8c0,"Zhinaoextra-",0xc);
      }
      pcVar8 = local_8c0;
      uVar13 = local_9d0;
      if (cVar3 != '\0') {
        if (local_9d0 < 0xc) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicSliceB(0xc);
        }
        uVar13 = local_9d0 - 0xc;
        pcVar8 = local_8c0 + ((dword)((int)-uVar13 >> 0x3f) & 0xc);
      }
      local_980 = local_910[1];
      local_810 = (context_Context_itab *)*local_910;
      s_02.len = uVar13;
      s_02.str = pcVar8;
      puVar9 = runtime::runtime_mapassign_faststr
                         (&map_string_string___Map_type,(runtime_hmap *)local_898->Headers,s_02);
      puVar9[1] = local_980;
      *puVar9 = local_810;
    }
    runtime::runtime_mapiternext(&local_628);
  }
  if (((iVar14 == 0x1f) &&
      (cVar3 = runtime::runtime_memequal(pcVar15,"360gpt-turbo-32k-responsibility",0x1f),
      cVar3 != '\0')) && (local_a30 != 0)) {
    a1.len = local_a30;
    a1.str = local_900;
    a0_00.len = 7;
    a0_00.str = "Bearer ";
    sVar20 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,a1);
    local_980 = sVar20.len;
    local_810 = (context_Context_itab *)sVar20.str;
    s_03.len = 0xd;
    s_03.str = "Authorization";
    puVar9 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_898->Headers,s_03);
    puVar9[1] = local_980;
    *puVar9 = local_810;
  }
  c_05.data = self_00;
  c_05.tab = (runtime_itab *)local_7f8;
  local_808 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_05);
  local_788 = &string___String_type;
  psStack_780 = &gostr_request_openai_stream_api;
  val.len = local_9a0;
  val.str = (char *)local_880;
  local_778 = piVar17;
  prStack_770 = prVar18;
  prStack_770 = runtime::runtime_convTstring(val);
  local_778 = &string___String_type;
  _Var38.len = 2;
  _Var38.array = (interface___ *)&local_788;
  _Var38.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_808,_Var38);
  (local_898->ReconnectStrategy).tab =
       (runtime_itab *)
       &gopkg.in/cenkalti/backoff.v1::_backoff_StopBackOff__implements__backoff_BackOff__itab;
  (local_898->ReconnectStrategy).data = &runtime_zerobase;
  local_a52 = 1;
  tVar26 = time::time_Now();
  local_790 = tVar26.loc;
  local_798 = tVar26.ext;
  local_7a0 = tVar26.wall;
  tVar26 = time::time_Now();
  local_838 = tVar26.loc;
  local_990 = tVar26.ext;
  local_988 = tVar26.wall;
  c_06.data = self_00;
  c_06.tab = (runtime_itab *)local_7f8;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_06);
  local_9a8 = sVar19.len;
  local_888 = sVar19.str;
  local_9f8 = 0;
  runtime::runtime_convTstring(param_3);
  (*local_7f8->Set)(self_00,in_stack_fffffffffffff3a8,in_stack_fffffffffffff3b8);
  c_07.data = self_00;
  c_07.tab = (runtime_itab *)local_7f8;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_07);
  local_668 = (double)iVar5;
  pcStack_650 = "Token Usage";
  local_648 = 0xb;
  puStack_640 = local_888;
  local_638 = local_9a8;
  uStack_630 = 1;
  pcStack_660 = pcVar15;
  local_658 = iVar14;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_cd8 + 0x80);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX_00 == 0) {
    ky.len = 0x1b;
    ky.str = "openai_model_stream_timeout";
                    /* Unresolved local var: int timeoutTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar36 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_318,ky);
    if ((mVar36.~r1 == false) || (iVar5 = *(int *)mVar36.~r0, iVar5 < 1)) {
      iVar5 = 600;
    }
  }
  else {
    iVar5 = 600;
  }
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar27 = context::context_WithTimeout(parent,iVar5 * 1000000000);
  local_10 = (internal_abi_Type *)mVar27.~r1;
  local_8a0 = mVar27.~r0.data;
  local_810 = mVar27.~r0.tab;
  local_a51 = 1;
  local_5c8 = piVar17;
  prStack_5c0 = prVar18;
  runtime::runtime_duffzero_0047438b(&local_628.offset);
  local_5c8 = (internal_abi_Type *)
              app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_func1;
  prStack_5c0 = (runtime_mapextra *)local_7e8;
  local_5b0 = &local_a52;
  local_5a8 = local_7f8;
  local_598 = &local_7a0;
  local_578 = local_9a8;
  local_580 = local_888;
  local_570 = &local_9f8;
  local_568 = param_6;
  local_5b8 = param_5;
  local_5a0 = self_00;
  local_590 = pcVar15;
  local_588 = iVar14;
  runtime::runtime_slicebytetostring(&local_938,local_890,local_9b8);
  eVar21 = app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__SubscribeWithContext
                     ((app_pkg_r3labs_sse_Client *)local_898);
  local_8a8 = eVar21.data;
  local_9c0 = eVar21.tab;
  tVar26 = time::time_Now();
  tVar39.ext = local_990;
  tVar39.wall = local_988;
  tVar39.loc = (time_Location *)local_838;
  tVar10 = time::time_Time_Sub((time_Time)tVar26,tVar39);
  runtime::runtime_convT64(tVar10 / 1000000);
  (*local_7f8->Set)(self_00,in_stack_fffffffffffff3a8,in_stack_fffffffffffff3b8);
  runtime::runtime_convT64(local_9f8);
  (*local_7f8->Set)(self_00,in_stack_fffffffffffff3a8,in_stack_fffffffffffff3b8);
  local_840 = runtime::runtime_newobject(&_3_uint8___Array_type.Type);
  *(uint8 *)((int)local_840 + 0) = 0x65;
  *(uint8 *)((int)local_840 + 1) = 0x6e;
  (*local_840)[2] = 100;
  local_848 = runtime::runtime_newobject(&_2_uint8___Array_type.Type);
  *local_848 = (uint8  [2])0x6b6f;
  local_7f0 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (local_7f0->Event).len = 3;
  (local_7f0->Event).cap = 3;
  (local_7f0->Event).array = *local_840;
  (local_7f0->Data).len = 2;
  (local_7f0->Data).cap = 2;
  (local_7f0->Data).array = *local_848;
  runtime::runtime_chansend1(param_6,&local_7f0);
  if (local_9c0 == (runtime_itab *)0x0) {
    local_a50 = 0;
    local_a51 = 0;
    local_7d0 = piVar17;
    prStack_7c8 = prVar18;
    (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
    mVar34.~r0.data = prStack_7c8;
    mVar34.~r0.tab = (error_itab *)local_7d0;
    mVar34.~r1 = local_a50;
    return mVar34;
  }
  auVar22 = (*(code *)local_9c0->fun[0])(local_8a8);
  local_a18 = auVar22._8_8_;
  local_8e8 = auVar22._0_8_;
  sVar20 = net/http::net_http_StatusText(0x1ad);
  s.len = local_a18;
  s.str = local_8e8;
  iVar11 = strings::strings_Index(s,sVar20);
  if (-1 < iVar11) {
    local_7b0 = piVar17;
    prStack_7a8 = prVar18;
    prStack_7a8 = runtime::runtime_convTstring(param_3);
    local_7b0 = &string___String_type;
    format.len = 0xb;
    format.str = "%s gpu busy";
    a.len = 1;
    a.array = (any *)&local_7b0;
    a.cap = 1;
    sVar20 = fmt::fmt_Sprintf(format,a);
    local_980 = sVar20.len;
    local_810 = (context_Context_itab *)sVar20.str;
    auVar22 = (*(code *)local_9c0->fun[0])(local_8a8);
    local_998 = auVar22._8_8_;
    local_850 = auVar22._0_8_;
    local_858 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    val_00.len = local_980;
    val_00.str = (char *)local_810;
    pvVar12 = runtime::runtime_convTstring(val_00);
    (*local_858)[0].tab = (interface____itab *)&string___String_type;
    (*local_858)[0].data = pvVar12;
    val_01.len = local_998;
    val_01.str = local_850;
    pvVar12 = runtime::runtime_convTstring(val_01);
    (*local_858)[1].tab = (interface____itab *)&string___String_type;
    (*local_858)[1].data = pvVar12;
    c_08.data = self_00;
    c_08.tab = (runtime_itab *)local_7f8;
    args_00.len = 2;
    args_00.array = (interface___ *)local_858;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_08,args_00);
    auVar22 = (*(code *)local_9c0->fun[0])(local_8a8);
    local_9d8 = auVar22._8_8_;
    local_8c8 = auVar22._0_8_;
    local_820 = github.com/pkg/errors::github_com_pkg_errors_callers();
    prStack_7c8 = (runtime_mapextra *)
                  runtime::runtime_newobject
                            (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type
                              .Type);
    (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).len = local_9d8;
    (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).str = local_8c8;
    ((github_com_pkg_errors_fundamental *)prStack_7c8)->stack =
         (github_com_pkg_errors_stack *)local_820;
    local_7d0 = (internal_abi_Type *)
                &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_a50 = 0x2795;
    local_a51 = 0;
    (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
    mVar28.~r0.data = prStack_7c8;
    mVar28.~r0.tab = (error_itab *)local_7d0;
    mVar28.~r1 = local_a50;
    return mVar28;
  }
  auVar22 = (*(code *)local_9c0->fun[0])(local_8a8);
  local_a20 = auVar22._8_8_;
  local_8f0 = auVar22._0_8_;
  sVar20 = net/http::net_http_StatusText(400);
  s_00.len = local_a20;
  s_00.str = local_8f0;
  iVar11 = strings::strings_Index(s_00,sVar20);
  if (-1 < iVar11) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       * &errorResponse@[???]
                       Unresolved local var: string body@[???]
                       Unresolved local var: error err2@[???] */
    auVar22 = (*(code *)local_9c0->fun[0])(local_8a8);
    local_a28 = auVar22._8_8_;
    local_8f8 = auVar22._0_8_;
    sVar20 = net/http::net_http_StatusText(400);
    local_7b0 = piVar17;
    prStack_7a8 = prVar18;
    prStack_7a8 = runtime::runtime_convTstring(sVar20);
    local_7b0 = &string___String_type;
    format_00.len = 0x20;
    format_00.str = "could not connect to stream: %s ";
    a_00.len = 1;
    a_00.array = (any *)&local_7b0;
    a_00.cap = 1;
    sVar20 = fmt::fmt_Sprintf(format_00,a_00);
    uVar13 = sVar20.len;
    if ((int)local_a28 < (int)uVar13) {
      cVar3 = '\0';
    }
    else {
      local_a10 = uVar13;
      cVar3 = runtime::runtime_memequal(local_8f8,sVar20.str,uVar13);
      uVar13 = local_a10;
    }
    if (cVar3 == '\0') {
      local_918 = local_8f8;
      local_a48 = local_a28;
    }
    else {
      if (local_a28 < uVar13) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceB(uVar13);
      }
      local_918 = local_8f8 + (uVar13 & (int)-(local_a28 - uVar13) >> 0x3f);
      local_a48 = local_a28 - uVar13;
    }
    local_7d8 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                            .Type);
    (local_7d8->Error).Code.str = (char *)0x0;
    (local_7d8->Error).Message.str = (char *)0x0;
    s_04.len = local_a48;
    s_04.str = local_918;
    _Var29 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_04);
    v_01.data = local_7d8;
    v_01.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Pointer_type
    ;
    eVar23 = encoding/json::encoding_json_Unmarshal(_Var29,v_01);
    if (eVar23.tab != (error_itab *)0x0) {
      sVar20 = (*(eVar23.tab)->Error)(eVar23.data);
      local_980 = sVar20.len;
      local_810 = (context_Context_itab *)sVar20.str;
      local_878 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
      (*local_878)[0].tab = (interface____itab *)&string___String_type;
      (*local_878)[0].data = &gostr_unmarshal_openai_stream_response;
      val_05.len = local_980;
      val_05.str = (char *)local_810;
      pvVar12 = runtime::runtime_convTstring(val_05);
      (*local_878)[1].tab = (interface____itab *)&string___String_type;
      (*local_878)[1].data = pvVar12;
      val_06.len = local_a48;
      val_06.str = local_918;
      pvVar12 = runtime::runtime_convTstring(val_06);
      (*local_878)[2].tab = (interface____itab *)&string___String_type;
      (*local_878)[2].data = pvVar12;
      c_12.data = self_00;
      c_12.tab = (runtime_itab *)local_7f8;
      args_04.len = 3;
      args_04.array = (interface___ *)local_878;
      args_04.cap = 3;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_12,args_04);
      s_06.len = local_a48;
      s_06.str = local_918;
      _Var29 = runtime::runtime_stringtoslicebyte(&local_958,s_06);
      sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var29.array,_Var29.len);
      local_9e0 = sVar20.len;
      local_8d0 = sVar20.str;
      local_820 = github.com/pkg/errors::github_com_pkg_errors_callers();
      prStack_7c8 = (runtime_mapextra *)
                    runtime::runtime_newobject
                              (&github.com/pkg/errors::
                                github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).len = local_9e0;
      (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).str = local_8d0;
      ((github_com_pkg_errors_fundamental *)prStack_7c8)->stack =
           (github_com_pkg_errors_stack *)local_820;
      local_7d0 = (internal_abi_Type *)
                  &github.com/pkg/errors::
                   _github_com_pkg_errors_fundamental__implements__error__itab;
      local_a50 = 0x2796;
      local_a51 = 0;
      (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
      mVar33.~r0.data = prStack_7c8;
      mVar33.~r0.tab = (error_itab *)local_7d0;
      mVar33.~r1 = local_a50;
      return mVar33;
    }
    if ((((local_7d8->Error).Code.len == 0xe) &&
        (piVar1 = (int *)(local_7d8->Error).Code.str, *piVar1 == 0x5f746e65746e6f63)) &&
       (((sdword)piVar1[1] == 0x746c6966 && (*(short *)((int)piVar1 + 0xc) == 0x7265)))) {
      (*local_7f8->Set)(self_00,in_stack_fffffffffffff3a8,in_stack_fffffffffffff3b8);
      format_01.len = 0x23;
      format_01.str = "hit azure content management policy";
      sVar20 = fmt::fmt_Sprintf(format_01,(__any)ZEXT824(0));
      local_980 = sVar20.len;
      local_810 = (context_Context_itab *)sVar20.str;
      local_860 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
      val_02.len = local_980;
      val_02.str = (char *)local_810;
      pvVar12 = runtime::runtime_convTstring(val_02);
      (*local_860)[0].tab = (interface____itab *)&string___String_type;
      (*local_860)[0].data = pvVar12;
      c_09.data = self_00;
      c_09.tab = (runtime_itab *)local_7f8;
      args_01.len = 1;
      args_01.array = (interface___ *)local_860;
      args_01.cap = 1;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_09,args_01);
      s_05.len = local_a48;
      s_05.str = local_918;
      _Var29 = runtime::runtime_stringtoslicebyte(&local_978,s_05);
      sVar20 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var29.array,_Var29.len);
      local_9e8 = sVar20.len;
      local_8d8 = sVar20.str;
      local_820 = github.com/pkg/errors::github_com_pkg_errors_callers();
      prStack_7c8 = (runtime_mapextra *)
                    runtime::runtime_newobject
                              (&github.com/pkg/errors::
                                github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).len = local_9e8;
      (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).str = local_8d8;
      ((github_com_pkg_errors_fundamental *)prStack_7c8)->stack =
           (github_com_pkg_errors_stack *)local_820;
      local_7d0 = (internal_abi_Type *)
                  &github.com/pkg/errors::
                   _github_com_pkg_errors_fundamental__implements__error__itab;
      local_a50 = 0x2798;
      local_a51 = 0;
      (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
      mVar30.~r0.data = prStack_7c8;
      mVar30.~r0.tab = (error_itab *)local_7d0;
      mVar30.~r1 = local_a50;
      return mVar30;
    }
    if ((local_7d8->Error).Message.len != 0) {
      local_870 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_870)[0].tab = (interface____itab *)&string___String_type;
      (*local_870)[0].data = &gostr_unmarshal_openai_stream_response;
      val_04.len = local_a48;
      val_04.str = local_918;
      pvVar12 = runtime::runtime_convTstring(val_04);
      (*local_870)[1].tab = (interface____itab *)&string___String_type;
      (*local_870)[1].data = pvVar12;
      c_11.data = self_00;
      c_11.tab = (runtime_itab *)local_7f8;
      args_03.len = 2;
      args_03.array = (interface___ *)local_870;
      args_03.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_11,args_03);
      local_820 = github.com/pkg/errors::github_com_pkg_errors_callers();
      prStack_7c8 = (runtime_mapextra *)
                    runtime::runtime_newobject
                              (&github.com/pkg/errors::
                                github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).len = local_a48;
      (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).str = local_918;
      ((github_com_pkg_errors_fundamental *)prStack_7c8)->stack =
           (github_com_pkg_errors_stack *)local_820;
      local_7d0 = (internal_abi_Type *)
                  &github.com/pkg/errors::
                   _github_com_pkg_errors_fundamental__implements__error__itab;
      local_a50 = 0x2799;
      local_a51 = 0;
      (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
      mVar32.~r0.data = prStack_7c8;
      mVar32.~r0.tab = (error_itab *)local_7d0;
      mVar32.~r1 = local_a50;
      return mVar32;
    }
  }
  auVar22 = (*(code *)local_9c0->fun[0])(local_8a8);
  local_980 = auVar22._8_8_;
  local_810 = auVar22._0_8_;
  local_868 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_868)[0].tab = (interface____itab *)&string___String_type;
  (*local_868)[0].data = &gostr_request_openai_err_;
  val_03.len = local_980;
  val_03.str = (char *)local_810;
  pvVar12 = runtime::runtime_convTstring(val_03);
  (*local_868)[1].tab = (interface____itab *)&string___String_type;
  (*local_868)[1].data = pvVar12;
  c_10.data = self_00;
  c_10.tab = (runtime_itab *)local_7f8;
  args_02.len = 2;
  args_02.array = (interface___ *)local_868;
  args_02.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error(c_10,args_02);
  auVar22 = (*(code *)local_9c0->fun[0])(local_8a8);
  local_9f0 = auVar22._8_8_;
  local_8e0 = auVar22._0_8_;
  local_820 = github.com/pkg/errors::github_com_pkg_errors_callers();
  prStack_7c8 = (runtime_mapextra *)
                runtime::runtime_newobject
                          (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                            Type);
  (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).len = local_9f0;
  (((github_com_pkg_errors_fundamental *)prStack_7c8)->msg).str = local_8e0;
  ((github_com_pkg_errors_fundamental *)prStack_7c8)->stack =
       (github_com_pkg_errors_stack *)local_820;
  local_7d0 = (internal_abi_Type *)
              &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
  local_a50 = 0x2794;
  local_a51 = 0;
  (*(context_CancelFunc_F *)local_10->Size_)((context_CancelFunc *)local_10->Size_);
  mVar31.~r0.data = prStack_7c8;
  mVar31.~r0.tab = (error_itab *)local_7d0;
  mVar31.~r1 = local_a50;
  return mVar31;
}

