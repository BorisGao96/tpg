// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetPromptTemplate  (FUNC-0xd20f40, entry 0xd20f40)


/* WARNING: Removing unreachable block (ram,0x00d2230a) */
/* WARNING: Removing unreachable block (ram,0x00d21b47) */
/* WARNING: Removing unreachable block (ram,0x00d22059) */
/* WARNING: Removing unreachable block (ram,0x00d217c2) */
/* WARNING: Removing unreachable block (ram,0x00d21968) */
/* WARNING: Removing unreachable block (ram,0x00d21506) */
/* WARNING: Removing unreachable block (ram,0x00d213e2) */
/* WARNING: Removing unreachable block (ram,0x00d21332) */
/* WARNING: Removing unreachable block (ram,0x00d21284) */
/* WARNING: Removing unreachable block (ram,0x00d21175) */
/* WARNING: Removing unreachable block (ram,0x00d21217) */
/* WARNING: Removing unreachable block (ram,0x00d212d0) */
/* WARNING: Removing unreachable block (ram,0x00d21378) */
/* WARNING: Removing unreachable block (ram,0x00d21420) */
/* WARNING: Removing unreachable block (ram,0x00d215f0) */
/* WARNING: Removing unreachable block (ram,0x00d218c2) */
/* WARNING: Removing unreachable block (ram,0x00d2180b) */
/* WARNING: Removing unreachable block (ram,0x00d220cc) */
/* WARNING: Removing unreachable block (ram,0x00d21bc0) */
/* WARNING: Removing unreachable block (ram,0x00d22353) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetPromptTemplate(app/internal/web/repository/api_repo/adm_manage_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string promptId,
   []app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateMessage
   ~r0, 
   []app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateMessage
   ~r0, string ~r1, string ~r1,
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateModelParams
   ~r2, 
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateVarParams
   ~r3, 
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateDatasetsParams
   ~r4, []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct ~r5,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct ~r5,
   string ~r6, error ~r7, int ~r8, int ~r8)
   Golang function info: {@address 021c61f8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:314
   Golang stacktrace signature: [partial] func
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetPromptTemplate(8, struct? {8,
   8}, struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*repo) GetPromptTemplate(core.Context, string)
   ([]adm_manage_api_entity.PromptTemplateMessage, string,
   adm_manage_api_entity.PromptTemplateModelParams, adm_manage_api_entity.PromptTemplateVarParams,
   adm_manage_api_entity.PromptTemplateDatasetsParams, []openai_model_entity.ToolStruct, string,
   error, int)
   Golang method in type {@address 0104b440 *adm_manage_api_repo.repo} */

multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
 app/internal/web/repository/api_repo/adm_manage_api_repo::
 app_internal_web_repository_api_repo_adm_manage_api_repo___repo__GetPromptTemplate
           (app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams
  *_context;
  int iVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *paVar2;
  undefined1 auVar3 [288];
  undefined1 auVar4 [288];
  void *pvVar5;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateResponse
  *paVar6;
  bool bVar7;
  time_Duration timeout;
  undefined8 *puVar8;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar9;
  int iVar10;
  unsafe_Pointer pvVar11;
  internal_abi_Type *piVar12;
  float64 *pfVar13;
  float64 *pfVar14;
  float64 *pfVar15;
  uint uVar16;
  float64 *pfVar17;
  float64 *pfVar18;
  float64 *pfVar19;
  uint uVar20;
  float64 *pfVar21;
  float64 *pfVar22;
  float64 *pfVar23;
  int iVar24;
  float64 *pfVar25;
  float64 *pfVar26;
  float64 *pfVar27;
  char *pcVar28;
  int *piVar29;
  int *piVar30;
  int *piVar31;
  float64 *pfVar32;
  float64 *pfVar33;
  float64 *pfVar34;
  int *piVar35;
  int *piVar36;
  int *piVar37;
  int *piVar38;
  int *piVar39;
  int *piVar40;
  int *piVar41;
  int *piVar42;
  int *piVar43;
  undefined8 uVar44;
  undefined8 uVar45;
  string sVar46;
  string sVar47;
  context_Context parent;
  string sVar48;
  string val;
  error eVar49;
  string val_00;
  string val_01;
  error eVar50;
  multireturn_context_Context_context_CancelFunc___ mVar51;
  __string _Var52;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var53;
  __byte _Var54;
  multireturn___uint8_error_ mVar55;
  any v;
  any v_00;
  interface___ iVar56;
  string rawurl;
  string s;
  string ky;
  string s_00;
  string s_01;
  string substr;
  string message;
  multireturn_unsafe_Pointer_bool_ mVar57;
  interface___ iVar58;
  interface___ iVar59;
  interface___ iVar60;
  multireturn_interface____bool_ mVar61;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  __interface___ args_04;
  __interface___ args_05;
  string method;
  multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
  mVar62;
  undefined1 auVar63 [248];
  undefined1 auVar64 [248];
  undefined1 auVar65 [248];
  undefined1 auVar66 [224];
  undefined1 auVar67 [224];
  undefined1 auVar68 [224];
  undefined1 auVar69 [24];
  undefined1 auVar70 [24];
  undefined1 auVar71 [24];
  undefined1 auVar72 [16];
  undefined1 auVar73 [16];
  undefined1 auVar74 [16];
  undefined1 auVar75 [40];
  undefined1 auVar76 [40];
  undefined1 auVar77 [40];
  undefined1 auVar78 [16];
  undefined1 auVar79 [16];
  undefined1 auVar80 [16];
  undefined1 auVar81 [24];
  undefined1 auVar82 [24];
  undefined1 auVar83 [24];
  undefined1 auVar84 [16];
  undefined1 auVar85 [16];
  undefined1 auVar86 [16];
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams
  ~r2_return_result_alias;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams
  ~r3_return_result_alias;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams
  ~r4_return_result_alias;
  string ~r6_return_result_alias;
  error ~r7_return_result_alias;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  uint8 *local_400;
  net_http_Header local_3f8;
  void *local_3f0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_3e8;
  uint8 *local_3e0;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_3d8;
  interface___ (*local_3d0) [3];
  interface___ (*local_3c8) [2];
  unsafe_Pointer local_3c0;
  github_com_pkg_errors_stack *local_3b8;
  interface___ (*local_3b0) [2];
  interface___ (*local_3a8) [2];
  interface___ (*local_3a0) [2];
  interface___ (*local_398) [3];
  interface___ (*local_390) [2];
  github_com_beego_beego_v2_client_httplib_FilterChain **local_388;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_380;
  string (*local_378) [1];
  string *local_370;
  string (*local_368) [1];
  char *local_360;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateResponse
  *local_358;
  char *local_350;
  int iStack_348;
  char *local_340;
  int local_338;
  char *local_330;
  int local_328;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *local_320;
  int local_318;
  int iStack_310;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage
  *local_308;
  int iStack_300;
  int iStack_2f8;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
  *local_2f0;
  int iStack_2e8;
  int local_2e0;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
  *paStack_2d8;
  int local_2d0;
  int iStack_2c8;
  undefined8 local_2c0;
  undefined8 uStack_2b8;
  undefined8 local_2b0;
  undefined8 uStack_2a8;
  undefined8 local_2a0;
  undefined8 uStack_298;
  undefined8 local_290;
  undefined8 uStack_288;
  undefined8 local_280;
  undefined8 uStack_278;
  undefined8 local_270;
  undefined8 uStack_268;
  undefined8 local_260;
  undefined8 uStack_258;
  undefined8 local_250;
  undefined8 uStack_248;
  undefined8 local_240;
  undefined8 uStack_238;
  string *local_230;
  int local_228;
  int iStack_220;
  char *local_218;
  int iStack_210;
  float64 local_208;
  int iStack_200;
  undefined8 local_1f8;
  undefined8 uStack_1f0;
  undefined8 uStack_1e8;
  undefined8 local_1e0;
  undefined8 uStack_1d8;
  undefined8 local_1d0;
  undefined8 uStack_1c8;
  undefined8 local_1c0;
  undefined8 uStack_1b8;
  undefined8 uStack_1b0;
  undefined8 local_1a8;
  undefined8 uStack_1a0;
  undefined8 local_198;
  undefined8 uStack_190;
  undefined8 local_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined8 local_170;
  undefined8 uStack_168;
  undefined8 local_160;
  undefined8 uStack_158;
  undefined1 local_150 [32];
  undefined1 local_130 [48];
  undefined1 local_100 [32];
  undefined1 local_e0 [48];
  undefined1 local_b0 [32];
  undefined1 local_90 [48];
  undefined1 local_60 [56];
  undefined1 local_28 [24];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateResponse
                       * &response@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: error err@[???] */
  iVar24 = param_3.len;
  pcVar28 = param_3.str;
  uVar44 = 0;
  uVar45 = 0;
  while (&local_400 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_308 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage
               *)0x0;
  local_350 = (char *)uVar44;
  iStack_348 = uVar45;
  iStack_300 = uVar44;
  iStack_2f8 = uVar45;
  local_10 = (context_CancelFunc *)uVar44;
  runtime::runtime_duffzero_00474390(local_28);
  local_320 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct
               *)0x0;
  local_318 = uVar44;
  iStack_310 = uVar45;
  bVar7 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool
                    ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (bVar7) {
    local_308 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage
                 *)&runtime_zerobase;
    local_350 = (char *)uVar44;
    iStack_348 = uVar45;
    iStack_300 = uVar44;
    iStack_2f8 = uVar45;
    runtime::runtime_duffzero_00474390(local_28);
    ~r3_return_result_alias.VarsData.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)uVar44;
    ~r3_return_result_alias.VarsData.len = uVar45;
    ~r3_return_result_alias.VarsData.cap = uVar44;
    ~r3_return_result_alias.VarsData2.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)uVar45;
    ~r3_return_result_alias.VarsData2.len = uVar44;
    ~r3_return_result_alias.VarsData2.cap = uVar45;
    ~r4_return_result_alias.DatasetsIds.array = (string *)uVar44;
    ~r4_return_result_alias.DatasetsIds.len = uVar44;
    ~r4_return_result_alias.DatasetsIds.cap = uVar45;
    ~r4_return_result_alias.Query.str = (char *)uVar44;
    ~r4_return_result_alias.Query.len = uVar45;
    ~r4_return_result_alias.RetrievalModel.Score = (float64)uVar44;
    ~r4_return_result_alias.RetrievalModel.TopK = uVar45;
    ~r6_return_result_alias.str = (char *)uVar44;
    ~r6_return_result_alias.len = uVar45;
    ~r7_return_result_alias.tab = (error_itab *)uVar44;
    ~r7_return_result_alias.data = (unsafe_Pointer)uVar45;
    auVar3._40_8_ = iStack_2f8;
    auVar3._32_8_ = local_350;
    auVar3._8_8_ = uVar44;
    auVar3._0_8_ = uVar45;
    auVar3._24_8_ = iStack_348;
    auVar3._16_8_ = &runtime_zerobase;
    auVar3._48_8_ = iStack_300;
    auVar3._64_216_ = __r2_return_result_alias;
    auVar3._56_8_ = local_308;
    auVar3._280_8_ = 0;
    return (multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
            )(auVar3 << 0x40);
  }
  sVar46 = app_internal_web_repository_api_repo_adm_manage_api_repo_getDomain();
  sVar47.len = 0xc;
  sVar47.str = "/adminu/info";
  sVar47 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar46,sVar47);
  local_3e0 = (uint8 *)sVar47.str;
  sVar46.len = 0x16;
  sVar46.str = (uint8 *)"prompt_template_result";
  timeout = app_internal_web_repository_api_repo_adm_manage_api_repo_getTimeout(sVar46);
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  mVar51 = context::context_WithTimeout(parent,timeout);
  local_10 = mVar51.~r1;
  rawurl.len = sVar47.len;
  rawurl.str = local_3e0;
  method.len = 3;
  method.str = (uint8 *)"GET";
  local_3e8 = github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                        ((context_Context)mVar51.~r0,rawurl,method);
  local_3f8 = local_3e8->req->Header;
  sVar48.len = 0xc;
  sVar48.str = "Content-Type";
  sVar48 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar48);
  local_360 = sVar48.str;
  local_368 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_368)[0].len = 0x10;
  (*local_368)[0].str = "application/json";
  s.len = sVar48.len;
  s.str = local_360;
  puVar8 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,(runtime_hmap *)local_3f8,
                      s);
  puVar8[1] = 1;
  puVar8[2] = 1;
  *puVar8 = local_368;
                    /* Unresolved local var: []string param@[???]
                       Unresolved local var: bool ok@[???] */
  ky.len = 9;
  ky.str = "prompt_id";
  mVar57 = runtime::runtime_mapaccess2_faststr
                     (&map_string___string___Map_type,(runtime_hmap *)local_3e8->params,ky);
  puVar8 = mVar57.~r0;
  if (mVar57.~r1 == false) {
    local_378 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_378)[0].len = iVar24;
    (*local_378)[0].str = pcVar28;
    s_01.len = 9;
    s_01.str = "prompt_id";
    puVar8 = runtime::runtime_mapassign_faststr
                       (&map_string___string___Map_type,(runtime_hmap *)local_3e8->params,s_01);
    puVar8[1] = 1;
    puVar8[2] = 1;
    *puVar8 = local_378;
  }
  else {
    uVar16 = puVar8[2];
    uVar20 = puVar8[1] + 1;
    local_370 = (string *)*puVar8;
    if (uVar16 < uVar20) {
      _Var52 = runtime::runtime_growslice(local_370,uVar20,uVar16,1,&string___String_type);
      uVar16 = _Var52.cap;
      uVar20 = _Var52.len;
      local_370 = _Var52.array;
    }
    local_370[uVar20 - 1].len = iVar24;
    local_370[uVar20 - 1].str = pcVar28;
    s_00.len = 9;
    s_00.str = "prompt_id";
    puVar8 = runtime::runtime_mapassign_faststr
                       (&map_string___string___Map_type,(runtime_hmap *)local_3e8->params,s_00);
    puVar8[1] = uVar20;
    puVar8[2] = uVar16;
    *puVar8 = local_370;
  }
  (local_3e8->setting).Retries = 1;
  pvVar5 = net_http_DefaultTransport.data;
  (local_3e8->setting).Transport.tab = net_http_DefaultTransport.tab;
  (local_3e8->setting).Transport.data = pvVar5;
  local_3d8 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
  local_380 = runtime::runtime_newobject
                        (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                          Type);
  local_380->F = (uintptr)app/internal/pkg/httplib_filter::
                          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
  paVar9 = runtime::runtime_newobject
                     (&app/internal/pkg/httplib_filter::
                       app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
  (paVar9->Api).len = sVar47.len;
  (paVar9->Api).str = (char *)local_3e0;
  (paVar9->Module).len = 0x16;
  (paVar9->Module).str = "prompt_template_result";
  local_380->R = paVar9;
  local_3d8 = local_380;
  iVar1 = (local_3e8->setting).FilterChains.len;
  uVar16 = iVar1 + 1;
  uVar20 = (local_3e8->setting).FilterChains.cap;
  local_388 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
              (local_3e8->setting).FilterChains.array;
  if (uVar20 < uVar16) {
    _Var53 = runtime::runtime_growslice
                       (local_388,uVar16,uVar20,1,
                        &github.com/beego/beego/v2/client/httplib::
                         github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
    uVar20 = _Var53.cap;
    uVar16 = _Var53.len;
    local_388 = _Var53.array;
  }
  runtime::runtime_typedslicecopy
            (&github.com/beego/beego/v2/client/httplib::
              github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
             (unsafe_Pointer)((int)local_388 + (iVar1 << 3 & (int)(iVar1 - uVar20) >> 0x3f)),
             uVar16 - iVar1,&local_3d8,1);
  (local_3e8->setting).FilterChains.len = uVar16;
  (local_3e8->setting).FilterChains.cap = uVar20;
  (local_3e8->setting).FilterChains.array =
       (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_388;
  mVar55 = github.com/beego/beego/v2/client/httplib::
           github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                     ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_3e8);
  eVar49.tab = mVar55.~r1.tab;
  _Var54.cap = mVar55.~r0.cap;
  _Var54.len = mVar55.~r0.len;
  local_400 = mVar55.~r0.array;
  if (eVar49.tab != (error_itab *)0x0) {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} tmpVal@[???] */
    local_3f0 = mVar55.~r1.data;
    sVar47 = (*(eVar49.tab)->Error)(mVar55.~r1.data);
    substr.len = 0x10;
    substr.str = "context canceled";
    iVar10 = strings::strings_Index(sVar47,substr);
    if (iVar10 < 0) {
      sVar47 = (*(eVar49.tab)->Error)(local_3f0);
      val.len = sVar47.len;
      local_360 = sVar47.str;
      local_390 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_390)[0].tab = (interface____itab *)&string___String_type;
      (*local_390)[0].data = &gostr_get_prompt_template_api_err_inte;
      val.str = local_360;
      pvVar11 = runtime::runtime_convTstring(val);
      (*local_390)[1].tab = (interface____itab *)&string___String_type;
      (*local_390)[1].data = pvVar11;
      args.len = 2;
      args.array = (interface___ *)local_390;
      args.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    }
    iVar58.data = &local_330;
    iVar58.tab = (interface____itab *)&string___String_type;
    local_330 = pcVar28;
    local_328 = iVar24;
    mVar61 = sync::sync___Map__Load
                       ((sync_Map *)&app_internal_pkg_config_PromptTemplateFallback,iVar58);
    piVar12 = mVar61.~r0.tab;
    if ((((mVar61.~r1 != false) && (piVar12 != (internal_abi_Type *)0x0)) &&
        (piVar12->Hash == 0x778cdb8)) && (piVar12 == &string___String_type)) {
      _Var54 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar61.~r0.data);
      _Var54.cap = _Var54.cap;
      _Var54.len = _Var54.len;
      local_400 = _Var54.array;
    }
  }
  local_358 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateResponse___Struct_type
                          .Type);
  _Var54.len = _Var54.len;
  _Var54.array = local_400;
  _Var54.cap = _Var54.cap;
  v.data = local_358;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
           _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateResponse___Pointer_type
  ;
  eVar49 = encoding/json::encoding_json_Unmarshal(_Var54,v);
  local_3f0 = eVar49.data;
  eVar49.tab = eVar49.tab;
  if (eVar49.tab == (error_itab *)0x0) {
    if ((local_358->Errno == 0) && ((local_358->Data).Message.len != 0)) goto LAB_00d21aab;
    if (local_358->Errno == 0) {
      if ((local_358->Data).Message.len == 0) {
        local_3a0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_3a0)[0].tab = (interface____itab *)&string___String_type;
        (*local_3a0)[0].data = &gostr_prompt_template_result_response_m;
        pvVar11 = runtime::runtime_convTslice((__byte)(local_358->Data).Message);
        (*local_3a0)[1].tab =
             (interface____itab *)
             &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
              __app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage___Slice_type
        ;
        (*local_3a0)[1].data = pvVar11;
        args_01.len = 2;
        args_01.array = (interface___ *)local_3a0;
        args_01.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error
                  ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
      }
    }
    else {
      local_3a8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_3a8)[0].tab = (interface____itab *)&string___String_type;
      (*local_3a8)[0].data = &gostr_prompt_template_result_response_n;
      pvVar11 = runtime::runtime_convT64(local_358->Errno);
      (*local_3a8)[1].tab = (interface____itab *)&int___Int_type;
      (*local_3a8)[1].data = pvVar11;
      args_02.len = 2;
      args_02.array = (interface___ *)local_3a8;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
    }
  }
  else {
    sVar47 = (*(eVar49.tab)->Error)(local_3f0);
    val_00.len = sVar47.len;
    local_360 = sVar47.str;
    local_398 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_398)[0].tab = (interface____itab *)&string___String_type;
    (*local_398)[0].data = &gostr_unmarshal_prompt_template_result;
    val_00.str = local_360;
    pvVar11 = runtime::runtime_convTstring(val_00);
    (*local_398)[1].tab = (interface____itab *)&string___String_type;
    (*local_398)[1].data = pvVar11;
    sVar47 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_400,_Var54.len);
    pvVar11 = runtime::runtime_convTstring(sVar47);
    (*local_398)[2].tab = (interface____itab *)&string___String_type;
    (*local_398)[2].data = pvVar11;
    args_00.len = 3;
    args_00.array = (interface___ *)local_398;
    args_00.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
  }
  iVar59.data = &local_340;
  iVar59.tab = (interface____itab *)&string___String_type;
  local_340 = pcVar28;
  local_338 = iVar24;
  mVar61 = sync::sync___Map__Load
                     ((sync_Map *)&app_internal_pkg_config_PromptTemplateFallback,iVar59);
  piVar12 = mVar61.~r0.tab;
  if (mVar61.~r1 == false) {
    eVar49.data = local_3f0;
    eVar49.tab = eVar49.tab;
  }
  else if (((piVar12 == (internal_abi_Type *)0x0) || (piVar12->Hash != 0x778cdb8)) ||
          (piVar12 != &string___String_type)) {
    eVar49.data = local_3f0;
    eVar49.tab = eVar49.tab;
  }
  else {
    _Var54 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar61.~r0.data);
    _Var54.len = _Var54.len;
    local_400 = _Var54.array;
    v_00.data = local_358;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateResponse___Pointer_type
    ;
    eVar49 = encoding/json::encoding_json_Unmarshal(_Var54,v_00);
  }
LAB_00d21aab:
  eVar50.tab = eVar49.tab;
  if (eVar50.tab != (error_itab *)0x0) {
    local_3f0 = eVar49.data;
    sVar47 = (*(eVar50.tab)->Error)(eVar49.data);
    val_01.len = sVar47.len;
    local_360 = sVar47.str;
    local_3d0 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_3d0)[0].tab = (interface____itab *)&string___String_type;
    (*local_3d0)[0].data = &gostr_unmarshal_prompt_template_result;
    val_01.str = local_360;
    pvVar11 = runtime::runtime_convTstring(val_01);
    (*local_3d0)[1].tab = (interface____itab *)&string___String_type;
    (*local_3d0)[1].data = pvVar11;
    sVar47 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_400,_Var54.len);
    pvVar11 = runtime::runtime_convTstring(sVar47);
    (*local_3d0)[2].tab = (interface____itab *)&string___String_type;
    (*local_3d0)[2].data = pvVar11;
    args_05.len = 3;
    args_05.array = (interface___ *)local_3d0;
    args_05.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_05);
    eVar50.data = local_3f0;
    message.len = 0x2d;
    message.str = (uint8 *)"unmarshal prompt template result response err";
    eVar50 = github.com/pkg/errors::github_com_pkg_errors_Wrap(eVar50,message);
    runtime::runtime_duffzero_00474390(local_90);
    iStack_2f8 = 0;
    local_350 = (char *)uVar44;
    iStack_348 = uVar45;
    local_308 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage
                 *)uVar44;
    iStack_300 = uVar45;
    local_260 = uVar44;
    uStack_258 = uVar45;
    local_250 = uVar44;
    uStack_248 = uVar45;
    local_240 = uVar44;
    uStack_238 = uVar45;
    local_188 = uVar44;
    uStack_180 = uVar44;
    uStack_178 = uVar45;
    local_170 = uVar44;
    uStack_168 = uVar45;
    local_160 = uVar44;
    uStack_158 = uVar45;
    runtime::runtime_duffcopy_004746fa(&~r2_return_result_alias,local_60);
    ~r3_return_result_alias.VarsData.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)local_260;
    ~r3_return_result_alias.VarsData.len = uStack_258;
    ~r3_return_result_alias.VarsData.cap = local_250;
    ~r3_return_result_alias.VarsData2.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)uStack_248;
    ~r3_return_result_alias.VarsData2.len = local_240;
    ~r3_return_result_alias.VarsData2.cap = uStack_238;
    ~r4_return_result_alias.DatasetsIds.array = (string *)local_188;
    ~r4_return_result_alias.DatasetsIds.len = uStack_180;
    ~r4_return_result_alias.DatasetsIds.cap = uStack_178;
    ~r4_return_result_alias.Query.str = (char *)local_170;
    ~r4_return_result_alias.Query.len = uStack_168;
    ~r4_return_result_alias.RetrievalModel.Score = (float64)local_160;
    ~r4_return_result_alias.RetrievalModel.TopK = uStack_158;
    local_320 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct
                 *)&runtime_zerobase;
    ~r6_return_result_alias.str = (char *)uVar44;
    ~r6_return_result_alias.len = uVar45;
    ~r7_return_result_alias.tab = (error_itab *)eVar50.tab;
    ~r7_return_result_alias.data = eVar50.data;
    local_318 = uVar44;
    iStack_310 = uVar45;
    (*local_10->F)((context_CancelFunc *)eVar50.tab);
    piVar40 = (int *)iStack_310;
    piVar43 = (int *)0x278e;
    auVar86 = CONCAT88(piVar40,piVar43);
    pfVar19 = (float64 *)iStack_2f8;
    piVar31 = (int *)local_350;
    auVar74 = CONCAT88(pfVar19,piVar31);
    piVar37 = (int *)local_318;
    auVar83 = CONCAT816(piVar37,auVar86);
    pfVar27 = (float64 *)iStack_348;
    pfVar34 = (float64 *)local_320;
    auVar80 = CONCAT88(pfVar27,pfVar34);
    pfVar23 = (float64 *)iStack_300;
    auVar71 = CONCAT816(pfVar23,auVar74);
    pfVar15 = (float64 *)local_308;
    auVar68 = CONCAT2168(__r2_return_result_alias,pfVar15);
    auVar77 = CONCAT1624(auVar80,auVar83);
    auVar65 = CONCAT22424(auVar68,auVar71);
    mVar62 = (multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
              )CONCAT24840(auVar65,auVar77);
    return mVar62;
  }
  if (local_358->Errno != 0) {
    local_3c8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_3c8)[0].tab = (interface____itab *)&string___String_type;
    (*local_3c8)[0].data = &gostr_prompt_template_result_response_n;
    pvVar11 = runtime::runtime_convT64(local_358->Errno);
    (*local_3c8)[1].tab = (interface____itab *)&int___Int_type;
    (*local_3c8)[1].data = pvVar11;
    args_04.len = 2;
    args_04.array = (interface___ *)local_3c8;
    args_04.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_04);
    local_3b8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    ~r7_return_result_alias.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)~r7_return_result_alias.data)->msg).len = 0x28;
    (((github_com_pkg_errors_fundamental *)~r7_return_result_alias.data)->msg).str =
         "prompt template result response not zero";
    ((github_com_pkg_errors_fundamental *)~r7_return_result_alias.data)->stack =
         (github_com_pkg_errors_stack *)local_3b8;
    runtime::runtime_duffzero_00474390(local_e0);
    iStack_2f8 = 0;
    local_350 = (char *)uVar44;
    iStack_348 = uVar45;
    local_308 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage
                 *)uVar44;
    iStack_300 = uVar45;
    local_290 = uVar44;
    uStack_288 = uVar45;
    local_280 = uVar44;
    uStack_278 = uVar45;
    local_270 = uVar44;
    uStack_268 = uVar45;
    local_1c0 = uVar44;
    uStack_1b8 = uVar44;
    uStack_1b0 = uVar45;
    local_1a8 = uVar44;
    uStack_1a0 = uVar45;
    local_198 = uVar44;
    uStack_190 = uVar45;
    runtime::runtime_duffcopy_004746fa(&~r2_return_result_alias,local_b0);
    ~r3_return_result_alias.VarsData.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)local_290;
    ~r3_return_result_alias.VarsData.len = uStack_288;
    ~r3_return_result_alias.VarsData.cap = local_280;
    ~r3_return_result_alias.VarsData2.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)uStack_278;
    ~r3_return_result_alias.VarsData2.len = local_270;
    ~r3_return_result_alias.VarsData2.cap = uStack_268;
    ~r4_return_result_alias.DatasetsIds.array = (string *)local_1c0;
    ~r4_return_result_alias.DatasetsIds.len = uStack_1b8;
    ~r4_return_result_alias.DatasetsIds.cap = uStack_1b0;
    ~r4_return_result_alias.Query.str = (char *)local_1a8;
    ~r4_return_result_alias.Query.len = uStack_1a0;
    ~r4_return_result_alias.RetrievalModel.Score = (float64)local_198;
    ~r4_return_result_alias.RetrievalModel.TopK = uStack_190;
    local_320 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct
                 *)&runtime_zerobase;
    ~r6_return_result_alias.str = (char *)uVar44;
    ~r6_return_result_alias.len = uVar45;
    ~r7_return_result_alias.tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_318 = uVar44;
    iStack_310 = uVar45;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    piVar39 = (int *)iStack_310;
    piVar42 = (int *)0x2791;
    auVar85 = CONCAT88(piVar39,piVar42);
    pfVar18 = (float64 *)iStack_2f8;
    piVar30 = (int *)local_350;
    auVar73 = CONCAT88(pfVar18,piVar30);
    piVar36 = (int *)local_318;
    auVar82 = CONCAT816(piVar36,auVar85);
    pfVar26 = (float64 *)iStack_348;
    pfVar33 = (float64 *)local_320;
    auVar79 = CONCAT88(pfVar26,pfVar33);
    pfVar22 = (float64 *)iStack_300;
    auVar70 = CONCAT816(pfVar22,auVar73);
    pfVar14 = (float64 *)local_308;
    auVar67 = CONCAT2168(__r2_return_result_alias,pfVar14);
    auVar76 = CONCAT1624(auVar79,auVar82);
    auVar64 = CONCAT22424(auVar67,auVar70);
    mVar62 = (multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
              )CONCAT24840(auVar64,auVar76);
    return mVar62;
  }
  if ((local_358->Data).Message.len == 0) {
    local_3b0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_3b0)[0].tab = (interface____itab *)&string___String_type;
    (*local_3b0)[0].data = &gostr_prompt_template_result_response_m;
    pvVar11 = runtime::runtime_convTslice((__byte)(local_358->Data).Message);
    (*local_3b0)[1].tab =
         (interface____itab *)
         &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
          __app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage___Slice_type
    ;
    (*local_3b0)[1].data = pvVar11;
    args_03.len = 2;
    args_03.array = (interface___ *)local_3b0;
    args_03.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_03);
    local_3b8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    ~r7_return_result_alias.data =
         runtime::runtime_newobject
                   (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type);
    (((github_com_pkg_errors_fundamental *)~r7_return_result_alias.data)->msg).len = 0x2d;
    (((github_com_pkg_errors_fundamental *)~r7_return_result_alias.data)->msg).str =
         "prompt template result response message empty";
    ((github_com_pkg_errors_fundamental *)~r7_return_result_alias.data)->stack =
         (github_com_pkg_errors_stack *)local_3b8;
    runtime::runtime_duffzero_00474390(local_130);
    iStack_2f8 = 0;
    local_350 = (char *)uVar44;
    iStack_348 = uVar45;
    local_308 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage
                 *)uVar44;
    iStack_300 = uVar45;
    local_2c0 = uVar44;
    uStack_2b8 = uVar45;
    local_2b0 = uVar44;
    uStack_2a8 = uVar45;
    local_2a0 = uVar44;
    uStack_298 = uVar45;
    local_1f8 = uVar44;
    uStack_1f0 = uVar44;
    uStack_1e8 = uVar45;
    local_1e0 = uVar44;
    uStack_1d8 = uVar45;
    local_1d0 = uVar44;
    uStack_1c8 = uVar45;
    runtime::runtime_duffcopy_004746fa(&~r2_return_result_alias,local_100);
    ~r3_return_result_alias.VarsData.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)local_2c0;
    ~r3_return_result_alias.VarsData.len = uStack_2b8;
    ~r3_return_result_alias.VarsData.cap = local_2b0;
    ~r3_return_result_alias.VarsData2.array =
         (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_VarsDataStruct
          *)uStack_2a8;
    ~r3_return_result_alias.VarsData2.len = local_2a0;
    ~r3_return_result_alias.VarsData2.cap = uStack_298;
    ~r4_return_result_alias.DatasetsIds.array = (string *)local_1f8;
    ~r4_return_result_alias.DatasetsIds.len = uStack_1f0;
    ~r4_return_result_alias.DatasetsIds.cap = uStack_1e8;
    ~r4_return_result_alias.Query.str = (char *)local_1e0;
    ~r4_return_result_alias.Query.len = uStack_1d8;
    ~r4_return_result_alias.RetrievalModel.Score = (float64)local_1d0;
    ~r4_return_result_alias.RetrievalModel.TopK = uStack_1c8;
    local_320 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct
                 *)&runtime_zerobase;
    ~r6_return_result_alias.str = (char *)uVar44;
    ~r6_return_result_alias.len = uVar45;
    ~r7_return_result_alias.tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_318 = uVar44;
    iStack_310 = uVar45;
    (*local_10->F)((context_CancelFunc *)local_10->F);
    piVar38 = (int *)iStack_310;
    piVar41 = (int *)0x2781;
    auVar84 = CONCAT88(piVar38,piVar41);
    pfVar17 = (float64 *)iStack_2f8;
    piVar29 = (int *)local_350;
    auVar72 = CONCAT88(pfVar17,piVar29);
    piVar35 = (int *)local_318;
    auVar81 = CONCAT816(piVar35,auVar84);
    pfVar25 = (float64 *)iStack_348;
    pfVar32 = (float64 *)local_320;
    auVar78 = CONCAT88(pfVar25,pfVar32);
    pfVar21 = (float64 *)iStack_300;
    auVar69 = CONCAT816(pfVar21,auVar72);
    pfVar13 = (float64 *)local_308;
    auVar66 = CONCAT2168(__r2_return_result_alias,pfVar13);
    auVar75 = CONCAT1624(auVar78,auVar81);
    auVar63 = CONCAT22424(auVar66,auVar69);
    mVar62 = (multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
              )CONCAT24840(auVar63,auVar75);
    return mVar62;
  }
  local_3c0 = runtime::runtime_convTstring(param_3);
  sVar47 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_400,_Var54.len);
  pvVar11 = runtime::runtime_convTstring(sVar47);
  iVar56.data = pvVar11;
  iVar56.tab = (interface____itab *)&string___String_type;
  iVar60.data = local_3c0;
  iVar60.tab = (interface____itab *)&string___String_type;
  sync::sync___Map__Store((sync_Map *)&app_internal_pkg_config_PromptTemplateFallback,iVar60,iVar56)
  ;
  paVar6 = local_358;
  pcVar28 = (local_358->Data).ModelType.str;
  iVar24 = (local_358->Data).ModelType.len;
  _context = &(local_358->Data).Params;
  runtime::runtime_duffcopy_004746fa(local_150,_context);
  local_2f0 = (paVar6->Data).VarParamsFormat.VarsData.array;
  iStack_2e8 = (paVar6->Data).VarParamsFormat.VarsData.len;
  local_2e0 = (paVar6->Data).VarParamsFormat.VarsData.cap;
  paStack_2d8 = (paVar6->Data).VarParamsFormat.VarsData2.array;
  local_2d0 = (paVar6->Data).VarParamsFormat.VarsData2.len;
  iStack_2c8 = (paVar6->Data).VarParamsFormat.VarsData2.cap;
  local_230 = (paVar6->Data).DatasetsParams.DatasetsIds.array;
  local_228 = (paVar6->Data).DatasetsParams.DatasetsIds.len;
  iStack_220 = (paVar6->Data).DatasetsParams.DatasetsIds.cap;
  local_218 = (paVar6->Data).DatasetsParams.Query.str;
  iStack_210 = (paVar6->Data).DatasetsParams.Query.len;
  local_208 = (paVar6->Data).DatasetsParams.RetrievalModel.Score;
  iStack_200 = (paVar6->Data).DatasetsParams.RetrievalModel.TopK;
  local_308 = (paVar6->Data).Message.array;
  iStack_300 = (paVar6->Data).Message.len;
  iStack_2f8 = (paVar6->Data).Message.cap;
  _Var54.cap = (paVar6->Data).Tools.len;
  _Var54.len = (paVar6->Data).Tools.cap;
  paVar2 = (paVar6->Data).Tools.array;
  ~r6_return_result_alias.str = (paVar6->Data).Ver.str;
  ~r6_return_result_alias.len = (paVar6->Data).Ver.len;
  local_350 = pcVar28;
  iStack_348 = iVar24;
  runtime::runtime_duffcopy_004746fa(&~r2_return_result_alias,local_150);
  ~r3_return_result_alias.VarsData.array = local_2f0;
  ~r3_return_result_alias.VarsData.len = iStack_2e8;
  ~r3_return_result_alias.VarsData.cap = local_2e0;
  ~r3_return_result_alias.VarsData2.array = paStack_2d8;
  ~r3_return_result_alias.VarsData2.len = local_2d0;
  ~r3_return_result_alias.VarsData2.cap = iStack_2c8;
  ~r4_return_result_alias.DatasetsIds.array = local_230;
  ~r4_return_result_alias.DatasetsIds.len = local_228;
  ~r4_return_result_alias.DatasetsIds.cap = iStack_220;
  ~r4_return_result_alias.Query.str = local_218;
  ~r4_return_result_alias.Query.len = iStack_210;
  ~r4_return_result_alias.RetrievalModel.Score = local_208;
  ~r4_return_result_alias.RetrievalModel.TopK = iStack_200;
  ~r7_return_result_alias.tab = (error_itab *)uVar44;
  ~r7_return_result_alias.data = (unsafe_Pointer)uVar45;
  local_320 = paVar2;
  local_318 = _Var54.cap;
  iStack_310 = _Var54.len;
  (*local_10->F)((context_CancelFunc *)_context);
  auVar4._40_8_ = iStack_2f8;
  auVar4._32_8_ = local_350;
  auVar4._8_8_ = local_318;
  auVar4._0_8_ = iStack_310;
  auVar4._24_8_ = iStack_348;
  auVar4._16_8_ = local_320;
  auVar4._48_8_ = iStack_300;
  auVar4._64_216_ = __r2_return_result_alias;
  auVar4._56_8_ = local_308;
  auVar4._280_8_ = 0;
  return (multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
          )(auVar4 << 0x40);
}

