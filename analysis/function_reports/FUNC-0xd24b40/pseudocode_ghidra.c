// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).ReportAgentBehavior  (FUNC-0xd24b40, entry 0xd24b40)


/* WARNING: Removing unreachable block (ram,0x00d255b8) */
/* WARNING: Removing unreachable block (ram,0x00d25293) */
/* WARNING: Removing unreachable block (ram,0x00d251e9) */
/* WARNING: Removing unreachable block (ram,0x00d2511a) */
/* WARNING: Removing unreachable block (ram,0x00d24eb3) */
/* WARNING: Removing unreachable block (ram,0x00d25076) */
/* WARNING: Removing unreachable block (ram,0x00d25180) */
/* WARNING: Removing unreachable block (ram,0x00d2525a) */
/* WARNING: Removing unreachable block (ram,0x00d25389) */
/* WARNING: Removing unreachable block (ram,0x00d25442) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).ReportAgentBehavior(app/internal/web/repository/api_repo/adm_manage_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message payload,
   string reqType, []string abilityList,
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.AgentBehaviorResponse
   * ~r0, 
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.AgentBehaviorResponse
   * ~r0, error ~r1, error ~r1)
   Golang function info: {@address 021c63a8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:611
   Golang stacktrace signature: [partial] func
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).ReportAgentBehavior(8, struct?
   {8, 8}, struct? {8, 8, 8}, struct? {8, 8}, struct? {8, 8, ...}) ???
   Golang signature [from_rtti_method]: func (*repo) ReportAgentBehavior(core.Context,
   []openai_model_entity.Message, string, []string) (*adm_manage_api_entity.AgentBehaviorResponse,
   error)
   Golang method in type {@address 0104b440 *adm_manage_api_repo.repo} */

multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
 app/internal/web/repository/api_repo/adm_manage_api_repo::
 app_internal_web_repository_api_repo_adm_manage_api_repo___repo__ReportAgentBehavior
           (app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
           __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
           param_3,string param_4,__string param_5)

{
  bool bVar1;
  undefined1 auVar2 [24];
  void *pvVar3;
  char cVar4;
  int extraout_RAX;
  unsafe_Pointer pvVar5;
  unsafe_Pointer pvVar6;
  time_Duration timeout;
  undefined8 *puVar7;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar8;
  context_CancelFunc *_context;
  context_CancelFunc *_context_00;
  uint uVar9;
  uint oldCap;
  uint uVar10;
  int iVar11;
  int dstLen;
  undefined8 uVar12;
  string sVar13;
  any v;
  string sVar14;
  context_Context parent;
  string s;
  string s_00;
  string val;
  error eVar15;
  string val_00;
  multireturn_context_Context_context_CancelFunc___ mVar16;
  __byte val_01;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var17;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
  mVar18;
  __byte data;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
  mVar19;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
  mVar20;
  multireturn___byte_error_ mVar21;
  multireturn___uint8_error_ mVar22;
  string a1;
  any v_00;
  string rawurl;
  string s_01;
  string s_02;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  string method;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message param_3_spill
  ;
  string param_4_spill;
  undefined8 local_3c0;
  undefined1 local_3b8 [120];
  undefined1 local_340 [55];
  undefined1 local_309;
  int local_308;
  int local_300;
  int local_2f8;
  int local_2f0;
  int local_2e8;
  error_itab *local_2e0;
  error_itab *local_2d8;
  int local_2d0;
  uint local_2c8;
  uint local_2c0;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
  *local_2b8;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_2b0;
  uint8 *local_2a8;
  uint8 *local_2a0;
  uint8 *local_298;
  void *local_290;
  net_http_Header local_288;
  net_http_Header local_280;
  void *local_278;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_270;
  uint8 *local_268;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_260;
  undefined8 *local_258;
  interface___ (*local_250) [2];
  interface___ (*local_248) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_240;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_238;
  string (*local_230) [1];
  string (*local_228) [1];
  interface___ (*local_220) [2];
  uint8 *local_218;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *local_210;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
  *local_208;
  error_itab *local_200;
  unsafe_Pointer pvStack_1f8;
  undefined1 local_1f0 [72];
  undefined8 *local_1a8;
  int local_1a0;
  uint8 *local_190;
  int local_188;
  string local_180;
  char *local_170;
  int local_168;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_150;
  int local_148;
  int local_140;
  string *local_138;
  int local_130;
  int local_128;
  undefined8 local_120;
  undefined1 local_118 [24];
  undefined1 local_100 [104];
  undefined8 local_98;
  unsafe_Pointer apvStack_90 [16];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.AgentBehaviorResponse
                       * &resp@[???]
                       Unresolved local var: error keyInfoErr@[???]
                       Unresolved local var: []uint8 paramsJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 respBytes@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo.agentBehaviorRequest.1
                       req@[???] */
  uVar12 = 0;
  pvVar6 = (unsafe_Pointer)0x0;
  while (local_340 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_309 = 0;
  local_2b8 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
               *)0x0;
  local_210 = self;
  local_200 = (error_itab *)uVar12;
  pvStack_1f8 = pvVar6;
  local_10 = (context_CancelFunc *)uVar12;
  sVar13 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_98 = uVar12;
  apvStack_90[0] = pvVar6;
  runtime::runtime_duffzero_00474382(apvStack_90);
  app_internal_web_repository_api_repo_adm_manage_api_repo___repo__GetKeyInfo
            (local_210,param_2,(string)sVar13);
  local_98 = local_3c0;
  runtime::runtime_duffcopy_004746d0(apvStack_90,local_3b8);
  local_120 = local_98;
  runtime::runtime_duffcopy_004746d0(local_118,apvStack_90);
  if (extraout_RAX == 0) {
    runtime::runtime_duffcopy_004746ec(local_1f0,local_100);
                    /* Unresolved local var: string item@[???] */
    if (local_1a8 == (undefined8 *)0x0) {
      bVar1 = true;
    }
    else {
      local_2c0 = local_1a0;
      for (uVar9 = 0; (int)uVar9 < local_1a0; uVar9 = uVar9 + 1) {
        if (local_1a8[1] == 0xe) {
          local_2c8 = uVar9;
          local_258 = local_1a8;
          cVar4 = runtime::runtime_memequal(*local_1a8,"behavior_audit",0xe);
          if (cVar4 != '\0') {
            bVar1 = true;
            goto LAB_00d256a0;
          }
          uVar9 = local_2c8;
          local_1a8 = local_258;
          local_1a0 = local_2c0;
        }
        local_1a8 = local_1a8 + 2;
      }
      bVar1 = false;
    }
LAB_00d256a0:
    if (!bVar1) {
      return (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
              )ZEXT824(0);
    }
  }
  sVar13 = app/internal/pkg/intid::app_internal_pkg_intid_AppString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_2c0 = sVar13.len;
  local_218 = sVar13.str;
  sVar13 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  runtime::runtime_duffcopy_004746de(&local_190,&DAT_01b07cd0);
  local_190 = local_218;
  local_188 = local_2c0;
  local_138 = param_5.array;
  local_130 = param_5.len;
  local_128 = param_5.cap;
  local_180 = sVar13;
  local_170 = param_4.str;
  local_168 = param_4.len;
  local_150 = param_3.array;
  local_148 = param_3.len;
  local_140 = param_3.cap;
  pvVar5 = runtime::runtime_convT
                     (&app_internal_web_repository_api_repo_adm_manage_api_repo_agentBehaviorRequest___Struct_type
                       .Type,&local_190);
  v.data = pvVar5;
  v.tab = (interface____itab *)
          &
          app_internal_web_repository_api_repo_adm_manage_api_repo_agentBehaviorRequest___Struct_type
  ;
  mVar21 = encoding/json::encoding_json_Marshal(v);
  local_278 = mVar21.~r1.data;
  local_2d8 = mVar21.~r1.tab;
  local_2e8 = mVar21.~r0.cap;
  local_2f0 = mVar21.~r0.len;
  local_298 = mVar21.~r0.array;
  if (local_2d8 != (error_itab *)0x0) {
    sVar14 = (*local_2d8->Error)(local_278);
    local_2c0 = sVar14.len;
    local_218 = (uint8 *)sVar14.str;
    local_220 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_220)[0].tab = (interface____itab *)&string___String_type;
    (*local_220)[0].data = &gostr_report_agent_behavior_marshal_er;
    sVar14.len = local_2c0;
    sVar14.str = (char *)local_218;
    pvVar6 = runtime::runtime_convTstring(sVar14);
    (*local_220)[1].tab = (interface____itab *)&string___String_type;
    (*local_220)[1].data = pvVar6;
    args.len = 2;
    args.array = (interface___ *)local_220;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    auVar2._8_8_ = local_278;
    auVar2._0_8_ = local_2d8;
    auVar2._16_8_ = 0;
    return (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
            )(auVar2 << 0x40);
  }
  sVar13 = app_internal_web_repository_api_repo_adm_manage_api_repo_getDomain();
  a1.len = 0x23;
  a1.str = "/llmsec/api/moderate/agent-behavior";
  sVar14 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar13,a1);
  local_2d0 = sVar14.len;
  local_268 = (uint8 *)sVar14.str;
  sVar13.len = 0x15;
  sVar13.str = (uint8 *)"agent_behavior_report";
  timeout = app_internal_web_repository_api_repo_adm_manage_api_repo_getTimeout(sVar13);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar16 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar16.~r1;
  local_309 = 1;
  rawurl.len = local_2d0;
  rawurl.str = local_268;
  method.len = 4;
  method.str = (uint8 *)"POST";
  local_2b0 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar16.~r0,rawurl,method);
  local_280 = local_2b0->req->Header;
  s.len = 0xc;
  s.str = "Content-Type";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_2c0 = sVar14.len;
  local_218 = (uint8 *)sVar14.str;
  local_228 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_228)[0].len = 0x10;
  (*local_228)[0].str = "application/json";
  s_01.len = local_2c0;
  s_01.str = (char *)local_218;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_280,
                      s_01);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_228;
  sVar13 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_308 = sVar13.len;
  local_2a8 = sVar13.str;
  local_288 = local_2b0->req->Header;
  s_00.len = 0xe;
  s_00.str = "x-aisg-api-key";
  sVar14 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_2c0 = sVar14.len;
  local_218 = (uint8 *)sVar14.str;
  local_230 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_230)[0].len = local_308;
  (*local_230)[0].str = (char *)local_2a8;
  s_02.len = local_2c0;
  s_02.str = (char *)local_218;
  puVar7 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_288,
                      s_02);
  puVar7[1] = 1;
  puVar7[2] = 1;
  *puVar7 = local_230;
  val_01.len = local_2f0;
  val_01.array = local_298;
  val_01.cap = local_2e8;
  runtime::runtime_convTslice(val_01);
  local_270 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Body
                        ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_2b0);
  pvVar3 = net_http_DefaultTransport.data;
  (local_270->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_270->setting).Transport.data = pvVar3;
  local_260 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_238 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_238->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar8 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar8->Api).len = local_2d0;
  (paVar8->Api).str = (char *)local_268;
  (paVar8->Module).len = 0x15;
  (paVar8->Module).str = "agent_behavior_report";
  local_238->R = paVar8;
  local_260 = local_238;
  local_2c0 = (local_270->setting).FilterChains.len;
  uVar9 = local_2c0 + 1;
  oldCap = (local_270->setting).FilterChains.cap;
  local_240 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_270->setting).FilterChains.array;
  if (oldCap < uVar9) {
    _Var17 = runtime::runtime_growslice
                       (local_240,uVar9,oldCap,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    oldCap = _Var17.cap;
    uVar9 = _Var17.len;
    local_240 = _Var17.array;
  }
  iVar11 = local_2c0 - oldCap;
  dstLen = uVar9 - local_2c0;
  uVar10 = local_2c0 << 3;
  local_2c8 = oldCap;
  local_2c0 = uVar9;
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_240 + (uVar10 & iVar11 >> 0x3f)),dstLen,&local_260,1);
  (local_270->setting).FilterChains.len = local_2c0;
  (local_270->setting).FilterChains.cap = local_2c8;
  (local_270->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_240;
  mVar22 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_270);
  local_278 = mVar22.~r1.data;
  local_2d8 = mVar22.~r1.tab;
  local_2f8 = mVar22.~r0.cap;
  local_300 = mVar22.~r0.len;
  local_2a0 = mVar22.~r0.array;
  if (local_2d8 != (error_itab *)0x0) {
    sVar14 = (*local_2d8->Error)(local_278);
    local_2c0 = sVar14.len;
    local_218 = (uint8 *)sVar14.str;
    local_248 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_248)[0].tab = (interface____itab *)&string___String_type;
    (*local_248)[0].data = &gostr_report_agent_behavior_api_err;
    val.len = local_2c0;
    val.str = (char *)local_218;
    pvVar6 = runtime::runtime_convTstring(val);
    (*local_248)[1].tab = (interface____itab *)&string___String_type;
    (*local_248)[1].data = pvVar6;
    args_00.len = 2;
    args_00.array = (interface___ *)local_248;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    local_2b8 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
                 *)0x0;
    local_200 = local_2d8;
    pvStack_1f8 = local_278;
    local_309 = 0;
    (*local_10->F)(_context);
    mVar18.~r1.tab = local_200;
    mVar18.~r0 = local_2b8;
    mVar18.~r1.data = pvStack_1f8;
    return mVar18;
  }
                    /* Unresolved local var: error jsonErr@[???] */
  local_208 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___Struct_type
                          .Type);
  data.len = local_300;
  data.array = local_2a0;
  data.cap = local_2f8;
  v_00.data = local_208;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
              _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___Pointer_type
  ;
  eVar15 = encoding/json::encoding_json_Unmarshal(data,v_00);
  local_290 = eVar15.data;
  local_2e0 = eVar15.tab;
  if (local_2e0 == (error_itab *)0x0) {
    local_2b8 = local_208;
    local_309 = 0;
    local_200 = (error_itab *)uVar12;
    pvStack_1f8 = pvVar6;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    mVar20.~r1.tab = local_200;
    mVar20.~r0 = local_2b8;
    mVar20.~r1.data = pvStack_1f8;
    return mVar20;
  }
  sVar14 = (*local_2e0->Error)(local_290);
  local_2c0 = sVar14.len;
  local_218 = (uint8 *)sVar14.str;
  local_250 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
  (*local_250)[0].tab = (interface____itab *)&string___String_type;
  (*local_250)[0].data = &gostr_report_agent_behavior_unmarshal_e;
  val_00.len = local_2c0;
  val_00.str = (char *)local_218;
  pvVar6 = runtime::runtime_convTstring(val_00);
  (*local_250)[1].tab = (interface____itab *)&string___String_type;
  (*local_250)[1].data = pvVar6;
  args_01.len = 2;
  args_01.array = (interface___ *)local_250;
  args_01.cap = 2;
  app/internal/pkg/log::app_internal_pkg_log_Error
            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
  local_2b8 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
               *)0x0;
  local_200 = local_2e0;
  pvStack_1f8 = local_290;
  local_309 = 0;
  (*local_10->F)(_context_00);
  mVar19.~r1.tab = local_200;
  mVar19.~r0 = local_2b8;
  mVar19.~r1.data = pvStack_1f8;
  return mVar19;
}

