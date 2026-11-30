// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelConfig  (FUNC-0xd227c0, entry 0xd227c0)


/* WARNING: Removing unreachable block (ram,0x00d23546) */
/* WARNING: Removing unreachable block (ram,0x00d237d3) */
/* WARNING: Removing unreachable block (ram,0x00d23034) */
/* WARNING: Removing unreachable block (ram,0x00d22e42) */
/* WARNING: Removing unreachable block (ram,0x00d22d9b) */
/* WARNING: Removing unreachable block (ram,0x00d22cf3) */
/* WARNING: Removing unreachable block (ram,0x00d22c4f) */
/* WARNING: Removing unreachable block (ram,0x00d22d55) */
/* WARNING: Removing unreachable block (ram,0x00d22e09) */
/* WARNING: Removing unreachable block (ram,0x00d22f38) */
/* WARNING: Removing unreachable block (ram,0x00d232da) */
/* WARNING: Removing unreachable block (ram,0x00d2384c) */
/* WARNING: Removing unreachable block (ram,0x00d235b8) */
/* WARNING: Removing unreachable block (ram,0x00d23a60) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelConfig(app/internal/web/repository/api_repo/adm_manage_api_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
   ~r0, error ~r1, error ~r1, int ~r2, int ~r2)
   Golang function info: {@address 021c62a8 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:399
   Golang stacktrace signature: [partial] func
   app/internal/web/repository/api_repo/adm_manage_api_repo.(*repo).GetModelConfig(???, struct?
   {???, ???}, struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*repo) GetModelConfig(core.Context, string)
   (adm_manage_api_entity.ModelConfigData, error, int)
   Golang method in type {@address 0104b440 *adm_manage_api_repo.repo} */

multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
 app/internal/web/repository/api_repo/adm_manage_api_repo::
 app_internal_web_repository_api_repo_adm_manage_api_repo___repo__GetModelConfig
           (app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self,
           v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3)

{
  undefined1 auVar1 [328];
  void *pvVar2;
  char cVar3;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigResponse
  *paVar4;
  internal_abi_Type *piVar5;
  int extraout_RAX;
  time_Duration timeout;
  undefined8 *puVar6;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar7;
  int iVar8;
  uint8 *puVar9;
  error_itab *peVar10;
  unsafe_Pointer pvVar11;
  char *pcVar12;
  char *pcVar13;
  char *pcVar14;
  uint uVar15;
  interface___ (*paiVar16) [1];
  github_com_pkg_errors_fundamental *pgVar17;
  char *pcVar18;
  uint uVar19;
  char *pcVar20;
  char *pcVar21;
  char *pcVar22;
  char *pcVar23;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData
  *paVar24;
  int iVar25;
  int iVar26;
  int iVar27;
  int iVar28;
  int iVar29;
  int iVar30;
  int dstLen;
  context_CancelFunc *pcVar31;
  int iVar32;
  context_Context parent;
  string s;
  string s_00;
  string val;
  string val_00;
  error eVar33;
  string sVar34;
  string sVar35;
  __byte _Var36;
  time_Time tVar37;
  multireturn_context_Context_context_CancelFunc___ mVar38;
  __github_com_beego_beego_v2_client_httplib_FilterChain _Var39;
  multireturn___uint8_error_ mVar40;
  string a1;
  interface___ iVar41;
  any v;
  any v_00;
  interface___ iVar42;
  string rawurl;
  string s_01;
  string s_02;
  string substr;
  multireturn_unsafe_Pointer_bool_ mVar43;
  interface___ iVar44;
  interface___ iVar45;
  interface___ iVar46;
  interface___ iVar47;
  interface___ iVar48;
  interface___ iVar49;
  multireturn_interface____bool_ mVar50;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  string method;
  string sVar51;
  string sVar52;
  string sVar53;
  string sVar54;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  mVar55;
  undefined1 auVar56 [328];
  undefined1 auVar57 [328];
  undefined1 auVar58 [328];
  undefined1 auVar59 [328];
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData
  ~r0_return_result_alias;
  app_internal_web_repository_api_repo_adm_manage_api_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  undefined1 auStackY_bf8 [128];
  string in_stack_fffffffffffff488;
  interface___ in_stack_fffffffffffff498;
  undefined1 local_af8 [390];
  byte local_972;
  byte local_971;
  char *local_970;
  int local_968;
  int local_960;
  int local_958;
  int local_950;
  int local_948;
  error_itab *local_940;
  error_itab *local_938;
  int local_930;
  int local_928;
  int local_920;
  int local_918;
  uint local_910;
  uint local_908;
  uint8 *local_900;
  uint8 *local_8f8;
  net_http_Header local_8f0;
  net_http_Header local_8e8;
  void *local_8e0;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *local_8d8;
  uint8 *local_8d0;
  interface___ (*local_8c8) [2];
  github_com_pkg_errors_stack *local_8c0;
  interface___ (*local_8b8) [2];
  interface___ (*local_8b0) [2];
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData
  *local_8a8;
  interface___ (*local_8a0) [2];
  char *local_898;
  uint8 *local_890;
  github_com_beego_beego_v2_client_httplib_FilterChain **local_888;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_880;
  string (*local_878) [1];
  string (*local_870) [1];
  uint8 *local_868;
  struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *local_860;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigResponse
  *local_858;
  runtime_itab *local_850;
  github_com_pkg_errors_fundamental *pgStack_848;
  string local_840;
  string local_830;
  string local_820;
  string local_810;
  uint local_800;
  int local_7f8;
  time_Location *local_7f0;
  uint local_7e8;
  int local_7e0;
  time_Location *local_7d8;
  undefined8 local_7d0;
  int local_7c8;
  undefined8 local_690;
  int local_688;
  undefined1 local_550 [320];
  undefined1 local_410 [248];
  runtime_hmap *local_318;
  undefined1 local_210 [512];
  context_CancelFunc *local_10;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigResponse
                       * &response@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigResponse
                       * modelConfigRsp@[???]
                       Unresolved local var: int64 cacheTimestamp@[???]
                       Unresolved local var: bool ok@[???]
                       Unresolved local var: int64 expireSecond@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var: interface_{} tmpCacheVal@[???]
                       Unresolved local var: interface_{} tmpCacheTimestamp@[???]
                       Unresolved local var: error err2@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       responseData@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  pcVar31 = (context_CancelFunc *)0x0;
  iVar32 = 0;
  while (local_af8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_971 = 0;
  local_10 = pcVar31;
  runtime::runtime_duffzero_0047433d(&~r0_return_result_alias);
  local_970 = (char *)0x0;
  local_850 = (runtime_itab *)pcVar31;
  pgStack_848 = (github_com_pkg_errors_fundamental *)iVar32;
  local_858 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                          ::
                          app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigResponse___Struct_type
                          .Type);
  runtime::runtime_duffzero_0047433d(local_550);
  paVar4 = app_internal_web_repository_api_repo_adm_manage_api_repo_ContextModelConfig
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (paVar4 != (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigResponse
                 *)0x0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       val@[???] */
    paVar24 = (paVar4->Data).array;
    uVar19 = (paVar4->Data).len;
    uVar15 = 0;
    local_908 = uVar19;
    do {
      if ((int)uVar19 <= (int)uVar15) {
        paiVar16 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
        (*paiVar16)[0].tab = (interface____itab *)&string___String_type;
        (*paiVar16)[0].data = &gostr_model_config_current_model_info_e;
        args_03.len = 1;
        args_03.array = (interface___ *)paiVar16;
        args_03.cap = 1;
        app/internal/pkg/log::app_internal_pkg_log_Error
                  ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_03);
        local_8c0 = github.com/pkg/errors::github_com_pkg_errors_callers();
        pgVar17 = runtime::runtime_newobject
                            (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type
                              .Type);
        (pgVar17->msg).len = 0x25;
        (pgVar17->msg).str = "model config current model info empty";
        pgVar17->stack = (github_com_pkg_errors_stack *)local_8c0;
        runtime::runtime_duffcopy_00474628(&~r0_return_result_alias,local_550);
        iVar30 = (int)pgVar17;
        pcVar23 = (char *)0x27c0;
        sVar54 = (string)CONCAT88(iVar30,pcVar23);
        pcVar18 = (char *)&github.com/pkg/errors::
                           _github_com_pkg_errors_fundamental__implements__error__itab;
        auVar59 = CONCAT3208(~r0_return_result_alias,pcVar18);
        mVar55 = (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                  )CONCAT32816(auVar59,sVar54);
        return mVar55;
      }
      runtime::runtime_duffcopy_00474628(&local_690,paVar24);
      if (param_3.len == local_688) {
        local_910 = uVar15;
        local_8a8 = paVar24;
        cVar3 = runtime::runtime_memequal(local_690,param_3.str);
        if (cVar3 != '\0') {
          runtime::runtime_duffcopy_00474628(&~r0_return_result_alias,&local_690);
          auVar1._320_8_ = 0;
          auVar1._0_8_ = ~r0_return_result_alias.Model.str;
          auVar1._8_8_ = ~r0_return_result_alias.Model.len;
          auVar1._16_8_ = ~r0_return_result_alias.InnerModel.str;
          auVar1._24_8_ = ~r0_return_result_alias.InnerModel.len;
          auVar1._32_8_ = ~r0_return_result_alias.Stop.array;
          auVar1._40_8_ = ~r0_return_result_alias.Stop.len;
          auVar1._48_8_ = ~r0_return_result_alias.Stop.cap;
          auVar1[0x38] = ~r0_return_result_alias.StreamJson;
          auVar1[0x39] = ~r0_return_result_alias.Pot;
          auVar1[0x3a] = ~r0_return_result_alias.B10Param;
          auVar1._59_5_ = ~r0_return_result_alias._59_5_;
          auVar1._64_8_ = ~r0_return_result_alias.SuperParams.Default.PromptTokens;
          auVar1._72_8_ = ~r0_return_result_alias.SuperParams.Default.TotalTokens;
          auVar1._80_8_ = ~r0_return_result_alias.SuperParams.Default.MaxTokens;
          auVar1._88_8_ = ~r0_return_result_alias.SuperParams.Default.NumBeams;
          auVar1._96_8_ = ~r0_return_result_alias.SuperParams.Default.RepetitionPenalty;
          auVar1._104_8_ = ~r0_return_result_alias.SuperParams.Default.Temperature;
          auVar1._112_8_ = ~r0_return_result_alias.SuperParams.Default.TopK;
          auVar1._120_8_ = ~r0_return_result_alias.SuperParams.Default.TopP;
          auVar1._128_8_ = ~r0_return_result_alias.SuperParams.Default.PresencePenalty;
          auVar1._136_8_ = ~r0_return_result_alias.SuperParams.Default.FrequencyPenalty;
          auVar1._144_8_ = ~r0_return_result_alias.SuperParams.From.PromptTokens;
          auVar1._152_8_ = ~r0_return_result_alias.SuperParams.From.TotalTokens;
          auVar1._160_8_ = ~r0_return_result_alias.SuperParams.From.MaxTokens;
          auVar1._168_8_ = ~r0_return_result_alias.SuperParams.From.NumBeams;
          auVar1._176_8_ = ~r0_return_result_alias.SuperParams.From.RepetitionPenalty;
          auVar1._184_8_ = ~r0_return_result_alias.SuperParams.From.Temperature;
          auVar1._192_8_ = ~r0_return_result_alias.SuperParams.From.TopK;
          auVar1._200_8_ = ~r0_return_result_alias.SuperParams.From.TopP;
          auVar1._208_8_ = ~r0_return_result_alias.SuperParams.From.PresencePenalty;
          auVar1._216_8_ = ~r0_return_result_alias.SuperParams.From.FrequencyPenalty;
          auVar1._224_8_ = ~r0_return_result_alias.SuperParams.To.PromptTokens;
          auVar1._232_8_ = ~r0_return_result_alias.SuperParams.To.TotalTokens;
          auVar1._240_8_ = ~r0_return_result_alias.SuperParams.To.MaxTokens;
          auVar1._248_8_ = ~r0_return_result_alias.SuperParams.To.NumBeams;
          auVar1._256_8_ = ~r0_return_result_alias.SuperParams.To.RepetitionPenalty;
          auVar1._264_8_ = ~r0_return_result_alias.SuperParams.To.Temperature;
          auVar1._272_8_ = ~r0_return_result_alias.SuperParams.To.TopK;
          auVar1._280_8_ = ~r0_return_result_alias.SuperParams.To.TopP;
          auVar1._288_8_ = ~r0_return_result_alias.SuperParams.To.PresencePenalty;
          auVar1._296_8_ = ~r0_return_result_alias.SuperParams.To.FrequencyPenalty;
          auVar1._304_8_ = ~r0_return_result_alias.TokenType.str;
          auVar1._312_8_ = ~r0_return_result_alias.TokenType.len;
          auVar1 = auVar1 << 0x40;
          ~r0_return_result_alias.Model.str = (char *)auVar1._8_8_;
          ~r0_return_result_alias.Model.len = auVar1._16_8_;
          ~r0_return_result_alias.InnerModel.str = (char *)auVar1._24_8_;
          ~r0_return_result_alias.InnerModel.len = auVar1._32_8_;
          ~r0_return_result_alias.Stop.array._0_1_ = (bool)auVar1[0x28];
          ~r0_return_result_alias.Stop.array._1_1_ = (bool)auVar1[0x29];
          ~r0_return_result_alias.Stop.array._2_1_ = (bool)auVar1[0x2a];
          ~r0_return_result_alias.Stop.array._3_5_ = auVar1._43_5_;
          ~r0_return_result_alias.Stop.len = auVar1._48_8_;
          ~r0_return_result_alias.Stop.cap = auVar1._56_8_;
          ~r0_return_result_alias.StreamJson = (bool)auVar1[0x40];
          ~r0_return_result_alias.Pot = (bool)auVar1[0x41];
          ~r0_return_result_alias.B10Param = (bool)auVar1[0x42];
          ~r0_return_result_alias._59_5_ = auVar1._67_5_;
          ~r0_return_result_alias.SuperParams.Default.PromptTokens = auVar1._72_8_;
          ~r0_return_result_alias.SuperParams.Default.TotalTokens = auVar1._80_8_;
          ~r0_return_result_alias.SuperParams.Default.MaxTokens = auVar1._88_8_;
          ~r0_return_result_alias.SuperParams.Default.NumBeams = auVar1._96_8_;
          ~r0_return_result_alias.SuperParams.Default.RepetitionPenalty = (float64)auVar1._104_8_;
          ~r0_return_result_alias.SuperParams.Default.Temperature = (float64)auVar1._112_8_;
          ~r0_return_result_alias.SuperParams.Default.TopK = auVar1._120_8_;
          ~r0_return_result_alias.SuperParams.Default.TopP = (float64)auVar1._128_8_;
          ~r0_return_result_alias.SuperParams.Default.PresencePenalty = (float64)auVar1._136_8_;
          ~r0_return_result_alias.SuperParams.Default.FrequencyPenalty = (float64)auVar1._144_8_;
          ~r0_return_result_alias.SuperParams.From.PromptTokens = auVar1._152_8_;
          ~r0_return_result_alias.SuperParams.From.TotalTokens = auVar1._160_8_;
          ~r0_return_result_alias.SuperParams.From.MaxTokens = auVar1._168_8_;
          ~r0_return_result_alias.SuperParams.From.NumBeams = auVar1._176_8_;
          ~r0_return_result_alias.SuperParams.From.RepetitionPenalty = (float64)auVar1._184_8_;
          ~r0_return_result_alias.SuperParams.From.Temperature = (float64)auVar1._192_8_;
          ~r0_return_result_alias.SuperParams.From.TopK = auVar1._200_8_;
          ~r0_return_result_alias.SuperParams.From.TopP = (float64)auVar1._208_8_;
          ~r0_return_result_alias.SuperParams.From.PresencePenalty = (float64)auVar1._216_8_;
          ~r0_return_result_alias.SuperParams.From.FrequencyPenalty = (float64)auVar1._224_8_;
          ~r0_return_result_alias.SuperParams.To.PromptTokens = auVar1._232_8_;
          ~r0_return_result_alias.SuperParams.To.TotalTokens = auVar1._240_8_;
          ~r0_return_result_alias.SuperParams.To.MaxTokens = auVar1._248_8_;
          ~r0_return_result_alias.SuperParams.To.NumBeams = auVar1._256_8_;
          ~r0_return_result_alias.SuperParams.To.RepetitionPenalty = (float64)auVar1._264_8_;
          ~r0_return_result_alias.SuperParams.To.Temperature = (float64)auVar1._272_8_;
          ~r0_return_result_alias.SuperParams.To.TopK = auVar1._280_8_;
          ~r0_return_result_alias.SuperParams.To.TopP = (float64)auVar1._288_8_;
          ~r0_return_result_alias.SuperParams.To.PresencePenalty = (float64)auVar1._296_8_;
          ~r0_return_result_alias.SuperParams.To.FrequencyPenalty = (float64)auVar1._304_8_;
          ~r0_return_result_alias.TokenType.str = (char *)auVar1._312_8_;
          ~r0_return_result_alias.TokenType.len = auVar1._320_8_;
          return (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                  )CONCAT32816(CONCAT31216(~r0_return_result_alias._8_312_,
                                           CONCAT88(~r0_return_result_alias.Model.str,
                                                    (char *)auVar1._0_8_)),(string)ZEXT816(0));
        }
        uVar15 = local_910;
        paVar24 = local_8a8;
        uVar19 = local_908;
      }
      paVar24 = paVar24 + 1;
      uVar15 = uVar15 + 1;
    } while( true );
  }
  local_810 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  iVar44.data = &local_810;
  iVar44.tab = (interface____itab *)&string___String_type;
  mVar50 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_ModelConfigFallback,iVar44);
  piVar5 = mVar50.~r0.tab;
  if (mVar50.~r1 == false) {
    local_8f8 = (uint8 *)0x0;
    local_950 = 0;
    local_958 = 0;
  }
  else if (((piVar5 == (internal_abi_Type *)0x0) || (piVar5->Hash != 0x778cdb8)) ||
          (piVar5 != &string___String_type)) {
    local_950 = 0;
    local_958 = 0;
    local_8f8 = (uint8 *)0x0;
  }
  else {
    _Var36 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar50.~r0.data);
    local_950 = _Var36.cap;
    local_958 = _Var36.len;
    local_8f8 = _Var36.array;
  }
  local_820 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  iVar45.data = &local_820;
  iVar45.tab = (interface____itab *)&string___String_type;
  mVar50 = sync::sync___Map__Load
                     ((sync_Map *)&app_internal_pkg_config_ModelConfigFallbackTimestamp,iVar45);
  piVar5 = mVar50.~r0.tab;
  if (mVar50.~r1 == false) {
    local_930 = 0;
  }
  else if (((piVar5 == (internal_abi_Type *)0x0) || (piVar5->Hash != 0x99d6dd43)) ||
          (piVar5 != &int64___Int64_type)) {
    local_930 = 0;
  }
  else {
    local_930 = *mVar50.~r0.data;
  }
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_bf8 + 0x80);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX == 0) {
    sVar34.len = 0x1f;
    sVar34.str = "modelconfig_local_expire_second";
                    /* Unresolved local var: int expireSecondTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar43 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_318,sVar34);
    local_948 = 10;
    if (mVar43.~r1 != false) {
      local_948 = *(int *)mVar43.~r0;
    }
  }
  else {
    local_948 = 10;
  }
  tVar37 = time::time_Now();
  local_7d8 = tVar37.loc;
  local_7e0 = tVar37.ext;
  local_7e8 = tVar37.wall;
  iVar25 = local_7e0;
  if ((int)local_7e8 < 0) {
    iVar25 = ((local_7e8 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  if ((local_948 < (iVar25 - local_930) + -0xe7791f700) || (local_8f8 == (uint8 *)0x0)) {
    sVar35 = app_internal_web_repository_api_repo_adm_manage_api_repo_getDomain();
    a1.len = 0x1c;
    a1.str = "/llmsec/model/getModelConfig";
    sVar34 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,(string)sVar35,a1);
    local_928 = sVar34.len;
    local_8d0 = (uint8 *)sVar34.str;
    sVar35.len = 0x10;
    sVar35.str = (uint8 *)"adm_model_config";
    timeout = app_internal_web_repository_api_repo_adm_manage_api_repo_getTimeout(sVar35);
    parent.data = &runtime_zerobase;
    parent.tab = (context_Context_itab *)
                 &context::context_backgroundCtx__implements__context_Context__itab;
    mVar38 = context::context_WithTimeout(parent,timeout);
    local_10 = mVar38.~r1;
    local_971 = 1;
    rawurl.len = local_928;
    rawurl.str = local_8d0;
    method.len = 3;
    method.str = (uint8 *)"GET";
    local_8d8 = github.com/beego/beego/v2/client/httplib::
                github_com_beego_beego_v2_client_httplib_NewBeegoRequestWithCtx
                          ((context_Context)mVar38.~r0,rawurl,method);
    local_8e8 = local_8d8->req->Header;
    s.len = 0xc;
    s.str = "Content-Type";
    sVar34 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
    local_908 = sVar34.len;
    local_868 = (uint8 *)sVar34.str;
    local_870 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_870)[0].len = 0x10;
    (*local_870)[0].str = "application/json";
    s_01.len = local_908;
    s_01.str = (char *)local_868;
    puVar6 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,
                        (runtime_hmap *)local_8e8,s_01);
    puVar6[1] = 1;
    puVar6[2] = 1;
    *puVar6 = local_870;
    sVar35 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_960 = sVar35.len;
    local_900 = sVar35.str;
    local_8f0 = local_8d8->req->Header;
    s_00.len = 0xe;
    s_00.str = "x-aisg-api-key";
    sVar34 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
    local_908 = sVar34.len;
    local_868 = (uint8 *)sVar34.str;
    local_878 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_878)[0].len = local_960;
    (*local_878)[0].str = (char *)local_900;
    s_02.len = local_908;
    s_02.str = (char *)local_868;
    puVar6 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,
                        (runtime_hmap *)local_8f0,s_02);
    puVar6[1] = 1;
    puVar6[2] = 1;
    *puVar6 = local_878;
    (local_8d8->setting).Retries = 1;
    pvVar2 = net_http_DefaultTransport.data;
    (local_8d8->setting).Transport.tab = net_http_DefaultTransport.tab;
    (local_8d8->setting).Transport.data = pvVar2;
    local_860 = (struct___F_uintptr__R__httplib_filter_PrometheusBuilder__ *)0x0;
    local_880 = runtime::runtime_newobject
                          (&struct___F_uintptr__R__httplib_filter_PrometheusBuilder_____Struct_type.
                            Type);
    local_880->F = (uintptr)app/internal/pkg/httplib_filter::
                            app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm;
    paVar7 = runtime::runtime_newobject
                       (&app/internal/pkg/httplib_filter::
                         app_internal_pkg_httplib_filter_PrometheusBuilder___Struct_type.Type);
    (paVar7->Api).len = local_928;
    (paVar7->Api).str = (char *)local_8d0;
    (paVar7->Module).len = 0x10;
    (paVar7->Module).str = "adm_model_config";
    local_880->R = paVar7;
    local_860 = local_880;
    local_908 = (local_8d8->setting).FilterChains.len;
    local_910 = local_908 + 1;
    uVar19 = (local_8d8->setting).FilterChains.cap;
    local_888 = (github_com_beego_beego_v2_client_httplib_FilterChain **)
                (local_8d8->setting).FilterChains.array;
    if (uVar19 < local_910) {
      _Var39 = runtime::runtime_growslice
                         (local_888,local_910,uVar19,1,
                          &github.com/beego/beego/v2/client/httplib::
                           github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type);
      uVar19 = _Var39.cap;
      local_910 = _Var39.len;
      local_888 = _Var39.array;
    }
    iVar25 = local_908 - uVar19;
    dstLen = local_910 - local_908;
    uVar15 = local_908 << 3;
    local_908 = uVar19;
    runtime::runtime_typedslicecopy
              (&github.com/beego/beego/v2/client/httplib::
                github_com_beego_beego_v2_client_httplib_FilterChain___Func_type.Type,
               (unsafe_Pointer)((int)local_888 + (uVar15 & iVar25 >> 0x3f)),dstLen,&local_860,1);
    (local_8d8->setting).FilterChains.len = local_910;
    (local_8d8->setting).FilterChains.cap = local_908;
    (local_8d8->setting).FilterChains.array =
         (github_com_beego_beego_v2_client_httplib_FilterChain ***)local_888;
    mVar40 = github.com/beego/beego/v2/client/httplib::
             github_com_beego_beego_v2_client_httplib___BeegoHTTPRequest__Bytes
                       ((github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *)local_8d8);
    peVar10 = mVar40.~r1.tab;
    puVar9 = mVar40.~r0.array;
    iVar8 = mVar40.~r0.cap;
    iVar26 = mVar40.~r0.len;
    if (peVar10 != (error_itab *)0x0) {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} tmpVal@[???] */
      local_938 = peVar10;
      local_920 = mVar40.~r0.len;
      local_918 = mVar40.~r0.cap;
      local_8e0 = mVar40.~r1.data;
      local_890 = mVar40.~r0.array;
      sVar34 = (*peVar10->Error)(mVar40.~r1.data);
      substr.len = 0x10;
      substr.str = "context canceled";
      iVar8 = strings::strings_Index(sVar34,substr);
      if (iVar8 < 0) {
        sVar34 = (*local_938->Error)(local_8e0);
        local_908 = sVar34.len;
        local_898 = sVar34.str;
        local_8a0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_8a0)[0].tab = (interface____itab *)&string___String_type;
        (*local_8a0)[0].data = &gostr_get_adm_model_config_api_err;
        val.len = local_908;
        val.str = local_898;
        pvVar11 = runtime::runtime_convTstring(val);
        (*local_8a0)[1].tab = (interface____itab *)&string___String_type;
        (*local_8a0)[1].data = pvVar11;
        args.len = 2;
        args.array = (interface___ *)local_8a0;
        args.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error
                  ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
      }
      local_830 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                            ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      iVar46.data = &local_830;
      iVar46.tab = (interface____itab *)&string___String_type;
      mVar50 = sync::sync___Map__Load
                         ((sync_Map *)&app_internal_pkg_config_ModelConfigFallback,iVar46);
      piVar5 = mVar50.~r0.tab;
      puVar9 = local_890;
      iVar8 = local_918;
      iVar26 = local_920;
      if ((((mVar50.~r1 != false) && (piVar5 != (internal_abi_Type *)0x0)) &&
          (piVar5->Hash == 0x778cdb8)) && (piVar5 == &string___String_type)) {
        _Var36 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar50.~r0.data);
        puVar9 = _Var36.array;
        iVar8 = _Var36.cap;
        iVar26 = _Var36.len;
      }
    }
    local_958 = iVar26;
    local_950 = iVar8;
    local_8f8 = puVar9;
    sVar35 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                       ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    local_908 = sVar35.len;
    local_868 = sVar35.str;
    tVar37 = time::time_Now();
    local_7f0 = tVar37.loc;
    local_7f8 = tVar37.ext;
    local_800 = tVar37.wall;
    local_968 = local_7f8;
    if ((int)local_800 < 0) {
      local_968 = ((local_800 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
    }
    val_00.len = local_908;
    val_00.str = (char *)local_868;
    local_8a8 = runtime::runtime_convTstring(val_00);
    pvVar11 = runtime::runtime_convT64(local_968 - 0xe7791f700);
    iVar41.data = pvVar11;
    iVar41.tab = (interface____itab *)&int64___Int64_type;
    iVar47.data = local_8a8;
    iVar47.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Store
              ((sync_Map *)&app_internal_pkg_config_ModelConfigFallbackTimestamp,iVar47,iVar41);
    local_972 = 1;
  }
  else {
    local_972 = 0;
  }
  _Var36.len = local_958;
  _Var36.array = local_8f8;
  _Var36.cap = local_950;
  v.data = local_858;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
           _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigResponse___Pointer_type
  ;
  eVar33 = encoding/json::encoding_json_Unmarshal(_Var36,v);
  peVar10 = eVar33.tab;
  local_940 = peVar10;
  if ((peVar10 != (error_itab *)0x0) || ((local_858->Data).len == 0)) {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: interface_{} tmpVal@[???] */
    local_8b0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_8b0)[0].tab = (interface____itab *)&string___String_type;
    (*local_8b0)[0].data = &gostr_unmarshal_adm_model_config_respo;
    sVar34 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_8f8,local_958);
    pvVar11 = runtime::runtime_convTstring(sVar34);
    (*local_8b0)[1].tab = (interface____itab *)&string___String_type;
    (*local_8b0)[1].data = pvVar11;
    args_00.len = 2;
    args_00.array = (interface___ *)local_8b0;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    local_840 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                          ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    iVar48.data = &local_840;
    iVar48.tab = (interface____itab *)&string___String_type;
    mVar50 = sync::sync___Map__Load((sync_Map *)&app_internal_pkg_config_ModelConfigFallback,iVar48)
    ;
    piVar5 = mVar50.~r0.tab;
    peVar10 = local_940;
    if (mVar50.~r1 == false) {
    }
    else if (((piVar5 == (internal_abi_Type *)0x0) || (piVar5->Hash != 0x778cdb8)) ||
            (piVar5 != &string___String_type)) {
    }
    else {
      _Var36 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*mVar50.~r0.data);
      local_958 = _Var36.len;
      local_8f8 = _Var36.array;
      v_00.data = local_858;
      v_00.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity::
                  _app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigResponse___Pointer_type
      ;
      eVar33 = encoding/json::encoding_json_Unmarshal(_Var36,v_00);
      peVar10 = eVar33.tab;
    }
  }
  if (peVar10 != (error_itab *)0x0) {
    local_8b8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_8b8)[0].tab = (interface____itab *)&string___String_type;
    (*local_8b8)[0].data = &gostr_unmarshal_adm_model_config_respo;
    sVar34 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_8f8,local_958);
    pvVar11 = runtime::runtime_convTstring(sVar34);
    (*local_8b8)[1].tab = (interface____itab *)&string___String_type;
    (*local_8b8)[1].data = pvVar11;
    args_01.len = 2;
    args_01.array = (interface___ *)local_8b8;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    local_8c0 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar17 = runtime::runtime_newobject
                        (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                          Type);
    (pgVar17->msg).len = 0x27;
    (pgVar17->msg).str = &DAT_0111e968;
    pgVar17->stack = (github_com_pkg_errors_stack *)local_8c0;
    runtime::runtime_duffcopy_00474628(&~r0_return_result_alias,local_550);
    local_850 = &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    local_970 = (char *)0x27c0;
    pgStack_848 = pgVar17;
    if ((local_972 & 1) != 0) {
      local_971 = local_972 & 0xfe;
      (*local_10->F)((context_CancelFunc *)local_10->F);
    }
    iVar27 = (int)pgStack_848;
    pcVar20 = local_970;
    sVar51 = (string)CONCAT88(iVar27,pcVar20);
    pcVar12 = (char *)local_850;
    auVar56 = CONCAT3208(~r0_return_result_alias,pcVar12);
    mVar55 = (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
              )CONCAT32816(auVar56,sVar51);
    return mVar55;
  }
  (*(param_2.tab)->Set)(param_2.data,in_stack_fffffffffffff488,in_stack_fffffffffffff498);
  sVar35 = app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_8a8 = runtime::runtime_convTstring((string)sVar35);
  sVar34 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_8f8,local_958);
  pvVar11 = runtime::runtime_convTstring(sVar34);
  iVar42.data = pvVar11;
  iVar42.tab = (interface____itab *)&string___String_type;
  iVar49.data = local_8a8;
  iVar49.tab = (interface____itab *)&string___String_type;
  sync::sync___Map__Store((sync_Map *)&app_internal_pkg_config_ModelConfigFallback,iVar49,iVar42);
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       val@[???] */
  paVar24 = (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData
             *)(local_858->Data).array;
  uVar19 = (local_858->Data).len;
  uVar15 = 0;
  local_908 = uVar19;
  do {
    if ((int)uVar19 <= (int)uVar15) {
      local_8c8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_8c8)[0].tab = (interface____itab *)&string___String_type;
      (*local_8c8)[0].data = &gostr_model_config_current_model_info_e;
      pvVar11 = runtime::runtime_convTstring(param_3);
      (*local_8c8)[1].tab = (interface____itab *)&string___String_type;
      (*local_8c8)[1].data = pvVar11;
      args_02.len = 2;
      args_02.array = (interface___ *)local_8c8;
      args_02.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
      local_8c0 = github.com/pkg/errors::github_com_pkg_errors_callers();
      pgVar17 = runtime::runtime_newobject
                          (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                            Type);
      (pgVar17->msg).len = 0x25;
      (pgVar17->msg).str = "model config current model info empty";
      pgVar17->stack = (github_com_pkg_errors_stack *)local_8c0;
      runtime::runtime_duffcopy_00474628(&~r0_return_result_alias,local_550);
      local_850 = &github.com/pkg/errors::
                   _github_com_pkg_errors_fundamental__implements__error__itab;
      local_970 = (char *)0x27c0;
      pgStack_848 = pgVar17;
      if ((local_972 & 1) != 0) {
        local_971 = local_972 & 0xfe;
        (*local_10->F)((context_CancelFunc *)local_10->F);
      }
      iVar29 = (int)pgStack_848;
      pcVar22 = local_970;
      sVar53 = (string)CONCAT88(iVar29,pcVar22);
      pcVar14 = (char *)local_850;
      auVar58 = CONCAT3208(~r0_return_result_alias,pcVar14);
      mVar55 = (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                )CONCAT32816(auVar58,sVar53);
      return mVar55;
    }
    runtime::runtime_duffcopy_00474628(&local_7d0,paVar24);
    if (param_3.len == local_7c8) {
      local_910 = uVar15;
      local_8a8 = paVar24;
      cVar3 = runtime::runtime_memequal(local_7d0,param_3.str);
      if (cVar3 != '\0') {
        runtime::runtime_duffcopy_00474628(&~r0_return_result_alias,&local_7d0);
        local_970 = (char *)0x0;
        local_850 = (runtime_itab *)pcVar31;
        pgStack_848 = (github_com_pkg_errors_fundamental *)iVar32;
        if ((local_972 & 1) != 0) {
          local_971 = local_972 & 0xfe;
          (*local_10->F)((context_CancelFunc *)local_10->F);
        }
        iVar28 = (int)pgStack_848;
        pcVar21 = local_970;
        sVar52 = (string)CONCAT88(iVar28,pcVar21);
        pcVar13 = (char *)local_850;
        auVar57 = CONCAT3208(~r0_return_result_alias,pcVar13);
        mVar55 = (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                  )CONCAT32816(auVar57,sVar52);
        return mVar55;
      }
      uVar15 = local_910;
      uVar19 = local_908;
      paVar24 = local_8a8;
    }
    paVar24 = paVar24 + 1;
    uVar15 = uVar15 + 1;
  } while( true );
}

