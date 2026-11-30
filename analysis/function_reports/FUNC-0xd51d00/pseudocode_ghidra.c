// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream  (FUNC-0xd51d00, entry 0xd51d00)


/* WARNING: Removing unreachable block (ram,0x00d52cf4) */
/* WARNING: Removing unreachable block (ram,0x00d52895) */
/* WARNING: Removing unreachable block (ram,0x00d52707) */
/* WARNING: Removing unreachable block (ram,0x00d52f48) */
/* WARNING: Removing unreachable block (ram,0x00d52ca8) */
/* WARNING: Removing unreachable block (ram,0x00d52d8c) */
/* WARNING: Removing unreachable block (ram,0x00d526c2) */
/* WARNING: Removing unreachable block (ram,0x00d5292f) */
/* WARNING: Removing unreachable block (ram,0x00d527a2) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream(app/internal/web/repository/api_repo/so_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType,
   encoding/json.RawMessage modelParam, encoding/json.RawMessage ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021ca7b0 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:265
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream(8, struct? {8, 8},
   struct? {8, 8}, struct? {8, 8, 8}) ???
   Golang signature [from_rtti_method]: func (*repo) GetResultNotStream(core.Context, string,
   json.RawMessage) (json.RawMessage, error, int)
   Golang method in type {@address 00fdf7e0 *so_model_repo.repo} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/repository/api_repo/so_model_repo::
app_internal_web_repository_api_repo_so_model_repo___repo__GetResultNotStream
          (app_internal_web_repository_api_repo_so_model_repo_repo *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
          encoding_json_RawMessage param_4)

{
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar1;
  bool bVar2;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar5;
  int extraout_RAX;
  int iVar6;
  bool bVar3;
  char cVar4;
  unsafe_Pointer pvVar7;
  github_com_pkg_errors_fundamental *pgVar8;
  int iVar9;
  time_Duration tVar10;
  int iVar11;
  void *self_00;
  undefined8 extraout_RCX;
  undefined8 extraout_RBX;
  int iVar12;
  uint uVar13;
  char *pcVar14;
  string *psVar15;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar16;
  string sVar17;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string sVar18;
  string sVar19;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  string val;
  string val_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  error eVar20;
  undefined1 auVar21 [16];
  string s_04;
  string format;
  string val_01;
  string val_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  string val_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  error eVar22;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  string val_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  string s_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_13;
  any v;
  time_Time tVar23;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  _Var24;
  __byte _Var25;
  multireturn_string_string_ mVar26;
  multireturn___byte_error_ mVar27;
  multireturn_encoding_json_RawMessage_error_int_ mVar28;
  multireturn_encoding_json_RawMessage_error_int_ mVar29;
  multireturn_encoding_json_RawMessage_error_int_ mVar30;
  multireturn_encoding_json_RawMessage_error_int_ mVar31;
  multireturn_encoding_json_RawMessage_error_int_ mVar32;
  string a1;
  any v_00;
  string ky;
  string substr;
  string substr_00;
  string old;
  string old_00;
  string substr_01;
  multireturn_unsafe_Pointer_bool_ mVar33;
  string new;
  string new_00;
  __any a;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  string a0;
  gopkg_in_cenkalti_backoff_2ev1_BackOff b;
  __interface___ _Var34;
  __interface___ _Var35;
  string a2;
  time_Time tVar36;
  time_Time tVar37;
  app_internal_web_repository_api_repo_so_model_repo_repo *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  encoding_json_RawMessage param_4_spill;
  undefined1 auStackY_e50 [128];
  string in_stack_fffffffffffff230;
  string in_stack_fffffffffffff240;
  undefined1 local_d50 [384];
  int local_bd0;
  int local_bc8;
  int local_bc0;
  int local_bb8;
  int local_bb0;
  int local_ba8;
  int local_ba0;
  int local_b98;
  int local_b90;
  int local_b88;
  int local_b80;
  error_itab *local_b78;
  int local_b70;
  int local_b68;
  int local_b60;
  int local_b58;
  uint local_b50;
  uint local_b48;
  int local_b40;
  int local_b38;
  uint local_b30;
  int local_b28;
  int64 local_b20;
  uint64 local_b18;
  int local_b10;
  uint8 local_b08 [32];
  char *local_ae8;
  char *local_ae0;
  uint8 *local_ad8;
  uint8 *local_ad0;
  char *local_ac8;
  char *local_ac0;
  char *local_ab8;
  uint8 *local_ab0;
  char *local_aa8;
  void *local_aa0;
  uint8 *local_a98;
  uint8 *local_a90;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_a88;
  uint8 *local_a80;
  char *local_a78;
  string *local_a68;
  interface___ (*local_a60) [3];
  interface___ (*local_a58) [2];
  github_com_pkg_errors_stack *local_a50;
  interface___ (*local_a48) [2];
  char *local_a40;
  time_Location *local_a38;
  char *local_a30;
  go_uber_org_zap_SugaredLogger *local_a28;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_a20;
  app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelNotStreamResponse
  *local_a18;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_a10;
  unsafe_Pointer pvStack_a08;
  uint8 *local_a00;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_9f8;
  int iStack_9f0;
  internal_abi_Type *local_9e8;
  string *psStack_9e0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_9d8;
  unsafe_Pointer pvStack_9d0;
  time_Duration local_9c8;
  char *pcStack_9c0;
  int local_9b8;
  undefined *local_9b0;
  undefined8 uStack_9a8;
  uint8 *local_9a0;
  int iStack_998;
  double local_990;
  char *pcStack_988;
  int local_980;
  char *pcStack_978;
  int local_970;
  uint8 *puStack_968;
  int local_960;
  undefined8 uStack_958;
  double local_950;
  char *pcStack_948;
  int local_940;
  char *pcStack_938;
  int local_930;
  uint8 *puStack_928;
  int local_920;
  undefined8 uStack_918;
  undefined8 local_910;
  char *pcStack_908;
  int local_900;
  undefined *puStack_8f8;
  undefined8 local_8f0;
  int iStack_8e8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_8e0;
  int iStack_8d8;
  undefined8 local_8d0;
  char *pcStack_8c8;
  int local_8c0;
  undefined *puStack_8b8;
  undefined8 local_8b0;
  int iStack_8a8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_8a0;
  int iStack_898;
  undefined8 local_890;
  char *pcStack_888;
  int local_880;
  undefined *puStack_878;
  undefined8 local_870;
  int iStack_868;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_860;
  int iStack_858;
  undefined8 local_850;
  char *pcStack_848;
  int local_840;
  char *pcStack_838;
  int local_830;
  string sStack_828;
  undefined8 uStack_818;
  gopkg_in_cenkalti_backoff_2ev1_Operation *local_810;
  int local_808;
  char *local_800;
  int local_7f8;
  uint8 *local_7f0;
  int local_7e8;
  int local_7e0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_7d8;
  void *local_7d0;
  uint8 **local_7c8;
  undefined *local_7c0;
  undefined8 local_7b8;
  internal_abi_Type *local_7b0;
  unsafe_Pointer local_7a8;
  undefined1 local_748 [24];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_730;
  uint uStack_728;
  uint local_720;
  int local_718;
  uint8 *local_710;
  int local_708;
  string local_700;
  int local_6e0;
  int local_6d8;
  int local_6d0;
  int local_6c8;
  int local_6c0;
  uint8 *local_6b8;
  int local_6b0;
  int local_6a8;
  uint8 *local_6a0;
  int local_698;
  int local_690;
  undefined1 local_688 [16];
  char *local_678;
  int local_670;
  undefined1 local_548 [320];
  undefined1 local_408 [248];
  runtime_hmap *local_310;
  undefined1 local_208 [512];
  
  self_00 = param_2.data;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: int timeout@[???]
                       Unresolved local var: int created@[???]
                       Unresolved local var: func()_error * * operation@[???]
                       Unresolved local var: gopkg.in/cenkalti/backoff%2ev1.StopBackOff * b@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/so_model_repo/so_model_entity.SoModelNotStreamResponse
                       * &response@[???]
                       Unresolved local var: string domain@[???]
                       Unresolved local var: string path@[???]
                       Unresolved local var: string api@[???]
                       Unresolved local var: string innerModelType@[DW_OP_reg5(RDI); DW_OP_piece: 8;
                       DW_OP_reg4(RSI); DW_OP_piece: 8]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string apikeyShort@[???]
                       Unresolved local var: string requestId@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponseChoices
                       choices@[???]
                       Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfg@[???]
                       Unresolved local var: []uint8 res@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       reply@[???] */
  iVar12 = param_3.len;
  pcVar14 = param_3.str;
  paVar16 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
             *)0x0;
  iVar9 = 0;
  while (local_d50 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_a20 = param_2.tab;
  local_a28 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger
                        ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  local_9e8 = &string___String_type;
  psStack_9e0 = &gostr_get_so_model_params_;
  local_9d8 = paVar16;
  pvStack_9d0 = (unsafe_Pointer)iVar9;
  sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,param_4.array,param_4.len);
  pvStack_9d0 = runtime::runtime_convTstring(sVar17);
  local_9d8 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
               *)&string___String_type;
  _Var34.len = 2;
  _Var34.array = (interface___ *)&local_9e8;
  _Var34.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a28,_Var34);
  c.data = self_00;
  c.tab = (runtime_itab *)local_a20;
  sVar19.len = 8;
  sVar19.str = (uint8 *)"so_model";
  mVar26 = app_internal_web_repository_api_repo_so_model_repo_getDomain(c,sVar19,(string)param_3);
  local_bb0 = mVar26.~r1.len;
  local_ad0 = mVar26.~r1.str;
  local_b70 = mVar26.~r0.len;
  local_a98 = mVar26.~r0.str;
  sVar17.len = 7;
  sVar17.str = "?model=";
  sVar17 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,(string)mVar26.~r0,sVar17,param_3);
  if (local_bb0 != 0) {
    a1.len = local_bb0;
    a1.str = (char *)local_ad0;
    a0.len = local_b70;
    a0.str = (char *)local_a98;
    a2.len = 7;
    a2.str = "?model=";
    sVar17 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,a0,a1,a2,param_3);
  }
  local_b38 = sVar17.len;
  local_a78 = sVar17.str;
  runtime::runtime_convTstring(sVar17);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  runtime::runtime_duffzero_0047433d(local_548);
  pmVar5 = (*((self->admManageApi).tab)->GetModelConfig)
                     ((self->admManageApi).data,local_a20,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffff230
                      ,in_stack_fffffffffffff240);
  runtime::runtime_duffcopy_00474628(local_548,auStackY_e50 + 0x80);
  runtime::runtime_duffcopy_00474628(local_688,local_548);
  if (pmVar5 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                 *)0x0) {
    mVar31.~r1.data = (unsafe_Pointer)extraout_RBX;
    mVar31.~r1.tab = (error_itab *)pmVar5;
    mVar31.~r2 = extraout_RCX;
    mVar31.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar31;
  }
  local_b10 = local_670;
  local_a30 = local_678;
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_e50 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  local_aa8 = pcVar14;
  local_b80 = iVar12;
  if (local_b10 != 0) {
    local_aa8 = local_a30;
    local_b80 = local_b10;
  }
  if (extraout_RAX == 0) {
    ky.len = 0x1b;
    ky.str = "so_model_not_stream_timeout";
                    /* Unresolved local var: int timeoutTmp@[???]
                       Unresolved local var: bool ok@[???] */
    mVar33 = runtime::runtime_mapaccess2_faststr(&map_string_int___Map_type,local_310,ky);
    if ((mVar33.~r1 == false) || (local_bc8 = *(int *)mVar33.~r0, local_bc8 < 1)) {
      local_bc8 = 600;
    }
  }
  else {
    local_bc8 = 600;
  }
  s.len = local_b38;
  s.str = local_a78;
  new.len = local_b80;
  new.str = local_aa8;
  sVar17 = strings::strings_Replace(s,param_3,new,-1);
  local_b38 = sVar17.len;
  local_a78 = sVar17.str;
  s_00.len = local_b70;
  s_00.str = (char *)local_a98;
  substr.len = 7;
  substr.str = "mod_glm";
  iVar6 = strings::strings_Index(s_00,substr);
  if (iVar6 < 0) {
    sVar18.len = local_b38;
    sVar18.str = local_a78;
  }
  else {
    s_01.len = local_b80;
    s_01.str = local_aa8;
    substr_00.len = 1;
    substr_00.str = "-";
    iVar6 = strings::strings_Index(s_01,substr_00);
    if (iVar6 < 0) {
      sVar18.len = local_b38;
      sVar18.str = local_a78;
    }
    else {
      s_02.len = local_b80;
      s_02.str = local_aa8;
      old.len = 1;
      old.str = "-";
      new_00.len = 1;
      new_00.str = "_";
      sVar17 = strings::strings_Replace(s_02,old,new_00,-1);
      s_03.len = local_b38;
      s_03.str = local_a78;
      old_00.len = local_b80;
      old_00.str = local_aa8;
      sVar18 = strings::strings_Replace(s_03,old_00,sVar17,-1);
    }
  }
  local_b38 = sVar18.len;
  local_a78 = sVar18.str;
  c_00.data = self_00;
  c_00.tab = (runtime_itab *)local_a20;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_00);
  local_b40 = sVar19.len;
  local_a80 = sVar19.str;
  c_01.data = self_00;
  c_01.tab = (runtime_itab *)local_a20;
  local_a28 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
  local_9e8 = &string___String_type;
  psStack_9e0 = &gostr_get_so_model_api_;
  val.len = local_b38;
  val.str = local_a78;
  local_9d8 = paVar16;
  pvStack_9d0 = (unsafe_Pointer)iVar9;
  pvStack_9d0 = runtime::runtime_convTstring(val);
  local_9d8 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
               *)&string___String_type;
  _Var35.len = 2;
  _Var35.array = (interface___ *)&local_9e8;
  _Var35.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a28,_Var35);
  runtime::runtime_convTstring(param_3);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  val_00.len = local_b80;
  val_00.str = local_aa8;
  runtime::runtime_convTstring(val_00);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  c_02.data = self_00;
  c_02.tab = (runtime_itab *)local_a20;
  sStack_828 = app/internal/pkg/intid::app_internal_pkg_intid_ModelString(c_02);
  local_850 = 0x3ff0000000000000;
  pcStack_838 = "Model Usage";
  local_830 = 0xb;
  uStack_818 = 0;
  pcStack_848 = pcVar14;
  local_840 = iVar12;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  c_03.data = self_00;
  c_03.tab = (runtime_itab *)local_a20;
  local_b58 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_03);
  c_04.data = self_00;
  c_04.tab = (runtime_itab *)local_a20;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_04);
  local_bb8 = sVar19.len;
  local_ad8 = sVar19.str;
  tVar23 = time::time_Now();
  local_a38 = tVar23.loc;
  local_b20 = tVar23.ext;
  local_b18 = tVar23.wall;
  local_a00 = (uint8 *)0x0;
  local_9f8 = paVar16;
  iStack_9f0 = iVar9;
  runtime::runtime_duffzero_00474390(&local_840);
  local_810 = app_internal_web_repository_api_repo_so_model_repo___repo__GetResultNotStream_func1;
  local_808 = local_bc8;
  local_7f8 = local_b38;
  local_800 = local_a78;
  local_7d8 = local_a20;
  local_7c8 = &local_a00;
  b.data = &runtime_zerobase;
  b.tab = (runtime_itab *)
          &gopkg.in/cenkalti/backoff.v1::_backoff_StopBackOff__implements__backoff_BackOff__itab;
  local_7f0 = param_4.array;
  local_7e8 = param_4.len;
  local_7e0 = param_4.cap;
  local_7d0 = self_00;
  eVar20 = gopkg.in/cenkalti/backoff%2ev1::gopkg_in_cenkalti_backoff_2ev1_RetryNotify
                     (&local_810,b,(gopkg_in_cenkalti_backoff_2ev1_Notify **)0x0);
  local_aa0 = eVar20.data;
  local_b78 = (error_itab *)eVar20.tab;
  if (local_b78 != (error_itab *)0x0) {
    auVar21 = (*(code *)((runtime_itab *)local_b78)->fun[0])(local_aa0);
    local_bc0 = auVar21._8_8_;
    local_ae0 = auVar21._0_8_;
    sVar17 = net/http::net_http_StatusText(0x1ad);
    s_04.len = local_bc0;
    s_04.str = local_ae0;
    iVar6 = strings::strings_Index(s_04,sVar17);
    if (-1 < iVar6) {
      local_a10 = paVar16;
      pvStack_a08 = (unsafe_Pointer)iVar9;
      pvStack_a08 = runtime::runtime_convTstring(param_3);
      local_a10 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)&string___String_type;
      format.len = 0xb;
      format.str = "%s gpu busy";
      a.len = 1;
      a.array = (any *)&local_a10;
      a.cap = 1;
      sVar17 = fmt::fmt_Sprintf(format,a);
      local_b10 = sVar17.len;
      local_a30 = sVar17.str;
      auVar21 = (*local_b78->Error)(local_aa0);
      local_b28 = auVar21._8_8_;
      local_a40 = auVar21._0_8_;
      local_a48 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      val_01.len = local_b10;
      val_01.str = local_a30;
      pvVar7 = runtime::runtime_convTstring(val_01);
      (*local_a48)[0].tab = (interface____itab *)&string___String_type;
      (*local_a48)[0].data = pvVar7;
      val_02.len = local_b28;
      val_02.str = local_a40;
      pvVar7 = runtime::runtime_convTstring(val_02);
      (*local_a48)[1].tab = (interface____itab *)&string___String_type;
      (*local_a48)[1].data = pvVar7;
      c_05.data = self_00;
      c_05.tab = (runtime_itab *)local_a20;
      args.len = 2;
      args.array = (interface___ *)local_a48;
      args.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_05,args);
      auVar21 = (*local_b78->Error)(local_aa0);
      local_b98 = auVar21._8_8_;
      local_ab8 = auVar21._0_8_;
      local_a50 = github.com/pkg/errors::github_com_pkg_errors_callers();
      pgVar8 = runtime::runtime_newobject
                         (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.
                           Type);
      (pgVar8->msg).len = local_b98;
      (pgVar8->msg).str = local_ab8;
      pgVar8->stack = (github_com_pkg_errors_stack *)local_a50;
      mVar28.~r1.data = pgVar8;
      mVar28.~r1.tab =
           (error_itab *)
           &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
      mVar28.~r2 = 0x279f;
      mVar28.~r0 = (encoding_json_RawMessage)ZEXT824(0);
      return mVar28;
    }
    sVar17 = (string)(*local_b78->Error)(local_aa0);
    substr_01.len = 0x10;
    substr_01.str = "context canceled";
    iVar9 = strings::strings_Index(sVar17,substr_01);
    if (iVar9 < 0) {
      auVar21 = (*local_b78->Error)(local_aa0);
      local_b10 = auVar21._8_8_;
      local_a30 = auVar21._0_8_;
      local_a58 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
      (*local_a58)[0].tab = (interface____itab *)&string___String_type;
      (*local_a58)[0].data = &gostr_get_so_model_not_stream_error_;
      val_03.len = local_b10;
      val_03.str = local_a30;
      pvVar7 = runtime::runtime_convTstring(val_03);
      (*local_a58)[1].tab = (interface____itab *)&string___String_type;
      (*local_a58)[1].data = pvVar7;
      c_06.data = self_00;
      c_06.tab = (runtime_itab *)local_a20;
      args_00.len = 2;
      args_00.array = (interface___ *)local_a58;
      args_00.cap = 2;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_06,args_00);
    }
    auVar21 = (*local_b78->Error)(local_aa0);
    local_ba0 = auVar21._8_8_;
    local_ac0 = auVar21._0_8_;
    local_a50 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar8 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar8->msg).len = local_ba0;
    (pgVar8->msg).str = local_ac0;
    pgVar8->stack = (github_com_pkg_errors_stack *)local_a50;
    mVar29.~r1.data = pgVar8;
    mVar29.~r1.tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    mVar29.~r2 = 0x279d;
    mVar29.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar29;
  }
  tVar23 = time::time_Now();
  tVar36.ext = local_b20;
  tVar36.wall = local_b18;
  tVar36.loc = (time_Location *)local_a38;
  tVar10 = time::time_Time_Sub((time_Time)tVar23,tVar36);
  runtime::runtime_convT64(tVar10 / 1000000);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  tVar23 = time::time_Now();
  tVar37.ext = local_b20;
  tVar37.wall = local_b18;
  tVar37.loc = (time_Location *)local_a38;
  local_9c8 = time::time_Time_Sub((time_Time)tVar23,tVar37);
  local_9b0 = &DAT_010fc2a1;
  uStack_9a8 = 0xe;
  local_9a0 = local_a80;
  iStack_998 = local_b40;
  pcStack_9c0 = pcVar14;
  local_9b8 = iVar12;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  local_a18 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                          app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelNotStreamResponse___Struct_type
                          .Type);
  _Var25.len = (int)local_9f8;
  _Var25.array = local_a00;
  _Var25.cap = iStack_9f0;
  v_00.data = local_a18;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
              _app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelNotStreamResponse___Pointer_type
  ;
  eVar22 = encoding/json::encoding_json_Unmarshal(_Var25,v_00);
  local_aa0 = eVar22.data;
  local_b78 = eVar22.tab;
  if (local_b78 != (error_itab *)0x0) {
    sVar17 = (*local_b78->Error)(local_aa0);
    local_b10 = sVar17.len;
    local_a30 = sVar17.str;
    local_a60 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_a60)[0].tab = (interface____itab *)&string___String_type;
    (*local_a60)[0].data = &gostr_unmarshal_so_model_not_stream_re;
    val_04.len = local_b10;
    val_04.str = local_a30;
    pvVar7 = runtime::runtime_convTstring(val_04);
    (*local_a60)[1].tab = (interface____itab *)&string___String_type;
    (*local_a60)[1].data = pvVar7;
    sVar17 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_a00,(int)local_9f8);
    pvVar7 = runtime::runtime_convTstring(sVar17);
    (*local_a60)[2].tab = (interface____itab *)&string___String_type;
    (*local_a60)[2].data = pvVar7;
    c_07.data = self_00;
    c_07.tab = (runtime_itab *)local_a20;
    args_01.len = 3;
    args_01.array = (interface___ *)local_a60;
    args_01.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_07,args_01);
    sVar17 = (*local_b78->Error)(local_aa0);
    local_ba8 = sVar17.len;
    local_ac8 = sVar17.str;
    local_a50 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar8 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar8->msg).len = local_ba8;
    (pgVar8->msg).str = local_ac8;
    pgVar8->stack = (github_com_pkg_errors_stack *)local_a50;
    mVar30.~r1.data = pgVar8;
    mVar30.~r1.tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    mVar30.~r2 = 0x279e;
    mVar30.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar30;
  }
  if (local_a18->InputTokenNum < local_a18->RealPrefixCacheLength) {
    local_a18->RealPrefixCacheLength = local_a18->InputTokenNum;
  }
  if (((local_a18->Output).len == 0) &&
     (ctx.data = self_00, ctx.tab = (runtime_itab *)local_a20,
     bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx), !bVar2)) {
    local_890 = 0x3ff0000000000000;
    puStack_878 = &DAT_010fb438;
    local_870 = 0xd;
    pcStack_888 = pcVar14;
    local_880 = iVar12;
    iStack_868 = iVar9;
    local_860 = paVar16;
    iStack_858 = iVar9;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  }
  psVar15 = (local_a18->Output).array;
  local_b10 = (local_a18->Output).len;
  local_b48 = 0;
  local_a88 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
               *)0x0;
  iVar11 = 0;
  uVar13 = 0;
  while (iVar11 < local_b10) {
    local_bd0 = psVar15->len;
    local_ae8 = psVar15->str;
    sVar17 = *psVar15;
    local_b28 = iVar11;
    local_a68 = psVar15;
    runtime::runtime_duffzero_00474379(&local_7f0);
    local_b30 = uVar13 + 1;
    local_7c0 = &DAT_010f6ffe;
    local_7b8 = 9;
    local_7a8 = runtime::runtime_convTstring(sVar17);
    local_7b0 = &string___String_type;
    if (local_b48 < local_b30) {
      _Var24 = runtime::runtime_growslice
                         (local_a88,local_b30,local_b48,1,
                          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices___Struct_type
                           .Type);
      local_b48 = _Var24.cap;
      local_b50 = _Var24.len;
      local_a88 = _Var24.array;
    }
    else {
      local_b50 = local_b30;
    }
    runtime::runtime_duffcopy_004746c2(local_a88 + (local_b50 - 1),&local_7c0);
    if (local_bd0 == 0) {
      local_8d0 = 0x3ff0000000000000;
      puStack_8b8 = &DAT_010fb438;
      local_8b0 = 0xd;
      pcStack_8c8 = pcVar14;
      local_8c0 = iVar12;
      iStack_8a8 = iVar9;
      local_8a0 = paVar16;
      iStack_898 = iVar9;
      v.src.corp.qihoo.net/soweb/go-lego/prometheus::
      v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
                ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                 v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    }
    s_05.len = local_bd0;
    s_05.str = local_ae8;
    bVar3 = unicode/utf8::unicode_utf8_ValidString(s_05);
    if (!bVar3) {
      local_910 = 0x3ff0000000000000;
      puStack_8f8 = &DAT_010fb42b;
      local_8f0 = 0xd;
      pcStack_908 = pcVar14;
      local_900 = iVar12;
      iStack_8e8 = iVar9;
      local_8e0 = paVar16;
      iStack_8d8 = iVar9;
      v.src.corp.qihoo.net/soweb/go-lego/prometheus::
      v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
                ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                 v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    }
    psVar15 = local_a68 + 1;
    uVar13 = local_b50;
    iVar11 = local_b28 + 1;
  }
  local_b50 = uVar13;
  if (iVar12 < 0x13) {
    cVar4 = '\0';
  }
  else {
    cVar4 = runtime::runtime_memequal(pcVar14,"360GPT_S2_V10_AGENT",0x13);
  }
  if (cVar4 == '\0') {
    if (iVar12 < 0x15) {
      cVar4 = '\0';
    }
    else {
      cVar4 = runtime::runtime_memequal(pcVar14,"360GPT_S2_V10.1_AGENT",0x15);
    }
  }
  else {
    cVar4 = '\x01';
  }
  if (cVar4 == '\0') {
    if (iVar12 < 0x16) {
      cVar4 = '\0';
    }
    else {
      cVar4 = runtime::runtime_memequal(pcVar14,"360gpt-turbo-32k-agent",0x16);
    }
  }
  else {
    cVar4 = '\x01';
  }
  if (cVar4 == '\0') {
    if (iVar12 < 0x13) {
      cVar4 = '\0';
    }
    else {
      cVar4 = runtime::runtime_memequal(pcVar14,"360gpt-pro-4k-agent",0x13);
    }
  }
  else {
    cVar4 = '\x01';
  }
  if (cVar4 == '\0') {
    if (iVar12 < 0x13) {
      cVar4 = '\0';
    }
    else {
      cVar4 = runtime::runtime_memequal(pcVar14,"360gpt-pro-8k-agent",0x13);
    }
  }
  else {
    cVar4 = '\x01';
  }
  if (((cVar4 != '\0') &&
      (paVar1 = (local_a18->Choices).array,
      paVar1 != (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                 *)0x0)) && (uVar13 = (local_a18->Choices).len, uVar13 != 0)) {
    local_b48 = (local_a18->Choices).cap;
    local_a88 = paVar1;
    local_b50 = uVar13;
  }
  local_950 = (double)local_a18->InputTokenNum;
  pcStack_938 = "Token Usage NotStream";
  local_930 = 0x15;
  puStack_928 = local_a80;
  local_920 = local_b40;
  uStack_918 = 1;
  pcStack_948 = pcVar14;
  local_940 = iVar12;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  local_990 = (double)local_a18->OutputTokenNum;
  pcStack_978 = "Token Usage NotStream";
  local_970 = 0x15;
  puStack_968 = local_a80;
  local_960 = local_b40;
  uStack_958 = 0;
  pcStack_988 = pcVar14;
  local_980 = iVar12;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  c_08.data = self_00;
  c_08.tab = (runtime_itab *)local_a20;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_08);
  if (sVar19.len == 0) {
    local_b88 = 0;
    local_b90 = 0;
    local_ab0 = (uint8 *)0x0;
  }
  else {
    c_09.data = self_00;
    c_09.tab = (runtime_itab *)local_a20;
    sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_09);
    _Var25 = runtime::runtime_stringtoslicebyte(&local_b08,(string)sVar19);
    bVar3 = encoding/json::encoding_json_Valid(_Var25);
    if (bVar3) {
      c_10.data = self_00;
      c_10.tab = (runtime_itab *)local_a20;
      sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_10);
      _Var25 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar19);
      local_b88 = _Var25.cap;
      local_b90 = _Var25.len;
      local_ab0 = _Var25.array;
    }
    else {
      local_b88 = 0;
      local_b90 = 0;
      local_ab0 = (uint8 *)0x0;
    }
  }
  c_11.data = self_00;
  c_11.tab = (runtime_itab *)local_a20;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_11);
  if (sVar19.len == 0) {
    local_b60 = 0;
    local_b68 = 0;
    local_a90 = (uint8 *)0x0;
  }
  else {
    c_12.data = self_00;
    c_12.tab = (runtime_itab *)local_a20;
    sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_12);
    _Var25 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar19);
    local_b60 = _Var25.cap;
    local_b68 = _Var25.len;
    local_a90 = _Var25.array;
  }
  c_13.data = self_00;
  c_13.tab = (runtime_itab *)local_a20;
  sVar19 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_13);
  local_730 = paVar16;
  uStack_728 = iVar9;
  runtime::runtime_duffzero_00474374(local_748);
  local_718 = local_b58;
  local_710 = local_ad8;
  local_708 = local_bb8;
  local_730 = local_a88;
  uStack_728 = local_b50;
  local_720 = local_b48;
  local_6e0 = local_a18->OutputTokenNum;
  local_6d8 = local_a18->InputTokenNum;
  local_6d0 = local_a18->InputTokenNum + local_a18->OutputTokenNum;
  local_6c8 = local_a18->RealPrefixCacheLength;
  local_6c0 = local_a18->InputTokenNum - local_a18->RealPrefixCacheLength;
  local_6b8 = local_ab0;
  local_6b0 = local_b90;
  local_6a8 = local_b88;
  local_6a0 = local_a90;
  local_698 = local_b68;
  local_690 = local_b60;
  local_700 = sVar19;
  runtime::runtime_convT64(local_a18->InputTokenNum);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  runtime::runtime_convT64(local_a18->OutputTokenNum);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  runtime::runtime_convT64(local_a18->OutputTokenNum + local_a18->InputTokenNum);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  runtime::runtime_convT64(local_a18->RealPrefixCacheLength);
  (*local_a20->Set)(self_00,in_stack_fffffffffffff230,(interface___)in_stack_fffffffffffff240);
  pvVar7 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                       .Type,&local_730);
  v.data = pvVar7;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
  ;
  mVar27 = encoding/json::encoding_json_Marshal(v);
  mVar32.~r1.tab = (error_itab *)0x0;
  mVar32.~r1.data = (unsafe_Pointer)0x0;
  mVar32.~r0.array = mVar27.~r0.array;
  mVar32.~r0.len = mVar27.~r0.len;
  mVar32.~r0.cap = mVar27.~r0.cap;
  mVar32.~r2 = 0;
  return mVar32;
}

