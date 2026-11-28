// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate  (FUNC-0xdf9040, entry 0xdf9040)


/* WARNING: Removing unreachable block (ram,0x00df9ce0) */
/* WARNING: Removing unreachable block (ram,0x00dfadc0) */
/* WARNING: Removing unreachable block (ram,0x00df9a42) */
/* WARNING: Removing unreachable block (ram,0x00df91d7) */
/* WARNING: Removing unreachable block (ram,0x00df90aa) */
/* WARNING: Removing unreachable block (ram,0x00df918c) */
/* WARNING: Removing unreachable block (ram,0x00df9980) */
/* WARNING: Removing unreachable block (ram,0x00dfac60) */
/* WARNING: Removing unreachable block (ram,0x00dfadf2) */
/* WARNING: Removing unreachable block (ram,0x00df9dc0) */
/* WARNING: Removing unreachable block (ram,0x00df9940) */
/* WARNING: Removing unreachable block (ram,0x00dfaec0) */
/* WARNING: Removing unreachable block (ram,0x00df9654) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string streamId,
   app/internal/web/service/chat_service.CompletionsEvaluateParam params)
   Golang function info: {@address 021e88a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:645
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate(8, struct? {8, 8},
   struct? {8, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   doProcessQuestionForEvaluate(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate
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
  struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2__chat_service_CompletionsEvaluateParam__X3_chan_struct_____X4_chan__sse_Event__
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
  app_internal_web_service_chat_service_service *paStack00000000000000d8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack00000000000000e0;
  unsafe_Pointer pvStack00000000000000e8;
  char *pcStack00000000000000f0;
  int iStack00000000000000f8;
  string in_stack_fffffffffffffbf0;
  interface___ in_stack_fffffffffffffc00;
  int local_3d0;
  int local_3c8;
  int local_3c0;
  int local_3b8;
  int local_3b0;
  int local_3a8;
  int local_3a0;
  int local_398;
  int local_390;
  int local_388;
  unsafe_Pointer local_380;
  unsafe_Pointer local_378;
  int local_370;
  error_itab *local_368;
  error_itab *local_360;
  unsafe_Pointer local_358;
  unsafe_Pointer local_350;
  undefined1 *local_348;
  int local_340;
  int64 local_338;
  uint local_330;
  error_itab *local_328;
  error_itab *local_320;
  int local_318;
  int local_310;
  unsafe_Pointer local_308;
  int local_300;
  error_itab *local_2f8;
  error_itab *local_2f0;
  error_itab *local_2e8;
  int local_2e0;
  uint16 local_2d8 [4];
  uint8 *local_2d0;
  uint8 *local_2c8;
  runtime_hchan *local_2c0;
  runtime_hchan *local_2b8;
  char *local_2b0;
  uint8 *local_2a8;
  runtime_hchan *local_2a0;
  char *local_298;
  uint8 *local_290;
  char *local_288;
  char *local_280;
  char *local_278;
  char *local_270;
  char *local_268;
  char *local_260;
  char *local_258;
  char *local_250;
  char *local_248;
  int local_240;
  int *local_238;
  int local_230;
  char *local_228;
  char *local_220;
  char *local_218;
  int *local_210;
  int *local_208;
  go_uber_org_zap_SugaredLogger *local_200;
  runtime_hchan *local_1f8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_1f0;
  int local_1e8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_1e0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_1d8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_1d0;
  app_internal_web_service_chat_service_CompletionsEvaluateParam *local_1c8;
  internal_abi_Type *local_1c0;
  unsafe_Pointer pvStack_1b8;
  runtime_scase local_1b0;
  runtime_hchan *local_1a0;
  unsafe_Pointer pvStack_198;
  internal_abi_Type *local_190;
  string *psStack_188;
  internal_abi_Type *local_180;
  unsafe_Pointer pvStack_178;
  internal_abi_Type *local_170;
  unsafe_Pointer pvStack_168;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices
  (*local_150) [1];
  undefined8 local_148;
  undefined8 local_140;
  char *local_138;
  undefined8 local_130;
  char *local_128;
  undefined8 local_120;
  internal_abi_Type *local_118;
  unsafe_Pointer pvStack_110;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices
  (*local_f8) [1];
  undefined8 local_f0;
  undefined8 local_e8;
  char *local_e0;
  undefined8 local_d8;
  char *local_d0;
  undefined8 local_c8;
  internal_abi_Type *local_c0;
  unsafe_Pointer pvStack_b8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices
  (*local_a0) [1];
  undefined8 local_98;
  undefined8 local_90;
  char *local_88;
  undefined8 local_80;
  char *local_78;
  undefined8 local_70;
  runtime_hiter local_68;
  
  piVar28 = (internal_abi_Type *)0x0;
  pvVar29 = (unsafe_Pointer)0x0;
  paStack00000000000000d8 = self;
  pvStack00000000000000e8 = in_RCX;
  pvStack00000000000000e0 = in_RBX;
  iStack00000000000000f8 = in_RSI;
  pcStack00000000000000f0 = in_RDI;
                    /* Unresolved local var:
                       app/internal/web/service/chat_service.CompletionsEvaluateParam *
                       &params@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChan@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanOpenai@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanSoModel@[???]
                       Unresolved local var: chan_struct_{} replySigOpenai@[???]
                       Unresolved local var: chan_struct_{} replySigSoModel@[???]
                       Unresolved local var: int count@[???]
                       Unresolved local var: []*app/pkg/r3labs/sse.Event bufferData@[???]
                       Unresolved local var: string reply@[???]
                       Unresolved local var: string replyRst@[???] */
  while (&local_390 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_1f0 = pvStack00000000000000e0;
  local_1c8 = runtime::runtime_newobject
                        (&app_internal_web_service_chat_service_CompletionsEvaluateParam___Struct_type
                          .Type);
  runtime::runtime_duffcopy_0047468a(local_1c8,&self_spill);
  runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_2a0 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_1f8 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_2b8 = runtime::runtime_makechan(&chan_struct______Chan_type,0);
  local_2c0 = runtime::runtime_makechan(&chan_struct______Chan_type,0);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__chat_service_service__X1_core_Context__X2__chat_service_CompletionsEvaluateParam__X3_chan_struct_____X4_chan__sse_Event_____Struct_type
                   .Type);
  fn->F = (uintptr)
          app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1;
  fn->X0 = paStack00000000000000d8;
  (fn->X1).tab = local_1f0;
  (fn->X1).data = pvStack00000000000000e8;
  fn->X2 = local_1c8;
  fn->X3 = local_2b8;
  fn->X4 = local_2a0;
  runtime::runtime_newproc((runtime_funcval *)fn);
  local_1a0 = local_2b8;
  local_1b0.c = local_2c0;
  local_1b0.elem = pvVar29;
  pvStack_198 = pvVar29;
  mVar47 = runtime::runtime_selectgo(&local_1b0,local_2d8,(uintptr *)0x0,0,2,true);
                    /* Unresolved local var: app/pkg/r3labs/sse.Event * event@[???] */
  local_1e8 = 0;
  if (mVar47.~r0 == 0) {
    local_2a0 = local_1f8;
  }
  local_3b0 = 0;
  local_2b0 = (char *)0x0;
  peVar21 = (error_itab *)0x0;
  newLen = (error_itab *)0x0;
  piVar14 = &local_3d0;
  local_398 = 0;
  local_298 = (char *)0x0;
  local_330 = 0;
  do {
    local_328 = newLen;
    local_320 = peVar21;
    local_238 = piVar14;
    bVar12 = runtime::runtime_chanrecv2(local_2a0,&local_1e8);
    iVar20 = local_1e8;
    if (!bVar12) {
      return;
    }
    local_240 = local_1e8;
    local_1e8 = 0;
    if (*(int *)(iVar20 + 0x50) == 7) {
      psVar2 = *(sdword **)(iVar20 + 0x48);
      if (*psVar2 == 0x7373656d) {
        if ((short)psVar2[1] == 0x6761) {
          if (*(char *)((int)psVar2 + 6) == 'e') {
            local_1d0 = runtime::runtime_newobject
                                  (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                                    ::
                                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                                    .Type);
            v_02.data = local_1d0;
            v_02.tab = (interface____itab *)
                       &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
            ;
            eVar30 = encoding/json::encoding_json_Unmarshal(*(__byte *)(local_240 + 0x30),v_02);
            pvVar16 = eVar30.data;
            paVar22 = local_1d0;
            if ((local_1d0->Choices).len == 0) {
              bVar13 = false;
            }
            else {
              paVar3 = (local_1d0->Choices).array;
              piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00df947f:
                pvVar23 = (unsafe_Pointer)0x0;
              }
              else {
                uVar1 = (piVar4->Type).Hash;
                puVar5 = (paVar3->Delta).Content.data;
                if (uVar1 == 0x778cdb8) {
                  if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00df947f;
                  pvVar23 = (unsafe_Pointer)puVar5[1];
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type))
                  goto LAB_00df947f;
                  piVar14 = (int *)*puVar5;
                  iVar20 = puVar5[1];
                  peVar21 = (error_itab *)0x0;
                  a0_03 = (string)ZEXT816(0);
                  local_2e0 = iVar20;
                  while( true ) {
                    pvVar23 = (unsafe_Pointer)a0_03.len;
                    eVar30.data = pvVar23;
                    eVar30.tab = peVar21;
                    if (iVar20 <= (int)peVar21) break;
                    piVar7 = (internal_abi_MapType *)*piVar14;
                    if (piVar7 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar7->Type).Hash;
                      prVar27 = (runtime_hmap *)piVar14[1];
                      local_2f8 = peVar21;
                      local_210 = piVar14;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                          a0_03 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a0_03,*(string *)prVar27);
                          peVar21 = local_2f8;
                          paVar22 = local_1d0;
                          iVar20 = local_2e0;
                          piVar14 = local_210;
                        }
                      }
                      else if (uVar1 == 0x38a195a4) {
                        if (piVar7 == &map_string_interface______Map_type) {
                          local_350 = pvVar23;
                          local_250 = a0_03.str;
                          runtime::runtime_duffzero_0047438b(&local_88);
                          runtime::runtime_mapiterinit
                                    (&map_string_interface______Map_type,prVar27,&local_68);
                          pvVar16 = local_350;
                          pcVar25 = local_250;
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
                            local_308 = (unsafe_Pointer)sVar44.len;
                            local_220 = sVar44.str;
                            runtime::runtime_mapiternext(&local_68);
                            pvVar16 = local_308;
                            pcVar25 = local_220;
                          }
                          peVar21 = local_2f8;
                          paVar22 = local_1d0;
                          iVar20 = local_2e0;
                          piVar14 = local_210;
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
LAB_00dfb6f2:
                a1_01 = (string)ZEXT816(0);
              }
              else {
                uVar1 = (piVar4->Type).Hash;
                psVar6 = (paVar3->Delta).Content.data;
                if (uVar1 == 0x778cdb8) {
                  if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfb6f2;
                  a1_01 = *psVar6;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type))
                  goto LAB_00dfb6f2;
                  piVar14 = (int *)psVar6->str;
                  iVar20 = psVar6->len;
                  peVar21 = (error_itab *)0x0;
                  a1_01 = (string)ZEXT816(0);
                  local_2e0 = iVar20;
                  while( true ) {
                    if (iVar20 <= (int)peVar21) break;
                    piVar7 = (internal_abi_MapType *)*piVar14;
                    if (piVar7 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar7->Type).Hash;
                      prVar27 = (runtime_hmap *)piVar14[1];
                      local_2f8 = peVar21;
                      local_210 = piVar14;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                          a1_01 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a1_01,*(string *)prVar27);
                          peVar21 = local_2f8;
                          iVar20 = local_2e0;
                          piVar14 = local_210;
                        }
                      }
                      else if (uVar1 == 0x38a195a4) {
                        if (piVar7 == &map_string_interface______Map_type) {
                          local_358 = (unsafe_Pointer)a1_01.len;
                          local_258 = a1_01.str;
                          runtime::runtime_duffzero_0047438b(&local_88);
                          runtime::runtime_mapiterinit
                                    (&map_string_interface______Map_type,prVar27,&local_68);
                          pvVar16 = local_358;
                          pcVar25 = local_258;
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
                            local_308 = (unsafe_Pointer)sVar43.len;
                            local_220 = sVar43.str;
                            runtime::runtime_mapiternext(&local_68);
                            pvVar16 = local_308;
                            pcVar25 = local_220;
                          }
                          peVar21 = local_2f8;
                          iVar20 = local_2e0;
                          piVar14 = local_210;
                        }
                      }
                    }
                    piVar14 = piVar14 + 2;
                    peVar21 = (error_itab *)((int)&peVar21->inter + 1);
                  }
                }
              }
              a0_13.len = local_398;
              a0_13.str = local_298;
              sVar32 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_13,a1_01);
            }
            else {
              sVar32.len = local_398;
              sVar32.str = local_298;
            }
            local_330 = local_330 + 1;
          }
          else {
            sVar32.len = local_398;
            sVar32.str = local_298;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???] */
          }
        }
        else {
          sVar32.len = local_398;
          sVar32.str = local_298;
        }
      }
      else {
        sVar32.len = local_398;
        sVar32.str = local_298;
      }
    }
    else {
      sVar32.len = local_398;
      sVar32.str = local_298;
    }
    local_398 = sVar32.len;
    local_298 = sVar32.str;
    c.data = pvStack00000000000000e8;
    c.tab = (runtime_itab *)local_1f0;
    bVar13 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                       (c,*local_1c8->ContentFilter);
    if (((bVar13) && (local_398 != 0)) &&
       ((*(int *)(local_240 + 0x50) != 7 ||
        ((((psVar2 = *(sdword **)(local_240 + 0x48), *psVar2 != 0x7373656d ||
           ((short)psVar2[1] != 0x6761)) || (*(char *)((int)psVar2 + 6) != 'e')) ||
         ((local_330 & 3) == 0)))))) {
                    /* Unresolved local var: bool isSensitive@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: error err@[???] */
      mVar48 = app_internal_web_service_chat_service___service__processSensitiveAnswerNewForStream
                         (paStack00000000000000d8);
      if (mVar48._32_8_ != 0) {
        ctx_00.data = pvStack00000000000000e8;
        ctx_00.tab = (runtime_itab *)local_1f0;
        local_338 = extraout_R9;
        bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00);
        if (!bVar13) {
          sVar32 = strconv::strconv_FormatInt(local_338,10);
          runtime::runtime_convTstring(sVar32);
          (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                            in_stack_fffffffffffffc00);
          (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                            in_stack_fffffffffffffc00);
          val_01.len = local_398;
          val_01.str = local_298;
          runtime::runtime_convTstring(val_01);
          (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                            in_stack_fffffffffffffc00);
          val_02.len = local_3b0;
          val_02.str = local_2b0;
          runtime::runtime_convTstring(val_02);
          (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                            in_stack_fffffffffffffc00);
          c_02.data = pvStack00000000000000e8;
          c_02.tab = (runtime_itab *)local_1f0;
          local_200 = (go_uber_org_zap_SugaredLogger *)
                      app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_02);
          sVar33 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                             (paStack00000000000000d8);
          local_1c0 = piVar28;
          pvStack_1b8 = pvVar29;
          pvStack_1b8 = runtime::runtime_convTstring((string)sVar33);
          local_1c0 = &string___String_type;
          _Var51.len = 1;
          _Var51.array = (interface___ *)&local_1c0;
          _Var51.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_200,_Var51);
        }
        return;
      }
      if (mVar48.~r0 != false) {
        ctx.data = pvStack00000000000000e8;
        ctx.tab = (runtime_itab *)local_1f0;
                    /* Unresolved local var: string randomSensitiveAnswerReply@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       replySensitive@[???] */
        bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
        if (!bVar13) {
          sVar32 = strconv::strconv_FormatInt(0,10);
          runtime::runtime_convTstring(sVar32);
          (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                            in_stack_fffffffffffffc00);
          val.len = local_398;
          val.str = local_298;
          runtime::runtime_convTstring(val);
          (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                            in_stack_fffffffffffffc00);
          val_00.len = local_3b0;
          val_00.str = local_2b0;
          runtime::runtime_convTstring(val_00);
          (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                            in_stack_fffffffffffffc00);
          app_internal_web_service_chat_service___service__getCompletionTokens
                    (paStack00000000000000d8);
          c_00.data = pvStack00000000000000e8;
          c_00.tab = (runtime_itab *)local_1f0;
          local_200 = (go_uber_org_zap_SugaredLogger *)
                      app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
          sVar33 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                             (paStack00000000000000d8);
          local_1c0 = piVar28;
          pvStack_1b8 = pvVar29;
          pvStack_1b8 = runtime::runtime_convTstring((string)sVar33);
          local_1c0 = &string___String_type;
          _Var49.len = 1;
          _Var49.array = (interface___ *)&local_1c0;
          _Var49.cap = 1;
          go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_200,_Var49);
        }
        sVar33 = app/internal/web/repository/api_repo/sensitive_word_repo::
                 app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                           ();
        local_390 = sVar33.len;
        local_290 = sVar33.str;
        local_c0 = piVar28;
        pvStack_b8 = pvVar29;
        runtime::runtime_duffzero_00474390(&local_e8);
        local_a0 = runtime::runtime_newobject
                             (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                               ::
                               _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices___Array_type
                               .Type);
        (*local_a0)[0].Delta.len = local_390;
        (*local_a0)[0].Delta.str = (char *)local_290;
        (*local_a0)[0].FinishReason.len = 0xe;
        (*local_a0)[0].FinishReason.str = "content_filter";
        local_98 = 1;
        local_90 = 1;
        local_88 = "success";
        local_80 = 7;
        local_78 = "success";
        local_70 = 7;
        pvVar16 = runtime::runtime_convT
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                              .Type,&local_c0);
        v_00.data = pvVar16;
        v_00.tab = (interface____itab *)
                   &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                    app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
        ;
        mVar46 = encoding/json::encoding_json_Marshal(v_00);
        local_3a0 = mVar46.~r0.cap;
        local_3a8 = mVar46.~r0.len;
        local_2a8 = mVar46.~r0.array;
        paVar17 = runtime::runtime_newobject
                            (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
        (paVar17->Data).len = local_3a8;
        (paVar17->Data).cap = local_3a0;
        (paVar17->Data).array = local_2a8;
        sVar10.len = iStack00000000000000f8;
        sVar10.str = pcStack00000000000000f0;
        app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                  (paStack00000000000000d8->es,sVar10,paVar17);
        c_01.data = pvStack00000000000000e8;
        c_01.tab = (runtime_itab *)local_1f0;
        local_200 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
        local_190 = &string___String_type;
        psStack_188 = &gostr_completions_evaluate_response_;
        a1_02.len = local_390;
        a1_02.str = (char *)local_290;
        a0_04.len = local_3b0;
        a0_04.str = local_2b0;
        local_180 = piVar28;
        pvStack_178 = pvVar29;
        sVar32 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_04,a1_02);
        pvStack_178 = runtime::runtime_convTstring(sVar32);
        local_180 = &string___String_type;
        _Var50.len = 2;
        _Var50.array = (interface___ *)&local_190;
        _Var50.cap = 2;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_200,_Var50);
        return;
      }
    }
    if (((*(int *)(local_240 + 0x50) == 3) && (**(short **)(local_240 + 0x48) == 0x6e65)) &&
       ((char)(*(short **)(local_240 + 0x48))[1] == 'd')) {
      ctx_01.data = pvStack00000000000000e8;
      ctx_01.tab = (runtime_itab *)local_1f0;
      bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_01);
      if (!bVar13) {
        sVar32 = strconv::strconv_FormatInt(0,10);
        runtime::runtime_convTstring(sVar32);
        (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                          in_stack_fffffffffffffc00);
        val_03.len = local_398;
        val_03.str = local_298;
        runtime::runtime_convTstring(val_03);
        (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                          in_stack_fffffffffffffc00);
        val_04.len = local_3b0;
        val_04.str = local_2b0;
        runtime::runtime_convTstring(val_04);
        (*local_1f0->Set)(pvStack00000000000000e8,in_stack_fffffffffffffbf0,
                          in_stack_fffffffffffffc00);
        app_internal_web_service_chat_service___service__getCompletionTokens
                  (paStack00000000000000d8);
        c_03.data = pvStack00000000000000e8;
        c_03.tab = (runtime_itab *)local_1f0;
        local_200 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_03);
        sVar33 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (paStack00000000000000d8);
        local_1c0 = piVar28;
        pvStack_1b8 = pvVar29;
        pvStack_1b8 = runtime::runtime_convTstring((string)sVar33);
        local_1c0 = &string___String_type;
        _Var52.len = 1;
        _Var52.array = (interface___ *)&local_1c0;
        _Var52.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_200,_Var52);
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
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       responseForEvaluate@[???] */
      break;
    }
    newLen = (error_itab *)((int)&local_328->inter + 1);
    if (local_320 < newLen) {
      rVar45 = runtime::runtime_growslice
                         (local_238,(int)newLen,(int)local_320,1,
                          &app/pkg/r3labs/sse::_app_pkg_r3labs_sse_Event___Pointer_type.Type);
      peVar21 = (error_itab *)rVar45.cap;
      newLen = (error_itab *)rVar45.len;
      piVar14 = rVar45.array;
    }
    else {
      piVar14 = local_238;
      peVar21 = local_320;
    }
    piVar14[(int)((int)&newLen[-1].Error + 7)] = local_240;
    if (5 < (int)newLen) {
      local_2f0 = peVar21;
      local_2e8 = newLen;
      local_208 = piVar14;
      local_1e0 = runtime::runtime_newobject
                            (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                              ::
                              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                              .Type);
      v_03.data = local_1e0;
      v_03.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                  _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
      ;
      eVar31 = encoding/json::encoding_json_Unmarshal(*(__byte *)(*local_208 + 0x30),v_03);
      pvVar16 = eVar31.data;
      paVar22 = local_1e0;
      if ((local_1e0->Choices).len == 0) {
        bVar13 = false;
      }
      else {
        paVar3 = (local_1e0->Choices).array;
        piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00df977f:
          pvVar23 = (unsafe_Pointer)0x0;
        }
        else {
          uVar1 = (piVar4->Type).Hash;
          puVar5 = (paVar3->Delta).Content.data;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00df977f;
            pvVar23 = (unsafe_Pointer)puVar5[1];
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00df977f;
            piVar14 = (int *)*puVar5;
            iVar20 = puVar5[1];
            peVar21 = (error_itab *)0x0;
            a0_00 = (string)ZEXT816(0);
            local_2e0 = iVar20;
            while( true ) {
              pvVar23 = (unsafe_Pointer)a0_00.len;
              eVar31.data = pvVar23;
              eVar31.tab = peVar21;
              if (iVar20 <= (int)peVar21) break;
              piVar7 = (internal_abi_MapType *)*piVar14;
              if (piVar7 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar7->Type).Hash;
                prVar27 = (runtime_hmap *)piVar14[1];
                local_2f8 = peVar21;
                local_210 = piVar14;
                if (uVar1 == 0x778cdb8) {
                  if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                    a0_00 = runtime::runtime_concatstring2
                                      ((runtime_tmpBuf *)0x0,a0_00,*(string *)prVar27);
                    peVar21 = local_2f8;
                    paVar22 = local_1e0;
                    iVar20 = local_2e0;
                    piVar14 = local_210;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  if (piVar7 == &map_string_interface______Map_type) {
                    local_378 = pvVar23;
                    local_278 = a0_00.str;
                    runtime::runtime_duffzero_0047438b(&local_88);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar27,&local_68);
                    pvVar16 = local_378;
                    pcVar25 = local_278;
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
                      local_308 = (unsafe_Pointer)sVar37.len;
                      local_220 = sVar37.str;
                      runtime::runtime_mapiternext(&local_68);
                      pvVar16 = local_308;
                      pcVar25 = local_220;
                    }
                    peVar21 = local_2f8;
                    paVar22 = local_1e0;
                    iVar20 = local_2e0;
                    piVar14 = local_210;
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
LAB_00df982a:
          a1 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (piVar4->Type).Hash;
          psVar6 = (paVar3->Delta).Content.data;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00df982a;
            a1 = *psVar6;
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00df982a;
            piVar14 = (int *)psVar6->str;
            iVar20 = psVar6->len;
            peVar21 = (error_itab *)0x0;
            a1 = (string)ZEXT816(0);
            local_2e0 = iVar20;
            while( true ) {
              if (iVar20 <= (int)peVar21) break;
              piVar7 = (internal_abi_MapType *)*piVar14;
              if (piVar7 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar7->Type).Hash;
                prVar27 = (runtime_hmap *)piVar14[1];
                local_2f8 = peVar21;
                local_210 = piVar14;
                if (uVar1 == 0x778cdb8) {
                  if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                    a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)prVar27)
                    ;
                    peVar21 = local_2f8;
                    iVar20 = local_2e0;
                    piVar14 = local_210;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  if (piVar7 == &map_string_interface______Map_type) {
                    local_380 = (unsafe_Pointer)a1.len;
                    local_280 = a1.str;
                    runtime::runtime_duffzero_0047438b(&local_88);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar27,&local_68);
                    pvVar16 = local_380;
                    pcVar25 = local_280;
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
                      local_308 = (unsafe_Pointer)sVar36.len;
                      local_220 = sVar36.str;
                      runtime::runtime_mapiternext(&local_68);
                      pvVar16 = local_308;
                      pcVar25 = local_220;
                    }
                    peVar21 = local_2f8;
                    iVar20 = local_2e0;
                    piVar14 = local_210;
                  }
                }
              }
              piVar14 = piVar14 + 2;
              peVar21 = (error_itab *)((int)&peVar21->inter + 1);
            }
          }
        }
        a0_06.len = local_3b0;
        a0_06.str = local_2b0;
        sVar35 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_06,a1);
        iVar20 = sVar35.len;
        paVar22 = local_1e0;
      }
      else {
        sVar35.len = (int)pvVar16;
        sVar35.str = local_2b0;
        iVar20 = local_3b0;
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
      local_3b0 = iVar20;
      local_2b0 = pcVar25;
      if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00df98d3:
        a0 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar4->Type).Hash;
        psVar6 = (paVar3->Delta).Content.data;
        if (uVar1 == 0x778cdb8) {
          if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00df98d3;
          a0 = *psVar6;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00df98d3;
          piVar14 = (int *)psVar6->str;
          iVar20 = psVar6->len;
          peVar21 = (error_itab *)0x0;
          a0 = (string)ZEXT816(0);
          local_2e0 = iVar20;
          while( true ) {
            if (iVar20 <= (int)peVar21) break;
            piVar7 = (internal_abi_MapType *)*piVar14;
            if (piVar7 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar7->Type).Hash;
              prVar27 = (runtime_hmap *)piVar14[1];
              local_2f8 = peVar21;
              local_210 = piVar14;
              if (uVar1 == 0x778cdb8) {
                if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                  a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)prVar27);
                  peVar21 = local_2f8;
                  iVar20 = local_2e0;
                  piVar14 = local_210;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                piVar26 = &map_string_interface______Map_type;
                if (piVar7 == &map_string_interface______Map_type) {
                  local_300 = a0.len;
                  local_218 = a0.str;
                  runtime::runtime_duffzero_0047438b(&local_88);
                  runtime::runtime_mapiterinit(piVar26,prVar27,&local_68);
                  iVar20 = local_300;
                  pcVar25 = local_218;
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
                    local_388 = sVar34.len;
                    local_288 = sVar34.str;
                    runtime::runtime_mapiternext(&local_68);
                    iVar20 = local_388;
                    pcVar25 = local_288;
                  }
                  peVar21 = local_2f8;
                  iVar20 = local_2e0;
                  piVar14 = local_210;
                }
              }
            }
            piVar14 = piVar14 + 2;
            peVar21 = (error_itab *)((int)&peVar21->inter + 1);
          }
        }
      }
      local_388 = a0.len;
      local_288 = a0.str;
      local_170 = piVar28;
      pvStack_168 = pvVar29;
      runtime::runtime_duffzero_00474390(&pvStack_198);
      paaVar15 = runtime::runtime_newobject
                           (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices___Array_type
                             .Type);
      (*paaVar15)[0].Delta.len = local_388;
      (*paaVar15)[0].Delta.str = local_288;
      if ((local_1e0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex();
      }
      paVar3 = (local_1e0->Choices).array;
      pcVar25 = (paVar3->FinishReason).str;
      (*paaVar15)[0].FinishReason.len = (paVar3->FinishReason).len;
      (*paaVar15)[0].FinishReason.str = pcVar25;
      local_148 = 1;
      local_140 = 1;
      local_138 = "success";
      local_130 = 7;
      local_128 = "success";
      local_120 = 7;
      local_150 = paaVar15;
      pvVar16 = runtime::runtime_convT
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                            .Type,&local_170);
      v.data = pvVar16;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
      ;
      mVar46 = encoding/json::encoding_json_Marshal(v);
      local_3c0 = mVar46.~r0.cap;
      local_3d0 = mVar46.~r0.len;
      local_2d0 = mVar46.~r0.array;
      paVar17 = runtime::runtime_newobject
                          (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
      (paVar17->Data).len = local_3d0;
      (paVar17->Data).cap = local_3c0;
      (paVar17->Data).array = local_2d0;
      sVar9.len = iStack00000000000000f8;
      sVar9.str = pcStack00000000000000f0;
      app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
                (paStack00000000000000d8->es,sVar9,paVar17);
      peVar21 = (error_itab *)((int)&local_2f0[-1].Error + 7);
      piVar14 = local_208 + 1;
      newLen = (error_itab *)((int)&local_2e8[-1].Error + 7);
    }
  } while( true );
LAB_00dfa908:
  if ((int)local_328 <= (int)puVar18) {
    time::time_Sleep(100000000);
    c_11.data = pvStack00000000000000e8;
    c_11.tab = (runtime_itab *)local_1f0;
    local_200 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_11);
    local_190 = &string___String_type;
    psStack_188 = &gostr_completions_evaluate_response_;
    val_05.len = local_3b0;
    val_05.str = local_2b0;
    local_180 = piVar28;
    pvStack_178 = pvVar29;
    pvStack_178 = runtime::runtime_convTstring(val_05);
    local_180 = &string___String_type;
    _Var53.len = 2;
    _Var53.array = (interface___ *)&local_190;
    _Var53.cap = 2;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_200,_Var53);
    return;
  }
  local_230 = local_238[(int)puVar18];
  local_348 = puVar18;
  local_1d8 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                          .Type);
  v_04.data = local_1d8;
  v_04.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
  ;
  eVar38 = encoding/json::encoding_json_Unmarshal(*(__byte *)(local_230 + 0x30),v_04);
  pvVar16 = eVar38.data;
  paVar22 = local_1d8;
  if ((local_1d8->Choices).len == 0) {
    bVar13 = false;
  }
  else {
    paVar3 = (local_1d8->Choices).array;
    piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfaa0f:
      a0_02.len = 0;
      a0_02.str = extraout_RSI;
    }
    else {
      uVar1 = (piVar4->Type).Hash;
      puVar5 = (paVar3->Delta).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfaa0f;
        a0_02.len = puVar5[1];
        a0_02.str = extraout_RSI;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfaa0f;
        piVar14 = (int *)*puVar5;
        iVar20 = puVar5[1];
        peVar21 = (error_itab *)0x0;
        a0_02 = (string)ZEXT816(0);
        local_2e0 = iVar20;
        while( true ) {
          eVar38.data = (error_itab *)a0_02.len;
          eVar38.tab = peVar21;
          if (iVar20 <= (int)peVar21) break;
          piVar7 = (internal_abi_MapType *)*piVar14;
          if (piVar7 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar7->Type).Hash;
            prVar27 = (runtime_hmap *)piVar14[1];
            local_2e8 = peVar21;
            local_210 = piVar14;
            if (uVar1 == 0x778cdb8) {
              if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                a0_02 = runtime::runtime_concatstring2
                                  ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar27);
                peVar21 = local_2e8;
                paVar22 = local_1d8;
                iVar20 = local_2e0;
                piVar14 = local_210;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar7 == &map_string_interface______Map_type) {
                local_360 = (error_itab *)a0_02.len;
                local_260 = a0_02.str;
                runtime::runtime_duffzero_0047438b(&local_88);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar27,&local_68);
                peVar21 = local_360;
                pcVar25 = local_260;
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
                  local_2f0 = (error_itab *)sVar42.len;
                  local_218 = sVar42.str;
                  runtime::runtime_mapiternext(&local_68);
                  peVar21 = local_2f0;
                  pcVar25 = local_218;
                }
                peVar21 = local_2e8;
                paVar22 = local_1d8;
                iVar20 = local_2e0;
                piVar14 = local_210;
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
LAB_00dfaab5:
      a1_00 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar4->Type).Hash;
      psVar6 = (paVar3->Delta).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfaab5;
        a1_00 = *psVar6;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfaab5;
        piVar14 = (int *)psVar6->str;
        iVar20 = psVar6->len;
        peVar21 = (error_itab *)0x0;
        a1_00 = (string)ZEXT816(0);
        local_2e0 = iVar20;
        while( true ) {
          if (iVar20 <= (int)peVar21) break;
          piVar7 = (internal_abi_MapType *)*piVar14;
          if (piVar7 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar7->Type).Hash;
            prVar27 = (runtime_hmap *)piVar14[1];
            local_2e8 = peVar21;
            local_210 = piVar14;
            if (uVar1 == 0x778cdb8) {
              if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                a1_00 = runtime::runtime_concatstring2
                                  ((runtime_tmpBuf *)0x0,a1_00,*(string *)prVar27);
                peVar21 = local_2e8;
                iVar20 = local_2e0;
                piVar14 = local_210;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar7 == &map_string_interface______Map_type) {
                local_368 = (error_itab *)a1_00.len;
                local_268 = a1_00.str;
                runtime::runtime_duffzero_0047438b(&local_88);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar27,&local_68);
                peVar21 = local_368;
                pcVar25 = local_268;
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
                  local_2f0 = (error_itab *)sVar41.len;
                  local_218 = sVar41.str;
                  runtime::runtime_mapiternext(&local_68);
                  peVar21 = local_2f0;
                  pcVar25 = local_218;
                }
                peVar21 = local_2e8;
                iVar20 = local_2e0;
                piVar14 = local_210;
              }
            }
          }
          piVar14 = piVar14 + 2;
          peVar21 = (error_itab *)((int)&peVar21->inter + 1);
        }
      }
    }
    a0_10.len = local_3b0;
    a0_10.str = local_2b0;
    sVar40 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_10,a1_00);
    iVar20 = sVar40.len;
    paVar22 = local_1d8;
  }
  else {
    sVar40.len = (int)pvVar16;
    sVar40.str = local_2b0;
    iVar20 = local_3b0;
  }
  if ((paVar22->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(0,sVar40.len,0);
  }
  paVar3 = (paVar22->Choices).array;
  pcVar25 = (paVar3->FinishReason).str;
  iVar24 = (paVar3->FinishReason).len;
  local_3b0 = iVar20;
  local_2b0 = sVar40.str;
  if (local_348 == (undefined1 *)((int)&local_328[-1].Error + 7)) {
    c_04.data = pvStack00000000000000e8;
    c_04.tab = (runtime_itab *)local_1f0;
    local_2e0 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_04);
    c_05.data = pvStack00000000000000e8;
    c_05.tab = (runtime_itab *)local_1f0;
    local_2e8 = (error_itab *)
                app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_05);
    c_06.data = pvStack00000000000000e8;
    c_06.tab = (runtime_itab *)local_1f0;
    local_2f0 = (error_itab *)app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_06);
    c_07.data = pvStack00000000000000e8;
    c_07.tab = (runtime_itab *)local_1f0;
    local_2f8 = (error_itab *)
                app/internal/pkg/intid::app_internal_pkg_intid_CompletionTokensInt(c_07);
    c_08.data = pvStack00000000000000e8;
    c_08.tab = (runtime_itab *)local_1f0;
    local_300 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_08);
    c_09.data = pvStack00000000000000e8;
    c_09.tab = (runtime_itab *)local_1f0;
    local_308 = (unsafe_Pointer)app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_09)
    ;
    c_10.data = pvStack00000000000000e8;
    c_10.tab = (runtime_itab *)local_1f0;
    local_310 = app/internal/pkg/intid::app_internal_pkg_intid_PromptCacheHitTokensInt(c_10);
    paVar19 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage___Struct_type
                          .Type);
    paVar19->PromptTokens = local_2e0;
    paVar19->CompletionTokens = (int)local_2e8;
    paVar19->TotalTokens = (int)(local_2f0->_ + (int)(local_2f8->_ + -0x28));
    paVar19->PromptCacheHitTokens = local_300;
    paVar19->PromptCacheMissTokens = (int)local_308 - local_310;
    local_1d8->Usage = paVar19;
    pcVar25 = &DAT_010ea9ef;
    iVar24 = 4;
    paVar22 = local_1d8;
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
  local_340 = iVar24;
  local_248 = pcVar25;
  if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00dfad49:
    a0_01 = (string)ZEXT816(0);
  }
  else {
    uVar1 = (piVar4->Type).Hash;
    psVar6 = (paVar3->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00dfad49;
      a0_01 = *psVar6;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type)) goto LAB_00dfad49;
      piVar14 = (int *)psVar6->str;
      iVar20 = psVar6->len;
      peVar21 = (error_itab *)0x0;
      a0_01 = (string)ZEXT816(0);
      local_2e0 = iVar20;
      while( true ) {
        if (iVar20 <= (int)peVar21) break;
        piVar7 = (internal_abi_MapType *)*piVar14;
        if (piVar7 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar7->Type).Hash;
          prVar27 = (runtime_hmap *)piVar14[1];
          local_2e8 = peVar21;
          local_210 = piVar14;
          if (uVar1 == 0x778cdb8) {
            if (piVar7 == (internal_abi_MapType *)&string___String_type) {
              a0_01 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,*(string *)prVar27)
              ;
              peVar21 = local_2e8;
              iVar20 = local_2e0;
              piVar14 = local_210;
            }
          }
          else if ((uVar1 == 0x38a195a4) &&
                  (piVar26 = &map_string_interface______Map_type,
                  piVar7 == &map_string_interface______Map_type)) {
            local_318 = a0_01.len;
            local_228 = a0_01.str;
            runtime::runtime_duffzero_0047438b(&local_88);
            runtime::runtime_mapiterinit(piVar26,prVar27,&local_68);
            iVar20 = local_318;
            pcVar25 = local_228;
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
              local_370 = sVar39.len;
              local_270 = sVar39.str;
              runtime::runtime_mapiternext(&local_68);
              iVar20 = local_370;
              pcVar25 = local_270;
            }
            peVar21 = local_2e8;
            iVar20 = local_2e0;
            piVar14 = local_210;
          }
        }
        piVar14 = piVar14 + 2;
        peVar21 = (error_itab *)((int)&peVar21->inter + 1);
      }
    }
  }
  local_370 = a0_01.len;
  local_270 = a0_01.str;
  local_118 = piVar28;
  pvStack_110 = pvVar29;
  runtime::runtime_duffzero_00474390(&local_140);
  local_f8 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponseChoices___Array_type
                         .Type);
  (*local_f8)[0].Delta.len = local_370;
  (*local_f8)[0].Delta.str = local_270;
  (*local_f8)[0].FinishReason.len = local_340;
  (*local_f8)[0].FinishReason.str = local_248;
  local_f0 = 1;
  local_e8 = 1;
  local_e0 = "success";
  local_d8 = 7;
  local_d0 = "success";
  local_c8 = 7;
  pvVar16 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                        .Type,&local_118);
  v_01.data = pvVar16;
  v_01.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
  ;
  mVar46 = encoding/json::encoding_json_Marshal(v_01);
  local_3b8 = mVar46.~r0.cap;
  local_3c8 = mVar46.~r0.len;
  local_2c8 = mVar46.~r0.array;
  paVar17 = runtime::runtime_newobject
                      (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (paVar17->Data).len = local_3c8;
  (paVar17->Data).cap = local_3b8;
  (paVar17->Data).array = local_2c8;
  sVar11.len = iStack00000000000000f8;
  sVar11.str = pcStack00000000000000f0;
  app/pkg/r3labs/sse::app_pkg_r3labs_sse___Server__Publish
            (paStack00000000000000d8->es,sVar11,paVar17);
  puVar18 = local_348 + 1;
  goto LAB_00dfa908;
}

