// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processMain  (FUNC-0xe07040, entry 0xe07040)


/* WARNING: Removing unreachable block (ram,0x00e0cca4) */
/* WARNING: Removing unreachable block (ram,0x00e0cac0) */
/* WARNING: Removing unreachable block (ram,0x00e09a88) */
/* WARNING: Removing unreachable block (ram,0x00e08fb1) */
/* WARNING: Removing unreachable block (ram,0x00e08f20) */
/* WARNING: Removing unreachable block (ram,0x00e0af4a) */
/* WARNING: Removing unreachable block (ram,0x00e07a91) */
/* WARNING: Removing unreachable block (ram,0x00e0aea0) */
/* WARNING: Removing unreachable block (ram,0x00e0c46b) */
/* WARNING: Removing unreachable block (ram,0x00e0cf65) */
/* WARNING: Removing unreachable block (ram,0x00e0c055) */
/* WARNING: Removing unreachable block (ram,0x00e0b034) */
/* WARNING: Removing unreachable block (ram,0x00e07ad8) */
/* WARNING: Removing unreachable block (ram,0x00e08459) */
/* WARNING: Removing unreachable block (ram,0x00e08f67) */
/* WARNING: Removing unreachable block (ram,0x00e099a4) */
/* WARNING: Removing unreachable block (ram,0x00e0a560) */
/* WARNING: Removing unreachable block (ram,0x00e0a595) */
/* WARNING: Removing unreachable block (ram,0x00e0caf5) */
/* WARNING: Removing unreachable block (ram,0x00e0cd2e) */
/* WARNING: Removing unreachable block (ram,0x00e0a940) */
/* WARNING: Removing unreachable block (ram,0x00e092b3) */
/* WARNING: Removing unreachable block (ram,0x00e0cf8d) */
/* WARNING: Removing unreachable block (ram,0x00e08716) */
/* WARNING: Removing unreachable block (ram,0x00e0a9cc) */
/* WARNING: Removing unreachable block (ram,0x00e0cfb6) */
/* WARNING: Removing unreachable block (ram,0x00e07b22) */
/* WARNING: Removing unreachable block (ram,0x00e0d000) */
/* WARNING: Removing unreachable block (ram,0x00e07e51) */
/* WARNING: Removing unreachable block (ram,0x00e0d06e) */
/* WARNING: Removing unreachable block (ram,0x00e0d145) */
/* WARNING: Removing unreachable block (ram,0x00e0c2b9) */
/* WARNING: Removing unreachable block (ram,0x00e0c3a2) */
/* WARNING: Removing unreachable block (ram,0x00e0c414) */
/* WARNING: Removing unreachable block (ram,0x00e0c492) */
/* WARNING: Removing unreachable block (ram,0x00e0c4c3) */
/* WARNING: Type propagation algorithm not settling */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processMain(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam params, chan_struct_{} replySig,
   chan_*app/pkg/r3labs/sse.Event replyChan, string streamId)
   Golang function info: {@address 021e9068 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1738
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).processMain(???, struct? {???, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*service) processMain(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__processMain
               (app_internal_web_service_chat_service_service *self)

{
  uint8 *puVar1;
  uint32 uVar2;
  sdword *psVar3;
  app_pkg_r3labs_sse_Event *paVar4;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *paVar5;
  internal_abi_SliceType *piVar6;
  string *psVar7;
  internal_abi_MapType *piVar8;
  app_internal_web_service_chat_service_toolCallAccum *paVar9;
  strings_Builder *psVar10;
  __byte data;
  __byte data_00;
  __byte data_01;
  __byte data_02;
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
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_16;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_17;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_18;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_19;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_21;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_22;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_23;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_24;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_25;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_26;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_27;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_28;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_29;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_30;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_31;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_32;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_33;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_34;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_35;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_36;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_37;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_38;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_39;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_40;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_41;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_42;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_43;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_44;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_45;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_46;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_47;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_48;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_49;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_50;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_51;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_52;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_53;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_54;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_55;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_56;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_57;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_58;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_59;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_60;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_61;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_62;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_63;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_64;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_65;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_66;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_67;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_68;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_69;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_70;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_71;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_72;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_73;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_74;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_75;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_76;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_77;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_78;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_79;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_80;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_81;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_82;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_83;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_84;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_85;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_86;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_87;
  string sVar11;
  string sVar12;
  string sVar13;
  string sVar14;
  string sVar15;
  string sVar16;
  string sVar17;
  string sVar18;
  string sVar19;
  string sVar20;
  string sVar21;
  string sVar22;
  string sVar23;
  string sVar24;
  string sVar25;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar26;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var27;
  string sVar28;
  string sVar29;
  string sVar30;
  bool bVar31;
  uint32 uVar33;
  bool bVar32;
  error_itab *peVar34;
  app_pkg_r3labs_sse_Event **ppaVar35;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse *paVar36
  ;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
  *paVar37;
  unsafe_Pointer pvVar38;
  time_Duration tVar39;
  app_pkg_r3labs_sse_Event *paVar40;
  app_pkg_r3labs_sse_Stream *paVar41;
  int iVar42;
  char *pcVar43;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
  *p_Var44;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
  *paVar45;
  int extraout_RAX;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message (*dest) [1];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *dest_00;
  go_uber_org_zap_SugaredLogger *self_00;
  undefined8 *puVar46;
  int *piVar47;
  uint8 *oldPtr;
  void *in_RCX;
  uint8 *puVar48;
  uint64 key;
  internal_abi_Type *piVar49;
  unsafe_Pointer oldCap;
  int iVar50;
  runtime_itab *in_RBX;
  internal_abi_Type *newLen;
  runtime_hchan *in_RSI;
  uint uVar51;
  char *in_R8;
  int iVar52;
  char cVar53;
  int in_R9;
  int64 extraout_R9;
  runtime_hmap *prVar54;
  internal_abi_MapType *piVar55;
  internal_abi_Type *piVar56;
  runtime_mapextra *prVar57;
  string sVar58;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_88;
  any v;
  any v_00;
  string val;
  string val_00;
  string val_01;
  string val_02;
  string val_03;
  string sVar59;
  string a1;
  string sVar60;
  string sVar61;
  any v_01;
  string val_04;
  string val_05;
  string val_06;
  string val_07;
  any v_02;
  string sVar62;
  string val_08;
  string sVar63;
  string a1_00;
  string sVar64;
  error eVar65;
  string val_09;
  string val_10;
  string val_11;
  string val_12;
  any v_03;
  string val_13;
  string val_14;
  string val_15;
  string val_16;
  string s;
  any v_04;
  string s_00;
  string sVar66;
  string s_01;
  string sVar67;
  string a1_01;
  string sVar68;
  string sVar69;
  string sVar70;
  string a2;
  string sVar71;
  string a1_02;
  string sVar72;
  any v_05;
  string val_17;
  string val_18;
  string val_19;
  string val_20;
  string val_21;
  any v_06;
  any e;
  string sVar73;
  string a1_03;
  string sVar74;
  __int _Var75;
  __byte _Var76;
  time_Time tVar77;
  time_Time self_01;
  time_Time self_02;
  time_Time self_03;
  time_Time self_04;
  time_Time self_05;
  time_Time self_06;
  __rune _Var78;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
  _Var79;
  __byte val_22;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
  mVar80;
  __uint8 _Var81;
  multireturn____app_pkg_r3labs_sse_Event_error_ mVar82;
  multireturn___byte_error_ mVar83;
  any v_07;
  any v_08;
  string a1_04;
  any v_09;
  string a1_05;
  any v_10;
  string a1_06;
  string a1_07;
  any v_11;
  any v_12;
  string a1_08;
  string a0;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  string a0_04;
  string a0_05;
  string a0_06;
  string a0_07;
  string a0_08;
  string a0_09;
  string a0_10;
  string a0_11;
  string s_02;
  string a0_12;
  string a0_13;
  string a0_14;
  string a0_15;
  string a0_16;
  string a0_17;
  string a0_18;
  string a0_19;
  string a0_20;
  string a0_21;
  multireturn_bool_bool_string_error_int_ mVar84;
  time_Time tVar85;
  time_Time tVar86;
  time_Time tVar87;
  __interface___ _Var88;
  __interface___ _Var89;
  __interface___ _Var90;
  __interface___ _Var91;
  __interface___ _Var92;
  __interface___ _Var93;
  __interface___ _Var94;
  __rune a;
  __interface___ _Var95;
  __interface___ _Var96;
  multireturn_unsafe_Pointer_bool_ mVar97;
  undefined1 uStack0000000000000000;
  app_internal_web_service_chat_service_service *self_spill;
  char *in_stack_000000d8;
  char *in_stack_00000120;
  app_internal_web_service_chat_service_service *paStack0000000000000160;
  runtime_itab *prStack0000000000000168;
  void *pvStack0000000000000170;
  char *pcStack0000000000000188;
  int iStack0000000000000190;
  undefined1 auStackY_1250 [128];
  undefined1 in_stack_ffffffffffffee48 [16];
  string in_stack_ffffffffffffee58;
  __string in_stack_ffffffffffffee68;
  undefined1 auStack_1150 [384];
  undefined8 local_fd0;
  internal_abi_Type *local_fc8;
  internal_abi_Type *local_fc0;
  char *local_fb8;
  int local_fb0;
  uint local_fa8;
  int local_fa0;
  int local_f98;
  int local_f90;
  int local_f88;
  int local_f80;
  int local_f78;
  int local_f70;
  int local_f68;
  int local_f60;
  uint local_f58;
  int local_f50;
  int local_f48;
  int local_f40;
  int local_f38;
  int local_f30;
  int local_f28;
  int local_f20;
  int local_f18;
  int local_f10;
  int local_f08;
  uint64 local_f00;
  int64 local_ef8;
  int local_ef0;
  int local_ee8;
  int local_ee0;
  unsafe_Pointer local_ed8;
  int local_ed0;
  unsafe_Pointer local_ec8;
  unsafe_Pointer local_ec0;
  unsafe_Pointer local_eb8;
  unsafe_Pointer local_eb0;
  unsafe_Pointer local_ea8;
  unsafe_Pointer local_ea0;
  int local_e98;
  int local_e90;
  int local_e88;
  int local_e80;
  int local_e78;
  int local_e70;
  int local_e68;
  int local_e60;
  int local_e58;
  int local_e50;
  int local_e48;
  uint64 local_e40;
  int local_e38;
  int local_e30;
  int local_e28;
  int local_e20;
  int local_e18;
  int local_e10;
  int64 local_e08;
  int local_e00;
  int local_df8;
  int local_df0;
  int local_de8;
  int local_de0;
  int local_dd8;
  int local_dd0;
  int local_dc8;
  int local_dc0;
  int local_db8;
  uint local_db0;
  int local_da8;
  int local_da0;
  int local_d98;
  error_itab *local_d90;
  unsafe_Pointer local_d88;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_d80;
  int local_d78;
  int64 local_d70;
  uint64 local_d68;
  int local_d60;
  int local_d58;
  int local_d50;
  unsafe_Pointer local_d48;
  unsafe_Pointer local_d40;
  error_itab *local_d38;
  int local_d30;
  int local_d28;
  int local_d20;
  uint8 local_d18 [32];
  uint8 local_cf8 [32];
  uint8 local_cd8 [32];
  uint8 local_cb8 [32];
  uint8 local_c98 [32];
  uint8 local_c78 [32];
  uint8 local_c58 [32];
  int32 local_c38 [32];
  app_pkg_r3labs_sse_Event *local_bb8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
  *local_bb0;
  int32 *local_ba8;
  char *local_ba0;
  uint8 *local_b98;
  uint8 *local_b90;
  uint8 *local_b88;
  uint8 *local_b80;
  char *local_b78;
  char *local_b70;
  uint8 *local_b68;
  uint8 *local_b60;
  char *local_b58;
  char *local_b50;
  char *local_b48;
  uint8 *local_b40;
  app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *local_b38;
  time_Location *local_b30;
  char *local_b28;
  char *local_b20;
  char *local_b18;
  char *local_b10;
  char *local_b08;
  char *local_b00;
  char *local_af8;
  char *local_af0;
  char *local_ae8;
  uint8 *local_ae0;
  uint8 *local_ad8;
  uint8 *local_ad0;
  uint8 *local_ac8;
  uint8 *local_ac0;
  char *local_ab8;
  int local_ab0;
  uint8 *local_aa8;
  uint8 *local_aa0;
  uint8 *local_a98;
  uint8 *local_a90;
  uint8 *local_a88;
  app_pkg_r3labs_sse_Event **local_a80;
  app_pkg_r3labs_sse_Event **local_a78;
  app_pkg_r3labs_sse_Event *local_a70;
  char *local_a68;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
  *local_a60;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_a58;
  uint8 *local_a50;
  uint8 *local_a48;
  app_internal_web_service_chat_service_toolCallAccum *local_a40;
  uint8 (*local_a38) [6];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_a30) [1];
  int *local_a10;
  uint8 (*local_a08) [6];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_a00) [1];
  uint8 (*local_9f8) [6];
  time_Location *local_9f0;
  uint8 (*local_9e8) [6];
  go_uber_org_zap_SugaredLogger *local_9e0;
  uint8 *local_9d8;
  uint8 *local_9d0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
  *local_9c8;
  runtime_hchan *local_9c0;
  int local_9b8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_9b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_9a8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_9a0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_998;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_990;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
  *local_988;
  internal_abi_Type *local_980;
  runtime_mapextra *prStack_978;
  internal_abi_Type *local_970;
  string *psStack_968;
  internal_abi_Type *local_960;
  runtime_mapextra *prStack_958;
  undefined1 local_950 [12];
  uint32 uStack_944;
  internal_abi_Type *local_940;
  runtime_mapextra *prStack_938;
  internal_abi_Type *local_930;
  runtime_mapextra *prStack_928;
  time_Duration local_920;
  undefined *local_908;
  undefined8 uStack_900;
  uint8 *local_8f8;
  int iStack_8f0;
  time_Duration local_8e8;
  undefined *local_8d0;
  undefined8 uStack_8c8;
  uint8 *local_8c0;
  int iStack_8b8;
  time_Duration local_8b0;
  undefined *local_898;
  undefined8 uStack_890;
  uint8 *local_888;
  int iStack_880;
  char *local_878;
  int local_870;
  char *pcStack_868;
  int local_860;
  char *pcStack_858;
  int local_850;
  uint64 uStack_848;
  char *local_840;
  int iStack_838;
  char *local_830;
  int iStack_828;
  char *local_820;
  uint local_818;
  char *pcStack_810;
  int local_808;
  uint64 uStack_800;
  char *local_7f8;
  int iStack_7f0;
  runtime_hiter local_7e8;
  undefined *local_788;
  undefined8 local_780;
  undefined1 local_748 [8];
  uint8 *local_740;
  int local_738;
  int local_730;
  undefined1 local_718 [112];
  undefined1 local_6a8 [32];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_688) [1];
  undefined8 local_680;
  undefined8 local_678;
  int local_670;
  uint8 *local_668;
  int local_660;
  uint8 *local_658;
  int local_650;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
  *local_638;
  uint8 *local_630;
  int local_628;
  int local_620;
  uint8 *local_618;
  int local_610;
  int local_608 [4];
  uintptr *local_5e8 [3];
  int local_5d0;
  string local_5c8;
  string local_5b8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
  *local_598;
  undefined1 local_568 [32];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_548) [1];
  undefined8 local_540;
  undefined8 local_538;
  uint8 *local_518;
  int local_510;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
  *local_4f8;
  uint8 *local_4f0;
  int local_4e8;
  int local_4e0;
  uint8 *local_4d8;
  int local_4d0;
  int local_4c8 [4];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  (*local_4a8) [1];
  undefined8 local_4a0;
  undefined8 local_498;
  uint8 *local_478;
  int local_470;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
  *local_458;
  uint8 *local_450;
  int local_448;
  int local_440;
  uint8 *local_438;
  int local_430;
  int local_428;
  undefined1 local_408 [368];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_298;
  unsafe_Pointer local_290;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_288;
  undefined1 local_208 [512];
  
  piVar56 = (internal_abi_Type *)0x0;
  prVar57 = (runtime_mapextra *)0x0;
  paStack0000000000000160 = self;
  pvStack0000000000000170 = in_RCX;
  prStack0000000000000168 = in_RBX;
  pcStack0000000000000188 = in_R8;
  iStack0000000000000190 = in_R9;
                    /* Unresolved local var: int count@[???]
                       Unresolved local var: bool isFirst@[???]
                       Unresolved local var: bool modelFirstWordFlag@[???]
                       Unresolved local var: bool inToolCallMode@[???]
                       Unresolved local var:
                       map[int]*app/internal/web/service/chat_service.toolCallAccum.1 accumMap@[???]
                       Unresolved local var: time.Time modelFirstWordTime@[???]
                       Unresolved local var: string reply@[???]
                       Unresolved local var: string replyRst@[???]
                       Unresolved local var: string reasoningContent@[???]
                       Unresolved local var: string replyAndReasoningContent@[???]
                       Unresolved local var: []*app/pkg/r3labs/sse.Event bufferData@[???]
                       Unresolved local var: string apikeyShort@[???]
                       Unresolved local var: string httpRes@[???] */
  while ((&uStack0000000000000000 < (undefined1 *)0x1150 || (auStack_1150 <= CURRENT_G.stackguard0))
        ) {
    runtime::runtime_morestack_noctxt();
  }
  c_88.data = pvStack0000000000000170;
  c_88.tab = prStack0000000000000168;
  local_9c0 = in_RSI;
  sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyShortString(c_88);
  local_d78 = sVar58.len;
  local_a50 = sVar58.str;
  local_950._0_8_ = piVar56;
  unique0x1000808d = prVar57;
  local_940 = piVar56;
  prStack_938 = prVar57;
  local_930 = piVar56;
  prStack_928 = prVar57;
  runtime::runtime_duffzero_00474379(local_748);
  local_940 = (internal_abi_Type *)local_718;
  uVar33 = runtime::runtime_fastrand();
  uStack_944 = uVar33;
                    /* Unresolved local var: app/pkg/r3labs/sse.Event * event@[???] */
  local_9b8 = 0;
  local_f48 = 0;
  local_b70 = (char *)0x0;
  iVar50 = 0;
  ppaVar35 = (app_pkg_r3labs_sse_Event **)&local_fd0;
  iVar52 = 0;
  local_fd0._5_1_ = '\x01';
  local_ef8 = 0;
  local_f00 = 0;
  local_b30 = (time_Location *)0x0;
  local_f10 = 0;
                    /* Unresolved local var: error err@[???] */
  local_f18 = 0;
  local_fd0._7_1_ = '\0';
  local_b48 = (char *)0x0;
  local_b50 = (char *)0x0;
  local_f20 = 0;
  local_db0 = 0;
  local_b58 = (char *)0x0;
  local_fd0._6_1_ = '\x01';
  sVar69 = (string)ZEXT816(0);
  do {
    local_e10 = sVar69.len;
    local_ab8 = sVar69.str;
    local_da8 = iVar50;
    local_da0 = iVar52;
    local_a78 = ppaVar35;
    bVar31 = runtime::runtime_chanrecv2(local_9c0,&local_9b8);
    if (!bVar31) {
      return;
    }
    local_ab0 = local_9b8;
    local_9b8 = 0;
    if (local_fd0._5_1_ != '\0') {
      tVar77 = time::time_Now();
      local_b30 = tVar77.loc;
      local_ef8 = tVar77.ext;
      local_f00 = tVar77.wall;
    }
    sVar73.len = local_f20;
    sVar73.str = local_b58;
    sVar30.len = local_f20;
    sVar30.str = local_b58;
    sVar29.len = local_f20;
    sVar29.str = local_b58;
    sVar28.len = local_f20;
    sVar28.str = local_b58;
    if (*(int *)(local_ab0 + 0x50) == 7) {
      psVar3 = *(sdword **)(local_ab0 + 0x48);
      if (*psVar3 == 0x7373656d) {
        if ((short)psVar3[1] == 0x6761) {
          if (*(char *)((int)psVar3 + 6) == 'e') {
            local_990 = runtime::runtime_newobject
                                  (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                    ::
                                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                                    .Type);
            v_07.data = local_990;
            v_07.tab = (interface____itab *)
                       &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
            ;
            encoding/json::encoding_json_Unmarshal(*(__byte *)(local_ab0 + 0x30),v_07);
            if ((local_990->Choices).len == 0) {
              sVar73.len = local_f20;
              sVar73.str = local_b58;
            }
            else {
              paVar5 = (local_990->Choices).array;
              piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e0742a:
                a1_03 = (string)ZEXT816(0);
              }
              else {
                uVar2 = (piVar6->Type).Hash;
                psVar7 = (paVar5->Delta).Content.data;
                if (uVar2 == 0x778cdb8) {
                  if (piVar6 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0742a;
                  a1_03 = *psVar7;
                }
                else {
                  if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type))
                  goto LAB_00e0742a;
                  paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                             *)psVar7->str;
                  iVar52 = psVar7->len;
                  peVar34 = (error_itab *)0x0;
                  a1_03 = (string)ZEXT816(0);
                  local_d20 = iVar52;
                  while( true ) {
                    if (iVar52 <= (int)peVar34) break;
                    piVar8 = (internal_abi_MapType *)(paVar45->Function).Name.str;
                    if (piVar8 != (internal_abi_MapType *)0x0) {
                      uVar2 = (piVar8->Type).Hash;
                      prVar54 = (runtime_hmap *)(paVar45->Function).Name.len;
                      local_d38 = peVar34;
                      local_9c8 = paVar45;
                      if (uVar2 == 0x778cdb8) {
                        if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                          a1_03 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a1_03,*(string *)prVar54);
                          peVar34 = local_d38;
                          iVar52 = local_d20;
                          paVar45 = local_9c8;
                        }
                      }
                      else if (uVar2 == 0x38a195a4) {
                        if (piVar8 == &map_string_interface______Map_type) {
                          local_ea0 = (unsafe_Pointer)a1_03.len;
                          local_ae8 = a1_03.str;
                          runtime::runtime_duffzero_0047438b(&local_808);
                          runtime::runtime_mapiterinit
                                    (&map_string_interface______Map_type,prVar54,&local_7e8);
                          pvVar38 = local_ea0;
                          puVar48 = (uint8 *)local_ae8;
                          while (a1_03.len = (int)pvVar38, a1_03.str = (char *)puVar48,
                                local_7e8.key != (unsafe_Pointer)0x0) {
                            piVar49 = *(internal_abi_Type **)local_7e8.elem;
                            if (piVar49 == (internal_abi_Type *)0x0) {
                              sVar74.len = (int)pvVar38;
                              sVar74.str = (char *)puVar48;
                            }
                            else if ((piVar49->Hash == 0x778cdb8) &&
                                    (piVar49 == &string___String_type)) {
                              a0_21.len = (int)pvVar38;
                              a0_21.str = (char *)puVar48;
                              sVar74 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,a0_21,
                                                  **(string **)((int)local_7e8.elem + 8));
                            }
                            else {
                              sVar74.len = (int)pvVar38;
                              sVar74.str = (char *)puVar48;
                            }
                            local_d40 = (unsafe_Pointer)sVar74.len;
                            local_9d0 = (uint8 *)sVar74.str;
                            runtime::runtime_mapiternext(&local_7e8);
                            pvVar38 = local_d40;
                            puVar48 = local_9d0;
                          }
                          peVar34 = local_d38;
                          iVar52 = local_d20;
                          paVar45 = local_9c8;
                        }
                      }
                    }
                    paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                               *)&(paVar45->Function).Arguments;
                    peVar34 = (error_itab *)((int)&peVar34->inter + 1);
                  }
                }
              }
              a0_19.len = local_f18;
              a0_19.str = local_b50;
              sVar69 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_19,a1_03);
              if ((local_990->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(0,sVar69.len,0);
              }
              a0_20.len = local_f10;
              a0_20.str = local_b48;
              local_f18 = sVar69.len;
              local_b50 = sVar69.str;
              sVar69 = runtime::runtime_concatstring2
                                 ((runtime_tmpBuf *)0x0,a0_20,
                                  (((local_990->Choices).array)->Delta).ReasoningContent);
              local_f10 = sVar69.len;
              local_b48 = sVar69.str;
              a1_08.len = local_f18;
              a1_08.str = local_b50;
              sVar73 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,sVar69,a1_08);
            }
            local_f20 = sVar73.len;
            local_b58 = sVar73.str;
            cVar53 = local_fd0._7_1_;
            if (((local_990->Choices).len != 0) &&
               ((((local_990->Choices).array)->Delta).ToolCalls.len != 0)) {
              p_Var44 = runtime::runtime_newobject
                                  (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                    ::
                                    __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls___Slice_type
                                    .Type);
              p_Var44->array =
                   (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                    *)0x0;
              if ((local_990->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex();
              }
              paVar5 = (local_990->Choices).array;
              _Var76.array = (paVar5->Delta).ToolCalls.array;
              _Var76.len = (paVar5->Delta).ToolCalls.len;
              _Var76.cap = (paVar5->Delta).ToolCalls.cap;
              v_12.data = p_Var44;
              v_12.tab = (interface____itab *)
                         &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          ___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls___Pointer_type
              ;
              local_988 = p_Var44;
              encoding/json::encoding_json_Unmarshal(_Var76,v_12);
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiMessageToolCalls
                       tc@[???] */
              paVar45 = local_988->array;
              local_d20 = local_988->len;
              peVar34 = (error_itab *)0x0;
              while (sVar73.len = local_f20, sVar73.str = local_b58, (int)peVar34 < local_d20) {
                local_878 = (paVar45->Function).Name.str;
                local_870 = (paVar45->Function).Name.len;
                pcStack_868 = (paVar45->Function).Arguments.str;
                local_860 = (paVar45->Function).Arguments.len;
                pcStack_858 = (paVar45->Id).str;
                local_850 = (paVar45->Id).len;
                uStack_848 = paVar45->Index;
                local_840 = (paVar45->Type).str;
                iStack_838 = (paVar45->Type).len;
                    /* Unresolved local var: bool ok@[???] */
                local_d38 = peVar34;
                local_9c8 = paVar45;
                mVar97 = runtime::runtime_mapaccess2_fast64
                                   (&map_int__chat_service_toolCallAccum___Map_type,
                                    (runtime_hmap *)local_950,uStack_848);
                if (mVar97.~r1 == false) {
                  local_a40 = runtime::runtime_newobject
                                        (&app_internal_web_service_chat_service_toolCallAccum___Struct_type
                                          .Type);
                  (local_a40->id).len = local_850;
                  (local_a40->id).str = pcStack_858;
                  (local_a40->tcType).len = iStack_838;
                  (local_a40->tcType).str = local_840;
                  (local_a40->funcName).len = local_870;
                  (local_a40->funcName).str = local_878;
                  puVar46 = runtime::runtime_mapassign_fast64
                                      (&map_int__chat_service_toolCallAccum___Map_type,
                                       (runtime_hmap *)local_950,uStack_848);
                  *puVar46 = local_a40;
                }
                piVar47 = runtime::runtime_mapaccess1_fast64
                                    (&map_int__chat_service_toolCallAccum___Map_type,
                                     (runtime_hmap *)local_950,uStack_848);
                paVar9 = (app_internal_web_service_chat_service_toolCallAccum *)*piVar47;
                psVar10 = (paVar9->argsBuf).addr;
                if (psVar10 == (strings_Builder *)0x0) {
                  (paVar9->argsBuf).addr = &paVar9->argsBuf;
                }
                else if (psVar10 != &paVar9->argsBuf) {
                  e.data = &gostr_strings__illegal_use_of_non_zero;
                  e.tab = (interface____itab *)&string___String_type;
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_gopanic(e);
                }
                oldCap = (unsafe_Pointer)(paVar9->argsBuf).buf.cap;
                local_d40 = (unsafe_Pointer)(paVar9->argsBuf).buf.len;
                pvVar38 = (unsafe_Pointer)(local_860 + (int)local_d40);
                oldPtr = (paVar9->argsBuf).buf.array;
                iVar52 = local_860;
                pcVar43 = pcStack_868;
                local_a40 = paVar9;
                if (oldCap < pvVar38) {
                  local_f50 = local_860;
                  local_b78 = pcStack_868;
                  _Var81 = runtime::runtime_growslice
                                     (oldPtr,(int)pvVar38,(int)oldCap,local_860,&uint8___Uint8_type)
                  ;
                  oldCap = (unsafe_Pointer)_Var81.cap;
                  pvVar38 = (unsafe_Pointer)_Var81.len;
                  oldPtr = _Var81.array;
                  iVar52 = local_f50;
                  pcVar43 = local_b78;
                }
                puVar1 = oldPtr + (int)local_d40;
                local_d48 = pvVar38;
                local_d40 = oldCap;
                local_a48 = oldPtr;
                runtime::runtime_memmove(puVar1,pcVar43,iVar52);
                (local_a40->argsBuf).buf.len = (int)local_d48;
                (local_a40->argsBuf).buf.cap = (int)local_d40;
                (local_a40->argsBuf).buf.array = local_a48;
                paVar45 = local_9c8 + 1;
                peVar34 = (error_itab *)((int)&local_d38->inter + 1);
              }
              cVar53 = '\x01';
            }
            local_f20 = sVar73.len;
            local_b58 = sVar73.str;
            if ((cVar53 != '\0') && ((local_990->Choices).len != 0)) {
              paVar5 = (local_990->Choices).array;
              if ((paVar5->FinishReason).len == 10) {
                piVar47 = (int *)(paVar5->FinishReason).str;
                if ((*piVar47 == 0x6c61635f6c6f6f74) && ((short)piVar47[1] == 0x736c)) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.AgentBehaviorResponse
                       * behaviorResp@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.BehaviorSecurityItemTraceStruct
                       * preTool@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiMessageToolCalls
                       toolCallsList@[???]
                       Unresolved local var: []uint8 toolCallsJson@[???]
                       Unresolved local var: []string behaviorAbilityList@[???]
                       Unresolved local var: error behaviorErr@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       assistantMsg@[???] */
                  local_fc0 = (internal_abi_Type *)local_950._0_8_;
                  _Var79 = runtime::runtime_makeslice
                                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                       ::
                                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls___Struct_type
                                       .Type,0,local_950._0_8_);
                  paVar45 = _Var79.array;
                    /* Unresolved local var: int idx@[???] */
                  newLen = (internal_abi_Type *)0x0;
                  key = 0;
                  piVar49 = local_fc0;
                  while ((int)key < (int)local_950._0_8_) {
                    /* Unresolved local var: app/internal/web/service/chat_service.toolCallAccum.1 *
                       acc@[???]
                       Unresolved local var: bool ok@[???] */
                    local_fc8 = newLen;
                    local_fc0 = piVar49;
                    local_e40 = key;
                    local_bb0 = paVar45;
                    mVar97 = runtime::runtime_mapaccess2_fast64
                                       (&map_int__chat_service_toolCallAccum___Map_type,
                                        (runtime_hmap *)local_950,key);
                    paVar45 = local_bb0;
                    piVar49 = local_fc0;
                    if (mVar97.~r1 == false) {
                      newLen = local_fc8;
                    }
                    else {
                      puVar46 = *(undefined8 **)mVar97.~r0;
                      pcVar43 = (char *)puVar46[7];
                      uVar51 = puVar46[8];
                      if ((uint)-(int)pcVar43 < uVar51) {
                        if (pcVar43 == (char *)0x0) {
                    /* WARNING: Subroutine does not return */
                          runtime::runtime_panicunsafestringnilptr();
                        }
                    /* WARNING: Subroutine does not return */
                        runtime::runtime_panicunsafestringlen();
                      }
                      newLen = (internal_abi_Type *)((int)&local_fc8->Size_ + 1);
                      pcStack_810 = (char *)*puVar46;
                      local_808 = puVar46[1];
                      local_7f8 = (char *)puVar46[2];
                      iStack_7f0 = puVar46[3];
                      uStack_800 = local_e40;
                      local_830 = (char *)puVar46[4];
                      iStack_828 = puVar46[5];
                      local_820 = pcVar43;
                      local_818 = uVar51;
                      if (local_fc0 < newLen) {
                        _Var79 = runtime::runtime_growslice
                                           (local_bb0,(int)newLen,(int)local_fc0,1,
                                            &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                             ::
                                             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls___Struct_type
                                             .Type);
                        piVar49 = (internal_abi_Type *)_Var79.cap;
                        newLen = (internal_abi_Type *)_Var79.len;
                        paVar45 = _Var79.array;
                      }
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Function.Name.str = local_830;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Function.Name.len = iStack_828;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Function.Arguments.str =
                           local_820;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Function.Arguments.len =
                           local_818;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Id.str = pcStack_810;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Id.len = local_808;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Index = uStack_800;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Type.str = local_7f8;
                      paVar45[(int)((int)&newLen[-1].PtrToThis + 3)].Type.len = iStack_7f0;
                    }
                    key = local_e40 + 1;
                  }
                  val_22.len = (int)newLen;
                  val_22.array = (uint8 *)paVar45;
                  val_22.cap = (int)piVar49;
                  pvVar38 = runtime::runtime_convTslice(val_22);
                  v_05.data = pvVar38;
                  v_05.tab = (interface____itab *)
                             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls___Slice_type
                  ;
                  mVar83 = encoding/json::encoding_json_Marshal(v_05);
                  runtime::runtime_duffzero_00474386(&local_7e8.bucket);
                  local_788 = &DAT_010f6ffe;
                  local_780 = 9;
                  local_a58 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                              app_internal_web_service_chat_service_defaultBehaviorAuditAbility.
                              array;
                  local_d88 = (unsafe_Pointer)
                              app_internal_web_service_chat_service_defaultBehaviorAuditAbility.len;
                  local_d80 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                               *)app_internal_web_service_chat_service_defaultBehaviorAuditAbility.
                                 cap;
                    /* Unresolved local var: error cfgErr@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
                  local_740 = mVar83.~r0.array;
                  local_738 = mVar83.~r0.len;
                  local_730 = mVar83.~r0.cap;
                  runtime::runtime_duffzero_004742f8(local_208);
                  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
                  runtime::runtime_duffcopy_00474580(local_208,auStackY_1250 + 0x80);
                  runtime::runtime_duffcopy_00474580(local_408,local_208);
                  if (extraout_RAX == 0) {
                    if (local_290 == (unsafe_Pointer)0x0) {
                      local_d88 = (unsafe_Pointer)
                                  app_internal_web_service_chat_service_defaultBehaviorAuditAbility.
                                  len;
                      local_d80 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                                   *)app_internal_web_service_chat_service_defaultBehaviorAuditAbility
                                     .cap;
                      local_a58 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                                  app_internal_web_service_chat_service_defaultBehaviorAuditAbility.
                                  array;
                    }
                    else {
                      local_d88 = local_290;
                      local_d80 = local_288;
                      local_a58 = local_298;
                    }
                  }
                  dest = runtime::runtime_newobject
                                   (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                     ::
                                     _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                                     .Type);
                  runtime::runtime_duffcopy_004746de(dest,&local_788);
                  vVar26.data = local_d88;
                  vVar26.tab = local_a58;
                  _Var27.len = in_stack_ffffffffffffee48._0_8_;
                  _Var27.cap = in_stack_ffffffffffffee48._8_8_;
                  _Var27.array = local_d80;
                  mVar80 = (*((paStack0000000000000160->admManageApi).tab)->ReportAgentBehavior)
                                     ((paStack0000000000000160->admManageApi).data,vVar26,_Var27,
                                      in_stack_ffffffffffffee58,in_stack_ffffffffffffee68);
                  local_d90 = mVar80.~r1.tab;
                  local_a60 = mVar80.~r0;
                  local_b38 = runtime::runtime_newobject
                                        (&app/internal/web/service/chat_service/entity::
                                          app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct___Struct_type
                                          .Type);
                  dest_00 = *runtime::runtime_newobject
                                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                         ::
                                         _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                                         .Type);
                  runtime::runtime_duffcopy_004746de(dest_00,&local_788);
                  (local_b38->Payload).len = 1;
                  (local_b38->Payload).cap = 1;
                  (local_b38->Payload).array = dest_00;
                  if ((local_d90 == (error_itab *)0x0) &&
                     (local_a60 !=
                      (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
                       *)0x0)) {
                    pcVar43 = (local_a60->Data).Action.str;
                    (local_b38->Action).len = (local_a60->Data).Action.len;
                    (local_b38->Action).str = pcVar43;
                    pcVar43 = (local_a60->Data).Reason.str;
                    (local_b38->HitInfo).len = (local_a60->Data).Reason.len;
                    (local_b38->HitInfo).str = pcVar43;
                    iVar42 = (local_a60->Data).RiskType.cap;
                    psVar7 = (local_a60->Data).RiskType.array;
                    (local_b38->RiskType).len = (local_a60->Data).RiskType.len;
                    (local_b38->RiskType).cap = iVar42;
                    (local_b38->RiskType).array = psVar7;
                    local_b38->RiskLevel = (local_a60->Data).RiskLevelCode;
                  }
                  ctx_05.data = pvStack0000000000000170;
                  ctx_05.tab = prStack0000000000000168;
                  bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_05);
                  if (!bVar32) {
                    (**(code **)&prStack0000000000000168[0xb].hash)
                              (pvStack0000000000000170,"behavior_pre_tool",0x11,
                               &app/internal/web/service/chat_service/entity::
                                _app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct___Pointer_type
                               ,local_b38);
                  }
                  sVar73.len = local_f20;
                  sVar73.str = local_b58;
                  if ((((local_d90 == (error_itab *)0x0) &&
                       (local_a60 !=
                        (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
                         *)0x0)) && ((local_a60->Data).Action.len == 5)) &&
                     ((psVar3 = (sdword *)(local_a60->Data).Action.str, *psVar3 == 0x434f4c42 &&
                      ((char)psVar3[1] == 'K')))) {
                    /* Unresolved local var: string blockMsg@[???]
                       Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       replyBlock@[???] */
                    local_d98 = (local_a60->Data).Reason.len;
                    local_a68 = (local_a60->Data).Reason.str;
                    local_d20 = (local_a60->Data).ActionMsg.len;
                    local_9d0 = (uint8 *)(local_a60->Data).ActionMsg.str;
                    ctx_06.data = pvStack0000000000000170;
                    ctx_06.tab = prStack0000000000000168;
                    bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_06);
                    if (local_d20 != 0) {
                      local_a68 = (char *)local_9d0;
                      local_d98 = local_d20;
                    }
                    if (!bVar32) {
                      sVar69 = strconv::strconv_FormatInt(0,10);
                      pvVar38 = runtime::runtime_convTstring(sVar69);
                      (**(code **)&prStack0000000000000168[0xb].hash)
                                (pvStack0000000000000170,"status",6,&string___String_type,pvVar38);
                      val_17.len = local_f18;
                      val_17.str = local_b50;
                      pvVar38 = runtime::runtime_convTstring(val_17);
                      (**(code **)&prStack0000000000000168[0xb].hash)
                                (pvStack0000000000000170,"reply",5,&string___String_type,pvVar38);
                      val_18.len = local_d98;
                      val_18.str = local_a68;
                      pvVar38 = runtime::runtime_convTstring(val_18);
                      (**(code **)&prStack0000000000000168[0xb].hash)
                                (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar38
                                );
                      val_19.len = local_f10;
                      val_19.str = local_b48;
                      pvVar38 = runtime::runtime_convTstring(val_19);
                      (**(code **)&prStack0000000000000168[0xb].hash)
                                (pvStack0000000000000170,"reasoning_content",0x11,
                                 &string___String_type,pvVar38);
                      app_internal_web_service_chat_service___service__getCompletionTokens
                                (paStack0000000000000160);
                      val_20.len = local_e10;
                      val_20.str = local_ab8;
                      pvVar38 = runtime::runtime_convTstring(val_20);
                      (**(code **)&prStack0000000000000168[0xb].hash)
                                (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar38)
                      ;
                      c_73.data = pvStack0000000000000170;
                      c_73.tab = prStack0000000000000168;
                      local_9e0 = (go_uber_org_zap_SugaredLogger *)
                                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_73);
                      sVar58 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                                         (paStack0000000000000160);
                      local_980 = piVar56;
                      prStack_978 = prVar57;
                      prStack_978 = runtime::runtime_convTstring((string)sVar58);
                      local_980 = &string___String_type;
                      _Var95.len = 1;
                      _Var95.array = (interface___ *)&local_980;
                      _Var95.cap = 1;
                      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var95);
                    }
                    c_74.data = pvStack0000000000000170;
                    c_74.tab = prStack0000000000000168;
                    sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString
                                       (c_74);
                    if (sVar58.len == 0) {
                      local_e50 = 0;
                      local_e78 = 0;
                      local_ac0 = (uint8 *)0x0;
                    }
                    else {
                      c_75.data = pvStack0000000000000170;
                      c_75.tab = prStack0000000000000168;
                      sVar58 = app/internal/pkg/intid::
                               app_internal_pkg_intid_ParamMessageOuterString(c_75);
                      _Var76 = runtime::runtime_stringtoslicebyte(&local_c58,(string)sVar58);
                      bVar31 = encoding/json::encoding_json_Valid(_Var76);
                      if (bVar31) {
                        c_76.data = pvStack0000000000000170;
                        c_76.tab = prStack0000000000000168;
                        sVar58 = app/internal/pkg/intid::
                                 app_internal_pkg_intid_ParamMessageOuterString(c_76);
                        _Var76 = runtime::runtime_stringtoslicebyte
                                           ((runtime_tmpBuf *)0x0,(string)sVar58);
                        local_e50 = _Var76.cap;
                        local_e78 = _Var76.len;
                        local_ac0 = _Var76.array;
                      }
                      else {
                        local_e50 = 0;
                        local_e78 = 0;
                        local_ac0 = (uint8 *)0x0;
                      }
                    }
                    c_77.data = pvStack0000000000000170;
                    c_77.tab = prStack0000000000000168;
                    sVar58 = app/internal/pkg/intid::
                             app_internal_pkg_intid_ResponseDatasetsInfoString(c_77);
                    if (sVar58.len == 0) {
                      local_db8 = 0;
                      local_de0 = 0;
                      local_a88 = (uint8 *)0x0;
                    }
                    else {
                      c_78.data = pvStack0000000000000170;
                      c_78.tab = prStack0000000000000168;
                      sVar58 = app/internal/pkg/intid::
                               app_internal_pkg_intid_ResponseDatasetsInfoString(c_78);
                      _Var76 = runtime::runtime_stringtoslicebyte
                                         ((runtime_tmpBuf *)0x0,(string)sVar58);
                      local_db8 = _Var76.cap;
                      local_de0 = _Var76.len;
                      local_a88 = _Var76.array;
                    }
                    c_79.data = pvStack0000000000000170;
                    c_79.tab = prStack0000000000000168;
                    sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_79)
                    ;
                    local_d20 = sVar58.len;
                    local_9d0 = sVar58.str;
                    c_80.data = pvStack0000000000000170;
                    c_80.tab = prStack0000000000000168;
                    local_d28 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_80)
                    ;
                    c_81.data = pvStack0000000000000170;
                    c_81.tab = prStack0000000000000168;
                    local_d30 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt
                                          (c_81);
                    c_82.data = pvStack0000000000000170;
                    c_82.tab = prStack0000000000000168;
                    local_d38 = (error_itab *)
                                app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_82)
                    ;
                    c_83.data = pvStack0000000000000170;
                    c_83.tab = prStack0000000000000168;
                    local_d40 = (unsafe_Pointer)
                                app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt
                                          (c_83);
                    c_84.data = pvStack0000000000000170;
                    c_84.tab = prStack0000000000000168;
                    local_d48 = (unsafe_Pointer)
                                app/internal/pkg/intid::
                                app_internal_pkg_intid_PromptCacheHitTokensInt(c_84);
                    c_85.data = pvStack0000000000000170;
                    c_85.tab = prStack0000000000000168;
                    local_d50 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_85)
                    ;
                    c_86.data = pvStack0000000000000170;
                    c_86.tab = prStack0000000000000168;
                    local_d58 = app/internal/pkg/intid::
                                app_internal_pkg_intid_PromptCacheHitTokensInt(c_86);
                    runtime::runtime_duffzero_00474374(local_4c8);
                    local_478 = local_9d0;
                    local_470 = local_d20;
                    local_a30 = runtime::runtime_newobject
                                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                            ::
                                            _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices___Array_type
                                            .Type);
                    val_21.len = local_d98;
                    val_21.str = local_a68;
                    pvVar38 = runtime::runtime_convTstring(val_21);
                    (*local_a30)[0].Delta.Content.tab = (interface____itab *)&string___String_type;
                    local_d20 = (int)local_d38 + (int)local_d40;
                    local_d38 = (error_itab *)(local_d50 - local_d58);
                    (*local_a30)[0].Delta.Content.data = pvVar38;
                    (*local_a30)[0].FinishReason.len = 0xe;
                    (*local_a30)[0].FinishReason.str = "content_filter";
                    local_4a8 = local_a30;
                    local_4a0 = 1;
                    local_498 = 1;
                    local_458 = runtime::runtime_newobject
                                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                            ::
                                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                                            .Type);
                    local_458->PromptTokens = local_d28;
                    local_458->CompletionTokens = local_d30;
                    local_458->TotalTokens = local_d20;
                    local_458->PromptCacheHitTokens = (int)local_d48;
                    local_458->PromptCacheMissTokens = (int)local_d38;
                    local_450 = local_ac0;
                    local_448 = local_e78;
                    local_440 = local_e50;
                    local_438 = local_a88;
                    local_430 = local_de0;
                    local_428 = local_db8;
                    pvVar38 = runtime::runtime_convT
                                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                          ::
                                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                                          .Type,&local_4a8);
                    v_06.data = pvVar38;
                    v_06.tab = (interface____itab *)
                               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                ::
                                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                    ;
                    mVar83 = encoding/json::encoding_json_Marshal(v_06);
                    local_f28 = mVar83.~r0.cap;
                    local_f38 = mVar83.~r0.len;
                    local_b60 = mVar83.~r0.array;
                    if (local_fd0._6_1_ == '\0') goto LAB_00e0cc6d;
                    iVar52 = 0;
                    break;
                  }
                  cVar53 = '\0';
                }
              }
            }
            local_fd0._7_1_ = cVar53;
            local_db0 = local_db0 + 1;
          }
          else {
            sVar73 = sVar28;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???] */
          }
        }
        else {
          sVar73 = sVar29;
        }
      }
      else {
        sVar73 = sVar30;
      }
    }
    local_f20 = sVar73.len;
    local_b58 = sVar73.str;
    c.data = pvStack0000000000000170;
    c.tab = prStack0000000000000168;
    bVar32 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                       (c,(bool)*in_stack_00000120);
    if (((bVar32) && (local_f20 != 0)) &&
       (((*(int *)(local_ab0 + 0x50) != 7 ||
         (((psVar3 = *(sdword **)(local_ab0 + 0x48), *psVar3 != 0x7373656d ||
           ((short)psVar3[1] != 0x6761)) || (*(char *)((int)psVar3 + 6) != 'e')))) ||
        ((local_db0 & 3) == 0)))) {
                    /* Unresolved local var: bool isSensitive@[???]
                       Unresolved local var: bool isMask@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: []int bufferDataLenArr@[???]
                       Unresolved local var: string tmpAnswer@[???]
                       Unresolved local var: string maskData@[???]
                       Unresolved local var: error err@[???] */
      _Var75 = runtime::runtime_makeslice(&int___Int_type,local_da8,local_da8);
      local_9c8 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                   *)_Var75.array;
      iVar52 = 0;
      sVar70 = (string)ZEXT816(0);
                    /* Unresolved local var: int k@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Event * v@[???] */
      while( true ) {
        if (local_da8 <= iVar52) break;
        local_bb8 = local_a78[iVar52];
        local_fa0 = sVar70.len;
        local_ee0 = iVar52;
        local_ba0 = sVar70.str;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &responseTmp@[???] */
        local_9a8 = runtime::runtime_newobject
                              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                ::
                                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                                .Type);
        data_01.array = (local_bb8->Data).array;
        data_01.len = (local_bb8->Data).len;
        data_01.cap = (local_bb8->Data).cap;
        v_10.data = local_9a8;
        v_10.tab = (interface____itab *)
                   &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                    _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
        ;
        eVar65 = encoding/json::encoding_json_Unmarshal(data_01,v_10);
        if ((local_9a8->Choices).len == 0) {
          sVar70.len = local_fa0;
          sVar70.str = local_ba0;
        }
        else {
          paVar5 = (local_9a8->Choices).array;
          piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          paVar36 = local_9a8;
          if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e09fd5:
            a1_02 = (string)ZEXT816(0);
          }
          else {
            uVar2 = (piVar6->Type).Hash;
            psVar7 = (paVar5->Delta).Content.data;
            if (uVar2 == 0x778cdb8) {
              if (piVar6 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e09fd5;
              a1_02 = *psVar7;
            }
            else {
              if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type))
              goto LAB_00e09fd5;
              piVar47 = (int *)psVar7->str;
              iVar52 = psVar7->len;
              peVar34 = (error_itab *)0x0;
              a1_02 = (string)ZEXT816(0);
              local_d20 = iVar52;
              while( true ) {
                eVar65.data = (unsafe_Pointer)a1_02.len;
                eVar65.tab = peVar34;
                if (iVar52 <= (int)peVar34) break;
                piVar8 = (internal_abi_MapType *)*piVar47;
                if (piVar8 != (internal_abi_MapType *)0x0) {
                  uVar2 = (piVar8->Type).Hash;
                  prVar54 = (runtime_hmap *)piVar47[1];
                  local_d38 = peVar34;
                  local_a10 = piVar47;
                  if (uVar2 == 0x778cdb8) {
                    if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                      a1_02 = runtime::runtime_concatstring2
                                        ((runtime_tmpBuf *)0x0,a1_02,*(string *)prVar54);
                      peVar34 = local_d38;
                      paVar36 = local_9a8;
                      iVar52 = local_d20;
                      piVar47 = local_a10;
                    }
                  }
                  else if (uVar2 == 0x38a195a4) {
                    if (piVar8 == &map_string_interface______Map_type) {
                      local_ea8 = (unsafe_Pointer)a1_02.len;
                      local_af0 = a1_02.str;
                      runtime::runtime_duffzero_0047438b(&local_808);
                      runtime::runtime_mapiterinit
                                (&map_string_interface______Map_type,prVar54,&local_7e8);
                      pvVar38 = local_ea8;
                      puVar48 = (uint8 *)local_af0;
                      while (a1_02.len = (int)pvVar38, a1_02.str = (char *)puVar48,
                            local_7e8.key != (unsafe_Pointer)0x0) {
                        piVar49 = *(internal_abi_Type **)local_7e8.elem;
                        if (piVar49 == (internal_abi_Type *)0x0) {
                          sVar72.len = (int)pvVar38;
                          sVar72.str = (char *)puVar48;
                        }
                        else if ((piVar49->Hash == 0x778cdb8) && (piVar49 == &string___String_type))
                        {
                          a0_17.len = (int)pvVar38;
                          a0_17.str = (char *)puVar48;
                          sVar72 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_17,
                                              **(string **)((int)local_7e8.elem + 8));
                        }
                        else {
                          sVar72.len = (int)pvVar38;
                          sVar72.str = (char *)puVar48;
                        }
                        local_d40 = (unsafe_Pointer)sVar72.len;
                        local_9d0 = (uint8 *)sVar72.str;
                        runtime::runtime_mapiternext(&local_7e8);
                        pvVar38 = local_d40;
                        puVar48 = local_9d0;
                      }
                      peVar34 = local_d38;
                      paVar36 = local_9a8;
                      iVar52 = local_d20;
                      piVar47 = local_a10;
                    }
                  }
                }
                piVar47 = piVar47 + 2;
                peVar34 = (error_itab *)((int)&peVar34->inter + 1);
              }
            }
          }
          if ((paVar36->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex(0,eVar65.data,0);
          }
          sVar69 = runtime::runtime_concatstring2
                             (&local_c78,(((paVar36->Choices).array)->Delta).ReasoningContent,a1_02)
          ;
          pcVar43 = (char *)runtime::runtime_countrunes(sVar69);
          (&(local_9c8->Function).Name.str)[local_ee0] = pcVar43;
          if ((local_9a8->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex();
          }
          paVar5 = (local_9a8->Choices).array;
          piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          paVar36 = local_9a8;
          if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e0b89e:
            a2 = (string)ZEXT816(0);
          }
          else {
            uVar2 = (piVar6->Type).Hash;
            psVar7 = (paVar5->Delta).Content.data;
            if (uVar2 == 0x778cdb8) {
              if (piVar6 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0b89e;
              a2 = *psVar7;
            }
            else {
              if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type))
              goto LAB_00e0b89e;
              piVar47 = (int *)psVar7->str;
              iVar52 = psVar7->len;
              peVar34 = (error_itab *)0x0;
              a2 = (string)ZEXT816(0);
              local_d20 = iVar52;
              while( true ) {
                if (iVar52 <= (int)peVar34) break;
                piVar8 = (internal_abi_MapType *)*piVar47;
                if (piVar8 != (internal_abi_MapType *)0x0) {
                  uVar2 = (piVar8->Type).Hash;
                  prVar54 = (runtime_hmap *)piVar47[1];
                  local_d38 = peVar34;
                  local_a10 = piVar47;
                  if (uVar2 == 0x778cdb8) {
                    if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                      a2 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a2,*(string *)prVar54);
                      peVar34 = local_d38;
                      paVar36 = local_9a8;
                      iVar52 = local_d20;
                      piVar47 = local_a10;
                    }
                  }
                  else if (uVar2 == 0x38a195a4) {
                    piVar55 = &map_string_interface______Map_type;
                    if (piVar8 == &map_string_interface______Map_type) {
                      local_eb0 = (unsafe_Pointer)a2.len;
                      local_af8 = a2.str;
                      runtime::runtime_duffzero_0047438b(&local_808);
                      runtime::runtime_mapiterinit(piVar55,prVar54,&local_7e8);
                      pvVar38 = local_eb0;
                      puVar48 = (uint8 *)local_af8;
                      while (a2.len = (int)pvVar38, a2.str = (char *)puVar48,
                            local_7e8.key != (unsafe_Pointer)0x0) {
                        piVar49 = *(internal_abi_Type **)local_7e8.elem;
                        if (piVar49 == (internal_abi_Type *)0x0) {
                          sVar71.len = (int)pvVar38;
                          sVar71.str = (char *)puVar48;
                        }
                        else if ((piVar49->Hash == 0x778cdb8) && (piVar49 == &string___String_type))
                        {
                          a0_16.len = (int)pvVar38;
                          a0_16.str = (char *)puVar48;
                          sVar71 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_16,
                                              **(string **)((int)local_7e8.elem + 8));
                        }
                        else {
                          sVar71.len = (int)pvVar38;
                          sVar71.str = (char *)puVar48;
                        }
                        local_d40 = (unsafe_Pointer)sVar71.len;
                        local_9d0 = (uint8 *)sVar71.str;
                        runtime::runtime_mapiternext(&local_7e8);
                        pvVar38 = local_d40;
                        puVar48 = local_9d0;
                      }
                      peVar34 = local_d38;
                      paVar36 = local_9a8;
                      iVar52 = local_d20;
                      piVar47 = local_a10;
                    }
                  }
                }
                piVar47 = piVar47 + 2;
                peVar34 = (error_itab *)((int)&peVar34->inter + 1);
              }
            }
          }
          if ((paVar36->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex();
          }
          a0_15.len = local_fa0;
          a0_15.str = local_ba0;
          sVar70 = runtime::runtime_concatstring3
                             ((runtime_tmpBuf *)0x0,a0_15,
                              (((paVar36->Choices).array)->Delta).ReasoningContent,a2);
        }
        iVar52 = local_ee0 + 1;
                    /* Unresolved local var: int tmpSum@[???]
                       Unresolved local var: int v@[???] */
      }
      mVar84 = app_internal_web_service_chat_service___service__processSensitiveAnswerNewForStream
                         (paStack0000000000000160);
      if (mVar84._32_8_ != 0) {
        ctx_04.data = pvStack0000000000000170;
        ctx_04.tab = prStack0000000000000168;
        local_e08 = extraout_R9;
        bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_04);
        if (!bVar32) {
          sVar69 = strconv::strconv_FormatInt(local_e08,10);
          pvVar38 = runtime::runtime_convTstring(sVar69);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"status",6,&string___String_type,pvVar38);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1148);
          val_13.len = local_f18;
          val_13.str = local_b50;
          pvVar38 = runtime::runtime_convTstring(val_13);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"reply",5,&string___String_type,pvVar38);
          val_14.len = local_f48;
          val_14.str = local_b70;
          pvVar38 = runtime::runtime_convTstring(val_14);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar38);
          val_15.len = local_f10;
          val_15.str = local_b48;
          pvVar38 = runtime::runtime_convTstring(val_15);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"reasoning_content",0x11,&string___String_type,pvVar38)
          ;
          val_16.len = local_e10;
          val_16.str = local_ab8;
          pvVar38 = runtime::runtime_convTstring(val_16);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar38);
          c_71.data = pvStack0000000000000170;
          c_71.tab = prStack0000000000000168;
          local_9e0 = (go_uber_org_zap_SugaredLogger *)
                      app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_71);
          sVar58 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                             (paStack0000000000000160);
          local_980 = piVar56;
          prStack_978 = prVar57;
          prStack_978 = runtime::runtime_convTstring((string)sVar58);
          local_980 = &string___String_type;
          _Var93.len = 1;
          _Var93.array = (interface___ *)&local_980;
          _Var93.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var93);
        }
        return;
      }
      if (mVar84.~r0 != false) {
                    /* Unresolved local var: string randomSensitiveAnswerReply@[???]
                       Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       replySensitive@[???] */
        sVar58 = app/internal/web/repository/api_repo/sensitive_word_repo::
                 app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                           ();
        local_f08 = sVar58.len;
        local_b40 = sVar58.str;
        ctx_03.data = pvStack0000000000000170;
        ctx_03.tab = prStack0000000000000168;
        bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_03);
        if (!bVar32) {
          sVar69 = strconv::strconv_FormatInt(0,10);
          pvVar38 = runtime::runtime_convTstring(sVar69);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"status",6,&string___String_type,pvVar38);
          val_09.len = local_f18;
          val_09.str = local_b50;
          pvVar38 = runtime::runtime_convTstring(val_09);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"reply",5,&string___String_type,pvVar38);
          a1_06.len = local_f08;
          a1_06.str = (char *)local_b40;
          a0_09.len = local_f48;
          a0_09.str = local_b70;
          sVar69 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_09,a1_06);
          pvVar38 = runtime::runtime_convTstring(sVar69);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar38);
          val_10.len = local_f10;
          val_10.str = local_b48;
          pvVar38 = runtime::runtime_convTstring(val_10);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"reasoning_content",0x11,&string___String_type,pvVar38)
          ;
          app_internal_web_service_chat_service___service__getCompletionTokens
                    (paStack0000000000000160);
          val_11.len = local_e10;
          val_11.str = local_ab8;
          pvVar38 = runtime::runtime_convTstring(val_11);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar38);
          c_57.data = pvStack0000000000000170;
          c_57.tab = prStack0000000000000168;
          local_9e0 = (go_uber_org_zap_SugaredLogger *)
                      app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_57);
          sVar58 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                             (paStack0000000000000160);
          local_980 = piVar56;
          prStack_978 = prVar57;
          prStack_978 = runtime::runtime_convTstring((string)sVar58);
          local_980 = &string___String_type;
          _Var92.len = 1;
          _Var92.array = (interface___ *)&local_980;
          _Var92.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var92);
        }
        c_58.data = pvStack0000000000000170;
        c_58.tab = prStack0000000000000168;
        sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_58);
        if (sVar58.len == 0) {
          local_e58 = 0;
          local_e80 = 0;
          local_ac8 = (uint8 *)0x0;
        }
        else {
          c_59.data = pvStack0000000000000170;
          c_59.tab = prStack0000000000000168;
          sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_59);
          _Var76 = runtime::runtime_stringtoslicebyte(&local_c98,(string)sVar58);
          bVar31 = encoding/json::encoding_json_Valid(_Var76);
          if (bVar31) {
            c_60.data = pvStack0000000000000170;
            c_60.tab = prStack0000000000000168;
            sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_60);
            _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
            local_e58 = _Var76.cap;
            local_e80 = _Var76.len;
            local_ac8 = _Var76.array;
          }
          else {
            local_e58 = 0;
            local_e80 = 0;
            local_ac8 = (uint8 *)0x0;
          }
        }
        c_61.data = pvStack0000000000000170;
        c_61.tab = prStack0000000000000168;
        sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_61);
        if (sVar58.len == 0) {
          local_dc0 = 0;
          local_de8 = 0;
          local_a90 = (uint8 *)0x0;
        }
        else {
          c_62.data = pvStack0000000000000170;
          c_62.tab = prStack0000000000000168;
          sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_62);
          _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
          local_dc0 = _Var76.cap;
          local_de8 = _Var76.len;
          local_a90 = _Var76.array;
        }
        c_63.data = pvStack0000000000000170;
        c_63.tab = prStack0000000000000168;
        sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_63);
        local_d20 = sVar58.len;
        local_9d0 = sVar58.str;
        c_64.data = pvStack0000000000000170;
        c_64.tab = prStack0000000000000168;
        local_d28 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_64);
        c_65.data = pvStack0000000000000170;
        c_65.tab = prStack0000000000000168;
        local_d30 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_65);
        c_66.data = pvStack0000000000000170;
        c_66.tab = prStack0000000000000168;
        local_d38 = (error_itab *)
                    app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_66);
        c_67.data = pvStack0000000000000170;
        c_67.tab = prStack0000000000000168;
        local_d40 = (unsafe_Pointer)
                    app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_67);
        c_68.data = pvStack0000000000000170;
        c_68.tab = prStack0000000000000168;
        local_d48 = (unsafe_Pointer)
                    app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_68);
        c_69.data = pvStack0000000000000170;
        c_69.tab = prStack0000000000000168;
        local_d50 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_69);
        c_70.data = pvStack0000000000000170;
        c_70.tab = prStack0000000000000168;
        local_d58 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_70);
        runtime::runtime_duffzero_00474374(local_568);
        local_518 = local_9d0;
        local_510 = local_d20;
        local_a00 = runtime::runtime_newobject
                              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                ::
                                _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices___Array_type
                                .Type);
        val_12.len = local_f08;
        val_12.str = (char *)local_b40;
        pvVar38 = runtime::runtime_convTstring(val_12);
        (*local_a00)[0].Delta.Content.tab = (interface____itab *)&string___String_type;
        local_d20 = (int)local_d38 + (int)local_d40;
        local_d38 = (error_itab *)(local_d50 - local_d58);
        (*local_a00)[0].Delta.Content.data = pvVar38;
        (*local_a00)[0].FinishReason.len = 0xe;
        (*local_a00)[0].FinishReason.str = "content_filter";
        local_548 = local_a00;
        local_540 = 1;
        local_538 = 1;
        local_4f8 = runtime::runtime_newobject
                              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                ::
                                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                                .Type);
        local_4f8->PromptTokens = local_d28;
        local_4f8->CompletionTokens = local_d30;
        local_4f8->TotalTokens = local_d20;
        local_4f8->PromptCacheHitTokens = (int)local_d48;
        local_4f8->PromptCacheMissTokens = (int)local_d38;
        local_4f0 = local_ac8;
        local_4e8 = local_e80;
        local_4e0 = local_e58;
        local_4d8 = local_a90;
        local_4d0 = local_de8;
        local_4c8[0] = local_dc0;
        pvVar38 = runtime::runtime_convT
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                              .Type,&local_548);
        v_03.data = pvVar38;
        v_03.tab = (interface____itab *)
                   &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
        ;
        mVar83 = encoding/json::encoding_json_Marshal(v_03);
        local_f30 = mVar83.~r0.cap;
        local_f40 = mVar83.~r0.len;
        local_b68 = mVar83.~r0.array;
        if (local_fd0._6_1_ == '\0') goto LAB_00e0a907;
        iVar52 = 0;
        goto LAB_00e0ab20;
      }
      if (mVar84.~r2.str._6_1_ != '\0') {
        local_fb8 = (char *)0x0;
        for (iVar52 = 0; iVar52 < local_da8; iVar52 = iVar52 + 1) {
          local_fb8 = local_fb8 + (int)(&(local_9c8->Function).Name.str)[iVar52];
        }
        local_ef0 = mVar84.~r3._6_8_;
        local_b28 = mVar84._16_8_;
        pcVar43 = (char *)runtime::runtime_countrunes(mVar84._16_16_);
        if (pcVar43 == local_fb8) {
                    /* Unresolved local var: int startIdx@[???]
                       Unresolved local var: []int32 tmpArr@[???] */
          s_02.len = local_ef0;
          s_02.str = local_b28;
          _Var78 = runtime::runtime_stringtoslicerune(&local_c38,s_02);
          local_fa8 = _Var78.cap;
          local_fb0 = _Var78.len;
          local_ba8 = _Var78.array;
                    /* Unresolved local var: int k@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &responseTmp@[???]
                       Unresolved local var: []uint8 tmpData@[???]
                       Unresolved local var: error errTmp@[???] */
          iVar52 = 0;
          uVar51 = 0;
          while (iVar52 < local_da8) {
            local_f58 = uVar51;
            local_ee8 = iVar52;
            local_9b0 = runtime::runtime_newobject
                                  (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                    ::
                                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                                    .Type);
            paVar4 = local_a78[local_ee8];
            data_02.array = (paVar4->Data).array;
            data_02.len = (paVar4->Data).len;
            data_02.cap = (paVar4->Data).cap;
            v_11.data = local_9b0;
            v_11.tab = (interface____itab *)
                       &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
            ;
            encoding/json::encoding_json_Unmarshal(data_02,v_11);
            if ((local_9b0->Choices).len == 0) {
              bVar32 = false;
            }
            else {
              paVar5 = (local_9b0->Choices).array;
              piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              paVar36 = local_9b0;
              if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e0ad56:
                a1_01 = (string)ZEXT816(0);
              }
              else {
                uVar2 = (piVar6->Type).Hash;
                psVar7 = (paVar5->Delta).Content.data;
                if (uVar2 == 0x778cdb8) {
                  if (piVar6 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0ad56;
                  a1_01 = *psVar7;
                }
                else {
                  if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type))
                  goto LAB_00e0ad56;
                  paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                             *)psVar7->str;
                  iVar52 = psVar7->len;
                  peVar34 = (error_itab *)0x0;
                  a1_01 = (string)ZEXT816(0);
                  local_d20 = iVar52;
                  while( true ) {
                    if (iVar52 <= (int)peVar34) break;
                    piVar8 = (internal_abi_MapType *)(paVar45->Function).Name.str;
                    if (piVar8 != (internal_abi_MapType *)0x0) {
                      uVar2 = (piVar8->Type).Hash;
                      prVar54 = (runtime_hmap *)(paVar45->Function).Name.len;
                      local_d38 = peVar34;
                      local_9c8 = paVar45;
                      if (uVar2 == 0x778cdb8) {
                        if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                          a1_01 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a1_01,*(string *)prVar54);
                          peVar34 = local_d38;
                          iVar52 = local_d20;
                          paVar36 = local_9b0;
                          paVar45 = local_9c8;
                        }
                      }
                      else if (uVar2 == 0x38a195a4) {
                        if (piVar8 == &map_string_interface______Map_type) {
                          local_eb8 = (unsafe_Pointer)a1_01.len;
                          local_b00 = a1_01.str;
                          runtime::runtime_duffzero_0047438b(&local_808);
                          runtime::runtime_mapiterinit
                                    (&map_string_interface______Map_type,prVar54,&local_7e8);
                          pvVar38 = local_eb8;
                          puVar48 = (uint8 *)local_b00;
                          while (a1_01.len = (int)pvVar38, a1_01.str = (char *)puVar48,
                                local_7e8.key != (unsafe_Pointer)0x0) {
                            piVar49 = *(internal_abi_Type **)local_7e8.elem;
                            if (piVar49 == (internal_abi_Type *)0x0) {
                              sVar68.len = (int)pvVar38;
                              sVar68.str = (char *)puVar48;
                            }
                            else if ((piVar49->Hash == 0x778cdb8) &&
                                    (piVar49 == &string___String_type)) {
                              a0_14.len = (int)pvVar38;
                              a0_14.str = (char *)puVar48;
                              sVar68 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,a0_14,
                                                  **(string **)((int)local_7e8.elem + 8));
                            }
                            else {
                              sVar68.len = (int)pvVar38;
                              sVar68.str = (char *)puVar48;
                            }
                            local_d40 = (unsafe_Pointer)sVar68.len;
                            local_9d0 = (uint8 *)sVar68.str;
                            runtime::runtime_mapiternext(&local_7e8);
                            pvVar38 = local_d40;
                            puVar48 = local_9d0;
                          }
                          peVar34 = local_d38;
                          iVar52 = local_d20;
                          paVar36 = local_9b0;
                          paVar45 = local_9c8;
                        }
                      }
                    }
                    paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                               *)&(paVar45->Function).Arguments;
                    peVar34 = (error_itab *)((int)&peVar34->inter + 1);
                  }
                }
              }
              if ((paVar36->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(0,paVar36,0);
              }
              sVar69 = runtime::runtime_concatstring2
                                 (&local_cb8,(((paVar36->Choices).array)->Delta).ReasoningContent,
                                  a1_01);
              iVar42 = runtime::runtime_countrunes(sVar69);
              bVar32 = (int)(local_f58 + iVar42) <= local_fb0;
            }
            if (bVar32) {
              if ((local_9b0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(0,local_9b0,0);
              }
              paVar5 = (local_9b0->Choices).array;
              iVar52 = (paVar5->Delta).ReasoningContent.len;
              if (iVar52 == 0) {
                piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
                if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e0ae0a:
                  s_01 = (string)ZEXT816(0);
                }
                else {
                  uVar2 = (piVar6->Type).Hash;
                  psVar7 = (paVar5->Delta).Content.data;
                  if (uVar2 == 0x778cdb8) {
                    if (piVar6 != (internal_abi_SliceType *)&string___String_type)
                    goto LAB_00e0ae0a;
                    s_01 = *psVar7;
                  }
                  else {
                    if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type))
                    goto LAB_00e0ae0a;
                    paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                               *)psVar7->str;
                    iVar52 = psVar7->len;
                    peVar34 = (error_itab *)0x0;
                    s_01 = (string)ZEXT816(0);
                    local_d20 = iVar52;
                    while( true ) {
                      if (iVar52 <= (int)peVar34) break;
                      piVar8 = (internal_abi_MapType *)(paVar45->Function).Name.str;
                      if (piVar8 != (internal_abi_MapType *)0x0) {
                        uVar2 = (piVar8->Type).Hash;
                        prVar54 = (runtime_hmap *)(paVar45->Function).Name.len;
                        local_d38 = peVar34;
                        local_9c8 = paVar45;
                        if (uVar2 == 0x778cdb8) {
                          if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                            s_01 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,s_01,*(string *)prVar54);
                            peVar34 = local_d38;
                            iVar52 = local_d20;
                            paVar45 = local_9c8;
                          }
                        }
                        else if (uVar2 == 0x38a195a4) {
                          if (piVar8 == &map_string_interface______Map_type) {
                            local_ec0 = (unsafe_Pointer)s_01.len;
                            local_b08 = s_01.str;
                            runtime::runtime_duffzero_0047438b(&local_808);
                            runtime::runtime_mapiterinit
                                      (&map_string_interface______Map_type,prVar54,&local_7e8);
                            pvVar38 = local_ec0;
                            puVar48 = (uint8 *)local_b08;
                            while (s_01.len = (int)pvVar38, s_01.str = (char *)puVar48,
                                  local_7e8.key != (unsafe_Pointer)0x0) {
                              piVar49 = *(internal_abi_Type **)local_7e8.elem;
                              if (piVar49 == (internal_abi_Type *)0x0) {
                                sVar67.len = (int)pvVar38;
                                sVar67.str = (char *)puVar48;
                              }
                              else if ((piVar49->Hash == 0x778cdb8) &&
                                      (piVar49 == &string___String_type)) {
                                a0_13.len = (int)pvVar38;
                                a0_13.str = (char *)puVar48;
                                sVar67 = runtime::runtime_concatstring2
                                                   ((runtime_tmpBuf *)0x0,a0_13,
                                                    **(string **)((int)local_7e8.elem + 8));
                              }
                              else {
                                sVar67.len = (int)pvVar38;
                                sVar67.str = (char *)puVar48;
                              }
                              local_d40 = (unsafe_Pointer)sVar67.len;
                              local_9d0 = (uint8 *)sVar67.str;
                              runtime::runtime_mapiternext(&local_7e8);
                              pvVar38 = local_d40;
                              puVar48 = local_9d0;
                            }
                            peVar34 = local_d38;
                            iVar52 = local_d20;
                            paVar45 = local_9c8;
                          }
                        }
                      }
                      paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                                 *)&(paVar45->Function).Arguments;
                      peVar34 = (error_itab *)((int)&peVar34->inter + 1);
                    }
                  }
                }
                iVar42 = runtime::runtime_countrunes(s_01);
                if (local_fa8 < local_f58 + iVar42) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicSliceAcap();
                }
                if (local_f58 + iVar42 < local_f58) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicSliceB(local_f58);
                }
                a.len = iVar42;
                a.array = (int32 *)((local_f58 << 2 & (int)-(local_fa8 - local_f58) >> 0x3f) +
                                   (int)local_ba8);
                a.cap = local_fa8 - local_f58;
                sVar69 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,a);
                pvVar38 = runtime::runtime_convTstring(sVar69);
                if ((local_9b0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicIndex();
                }
                paVar5 = (local_9b0->Choices).array;
                (paVar5->Delta).Content.tab = (interface____itab *)&string___String_type;
                (paVar5->Delta).Content.data = pvVar38;
                if ((local_9b0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicIndex();
                }
                paVar5 = (local_9b0->Choices).array;
                piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
                if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e0b0c3:
                  s_00 = (string)ZEXT816(0);
                }
                else {
                  uVar2 = (piVar6->Type).Hash;
                  psVar7 = (paVar5->Delta).Content.data;
                  if (uVar2 == 0x778cdb8) {
                    if (piVar6 != (internal_abi_SliceType *)&string___String_type)
                    goto LAB_00e0b0c3;
                    s_00 = *psVar7;
                  }
                  else {
                    if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type))
                    goto LAB_00e0b0c3;
                    paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                               *)psVar7->str;
                    iVar52 = psVar7->len;
                    peVar34 = (error_itab *)0x0;
                    s_00 = (string)ZEXT816(0);
                    local_d20 = iVar52;
                    while( true ) {
                      if (iVar52 <= (int)peVar34) break;
                      piVar8 = (internal_abi_MapType *)(paVar45->Function).Name.str;
                      if (piVar8 != (internal_abi_MapType *)0x0) {
                        uVar2 = (piVar8->Type).Hash;
                        prVar54 = (runtime_hmap *)(paVar45->Function).Name.len;
                        local_d38 = peVar34;
                        local_9c8 = paVar45;
                        if (uVar2 == 0x778cdb8) {
                          if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                            s_00 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,s_00,*(string *)prVar54);
                            peVar34 = local_d38;
                            iVar52 = local_d20;
                            paVar45 = local_9c8;
                          }
                        }
                        else if (uVar2 == 0x38a195a4) {
                          piVar55 = &map_string_interface______Map_type;
                          if (piVar8 == &map_string_interface______Map_type) {
                            local_ec8 = (unsafe_Pointer)s_00.len;
                            local_b10 = s_00.str;
                            runtime::runtime_duffzero_0047438b(&local_808);
                            runtime::runtime_mapiterinit(piVar55,prVar54,&local_7e8);
                            pvVar38 = local_ec8;
                            puVar48 = (uint8 *)local_b10;
                            while (s_00.len = (int)pvVar38, s_00.str = (char *)puVar48,
                                  local_7e8.key != (unsafe_Pointer)0x0) {
                              piVar49 = *(internal_abi_Type **)local_7e8.elem;
                              if (piVar49 == (internal_abi_Type *)0x0) {
                                sVar66.len = (int)pvVar38;
                                sVar66.str = (char *)puVar48;
                              }
                              else if ((piVar49->Hash == 0x778cdb8) &&
                                      (piVar49 == &string___String_type)) {
                                a0_12.len = (int)pvVar38;
                                a0_12.str = (char *)puVar48;
                                sVar66 = runtime::runtime_concatstring2
                                                   ((runtime_tmpBuf *)0x0,a0_12,
                                                    **(string **)((int)local_7e8.elem + 8));
                              }
                              else {
                                sVar66.len = (int)pvVar38;
                                sVar66.str = (char *)puVar48;
                              }
                              local_d40 = (unsafe_Pointer)sVar66.len;
                              local_9d0 = (uint8 *)sVar66.str;
                              runtime::runtime_mapiternext(&local_7e8);
                              pvVar38 = local_d40;
                              puVar48 = local_9d0;
                            }
                            peVar34 = local_d38;
                            iVar52 = local_d20;
                            paVar45 = local_9c8;
                          }
                        }
                      }
                      paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                                 *)&(paVar45->Function).Arguments;
                      peVar34 = (error_itab *)((int)&peVar34->inter + 1);
                    }
                  }
                }
                iVar42 = runtime::runtime_countrunes(s_00);
                local_f58 = local_f58 + iVar42;
              }
              else {
                s.len = iVar52;
                s.str = (paVar5->Delta).ReasoningContent.str;
                iVar42 = runtime::runtime_countrunes(s);
                if (local_fa8 < local_f58 + iVar42) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicSliceAcap();
                }
                if (local_f58 + iVar42 < local_f58) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicSliceB(local_f58);
                }
                _Var78.len = iVar42;
                _Var78.array = (int32 *)((local_f58 << 2 & (int)-(local_fa8 - local_f58) >> 0x3f) +
                                        (int)local_ba8);
                _Var78.cap = local_fa8 - local_f58;
                sVar69 = runtime::runtime_slicerunetostring((runtime_tmpBuf *)0x0,_Var78);
                if ((local_9b0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicIndex(0,sVar69.len,0);
                }
                (((local_9b0->Choices).array)->Delta).ReasoningContent = sVar69;
                if ((local_9b0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicIndex(0,sVar69.len,0);
                }
                iVar42 = runtime::runtime_countrunes
                                   ((((local_9b0->Choices).array)->Delta).ReasoningContent);
                local_f58 = local_f58 + iVar42;
              }
            }
            pvVar38 = runtime::runtime_convT
                                (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                  ::
                                  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                                  .Type,local_9b0);
            v_04.data = pvVar38;
            v_04.tab = (interface____itab *)
                       &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
            ;
            mVar83 = encoding/json::encoding_json_Marshal(v_04);
            if (mVar83.~r1.tab == (error_itab *)0x0) {
              paVar4 = local_a78[local_ee8];
              (paVar4->Data).len = mVar83.~r0.len;
              (paVar4->Data).cap = mVar83.~r0.cap;
              (paVar4->Data).array = mVar83.~r0.array;
            }
            uVar51 = local_f58;
            iVar52 = local_ee8 + 1;
          }
        }
      }
    }
    if (((*(int *)(local_ab0 + 0x50) == 3) && (**(short **)(local_ab0 + 0x48) == 0x6e65)) &&
       ((char)(*(short **)(local_ab0 + 0x48))[1] == 'd')) {
      ctx.data = pvStack0000000000000170;
      ctx.tab = prStack0000000000000168;
      bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
      if (!bVar32) {
        app_internal_web_service_chat_service___service__getCompletionTokens
                  (paStack0000000000000160);
      }
      iVar52 = 0;
      sVar61.len = local_e10;
      sVar61.str = local_ab8;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Event * buffer@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???]
                       Unresolved local var: []uint8 tmp@[???] */
      goto LAB_00e08b5f;
    }
    mVar82 = app_internal_web_service_chat_service___service__appendBufferData
                       (paStack0000000000000160);
    iVar52 = mVar82.~r0.cap;
    iVar50 = mVar82.~r0.len;
    ppaVar35 = mVar82.~r0.array;
    if (mVar82.~r1.tab != (runtime_itab *)0x0) {
      ctx_00.data = pvStack0000000000000170;
      ctx_00.tab = prStack0000000000000168;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: []uint8 tmp@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       response@[???] */
      bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00);
      if (!bVar32) {
        app_internal_web_service_chat_service___service__getCompletionTokens
                  (paStack0000000000000160);
      }
      c_12.data = pvStack0000000000000170;
      c_12.tab = prStack0000000000000168;
      sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_12);
      if (sVar58.len == 0) {
        local_e68 = 0;
        local_e90 = 0;
        local_ad8 = (uint8 *)0x0;
      }
      else {
        c_13.data = pvStack0000000000000170;
        c_13.tab = prStack0000000000000168;
        sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_13);
        _Var76 = runtime::runtime_stringtoslicebyte(&local_cf8,(string)sVar58);
        bVar31 = encoding/json::encoding_json_Valid(_Var76);
        if (bVar31) {
          c_14.data = pvStack0000000000000170;
          c_14.tab = prStack0000000000000168;
          sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_14);
          _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
          local_e68 = _Var76.cap;
          local_e90 = _Var76.len;
          local_ad8 = _Var76.array;
        }
        else {
          local_e68 = 0;
          local_e90 = 0;
          local_ad8 = (uint8 *)0x0;
        }
      }
      c_15.data = pvStack0000000000000170;
      c_15.tab = prStack0000000000000168;
      sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_15);
      if (sVar58.len == 0) {
        local_dd0 = 0;
        local_df8 = 0;
        local_aa0 = (uint8 *)0x0;
      }
      else {
        c_16.data = pvStack0000000000000170;
        c_16.tab = prStack0000000000000168;
        sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_16);
        _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
        local_dd0 = _Var76.cap;
        local_df8 = _Var76.len;
        local_aa0 = _Var76.array;
      }
      c_17.data = pvStack0000000000000170;
      c_17.tab = prStack0000000000000168;
      local_d20 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_17);
      c_18.data = pvStack0000000000000170;
      c_18.tab = prStack0000000000000168;
      sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_18);
      local_d28 = sVar58.len;
      local_9d0 = sVar58.str;
      c_19.data = pvStack0000000000000170;
      c_19.tab = prStack0000000000000168;
      sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_19);
      local_d30 = sVar58.len;
      local_9d8 = sVar58.str;
      c_20.data = pvStack0000000000000170;
      c_20.tab = prStack0000000000000168;
      local_d38 = (error_itab *)app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_20)
      ;
      c_21.data = pvStack0000000000000170;
      c_21.tab = prStack0000000000000168;
      local_d40 = (unsafe_Pointer)
                  app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_21);
      c_22.data = pvStack0000000000000170;
      c_22.tab = prStack0000000000000168;
      local_d48 = (unsafe_Pointer)
                  app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_22);
      c_23.data = pvStack0000000000000170;
      c_23.tab = prStack0000000000000168;
      local_d50 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_23);
      c_24.data = pvStack0000000000000170;
      c_24.tab = prStack0000000000000168;
      local_d58 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_24);
      c_25.data = pvStack0000000000000170;
      c_25.tab = prStack0000000000000168;
      local_d60 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_25);
      c_26.data = pvStack0000000000000170;
      c_26.tab = prStack0000000000000168;
      iVar52 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_26);
      local_d48 = (unsafe_Pointer)((int)local_d48 + local_d50);
      local_d50 = local_d60 - iVar52;
      runtime::runtime_duffzero_00474374(local_6a8);
      local_670 = local_d20;
      local_668 = local_9d0;
      local_660 = local_d28;
      local_658 = local_9d8;
      local_650 = local_d30;
      local_688 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices___Array_type
                              .Type);
      (*local_688)[0].Delta.Content.tab = (interface____itab *)&string___String_type;
      (*local_688)[0].Delta.Content.data = &::gostr_HAN_;
      local_680 = 1;
      local_678 = 1;
      local_638 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                              .Type);
      local_638->PromptTokens = (int)local_d38;
      local_638->CompletionTokens = (int)local_d40;
      local_638->TotalTokens = (int)local_d48;
      local_638->PromptCacheHitTokens = local_d58;
      local_638->PromptCacheMissTokens = local_d50;
      local_630 = local_ad8;
      local_628 = local_e90;
      local_620 = local_e68;
      local_618 = local_aa0;
      local_610 = local_df8;
      local_608[0] = local_dd0;
      a1_04.len = 0x2d;
      a1_04.str = s__01125680;
      a0_00.len = local_f48;
      a0_00.str = local_b70;
      sVar69 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,a1_04);
      local_f48 = sVar69.len;
      local_b70 = sVar69.str;
      pvVar38 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                            .Type,&local_688);
      v_00.data = pvVar38;
      v_00.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
      ;
      mVar83 = encoding/json::encoding_json_Marshal(v_00);
      local_f70 = mVar83.~r0.cap;
      local_f90 = mVar83.~r0.len;
      local_b90 = mVar83.~r0.array;
      paVar40 = runtime::runtime_newobject
                          (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
      (paVar40->Data).len = local_f90;
      (paVar40->Data).cap = local_f70;
      (paVar40->Data).array = local_b90;
      sVar12.len = iStack0000000000000190;
      sVar12.str = pcStack0000000000000188;
      app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                (paStack0000000000000160->es,sVar12,paVar40);
      sVar69 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b90,local_f90);
      a0_01.len = local_e10;
      a0_01.str = local_ab8;
      sVar69 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,sVar69);
      local_e10 = sVar69.len;
      local_ab8 = sVar69.str;
      ctx_01.data = pvStack0000000000000170;
      ctx_01.tab = prStack0000000000000168;
      bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_01);
      if (!bVar32) {
        sVar69 = strconv::strconv_FormatInt(0,10);
        pvVar38 = runtime::runtime_convTstring(sVar69);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"status",6,&string___String_type,pvVar38);
        val.len = local_f18;
        val.str = local_b50;
        pvVar38 = runtime::runtime_convTstring(val);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"reply",5,&string___String_type,pvVar38);
        val_00.len = local_f48;
        val_00.str = local_b70;
        pvVar38 = runtime::runtime_convTstring(val_00);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar38);
        val_01.len = local_f10;
        val_01.str = local_b48;
        pvVar38 = runtime::runtime_convTstring(val_01);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"reasoning_content",0x11,&string___String_type,pvVar38);
        val_02.len = local_e10;
        val_02.str = local_ab8;
        pvVar38 = runtime::runtime_convTstring(val_02);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar38);
        c_27.data = pvStack0000000000000170;
        c_27.tab = prStack0000000000000168;
        local_9e0 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_27);
        sVar58 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (paStack0000000000000160);
        local_980 = piVar56;
        prStack_978 = prVar57;
        prStack_978 = runtime::runtime_convTstring((string)sVar58);
        local_980 = &string___String_type;
        _Var88.len = 1;
        _Var88.array = (interface___ *)&local_980;
        _Var88.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var88);
      }
      local_9e8 = runtime::runtime_newobject(&_6_uint8___Array_type.Type);
      *(uint8 *)((int)local_9e8 + 0) = 0x5b;
      *(uint8 *)((int)local_9e8 + 1) = 0x44;
      *(uint8 *)((int)local_9e8 + 2) = 0x4f;
      *(uint8 *)((int)local_9e8 + 3) = 0x4e;
      *(uint8 *)((int)local_9e8 + 4) = 0x45;
      *(uint8 *)((int)local_9e8 + 5) = 0x5d;
      paVar40 = runtime::runtime_newobject
                          (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
      (paVar40->Data).len = 6;
      (paVar40->Data).cap = 6;
      (paVar40->Data).array = *local_9e8;
      sVar13.len = iStack0000000000000190;
      sVar13.str = pcStack0000000000000188;
      app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                (paStack0000000000000160->es,sVar13,paVar40);
      time::time_Sleep(100000000);
      c_28.data = pvStack0000000000000170;
      c_28.tab = prStack0000000000000168;
      local_9e0 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_28);
      local_970 = &string___String_type;
      psStack_968 = &gostr_completions_response_;
      val_03.len = local_f48;
      val_03.str = local_b70;
      local_960 = piVar56;
      prStack_958 = prVar57;
      prStack_958 = runtime::runtime_convTstring(val_03);
      local_960 = &string___String_type;
      _Var89.len = 2;
      _Var89.array = (interface___ *)&local_970;
      _Var89.cap = 2;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var89);
      return;
    }
    if (local_fd0._7_1_ == '\0') {
      local_d30 = iVar50;
      local_d28 = iVar52;
      local_a80 = ppaVar35;
      if ((iVar50 < 0x15) && ((*in_stack_00000120 != '\0' || (iVar50 < 2)))) {
        if (iVar50 == 0) {
          sVar69.len = local_e10;
          sVar69.str = local_ab8;
        }
        else {
          if (local_fd0._6_1_ != '\0') goto LAB_00e0777d;
          sVar69.len = local_e10;
          sVar69.str = local_ab8;
        }
      }
      else {
LAB_00e0777d:
        paVar36 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                              .Type);
        if (local_d30 == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex();
        }
        paVar4 = *local_a80;
        data.array = (paVar4->Data).array;
        data.len = (paVar4->Data).len;
        data.cap = (paVar4->Data).cap;
        v_08.data = paVar36;
        v_08.tab = (interface____itab *)
                   &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                    _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
        ;
        local_9a0 = paVar36;
        encoding/json::encoding_json_Unmarshal(data,v_08);
        if ((local_9a0->Choices).len == 0) {
          sVar59.len = local_f48;
          sVar59.str = local_b70;
        }
        else {
          paVar5 = (local_9a0->Choices).array;
          piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e07861:
            a1 = (string)ZEXT816(0);
          }
          else {
            uVar2 = (piVar6->Type).Hash;
            psVar7 = (paVar5->Delta).Content.data;
            if (uVar2 == 0x778cdb8) {
              if (piVar6 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e07861;
              a1 = *psVar7;
            }
            else {
              if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type))
              goto LAB_00e07861;
              paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                         *)psVar7->str;
              iVar52 = psVar7->len;
              peVar34 = (error_itab *)0x0;
              a1 = (string)ZEXT816(0);
              local_d20 = iVar52;
              while( true ) {
                if (iVar52 <= (int)peVar34) break;
                piVar8 = (internal_abi_MapType *)(paVar45->Function).Name.str;
                if (piVar8 != (internal_abi_MapType *)0x0) {
                  uVar2 = (piVar8->Type).Hash;
                  prVar54 = (runtime_hmap *)(paVar45->Function).Name.len;
                  local_d38 = peVar34;
                  local_9c8 = paVar45;
                  if (uVar2 == 0x778cdb8) {
                    if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                      a1 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a1,*(string *)prVar54);
                      peVar34 = local_d38;
                      iVar52 = local_d20;
                      paVar45 = local_9c8;
                    }
                  }
                  else if (uVar2 == 0x38a195a4) {
                    if (piVar8 == &map_string_interface______Map_type) {
                      local_ed8 = (unsafe_Pointer)a1.len;
                      local_b20 = a1.str;
                      runtime::runtime_duffzero_0047438b(&local_808);
                      runtime::runtime_mapiterinit
                                (&map_string_interface______Map_type,prVar54,&local_7e8);
                      pvVar38 = local_ed8;
                      puVar48 = (uint8 *)local_b20;
                      while (a1.len = (int)pvVar38, a1.str = (char *)puVar48,
                            local_7e8.key != (unsafe_Pointer)0x0) {
                        piVar49 = *(internal_abi_Type **)local_7e8.elem;
                        if (piVar49 == (internal_abi_Type *)0x0) {
                          sVar60.len = (int)pvVar38;
                          sVar60.str = (char *)puVar48;
                        }
                        else if ((piVar49->Hash == 0x778cdb8) && (piVar49 == &string___String_type))
                        {
                          a0_03.len = (int)pvVar38;
                          a0_03.str = (char *)puVar48;
                          sVar60 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_03,
                                              **(string **)((int)local_7e8.elem + 8));
                        }
                        else {
                          sVar60.len = (int)pvVar38;
                          sVar60.str = (char *)puVar48;
                        }
                        local_d40 = (unsafe_Pointer)sVar60.len;
                        local_9d0 = (uint8 *)sVar60.str;
                        runtime::runtime_mapiternext(&local_7e8);
                        pvVar38 = local_d40;
                        puVar48 = local_9d0;
                      }
                      peVar34 = local_d38;
                      iVar52 = local_d20;
                      paVar45 = local_9c8;
                    }
                  }
                }
                paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                           *)&(paVar45->Function).Arguments;
                peVar34 = (error_itab *)((int)&peVar34->inter + 1);
              }
            }
          }
          a0_02.len = local_f48;
          a0_02.str = local_b70;
          sVar59 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_02,a1);
        }
        local_f48 = sVar59.len;
        local_b70 = sVar59.str;
        if (local_fd0._6_1_ != '\0') {
          c_00.data = pvStack0000000000000170;
          c_00.tab = prStack0000000000000168;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???] */
          sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_00);
          if (sVar58.len == 0) {
            local_ae0 = (uint8 *)0x0;
            local_e70 = 0;
            local_e98 = 0;
          }
          else {
            c_01.data = pvStack0000000000000170;
            c_01.tab = prStack0000000000000168;
            sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_01);
            _Var76 = runtime::runtime_stringtoslicebyte(&local_d18,(string)sVar58);
            bVar31 = encoding/json::encoding_json_Valid(_Var76);
            if (bVar31) {
              c_02.data = pvStack0000000000000170;
              c_02.tab = prStack0000000000000168;
              sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_02);
              _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
              local_e70 = _Var76.cap;
              local_e98 = _Var76.len;
              local_ae0 = _Var76.array;
            }
            else {
              local_ae0 = (uint8 *)0x0;
              local_e70 = 0;
              local_e98 = 0;
            }
          }
          c_03.data = pvStack0000000000000170;
          c_03.tab = prStack0000000000000168;
          sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_03);
          if (sVar58.len == 0) {
            local_aa8 = (uint8 *)0x0;
            local_dd8 = 0;
            local_e00 = 0;
          }
          else {
            c_04.data = pvStack0000000000000170;
            c_04.tab = prStack0000000000000168;
            sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_04)
            ;
            _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
            local_dd8 = _Var76.cap;
            local_e00 = _Var76.len;
            local_aa8 = _Var76.array;
          }
          c_05.data = pvStack0000000000000170;
          c_05.tab = prStack0000000000000168;
          local_d20 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_05);
          c_06.data = pvStack0000000000000170;
          c_06.tab = prStack0000000000000168;
          local_d38 = (error_itab *)
                      app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_06);
          c_07.data = pvStack0000000000000170;
          c_07.tab = prStack0000000000000168;
          local_d40 = (unsafe_Pointer)
                      app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_07);
          c_08.data = pvStack0000000000000170;
          c_08.tab = prStack0000000000000168;
          local_d48 = (unsafe_Pointer)
                      app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_08);
          c_09.data = pvStack0000000000000170;
          c_09.tab = prStack0000000000000168;
          local_d50 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_09);
          paVar37 = runtime::runtime_newobject
                              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                ::
                                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                                .Type);
          paVar37->PromptTokens = local_d20;
          paVar37->CompletionTokens = 1;
          paVar37->TotalTokens = (int)((int)&local_d38->inter + 1);
          paVar37->PromptCacheHitTokens = (int)local_d40;
          paVar37->PromptCacheMissTokens = (int)local_d48 - local_d50;
          local_9a0->Usage = paVar37;
          (local_9a0->Messages).len = local_e98;
          (local_9a0->Messages).cap = local_e70;
          (local_9a0->Messages).array = local_ae0;
          (local_9a0->Context).len = local_e00;
          (local_9a0->Context).cap = local_dd8;
          sVar59.len = local_f48;
          sVar59.str = local_b70;
          (local_9a0->Context).array = local_aa8;
        }
        local_f48 = sVar59.len;
        local_b70 = sVar59.str;
        pvVar38 = runtime::runtime_convT
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                              .Type,local_9a0);
        v.data = pvVar38;
        v.tab = (interface____itab *)
                &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                 app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
        ;
        mVar83 = encoding/json::encoding_json_Marshal(v);
        local_f78 = mVar83.~r0.cap;
        local_f98 = mVar83.~r0.len;
        local_b98 = mVar83.~r0.array;
        bVar32 = local_fd0._6_1_ == '\0';
        if (!bVar32) {
          tVar77 = time::time_Now();
          local_9f0 = tVar77.loc;
          local_d70 = tVar77.ext;
          local_d68 = tVar77.wall;
          c_10.data = pvStack0000000000000170;
          c_10.tab = prStack0000000000000168;
          tVar77 = app/internal/pkg/intid::app_internal_pkg_intid_InitTime(c_10);
          self_01.ext = local_d70;
          self_01.wall = local_d68;
          self_01.loc = (time_Location *)local_9f0;
          tVar39 = time::time_Time_Sub(self_01,(time_Time)tVar77);
          pvVar38 = runtime::runtime_convT64(tVar39 / 1000000);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"interface_first_word_cost",0x19,&int64___Int64_type,
                     pvVar38);
          tVar77 = time::time_Now();
          tVar85.ext = local_ef8;
          tVar85.wall = local_f00;
          tVar85.loc = (time_Location *)local_b30;
          tVar39 = time::time_Time_Sub((time_Time)tVar77,tVar85);
          pvVar38 = runtime::runtime_convT64(tVar39 / 1000000);
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"output_delay_cost",0x11,&int64___Int64_type,pvVar38);
          tVar77 = time::time_Now();
          local_9f0 = tVar77.loc;
          local_d70 = tVar77.ext;
          local_d68 = tVar77.wall;
          c_11.data = pvStack0000000000000170;
          c_11.tab = prStack0000000000000168;
          tVar77 = app/internal/pkg/intid::app_internal_pkg_intid_InitTime(c_11);
          self_02.ext = local_d70;
          self_02.wall = local_d68;
          self_02.loc = (time_Location *)local_9f0;
          local_920 = time::time_Time_Sub(self_02,(time_Time)tVar77);
          local_908 = &DAT_01103cc8;
          uStack_900 = 0x14;
          local_8f8 = local_a50;
          iStack_8f0 = local_d78;
          v.src.corp.qihoo.net/soweb/go-lego/prometheus::
          v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
                    ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                     v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
          bVar32 = local_fd0._6_1_ == '\0';
        }
        if (!bVar32) {
          iVar52 = 0;
          while (iVar52 < 300) {
            local_e38 = iVar52;
            time::time_Sleep(10000000);
            sVar14.len = iStack0000000000000190;
            sVar14.str = pcStack0000000000000188;
            paVar41 = app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__getStream
                                (paStack0000000000000160->es,sVar14);
            if (paVar41 != (app_pkg_r3labs_sse_Stream *)0x0) break;
                    /* Unresolved local var: int i@[???] */
            iVar52 = local_e38 + 1;
          }
        }
        paVar40 = runtime::runtime_newobject
                            (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
        (paVar40->Data).len = local_f98;
        (paVar40->Data).cap = local_f78;
        local_da0 = local_d28 + -1;
        local_a78 = (app_pkg_r3labs_sse_Event **)
                    ((uint)((dword)(-local_da0 >> 0x3f) & 8) + (int)local_a80);
        (paVar40->Data).array = local_b98;
        sVar11.len = iStack0000000000000190;
        sVar11.str = pcStack0000000000000188;
        app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                  (paStack0000000000000160->es,sVar11,paVar40);
        sVar69 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b98,local_f98);
        a0.len = local_e10;
        a0.str = local_ab8;
        sVar69 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar69);
        iVar50 = local_d30 + -1;
        local_fd0._6_1_ = '\0';
        ppaVar35 = local_a78;
        iVar52 = local_da0;
      }
    }
    else {
      sVar69.len = local_e10;
      sVar69.str = local_ab8;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???]
                       Unresolved local var: []uint8 tmp@[???] */
    }
    local_fd0._5_1_ = '\0';
  } while( true );
LAB_00e0ce24:
  if (299 < iVar52) {
LAB_00e0cc6d:
    paVar40 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    (paVar40->Data).len = local_f38;
    (paVar40->Data).cap = local_f28;
    (paVar40->Data).array = local_b60;
    sVar23.len = iStack0000000000000190;
    sVar23.str = pcStack0000000000000188;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
              (paStack0000000000000160->es,sVar23,paVar40);
    local_a38 = runtime::runtime_newobject(&_6_uint8___Array_type.Type);
    *(uint8 *)((int)local_a38 + 0) = 0x5b;
    *(uint8 *)((int)local_a38 + 1) = 0x44;
    *(uint8 *)((int)local_a38 + 2) = 0x4f;
    *(uint8 *)((int)local_a38 + 3) = 0x4e;
    *(uint8 *)((int)local_a38 + 4) = 0x45;
    *(uint8 *)((int)local_a38 + 5) = 0x5d;
    paVar40 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    (paVar40->Data).len = 6;
    (paVar40->Data).cap = 6;
    (paVar40->Data).array = *local_a38;
    sVar24.len = iStack0000000000000190;
    sVar24.str = pcStack0000000000000188;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
              (paStack0000000000000160->es,sVar24,paVar40);
    time::time_Sleep(100000000);
    sVar69 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b60,local_f38);
    a0_18.len = local_e10;
    a0_18.str = local_ab8;
    runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_18,sVar69);
    c_87.data = pvStack0000000000000170;
    c_87.tab = prStack0000000000000168;
    self_00 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_87);
    local_980 = &string___String_type;
    prStack_978 = (runtime_mapextra *)&gostr_completions_response__tool_call_b;
    _Var96.len = 1;
    _Var96.array = (interface___ *)&local_980;
    _Var96.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(self_00,_Var96);
    return;
  }
  local_e18 = iVar52;
  time::time_Sleep(10000000);
  sVar25.len = iStack0000000000000190;
  sVar25.str = pcStack0000000000000188;
  paVar41 = app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__getStream
                      (paStack0000000000000160->es,sVar25);
  if (paVar41 != (app_pkg_r3labs_sse_Stream *)0x0) goto LAB_00e0cc6d;
                    /* Unresolved local var: int i@[???] */
  iVar52 = local_e18 + 1;
  goto LAB_00e0ce24;
LAB_00e0ab20:
  if (299 < iVar52) {
LAB_00e0a907:
    paVar40 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    (paVar40->Data).len = local_f40;
    (paVar40->Data).cap = local_f30;
    (paVar40->Data).array = local_b68;
    sVar20.len = iStack0000000000000190;
    sVar20.str = pcStack0000000000000188;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
              (paStack0000000000000160->es,sVar20,paVar40);
    local_a08 = runtime::runtime_newobject(&_6_uint8___Array_type.Type);
    *(uint8 *)((int)local_a08 + 0) = 0x5b;
    *(uint8 *)((int)local_a08 + 1) = 0x44;
    *(uint8 *)((int)local_a08 + 2) = 0x4f;
    *(uint8 *)((int)local_a08 + 3) = 0x4e;
    *(uint8 *)((int)local_a08 + 4) = 0x45;
    *(uint8 *)((int)local_a08 + 5) = 0x5d;
    paVar40 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    (paVar40->Data).len = 6;
    (paVar40->Data).cap = 6;
    (paVar40->Data).array = *local_a08;
    sVar21.len = iStack0000000000000190;
    sVar21.str = pcStack0000000000000188;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
              (paStack0000000000000160->es,sVar21,paVar40);
    time::time_Sleep(100000000);
    sVar69 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b68,local_f40);
    a0_10.len = local_e10;
    a0_10.str = local_ab8;
    runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_10,sVar69);
    c_72.data = pvStack0000000000000170;
    c_72.tab = prStack0000000000000168;
    local_9e0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_72);
    local_970 = &string___String_type;
    psStack_968 = &gostr_completions_response_;
    a1_07.len = local_f08;
    a1_07.str = (char *)local_b40;
    a0_11.len = local_f48;
    a0_11.str = local_b70;
    local_960 = piVar56;
    prStack_958 = prVar57;
    sVar69 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_11,a1_07);
    prStack_958 = runtime::runtime_convTstring(sVar69);
    local_960 = &string___String_type;
    _Var94.len = 2;
    _Var94.array = (interface___ *)&local_970;
    _Var94.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var94);
    return;
  }
  local_e20 = iVar52;
  time::time_Sleep(10000000);
  sVar22.len = iStack0000000000000190;
  sVar22.str = pcStack0000000000000188;
  paVar41 = app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__getStream
                      (paStack0000000000000160->es,sVar22);
  if (paVar41 != (app_pkg_r3labs_sse_Stream *)0x0) goto LAB_00e0a907;
                    /* Unresolved local var: int i@[???] */
  iVar52 = local_e20 + 1;
  goto LAB_00e0ab20;
LAB_00e08b5f:
  local_e10 = sVar61.len;
  local_ab8 = sVar61.str;
  if (local_da8 <= iVar52) goto LAB_00e092c8;
  local_a70 = local_a78[iVar52];
  local_e48 = iVar52;
  local_998 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                          .Type);
  data_00.array = (local_a70->Data).array;
  data_00.len = (local_a70->Data).len;
  data_00.cap = (local_a70->Data).cap;
  v_09.data = local_998;
  v_09.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(data_00,v_09);
  if ((local_998->Choices).len == 0) {
    sVar63.len = local_f48;
    sVar63.str = local_b70;
  }
  else {
    paVar5 = (local_998->Choices).array;
    piVar6 = (internal_abi_SliceType *)(paVar5->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar6 == (internal_abi_SliceType *)0x0) {
LAB_00e08c8a:
      a1_00 = (string)ZEXT816(0);
    }
    else {
      uVar2 = (piVar6->Type).Hash;
      psVar7 = (paVar5->Delta).Content.data;
      if (uVar2 == 0x778cdb8) {
        if (piVar6 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e08c8a;
        a1_00 = *psVar7;
      }
      else {
        if ((uVar2 != 0xd99de76) || (piVar6 != &__interface______Slice_type)) goto LAB_00e08c8a;
        paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                   *)psVar7->str;
        iVar52 = psVar7->len;
        iVar50 = 0;
        a1_00 = (string)ZEXT816(0);
        local_d20 = iVar52;
        while( true ) {
          if (iVar52 <= iVar50) break;
          piVar8 = (internal_abi_MapType *)(paVar45->Function).Name.str;
          if (piVar8 != (internal_abi_MapType *)0x0) {
            uVar2 = (piVar8->Type).Hash;
            prVar54 = (runtime_hmap *)(paVar45->Function).Name.len;
            local_d28 = iVar50;
            local_9c8 = paVar45;
            if (uVar2 == 0x778cdb8) {
              if (piVar8 == (internal_abi_MapType *)&string___String_type) {
                a1_00 = runtime::runtime_concatstring2
                                  ((runtime_tmpBuf *)0x0,a1_00,*(string *)prVar54);
                iVar50 = local_d28;
                iVar52 = local_d20;
                paVar45 = local_9c8;
              }
            }
            else if (uVar2 == 0x38a195a4) {
              if (piVar8 == &map_string_interface______Map_type) {
                local_ed0 = a1_00.len;
                local_b18 = a1_00.str;
                runtime::runtime_duffzero_0047438b(&local_808);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar54,&local_7e8)
                ;
                iVar52 = local_ed0;
                puVar48 = (uint8 *)local_b18;
                while (a1_00.len = iVar52, a1_00.str = (char *)puVar48,
                      local_7e8.key != (unsafe_Pointer)0x0) {
                  piVar49 = *(internal_abi_Type **)local_7e8.elem;
                  if (piVar49 == (internal_abi_Type *)0x0) {
                    sVar64.len = iVar52;
                    sVar64.str = (char *)puVar48;
                  }
                  else if ((piVar49->Hash == 0x778cdb8) && (piVar49 == &string___String_type)) {
                    a0_08.len = iVar52;
                    a0_08.str = (char *)puVar48;
                    sVar64 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_08,
                                        **(string **)((int)local_7e8.elem + 8));
                  }
                  else {
                    sVar64.len = iVar52;
                    sVar64.str = (char *)puVar48;
                  }
                  local_d30 = sVar64.len;
                  local_9d0 = (uint8 *)sVar64.str;
                  runtime::runtime_mapiternext(&local_7e8);
                  iVar52 = local_d30;
                  puVar48 = local_9d0;
                }
                iVar50 = local_d28;
                iVar52 = local_d20;
                paVar45 = local_9c8;
              }
            }
          }
          paVar45 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiMessageToolCalls
                     *)&(paVar45->Function).Arguments;
          iVar50 = iVar50 + 1;
        }
      }
    }
    a0_07.len = local_f48;
    a0_07.str = local_b70;
    sVar63 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_07,a1_00);
  }
  local_f48 = sVar63.len;
  local_b70 = sVar63.str;
  if ((local_e48 == local_da8 + -1) || (local_fd0._6_1_ != '\0')) {
    c_29.data = pvStack0000000000000170;
    c_29.tab = prStack0000000000000168;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???] */
    sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_29);
    if (sVar58.len == 0) {
      local_ad0 = (uint8 *)0x0;
      local_e60 = 0;
      local_e88 = 0;
    }
    else {
      c_30.data = pvStack0000000000000170;
      c_30.tab = prStack0000000000000168;
      sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_30);
      _Var76 = runtime::runtime_stringtoslicebyte(&local_cd8,(string)sVar58);
      bVar31 = encoding/json::encoding_json_Valid(_Var76);
      if (bVar31) {
        c_31.data = pvStack0000000000000170;
        c_31.tab = prStack0000000000000168;
        sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_31);
        _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
        local_e60 = _Var76.cap;
        local_e88 = _Var76.len;
        local_ad0 = _Var76.array;
      }
      else {
        local_ad0 = (uint8 *)0x0;
        local_e60 = 0;
        local_e88 = 0;
      }
    }
    c_32.data = pvStack0000000000000170;
    c_32.tab = prStack0000000000000168;
    sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_32);
    if (sVar58.len == 0) {
      local_a98 = (uint8 *)0x0;
      local_dc8 = 0;
      local_df0 = 0;
    }
    else {
      c_33.data = pvStack0000000000000170;
      c_33.tab = prStack0000000000000168;
      sVar58 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_33);
      _Var76 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar58);
      local_dc8 = _Var76.cap;
      local_df0 = _Var76.len;
      local_a98 = _Var76.array;
    }
    c_34.data = pvStack0000000000000170;
    c_34.tab = prStack0000000000000168;
    local_d20 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_34);
    c_35.data = pvStack0000000000000170;
    c_35.tab = prStack0000000000000168;
    local_d28 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_35);
    c_36.data = pvStack0000000000000170;
    c_36.tab = prStack0000000000000168;
    local_d30 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_36);
    c_37.data = pvStack0000000000000170;
    c_37.tab = prStack0000000000000168;
    local_d38 = (error_itab *)
                app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_37);
    c_38.data = pvStack0000000000000170;
    c_38.tab = prStack0000000000000168;
    local_d40 = (unsafe_Pointer)
                app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_38);
    c_39.data = pvStack0000000000000170;
    c_39.tab = prStack0000000000000168;
    local_d48 = (unsafe_Pointer)app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_39)
    ;
    c_40.data = pvStack0000000000000170;
    c_40.tab = prStack0000000000000168;
    local_d50 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_40);
    paVar37 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                          .Type);
    sVar63.len = local_f48;
    sVar63.str = local_b70;
    paVar37->PromptTokens = local_d20;
    paVar37->CompletionTokens = local_d28;
    paVar37->TotalTokens = (int)(local_d38->_ + local_d30 + -0x14);
    paVar37->PromptCacheHitTokens = (int)local_d40;
    paVar37->PromptCacheMissTokens = (int)local_d48 - local_d50;
    local_998->Usage = paVar37;
    (local_998->Messages).len = local_e88;
    (local_998->Messages).cap = local_e60;
    (local_998->Messages).array = local_ad0;
    (local_998->Context).len = local_df0;
    (local_998->Context).cap = local_dc8;
    (local_998->Context).array = local_a98;
  }
  local_f48 = sVar63.len;
  local_b70 = sVar63.str;
  pvVar38 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                        .Type,local_998);
  v_01.data = pvVar38;
  v_01.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
  ;
  mVar83 = encoding/json::encoding_json_Marshal(v_01);
  local_f60 = mVar83.~r0.cap;
  local_f80 = mVar83.~r0.len;
  local_b80 = mVar83.~r0.array;
  bVar32 = local_fd0._6_1_ == '\0';
  if (!bVar32) {
    tVar77 = time::time_Now();
    local_9f0 = tVar77.loc;
    local_d70 = tVar77.ext;
    local_d68 = tVar77.wall;
    c_41.data = pvStack0000000000000170;
    c_41.tab = prStack0000000000000168;
    tVar77 = app/internal/pkg/intid::app_internal_pkg_intid_InitTime(c_41);
    self_03.ext = local_d70;
    self_03.wall = local_d68;
    self_03.loc = (time_Location *)local_9f0;
    tVar39 = time::time_Time_Sub(self_03,(time_Time)tVar77);
    pvVar38 = runtime::runtime_convT64(tVar39 / 1000000);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"interface_first_word_cost",0x19,&int64___Int64_type,pvVar38)
    ;
    tVar77 = time::time_Now();
    tVar86.ext = local_ef8;
    tVar86.wall = local_f00;
    tVar86.loc = (time_Location *)local_b30;
    tVar39 = time::time_Time_Sub((time_Time)tVar77,tVar86);
    pvVar38 = runtime::runtime_convT64(tVar39 / 1000000);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"output_delay_cost",0x11,&int64___Int64_type,pvVar38);
    tVar77 = time::time_Now();
    local_9f0 = tVar77.loc;
    local_d70 = tVar77.ext;
    local_d68 = tVar77.wall;
    c_42.data = pvStack0000000000000170;
    c_42.tab = prStack0000000000000168;
    tVar77 = app/internal/pkg/intid::app_internal_pkg_intid_InitTime(c_42);
    self_04.ext = local_d70;
    self_04.wall = local_d68;
    self_04.loc = (time_Location *)local_9f0;
    local_8b0 = time::time_Time_Sub(self_04,(time_Time)tVar77);
    local_898 = &DAT_01103cc8;
    uStack_890 = 0x14;
    local_888 = local_a50;
    iStack_880 = local_d78;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    bVar32 = local_fd0._6_1_ == '\0';
  }
  if (!bVar32) {
    iVar52 = 0;
    while (iVar52 < 300) {
      local_e28 = iVar52;
      time::time_Sleep(10000000);
      sVar19.len = iStack0000000000000190;
      sVar19.str = pcStack0000000000000188;
      paVar41 = app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__getStream
                          (paStack0000000000000160->es,sVar19);
      if (paVar41 != (app_pkg_r3labs_sse_Stream *)0x0) break;
                    /* Unresolved local var: int i@[???] */
      iVar52 = local_e28 + 1;
    }
  }
  paVar40 = runtime::runtime_newobject
                      (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (paVar40->Data).len = local_f80;
  (paVar40->Data).cap = local_f60;
  (paVar40->Data).array = local_b80;
  sVar15.len = iStack0000000000000190;
  sVar15.str = pcStack0000000000000188;
  app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
            (paStack0000000000000160->es,sVar15,paVar40);
  sVar69 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b80,local_f80);
  a0_04.len = local_e10;
  a0_04.str = local_ab8;
  sVar61 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_04,sVar69);
  iVar52 = local_e48 + 1;
  local_fd0._6_1_ = '\0';
  goto LAB_00e08b5f;
LAB_00e092c8:
  if (local_fd0._6_1_ != '\0') {
    tVar77 = time::time_Now();
    local_9f0 = tVar77.loc;
    local_d70 = tVar77.ext;
    local_d68 = tVar77.wall;
    c_43.data = pvStack0000000000000170;
    c_43.tab = prStack0000000000000168;
    tVar77 = app/internal/pkg/intid::app_internal_pkg_intid_InitTime(c_43);
    self_05.ext = local_d70;
    self_05.wall = local_d68;
    self_05.loc = (time_Location *)local_9f0;
    tVar39 = time::time_Time_Sub(self_05,(time_Time)tVar77);
    pvVar38 = runtime::runtime_convT64(tVar39 / 1000000);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"interface_first_word_cost",0x19,&int64___Int64_type,pvVar38)
    ;
    tVar77 = time::time_Now();
    tVar87.ext = local_ef8;
    tVar87.wall = local_f00;
    tVar87.loc = (time_Location *)local_b30;
    tVar39 = time::time_Time_Sub((time_Time)tVar77,tVar87);
    pvVar38 = runtime::runtime_convT64(tVar39 / 1000000);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"output_delay_cost",0x11,&int64___Int64_type,pvVar38);
    tVar77 = time::time_Now();
    local_9f0 = tVar77.loc;
    local_d70 = tVar77.ext;
    local_d68 = tVar77.wall;
    c_44.data = pvStack0000000000000170;
    c_44.tab = prStack0000000000000168;
    tVar77 = app/internal/pkg/intid::app_internal_pkg_intid_InitTime(c_44);
    self_06.ext = local_d70;
    self_06.wall = local_d68;
    self_06.loc = (time_Location *)local_9f0;
    local_8e8 = time::time_Time_Sub(self_06,(time_Time)tVar77);
    local_8d0 = &DAT_01103cc8;
    uStack_8c8 = 0x14;
    local_8c0 = local_a50;
    iStack_8b8 = local_d78;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    sVar61.len = local_e10;
    sVar61.str = local_ab8;
  }
  local_e10 = sVar61.len;
  local_ab8 = sVar61.str;
  ctx_02.data = pvStack0000000000000170;
  ctx_02.tab = prStack0000000000000168;
  bVar32 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_02);
  if (!bVar32) {
    sVar69 = strconv::strconv_FormatInt(0,10);
    pvVar38 = runtime::runtime_convTstring(sVar69);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"status",6,&string___String_type,pvVar38);
    val_04.len = local_f18;
    val_04.str = local_b50;
    pvVar38 = runtime::runtime_convTstring(val_04);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"reply",5,&string___String_type,pvVar38);
    val_05.len = local_f48;
    val_05.str = local_b70;
    pvVar38 = runtime::runtime_convTstring(val_05);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar38);
    val_06.len = local_f10;
    val_06.str = local_b48;
    pvVar38 = runtime::runtime_convTstring(val_06);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"reasoning_content",0x11,&string___String_type,pvVar38);
    val_07.len = local_e10;
    val_07.str = local_ab8;
    pvVar38 = runtime::runtime_convTstring(val_07);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar38);
    c_45.data = pvStack0000000000000170;
    c_45.tab = prStack0000000000000168;
    local_9e0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_45);
    sVar58 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                       (paStack0000000000000160);
    local_980 = piVar56;
    prStack_978 = prVar57;
    prStack_978 = runtime::runtime_convTstring((string)sVar58);
    local_980 = &string___String_type;
    _Var90.len = 1;
    _Var90.array = (interface___ *)&local_980;
    _Var90.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var90);
  }
  if (local_fd0._6_1_ != '\0') {
    iVar52 = 0;
    while (iVar52 < 300) {
      local_e30 = iVar52;
      time::time_Sleep(10000000);
      sVar18.len = iStack0000000000000190;
      sVar18.str = pcStack0000000000000188;
      paVar41 = app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__getStream
                          (paStack0000000000000160->es,sVar18);
      if (paVar41 != (app_pkg_r3labs_sse_Stream *)0x0) break;
                    /* Unresolved local var: int i@[???] */
      iVar52 = local_e30 + 1;
    }
  }
  if (in_stack_000000d8 == (char *)0x0) {
    sVar62.len = local_e10;
    sVar62.str = local_ab8;
  }
  else if (*in_stack_000000d8 == '\0') {
    sVar62.len = local_e10;
    sVar62.str = local_ab8;
                    /* Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponseChoices
                       choices@[???]
                       Unresolved local var: []uint8 tmp@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       response@[???] */
  }
  else {
    runtime::runtime_duffzero_00474374(local_608);
    local_5e8[0] = &runtime_zerobase;
    c_46.data = pvStack0000000000000170;
    c_46.tab = prStack0000000000000168;
    local_5c8 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_46);
    c_47.data = pvStack0000000000000170;
    c_47.tab = prStack0000000000000168;
    local_5b8 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_47);
    c_48.data = pvStack0000000000000170;
    c_48.tab = prStack0000000000000168;
    local_5d0 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_48);
    c_49.data = pvStack0000000000000170;
    c_49.tab = prStack0000000000000168;
    local_d20 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_49);
    c_50.data = pvStack0000000000000170;
    c_50.tab = prStack0000000000000168;
    local_d28 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_50);
    c_51.data = pvStack0000000000000170;
    c_51.tab = prStack0000000000000168;
    local_d30 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_51);
    c_52.data = pvStack0000000000000170;
    c_52.tab = prStack0000000000000168;
    local_d38 = (error_itab *)
                app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_52);
    c_53.data = pvStack0000000000000170;
    c_53.tab = prStack0000000000000168;
    local_d40 = (unsafe_Pointer)
                app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_53);
    c_54.data = pvStack0000000000000170;
    c_54.tab = prStack0000000000000168;
    local_d48 = (unsafe_Pointer)app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_54)
    ;
    c_55.data = pvStack0000000000000170;
    c_55.tab = prStack0000000000000168;
    local_d50 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_55);
    local_598 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                            .Type);
    local_598->PromptTokens = local_d20;
    local_598->CompletionTokens = local_d28;
    local_598->TotalTokens = (int)(local_d38->_ + local_d30 + -0x14);
    local_598->PromptCacheHitTokens = (int)local_d40;
    local_598->PromptCacheMissTokens = (int)local_d48 - local_d50;
    pvVar38 = runtime::runtime_convT
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                          .Type,local_5e8);
    v_02.data = pvVar38;
    v_02.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
    ;
    mVar83 = encoding/json::encoding_json_Marshal(v_02);
    local_f68 = mVar83.~r0.cap;
    local_f88 = mVar83.~r0.len;
    local_b88 = mVar83.~r0.array;
    paVar40 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    (paVar40->Data).len = local_f88;
    (paVar40->Data).cap = local_f68;
    (paVar40->Data).array = local_b88;
    sVar16.len = iStack0000000000000190;
    sVar16.str = pcStack0000000000000188;
    app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
              (paStack0000000000000160->es,sVar16,paVar40);
    sVar69 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b88,local_f88);
    a0_05.len = local_e10;
    a0_05.str = local_ab8;
    sVar62 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_05,sVar69);
  }
  local_e10 = sVar62.len;
  local_ab8 = sVar62.str;
  local_9f8 = runtime::runtime_newobject(&_6_uint8___Array_type.Type);
  *(uint8 *)((int)local_9f8 + 0) = 0x5b;
  *(uint8 *)((int)local_9f8 + 1) = 0x44;
  *(uint8 *)((int)local_9f8 + 2) = 0x4f;
  *(uint8 *)((int)local_9f8 + 3) = 0x4e;
  *(uint8 *)((int)local_9f8 + 4) = 0x45;
  *(uint8 *)((int)local_9f8 + 5) = 0x5d;
  paVar40 = runtime::runtime_newobject
                      (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (paVar40->Data).len = 6;
  (paVar40->Data).cap = 6;
  (paVar40->Data).array = *local_9f8;
  sVar17.len = iStack0000000000000190;
  sVar17.str = pcStack0000000000000188;
  app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
            (paStack0000000000000160->es,sVar17,paVar40);
  a1_05.len = 6;
  a1_05.str = "[DONE]";
  a0_06.len = local_e10;
  a0_06.str = local_ab8;
  runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_06,a1_05);
  time::time_Sleep(100000000);
  c_56.data = pvStack0000000000000170;
  c_56.tab = prStack0000000000000168;
  local_9e0 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_56);
  local_970 = &string___String_type;
  psStack_968 = &gostr_completions_response_;
  val_08.len = local_f48;
  val_08.str = local_b70;
  local_960 = piVar56;
  prStack_958 = prVar57;
  prStack_958 = runtime::runtime_convTstring(val_08);
  local_960 = &string___String_type;
  _Var91.len = 2;
  _Var91.array = (interface___ *)&local_970;
  _Var91.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_9e0,_Var91);
  return;
}

