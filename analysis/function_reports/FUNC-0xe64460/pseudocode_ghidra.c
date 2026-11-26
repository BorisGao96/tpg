// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).getPromptTokens  (FUNC-0xe64460, entry 0xe64460)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).getPromptTokens(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string model,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message message,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.FunctionStruct
   function, int ~r0)
   Golang function info: {@address 021f2c48 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:554
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).getPromptTokens(8, struct? {8, 8}, struct? {8, 8},
   struct? {8, 8, 8}, struct? {8, 8, ...}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware) getPromptTokens(???)
   ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

int app/internal/router/middleware::app_internal_router_middleware___middleware__getPromptTokens
              (app_internal_router_middleware_middleware *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message messages;
  bool bVar1;
  uint64 val;
  unsafe_Pointer pvVar2;
  go_uber_org_zap_SugaredLogger *pgVar3;
  void *in_RCX;
  runtime_itab *in_RBX;
  undefined8 in_R8;
  undefined8 in_R9;
  int in_R10;
  undefined8 uVar4;
  undefined8 uVar5;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  string s;
  __string elems;
  app_internal_router_middleware_middleware *self_spill;
  runtime_itab *prStack0000000000000028;
  void *pvStack0000000000000030;
  undefined8 uStack0000000000000048;
  undefined8 uStack0000000000000050;
  int iStack0000000000000058;
  string *psStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
  uVar4 = 0;
  uVar5 = 0;
  pvStack0000000000000030 = in_RCX;
  prStack0000000000000028 = in_RBX;
  uStack0000000000000048 = in_R8;
  uStack0000000000000050 = in_R9;
  iStack0000000000000058 = in_R10;
                    /* Unresolved local var: int tokenNum@[???] */
  while (&psStack_20 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  c_01.data = pvStack0000000000000030;
  c_01.tab = prStack0000000000000028;
  bVar1 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool(c_01);
  if (bVar1) {
    messages.len = uStack0000000000000050;
    messages.array =
         (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
         uStack0000000000000048;
    messages.cap = iStack0000000000000058;
    elems = app_internal_router_middleware_getMultiModalText(messages);
    s = strings::strings_Join((__string)elems,(string)ZEXT816(0));
    val = runtime::runtime_countrunes(s);
  }
  else {
    val = 0;
  }
  pvVar2 = runtime::runtime_convT64(val);
  (**(code **)&prStack0000000000000028[0xb].hash)
            (pvStack0000000000000030,"prompt_tokens",0xd,&int___Int_type,pvVar2);
  pvVar2 = runtime::runtime_convT64(val);
  (**(code **)&prStack0000000000000028[0xb].hash)
            (pvStack0000000000000030,"total_tokens",0xc,&int___Int_type,pvVar2);
  c.data = pvStack0000000000000030;
  c.tab = prStack0000000000000028;
  pgVar3 = (go_uber_org_zap_SugaredLogger *)app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
  psStack_20 = &gostr_get_request_tokenize_;
  local_18 = (internal_abi_Type *)uVar4;
  pvStack_10 = (unsafe_Pointer)uVar5;
  pvStack_10 = runtime::runtime_convT64(val);
  local_18 = &int___Int_type;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar3);
  c_00.data = pvStack0000000000000030;
  c_00.tab = prStack0000000000000028;
  pgVar3 = (go_uber_org_zap_SugaredLogger *)
           app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
  runtime::runtime_convT64(val);
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(pgVar3);
  return val;
}

