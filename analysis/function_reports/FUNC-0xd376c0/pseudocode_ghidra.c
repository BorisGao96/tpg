// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResultNotStream  (FUNC-0xd376c0, entry 0xd376c0)


/* WARNING: Removing unreachable block (ram,0x00d38438) */
/* WARNING: Removing unreachable block (ram,0x00d39f44) */
/* WARNING: Removing unreachable block (ram,0x00d39e65) */
/* WARNING: Removing unreachable block (ram,0x00d3a093) */
/* WARNING: Removing unreachable block (ram,0x00d38d04) */
/* WARNING: Removing unreachable block (ram,0x00d390e3) */
/* WARNING: Removing unreachable block (ram,0x00d39928) */
/* WARNING: Removing unreachable block (ram,0x00d39386) */
/* WARNING: Removing unreachable block (ram,0x00d3955a) */
/* WARNING: Removing unreachable block (ram,0x00d3a4b9) */
/* WARNING: Removing unreachable block (ram,0x00d38b44) */
/* WARNING: Removing unreachable block (ram,0x00d389e9) */
/* WARNING: Removing unreachable block (ram,0x00d387d6) */
/* WARNING: Removing unreachable block (ram,0x00d381b0) */
/* WARNING: Removing unreachable block (ram,0x00d38108) */
/* WARNING: Removing unreachable block (ram,0x00d38000) */
/* WARNING: Removing unreachable block (ram,0x00d37ee8) */
/* WARNING: Removing unreachable block (ram,0x00d37dc8) */
/* WARNING: Removing unreachable block (ram,0x00d37b2d) */
/* WARNING: Removing unreachable block (ram,0x00d37d05) */
/* WARNING: Removing unreachable block (ram,0x00d37e85) */
/* WARNING: Removing unreachable block (ram,0x00d37f9a) */
/* WARNING: Removing unreachable block (ram,0x00d380a4) */
/* WARNING: Removing unreachable block (ram,0x00d38177) */
/* WARNING: Removing unreachable block (ram,0x00d382a6) */
/* WARNING: Removing unreachable block (ram,0x00d38766) */
/* WARNING: Removing unreachable block (ram,0x00d38a4c) */
/* WARNING: Removing unreachable block (ram,0x00d38ba8) */
/* WARNING: Removing unreachable block (ram,0x00d39422) */
/* WARNING: Removing unreachable block (ram,0x00d399c3) */
/* WARNING: Removing unreachable block (ram,0x00d3912f) */
/* WARNING: Removing unreachable block (ram,0x00d391cc) */
/* WARNING: Removing unreachable block (ram,0x00d39b2e) */
/* WARNING: Removing unreachable block (ram,0x00d38da2) */
/* WARNING: Removing unreachable block (ram,0x00d3a12d) */
/* WARNING: Removing unreachable block (ram,0x00d39eaa) */
/* WARNING: Removing unreachable block (ram,0x00d383f3) */
/* WARNING: Removing unreachable block (ram,0x00d384ac) */
/* WARNING: Removing unreachable block (ram,0x00d395b2) */
/* WARNING: Removing unreachable block (ram,0x00d39ae2) */
/* WARNING: Removing unreachable block (ram,0x00d397e2) */
/* WARNING: Removing unreachable block (ram,0x00d39746) */
/* WARNING: Removing unreachable block (ram,0x00d39cb1) */
/* WARNING: Removing unreachable block (ram,0x00d3964c) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResultNotStream(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage modelParam, encoding/json.RawMessage ~r0, encoding/json.RawMessage ~r0,
   error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c8928 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:350
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResultNotStream(8, struct? {8,
   8}, struct? {8, 8}, struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResultNotStream(core.Context, string,
   json.RawMessage) (json.RawMessage, error, int)
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo___repo__GetResultNotStream
          (app_internal_web_repository_api_repo_openai_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4)

{
  uint32 uVar1;
  int *piVar2;
  uint64 uVar3;
  internal_abi_MapType *piVar4;
  internal_abi_Type *piVar5;
  net_http_Transport *pnVar6;
  char cVar7;
  sdword extraout_EAX;
  bool bVar8;
  sdword extraout_EAX_00;
  int extraout_RAX;
  uint8 *puVar9;
  undefined8 *puVar10;
  int iVar11;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar12;
  net_http_Header h;
  runtime_hmap *prVar13;
  char *pcVar14;
  unsafe_Pointer pvVar15;
  time_Duration tVar16;
  interface___ (*paiVar17) [1];
  int iVar18;
  void *self_00;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar19;
  uint uVar20;
  context_Context_itab *pcVar21;
  uint uVar22;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar23;
  int iVar24;
  char *pcVar25;
  int dstLen;
  uint8 *puVar26;
  uint uVar27;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar28;
  runtime_mapextra *prVar29;
  string sVar30;
  string val;
  any v;
  string sVar31;
  context_Context parent;
  context_Context ctx;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  io_Reader r;
  error eVar32;
  string val_00;
  string format;
  string val_01;
  string format_00;
  string val_02;
  string val_03;
  error err;
  undefined1 auVar33 [16];
  string s_05;
  string format_01;
  string val_04;
  string val_05;
  string val_06;
  any v_00;
  string input;
  string sVar34;
  time_Time tVar35;
  multireturn_context_Context_context_CancelFunc___ mVar36;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var37;
  __string _Var38;
  multireturn_net_http_Response___error_ mVar39;
  __byte data;
  __byte data_00;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  _Var40;
  __byte _Var41;
  multireturn___byte_error_ mVar42;
  multireturn_encoding_json_RawMessage_error_int_ mVar43;
  multireturn_encoding_json_RawMessage_error_int_ mVar44;
  multireturn_encoding_json_RawMessage_error_int_ mVar45;
  multireturn_encoding_json_RawMessage_error_int_ mVar46;
  multireturn_encoding_json_RawMessage_error_int_ mVar47;
  multireturn_encoding_json_RawMessage_error_int_ mVar48;
  multireturn_encoding_json_RawMessage_error_int_ mVar49;
  multireturn_encoding_json_RawMessage_error_int_ mVar50;
  multireturn_encoding_json_RawMessage_error_int_ mVar51;
  multireturn_encoding_json_RawMessage_error_int_ mVar52;
  multireturn_encoding_json_RawMessage_error_int_ mVar53;
  multireturn_encoding_json_RawMessage_error_int_ mVar54;
  multireturn_encoding_json_RawMessage_error_int_ mVar55;
  multireturn_encoding_json_RawMessage_error_int_ mVar56;
  any v_01;
  string a1;
  any v_02;
  any v_03;
  string a1_00;
  string a1_01;
  string a0;
  string a0_00;
  string sVar57;
  string a0_01;
  string a0_02;
  __interface___ _Var58;
  __interface___ _Var59;
  string ky;
  string s_06;
  string s_07;
  string s_08;
  string s_09;
  string s_10;
  string s_11;
  string s_12;
  string message;
  string substr;
  string method;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  __interface___ args_04;
  __any a;
  __interface___ args_05;
  __interface___ args_06;
  __interface___ args_07;
  __any a_00;
  __interface___ args_08;
  __interface___ args_09;
  time_Time tVar60;
  time_Time tVar61;
  string a2;
  multireturn_unsafe_Pointer_bool_ mVar62;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  encoding_json_RawMessage param_4_spill;
  undefined1 auStackY_1020 [128];
  string in_stack_fffffffffffff060;
  interface___ in_stack_fffffffffffff070;
  undefined1 local_f20 [384];
  undefined8 local_da0;
  int local_d98;
  int local_d90;
  int local_d88;
  int local_d80;
  int local_d78;
  int local_d70;
  int local_d68;
  int local_d60;
  int local_d58;
  int local_d50;
  uint local_d48;
  int local_d40;
  int local_d38;
  uint local_d30;
  uint local_d28;
  int local_d20;
  int local_d18;
  int local_d10;
  int local_d08;
  int local_d00;
  int local_cf8;
  int local_cf0;
  int local_ce8;
  uint local_ce0;
  int local_cd8;
  int local_cd0;
  int local_cc8;
  int local_cc0;
  int local_cb8;
  error_itab *local_cb0;
  int local_ca8;
  int local_ca0;
  uint local_c98;
  uint local_c90;
  int local_c88;
  int local_c80;
  int local_c78;
  int local_c70;
  uint local_c68;
  int local_c60;
  uint local_c58;
  uint local_c50;
  int64 local_c48;
  uint64 local_c40;
  uint8 local_c38 [32];
  runtime__defer local_c18;
  runtime__defer local_bd0;
  char *local_b88;
  uint8 *local_b80;
  char *local_b78;
  net_http_Response *local_b70;
  char *local_b68;
  char *local_b60;
  uint8 *local_b58;
  char *local_b50;
  undefined8 *local_b48;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_b40;
  char *local_b38;
  char *local_b30;
  unsafe_Pointer local_b28;
  char *local_b20;
  char *local_b18;
  char *local_b10;
  char *local_b08;
  char *local_b00;
  char *local_af8;
  char *local_af0;
  char *local_ae8;
  char *local_ae0;
  char *local_ad8;
  uint8 *local_ad0;
  uint8 *local_ac8;
  uint8 *local_ac0;
  net_http_Header local_ab8;
  net_http_Header local_ab0;
  net_http_Header local_aa8;
  net_http_Header local_aa0;
  net_http_Header local_a98;
  net_http_Header local_a90;
  net_http_Header local_a88;
  unsafe_Pointer local_a80;
  uint8 *local_a78;
  void *local_a70;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_a68;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_a60;
  uint8 *local_a58;
  uint8 *local_a50;
  uint8 *local_a48;
  interface___ (*local_a38) [2];
  interface___ (*local_a30) [2];
  char *local_a28;
  interface___ (*local_a20) [3];
  interface___ (*local_a18) [1];
  interface___ (*local_a10) [2];
  interface___ (*local_a08) [3];
  interface___ (*local_a00) [1];
  interface___ (*local_9f8) [3];
  interface___ (*local_9f0) [2];
  string (*local_9e8) [1];
  string (*local_9e0) [1];
  runtime_hmap *local_9d8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_9d0;
  github_com_pkg_errors_stack *local_9c8;
  interface___ (*local_9c0) [3];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_9b8;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_9b0;
  string (*local_9a8) [1];
  string (*local_9a0) [1];
  string (*local_998) [1];
  string (*local_990) [1];
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_988;
  context_Context_itab *local_980;
  uint8 *local_978;
  time_Location *local_970;
  go_uber_org_zap_SugaredLogger *local_968;
  app_internal_web_repository_api_repo_openai_model_repo_repo *local_960;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_958;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_950;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams
  *local_948;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  *local_940;
  error local_938;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_928;
  runtime_mapextra *prStack_920;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_918;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paStack_910;
  runtime_mapextra *prStack_908;
  func__ local_900;
  runtime_itab *local_8f8;
  void *pvStack_8f0;
  internal_abi_Type *local_8e8;
  string *psStack_8e0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_8d8;
  runtime_mapextra *prStack_8d0;
  undefined1 local_8c8 [16];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_8b8;
  runtime_mapextra *prStack_8b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_8a8;
  runtime_mapextra *prStack_8a0;
  time_Duration local_898;
  char *pcStack_890;
  int local_888;
  undefined *local_880;
  undefined8 uStack_878;
  uint8 *local_870;
  int iStack_868;
  double local_860;
  char *pcStack_858;
  int local_850;
  char *pcStack_848;
  int local_840;
  uint8 *puStack_838;
  int local_830;
  undefined8 uStack_828;
  double local_820;
  char *pcStack_818;
  int local_810;
  char *pcStack_808;
  int local_800;
  uint8 *puStack_7f8;
  int local_7f0;
  undefined8 uStack_7e8;
  runtime_hiter local_7e0;
  runtime_hiter local_780;
  undefined8 local_720;
  undefined8 local_718;
  internal_abi_SliceType *local_710;
  string *local_708;
  undefined8 local_700;
  undefined8 local_6f8;
  undefined8 local_6f0;
  undefined8 local_6e8;
  undefined8 local_6e0;
  undefined8 local_6d8;
  undefined8 local_6d0;
  undefined8 local_6c8;
  int *local_6c0;
  int local_6b8;
  undefined8 local_6b0;
  undefined8 local_6a8;
  undefined8 local_6a0;
  undefined8 local_698;
  undefined8 local_690;
  undefined8 local_688;
  internal_abi_Type *local_680;
  unsafe_Pointer local_678;
  undefined8 local_670;
  undefined8 local_668;
  undefined8 local_660;
  undefined8 local_658;
  undefined8 local_650;
  undefined8 local_648;
  undefined8 local_640;
  undefined8 local_638;
  int *local_630;
  int local_628;
  undefined8 local_620;
  undefined8 local_618;
  undefined8 local_610;
  undefined8 local_608;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_600;
  runtime_mapextra *prStack_5f8;
  uint local_5f0;
  int local_5e8;
  uint8 *local_5e0;
  int local_5d8;
  string local_5d0;
  int local_5b0;
  int local_5a8;
  int local_5a0;
  uint8 *local_588;
  int local_580;
  int local_578;
  uint8 *local_570;
  int local_568;
  int local_560;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  local_558 [2];
  undefined1 local_408 [248];
  runtime_hmap *local_310;
  char *local_268;
  int local_260;
  char local_257;
  undefined1 local_208 [512];
  
  iVar18 = param_4.cap;
  v.data = param_4.len;
  puVar9 = param_4.array;
  self_00 = param_2.data;
  pvVar23 = param_2.tab;
                    /* Unresolved local var: int timeout@[???]
                       Unresolved local var: bool useAscendSafetyReplyModel@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &response@[???]
                       Unresolved local var:
                       github.com/beego/beego/v2/client/httplib.BeegoHTTPRequest * client@[???]
                       Unresolved local var: net/http.Response * resp@[???]
                       Unresolved local var: string scene@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: string apikeyShort@[???]
                       Unresolved local var: string saasApikey@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 body@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponseChoices
                       choices@[???]
                       Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: string id@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfg@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       reply@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.cap@[???]
                       Unresolved local var: int ~R0.len@[???] */
  iVar24 = param_3.len;
  pcVar25 = param_3.str;
  paVar28 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
             *)0x0;
  prVar29 = (runtime_mapextra *)0x0;
  while (local_f20 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_918 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
               *)0x0;
  local_938.data = prVar29;
  local_938.tab = (runtime_itab *)paVar28;
  local_da0 = 0;
  paStack_910 = paVar28;
  prStack_908 = prVar29;
  if (iVar24 == 0x1f) {
    local_960 = self;
    cVar7 = runtime::runtime_memequal(pcVar25,"360gpt-turbo-32k-responsibility",0x1f);
    self = local_960;
    if (cVar7 == '\0') {
    }
    else {
    }
  }
  sVar30 = app_internal_web_repository_api_repo_openai_model_repo___repo__getDomain(self);
  local_c80 = sVar30.len;
  local_a50 = sVar30.str;
  if (local_c80 == 0) {
    sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_c50 = sVar30.len;
    local_980 = (context_Context_itab *)sVar30.str;
    local_9c0 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_9c0)[0].tab = (interface____itab *)&string___String_type;
    (*local_9c0)[0].data = &gostr_request_openai_api_route_not_fou;
    pvVar15 = runtime::runtime_convTstring(param_3);
    (*local_9c0)[1].tab = (interface____itab *)&string___String_type;
    (*local_9c0)[1].data = pvVar15;
    sVar31.len = local_c50;
    sVar31.str = (char *)local_980;
    pvVar15 = runtime::runtime_convTstring(sVar31);
    (*local_9c0)[2].tab = (interface____itab *)&string___String_type;
    (*local_9c0)[2].data = pvVar15;
    args.len = 3;
    args.array = (interface___ *)local_9c0;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_938.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = 0x21;
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = &DAT_01116397;
    ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
         (github_com_pkg_errors_stack *)local_9c8;
    prStack_908 = (runtime_mapextra *)0x0;
    local_938.tab =
         (runtime_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_da0 = 0x2794;
    local_918 = paVar28;
    paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)prVar29;
    runtime::runtime_deferreturn();
    mVar44.~r0.len = (int)paStack_910;
    mVar44.~r0.array = (uint8 *)local_918;
    mVar44.~r0.cap = (int)prStack_908;
    mVar44.~r2 = local_da0;
    mVar44.~r1.tab = (error_itab *)local_938.tab;
    mVar44.~r1.data = local_938.data;
    return mVar44;
  }
  runtime::runtime_convTstring((string)sVar30);
  (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
  local_968 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_8e8 = &string___String_type;
  psStack_8e0 = &gostr_request_openai_not_stream_api;
  val.len = local_c80;
  val.str = (char *)local_a50;
  local_8d8 = paVar28;
  prStack_8d0 = prVar29;
  prStack_8d0 = runtime::runtime_convTstring(val);
  local_8d8 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
               *)&string___String_type;
  _Var58.len = 2;
  _Var58.array = (interface___ *)&local_8e8;
  _Var58.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_968,_Var58);
  tVar35 = time::time_Now();
  local_970 = tVar35.loc;
  local_c48 = tVar35.ext;
  local_c40 = tVar35.wall;
  sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_c88 = sVar30.len;
  local_a58 = sVar30.str;
  runtime::runtime_convTstring(param_3);
  (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_1020 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
    ky.len = 0x1f;
    ky.str = "openai_model_not_stream_timeout";
                    /* Unresolved local var: int timeoutTmp@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: string saasKey@[???] */
    mVar62 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_310,ky);
    if ((mVar62.~r1 == false) || (local_d50 = *(int *)mVar62.~r0, local_d50 < 1)) {
      local_d50 = 600;
    }
    local_d40 = 0;
    if (local_260 != 0) {
      local_d40 = local_260;
    }
    local_b38 = (char *)0x0;
    if (local_260 != 0) {
      local_b38 = local_268;
    }
  }
  else {
    local_257 = '\0';
    local_d50 = 600;
    local_d40 = 0;
    local_b38 = (char *)0x0;
  }
  if (local_257 != '\0') {
    if (iVar24 == 0x1f) {
      cVar7 = runtime::runtime_memequal(pcVar25,"360gpt-turbo-32k-responsibility",0x1f);
    }
    else {
      cVar7 = '\0';
    }
    if (cVar7 != '\0') {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiModelParams
                       * &modelParamStruct@[???] */
      local_948 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Struct_type
                              .Type);
      v_01.data = local_948;
      v_01.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Pointer_type
      ;
      encoding/json::encoding_json_Unmarshal((__byte)param_4,v_01);
      (local_948->Model).len = 0xe;
      (local_948->Model).str = &DAT_010fc691;
      pvVar15 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Struct_type
                            .Type,local_948);
      v.data = pvVar15;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiModelParams___Struct_type
      ;
      mVar42 = encoding/json::encoding_json_Marshal(v);
      iVar18 = mVar42.~r0.cap;
      v.data = mVar42.~r0.len;
      puVar9 = mVar42.~r0.array;
    }
  }
  local_c58 = v.data;
  local_c50 = iVar18;
  local_978 = puVar9;
  local_968 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_8e8 = &string___String_type;
  psStack_8e0 = &gostr_get_openai_model_params_;
  local_8d8 = paVar28;
  prStack_8d0 = prVar29;
  sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_978,local_c58);
  prStack_8d0 = runtime::runtime_convTstring(sVar31);
  local_8d8 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
               *)&string___String_type;
  _Var59.len = 2;
  _Var59.array = (interface___ *)&local_8e8;
  _Var59.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_968,_Var59);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar36 = context::context_WithTimeout(parent,local_d50 * 1000000000);
  local_bd0.fn = (func__ *)mVar36.~r1;
  local_a70 = mVar36.~r0.data;
  local_980 = mVar36.~r0.tab;
  runtime::runtime_deferprocStack(&local_bd0);
  if (extraout_EAX != 0) {
    runtime::runtime_deferreturn();
    mVar43.~r0.len = (int)paStack_910;
    mVar43.~r0.array = (uint8 *)local_918;
    mVar43.~r0.cap = (int)prStack_908;
    mVar43.~r2 = local_da0;
    mVar43.~r1.tab = (error_itab *)local_938.tab;
    mVar43.~r1.data = local_938.data;
    return mVar43;
  }
  ctx.data = local_a70;
  ctx.tab = (runtime_itab *)local_980;
  sVar30.len = local_c80;
  sVar30.str = local_a50;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_988 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx(ctx,sVar30,method);
  _Var41.len = local_c58;
  _Var41.array = local_978;
  _Var41.cap = local_c50;
  runtime::runtime_convTslice(_Var41);
  local_a60 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_988);
  pnVar6 = app_internal_web_repository_api_repo_openai_model_repo_modelTransport;
  (local_a60->setting).Transport.tab =
       (runtime_itab *)&net/http::_net_http_Transport__implements__http_RoundTripper__itab;
  (local_a60->setting).Transport.data = pnVar6;
  local_a90 = local_a60->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar31 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_c50 = sVar31.len;
  local_980 = (context_Context_itab *)sVar31.str;
  local_990 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_990)[0].len = 0x10;
  (*local_990)[0].str = "application/json";
  s_06.len = local_c50;
  s_06.str = (char *)local_980;
  puVar10 = runtime::runtime_mapassign_faststr
                      (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_a90
                       ,s_06);
  puVar10[1] = 1;
  puVar10[2] = 1;
  *puVar10 = local_990;
  sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  a0.len = 7;
  a0.str = "Bearer ";
  sVar31 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,(string)sVar30);
  local_d58 = sVar31.len;
  local_b50 = sVar31.str;
  local_a98 = local_a60->req->Header;
  s_00.len = 0xd;
  s_00.str = "Authorization";
  sVar31 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_c50 = sVar31.len;
  local_980 = (context_Context_itab *)sVar31.str;
  local_998 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_998)[0].len = local_d58;
  (*local_998)[0].str = local_b50;
  s_07.len = local_c50;
  s_07.str = (char *)local_980;
  puVar10 = runtime::runtime_mapassign_faststr
                      (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_a98
                       ,s_07);
  puVar10[1] = 1;
  puVar10[2] = 1;
  *puVar10 = local_998;
  iVar11 = app/internal/pkg/intid::app_internal_pkg_intid_RealOrgIdInt
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  sVar31 = strconv::strconv_FormatInt(iVar11,10);
  local_d88 = sVar31.len;
  local_b78 = sVar31.str;
  local_aa0 = local_a60->req->Header;
  s_01.len = 0x13;
  s_01.str = "360GPT-Organization";
  sVar31 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
  local_c50 = sVar31.len;
  local_980 = (context_Context_itab *)sVar31.str;
  local_9a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_9a0)[0].len = local_d88;
  (*local_9a0)[0].str = local_b78;
  s_08.len = local_c50;
  s_08.str = (char *)local_980;
  puVar10 = runtime::runtime_mapassign_faststr
                      (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_aa0
                       ,s_08);
  puVar10[1] = 1;
  puVar10[2] = 1;
  *puVar10 = local_9a0;
  sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_d60 = sVar30.len;
  local_b58 = sVar30.str;
  local_aa8 = local_a60->req->Header;
  s_02.len = 0xc;
  s_02.str = "u-request-id";
  sVar31 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_02);
  local_c50 = sVar31.len;
  local_980 = (context_Context_itab *)sVar31.str;
  local_9a8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_9a8)[0].len = local_d60;
  (*local_9a8)[0].str = (char *)local_b58;
  s_09.len = local_c50;
  s_09.str = (char *)local_980;
  puVar10 = runtime::runtime_mapassign_faststr
                      (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_aa8
                       ,s_09);
  puVar10[1] = 1;
  puVar10[2] = 1;
  *puVar10 = local_9a8;
  local_958 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_9b0 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_9b0->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar12 = runtime::runtime_newobject
                      (&app/internal/pkg/httplib_filter::
                        app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar12->Api).len = local_c80;
  (paVar12->Api).str = (char *)local_a50;
  (paVar12->Module).len = 0x11;
  (paVar12->Module).str = &DAT_011001af;
  local_9b0->R = paVar12;
  local_958 = local_9b0;
  local_c50 = (local_a60->setting).FilterChains.len;
  uVar20 = local_c50 + 1;
  uVar27 = (local_a60->setting).FilterChains.cap;
  local_9b8 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_a60->setting).FilterChains.array;
  if (uVar27 < uVar20) {
    _Var37 = runtime::runtime_growslice
                       (local_9b8,uVar20,uVar27,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar27 = _Var37.cap;
    uVar20 = _Var37.len;
    local_9b8 = _Var37.array;
  }
  iVar11 = local_c50 - uVar27;
  dstLen = uVar20 - local_c50;
  uVar22 = local_c50 << 3;
  local_c58 = uVar20;
  local_c50 = uVar27;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_9b8 + (uVar22 & iVar11 >> 0x3f)),dstLen,&local_958,1);
  (local_a60->setting).FilterChains.len = local_c58;
  (local_a60->setting).FilterChains.cap = local_c50;
  (local_a60->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_9b8;
                    /* Unresolved local var: string k@[???]
                       Unresolved local var: []string v@[???] */
  h = (*pvVar23->Header)(self_00);
                    /* Unresolved local var: int nv@[???]
                       Unresolved local var: []string vv@[???]
                       Unresolved local var: []string sv@[???]
                       Unresolved local var: net/http.Header h2@[???]
                       Unresolved local var: string k@[???]
                       Unresolved local var: int n@[???] */
  if (h == (net_http_Header)0x0) {
    prVar13 = (runtime_hmap *)0x0;
  }
  else {
    local_a88 = h;
    runtime::runtime_duffzero_0047438b(&local_7e0.startBucket);
    runtime::runtime_mapiterinit(&net/http::net_http_Header___Map_type,h,&local_780);
    local_d30 = 0;
    while (local_780.key != (string *)0x0) {
      local_d78 = *(int *)((int)local_780.elem + 8);
      runtime::runtime_mapiternext(&local_780);
      local_d30 = local_d30 + local_d78;
    }
    _Var38 = runtime::runtime_makeslice(&string___String_type,local_d30,local_d30);
    local_9d0 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                 *)_Var38.array;
    iVar18 = local_a88->count;
    local_8c8._0_8_ = paVar28;
    local_8c8._8_8_ = prVar29;
    local_8b8 = paVar28;
    prStack_8b0 = prVar29;
    local_8a8 = paVar28;
    prStack_8a0 = prVar29;
    if (iVar18 < 9) {
      runtime::runtime_duffzero_00474334(&local_588);
      local_8b8 = local_558;
    }
    local_9d8 = runtime::runtime_makemap
                          (&net/http::net_http_Header___Map_type,iVar18,(runtime_hmap *)local_8c8);
    runtime::runtime_duffzero_0047438b(&local_7e0.startBucket);
    runtime::runtime_mapiterinit(&net/http::net_http_Header___Map_type,local_a88,&local_780);
    uVar20 = local_d30;
    paVar19 = local_9d0;
    while (local_780.key != (string *)0x0) {
      local_d48 = uVar20;
      local_b40 = paVar19;
      if (*(unsafe_Pointer *)local_780.elem == (unsafe_Pointer)0x0) {
        puVar10 = runtime::runtime_mapassign_faststr
                            (&net/http::net_http_Header___Map_type,local_9d8,
                             *(string *)local_780.key);
        puVar10[1] = paVar28;
        puVar10[2] = prVar29;
        *puVar10 = 0;
      }
      else {
        local_cd8 = *(int *)((int)local_780.key + 8);
        local_ad8 = *(char **)local_780.key;
        uVar20 = runtime::runtime_typedslicecopy
                           (&string___String_type,paVar19,uVar20,*(unsafe_Pointer *)local_780.elem,
                            *(int *)((int)local_780.elem + 8));
        if (local_d48 < uVar20) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicSlice3Acap();
        }
        s_10.len = local_cd8;
        s_10.str = local_ad8;
        local_d28 = uVar20;
        puVar10 = runtime::runtime_mapassign_faststr
                            (&net/http::net_http_Header___Map_type,local_9d8,s_10);
        puVar10[1] = local_d28;
        puVar10[2] = local_d28;
        *puVar10 = local_b40;
        if (local_d48 < local_d28) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicSliceB(local_d28);
        }
        local_d48 = local_d48 - local_d28;
        local_b40 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)((int)&(local_b40->Message).Role.str +
                       (local_d28 << 4 & (int)-local_d48 >> 0x3f));
      }
      runtime::runtime_mapiternext(&local_780);
      uVar20 = local_d48;
      paVar19 = local_b40;
    }
    prVar13 = local_9d8;
  }
  runtime::runtime_duffzero_0047438b(&local_7e0.startBucket);
  runtime::runtime_mapiterinit(&net/http::net_http_Header___Map_type,prVar13,&local_780);
  while (local_780.key != (string *)0x0) {
    local_ce0 = *(int *)((int)local_780.key + 8);
    local_ae0 = *(char **)local_780.key;
    local_b48 = *(undefined8 **)local_780.elem;
    if ((int)local_ce0 < 0xc) {
      cVar7 = '\0';
      iVar11 = *(int *)((int)local_780.elem + 8);
    }
    else {
      local_c60 = *(int *)((int)local_780.elem + 8);
      cVar7 = runtime::runtime_memequal(local_ae0,"Zhinaoextra-",0xc);
      iVar11 = local_c60;
    }
    if ((cVar7 != '\0') && (iVar11 != 0)) {
      if ((int)local_ce0 < 0xc) {
        cVar7 = '\0';
      }
      else {
        cVar7 = runtime::runtime_memequal(local_ae0,"Zhinaoextra-",0xc);
      }
      pcVar14 = local_ae0;
      uVar20 = local_ce0;
      if (cVar7 != '\0') {
        if (local_ce0 < 0xc) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicSliceB(0xc);
        }
        uVar20 = local_ce0 - 0xc;
        pcVar14 = local_ae0 + ((dword)((int)-uVar20 >> 0x3f) & 0xc);
      }
      local_d68 = local_b48[1];
      local_b60 = (char *)*local_b48;
      local_ab0 = local_a60->req->Header;
      s_03.len = uVar20;
      s_03.str = pcVar14;
      sVar31 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_03);
      local_c50 = sVar31.len;
      local_980 = (context_Context_itab *)sVar31.str;
      local_9e0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
      (*local_9e0)[0].len = local_d68;
      (*local_9e0)[0].str = local_b60;
      s_11.len = local_c50;
      s_11.str = (char *)local_980;
      puVar10 = runtime::runtime_mapassign_faststr
                          (&net/textproto::net_textproto_MIMEHeader___Map_type,
                           (runtime_hmap *)local_ab0,s_11);
      puVar10[1] = 1;
      puVar10[2] = 1;
      *puVar10 = local_9e0;
    }
    runtime::runtime_mapiternext(&local_780);
  }
  if (((iVar24 == 0x1f) &&
      (cVar7 = runtime::runtime_memequal(pcVar25,"360gpt-turbo-32k-responsibility",0x1f),
      cVar7 != '\0')) && (local_d40 != 0)) {
    a1.len = local_d40;
    a1.str = local_b38;
    a0_00.len = 7;
    a0_00.str = "Bearer ";
    sVar31 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,a1);
    local_d70 = sVar31.len;
    local_b68 = sVar31.str;
    local_ab8 = local_a60->req->Header;
    s_04.len = 0xd;
    s_04.str = "Authorization";
    sVar31 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_04);
    local_c50 = sVar31.len;
    local_980 = (context_Context_itab *)sVar31.str;
    local_9e8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_9e8)[0].len = local_d70;
    (*local_9e8)[0].str = local_b68;
    s_12.len = local_c50;
    s_12.str = (char *)local_980;
    puVar10 = runtime::runtime_mapassign_faststr
                        (&net/textproto::net_textproto_MIMEHeader___Map_type,
                         (runtime_hmap *)local_ab8,s_12);
    puVar10[1] = 1;
    puVar10[2] = 1;
    *puVar10 = local_9e8;
  }
  mVar39 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__getResponse
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_a60);
  local_a80 = mVar39.~r1.data;
  local_cb0 = mVar39.~r1.tab;
  local_b70 = mVar39.~r0;
  if (local_cb0 != (error_itab *)0x0) {
    auVar33 = (*(code *)((runtime_itab *)local_cb0)->fun[0])(local_a80);
    local_d38 = auVar33._8_8_;
    local_b30 = auVar33._0_8_;
    sVar31 = net/http::net_http_StatusText(0x1ad);
    s_05.len = local_d38;
    s_05.str = local_b30;
    iVar18 = strings::strings_Index(s_05,sVar31);
    if (-1 < iVar18) {
      local_928 = paVar28;
      prStack_920 = prVar29;
      prStack_920 = runtime::runtime_convTstring(param_3);
      local_928 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)&string___String_type;
      format_01.len = 0xb;
      format_01.str = "%s gpu busy";
      a_00.len = 1;
      a_00.array = (any *)&local_928;
      a_00.cap = 1;
      sVar31 = fmt::fmt_Sprintf(format_01,a_00);
      local_c50 = sVar31.len;
      local_980 = (context_Context_itab *)sVar31.str;
      auVar33 = (*local_cb0->Error)(local_a80);
      local_c58 = auVar33._8_8_;
      local_a28 = auVar33._0_8_;
      local_a30 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      val_04.len = local_c50;
      val_04.str = (char *)local_980;
      pvVar15 = runtime::runtime_convTstring(val_04);
      (*local_a30)[0].tab = (interface____itab *)&string___String_type;
      (*local_a30)[0].data = pvVar15;
      val_05.len = local_c58;
      val_05.str = local_a28;
      pvVar15 = runtime::runtime_convTstring(val_05);
      (*local_a30)[1].tab = (interface____itab *)&string___String_type;
      (*local_a30)[1].data = pvVar15;
      args_08.len = 2;
      args_08.array = (interface___ *)local_a30;
      args_08.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_08);
      auVar33 = (*local_cb0->Error)(local_a80);
      local_ce8 = auVar33._8_8_;
      local_ae8 = auVar33._0_8_;
      local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
      local_938.data =
           runtime::runtime_newobject
                     (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_ce8;
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_ae8;
      ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
           (github_com_pkg_errors_stack *)local_9c8;
      prStack_908 = (runtime_mapextra *)0x0;
      local_938.tab =
           (runtime_itab *)
           &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
      local_da0 = 0x2795;
      local_918 = paVar28;
      paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)prVar29;
      runtime::runtime_deferreturn();
      mVar54.~r0.len = (int)paStack_910;
      mVar54.~r0.array = (uint8 *)local_918;
      mVar54.~r0.cap = (int)prStack_908;
      mVar54.~r2 = local_da0;
      mVar54.~r1.tab = (error_itab *)local_938.tab;
      mVar54.~r1.data = local_938.data;
      return mVar54;
    }
    sVar31 = (string)(*local_cb0->Error)(local_a80);
    substr.len = 0x10;
    substr.str = "context canceled";
    iVar18 = strings::strings_Index(sVar31,substr);
    if (iVar18 < 0) {
      auVar33 = (*local_cb0->Error)(local_a80);
      local_c50 = auVar33._8_8_;
      local_980 = auVar33._0_8_;
      local_a38 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_a38)[0].tab = (interface____itab *)&string___String_type;
      (*local_a38)[0].data = &gostr_get_openai_not_stream_error_;
      val_06.len = local_c50;
      val_06.str = (char *)local_980;
      pvVar15 = runtime::runtime_convTstring(val_06);
      (*local_a38)[1].tab = (interface____itab *)&string___String_type;
      (*local_a38)[1].data = pvVar15;
      args_09.len = 2;
      args_09.array = (interface___ *)local_a38;
      args_09.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_09);
    }
    auVar33 = (*local_cb0->Error)(local_a80);
    local_cf0 = auVar33._8_8_;
    local_af0 = auVar33._0_8_;
    local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_938.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_cf0;
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_af0;
    ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
         (github_com_pkg_errors_stack *)local_9c8;
    prStack_908 = (runtime_mapextra *)0x0;
    local_938.tab =
         (runtime_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_da0 = 0x2794;
    local_918 = paVar28;
    paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)prVar29;
    runtime::runtime_deferreturn();
    mVar55.~r0.len = (int)paStack_910;
    mVar55.~r0.array = (uint8 *)local_918;
    mVar55.~r0.cap = (int)prStack_908;
    mVar55.~r2 = local_da0;
    mVar55.~r1.tab = (error_itab *)local_938.tab;
    mVar55.~r1.data = local_938.data;
    return mVar55;
  }
  local_8f8 = (local_b70->Body).tab;
  if (local_8f8 == (runtime_itab *)0x0) {
    paiVar17 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar17)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar17)[0].data = &gostr_get_openai_not_stream_response_b;
    args_07.len = 1;
    args_07.array = (interface___ *)paiVar17;
    args_07.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_07);
    local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_938.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = 0x1a;
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = &DAT_0110bf31;
    ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
         (github_com_pkg_errors_stack *)local_9c8;
    prStack_908 = (runtime_mapextra *)0x0;
    local_938.tab =
         (runtime_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_da0 = 0x2794;
    local_918 = paVar28;
    paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)prVar29;
    runtime::runtime_deferreturn();
    mVar53.~r0.len = (int)paStack_910;
    mVar53.~r0.array = (uint8 *)local_918;
    mVar53.~r0.cap = (int)prStack_908;
    mVar53.~r2 = local_da0;
    mVar53.~r1.tab = (error_itab *)local_938.tab;
    mVar53.~r1.data = local_938.data;
    return mVar53;
  }
  pvStack_8f0 = (local_b70->Body).data;
  local_900.F = 
  app_internal_web_repository_api_repo_openai_model_repo___repo__GetResultNotStream_func1;
  local_c18.fn = &local_900;
  runtime::runtime_deferprocStack(&local_c18);
  if (extraout_EAX_00 != 0) {
    runtime::runtime_deferreturn();
    mVar52.~r0.len = (int)paStack_910;
    mVar52.~r0.array = (uint8 *)local_918;
    mVar52.~r0.cap = (int)prStack_908;
    mVar52.~r2 = local_da0;
    mVar52.~r1.tab = (error_itab *)local_938.tab;
    mVar52.~r1.data = local_938.data;
    return mVar52;
  }
  local_b28 = (local_b70->Body).data;
  r.tab = (io_Reader_itab *)
          runtime::runtime_convI2I
                    (&io::io_Reader___Interface_type,(runtime_itab *)(local_b70->Body).tab);
  r.data = local_b28;
  mVar42 = io::io_ReadAll(r);
  local_a80 = mVar42.~r1.data;
  local_cb0 = mVar42.~r1.tab;
  local_d80 = mVar42.~r0.cap;
  local_d90 = mVar42.~r0.len;
  local_b80 = mVar42.~r0.array;
  if (local_cb0 != (error_itab *)0x0) {
    local_9f0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_9f0)[0].tab = (interface____itab *)&string___String_type;
    (*local_9f0)[0].data = &gostr_get_openai_not_stream_response_r;
    pvVar15 = runtime::runtime_convT64(local_b70->StatusCode);
    (*local_9f0)[1].tab = (interface____itab *)&int___Int_type;
    (*local_9f0)[1].data = pvVar15;
    args_00.len = 2;
    args_00.array = (interface___ *)local_9f0;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    sVar31 = (*local_cb0->Error)(local_a80);
    local_cf8 = sVar31.len;
    local_af8 = sVar31.str;
    local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_938.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_cf8;
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_af8;
    ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
         (github_com_pkg_errors_stack *)local_9c8;
    prStack_908 = (runtime_mapextra *)0x0;
    local_938.tab =
         (runtime_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_da0 = 0x2794;
    local_918 = paVar28;
    paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)prVar29;
    runtime::runtime_deferreturn();
    mVar45.~r0.len = (int)paStack_910;
    mVar45.~r0.array = (uint8 *)local_918;
    mVar45.~r0.cap = (int)prStack_908;
    mVar45.~r2 = local_da0;
    mVar45.~r1.tab = (error_itab *)local_938.tab;
    mVar45.~r1.data = local_938.data;
    return mVar45;
  }
  tVar35 = time::time_Now();
  tVar60.ext = local_c48;
  tVar60.wall = local_c40;
  tVar60.loc = (time_Location *)local_970;
  tVar16 = time::time_Time_Sub((time_Time)tVar35,tVar60);
  runtime::runtime_convT64(tVar16 / 1000000);
  (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
  tVar35 = time::time_Now();
  tVar61.ext = local_c48;
  tVar61.wall = local_c40;
  tVar61.loc = (time_Location *)local_970;
  local_898 = time::time_Time_Sub((time_Time)tVar35,tVar61);
  local_880 = &DAT_010fc2a1;
  uStack_878 = 0xe;
  local_870 = local_a58;
  iStack_868 = local_c88;
  pcStack_890 = pcVar25;
  local_888 = iVar24;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  local_950 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
  data.len = local_d90;
  data.array = local_b80;
  data.cap = local_d80;
  v_02.data = local_950;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  eVar32 = encoding/json::encoding_json_Unmarshal(data,v_02);
  local_a80 = eVar32.data;
  local_cb0 = eVar32.tab;
  if (local_cb0 != (error_itab *)0x0) {
    sVar31 = (*local_cb0->Error)(local_a80);
    local_c50 = sVar31.len;
    local_980 = (context_Context_itab *)sVar31.str;
    local_a20 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_a20)[0].tab = (interface____itab *)&string___String_type;
    (*local_a20)[0].data = &gostr_unmarshal_openai_not_stream_resp;
    val_03.len = local_c50;
    val_03.str = (char *)local_980;
    pvVar15 = runtime::runtime_convTstring(val_03);
    (*local_a20)[1].tab = (interface____itab *)&string___String_type;
    (*local_a20)[1].data = pvVar15;
    sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
    pvVar15 = runtime::runtime_convTstring(sVar31);
    (*local_a20)[2].tab = (interface____itab *)&string___String_type;
    (*local_a20)[2].data = pvVar15;
    args_06.len = 3;
    args_06.array = (interface___ *)local_a20;
    args_06.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_06);
    err.data = local_a80;
    err.tab = (runtime_itab *)local_cb0;
    message.len = 0x28;
    message.str = (uint8 *)"unmarshal openai not stream response err";
    local_938 = github.com/pkg/errors::github_com_pkg_errors_Wrap(err,message);
    prStack_908 = (runtime_mapextra *)0x0;
    local_da0 = 0x2796;
    local_918 = paVar28;
    paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)prVar29;
    runtime::runtime_deferreturn();
    mVar51.~r0.len = (int)paStack_910;
    mVar51.~r0.array = (uint8 *)local_918;
    mVar51.~r0.cap = (int)prStack_908;
    mVar51.~r2 = local_da0;
    mVar51.~r1.tab = (error_itab *)local_938.tab;
    mVar51.~r1.data = local_938.data;
    return mVar51;
  }
  iVar11 = (local_950->Choices).len;
  if (iVar11 == 0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       * &errorResponse@[???] */
    local_940 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                            .Type);
    (local_940->Error).Code.str = (char *)0x0;
    (local_940->Error).Message.str = (char *)0x0;
    data_00.len = local_d90;
    data_00.array = local_b80;
    data_00.cap = local_d80;
    v_03.data = local_940;
    v_03.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Pointer_type
    ;
    eVar32 = encoding/json::encoding_json_Unmarshal(data_00,v_03);
    if (eVar32.tab != (error_itab *)0x0) {
      sVar31 = (*(eVar32.tab)->Error)(eVar32.data);
      local_c50 = sVar31.len;
      local_980 = (context_Context_itab *)sVar31.str;
      local_9f8 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
      (*local_9f8)[0].tab = (interface____itab *)&string___String_type;
      (*local_9f8)[0].data = &gostr_unmarshal_openai_not_stream_resp;
      val_00.len = local_c50;
      val_00.str = (char *)local_980;
      pvVar15 = runtime::runtime_convTstring(val_00);
      (*local_9f8)[1].tab = (interface____itab *)&string___String_type;
      (*local_9f8)[1].data = pvVar15;
      sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
      pvVar15 = runtime::runtime_convTstring(sVar31);
      (*local_9f8)[2].tab = (interface____itab *)&string___String_type;
      (*local_9f8)[2].data = pvVar15;
      args_01.len = 3;
      args_01.array = (interface___ *)local_9f8;
      args_01.cap = 3;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
      sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
      local_d00 = sVar31.len;
      local_b00 = sVar31.str;
      local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
      local_938.data =
           runtime::runtime_newobject
                     (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_d00;
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_b00;
      ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
           (github_com_pkg_errors_stack *)local_9c8;
      prStack_908 = (runtime_mapextra *)0x0;
      local_938.tab =
           (runtime_itab *)
           &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
      local_da0 = 0x2796;
      local_918 = paVar28;
      paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)prVar29;
      runtime::runtime_deferreturn();
      mVar46.~r0.len = (int)paStack_910;
      mVar46.~r0.array = (uint8 *)local_918;
      mVar46.~r0.cap = (int)prStack_908;
      mVar46.~r2 = local_da0;
      mVar46.~r1.tab = (error_itab *)local_938.tab;
      mVar46.~r1.data = local_938.data;
      return mVar46;
    }
    sVar31 = strconv::strconv_FormatInt(0x1ad,10);
    iVar24 = (local_940->Error).Code.len;
    if ((sVar31.len == iVar24) &&
       (cVar7 = runtime::runtime_memequal((local_940->Error).Code.str,sVar31.str,iVar24),
       cVar7 != '\0')) {
      local_928 = paVar28;
      prStack_920 = prVar29;
      prStack_920 = runtime::runtime_convTstring(param_3);
      local_928 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)&string___String_type;
      format_00.len = 0xb;
      format_00.str = "%s gpu busy";
      a.len = 1;
      a.array = (any *)&local_928;
      a.cap = 1;
      sVar31 = fmt::fmt_Sprintf(format_00,a);
      local_c50 = sVar31.len;
      local_980 = (context_Context_itab *)sVar31.str;
      local_a18 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
      val_02.len = local_c50;
      val_02.str = (char *)local_980;
      pvVar15 = runtime::runtime_convTstring(val_02);
      (*local_a18)[0].tab = (interface____itab *)&string___String_type;
      (*local_a18)[0].data = pvVar15;
      args_05.len = 1;
      args_05.array = (interface___ *)local_a18;
      args_05.cap = 1;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_05);
      sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
      local_d08 = sVar31.len;
      local_b08 = sVar31.str;
      local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
      local_938.data =
           runtime::runtime_newobject
                     (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_d08;
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_b08;
      ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
           (github_com_pkg_errors_stack *)local_9c8;
      prStack_908 = (runtime_mapextra *)0x0;
      local_938.tab =
           (runtime_itab *)
           &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
      local_da0 = 0x2795;
      local_918 = paVar28;
      paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)prVar29;
      runtime::runtime_deferreturn();
      mVar50.~r0.len = (int)paStack_910;
      mVar50.~r0.array = (uint8 *)local_918;
      mVar50.~r0.cap = (int)prStack_908;
      mVar50.~r2 = local_da0;
      mVar50.~r1.tab = (error_itab *)local_938.tab;
      mVar50.~r1.data = local_938.data;
      return mVar50;
    }
    if ((((local_940->Error).Code.len == 0xe) &&
        (piVar2 = (int *)(local_940->Error).Code.str, *piVar2 == 0x5f746e65746e6f63)) &&
       (((sdword)piVar2[1] == 0x746c6966 && (*(short *)((int)piVar2 + 0xc) == 0x7265)))) {
      (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
      format.len = 0x23;
      format.str = "hit azure content management policy";
      sVar31 = fmt::fmt_Sprintf(format,(__any)ZEXT824(0));
      local_c50 = sVar31.len;
      local_980 = (context_Context_itab *)sVar31.str;
      local_a00 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
      val_01.len = local_c50;
      val_01.str = (char *)local_980;
      pvVar15 = runtime::runtime_convTstring(val_01);
      (*local_a00)[0].tab = (interface____itab *)&string___String_type;
      (*local_a00)[0].data = pvVar15;
      args_02.len = 1;
      args_02.array = (interface___ *)local_a00;
      args_02.cap = 1;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
      sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
      local_d10 = sVar31.len;
      local_b10 = sVar31.str;
      local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
      local_938.data =
           runtime::runtime_newobject
                     (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_d10;
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_b10;
      ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
           (github_com_pkg_errors_stack *)local_9c8;
      prStack_908 = (runtime_mapextra *)0x0;
      local_938.tab =
           (runtime_itab *)
           &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
      local_da0 = 0x2798;
      local_918 = paVar28;
      paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)prVar29;
      runtime::runtime_deferreturn();
      mVar47.~r0.len = (int)paStack_910;
      mVar47.~r0.array = (uint8 *)local_918;
      mVar47.~r0.cap = (int)prStack_908;
      mVar47.~r2 = local_da0;
      mVar47.~r1.tab = (error_itab *)local_938.tab;
      mVar47.~r1.data = local_938.data;
      return mVar47;
    }
    if ((local_940->Error).Message.len == 0) {
      local_a10 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_a10)[0].tab = (interface____itab *)&string___String_type;
      (*local_a10)[0].data = &gostr_unmarshal_openai_not_stream_resp;
      sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
      pvVar15 = runtime::runtime_convTstring(sVar31);
      (*local_a10)[1].tab = (interface____itab *)&string___String_type;
      (*local_a10)[1].data = pvVar15;
      args_04.len = 2;
      args_04.array = (interface___ *)local_a10;
      args_04.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_04);
      sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
      local_d20 = sVar31.len;
      local_b20 = sVar31.str;
      local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
      local_938.data =
           runtime::runtime_newobject
                     (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_d20;
      (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_b20;
      ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
           (github_com_pkg_errors_stack *)local_9c8;
      prStack_908 = (runtime_mapextra *)0x0;
      local_938.tab =
           (runtime_itab *)
           &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
      local_da0 = 0x2797;
      local_918 = paVar28;
      paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)prVar29;
      runtime::runtime_deferreturn();
      mVar49.~r0.len = (int)paStack_910;
      mVar49.~r0.array = (uint8 *)local_918;
      mVar49.~r0.cap = (int)prStack_908;
      mVar49.~r2 = local_da0;
      mVar49.~r1.tab = (error_itab *)local_938.tab;
      mVar49.~r1.data = local_938.data;
      return mVar49;
    }
    sVar57.len = 10;
    sVar57.str = "Channel-Id";
    sVar31 = net/textproto::net_textproto_MIMEHeader_Get
                       ((net_textproto_MIMEHeader)local_b70->Header,sVar57);
    local_d98 = sVar31.len;
    local_b88 = sVar31.str;
    local_a08 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_a08)[0].tab = (interface____itab *)&string___String_type;
    (*local_a08)[0].data = &gostr_unmarshal_openai_not_stream_resp;
    sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
    pvVar15 = runtime::runtime_convTstring(sVar31);
    (*local_a08)[1].tab = (interface____itab *)&string___String_type;
    (*local_a08)[1].data = pvVar15;
    a1_00.len = local_d98;
    a1_00.str = local_b88;
    a0_01.len = 9;
    a0_01.str = " channel:";
    sVar31 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,a1_00);
    pvVar15 = runtime::runtime_convTstring(sVar31);
    (*local_a08)[2].tab = (interface____itab *)&string___String_type;
    (*local_a08)[2].data = pvVar15;
    args_03.len = 3;
    args_03.array = (interface___ *)local_a08;
    args_03.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_03);
    sVar31 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_d90);
    local_d18 = sVar31.len;
    local_b18 = sVar31.str;
    local_9c8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    local_938.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).len = local_d18;
    (((github_com_pkg_errors_fundamental *)local_938.data)->msg).str = local_b18;
    ((github_com_pkg_errors_fundamental *)local_938.data)->stack =
         (github_com_pkg_errors_stack *)local_9c8;
    prStack_908 = (runtime_mapextra *)0x0;
    local_938.tab =
         (runtime_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_da0 = 0x2799;
    local_918 = paVar28;
    paStack_910 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)prVar29;
    runtime::runtime_deferreturn();
    mVar48.~r0.len = (int)paStack_910;
    mVar48.~r0.array = (uint8 *)local_918;
    mVar48.~r0.cap = (int)prStack_908;
    mVar48.~r2 = local_da0;
    mVar48.~r1.tab = (error_itab *)local_938.tab;
    mVar48.~r1.data = local_938.data;
    return mVar48;
  }
  paVar19 = (local_950->Choices).array;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponseChoices
                       val@[???] */
  uVar27 = 0;
  uVar20 = 0;
  local_a68 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
               *)0x0;
  local_c98 = 0;
  local_c50 = iVar11;
  do {
    local_c90 = uVar20;
    if ((int)local_c50 <= (int)uVar27) {
      local_820 = (double)(local_950->Usage).PromptTokens;
      pcStack_808 = "Token Usage NotStream";
      local_800 = 0x15;
      puStack_7f8 = local_a58;
      local_7f0 = local_c88;
      uStack_7e8 = 1;
      pcStack_818 = pcVar25;
      local_810 = iVar24;
      v.src.corp.qihoo.net/soweb/go-lego/prometheus::
      v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
                ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                 v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
      local_860 = (double)(local_950->Usage).CompletionTokens;
      pcStack_848 = "Token Usage NotStream";
      local_840 = 0x15;
      puStack_838 = local_a58;
      local_830 = local_c88;
      uStack_828 = 0;
      pcStack_858 = pcVar25;
      local_850 = iVar24;
      v.src.corp.qihoo.net/soweb/go-lego/prometheus::
      v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
                ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                 v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
      sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (sVar30.len == 0) {
        local_cc0 = 0;
        local_cc8 = 0;
        local_ac8 = (uint8 *)0x0;
      }
      else {
        sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString
                           ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        _Var41 = runtime::runtime_stringtoslicebyte(&local_c38,(string)sVar30);
        bVar8 = encoding/json::encoding_json_Valid(_Var41);
        if (bVar8) {
          sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString
                             ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
          _Var41 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar30);
          local_cc0 = _Var41.cap;
          local_cc8 = _Var41.len;
          local_ac8 = _Var41.array;
        }
        else {
          local_cc0 = 0;
          local_cc8 = 0;
          local_ac8 = (uint8 *)0x0;
        }
      }
      sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (sVar30.len == 0) {
        local_ca0 = 0;
        local_ca8 = 0;
        local_a78 = (uint8 *)0x0;
      }
      else {
        sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString
                           ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
        _Var41 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar30);
        local_ca0 = _Var41.cap;
        local_ca8 = _Var41.len;
        local_a78 = _Var41.array;
      }
      sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      iVar24 = (local_950->Id).len;
      if (iVar24 != 0) {
        a1_01.len = 1;
        a1_01.str = "|";
        a2.len = iVar24;
        a2.str = (local_950->Id).str;
        sVar30 = (string)runtime::runtime_concatstring3
                                   ((runtime_tmpBuf *)0x0,(string)sVar30,a1_01,a2);
      }
      local_cb8 = sVar30.len;
      local_ac0 = sVar30.str;
      sVar30 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      local_600 = paVar28;
      prStack_5f8 = prVar29;
      runtime::runtime_duffzero_00474374(&local_618);
      local_5e8 = local_950->Created;
      local_5e0 = local_ac0;
      local_5d8 = local_cb8;
      local_600 = local_a68;
      prStack_5f8 = (runtime_mapextra *)local_c98;
      local_5f0 = local_c90;
      local_5b0 = (local_950->Usage).CompletionTokens;
      local_5a8 = (local_950->Usage).PromptTokens;
      local_5a0 = (local_950->Usage).TotalTokens;
      local_588 = local_ac8;
      local_580 = local_cc8;
      local_578 = local_cc0;
      local_570 = local_a78;
      local_568 = local_ca8;
      local_560 = local_ca0;
      uVar3 = (local_950->Usage).PromptTokens;
      local_5d0 = sVar30;
      if (0 < (int)uVar3) {
        runtime::runtime_convT64(uVar3);
        (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
      }
      uVar3 = (local_950->Usage).CompletionTokens;
      if (0 < (int)uVar3) {
        runtime::runtime_convT64(uVar3);
        (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
      }
      uVar3 = (local_950->Usage).TotalTokens;
      if (0 < (int)uVar3) {
        runtime::runtime_convT64(uVar3);
        (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
      }
      pvVar15 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                            .Type,&local_600);
      v_00.data = pvVar15;
      v_00.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
      ;
      mVar42 = encoding/json::encoding_json_Marshal(v_00);
      prStack_908 = mVar42.~r0.cap;
      paStack_910 = mVar42.~r0.len;
      local_918 = mVar42.~r0.array;
      local_938.data = prVar29;
      local_938.tab = (runtime_itab *)paVar28;
      local_da0 = 0;
      runtime::runtime_deferreturn();
      mVar56.~r0.len = (int)paStack_910;
      mVar56.~r0.array = (uint8 *)local_918;
      mVar56.~r0.cap = (int)prStack_908;
      mVar56.~r2 = local_da0;
      mVar56.~r1.tab = (error_itab *)local_938.tab;
      mVar56.~r1.data = local_938.data;
      return mVar56;
    }
    local_c58 = uVar27;
    local_9d0 = paVar19;
    runtime::runtime_duffcopy_004746c2(&local_720,paVar19);
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (local_710 == (internal_abi_SliceType *)0x0) {
LAB_00d3a2e0:
      input = (string)ZEXT816(0);
    }
    else {
      uVar1 = (local_710->Type).Hash;
      if (uVar1 == 0x778cdb8) {
        if (local_710 != (internal_abi_SliceType *)&string___String_type) goto LAB_00d3a2e0;
        input = *local_708;
      }
      else {
        if ((uVar1 != 0xd99de76) || (local_710 != &__interface______Slice_type)) goto LAB_00d3a2e0;
        puVar26 = local_708->str;
        uVar20 = local_708->len;
        iVar11 = 0;
        input = (string)ZEXT816(0);
        local_c68 = uVar20;
        while( true ) {
          if ((int)uVar20 <= iVar11) break;
          piVar4 = *(internal_abi_MapType **)puVar26;
          if (piVar4 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar4->Type).Hash;
            prVar13 = *(runtime_hmap **)(puVar26 + 8);
            local_c70 = iVar11;
            local_a48 = puVar26;
            if (uVar1 == 0x778cdb8) {
              if (piVar4 == (internal_abi_MapType *)&string___String_type) {
                input = (string)runtime::runtime_concatstring2
                                          ((runtime_tmpBuf *)0x0,(string)input,*(string *)prVar13);
                iVar11 = local_c70;
                puVar26 = local_a48;
                uVar20 = local_c68;
              }
            }
            else if ((uVar1 == 0x38a195a4) && (piVar4 == &map_string_interface______Map_type)) {
              local_cd0 = input.len;
              local_ad0 = input.str;
              runtime::runtime_duffzero_0047438b(&local_800);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar13,&local_7e0);
              iVar11 = local_cd0;
              pcVar21 = (context_Context_itab *)local_ad0;
              while (input.len = iVar11, input.str = (uint8 *)pcVar21,
                    local_7e0.key != (unsafe_Pointer)0x0) {
                piVar5 = *(internal_abi_Type **)local_7e0.elem;
                if (piVar5 == (internal_abi_Type *)0x0) {
                  sVar34.len = iVar11;
                  sVar34.str = (char *)pcVar21;
                }
                else if ((piVar5->Hash == 0x778cdb8) && (piVar5 == &string___String_type)) {
                  a0_02.len = iVar11;
                  a0_02.str = (char *)pcVar21;
                  sVar34 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_02,
                                      **(string **)((int)local_7e0.elem + 8));
                }
                else {
                  sVar34.len = iVar11;
                  sVar34.str = (char *)pcVar21;
                }
                local_c78 = sVar34.len;
                local_980 = (context_Context_itab *)sVar34.str;
                runtime::runtime_mapiternext(&local_7e0);
                iVar11 = local_c78;
                pcVar21 = local_980;
              }
              iVar11 = local_c70;
              puVar26 = local_a48;
              uVar20 = local_c68;
            }
          }
          puVar26 = puVar26 + 0x10;
          iVar11 = iVar11 + 1;
        }
      }
    }
    sVar30 = app_internal_web_repository_api_repo_openai_model_repo_removeImageMarkdown(input);
    runtime::runtime_duffzero_00474379(&local_6c0);
    local_c68 = local_c98 + 1;
    local_690 = local_720;
    local_688 = local_718;
    local_670 = local_700;
    local_668 = local_6f8;
    local_678 = runtime::runtime_convTstring((string)sVar30);
    local_680 = &string___String_type;
    local_660 = local_6f0;
    local_658 = local_6e8;
    local_650 = local_6e0;
    local_648 = local_6d8;
    local_640 = local_6d0;
    local_638 = local_6c8;
    local_630 = local_6c0;
    local_628 = local_6b8;
    local_620 = local_6b0;
    local_618 = local_6a8;
    local_610 = local_6a0;
    local_608 = local_698;
    if (local_c90 < local_c68) {
      _Var40 = runtime::runtime_growslice
                         (local_a68,local_c68,local_c90,1,
                          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices___Struct_type
                           .Type);
      uVar20 = _Var40.cap;
      local_c98 = _Var40.len;
      local_a68 = _Var40.array;
    }
    else {
      uVar20 = local_c90;
      local_c98 = local_c68;
    }
    local_c90 = uVar20;
    runtime::runtime_duffcopy_004746c2(local_a68 + (local_c98 - 1),&local_690);
    if ((((local_6b8 == 0xe) && (*local_6c0 == 0x5f746e65746e6f63)) &&
        ((sdword)local_6c0[1] == 0x746c6966)) && (*(short *)((int)local_6c0 + 0xc) == 0x7265)) {
      (*pvVar23->Set)(self_00,in_stack_fffffffffffff060,in_stack_fffffffffffff070);
      uVar20 = local_c90;
    }
    paVar19 = local_9d0 + 1;
    uVar27 = local_c58 + 1;
  } while( true );
}

