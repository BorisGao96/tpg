// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEval  (FUNC-0xdfc300, entry 0xdfc300)


/* WARNING: Removing unreachable block (ram,0x00dfcf79) */
/* WARNING: Removing unreachable block (ram,0x00dfe055) */
/* WARNING: Removing unreachable block (ram,0x00dfccec) */
/* WARNING: Removing unreachable block (ram,0x00dfc40e) */
/* WARNING: Removing unreachable block (ram,0x00dfc3e5) */
/* WARNING: Removing unreachable block (ram,0x00dfcc22) */
/* WARNING: Removing unreachable block (ram,0x00dfdf00) */
/* WARNING: Removing unreachable block (ram,0x00dfe087) */
/* WARNING: Removing unreachable block (ram,0x00dfd057) */
/* WARNING: Removing unreachable block (ram,0x00dfe153) */
/* WARNING: Removing unreachable block (ram,0x00dfc8f4) */
/* WARNING: Removing unreachable block (ram,0x00dfcbe4) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEval(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string streamId,
   app/internal/web/service/chat_service.CompletionsEvalParam params)
   Golang function info: {@address 021e8948 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:805
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEval(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   doProcessQuestionForEval(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionForEval
               (app_internal_web_service_chat_service_service *self)

{
  uint32 uVar1;
  sdword *psVar2;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *paVar3;
  internal_abi_SliceType *piVar4;
  undefined8 *puVar5;
  string *psVar6;
  internal_abi_MapType *piVar7;
  internal_abi_Type *piVar8;
  string sVar9;
  string sVar10;
  string sVar11;
  bool bVar12;
  struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2_chat_service_CompletionsEvalParam__X3_chan_struct_____X4_chan__sse_Event__
  *fn;
  bool bVar13;
  int *piVar14;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices
  (*paaVar15) [1];
  unsafe_Pointer pvVar16;
  app_pkg_r3labs_sse_Event *paVar17;
  undefined1 *puVar18;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
  *paVar19;
  int iVar20;
  unsafe_Pointer in_RCX;
  error_itab *peVar21;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse *paVar22
  ;
  unsafe_Pointer pvVar23;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  error_itab *newLen;
  int in_RSI;
  char *extraout_RSI;
  char *in_RDI;
  int iVar24;
  int64 extraout_R9;
  char *pcVar25;
  internal_abi_MapType *piVar26;
  runtime_hmap *prVar27;
  internal_abi_Type *piVar28;
  unsafe_Pointer pvVar29;
  error eVar30;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  error eVar31;
  any v;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  string val;
  string val_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  any v_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
  string val_01;
  string val_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_01;
  string sVar32;
  string val_03;
  string val_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  string sVar33;
  string a0;
  string sVar34;
  string sVar35;
  string a1;
  string sVar36;
  string a0_00;
  string sVar37;
  error eVar38;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_08;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_09;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_10;
  any v_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_11;
  string val_05;
  string a0_01;
  string sVar39;
  string sVar40;
  string a1_00;
  string sVar41;
  string a0_02;
  string sVar42;
  string a1_01;
  string sVar43;
  string a0_03;
  string sVar44;
  runtime_slice rVar45;
  multireturn___byte_error_ mVar46;
  any v_02;
  any v_03;
  string a1_02;
  any v_04;
  multireturn_int_bool_ mVar47;
  multireturn_bool_bool_string_error_int_ mVar48;
  string a0_04;
  string a0_05;
  string a0_06;
  string a0_07;
  string a0_08;
  string a0_09;
  string a0_10;
  string a0_11;
  string a0_12;
  string a0_13;
  string a0_14;
  string a0_15;
  __interface___ _Var49;
  __interface___ _Var50;
  __interface___ _Var51;
  __interface___ _Var52;
  __interface___ _Var53;
  app_internal_web_service_chat_service_service *self_spill;
  int in_stack_00000010;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  *in_stack_00000018;
  int in_stack_00000020;
  int in_stack_00000028;
  bool *in_stack_00000030;
  int *in_stack_00000038;
  bool *in_stack_00000040;
  app_internal_web_service_chat_service_service *paStack0000000000000048;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000050;
  unsafe_Pointer pvStack0000000000000058;
  char *pcStack0000000000000060;
  int iStack0000000000000068;
  string in_stack_fffffffffffffc20;
  interface___ in_stack_fffffffffffffc30;
  int local_3a0;
  int local_398;
  int local_390;
  int local_388;
  int local_380;
  int local_378;
  int local_370;
  int local_368;
  int local_360;
  int local_358;
  unsafe_Pointer local_350;
  unsafe_Pointer local_348;
  int local_340;
  error_itab *local_338;
  error_itab *local_330;
  unsafe_Pointer local_328;
  unsafe_Pointer local_320;
  undefined1 *local_318;
  int local_310;
  int64 local_308;
  uint local_300;
  error_itab *local_2f8;
  error_itab *local_2f0;
  int local_2e8;
  int local_2e0;
  unsafe_Pointer local_2d8;
  int local_2d0;
  error_itab *local_2c8;
  error_itab *local_2c0;
  error_itab *local_2b8;
  int local_2b0;
  uint16 local_2a8 [4];
  uint8 *local_2a0;
  uint8 *local_298;
  runtime_hchan *local_290;
  runtime_hchan *local_288;
  char *local_280;
  uint8 *local_278;
  runtime_hchan *local_270;
  char *local_268;
  uint8 *local_260;
  char *local_258;
  char *local_250;
  char *local_248;
  char *local_240;
  char *local_238;
  char *local_230;
  char *local_228;
  char *local_220;
  char *local_218;
  int local_210;
  int *local_208;
  int local_200;
  char *local_1f8;
  char *local_1f0;
  char *local_1e8;
  int *local_1e0;
  int *local_1d8;
  go_uber_org_zap_SugaredLogger *local_1d0;
  runtime_hchan *local_1c0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1b8;
  int local_1b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_1a8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_1a0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_198;
  internal_abi_Type *local_190;
  unsafe_Pointer pvStack_188;
  runtime_scase local_180;
  runtime_hchan *local_170;
  unsafe_Pointer pvStack_168;
  internal_abi_Type *local_160;
  string *psStack_158;
  internal_abi_Type *local_150;
  unsafe_Pointer pvStack_148;
  internal_abi_Type *local_140;
  internal_abi_Type *piStack_138;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices
  (*local_130) [1];
  internal_abi_Type *local_128;
  unsafe_Pointer pvStack_120;
  internal_abi_Type *local_118;
  unsafe_Pointer pvStack_110;
  internal_abi_Type *local_108;
  unsafe_Pointer pvStack_100;
  internal_abi_Type *local_f8;
  internal_abi_Type *piStack_f0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices
  (*local_e8) [1];
  internal_abi_Type *local_e0;
  unsafe_Pointer pvStack_d8;
  internal_abi_Type *local_d0;
  unsafe_Pointer pvStack_c8;
  internal_abi_Type *local_c0;
  unsafe_Pointer pvStack_b8;
  internal_abi_Type *local_b0;
  internal_abi_Type *piStack_a8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices
  (*local_a0) [1];
  internal_abi_Type *local_98;
  unsafe_Pointer pvStack_90;
  internal_abi_Type *local_88;
  unsafe_Pointer pvStack_80;
  internal_abi_Type *local_78;
  unsafe_Pointer pvStack_70;
  runtime_hiter local_68;
  
  piVar28 = (internal_abi_Type *)0x0;
  pvVar29 = (unsafe_Pointer)0x0;
  paStack0000000000000048 = self;
  pvStack0000000000000058 = in_RCX;
  pvStack0000000000000050 = in_RBX;
  iStack0000000000000068 = in_RSI;
  pcStack0000000000000060 = in_RDI;
                    /* Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChan@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanOpenai@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanSoModel@[???]
                       Unresolved local var: chan_struct_{} replySigOpenai@[???]
                       Unresolved local var: chan_struct_{} replySigSoModel@[???]
                       Unresolved local var: int count@[???]
                       Unresolved local var: []*app/pkg/r3labs/sse.Event bufferData@[???]
                       Unresolved local var: string reply@[???]
                       Unresolved local var: string replyRst@[???] */
  while (&local_360 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_1b8 = pvStack0000000000000050;
  runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_270 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_1c0 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_288 = runtime::runtime_makechan(&chan_struct______Chan_type,0);
  local_290 = runtime::runtime_makechan(&chan_struct______Chan_type,0);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2_chat_service_CompletionsEvalParam__X3_chan_struct_____X4_chan__sse_Event_____Struct_type
                   .Type);
  fn->F = (uintptr)app_internal_web_service_chat_service___service__doProcessQuestionForEval_func1;
  fn->X0 = paStack0000000000000048;
  (fn->X1).tab = local_1b8;
  (fn->X1).data = pvStack0000000000000058;
  (fn->X2).Model.str = (char *)self_spill;
  (fn->X2).Model.len = in_stack_00000010;
  (fn->X2).Dialogue.array = in_stack_00000018;
  (fn->X2).Dialogue.len = in_stack_00000020;
  (fn->X2).Dialogue.cap = in_stack_00000028;
  (fn->X2).Stream = in_stack_00000030;
  (fn->X2).MaxTokens = in_stack_00000038;
  (fn->X2).ContentFilter = in_stack_00000040;
  fn->X3 = local_288;
  fn->X4 = local_270;
  runtime::runtime_newproc((runtime_funcval *)fn);
  local_170 = local_288;
  local_180.c = local_290;
  local_180.elem = pvVar29;
  pvStack_168 = pvVar29;
  mVar47 = runtime::runtime_selectgo(&local_180,local_2a8,(uintptr *)0x0,0,2,true);
                    /* Unresolved local var: app/pkg/r3labs/sse.Event * event@[???] */
  local_1b0 = 0;
  if (mVar47.~r0 == 0) {
    local_270 = local_1c0;
  }
  local_380 = 0;
  local_280 = (char *)0x0;
  peVar21 = (error_itab *)0x0;
  newLen = (error_itab *)0x0;
  piVar14 = &local_3a0;
  local_368 = 0;
  local_268 = (char *)0x0;
  local_300 = 0;
  do {
    local_2f8 = newLen;
    local_2f0 = peVar21;
    local_208 = piVar14;
    bVar12 = runtime::runtime_chanrecv2(local_270,&local_1b0);
    iVar20 = local_1b0;
    if (!bVar12) {
      return;
    }
    local_210 = local_1b0;
    local_1b0 = 0;
    if (*(int *)(iVar20 + 0x50) == 7) {
      psVar2 = *(sdword **)(iVar20 + 0x48);
      if (*psVar2 == 0x7373656d) {
        if ((short)psVar2[1] == 0x6761) {
          if (*(char *)((int)psVar2 + 6) == 'e') {
            local_198 = runtime::runtime_newobject
                                  (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                    ::
                                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                                    .Type);
            v_02.data = local_198;
            v_02.tab = (interface____itab *)
                       &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
            ;
            eVar30 = encoding/json::encoding_json_Unmarshal(*(__byte *)(local_210 + 0x30),v_02);
            pvVar16 = eVar30.data;
            paVar22 = local_198;
            if ((local_198->Choices).len == 0) {
              bVar13 = false;
            }
            else {
              paVar3 = (local_198->Choices).array;
              piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfc71f:
                pvVar23 = (unsafe_Pointer)0x0;
              }
              else {
                uVar1 = (piVar4->Type).Hash;
                puVar5 = (paVar3->Delta).Content.data;
                if (uVar1 == 0x778cdb8) {
                  if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfc71f;
                  pvVar23 = (unsafe_Pointer)puVar5[1];
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type))
                  goto LAB_00dfc71f;
                  piVar14 = (int *)*puVar5;
                  iVar20 = puVar5[1];
                  peVar21 = (error_itab *)0x0;
                  a0_03 = (string)ZEXT816(0);
                  local_2b0 = iVar20;
                  while( true ) {
                    pvVar23 = (unsafe_Pointer)a0_03.len;
                    eVar30.data = pvVar23;
                    eVar30.tab = peVar21;
                    if (iVar20 <= (int)peVar21) break;
                    piVar7 = (internal_abi_MapType *)*piVar14;
                    if (piVar7 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar7->Type).Hash;
                      prVar27 = (runtime_hmap *)piVar14[1];
                      local_2c8 = peVar21;
                      local_1e0 = piVar14;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                          a0_03 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a0_03,*(string *)prVar27);
                          peVar21 = local_2c8;
                          paVar22 = local_198;
                          iVar20 = local_2b0;
                          piVar14 = local_1e0;
                        }
                      }
                      else if (uVar1 == 0x38a195a4) {
                        if (piVar7 == &map_string_interface______Map_type) {
                          local_320 = pvVar23;
                          local_220 = a0_03.str;
                          runtime::runtime_duffzero_0047438b(&local_88);
                          runtime::runtime_mapiterinit
                                    (&map_string_interface______Map_type,prVar27,&local_68);
                          pvVar16 = local_320;
                          pcVar25 = local_220;
                          while (a0_03.len = (int)pvVar16, a0_03.str = pcVar25,
                                local_68.key != (unsafe_Pointer)0x0) {
                            piVar8 = *(internal_abi_Type **)local_68.elem;
                            if (piVar8 == (internal_abi_Type *)0x0) {
                              sVar44.len = (int)pvVar16;
                              sVar44.str = pcVar25;
                            }
                            else if ((piVar8->Hash == 0x778cdb8) &&
                                    (piVar8 == &string___String_type)) {
                              a0_15.len = (int)pvVar16;
                              a0_15.str = pcVar25;
                              sVar44 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,a0_15,
                                                  **(string **)((int)local_68.elem + 8));
                            }
                            else {
                              sVar44.len = (int)pvVar16;
                              sVar44.str = pcVar25;
                            }
                            local_2d8 = (unsafe_Pointer)sVar44.len;
                            local_1f0 = sVar44.str;
                            runtime::runtime_mapiternext(&local_68);
                            pvVar16 = local_2d8;
                            pcVar25 = local_1f0;
                          }
                          peVar21 = local_2c8;
                          paVar22 = local_198;
                          iVar20 = local_2b0;
                          piVar14 = local_1e0;
                        }
                      }
                    }
                    piVar14 = piVar14 + 2;
                    peVar21 = (error_itab *)((int)&peVar21->inter + 1);
                  }
                }
              }
              pvVar16 = eVar30.data;
              bVar13 = pvVar23 != (unsafe_Pointer)0x0;
            }
            if (bVar13) {
              if ((paVar22->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(0,pvVar16,0);
              }
              paVar3 = (paVar22->Choices).array;
              piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfe972:
                a1_01 = (string)ZEXT816(0);
              }
              else {
                uVar1 = (piVar4->Type).Hash;
                psVar6 = (paVar3->Delta).Content.data;
                if (uVar1 == 0x778cdb8) {
                  if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfe972;
                  a1_01 = *psVar6;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type))
                  goto LAB_00dfe972;
                  piVar14 = (int *)psVar6->str;
                  iVar20 = psVar6->len;
                  peVar21 = (error_itab *)0x0;
                  a1_01 = (string)ZEXT816(0);
                  local_2b0 = iVar20;
                  while( true ) {
                    if (iVar20 <= (int)peVar21) break;
                    piVar7 = (internal_abi_MapType *)*piVar14;
                    if (piVar7 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar7->Type).Hash;
                      prVar27 = (runtime_hmap *)piVar14[1];
                      local_2c8 = peVar21;
                      local_1e0 = piVar14;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                          a1_01 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a1_01,*(string *)prVar27);
                          peVar21 = local_2c8;
                          iVar20 = local_2b0;
                          piVar14 = local_1e0;
                        }
                      }
                      else if (uVar1 == 0x38a195a4) {
                        if (piVar7 == &map_string_interface______Map_type) {
                          local_328 = (unsafe_Pointer)a1_01.len;
                          local_228 = a1_01.str;
                          runtime::runtime_duffzero_0047438b(&local_88);
                          runtime::runtime_mapiterinit
                                    (&map_string_interface______Map_type,prVar27,&local_68);
                          pvVar16 = local_328;
                          pcVar25 = local_228;
                          while (a1_01.len = (int)pvVar16, a1_01.str = pcVar25,
                                local_68.key != (unsafe_Pointer)0x0) {
                            piVar8 = *(internal_abi_Type **)local_68.elem;
                            if (piVar8 == (internal_abi_Type *)0x0) {
                              sVar43.len = (int)pvVar16;
                              sVar43.str = pcVar25;
                            }
                            else if ((piVar8->Hash == 0x778cdb8) &&
                                    (piVar8 == &string___String_type)) {
                              a0_14.len = (int)pvVar16;
                              a0_14.str = pcVar25;
                              sVar43 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,a0_14,
                                                  **(string **)((int)local_68.elem + 8));
                            }
                            else {
                              sVar43.len = (int)pvVar16;
                              sVar43.str = pcVar25;
                            }
                            local_2d8 = (unsafe_Pointer)sVar43.len;
                            local_1f0 = sVar43.str;
                            runtime::runtime_mapiternext(&local_68);
                            pvVar16 = local_2d8;
                            pcVar25 = local_1f0;
                          }
                          peVar21 = local_2c8;
                          iVar20 = local_2b0;
                          piVar14 = local_1e0;
                        }
                      }
                    }
                    piVar14 = piVar14 + 2;
                    peVar21 = (error_itab *)((int)&peVar21->inter + 1);
                  }
                }
              }
              a0_13.len = local_368;
              a0_13.str = local_268;
              sVar32 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_13,a1_01);
            }
            else {
              sVar32.len = local_368;
              sVar32.str = local_268;
            }
            local_300 = local_300 + 1;
          }
          else {
            sVar32.len = local_368;
            sVar32.str = local_268;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???] */
          }
        }
        else {
          sVar32.len = local_368;
          sVar32.str = local_268;
        }
      }
      else {
        sVar32.len = local_368;
        sVar32.str = local_268;
      }
    }
    else {
      sVar32.len = local_368;
      sVar32.str = local_268;
    }
    local_368 = sVar32.len;
    local_268 = sVar32.str;
    c.data = pvStack0000000000000058;
    c.tab = (runtime_itab *)local_1b8;
    bVar13 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                       (c,*in_stack_00000040);
    if (((bVar13) && (local_368 != 0)) &&
       ((*(int *)(local_210 + 0x50) != 7 ||
        ((((psVar2 = *(sdword **)(local_210 + 0x48), *psVar2 != 0x7373656d ||
           ((short)psVar2[1] != 0x6761)) || (*(char *)((int)psVar2 + 6) != 'e')) ||
         ((local_300 & 3) == 0)))))) {
                    /* Unresolved local var: bool isSensitive@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: error err@[???] */
      mVar48 = app_internal_web_service_chat_service___service__processSensitiveAnswerNewForStream
                         (paStack0000000000000048);
      if (mVar48._32_8_ != 0) {
        ctx_00.data = pvStack0000000000000058;
        ctx_00.tab = (runtime_itab *)local_1b8;
        local_308 = extraout_R9;
        bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00);
        if (!bVar13) {
          sVar32 = strconv::strconv_FormatInt(local_308,10);
          runtime::runtime_convTstring(sVar32);
          (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                            in_stack_fffffffffffffc30);
          (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                            in_stack_fffffffffffffc30);
          val_01.len = local_368;
          val_01.str = local_268;
          runtime::runtime_convTstring(val_01);
          (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                            in_stack_fffffffffffffc30);
          val_02.len = local_380;
          val_02.str = local_280;
          runtime::runtime_convTstring(val_02);
          (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                            in_stack_fffffffffffffc30);
          c_02.data = pvStack0000000000000058;
          c_02.tab = (runtime_itab *)local_1b8;
          local_1d0 = (go_uber_org_zap_SugaredLogger *)
                      app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
          sVar33 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                             (paStack0000000000000048);
          local_190 = piVar28;
          pvStack_188 = pvVar29;
          pvStack_188 = runtime::runtime_convTstring((string)sVar33);
          local_190 = &string___String_type;
          _Var51.len = 1;
          _Var51.array = (interface___ *)&local_190;
          _Var51.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_1d0,_Var51);
        }
        return;
      }
      if (mVar48.~r0 != false) {
        ctx.data = pvStack0000000000000058;
        ctx.tab = (runtime_itab *)local_1b8;
                    /* Unresolved local var: string randomSensitiveAnswerReply@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvalResponse
                       replySensitive@[???] */
        bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
        if (!bVar13) {
          sVar32 = strconv::strconv_FormatInt(0,10);
          runtime::runtime_convTstring(sVar32);
          (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                            in_stack_fffffffffffffc30);
          val.len = local_368;
          val.str = local_268;
          runtime::runtime_convTstring(val);
          (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                            in_stack_fffffffffffffc30);
          val_00.len = local_380;
          val_00.str = local_280;
          runtime::runtime_convTstring(val_00);
          (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                            in_stack_fffffffffffffc30);
          app_internal_web_service_chat_service___service__getCompletionTokens
                    (paStack0000000000000048);
          c_00.data = pvStack0000000000000058;
          c_00.tab = (runtime_itab *)local_1b8;
          local_1d0 = (go_uber_org_zap_SugaredLogger *)
                      app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
          sVar33 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                             (paStack0000000000000048);
          local_190 = piVar28;
          pvStack_188 = pvVar29;
          pvStack_188 = runtime::runtime_convTstring((string)sVar33);
          local_190 = &string___String_type;
          _Var49.len = 1;
          _Var49.array = (interface___ *)&local_190;
          _Var49.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_1d0,_Var49);
        }
        sVar33 = app/internal/web/repository/api_repo/sensitive_word_repo::
                 app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                           ();
        local_360 = sVar33.len;
        local_260 = sVar33.str;
        local_b0 = piVar28;
        piStack_a8 = piVar28;
        local_a0 = pvVar29;
        local_98 = piVar28;
        pvStack_90 = pvVar29;
        local_88 = piVar28;
        pvStack_80 = pvVar29;
        local_78 = piVar28;
        pvStack_70 = pvVar29;
        local_a0 = runtime::runtime_newobject
                             (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                               ::
                               _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices___Array_type
                               .Type);
        (*local_a0)[0].Delta.len = local_360;
        (*local_a0)[0].Delta.str = (char *)local_260;
        (*local_a0)[0].FinishReason.len = 0xe;
        (*local_a0)[0].FinishReason.str = "content_filter";
        local_98 = (internal_abi_Type *)0x1;
        pvStack_90 = (unsafe_Pointer)0x1;
        local_88 = (internal_abi_Type *)0x10f3d22;
        pvStack_80 = (unsafe_Pointer)0x7;
        local_78 = (internal_abi_Type *)0x10f3d22;
        pvStack_70 = (unsafe_Pointer)0x7;
        pvVar16 = runtime::runtime_convT
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                              .Type,&local_b0);
        v_00.data = pvVar16;
        v_00.tab = (interface____itab *)
                   &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
        ;
        mVar46 = encoding/json::encoding_json_Marshal(v_00);
        local_370 = mVar46.~r0.cap;
        local_378 = mVar46.~r0.len;
        local_278 = mVar46.~r0.array;
        paVar17 = runtime::runtime_newobject
                            (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
        (paVar17->Data).len = local_378;
        (paVar17->Data).cap = local_370;
        (paVar17->Data).array = local_278;
        sVar10.len = iStack0000000000000068;
        sVar10.str = pcStack0000000000000060;
        app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                  (paStack0000000000000048->es,sVar10,paVar17);
        c_01.data = pvStack0000000000000058;
        c_01.tab = (runtime_itab *)local_1b8;
        local_1d0 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
        local_160 = &string___String_type;
        psStack_158 = &gostr_completions_eval_response_;
        a1_02.len = local_360;
        a1_02.str = (char *)local_260;
        a0_04.len = local_380;
        a0_04.str = local_280;
        local_150 = piVar28;
        pvStack_148 = pvVar29;
        sVar32 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_04,a1_02);
        pvStack_148 = runtime::runtime_convTstring(sVar32);
        local_150 = &string___String_type;
        _Var50.len = 2;
        _Var50.array = (interface___ *)&local_160;
        _Var50.cap = 2;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_1d0,_Var50);
        return;
      }
    }
    if (((*(int *)(local_210 + 0x50) == 3) && (**(short **)(local_210 + 0x48) == 0x6e65)) &&
       ((char)(*(short **)(local_210 + 0x48))[1] == 'd')) {
      ctx_01.data = pvStack0000000000000058;
      ctx_01.tab = (runtime_itab *)local_1b8;
      bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_01);
      if (!bVar13) {
        sVar32 = strconv::strconv_FormatInt(0,10);
        runtime::runtime_convTstring(sVar32);
        (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                          in_stack_fffffffffffffc30);
        val_03.len = local_368;
        val_03.str = local_268;
        runtime::runtime_convTstring(val_03);
        (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                          in_stack_fffffffffffffc30);
        val_04.len = local_380;
        val_04.str = local_280;
        runtime::runtime_convTstring(val_04);
        (*local_1b8->Set)(pvStack0000000000000058,in_stack_fffffffffffffc20,
                          in_stack_fffffffffffffc30);
        app_internal_web_service_chat_service___service__getCompletionTokens
                  (paStack0000000000000048);
        c_03.data = pvStack0000000000000058;
        c_03.tab = (runtime_itab *)local_1b8;
        local_1d0 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_03);
        sVar33 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (paStack0000000000000048);
        local_190 = piVar28;
        pvStack_188 = pvVar29;
        pvStack_188 = runtime::runtime_convTstring((string)sVar33);
        local_190 = &string___String_type;
        _Var52.len = 1;
        _Var52.array = (interface___ *)&local_190;
        _Var52.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_1d0,_Var52);
      }
      puVar18 = (undefined1 *)0x0;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: app/pkg/r3labs/sse.Event * buffer@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???]
                       Unresolved local var: string finishReason@[???]
                       Unresolved local var: []uint8 tmp@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvalResponse
                       responseForEvaluate@[???] */
      break;
    }
    newLen = (error_itab *)((int)&local_2f8->inter + 1);
    if (local_2f0 < newLen) {
      rVar45 = runtime::runtime_growslice
                         (local_208,(int)newLen,(int)local_2f0,1,
                          &app/pkg/r3labs/sse::_app_pkg_r3labs_sse_Event___Pointer_type.Type);
      peVar21 = (error_itab *)rVar45.cap;
      newLen = (error_itab *)rVar45.len;
      piVar14 = rVar45.array;
    }
    else {
      piVar14 = local_208;
      peVar21 = local_2f0;
    }
    piVar14[(int)((int)&newLen[-1].Error + 7)] = local_210;
    if (5 < (int)newLen) {
      local_2c0 = peVar21;
      local_2b8 = newLen;
      local_1d8 = piVar14;
      local_1a8 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                              .Type);
      v_03.data = local_1a8;
      v_03.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
      ;
      eVar31 = encoding/json::encoding_json_Unmarshal(*(__byte *)(*local_1d8 + 0x30),v_03);
      pvVar16 = eVar31.data;
      paVar22 = local_1a8;
      if ((local_1a8->Choices).len == 0) {
        bVar13 = false;
      }
      else {
        paVar3 = (local_1a8->Choices).array;
        piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfca1f:
          pvVar23 = (unsafe_Pointer)0x0;
        }
        else {
          uVar1 = (piVar4->Type).Hash;
          puVar5 = (paVar3->Delta).Content.data;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfca1f;
            pvVar23 = (unsafe_Pointer)puVar5[1];
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfca1f;
            piVar14 = (int *)*puVar5;
            iVar20 = puVar5[1];
            peVar21 = (error_itab *)0x0;
            a0_00 = (string)ZEXT816(0);
            local_2b0 = iVar20;
            while( true ) {
              pvVar23 = (unsafe_Pointer)a0_00.len;
              eVar31.data = pvVar23;
              eVar31.tab = peVar21;
              if (iVar20 <= (int)peVar21) break;
              piVar7 = (internal_abi_MapType *)*piVar14;
              if (piVar7 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar7->Type).Hash;
                prVar27 = (runtime_hmap *)piVar14[1];
                local_2c8 = peVar21;
                local_1e0 = piVar14;
                if (uVar1 == 0x778cdb8) {
                  if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                    a0_00 = runtime::runtime_concatstring2
                                      ((runtime_tmpBuf *)0x0,a0_00,*(string *)prVar27);
                    peVar21 = local_2c8;
                    paVar22 = local_1a8;
                    iVar20 = local_2b0;
                    piVar14 = local_1e0;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  if (piVar7 == &map_string_interface______Map_type) {
                    local_348 = pvVar23;
                    local_248 = a0_00.str;
                    runtime::runtime_duffzero_0047438b(&local_88);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar27,&local_68);
                    pvVar16 = local_348;
                    pcVar25 = local_248;
                    while (a0_00.len = (int)pvVar16, a0_00.str = pcVar25,
                          local_68.key != (unsafe_Pointer)0x0) {
                      piVar8 = *(internal_abi_Type **)local_68.elem;
                      if (piVar8 == (internal_abi_Type *)0x0) {
                        sVar37.len = (int)pvVar16;
                        sVar37.str = pcVar25;
                      }
                      else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                        a0_08.len = (int)pvVar16;
                        a0_08.str = pcVar25;
                        sVar37 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0_08,
                                            **(string **)((int)local_68.elem + 8));
                      }
                      else {
                        sVar37.len = (int)pvVar16;
                        sVar37.str = pcVar25;
                      }
                      local_2d8 = (unsafe_Pointer)sVar37.len;
                      local_1f0 = sVar37.str;
                      runtime::runtime_mapiternext(&local_68);
                      pvVar16 = local_2d8;
                      pcVar25 = local_1f0;
                    }
                    peVar21 = local_2c8;
                    paVar22 = local_1a8;
                    iVar20 = local_2b0;
                    piVar14 = local_1e0;
                  }
                }
              }
              piVar14 = piVar14 + 2;
              peVar21 = (error_itab *)((int)&peVar21->inter + 1);
            }
          }
        }
        pvVar16 = eVar31.data;
        bVar13 = pvVar23 != (unsafe_Pointer)0x0;
      }
      if (bVar13) {
        if ((paVar22->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(0,pvVar16,0);
        }
        paVar3 = (paVar22->Choices).array;
        piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfcaca:
          a1 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (piVar4->Type).Hash;
          psVar6 = (paVar3->Delta).Content.data;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfcaca;
            a1 = *psVar6;
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfcaca;
            piVar14 = (int *)psVar6->str;
            iVar20 = psVar6->len;
            peVar21 = (error_itab *)0x0;
            a1 = (string)ZEXT816(0);
            local_2b0 = iVar20;
            while( true ) {
              if (iVar20 <= (int)peVar21) break;
              piVar7 = (internal_abi_MapType *)*piVar14;
              if (piVar7 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar7->Type).Hash;
                prVar27 = (runtime_hmap *)piVar14[1];
                local_2c8 = peVar21;
                local_1e0 = piVar14;
                if (uVar1 == 0x778cdb8) {
                  if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                    a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)prVar27)
                    ;
                    peVar21 = local_2c8;
                    iVar20 = local_2b0;
                    piVar14 = local_1e0;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  if (piVar7 == &map_string_interface______Map_type) {
                    local_350 = (unsafe_Pointer)a1.len;
                    local_250 = a1.str;
                    runtime::runtime_duffzero_0047438b(&local_88);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar27,&local_68);
                    pvVar16 = local_350;
                    pcVar25 = local_250;
                    while (a1.len = (int)pvVar16, a1.str = pcVar25,
                          local_68.key != (unsafe_Pointer)0x0) {
                      piVar8 = *(internal_abi_Type **)local_68.elem;
                      if (piVar8 == (internal_abi_Type *)0x0) {
                        sVar36.len = (int)pvVar16;
                        sVar36.str = pcVar25;
                      }
                      else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                        a0_07.len = (int)pvVar16;
                        a0_07.str = pcVar25;
                        sVar36 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0_07,
                                            **(string **)((int)local_68.elem + 8));
                      }
                      else {
                        sVar36.len = (int)pvVar16;
                        sVar36.str = pcVar25;
                      }
                      local_2d8 = (unsafe_Pointer)sVar36.len;
                      local_1f0 = sVar36.str;
                      runtime::runtime_mapiternext(&local_68);
                      pvVar16 = local_2d8;
                      pcVar25 = local_1f0;
                    }
                    peVar21 = local_2c8;
                    iVar20 = local_2b0;
                    piVar14 = local_1e0;
                  }
                }
              }
              piVar14 = piVar14 + 2;
              peVar21 = (error_itab *)((int)&peVar21->inter + 1);
            }
          }
        }
        a0_06.len = local_380;
        a0_06.str = local_280;
        sVar35 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_06,a1);
        iVar20 = sVar35.len;
        paVar22 = local_1a8;
      }
      else {
        sVar35.len = (int)pvVar16;
        sVar35.str = local_280;
        iVar20 = local_380;
      }
      pcVar25 = sVar35.str;
      if ((paVar22->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex(0,sVar35.len,0);
      }
      paVar3 = (paVar22->Choices).array;
      piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      local_380 = iVar20;
      local_280 = pcVar25;
      if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfcb73:
        a0 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar4->Type).Hash;
        psVar6 = (paVar3->Delta).Content.data;
        if (uVar1 == 0x778cdb8) {
          if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfcb73;
          a0 = *psVar6;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfcb73;
          piVar14 = (int *)psVar6->str;
          iVar20 = psVar6->len;
          peVar21 = (error_itab *)0x0;
          a0 = (string)ZEXT816(0);
          local_2b0 = iVar20;
          while( true ) {
            if (iVar20 <= (int)peVar21) break;
            piVar7 = (internal_abi_MapType *)*piVar14;
            if (piVar7 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar7->Type).Hash;
              prVar27 = (runtime_hmap *)piVar14[1];
              local_2c8 = peVar21;
              local_1e0 = piVar14;
              if (uVar1 == 0x778cdb8) {
                if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                  a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)prVar27);
                  peVar21 = local_2c8;
                  iVar20 = local_2b0;
                  piVar14 = local_1e0;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                piVar26 = &map_string_interface______Map_type;
                if (piVar7 == &map_string_interface______Map_type) {
                  local_2d0 = a0.len;
                  local_1e8 = a0.str;
                  runtime::runtime_duffzero_0047438b(&local_88);
                  runtime::runtime_mapiterinit(piVar26,prVar27,&local_68);
                  iVar20 = local_2d0;
                  pcVar25 = local_1e8;
                  while (a0.len = iVar20, a0.str = pcVar25, local_68.key != (unsafe_Pointer)0x0) {
                    piVar8 = *(internal_abi_Type **)local_68.elem;
                    if (piVar8 == (internal_abi_Type *)0x0) {
                      sVar34.len = iVar20;
                      sVar34.str = pcVar25;
                    }
                    else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                      a0_05.len = iVar20;
                      a0_05.str = pcVar25;
                      sVar34 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_05,
                                          **(string **)((int)local_68.elem + 8));
                    }
                    else {
                      sVar34.len = iVar20;
                      sVar34.str = pcVar25;
                    }
                    local_358 = sVar34.len;
                    local_258 = sVar34.str;
                    runtime::runtime_mapiternext(&local_68);
                    iVar20 = local_358;
                    pcVar25 = local_258;
                  }
                  peVar21 = local_2c8;
                  iVar20 = local_2b0;
                  piVar14 = local_1e0;
                }
              }
            }
            piVar14 = piVar14 + 2;
            peVar21 = (error_itab *)((int)&peVar21->inter + 1);
          }
        }
      }
      local_358 = a0.len;
      local_258 = a0.str;
      local_140 = piVar28;
      piStack_138 = piVar28;
      local_130 = pvVar29;
      local_128 = piVar28;
      pvStack_120 = pvVar29;
      local_118 = piVar28;
      pvStack_110 = pvVar29;
      local_108 = piVar28;
      pvStack_100 = pvVar29;
      paaVar15 = runtime::runtime_newobject
                           (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices___Array_type
                             .Type);
      (*paaVar15)[0].Delta.len = local_358;
      (*paaVar15)[0].Delta.str = local_258;
      if ((local_1a8->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex();
      }
      paVar3 = (local_1a8->Choices).array;
      pcVar25 = (paVar3->FinishReason).str;
      (*paaVar15)[0].FinishReason.len = (paVar3->FinishReason).len;
      (*paaVar15)[0].FinishReason.str = pcVar25;
      local_128 = (internal_abi_Type *)0x1;
      pvStack_120 = (unsafe_Pointer)0x1;
      local_118 = (internal_abi_Type *)0x10f3d22;
      pvStack_110 = (unsafe_Pointer)0x7;
      local_108 = (internal_abi_Type *)0x10f3d22;
      pvStack_100 = (unsafe_Pointer)0x7;
      local_130 = paaVar15;
      pvVar16 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                            .Type,&local_140);
      v.data = pvVar16;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
      ;
      mVar46 = encoding/json::encoding_json_Marshal(v);
      local_390 = mVar46.~r0.cap;
      local_3a0 = mVar46.~r0.len;
      local_2a0 = mVar46.~r0.array;
      paVar17 = runtime::runtime_newobject
                          (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
      (paVar17->Data).len = local_3a0;
      (paVar17->Data).cap = local_390;
      (paVar17->Data).array = local_2a0;
      sVar9.len = iStack0000000000000068;
      sVar9.str = pcStack0000000000000060;
      app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                (paStack0000000000000048->es,sVar9,paVar17);
      peVar21 = (error_itab *)((int)&local_2c0[-1].Error + 7);
      piVar14 = local_1d8 + 1;
      newLen = (error_itab *)((int)&local_2b8[-1].Error + 7);
    }
  } while( true );
LAB_00dfdba8:
  if ((int)local_2f8 <= (int)puVar18) {
    time::time_Sleep(100000000);
    c_11.data = pvStack0000000000000058;
    c_11.tab = (runtime_itab *)local_1b8;
    local_1d0 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_11);
    local_160 = &string___String_type;
    psStack_158 = &gostr_completions_eval_response_;
    val_05.len = local_380;
    val_05.str = local_280;
    local_150 = piVar28;
    pvStack_148 = pvVar29;
    pvStack_148 = runtime::runtime_convTstring(val_05);
    local_150 = &string___String_type;
    _Var53.len = 2;
    _Var53.array = (interface___ *)&local_160;
    _Var53.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_1d0,_Var53);
    return;
  }
  local_200 = local_208[(int)puVar18];
  local_318 = puVar18;
  local_1a0 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                          .Type);
  v_04.data = local_1a0;
  v_04.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
  ;
  eVar38 = encoding/json::encoding_json_Unmarshal(*(__byte *)(local_200 + 0x30),v_04);
  pvVar16 = eVar38.data;
  paVar22 = local_1a0;
  if ((local_1a0->Choices).len == 0) {
    bVar13 = false;
  }
  else {
    paVar3 = (local_1a0->Choices).array;
    piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfdcaf:
      a0_02.len = 0;
      a0_02.str = extraout_RSI;
    }
    else {
      uVar1 = (piVar4->Type).Hash;
      puVar5 = (paVar3->Delta).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfdcaf;
        a0_02.len = puVar5[1];
        a0_02.str = extraout_RSI;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfdcaf;
        piVar14 = (int *)*puVar5;
        iVar20 = puVar5[1];
        peVar21 = (error_itab *)0x0;
        a0_02 = (string)ZEXT816(0);
        local_2b0 = iVar20;
        while( true ) {
          eVar38.data = (error_itab *)a0_02.len;
          eVar38.tab = peVar21;
          if (iVar20 <= (int)peVar21) break;
          piVar7 = (internal_abi_MapType *)*piVar14;
          if (piVar7 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar7->Type).Hash;
            prVar27 = (runtime_hmap *)piVar14[1];
            local_2b8 = peVar21;
            local_1e0 = piVar14;
            if (uVar1 == 0x778cdb8) {
              if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                a0_02 = runtime::runtime_concatstring2
                                  ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar27);
                peVar21 = local_2b8;
                paVar22 = local_1a0;
                iVar20 = local_2b0;
                piVar14 = local_1e0;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar7 == &map_string_interface______Map_type) {
                local_330 = (error_itab *)a0_02.len;
                local_230 = a0_02.str;
                runtime::runtime_duffzero_0047438b(&local_88);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar27,&local_68);
                peVar21 = local_330;
                pcVar25 = local_230;
                while (a0_02.len = (int)peVar21, a0_02.str = pcVar25,
                      local_68.key != (unsafe_Pointer)0x0) {
                  piVar8 = *(internal_abi_Type **)local_68.elem;
                  if (piVar8 == (internal_abi_Type *)0x0) {
                    sVar42.len = (int)peVar21;
                    sVar42.str = pcVar25;
                  }
                  else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                    a0_12.len = (int)peVar21;
                    a0_12.str = pcVar25;
                    sVar42 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_12,
                                        **(string **)((int)local_68.elem + 8));
                  }
                  else {
                    sVar42.len = (int)peVar21;
                    sVar42.str = pcVar25;
                  }
                  local_2c0 = (error_itab *)sVar42.len;
                  local_1e8 = sVar42.str;
                  runtime::runtime_mapiternext(&local_68);
                  peVar21 = local_2c0;
                  pcVar25 = local_1e8;
                }
                peVar21 = local_2b8;
                paVar22 = local_1a0;
                iVar20 = local_2b0;
                piVar14 = local_1e0;
              }
            }
          }
          piVar14 = piVar14 + 2;
          peVar21 = (error_itab *)((int)&peVar21->inter + 1);
        }
      }
    }
    pvVar16 = eVar38.data;
    bVar13 = a0_02.len != 0;
  }
  if (bVar13) {
    if ((paVar22->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,pvVar16,0);
    }
    paVar3 = (paVar22->Choices).array;
    piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfdd55:
      a1_00 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar4->Type).Hash;
      psVar6 = (paVar3->Delta).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfdd55;
        a1_00 = *psVar6;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfdd55;
        piVar14 = (int *)psVar6->str;
        iVar20 = psVar6->len;
        peVar21 = (error_itab *)0x0;
        a1_00 = (string)ZEXT816(0);
        local_2b0 = iVar20;
        while( true ) {
          if (iVar20 <= (int)peVar21) break;
          piVar7 = (internal_abi_MapType *)*piVar14;
          if (piVar7 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar7->Type).Hash;
            prVar27 = (runtime_hmap *)piVar14[1];
            local_2b8 = peVar21;
            local_1e0 = piVar14;
            if (uVar1 == 0x778cdb8) {
              if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                a1_00 = runtime::runtime_concatstring2
                                  ((runtime_tmpBuf *)0x0,a1_00,*(string *)prVar27);
                peVar21 = local_2b8;
                iVar20 = local_2b0;
                piVar14 = local_1e0;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar7 == &map_string_interface______Map_type) {
                local_338 = (error_itab *)a1_00.len;
                local_238 = a1_00.str;
                runtime::runtime_duffzero_0047438b(&local_88);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar27,&local_68);
                peVar21 = local_338;
                pcVar25 = local_238;
                while (a1_00.len = (int)peVar21, a1_00.str = pcVar25,
                      local_68.key != (unsafe_Pointer)0x0) {
                  piVar8 = *(internal_abi_Type **)local_68.elem;
                  if (piVar8 == (internal_abi_Type *)0x0) {
                    sVar41.len = (int)peVar21;
                    sVar41.str = pcVar25;
                  }
                  else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                    a0_11.len = (int)peVar21;
                    a0_11.str = pcVar25;
                    sVar41 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_11,
                                        **(string **)((int)local_68.elem + 8));
                  }
                  else {
                    sVar41.len = (int)peVar21;
                    sVar41.str = pcVar25;
                  }
                  local_2c0 = (error_itab *)sVar41.len;
                  local_1e8 = sVar41.str;
                  runtime::runtime_mapiternext(&local_68);
                  peVar21 = local_2c0;
                  pcVar25 = local_1e8;
                }
                peVar21 = local_2b8;
                iVar20 = local_2b0;
                piVar14 = local_1e0;
              }
            }
          }
          piVar14 = piVar14 + 2;
          peVar21 = (error_itab *)((int)&peVar21->inter + 1);
        }
      }
    }
    a0_10.len = local_380;
    a0_10.str = local_280;
    sVar40 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_10,a1_00);
    iVar20 = sVar40.len;
    paVar22 = local_1a0;
  }
  else {
    sVar40.len = (int)pvVar16;
    sVar40.str = local_280;
    iVar20 = local_380;
  }
  if ((paVar22->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(0,sVar40.len,0);
  }
  paVar3 = (paVar22->Choices).array;
  pcVar25 = (paVar3->FinishReason).str;
  iVar24 = (paVar3->FinishReason).len;
  local_380 = iVar20;
  local_280 = sVar40.str;
  if (local_318 == (undefined1 *)((int)&local_2f8[-1].Error + 7)) {
    c_04.data = pvStack0000000000000058;
    c_04.tab = (runtime_itab *)local_1b8;
    local_2b0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_04);
    c_05.data = pvStack0000000000000058;
    c_05.tab = (runtime_itab *)local_1b8;
    local_2b8 = (error_itab *)
                app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_05);
    c_06.data = pvStack0000000000000058;
    c_06.tab = (runtime_itab *)local_1b8;
    local_2c0 = (error_itab *)app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_06);
    c_07.data = pvStack0000000000000058;
    c_07.tab = (runtime_itab *)local_1b8;
    local_2c8 = (error_itab *)
                app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_07);
    c_08.data = pvStack0000000000000058;
    c_08.tab = (runtime_itab *)local_1b8;
    local_2d0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_08);
    c_09.data = pvStack0000000000000058;
    c_09.tab = (runtime_itab *)local_1b8;
    local_2d8 = (unsafe_Pointer)app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_09)
    ;
    c_10.data = pvStack0000000000000058;
    c_10.tab = (runtime_itab *)local_1b8;
    local_2e0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_10);
    paVar19 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                          .Type);
    paVar19->PromptTokens = local_2b0;
    paVar19->CompletionTokens = (int)local_2b8;
    paVar19->TotalTokens = (int)(local_2c0->_ + (int)(local_2c8->_ + -0x28));
    paVar19->PromptCacheHitTokens = local_2d0;
    paVar19->PromptCacheMissTokens = (int)local_2d8 - local_2e0;
    local_1a0->Usage = paVar19;
    pcVar25 = &DAT_010ea9ef;
    iVar24 = 4;
    paVar22 = local_1a0;
  }
  if ((paVar22->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  paVar3 = (paVar22->Choices).array;
  piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  local_310 = iVar24;
  local_218 = pcVar25;
  if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfdfe9:
    a0_01 = (string)ZEXT816(0);
  }
  else {
    uVar1 = (piVar4->Type).Hash;
    psVar6 = (paVar3->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfdfe9;
      a0_01 = *psVar6;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfdfe9;
      piVar14 = (int *)psVar6->str;
      iVar20 = psVar6->len;
      peVar21 = (error_itab *)0x0;
      a0_01 = (string)ZEXT816(0);
      local_2b0 = iVar20;
      while( true ) {
        if (iVar20 <= (int)peVar21) break;
        piVar7 = (internal_abi_MapType *)*piVar14;
        if (piVar7 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar7->Type).Hash;
          prVar27 = (runtime_hmap *)piVar14[1];
          local_2b8 = peVar21;
          local_1e0 = piVar14;
          if (uVar1 == 0x778cdb8) {
            if (piVar7 == (internal_abi_MapType *)&string___String_type) {
              a0_01 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,*(string *)prVar27)
              ;
              peVar21 = local_2b8;
              iVar20 = local_2b0;
              piVar14 = local_1e0;
            }
          }
          else if ((uVar1 == 0x38a195a4) &&
                  (piVar26 = &map_string_interface______Map_type,
                  piVar7 == &map_string_interface______Map_type)) {
            local_2e8 = a0_01.len;
            local_1f8 = a0_01.str;
            runtime::runtime_duffzero_0047438b(&local_88);
            runtime::runtime_mapiterinit(piVar26,prVar27,&local_68);
            iVar20 = local_2e8;
            pcVar25 = local_1f8;
            while (a0_01.len = iVar20, a0_01.str = pcVar25, local_68.key != (unsafe_Pointer)0x0) {
              piVar8 = *(internal_abi_Type **)local_68.elem;
              if (piVar8 == (internal_abi_Type *)0x0) {
                sVar39.len = iVar20;
                sVar39.str = pcVar25;
              }
              else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                a0_09.len = iVar20;
                a0_09.str = pcVar25;
                sVar39 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0_09,
                                    **(string **)((int)local_68.elem + 8));
              }
              else {
                sVar39.len = iVar20;
                sVar39.str = pcVar25;
              }
              local_340 = sVar39.len;
              local_240 = sVar39.str;
              runtime::runtime_mapiternext(&local_68);
              iVar20 = local_340;
              pcVar25 = local_240;
            }
            peVar21 = local_2b8;
            iVar20 = local_2b0;
            piVar14 = local_1e0;
          }
        }
        piVar14 = piVar14 + 2;
        peVar21 = (error_itab *)((int)&peVar21->inter + 1);
      }
    }
  }
  local_340 = a0_01.len;
  local_240 = a0_01.str;
  local_f8 = piVar28;
  piStack_f0 = piVar28;
  local_e8 = pvVar29;
  local_e0 = piVar28;
  pvStack_d8 = pvVar29;
  local_d0 = piVar28;
  pvStack_c8 = pvVar29;
  local_c0 = piVar28;
  pvStack_b8 = pvVar29;
  local_e8 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices___Array_type
                         .Type);
  (*local_e8)[0].Delta.len = local_340;
  (*local_e8)[0].Delta.str = local_240;
  (*local_e8)[0].FinishReason.len = local_310;
  (*local_e8)[0].FinishReason.str = local_218;
  local_e0 = (internal_abi_Type *)0x1;
  pvStack_d8 = (unsafe_Pointer)0x1;
  local_d0 = (internal_abi_Type *)0x10f3d22;
  pvStack_c8 = (unsafe_Pointer)0x7;
  local_c0 = (internal_abi_Type *)0x10f3d22;
  pvStack_b8 = (unsafe_Pointer)0x7;
  pvVar16 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
                        .Type,&local_f8);
  v_01.data = pvVar16;
  v_01.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvalResponse___Struct_type
  ;
  mVar46 = encoding/json::encoding_json_Marshal(v_01);
  local_388 = mVar46.~r0.cap;
  local_398 = mVar46.~r0.len;
  local_298 = mVar46.~r0.array;
  paVar17 = runtime::runtime_newobject
                      (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (paVar17->Data).len = local_398;
  (paVar17->Data).cap = local_388;
  (paVar17->Data).array = local_298;
  sVar11.len = iStack0000000000000068;
  sVar11.str = pcStack0000000000000060;
  app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
            (paStack0000000000000048->es,sVar11,paVar17);
  puVar18 = local_318 + 1;
  goto LAB_00dfdba8;
}

