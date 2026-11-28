// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessWhiteAnswerNotStream  (FUNC-0xe007a0, entry 0xe007a0)


/* WARNING: Removing unreachable block (ram,0x00e00b4e) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessWhiteAnswerNotStream(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, string rstContent,
   encoding/json.RawMessage ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021e8a98 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1072
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).doProcessWhiteAnswerNotStream(???, struct? {???,
   ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   doProcessWhiteAnswerNotStream(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__doProcessWhiteAnswerNotStream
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
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_13;
  string val;
  string val_00;
  bool bVar1;
  bool bVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  func_unsafe_Pointer__unsafe_Pointer__bool *pfVar7;
  unsafe_Pointer pvVar8;
  void *in_RCX;
  runtime_itab *in_RBX;
  int iVar9;
  int in_RSI;
  char *in_RDI;
  internal_abi_Type *piVar10;
  undefined8 uVar11;
  string sVar12;
  any v;
  string sVar13;
  __byte _Var14;
  multireturn___byte_error_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  string field;
  string field_00;
  __interface___ _Var17;
  app_internal_web_service_chat_service_service *self_spill;
  runtime_itab *prStack0000000000000168;
  void *pvStack0000000000000170;
  char *pcStack0000000000000178;
  int iStack0000000000000180;
  int local_150;
  int local_148;
  int local_140;
  int local_138;
  int local_130;
  int local_128;
  uint8 local_120 [32];
  uint8 *local_100;
  uint8 *local_f8;
  uint8 *local_f0;
  go_uber_org_zap_SugaredLogger *local_e8;
  internal_abi_Type *local_e0;
  uint8 *local_d8;
  uint8 *local_d0;
  app_internal_web_service_chat_service_service *local_c8;
  internal_abi_Type *local_c0;
  unsafe_Pointer pvStack_b8;
  internal_abi_Type *local_b0;
  undefined8 uStack_a8;
  undefined8 local_a0;
  int local_98;
  uint8 *local_90;
  int local_88;
  uint8 *local_80;
  int local_78;
  int local_60;
  int local_58;
  int local_50;
  int local_48;
  int local_40;
  uint8 *local_38;
  int local_30;
  int local_28;
  uint8 *local_20;
  int local_18;
  int local_10;
  
  piVar10 = (internal_abi_Type *)0x0;
  uVar11 = 0;
  pvStack0000000000000170 = in_RCX;
  prStack0000000000000168 = in_RBX;
  iStack0000000000000180 = in_RSI;
  pcStack0000000000000178 = in_RDI;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       replyCustom@[???] */
  while (&local_150 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_c8 = self;
  app_internal_web_service_chat_service___service__getCompletionTokens(self);
  local_128 = math/rand::math_rand_Intn(2000);
  sVar13.len = iStack0000000000000180;
  sVar13.str = pcStack0000000000000178;
  iVar3 = runtime::runtime_countrunes(sVar13);
  time::time_Sleep((iVar3 * 0x32 + local_128) * 1000000);
  c.data = pvStack0000000000000170;
  c.tab = prStack0000000000000168;
  sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c);
  if (sVar12.len == 0) {
    iVar9 = 0;
    iVar3 = 0;
    local_f8 = (uint8 *)0x0;
  }
  else {
    c_00.data = pvStack0000000000000170;
    c_00.tab = prStack0000000000000168;
    sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_00);
    _Var14 = runtime::runtime_stringtoslicebyte(&local_120,(string)sVar12);
    bVar1 = encoding/json::encoding_json_Valid(_Var14);
    if (bVar1) {
      c_01.data = pvStack0000000000000170;
      c_01.tab = prStack0000000000000168;
      sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_01);
      _Var14 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar12);
      iVar3 = _Var14.cap;
      iVar9 = _Var14.len;
      local_f8 = _Var14.array;
    }
    else {
      iVar9 = 0;
      iVar3 = 0;
      local_f8 = (uint8 *)0x0;
    }
  }
  c_02.data = pvStack0000000000000170;
  c_02.tab = prStack0000000000000168;
  sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_02);
  if (sVar12.len == 0) {
    local_18 = 0;
    local_10 = 0;
    local_f0 = (uint8 *)0x0;
  }
  else {
    c_03.data = pvStack0000000000000170;
    c_03.tab = prStack0000000000000168;
    sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_03);
    _Var14 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar12);
    local_10 = _Var14.cap;
    local_18 = _Var14.len;
    local_f0 = _Var14.array;
  }
  c_04.data = pvStack0000000000000170;
  c_04.tab = prStack0000000000000168;
  local_128 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_04);
  c_05.data = pvStack0000000000000170;
  c_05.tab = prStack0000000000000168;
  sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_05);
  local_130 = sVar12.len;
  local_d0 = sVar12.str;
  c_06.data = pvStack0000000000000170;
  c_06.tab = prStack0000000000000168;
  sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_06);
  local_138 = sVar12.len;
  local_d8 = sVar12.str;
  c_07.data = pvStack0000000000000170;
  c_07.tab = prStack0000000000000168;
  sVar12.len = 0x11;
  sVar12.str = (uint8 *)"completion_tokens";
  local_140 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_07,sVar12);
  c_08.data = pvStack0000000000000170;
  c_08.tab = prStack0000000000000168;
  field.len = 0xd;
  field.str = (uint8 *)"prompt_tokens";
  local_148 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_08,field);
  c_09.data = pvStack0000000000000170;
  c_09.tab = prStack0000000000000168;
  field_00.len = 0xc;
  field_00.str = (uint8 *)"total_tokens";
  local_150 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_09,field_00);
  c_10.data = pvStack0000000000000170;
  c_10.tab = prStack0000000000000168;
  iVar4 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_10);
  c_11.data = pvStack0000000000000170;
  c_11.tab = prStack0000000000000168;
  iVar5 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_11);
  c_12.data = pvStack0000000000000170;
  c_12.tab = prStack0000000000000168;
  iVar6 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_12);
  local_b0 = piVar10;
  uStack_a8 = uVar11;
  runtime::runtime_duffzero_00474374(&local_c8);
  local_98 = local_128;
  local_90 = local_d0;
  local_88 = local_130;
  local_80 = local_d8;
  local_78 = local_138;
  local_e0 = (internal_abi_Type *)
             runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices___Array_type
                         .Type);
  local_e0->PtrBytes = 9;
  (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
     *)&local_e0->Size_)->Message).Role.str = &DAT_010f6ffe;
  val.len = iStack0000000000000180;
  val.str = pcStack0000000000000178;
  pfVar7 = runtime::runtime_convTstring(val);
  ((interface___ *)&local_e0->Hash)->tab = (interface____itab *)&string___String_type;
  local_40 = iVar5 - iVar6;
  local_e0->Equal = pfVar7;
  local_b0 = local_e0;
  uStack_a8 = 1;
  local_a0 = 1;
  local_60 = local_140;
  local_58 = local_148;
  local_50 = local_150;
  local_38 = local_f8;
  local_20 = local_f0;
  local_48 = iVar4;
  local_30 = iVar9;
  local_28 = iVar3;
  pvVar8 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                       .Type,&local_b0);
  v.data = pvVar8;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
  ;
  mVar15 = encoding/json::encoding_json_Marshal(v);
  mVar16.~r0.cap = mVar15.~r0.cap;
  mVar16.~r0.len = mVar15.~r0.len;
  local_100 = mVar15.~r0.array;
  ctx.data = pvStack0000000000000170;
  ctx.tab = prStack0000000000000168;
  bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar2) {
    sVar13 = strconv::strconv_FormatInt(0,10);
    pvVar8 = runtime::runtime_convTstring(sVar13);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"status",6,&string___String_type,pvVar8);
    val_00.len = iStack0000000000000180;
    val_00.str = pcStack0000000000000178;
    pvVar8 = runtime::runtime_convTstring(val_00);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar8);
    c_13.data = pvStack0000000000000170;
    c_13.tab = prStack0000000000000168;
    local_e8 = (go_uber_org_zap_SugaredLogger *)
               app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_13);
    sVar12 = app_internal_web_service_chat_service___service__getCompletionTraceLogData(local_c8);
    local_c0 = piVar10;
    pvStack_b8 = (unsafe_Pointer)uVar11;
    pvStack_b8 = runtime::runtime_convTstring((string)sVar12);
    local_c0 = &string___String_type;
    _Var17.len = 1;
    _Var17.array = (interface___ *)&local_c0;
    _Var17.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_e8,_Var17);
  }
  mVar16.~r0.array = local_100;
  mVar16.~r1.tab = (runtime_itab *)0x0;
  mVar16.~r1.data = (void *)0x0;
  mVar16.~r2 = 0;
  return mVar16;
}

