// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processMainNotStream  (FUNC-0xe0d540, entry 0xe0d540)


/* WARNING: Removing unreachable block (ram,0x00e0e523) */
/* WARNING: Removing unreachable block (ram,0x00e0e087) */
/* WARNING: Removing unreachable block (ram,0x00e0e000) */
/* WARNING: Removing unreachable block (ram,0x00e0dea2) */
/* WARNING: Removing unreachable block (ram,0x00e0fc15) */
/* WARNING: Removing unreachable block (ram,0x00e0df97) */
/* WARNING: Removing unreachable block (ram,0x00e0e060) */
/* WARNING: Removing unreachable block (ram,0x00e0e0b8) */
/* WARNING: Removing unreachable block (ram,0x00e0e548) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processMainNotStream(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam params, encoding/json.RawMessage reply,
   encoding/json.RawMessage ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021e90b8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2215
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).processMainNotStream(???, struct? {???, ???})
   ???
   Golang signature [params_missing, return_info_missing]: func (*service) processMainNotStream(???)
   ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__processMainNotStream
          (app_internal_web_service_chat_service_service *self)

{
  uint32 uVar1;
  internal_abi_SliceType *piVar2;
  string *psVar3;
  sdword *psVar4;
  undefined8 *puVar5;
  internal_abi_MapType *piVar6;
  internal_abi_Type *piVar7;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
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
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_15;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_16;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_01;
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
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_27;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_28;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_29;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_30;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_31;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_32;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_02;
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
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_45;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_46;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_47;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_48;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_49;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_50;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_51;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_52;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar10;
  string sVar11;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var12;
  string sVar13;
  undefined1 auVar14 [16];
  bool bVar15;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar16;
  unsafe_Pointer pvVar17;
  int extraout_RAX;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message (*dest) [1];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *dest_00;
  func_unsafe_Pointer__unsafe_Pointer__bool *pfVar18;
  go_uber_org_zap_SugaredLogger *pgVar19;
  error_itab *peVar20;
  int iVar21;
  int iVar22;
  void *in_RCX;
  undefined8 extraout_RCX;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *paVar23;
  uint8 *puVar24;
  int *piVar25;
  runtime_itab *in_RBX;
  undefined8 extraout_RBX;
  undefined8 in_RSI;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar26;
  uint uVar27;
  undefined8 in_RDI;
  int in_R8;
  int iVar28;
  undefined8 extraout_R9;
  int64 extraout_R10;
  char *pcVar29;
  runtime_hmap *prVar30;
  bool bVar31;
  internal_abi_Type *piVar32;
  undefined8 uVar33;
  any v;
  string a0;
  string sVar34;
  string sVar35;
  string sVar36;
  string val;
  string val_00;
  string val_01;
  string val_02;
  any v_00;
  error eVar37;
  any v_01;
  string val_03;
  string val_04;
  string val_05;
  string sVar38;
  string a1;
  string sVar39;
  string a0_00;
  string sVar40;
  string sVar41;
  any v_02;
  string a0_01;
  string sVar42;
  string s;
  string sVar43;
  string s_00;
  string sVar44;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse___error_
  mVar45;
  __byte _Var46;
  __byte data;
  __uint8 _Var47;
  multireturn___byte_error_ mVar48;
  multireturn_encoding_json_RawMessage_error_int_ mVar49;
  multireturn_encoding_json_RawMessage_error_int_ mVar50;
  multireturn_encoding_json_RawMessage_error_int_ mVar51;
  multireturn_encoding_json_RawMessage_error_int_ mVar52;
  multireturn_encoding_json_RawMessage_error_int_ mVar53;
  multireturn_encoding_json_RawMessage_error_int_ mVar54;
  multireturn_encoding_json_RawMessage_error_int_ mVar55;
  any v_03;
  string a1_00;
  string a1_01;
  string a1_02;
  any v_04;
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
  __interface___ _Var56;
  __interface___ _Var57;
  __interface___ _Var58;
  __interface___ _Var59;
  __interface___ _Var60;
  __interface___ _Var61;
  __interface___ _Var62;
  __interface___ _Var63;
  __interface___ _Var64;
  string field;
  string field_00;
  string field_01;
  string field_02;
  string field_03;
  string field_04;
  string potVal;
  string field_05;
  string field_06;
  string substr;
  string substr_00;
  multireturn_bool_bool_encoding_json_RawMessage_error_int_ mVar65;
  app_internal_web_service_chat_service_service *self_spill;
  undefined8 in_stack_00000120;
  app_internal_web_service_chat_service_service *paStack0000000000000160;
  runtime_itab *prStack0000000000000168;
  void *pvStack0000000000000170;
  undefined8 uStack0000000000000178;
  undefined8 uStack0000000000000180;
  int iStack0000000000000188;
  undefined1 auStackY_f80 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffff100;
  unsafe_Pointer in_stack_fffffffffffff108;
  char *in_stack_fffffffffffff110;
  int in_stack_fffffffffffff118;
  int in_stack_fffffffffffff120;
  string in_stack_fffffffffffff128;
  __string in_stack_fffffffffffff138;
  undefined1 local_e80 [384];
  int local_d00;
  int local_cf8;
  int local_cf0;
  int local_ce8;
  int local_ce0;
  int local_cd8;
  int local_cd0;
  int local_cc8;
  int local_cc0;
  int local_cb8;
  unsafe_Pointer local_cb0;
  int local_ca8;
  uint local_ca0;
  int local_c98;
  int local_c90;
  int local_c88;
  int local_c80;
  int local_c78;
  int local_c70;
  int local_c68;
  int local_c60;
  int local_c58;
  int local_c50;
  int64 local_c48;
  int local_c40;
  int local_c38;
  int local_c30;
  int local_c28;
  int local_c20;
  int local_c18;
  int local_c10;
  int local_c08;
  error_itab *local_c00;
  unsafe_Pointer local_bf8;
  int local_bf0;
  int local_be8;
  int local_be0;
  int local_bd8;
  int local_bd0;
  unsafe_Pointer local_bc8;
  int local_bc0;
  error_itab *local_bb8;
  int local_bb0;
  int local_ba8;
  int local_ba0;
  uint8 local_b98 [32];
  uint8 local_b78 [32];
  uint8 local_b58 [32];
  uint8 *local_b38;
  uint8 *local_b30;
  uint8 *local_b28;
  char *local_b20;
  app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct *local_b18;
  char *local_b10;
  char *local_b08;
  char *local_b00;
  char *local_af8;
  char *local_af0;
  char *local_ae8;
  char *local_ae0;
  char *local_ad8;
  char *local_ad0;
  uint8 *local_ac8;
  uint8 *local_ac0;
  uint8 *local_ab8;
  undefined8 local_ab0;
  uint8 *local_aa8;
  uint8 *local_aa0;
  uint8 *local_a98;
  char *local_a90;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
  *local_a88;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_a80;
  int *local_a78;
  uint8 *local_a70;
  go_uber_org_zap_SugaredLogger *local_a68;
  internal_abi_Type *local_a60;
  uint8 *local_a58;
  uint8 *local_a50;
  uint8 *local_a38;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_a30;
  uint8 *local_a28;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_a20;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_a18;
  internal_abi_Type *local_a10;
  string *psStack_a08;
  internal_abi_Type *local_a00;
  string *psStack_9f8;
  internal_abi_Type *local_9f0;
  string *psStack_9e8;
  runtime_hiter local_9e0;
  undefined *local_980;
  undefined8 local_978;
  uint8 *local_938;
  int local_930;
  int local_928;
  undefined1 local_910 [16];
  internal_abi_SliceType *local_900;
  string *local_8f8;
  string local_8f0;
  undefined1 local_898 [24];
  internal_abi_Type *local_880;
  undefined8 uStack_878;
  undefined8 local_870;
  int local_868;
  uint8 *local_860;
  int local_858;
  uint8 *local_850;
  int local_848;
  int local_830;
  int local_828;
  int local_820;
  int local_818;
  int local_810;
  uint8 *local_808;
  int local_800;
  int local_7f8;
  uint8 *local_7f0;
  int local_7e8;
  int local_7e0;
  internal_abi_Type *local_7d8;
  undefined8 uStack_7d0;
  undefined8 local_7c8;
  int local_7c0;
  uint8 *local_7b8;
  int local_7b0;
  uint8 *local_7a8;
  int local_7a0;
  int local_788;
  int local_780;
  int local_778;
  int local_770;
  int local_768;
  uint8 *local_760;
  int local_758;
  int local_750;
  uint8 *local_748;
  int local_740;
  int local_738;
  internal_abi_Type *local_730;
  undefined8 uStack_728;
  undefined8 local_720;
  int local_718;
  uint8 *local_710;
  int local_708;
  uint8 *local_700;
  int local_6f8;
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
  undefined1 local_688 [57];
  char local_64f;
  undefined1 local_548 [320];
  undefined1 local_408 [368];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_298;
  unsafe_Pointer local_290;
  int local_288;
  undefined1 local_208 [512];
  
  piVar32 = (internal_abi_Type *)0x0;
  uVar33 = 0;
  paStack0000000000000160 = self;
  pvStack0000000000000170 = in_RCX;
  prStack0000000000000168 = in_RBX;
  uStack0000000000000180 = in_RSI;
  uStack0000000000000178 = in_RDI;
  iStack0000000000000188 = in_R8;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &response@[???]
                       Unresolved local var: bool usePot@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string logInfo@[???]
                       Unresolved local var: string logInfoForTokenNum@[???]
                       Unresolved local var: string reasoningContent@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
  while (local_e80 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_a18 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
  _Var46.len = uStack0000000000000180;
  _Var46.array = (uint8 *)uStack0000000000000178;
  _Var46.cap = iStack0000000000000188;
  v_03.data = local_a18;
  v_03.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(_Var46,v_03);
  c.data = pvStack0000000000000170;
  c.tab = prStack0000000000000168;
  app/internal/pkg/intid::app_internal_pkg_intid_RealModelString(c);
  runtime::runtime_duffzero_0047433d(local_548);
  vVar8.data = in_stack_fffffffffffff108;
  vVar8.tab = in_stack_fffffffffffff100;
  sVar35.len = in_stack_fffffffffffff118;
  sVar35.str = in_stack_fffffffffffff110;
  pmVar16 = (*((paStack0000000000000160->admManageApi).tab)->GetModelConfig)
                      ((paStack0000000000000160->admManageApi).data,prStack0000000000000168,vVar8,
                       sVar35);
  runtime::runtime_duffcopy_00474628(local_548,auStackY_f80 + 0x80);
  runtime::runtime_duffcopy_00474628(local_688,local_548);
  if (pmVar16 !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
       *)0x0) {
    mVar49.~r1.data = (void *)extraout_RBX;
    mVar49.~r1.tab = (runtime_itab *)pmVar16;
    mVar49.~r2 = extraout_RCX;
    mVar49.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar49;
  }
  if (local_64f != '\0') {
    if ((local_a18->Choices).len == 0) {
      bVar31 = false;
    }
    else {
      paVar26 = (local_a18->Choices).array;
      piVar2 = (internal_abi_SliceType *)(paVar26->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e0d72a:
        s_00 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar2->Type).Hash;
        psVar3 = (paVar26->Message).Content.data;
        if (uVar1 == 0x778cdb8) {
          if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0d72a;
          s_00 = *psVar3;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e0d72a;
          paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)psVar3->str;
          iVar21 = psVar3->len;
          iVar22 = 0;
          s_00 = (string)ZEXT816(0);
          local_ba0 = iVar21;
          while( true ) {
            if (iVar21 <= iVar22) break;
            piVar6 = (internal_abi_MapType *)(paVar26->Message).Role.str;
            if (piVar6 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar6->Type).Hash;
              prVar30 = (runtime_hmap *)(paVar26->Message).Role.len;
              local_ba8 = iVar22;
              local_a30 = paVar26;
              if (uVar1 == 0x778cdb8) {
                if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                  s_00 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,s_00,*(string *)prVar30);
                  iVar22 = local_ba8;
                  iVar21 = local_ba0;
                  paVar26 = local_a30;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                if (piVar6 == &map_string_interface______Map_type) {
                  local_c88 = s_00.len;
                  local_ad0 = s_00.str;
                  runtime::runtime_duffzero_0047438b(&local_a00);
                  runtime::runtime_mapiterinit
                            (&map_string_interface______Map_type,prVar30,&local_9e0);
                  iVar21 = local_c88;
                  puVar24 = (uint8 *)local_ad0;
                  while (s_00.len = iVar21, s_00.str = (char *)puVar24,
                        local_9e0.key != (unsafe_Pointer)0x0) {
                    piVar7 = *(internal_abi_Type **)local_9e0.elem;
                    if (piVar7 == (internal_abi_Type *)0x0) {
                      sVar44.len = iVar21;
                      sVar44.str = (char *)puVar24;
                    }
                    else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                      a0_11.len = iVar21;
                      a0_11.str = (char *)puVar24;
                      sVar44 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_11,
                                          **(string **)((int)local_9e0.elem + 8));
                    }
                    else {
                      sVar44.len = iVar21;
                      sVar44.str = (char *)puVar24;
                    }
                    local_bb0 = sVar44.len;
                    local_a50 = (uint8 *)sVar44.str;
                    runtime::runtime_mapiternext(&local_9e0);
                    iVar21 = local_bb0;
                    puVar24 = local_a50;
                  }
                  iVar22 = local_ba8;
                  iVar21 = local_ba0;
                  paVar26 = local_a30;
                }
              }
            }
            paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                       *)&(paVar26->Message).Content;
            iVar22 = iVar22 + 1;
          }
        }
      }
      substr_00.len = 2;
      substr_00.str = "<<";
      iVar22 = strings::strings_Index(s_00,substr_00);
      bVar31 = -1 < iVar22;
    }
    if (bVar31) {
      if ((local_a18->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex(0,local_a18,0);
      }
      paVar26 = (local_a18->Choices).array;
      piVar2 = (internal_abi_SliceType *)(paVar26->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e0faca:
        s = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar2->Type).Hash;
        psVar3 = (paVar26->Message).Content.data;
        if (uVar1 == 0x778cdb8) {
          if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0faca;
          s = *psVar3;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e0faca;
          paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)psVar3->str;
          iVar21 = psVar3->len;
          iVar22 = 0;
          s = (string)ZEXT816(0);
          local_ba0 = iVar21;
          while( true ) {
            if (iVar21 <= iVar22) break;
            piVar6 = (internal_abi_MapType *)(paVar26->Message).Role.str;
            if (piVar6 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar6->Type).Hash;
              prVar30 = (runtime_hmap *)(paVar26->Message).Role.len;
              local_ba8 = iVar22;
              local_a30 = paVar26;
              if (uVar1 == 0x778cdb8) {
                if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                  s = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s,*(string *)prVar30);
                  iVar22 = local_ba8;
                  iVar21 = local_ba0;
                  paVar26 = local_a30;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                if (piVar6 == &map_string_interface______Map_type) {
                  local_c90 = s.len;
                  local_ad8 = s.str;
                  runtime::runtime_duffzero_0047438b(&local_a00);
                  runtime::runtime_mapiterinit
                            (&map_string_interface______Map_type,prVar30,&local_9e0);
                  iVar21 = local_c90;
                  puVar24 = (uint8 *)local_ad8;
                  while (s.len = iVar21, s.str = (char *)puVar24,
                        local_9e0.key != (unsafe_Pointer)0x0) {
                    piVar7 = *(internal_abi_Type **)local_9e0.elem;
                    if (piVar7 == (internal_abi_Type *)0x0) {
                      sVar43.len = iVar21;
                      sVar43.str = (char *)puVar24;
                    }
                    else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                      a0_10.len = iVar21;
                      a0_10.str = (char *)puVar24;
                      sVar43 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_10,
                                          **(string **)((int)local_9e0.elem + 8));
                    }
                    else {
                      sVar43.len = iVar21;
                      sVar43.str = (char *)puVar24;
                    }
                    local_bb0 = sVar43.len;
                    local_a50 = (uint8 *)sVar43.str;
                    runtime::runtime_mapiternext(&local_9e0);
                    iVar21 = local_bb0;
                    puVar24 = local_a50;
                  }
                  iVar22 = local_ba8;
                  iVar21 = local_ba0;
                  paVar26 = local_a30;
                }
              }
            }
            paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                       *)&(paVar26->Message).Content;
            iVar22 = iVar22 + 1;
          }
        }
      }
      substr.len = 2;
      substr.str = ">>";
      iVar22 = strings::strings_Index(s,substr);
      bVar31 = -1 < iVar22;
    }
    else {
      bVar31 = false;
    }
    if (bVar31) {
                    /* Unresolved local var: string potVal@[???] */
      if ((local_a18->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex(0,local_a18,0);
      }
      paVar26 = (local_a18->Choices).array;
      piVar2 = (internal_abi_SliceType *)(paVar26->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 != (internal_abi_SliceType *)0x0) {
        uVar1 = (piVar2->Type).Hash;
        puVar5 = (paVar26->Message).Content.data;
        if (((uVar1 != 0x778cdb8) && (uVar1 == 0xd99de76)) &&
           (piVar2 == &__interface______Slice_type)) {
          paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)*puVar5;
          iVar21 = puVar5[1];
          iVar22 = 0;
          a0_01 = (string)ZEXT816(0);
          local_ba0 = iVar21;
          while( true ) {
            if (iVar21 <= iVar22) break;
            piVar6 = (internal_abi_MapType *)(paVar26->Message).Role.str;
            if (piVar6 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar6->Type).Hash;
              prVar30 = (runtime_hmap *)(paVar26->Message).Role.len;
              local_ba8 = iVar22;
              local_a30 = paVar26;
              if (uVar1 == 0x778cdb8) {
                if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                  a0_01 = runtime::runtime_concatstring2
                                    ((runtime_tmpBuf *)0x0,a0_01,*(string *)prVar30);
                  iVar22 = local_ba8;
                  iVar21 = local_ba0;
                  paVar26 = local_a30;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                if (piVar6 == &map_string_interface______Map_type) {
                  local_c98 = a0_01.len;
                  local_ae0 = a0_01.str;
                  runtime::runtime_duffzero_0047438b(&local_a00);
                  runtime::runtime_mapiterinit
                            (&map_string_interface______Map_type,prVar30,&local_9e0);
                  iVar21 = local_c98;
                  puVar24 = (uint8 *)local_ae0;
                  while (a0_01.len = iVar21, a0_01.str = (char *)puVar24,
                        local_9e0.key != (unsafe_Pointer)0x0) {
                    piVar7 = *(internal_abi_Type **)local_9e0.elem;
                    if (piVar7 == (internal_abi_Type *)0x0) {
                      sVar42.len = iVar21;
                      sVar42.str = (char *)puVar24;
                    }
                    else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                      a0_09.len = iVar21;
                      a0_09.str = (char *)puVar24;
                      sVar42 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_09,
                                          **(string **)((int)local_9e0.elem + 8));
                    }
                    else {
                      sVar42.len = iVar21;
                      sVar42.str = (char *)puVar24;
                    }
                    local_bb0 = sVar42.len;
                    local_a50 = (uint8 *)sVar42.str;
                    runtime::runtime_mapiternext(&local_9e0);
                    iVar21 = local_bb0;
                    puVar24 = local_a50;
                  }
                  iVar22 = local_ba8;
                  iVar21 = local_ba0;
                  paVar26 = local_a30;
                }
              }
            }
            paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                       *)&(paVar26->Message).Content;
            iVar22 = iVar22 + 1;
          }
        }
      }
      vVar10.data = in_stack_fffffffffffff108;
      vVar10.tab = in_stack_fffffffffffff100;
      sVar11.len = in_stack_fffffffffffff118;
      sVar11.str = in_stack_fffffffffffff110;
      mVar54 = (*((paStack0000000000000160->potApi).tab)->GetResult)
                         ((paStack0000000000000160->potApi).data,vVar10,sVar11);
      if (mVar54.~r1.tab != (error_itab *)0x0) {
        c_37.data = pvStack0000000000000170;
        c_37.tab = prStack0000000000000168;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       replyPotErr@[???] */
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_37);
        if (sVar41.len == 0) {
          local_c58 = 0;
          local_c70 = 0;
          local_ab8 = (uint8 *)0x0;
        }
        else {
          c_38.data = pvStack0000000000000170;
          c_38.tab = prStack0000000000000168;
          sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_38);
          _Var46 = runtime::runtime_stringtoslicebyte(&local_b58,(string)sVar41);
          bVar15 = encoding/json::encoding_json_Valid(_Var46);
          if (bVar15) {
            c_39.data = pvStack0000000000000170;
            c_39.tab = prStack0000000000000168;
            sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_39);
            _Var46 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar41);
            local_c58 = _Var46.cap;
            local_c70 = _Var46.len;
            local_ab8 = _Var46.array;
          }
          else {
            local_c58 = 0;
            local_c70 = 0;
            local_ab8 = (uint8 *)0x0;
          }
        }
        c_40.data = pvStack0000000000000170;
        c_40.tab = prStack0000000000000168;
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_40);
        if (sVar41.len == 0) {
          local_c10 = 0;
          local_c28 = 0;
          local_a98 = (uint8 *)0x0;
        }
        else {
          c_41.data = pvStack0000000000000170;
          c_41.tab = prStack0000000000000168;
          sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_41);
          _Var46 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar41);
          local_c10 = _Var46.cap;
          local_c28 = _Var46.len;
          local_a98 = _Var46.array;
        }
        c_42.data = pvStack0000000000000170;
        c_42.tab = prStack0000000000000168;
        local_ba0 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_42);
        c_43.data = pvStack0000000000000170;
        c_43.tab = prStack0000000000000168;
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_43);
        local_ba8 = sVar41.len;
        local_a38 = sVar41.str;
        c_44.data = pvStack0000000000000170;
        c_44.tab = prStack0000000000000168;
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_44);
        local_bb0 = sVar41.len;
        local_a50 = sVar41.str;
        c_45.data = pvStack0000000000000170;
        c_45.tab = prStack0000000000000168;
        sVar41.len = 0x11;
        sVar41.str = (uint8 *)"completion_tokens";
        local_bb8 = (error_itab *)
                    app_internal_web_service_chat_service_getTraceFieldDataInt(c_45,sVar41);
        c_46.data = pvStack0000000000000170;
        c_46.tab = prStack0000000000000168;
        field_05.len = 0xd;
        field_05.str = (uint8 *)"prompt_tokens";
        local_bc0 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_46,field_05);
        c_47.data = pvStack0000000000000170;
        c_47.tab = prStack0000000000000168;
        field_06.len = 0xc;
        field_06.str = (uint8 *)"total_tokens";
        local_bc8 = (unsafe_Pointer)
                    app_internal_web_service_chat_service_getTraceFieldDataInt(c_47,field_06);
        c_48.data = pvStack0000000000000170;
        c_48.tab = prStack0000000000000168;
        local_bd0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_48);
        c_49.data = pvStack0000000000000170;
        c_49.tab = prStack0000000000000168;
        local_bd8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_49);
        c_50.data = pvStack0000000000000170;
        c_50.tab = prStack0000000000000168;
        iVar21 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_50);
        local_bd8 = local_bd8 - iVar21;
        local_7d8 = piVar32;
        uStack_7d0 = uVar33;
        runtime::runtime_duffzero_00474374(&local_7f0);
        local_7c0 = local_ba0;
        local_7b8 = local_a38;
        local_7b0 = local_ba8;
        local_7a8 = local_a50;
        local_7a0 = local_bb0;
        local_7d8 = (internal_abi_Type *)
                    runtime::runtime_newobject
                              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                ::
                                _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices___Array_type
                                .Type);
        local_7d8->PtrBytes = 9;
        (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
           *)&local_7d8->Size_)->Message).Role.str = &DAT_010f6ffe;
        ((interface___ *)&local_7d8->Hash)->tab = (interface____itab *)&string___String_type;
        local_7d8->Equal = (func_unsafe_Pointer__unsafe_Pointer__bool *)&::gostr_HAN_;
        uStack_7d0 = 1;
        local_7c8 = 1;
        local_788 = (int)local_bb8;
        local_780 = local_bc0;
        local_778 = (int)local_bc8;
        local_770 = local_bd0;
        local_768 = local_bd8;
        local_760 = local_ab8;
        local_758 = local_c70;
        local_750 = local_c58;
        local_748 = local_a98;
        local_740 = local_c28;
        local_738 = local_c10;
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"reply_rst",9,&string___String_type,&::gostr_HAN_);
        pvVar17 = runtime::runtime_convT
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                              .Type,&local_7d8);
        v_02.data = pvVar17;
        v_02.tab = (interface____itab *)
                   &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
        ;
        mVar48 = encoding/json::encoding_json_Marshal(v_02);
        local_cd8 = mVar48.~r0.cap;
        local_cf0 = mVar48.~r0.len;
        local_b28 = mVar48.~r0.array;
        sVar35 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b28,local_cf0);
        pvVar17 = runtime::runtime_convTstring(sVar35);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar17);
        c_51.data = pvStack0000000000000170;
        c_51.tab = prStack0000000000000168;
        local_a68 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_51);
        sVar41 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (paStack0000000000000160);
        local_a10 = piVar32;
        psStack_a08 = (string *)uVar33;
        psStack_a08 = runtime::runtime_convTstring((string)sVar41);
        local_a10 = &string___String_type;
        _Var63.len = 1;
        _Var63.array = (interface___ *)&local_a10;
        _Var63.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a68,_Var63);
        c_52.data = pvStack0000000000000170;
        c_52.tab = prStack0000000000000168;
        pgVar19 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_52);
        local_a00 = &string___String_type;
        psStack_9f8 = &gostr_completions_response_;
        local_9f0 = &string___String_type;
        psStack_9e8 = &::gostr_HAN_;
        _Var64.len = 2;
        _Var64.array = (interface___ *)&local_a00;
        _Var64.cap = 2;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar19,_Var64);
        mVar55.~r0.len = local_cf0;
        mVar55.~r0.array = local_b28;
        mVar55.~r0.cap = local_cd8;
        mVar55.~r1.tab = (runtime_itab *)0x0;
        mVar55.~r1.data = (void *)0x0;
        mVar55.~r2 = 0;
        return mVar55;
      }
      c_36.data = pvStack0000000000000170;
      c_36.tab = prStack0000000000000168;
      potVal.len = 0xb;
      potVal.str = (uint8 *)"all_outputs";
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_PotVarString(c_36,potVal);
      if (sVar41.len != 0) {
        pvVar17 = runtime::runtime_convTstring((string)sVar41);
        if ((local_a18->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(0,local_a18,0);
        }
        paVar26 = (local_a18->Choices).array;
        (paVar26->Message).Content.tab = (interface____itab *)&string___String_type;
        (paVar26->Message).Content.data = pvVar17;
      }
    }
  }
  pvVar17 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                        .Type,local_a18);
  v.data = pvVar17;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
  ;
  mVar48 = encoding/json::encoding_json_Marshal(v);
  local_ba8 = mVar48.~r0.cap;
  local_ba0 = mVar48.~r0.len;
  local_a28 = mVar48.~r0.array;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponseChoices
                       val@[???] */
  paVar26 = (local_a18->Choices).array;
  local_bb0 = (local_a18->Choices).len;
  iVar28 = 0;
  sVar36 = (string)ZEXT816(0);
  local_cc0 = 0;
  local_b08 = (char *)0x0;
  iVar21 = 0;
  pcVar29 = (char *)0x0;
  while( true ) {
    local_cd0 = sVar36.len;
    local_b20 = sVar36.str;
    if (local_bb0 <= iVar28) break;
    local_c50 = iVar28;
    local_a30 = paVar26;
    runtime::runtime_duffcopy_004746c2(local_910,paVar26);
    a0.len = iVar21;
    a0.str = pcVar29;
    if (iVar28 != 0) {
      a1_00.len = 1;
      a1_00.str = "|";
      a0_02.len = iVar21;
      a0_02.str = pcVar29;
      a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_02,a1_00);
    }
    local_cb8 = a0.len;
    local_b00 = a0.str;
    if (local_900 == (internal_abi_SliceType *)&string___String_type) {
      bVar15 = runtime::runtime_efaceeq(&string___String_type,local_8f8,&DAT_01af1490);
      a0.len = local_cb8;
      a0.str = local_b00;
      if (!bVar15) goto LAB_00e0d9bd;
      sVar36.len = local_cd0;
      sVar36.str = local_b20;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    }
    else {
LAB_00e0d9bd:
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      sVar13 = a0;
      if (local_900 == (internal_abi_SliceType *)0x0) {
LAB_00e0da7d:
        uVar27 = 0;
        auVar14._8_8_ = 0;
        auVar14._0_8_ = local_ca0;
        a0_00 = (string)(auVar14 << 0x40);
      }
      else {
        uVar1 = (local_900->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (local_900 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0da7d;
          uVar27 = local_8f8->len;
          a0_00.len = local_ca0;
          a0_00.str = local_8f8->str;
        }
        else {
          if ((uVar1 != 0xd99de76) || (local_900 != &__interface______Slice_type))
          goto LAB_00e0da7d;
          piVar25 = (int *)local_8f8->str;
          peVar20 = (error_itab *)local_8f8->len;
          local_bc8 = (unsafe_Pointer)0x0;
          a0_00 = (string)ZEXT816(0);
          local_bb8 = peVar20;
          while( true ) {
            local_ca0 = a0_00.len;
            local_ae8 = a0_00.str;
            local_cb8 = sVar13.len;
            local_b00 = sVar13.str;
            if ((int)peVar20 <= (int)local_bc8) break;
            piVar6 = (internal_abi_MapType *)*piVar25;
            if (piVar6 == (internal_abi_MapType *)0x0) {
LAB_00e0f91a:
            }
            else {
              uVar1 = (piVar6->Type).Hash;
              prVar30 = (runtime_hmap *)piVar25[1];
              local_a78 = piVar25;
              if (uVar1 == 0x778cdb8) {
                if (piVar6 != (internal_abi_MapType *)&string___String_type) goto LAB_00e0f91a;
                a0_00 = runtime::runtime_concatstring2
                                  ((runtime_tmpBuf *)0x0,a0_00,*(string *)prVar30);
                a0.len = local_cb8;
                a0.str = local_b00;
                peVar20 = local_bb8;
                piVar25 = local_a78;
                sVar13 = a0;
              }
              else {
                if ((uVar1 != 0x38a195a4) || (piVar6 != &map_string_interface______Map_type))
                goto LAB_00e0f91a;
                runtime::runtime_duffzero_0047438b(&local_a00);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar30,&local_9e0)
                ;
                while( true ) {
                  a0_00.len = local_ca0;
                  a0_00.str = local_ae8;
                  sVar13.len = local_cb8;
                  sVar13.str = local_b00;
                  if (local_9e0.key == (unsafe_Pointer)0x0) break;
                  piVar7 = *(internal_abi_Type **)local_9e0.elem;
                  if (piVar7 == (internal_abi_Type *)0x0) {
                    sVar40.len = local_ca0;
                    sVar40.str = local_ae8;
                  }
                  else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                    a0_08.len = local_ca0;
                    a0_08.str = local_ae8;
                    sVar40 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_08,
                                        **(string **)((int)local_9e0.elem + 8));
                  }
                  else {
                    sVar40.len = local_ca0;
                    sVar40.str = local_ae8;
                  }
                  local_ca0 = sVar40.len;
                  local_ae8 = sVar40.str;
                  runtime::runtime_mapiternext(&local_9e0);
                }
                a0.len = local_cb8;
                a0.str = local_b00;
                peVar20 = local_bb8;
                piVar25 = local_a78;
              }
            }
            piVar25 = piVar25 + 2;
            local_bc8 = (unsafe_Pointer)((int)local_bc8 + 1);
          }
          uVar27 = local_ca0;
        }
      }
      local_ca0 = a0_00.len;
      local_ae8 = a0_00.str;
      local_cb8 = sVar13.len;
      local_b00 = sVar13.str;
      a1_01.len = uVar27;
      a1_01.str = local_ae8;
      sVar34 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1_01);
      if (local_900 == (internal_abi_SliceType *)0x0) {
LAB_00e0db2d:
        a1 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (local_900->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (local_900 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0db2d;
          a1 = *local_8f8;
        }
        else {
          if ((uVar1 != 0xd99de76) || (local_900 != &__interface______Slice_type))
          goto LAB_00e0db2d;
          piVar25 = (int *)local_8f8->str;
          peVar20 = (error_itab *)local_8f8->len;
          pvVar17 = (unsafe_Pointer)0x0;
          a1 = (string)ZEXT816(0);
          local_bb8 = peVar20;
          while( true ) {
            local_cb8 = sVar34.len;
            local_b00 = sVar34.str;
            if ((int)peVar20 <= (int)pvVar17) break;
            piVar6 = (internal_abi_MapType *)*piVar25;
            if (piVar6 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar6->Type).Hash;
              prVar30 = (runtime_hmap *)piVar25[1];
              local_bc8 = pvVar17;
              local_a78 = piVar25;
              if (uVar1 == 0x778cdb8) {
                if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                  a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)prVar30);
                  sVar34.len = local_cb8;
                  sVar34.str = local_b00;
                  pvVar17 = local_bc8;
                  piVar25 = local_a78;
                  peVar20 = local_bb8;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                if (piVar6 == &map_string_interface______Map_type) {
                  local_ca8 = a1.len;
                  local_af0 = a1.str;
                  runtime::runtime_duffzero_0047438b(&local_a00);
                  runtime::runtime_mapiterinit
                            (&map_string_interface______Map_type,prVar30,&local_9e0);
                  iVar21 = local_ca8;
                  puVar24 = (uint8 *)local_af0;
                  while( true ) {
                    sVar34.len = local_cb8;
                    sVar34.str = local_b00;
                    a1.len = iVar21;
                    a1.str = (char *)puVar24;
                    if (local_9e0.key == (unsafe_Pointer)0x0) break;
                    piVar7 = *(internal_abi_Type **)local_9e0.elem;
                    if (piVar7 == (internal_abi_Type *)0x0) {
                      sVar39.len = iVar21;
                      sVar39.str = (char *)puVar24;
                    }
                    else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                      a0_07.len = iVar21;
                      a0_07.str = (char *)puVar24;
                      sVar39 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_07,
                                          **(string **)((int)local_9e0.elem + 8));
                    }
                    else {
                      sVar39.len = iVar21;
                      sVar39.str = (char *)puVar24;
                    }
                    local_bd0 = sVar39.len;
                    local_a50 = (uint8 *)sVar39.str;
                    runtime::runtime_mapiternext(&local_9e0);
                    iVar21 = local_bd0;
                    puVar24 = local_a50;
                  }
                  pvVar17 = local_bc8;
                  piVar25 = local_a78;
                  peVar20 = local_bb8;
                }
              }
            }
            piVar25 = piVar25 + 2;
            pvVar17 = (unsafe_Pointer)((int)pvVar17 + 1);
          }
        }
      }
      local_cb8 = sVar34.len;
      local_b00 = sVar34.str;
      a0_03.len = local_cc0;
      a0_03.str = local_b08;
      sVar35 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_03,a1);
      local_cc0 = sVar35.len;
      local_b08 = sVar35.str;
      a0_04.len = local_cd0;
      a0_04.str = local_b20;
      sVar36 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_04,local_8f0);
    }
    paVar26 = local_a30 + 1;
    iVar28 = local_c50 + 1;
    iVar21 = local_cb8;
    pcVar29 = local_b00;
  }
  ctx.data = pvStack0000000000000170;
  ctx.tab = prStack0000000000000168;
  local_bc0 = iVar21;
  local_a38 = (uint8 *)pcVar29;
  bVar31 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar31) {
    sVar35 = strconv::strconv_FormatInt(0,10);
    pvVar17 = runtime::runtime_convTstring(sVar35);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"status",6,&string___String_type,pvVar17);
    val.len = local_bc0;
    val.str = (char *)local_a38;
    pvVar17 = runtime::runtime_convTstring(val);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"reply",5,&string___String_type,pvVar17);
    val_00.len = local_cd0;
    val_00.str = local_b20;
    pvVar17 = runtime::runtime_convTstring(val_00);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"reasoning_content",0x11,&string___String_type,pvVar17);
    a1_02.len = local_cd0;
    a1_02.str = local_b20;
    a0_05.len = local_cc0;
    a0_05.str = local_b08;
    runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_05,a1_02);
    app_internal_web_service_chat_service___service__getCompletionTokens(paStack0000000000000160);
  }
  paVar23 = local_a18;
  if (((local_a18->Choices).len != 0) &&
     ((((local_a18->Choices).array)->Message).ToolCalls.len != 0)) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.AgentBehaviorResponse
                       * behaviorResp@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service/entity.BehaviorSecurityItemTraceStruct
                       * preTool@[???]
                       Unresolved local var: []string behaviorAbilityList@[???]
                       Unresolved local var: error behaviorErr@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       assistantMsg@[???] */
    runtime::runtime_duffzero_00474386(&local_9e0.bucket);
    local_980 = &DAT_010f6ffe;
    local_978 = 9;
    if ((paVar23->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,&DAT_010f6ffe,0);
    }
    paVar26 = (paVar23->Choices).array;
    local_938 = (paVar26->Message).ToolCalls.array;
    local_930 = (paVar26->Message).ToolCalls.len;
    local_928 = (paVar26->Message).ToolCalls.cap;
    local_a80 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                app_internal_web_service_chat_service_defaultBehaviorAuditAbility.array;
    local_bf8 = (unsafe_Pointer)
                app_internal_web_service_chat_service_defaultBehaviorAuditAbility.len;
    local_bf0 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.cap;
                    /* Unresolved local var: error cfgErr@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    runtime::runtime_duffzero_004742f8(local_208);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_208,auStackY_f80 + 0x80);
    runtime::runtime_duffcopy_00474580(local_408,local_208);
    if (extraout_RAX == 0) {
      if (local_290 == (unsafe_Pointer)0x0) {
        local_bf8 = (unsafe_Pointer)
                    app_internal_web_service_chat_service_defaultBehaviorAuditAbility.len;
        local_bf0 = app_internal_web_service_chat_service_defaultBehaviorAuditAbility.cap;
        local_a80 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                    app_internal_web_service_chat_service_defaultBehaviorAuditAbility.array;
      }
      else {
        local_bf8 = local_290;
        local_bf0 = local_288;
        local_a80 = local_298;
      }
    }
    dest = runtime::runtime_newobject
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                       .Type);
    runtime::runtime_duffcopy_004746de(dest,&local_980);
    vVar9.data = local_bf8;
    vVar9.tab = local_a80;
    _Var12.len = in_stack_fffffffffffff118;
    _Var12.array = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                    *)local_bf0;
    _Var12.cap = in_stack_fffffffffffff120;
    mVar45 = (*((paStack0000000000000160->admManageApi).tab)->ReportAgentBehavior)
                       ((paStack0000000000000160->admManageApi).data,vVar9,_Var12,
                        in_stack_fffffffffffff128,in_stack_fffffffffffff138);
    local_c00 = mVar45.~r1.tab;
    local_a88 = mVar45.~r0;
    local_b18 = runtime::runtime_newobject
                          (&app/internal/web/service/chat_service/entity::
                            app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct___Struct_type
                            .Type);
    dest_00 = *runtime::runtime_newobject
                         (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                           .Type);
    runtime::runtime_duffcopy_004746de(dest_00,&local_980);
    (local_b18->Payload).len = 1;
    (local_b18->Payload).cap = 1;
    (local_b18->Payload).array = dest_00;
    if ((local_c00 == (error_itab *)0x0) &&
       (local_a88 !=
        (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
         *)0x0)) {
      pcVar29 = (local_a88->Data).Action.str;
      (local_b18->Action).len = (local_a88->Data).Action.len;
      (local_b18->Action).str = pcVar29;
      pcVar29 = (local_a88->Data).Reason.str;
      (local_b18->HitInfo).len = (local_a88->Data).Reason.len;
      (local_b18->HitInfo).str = pcVar29;
      iVar22 = (local_a88->Data).RiskType.cap;
      psVar3 = (local_a88->Data).RiskType.array;
      (local_b18->RiskType).len = (local_a88->Data).RiskType.len;
      (local_b18->RiskType).cap = iVar22;
      (local_b18->RiskType).array = psVar3;
      local_b18->RiskLevel = (local_a88->Data).RiskLevelCode;
    }
    ctx_00.data = pvStack0000000000000170;
    ctx_00.tab = prStack0000000000000168;
    bVar31 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00);
    if (!bVar31) {
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"behavior_pre_tool",0x11,
                 &app/internal/web/service/chat_service/entity::
                  _app_internal_web_service_chat_service_entity_BehaviorSecurityItemTraceStruct___Pointer_type
                 ,local_b18);
    }
    if ((((local_c00 == (error_itab *)0x0) &&
         (local_a88 !=
          (app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_AgentBehaviorResponse
           *)0x0)) && ((local_a88->Data).Action.len == 5)) &&
       ((psVar4 = (sdword *)(local_a88->Data).Action.str, *psVar4 == 0x434f4c42 &&
        ((char)psVar4[1] == 'K')))) {
      c_00.data = pvStack0000000000000170;
      c_00.tab = prStack0000000000000168;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: string blockMsg@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       replyBlock@[???] */
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_00);
      if (sVar41.len == 0) {
        local_c60 = 0;
        local_c78 = 0;
        local_ac0 = (uint8 *)0x0;
      }
      else {
        c_01.data = pvStack0000000000000170;
        c_01.tab = prStack0000000000000168;
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_01);
        _Var46 = runtime::runtime_stringtoslicebyte(&local_b78,(string)sVar41);
        bVar15 = encoding/json::encoding_json_Valid(_Var46);
        if (bVar15) {
          c_02.data = pvStack0000000000000170;
          c_02.tab = prStack0000000000000168;
          sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_02);
          _Var46 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar41);
          local_c60 = _Var46.cap;
          local_c78 = _Var46.len;
          local_ac0 = _Var46.array;
        }
        else {
          local_c60 = 0;
          local_c78 = 0;
          local_ac0 = (uint8 *)0x0;
        }
      }
      c_03.data = pvStack0000000000000170;
      c_03.tab = prStack0000000000000168;
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_03);
      if (sVar41.len == 0) {
        local_c18 = 0;
        local_c30 = 0;
        local_aa0 = (uint8 *)0x0;
      }
      else {
        c_04.data = pvStack0000000000000170;
        c_04.tab = prStack0000000000000168;
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_04);
        _Var46 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar41);
        local_c18 = _Var46.cap;
        local_c30 = _Var46.len;
        local_aa0 = _Var46.array;
      }
      local_a90 = (local_a88->Data).Reason.str;
      local_c08 = (local_a88->Data).Reason.len;
      local_ba0 = (local_a88->Data).ActionMsg.len;
      local_a38 = (uint8 *)(local_a88->Data).ActionMsg.str;
      c_05.data = pvStack0000000000000170;
      c_05.tab = prStack0000000000000168;
      local_ba8 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_05);
      c_06.data = pvStack0000000000000170;
      c_06.tab = prStack0000000000000168;
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_06);
      local_bb0 = sVar41.len;
      local_a50 = sVar41.str;
      c_07.data = pvStack0000000000000170;
      c_07.tab = prStack0000000000000168;
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_07);
      local_bb8 = (error_itab *)sVar41.len;
      local_a58 = sVar41.str;
      c_08.data = pvStack0000000000000170;
      c_08.tab = prStack0000000000000168;
      field.len = 0x11;
      field.str = (uint8 *)"completion_tokens";
      local_bc0 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_08,field);
      c_09.data = pvStack0000000000000170;
      c_09.tab = prStack0000000000000168;
      field_00.len = 0xd;
      field_00.str = (uint8 *)"prompt_tokens";
      local_bc8 = (unsafe_Pointer)
                  app_internal_web_service_chat_service_getTraceFieldDataInt(c_09,field_00);
      c_10.data = pvStack0000000000000170;
      c_10.tab = prStack0000000000000168;
      field_01.len = 0xc;
      field_01.str = (uint8 *)"total_tokens";
      local_bd0 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_10,field_01);
      c_11.data = pvStack0000000000000170;
      c_11.tab = prStack0000000000000168;
      local_bd8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_11);
      c_12.data = pvStack0000000000000170;
      c_12.tab = prStack0000000000000168;
      local_be0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_12);
      c_13.data = pvStack0000000000000170;
      c_13.tab = prStack0000000000000168;
      local_be8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_13);
      local_730 = piVar32;
      uStack_728 = uVar33;
      runtime::runtime_duffzero_00474374(&local_748);
      local_718 = local_ba8;
      local_710 = local_a50;
      local_708 = local_bb0;
      local_700 = local_a58;
      local_6f8 = (int)local_bb8;
      local_a60 = (internal_abi_Type *)
                  runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices___Array_type
                              .Type);
      local_a60->PtrBytes = 9;
      (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
         *)&local_a60->Size_)->Message).Role.str = &DAT_010f6ffe;
      local_ba8 = local_be0 - local_be8;
      if (local_ba0 != 0) {
        local_a90 = (char *)local_a38;
        local_c08 = local_ba0;
      }
      val_01.len = local_c08;
      val_01.str = local_a90;
      pfVar18 = runtime::runtime_convTstring(val_01);
      ((interface___ *)&local_a60->Hash)->tab = (interface____itab *)&string___String_type;
      local_a60->Equal = pfVar18;
      local_a60[2].PtrBytes = 0xe;
      local_a60[2].Size_ = (uintptr)"content_filter";
      local_730 = local_a60;
      uStack_728 = 1;
      local_720 = 1;
      local_6e0 = local_bc0;
      local_6d8 = (int)local_bc8;
      local_6d0 = local_bd0;
      local_6c8 = local_bd8;
      local_6c0 = local_ba8;
      local_6b8 = local_ac0;
      local_6b0 = local_c78;
      local_6a8 = local_c60;
      local_6a0 = local_aa0;
      local_698 = local_c30;
      local_690 = local_c18;
      val_02.len = local_c08;
      val_02.str = local_a90;
      pvVar17 = runtime::runtime_convTstring(val_02);
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar17);
      pvVar17 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                            .Type,&local_730);
      v_00.data = pvVar17;
      v_00.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
      ;
      mVar48 = encoding/json::encoding_json_Marshal(v_00);
      local_ce0 = mVar48.~r0.cap;
      local_cf8 = mVar48.~r0.len;
      local_b30 = mVar48.~r0.array;
      sVar35 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b30,local_cf8);
      pvVar17 = runtime::runtime_convTstring(sVar35);
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar17);
      c_14.data = pvStack0000000000000170;
      c_14.tab = prStack0000000000000168;
      local_a68 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_14);
      sVar41 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                         (paStack0000000000000160);
      local_a10 = piVar32;
      psStack_a08 = (string *)uVar33;
      psStack_a08 = runtime::runtime_convTstring((string)sVar41);
      local_a10 = &string___String_type;
      _Var56.len = 1;
      _Var56.array = (interface___ *)&local_a10;
      _Var56.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a68,_Var56);
      c_15.data = pvStack0000000000000170;
      c_15.tab = prStack0000000000000168;
      pgVar19 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_15);
      local_a10 = &string___String_type;
      psStack_a08 = &gostr_completions_response__tool_call_b;
      _Var57.len = 1;
      _Var57.array = (interface___ *)&local_a10;
      _Var57.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar19,_Var57);
      mVar50.~r0.len = local_cf8;
      mVar50.~r0.array = local_b30;
      mVar50.~r0.cap = local_ce0;
      mVar50.~r1.tab = (runtime_itab *)0x0;
      mVar50.~r1.data = (void *)0x0;
      mVar50.~r2 = 0;
      return mVar50;
    }
  }
  c_16.data = pvStack0000000000000170;
  c_16.tab = prStack0000000000000168;
  bVar31 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                     (c_16,*(bool *)in_stack_00000120);
  if (bVar31) {
                    /* Unresolved local var: bool isHit@[???]
                       Unresolved local var: bool isMask@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: encoding/json.RawMessage replyNew@[???]
                       Unresolved local var: error err@[???] */
    mVar65 = app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream
                       (paStack0000000000000160);
    local_ab0 = CONCAT62((int6)((uint)extraout_R9 >> 0x10),mVar65.~r4._6_2_);
    local_c40 = mVar65._40_8_;
    if (local_c40 != 0) {
      ctx_02.data = pvStack0000000000000170;
      ctx_02.tab = prStack0000000000000168;
      local_c48 = extraout_R10;
      bVar31 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_02);
      if (!bVar31) {
        sVar35 = strconv::strconv_FormatInt(local_c48,10);
        pvVar17 = runtime::runtime_convTstring(sVar35);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"status",6,&string___String_type,pvVar17);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1148);
        _Var47 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_c48);
        sVar35 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var47.array,_Var47.len);
        pvVar17 = runtime::runtime_convTstring(sVar35);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar17);
        c_33.data = pvStack0000000000000170;
        c_33.tab = prStack0000000000000168;
        local_a68 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_33);
        sVar41 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (paStack0000000000000160);
        local_a10 = piVar32;
        psStack_a08 = (string *)uVar33;
        psStack_a08 = runtime::runtime_convTstring((string)sVar41);
        local_a10 = &string___String_type;
        _Var60.len = 1;
        _Var60.array = (interface___ *)&local_a10;
        _Var60.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a68,_Var60);
      }
      mVar52.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_c48);
      mVar52.~r1.data = (void *)local_ab0;
      mVar52.~r1.tab = (runtime_itab *)local_c40;
      mVar52.~r2 = local_c48;
      return mVar52;
    }
    if (mVar65.~r0 != false) {
      c_17.data = pvStack0000000000000170;
      c_17.tab = prStack0000000000000168;
                    /* Unresolved local var: encoding/json.RawMessage inputMessage@[???]
                       Unresolved local var: encoding/json.RawMessage datasets@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       replySensitive@[???] */
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_17);
      if (sVar41.len == 0) {
        local_c68 = 0;
        local_c80 = 0;
        local_ac8 = (uint8 *)0x0;
      }
      else {
        c_18.data = pvStack0000000000000170;
        c_18.tab = prStack0000000000000168;
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_18);
        _Var46 = runtime::runtime_stringtoslicebyte(&local_b98,(string)sVar41);
        bVar15 = encoding/json::encoding_json_Valid(_Var46);
        if (bVar15) {
          c_19.data = pvStack0000000000000170;
          c_19.tab = prStack0000000000000168;
          sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageOuterString(c_19);
          _Var46 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar41);
          local_c68 = _Var46.cap;
          local_c80 = _Var46.len;
          local_ac8 = _Var46.array;
        }
        else {
          local_c68 = 0;
          local_c80 = 0;
          local_ac8 = (uint8 *)0x0;
        }
      }
      c_20.data = pvStack0000000000000170;
      c_20.tab = prStack0000000000000168;
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_20);
      if (sVar41.len == 0) {
        local_c20 = 0;
        local_c38 = 0;
        local_aa8 = (uint8 *)0x0;
      }
      else {
        c_21.data = pvStack0000000000000170;
        c_21.tab = prStack0000000000000168;
        sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_ResponseDatasetsInfoString(c_21);
        _Var46 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar41);
        local_c20 = _Var46.cap;
        local_c38 = _Var46.len;
        local_aa8 = _Var46.array;
      }
      c_22.data = pvStack0000000000000170;
      c_22.tab = prStack0000000000000168;
      local_ba0 = app/internal/pkg/intid::app_internal_pkg_intid_CreatedInt(c_22);
      c_23.data = pvStack0000000000000170;
      c_23.tab = prStack0000000000000168;
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_23);
      local_ba8 = sVar41.len;
      local_a38 = sVar41.str;
      c_24.data = pvStack0000000000000170;
      c_24.tab = prStack0000000000000168;
      sVar41 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_24);
      local_bb0 = sVar41.len;
      local_a50 = sVar41.str;
      c_25.data = pvStack0000000000000170;
      c_25.tab = prStack0000000000000168;
      field_02.len = 0x11;
      field_02.str = (uint8 *)"completion_tokens";
      local_bb8 = (error_itab *)
                  app_internal_web_service_chat_service_getTraceFieldDataInt(c_25,field_02);
      c_26.data = pvStack0000000000000170;
      c_26.tab = prStack0000000000000168;
      field_03.len = 0xd;
      field_03.str = (uint8 *)"prompt_tokens";
      local_bc0 = app_internal_web_service_chat_service_getTraceFieldDataInt(c_26,field_03);
      c_27.data = pvStack0000000000000170;
      c_27.tab = prStack0000000000000168;
      field_04.len = 0xc;
      field_04.str = (uint8 *)"total_tokens";
      local_bc8 = (unsafe_Pointer)
                  app_internal_web_service_chat_service_getTraceFieldDataInt(c_27,field_04);
      c_28.data = pvStack0000000000000170;
      c_28.tab = prStack0000000000000168;
      local_bd0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_28);
      c_29.data = pvStack0000000000000170;
      c_29.tab = prStack0000000000000168;
      local_bd8 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_29);
      c_30.data = pvStack0000000000000170;
      c_30.tab = prStack0000000000000168;
      iVar21 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_30);
      local_bd8 = local_bd8 - iVar21;
      local_880 = piVar32;
      uStack_878 = uVar33;
      runtime::runtime_duffzero_00474374(local_898);
      local_868 = local_ba0;
      local_860 = local_a38;
      local_858 = local_ba8;
      local_850 = local_a50;
      local_848 = local_bb0;
      local_880 = (internal_abi_Type *)
                  runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices___Array_type
                              .Type);
      local_880->PtrBytes = 9;
      (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
         *)&local_880->Size_)->Message).Role.str = &DAT_010f6ffe;
      ((interface___ *)&local_880->Hash)->tab = (interface____itab *)&string___String_type;
      local_880->Equal = (func_unsafe_Pointer__unsafe_Pointer__bool *)&::gostr_HAN_;
      local_880[2].PtrBytes = 0xe;
      local_880[2].Size_ = (uintptr)"content_filter";
      uStack_878 = 1;
      local_870 = 1;
      local_830 = (int)local_bb8;
      local_828 = local_bc0;
      local_820 = (int)local_bc8;
      local_818 = local_bd0;
      local_810 = local_bd8;
      local_808 = local_ac8;
      local_800 = local_c80;
      local_7f8 = local_c68;
      local_7f0 = local_aa8;
      local_7e8 = local_c38;
      local_7e0 = local_c20;
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"reply_rst",9,&string___String_type,&::gostr_HAN_);
      pvVar17 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                            .Type,&local_880);
      v_01.data = pvVar17;
      v_01.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
      ;
      mVar48 = encoding/json::encoding_json_Marshal(v_01);
      local_ce8 = mVar48.~r0.cap;
      local_d00 = mVar48.~r0.len;
      local_b38 = mVar48.~r0.array;
      sVar35 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_b38,local_d00);
      pvVar17 = runtime::runtime_convTstring(sVar35);
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar17);
      c_31.data = pvStack0000000000000170;
      c_31.tab = prStack0000000000000168;
      local_a68 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_31);
      sVar41 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                         (paStack0000000000000160);
      local_a10 = piVar32;
      psStack_a08 = (string *)uVar33;
      psStack_a08 = runtime::runtime_convTstring((string)sVar41);
      local_a10 = &string___String_type;
      _Var58.len = 1;
      _Var58.array = (interface___ *)&local_a10;
      _Var58.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a68,_Var58);
      c_32.data = pvStack0000000000000170;
      c_32.tab = prStack0000000000000168;
      pgVar19 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_32);
      local_a00 = &string___String_type;
      psStack_9f8 = &gostr_completions_response_;
      local_9f0 = &string___String_type;
      psStack_9e8 = &::gostr_HAN_;
      _Var59.len = 2;
      _Var59.array = (interface___ *)&local_a00;
      _Var59.cap = 2;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(pgVar19,_Var59);
      mVar51.~r0.len = local_d00;
      mVar51.~r0.array = local_b38;
      mVar51.~r0.cap = local_ce8;
      mVar51.~r1.tab = (runtime_itab *)0x0;
      mVar51.~r1.data = (void *)0x0;
      mVar51.~r2 = 0;
      return mVar51;
    }
    local_a70 = local_a28;
    iVar22 = local_ba8;
    local_ba8 = local_ba0;
    if ((mVar65.~r2._6_8_ & 0xff) != 0) {
      local_a70 = mVar65.~r2._14_8_;
      iVar22 = mVar65.~r3._6_8_;
      local_ba8 = mVar65._24_8_;
    }
  }
  else {
    local_a70 = local_a28;
    iVar22 = local_ba8;
    local_ba8 = local_ba0;
  }
  ctx_01.data = pvStack0000000000000170;
  ctx_01.tab = prStack0000000000000168;
  local_ba0 = iVar22;
  bVar31 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_01);
  if (bVar31) goto LAB_00e0f107;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &tmpReplyRst@[???]
                       Unresolved local var: string logInfoRst@[???]
                       Unresolved local var: string logInfoReasoningContent@[???] */
  local_a20 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
  data.len = local_ba8;
  data.array = local_a70;
  data.cap = local_ba0;
  v_04.data = local_a20;
  v_04.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  eVar37 = encoding/json::encoding_json_Unmarshal(data,v_04);
  if ((local_a20->Choices).len == 0) {
    local_cc8 = 0;
    local_b10 = (char *)0x0;
    val_05 = (string)ZEXT816(0);
  }
  else {
    paVar26 = (local_a20->Choices).array;
    piVar2 = (internal_abi_SliceType *)(paVar26->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    paVar23 = local_a20;
    if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e0e991:
      val_05 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar2->Type).Hash;
      psVar3 = (paVar26->Message).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e0e991;
        val_05 = *psVar3;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e0e991;
        paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                   *)psVar3->str;
        iVar21 = psVar3->len;
        peVar20 = (error_itab *)0x0;
        val_05 = (string)ZEXT816(0);
        local_bb0 = iVar21;
        while( true ) {
          eVar37.data = (unsafe_Pointer)val_05.len;
          eVar37.tab = peVar20;
          if (iVar21 <= (int)peVar20) break;
          piVar6 = (internal_abi_MapType *)(paVar26->Message).Role.str;
          if (piVar6 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar6->Type).Hash;
            prVar30 = (runtime_hmap *)(paVar26->Message).Role.len;
            local_bb8 = peVar20;
            local_a30 = paVar26;
            if (uVar1 == 0x778cdb8) {
              if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                val_05 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,val_05,*(string *)prVar30);
                peVar20 = local_bb8;
                paVar23 = local_a20;
                iVar21 = local_bb0;
                paVar26 = local_a30;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar6 == &map_string_interface______Map_type) {
                local_cb0 = (unsafe_Pointer)val_05.len;
                local_af8 = val_05.str;
                runtime::runtime_duffzero_0047438b(&local_a00);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar30,&local_9e0)
                ;
                pvVar17 = local_cb0;
                puVar24 = (uint8 *)local_af8;
                while (val_05.len = (int)pvVar17, val_05.str = (char *)puVar24,
                      local_9e0.key != (unsafe_Pointer)0x0) {
                  piVar7 = *(internal_abi_Type **)local_9e0.elem;
                  if (piVar7 == (internal_abi_Type *)0x0) {
                    sVar38.len = (int)pvVar17;
                    sVar38.str = (char *)puVar24;
                  }
                  else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                    a0_06.len = (int)pvVar17;
                    a0_06.str = (char *)puVar24;
                    sVar38 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_06,
                                        **(string **)((int)local_9e0.elem + 8));
                  }
                  else {
                    sVar38.len = (int)pvVar17;
                    sVar38.str = (char *)puVar24;
                  }
                  local_bc8 = (unsafe_Pointer)sVar38.len;
                  local_a58 = (uint8 *)sVar38.str;
                  runtime::runtime_mapiternext(&local_9e0);
                  pvVar17 = local_bc8;
                  puVar24 = local_a58;
                }
                peVar20 = local_bb8;
                paVar23 = local_a20;
                iVar21 = local_bb0;
                paVar26 = local_a30;
              }
            }
          }
          paVar26 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)&(paVar26->Message).Content;
          peVar20 = (error_itab *)((int)&peVar20->inter + 1);
        }
      }
    }
    if ((paVar23->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,eVar37.data,0,val_05.len,&string___String_type);
    }
    paVar26 = (paVar23->Choices).array;
    local_b10 = (paVar26->Message).ReasoningContent.str;
    local_cc8 = (paVar26->Message).ReasoningContent.len;
  }
  pvVar17 = runtime::runtime_convTstring(val_05);
  (**(code **)&prStack0000000000000168[0xb].hash)
            (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar17);
  val_04.len = local_cc8;
  val_04.str = local_b10;
  pvVar17 = runtime::runtime_convTstring(val_04);
  (**(code **)&prStack0000000000000168[0xb].hash)
            (pvStack0000000000000170,"reasoning_content",0x11,&string___String_type,pvVar17);
  sVar35 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_a70,local_ba8);
  pvVar17 = runtime::runtime_convTstring(sVar35);
  (**(code **)&prStack0000000000000168[0xb].hash)
            (pvStack0000000000000170,"http_res",8,&string___String_type,pvVar17);
  c_35.data = pvStack0000000000000170;
  c_35.tab = prStack0000000000000168;
  local_a68 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_35);
  sVar41 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                     (paStack0000000000000160);
  local_a10 = piVar32;
  psStack_a08 = (string *)uVar33;
  psStack_a08 = runtime::runtime_convTstring((string)sVar41);
  local_a10 = &string___String_type;
  _Var62.len = 1;
  _Var62.array = (interface___ *)&local_a10;
  _Var62.cap = 1;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a68,_Var62);
LAB_00e0f107:
  c_34.data = pvStack0000000000000170;
  c_34.tab = prStack0000000000000168;
  local_a68 = (go_uber_org_zap_SugaredLogger *)
              app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_34);
  local_a00 = &string___String_type;
  psStack_9f8 = &gostr_completions_response_;
  val_03.len = local_bc0;
  val_03.str = (char *)local_a38;
  local_9f0 = piVar32;
  psStack_9e8 = (string *)uVar33;
  psStack_9e8 = runtime::runtime_convTstring(val_03);
  local_9f0 = &string___String_type;
  _Var61.len = 2;
  _Var61.array = (interface___ *)&local_a00;
  _Var61.cap = 2;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_a68,_Var61);
  mVar53.~r0.len = local_ba8;
  mVar53.~r0.array = local_a70;
  mVar53.~r0.cap = local_ba0;
  mVar53.~r1.tab = (runtime_itab *)0x0;
  mVar53.~r1.data = (void *)0x0;
  mVar53.~r2 = 0;
  return mVar53;
}

