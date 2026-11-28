// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).appendBufferData  (FUNC-0xe25f60, entry 0xe25f60)


/* WARNING: Removing unreachable block (ram,0x00e26a8d) */
/* WARNING: Removing unreachable block (ram,0x00e26a05) */
/* WARNING: Removing unreachable block (ram,0x00e26977) */
/* WARNING: Removing unreachable block (ram,0x00e264b6) */
/* WARNING: Removing unreachable block (ram,0x00e26466) */
/* WARNING: Removing unreachable block (ram,0x00e275e2) */
/* WARNING: Removing unreachable block (ram,0x00e269ae) */
/* WARNING: Removing unreachable block (ram,0x00e26a56) */
/* WARNING: Removing unreachable block (ram,0x00e26af9) */
/* WARNING: Removing unreachable block (ram,0x00e260e0) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).appendBufferData(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, []*app/pkg/r3labs/sse.Event
   bufferData, app/pkg/r3labs/sse.Event * event, []*app/pkg/r3labs/sse.Event ~r0, error ~r1)
   Golang function info: {@address 021e9c78 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4486
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).appendBufferData(8, struct? {8, 8}, struct? {8,
   8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*service) appendBufferData(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn____app_pkg_r3labs_sse_Event_error_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__appendBufferData
          (app_internal_web_service_chat_service_service *self)

{
  uint32 uVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *paVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  uint8 *puVar5;
  undefined8 *puVar6;
  internal_abi_MapType *piVar7;
  internal_abi_Type *piVar8;
  string sVar9;
  string sVar10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar11;
  string sVar12;
  bool bVar13;
  bool bVar14;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar15;
  unsafe_Pointer pvVar16;
  uint uVar17;
  int iVar18;
  app_pkg_r3labs_sse_Event *paVar19;
  int iVar20;
  uint uVar21;
  void *in_RCX;
  char *pcVar22;
  char *pcVar23;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse *paVar24
  ;
  runtime_itab *in_RBX;
  void *extraout_RBX;
  uint extraout_RBX_00;
  uint uVar25;
  uint uVar26;
  uint uVar27;
  uint in_RSI;
  int extraout_RSI;
  int extraout_RSI_00;
  char *in_RDI;
  char *extraout_RDI;
  char *extraout_RDI_00;
  char *extraout_RDI_01;
  uint in_R8;
  int *piVar28;
  int in_R9;
  runtime_hmap *prVar29;
  internal_abi_MapType *piVar30;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  error eVar31;
  string s;
  string new;
  any v;
  string s_00;
  string s_01;
  string sVar32;
  string a0;
  string sVar33;
  string a0_00;
  string sVar34;
  string s_02;
  string sVar35;
  string a0_01;
  string sVar36;
  string a0_02;
  string sVar37;
  string sVar38;
  string sVar39;
  string sVar40;
  string sVar41;
  string sVar42;
  string sVar43;
  string a0_03;
  string sVar44;
  string s_03;
  string sVar45;
  string a1;
  string sVar46;
  string sVar47;
  string sVar48;
  runtime_slice rVar49;
  ___app_pkg_r3labs_sse_Event bufferData;
  __byte data;
  multireturn____app_pkg_r3labs_sse_Event_error_ mVar50;
  multireturn____app_pkg_r3labs_sse_Event_error_ mVar51;
  multireturn____app_pkg_r3labs_sse_Event_error_ mVar52;
  multireturn___byte_error_ mVar53;
  multireturn____app_pkg_r3labs_sse_Event_error_ mVar54;
  multireturn____app_pkg_r3labs_sse_Event_error_ mVar55;
  multireturn_encoding_json_RawMessage_error_int_ mVar56;
  any v_00;
  any v_01;
  any v_02;
  string substr;
  string substr_00;
  string potVal;
  string substr_01;
  string substr_02;
  string old;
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
  string a0_16;
  string a0_17;
  string a0_18;
  string a0_19;
  string a0_20;
  app_internal_web_service_chat_service_service *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *pcStack0000000000000020;
  uint uStack0000000000000028;
  uint uStack0000000000000030;
  int iStack0000000000000038;
  undefined1 auStackY_6b8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffff9c8;
  string in_stack_fffffffffffff9d8;
  undefined1 local_5b8 [239];
  char local_4c9;
  uint local_4c8;
  int local_4c0;
  int local_4b8;
  undefined8 local_4b0;
  int local_4a8;
  int local_4a0;
  int local_498;
  int local_490;
  uint local_488;
  uint local_480;
  uint local_478;
  uint local_470;
  uint local_468;
  uint local_460;
  uint local_458;
  uint local_450;
  uint local_448;
  uint local_440;
  uint local_438;
  uint local_430;
  uint local_428;
  uint local_420;
  uint local_418;
  uint local_410;
  uint local_408;
  uint local_400;
  int local_3f8;
  int local_3f0;
  uint local_3e8;
  uint local_3e0;
  uint local_3d8;
  uint8 *local_3d0;
  uint8 *local_3c8;
  undefined8 local_3c0;
  char *local_3b8;
  uint8 *local_3b0;
  char *local_3a8;
  char *local_3a0;
  char *local_398;
  char *local_390;
  char *local_388;
  char *local_380;
  char *local_378;
  char *local_370;
  char *local_368;
  char *local_360;
  char *local_358;
  char *local_350;
  char *local_348;
  char *local_340;
  char *local_338;
  char *local_330;
  char *local_328;
  int *local_320;
  char *local_318;
  app_pkg_r3labs_sse_Event *local_310;
  char *local_308;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_300;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_2f8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_2f0;
  runtime_hiter local_2e8;
  undefined1 local_288 [57];
  char local_24f;
  undefined1 local_148 [320];
  
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  uStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
  uStack0000000000000030 = in_R8;
  iStack0000000000000038 = in_R9;
                    /* Unresolved local var: bool usePot@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
  while (local_5b8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  c_00.data = pvStack0000000000000018;
  c_00.tab = prStack0000000000000010;
  local_308 = pcStack0000000000000020;
  app/internal/pkg/intid::app_internal_pkg_intid_RealModelString(c_00);
  runtime::runtime_duffzero_0047433d(local_148);
  pmVar15 = (*((self->admManageApi).tab)->GetModelConfig)
                      ((self->admManageApi).data,prStack0000000000000010,in_stack_fffffffffffff9c8,
                       in_stack_fffffffffffff9d8);
  runtime::runtime_duffcopy_00474628(local_148,auStackY_6b8 + 0x80);
  runtime::runtime_duffcopy_00474628(local_288,local_148);
  if (pmVar15 !=
      (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
       *)0x0) {
    mVar52.~r0.len = uStack0000000000000028;
    mVar52.~r0.array = (app_pkg_r3labs_sse_Event **)local_308;
    mVar52.~r0.cap = uStack0000000000000030;
    mVar52.~r1.data = extraout_RBX;
    mVar52.~r1.tab = (runtime_itab *)pmVar15;
    return mVar52;
  }
  if (local_24f == '\0') {
    uStack0000000000000028 = uStack0000000000000028 + 1;
    if (uStack0000000000000030 < uStack0000000000000028) {
      rVar49 = runtime::runtime_growslice
                         (local_308,uStack0000000000000028,uStack0000000000000030,1,
                          &app/pkg/r3labs/sse::_app_pkg_r3labs_sse_Event___Pointer_type.Type);
      uStack0000000000000030 = rVar49.cap;
      uStack0000000000000028 = rVar49.len;
      local_308 = rVar49.array;
    }
    *(int *)(local_308 + uStack0000000000000028 * 8 + -8) = iStack0000000000000038;
    mVar50.~r0.len = uStack0000000000000028;
    mVar50.~r0.array = (app_pkg_r3labs_sse_Event **)local_308;
    mVar50.~r0.cap = uStack0000000000000030;
    mVar50.~r1 = (error)ZEXT816(0);
    return mVar50;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???]
                       Unresolved local var: bool needConcatFlag@[???]
                       Unresolved local var: int startIdx@[???]
                       Unresolved local var: int idxStartNew@[???]
                       Unresolved local var: int idxEndNew@[???]
                       Unresolved local var: []uint8 elem@[???]
                       Unresolved local var: []uint8 joinResponse@[???]
                       Unresolved local var: string lastElemContent@[???] */
  local_2f0 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                          .Type);
  v_00.data = local_2f0;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(*(__byte *)(iStack0000000000000038 + 0x30),v_00);
  if ((local_2f0->Choices).len == 0) {
    mVar51.~r0.len = uStack0000000000000028;
    mVar51.~r0.array = (app_pkg_r3labs_sse_Event **)local_308;
    mVar51.~r0.cap = uStack0000000000000030;
    mVar51.~r1 = (error)ZEXT816(0);
    return mVar51;
  }
  bufferData.len = uStack0000000000000028;
  bufferData.array = (app_pkg_r3labs_sse_Event **)local_308;
  bufferData.cap = uStack0000000000000030;
  local_4c9 = app_internal_web_service_chat_service_needConcat(bufferData);
  if ((bool)local_4c9) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &responseLast@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &responseNew@[???]
                       Unresolved local var: []uint8 lastElem@[???]
                       Unresolved local var: string lastElemContent@[???]
                       Unresolved local var: []uint8 newElem@[???]
                       Unresolved local var: string newElemContent@[???] */
    local_2f8 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                            .Type);
    if (uStack0000000000000028 <= uStack0000000000000028 - 1) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(uStack0000000000000028 - 1);
    }
    v_01.data = local_2f8;
    v_01.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
    ;
    encoding/json::encoding_json_Unmarshal
              (*(__byte *)(*(int *)(local_308 + uStack0000000000000028 * 8 + -8) + 0x30),v_01);
    if ((local_2f8->Choices).len == 0) {
      bVar14 = false;
    }
    else {
      paVar2 = (local_2f8->Choices).array;
      if ((internal_abi_Type *)(paVar2->Delta).Content.tab == &string___String_type) {
        bVar13 = runtime::runtime_efaceeq
                           (&string___String_type,(paVar2->Delta).Content.data,&DAT_01af1490);
        bVar14 = !bVar13;
      }
      else {
        bVar14 = true;
      }
    }
    if (!bVar14) {
      sVar47 = (string)ZEXT816(0);
      goto LAB_00e26324;
    }
    if ((local_2f8->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    paVar2 = (local_2f8->Choices).array;
    piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e262c9:
      sVar47 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar3->Type).Hash;
      psVar4 = (paVar2->Delta).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e262c9;
        sVar47 = *psVar4;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e262c9;
        piVar28 = (int *)psVar4->str;
        uVar17 = psVar4->len;
        uVar21 = 0;
        sVar47 = (string)ZEXT816(0);
        local_3d8 = uVar17;
        while( true ) {
          if ((int)uVar17 <= (int)uVar21) break;
          piVar7 = (internal_abi_MapType *)*piVar28;
          if (piVar7 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar7->Type).Hash;
            prVar29 = (runtime_hmap *)piVar28[1];
            local_3e0 = uVar21;
            local_320 = piVar28;
            if (uVar1 == 0x778cdb8) {
              if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                sVar47 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,sVar47,*(string *)prVar29);
                uVar21 = local_3e0;
                uVar17 = local_3d8;
                piVar28 = local_320;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              piVar30 = &map_string_interface______Map_type;
              if (piVar7 == &map_string_interface______Map_type) {
                local_410 = sVar47.len;
                local_330 = sVar47.str;
                runtime::runtime_duffzero_0047438b(&local_308);
                runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                uVar17 = local_410;
                pcVar22 = local_330;
                while (sVar47.len = uVar17, sVar47.str = pcVar22,
                      local_2e8.key != (unsafe_Pointer)0x0) {
                  piVar8 = *(internal_abi_Type **)local_2e8.elem;
                  if (piVar8 == (internal_abi_Type *)0x0) {
                    sVar48.len = uVar17;
                    sVar48.str = pcVar22;
                  }
                  else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                    a0_20.len = uVar17;
                    a0_20.str = pcVar22;
                    sVar48 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_20,
                                        **(string **)((int)local_2e8.elem + 8));
                  }
                  else {
                    sVar48.len = uVar17;
                    sVar48.str = pcVar22;
                  }
                  local_3e8 = sVar48.len;
                  local_328 = sVar48.str;
                  runtime::runtime_mapiternext(&local_2e8);
                  uVar17 = local_3e8;
                  pcVar22 = local_328;
                }
                uVar21 = local_3e0;
                uVar17 = local_3d8;
                piVar28 = local_320;
              }
            }
          }
          piVar28 = piVar28 + 2;
          uVar21 = uVar21 + 1;
        }
      }
    }
LAB_00e26324:
    local_4a0 = sVar47.len;
    local_3b8 = sVar47.str;
    local_3c0 = *(undefined8 *)(iStack0000000000000038 + 0x30);
    local_4b0 = *(undefined8 *)(iStack0000000000000038 + 0x38);
    local_4a8 = *(int *)(iStack0000000000000038 + 0x40);
    local_300 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                            .Type);
    data.len = local_4b0;
    data.array = (uint8 *)local_3c0;
    data.cap = local_4a8;
    v_02.data = local_300;
    v_02.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
    ;
    eVar31 = encoding/json::encoding_json_Unmarshal(data,v_02);
    iVar20 = (local_300->Choices).len;
    if (iVar20 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,eVar31.data,0);
    }
    if (iVar20 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,eVar31.data,0);
    }
    paVar2 = (local_300->Choices).array;
    piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e26455:
      a1 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar3->Type).Hash;
      psVar4 = (paVar2->Delta).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e26455;
        a1 = *psVar4;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e26455;
        piVar28 = (int *)psVar4->str;
        uVar17 = psVar4->len;
        uVar21 = 0;
        a1 = (string)ZEXT816(0);
        local_3d8 = uVar17;
        while( true ) {
          if ((int)uVar17 <= (int)uVar21) break;
          piVar7 = (internal_abi_MapType *)*piVar28;
          if (piVar7 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar7->Type).Hash;
            prVar29 = (runtime_hmap *)piVar28[1];
            local_3e0 = uVar21;
            local_320 = piVar28;
            if (uVar1 == 0x778cdb8) {
              if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)prVar29);
                uVar21 = local_3e0;
                uVar17 = local_3d8;
                piVar28 = local_320;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar7 == &map_string_interface______Map_type) {
                local_418 = a1.len;
                local_338 = a1.str;
                runtime::runtime_duffzero_0047438b(&local_308);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar29,&local_2e8)
                ;
                uVar17 = local_418;
                pcVar22 = local_338;
                while (a1.len = uVar17, a1.str = pcVar22, local_2e8.key != (unsafe_Pointer)0x0) {
                  piVar8 = *(internal_abi_Type **)local_2e8.elem;
                  if (piVar8 == (internal_abi_Type *)0x0) {
                    sVar46.len = uVar17;
                    sVar46.str = pcVar22;
                  }
                  else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                    a0_19.len = uVar17;
                    a0_19.str = pcVar22;
                    sVar46 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_19,
                                        **(string **)((int)local_2e8.elem + 8));
                  }
                  else {
                    sVar46.len = uVar17;
                    sVar46.str = pcVar22;
                  }
                  local_3e8 = sVar46.len;
                  local_328 = sVar46.str;
                  runtime::runtime_mapiternext(&local_2e8);
                  uVar17 = local_3e8;
                  pcVar22 = local_328;
                }
                uVar21 = local_3e0;
                uVar17 = local_3d8;
                piVar28 = local_320;
              }
            }
          }
          piVar28 = piVar28 + 2;
          uVar21 = uVar21 + 1;
        }
      }
    }
    a0_04.len = local_4a0;
    a0_04.str = local_3b8;
    sVar47 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_04,a1);
    pvVar16 = runtime::runtime_convTstring(sVar47);
    if ((local_2f0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    paVar2 = (local_2f0->Choices).array;
    (paVar2->Delta).Content.tab = (interface____itab *)&string___String_type;
    (paVar2->Delta).Content.data = pvVar16;
  }
  if ((local_2f0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  paVar2 = (local_2f0->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e26569:
    s_03 = (string)ZEXT816(0);
  }
  else {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (paVar2->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e26569;
      s_03 = *psVar4;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e26569;
      piVar28 = (int *)psVar4->str;
      uVar17 = psVar4->len;
      uVar21 = 0;
      s_03 = (string)ZEXT816(0);
      local_3d8 = uVar17;
      while( true ) {
        if ((int)uVar17 <= (int)uVar21) break;
        piVar7 = (internal_abi_MapType *)*piVar28;
        if (piVar7 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar7->Type).Hash;
          prVar29 = (runtime_hmap *)piVar28[1];
          local_3e0 = uVar21;
          local_320 = piVar28;
          if (uVar1 == 0x778cdb8) {
            if (piVar7 == (internal_abi_MapType *)&string___String_type) {
              s_03 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_03,*(string *)prVar29);
              uVar21 = local_3e0;
              uVar17 = local_3d8;
              piVar28 = local_320;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            piVar30 = &map_string_interface______Map_type;
            if (piVar7 == &map_string_interface______Map_type) {
              local_420 = s_03.len;
              local_340 = s_03.str;
              runtime::runtime_duffzero_0047438b(&local_308);
              runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
              uVar17 = local_420;
              pcVar22 = local_340;
              while (s_03.len = uVar17, s_03.str = pcVar22, local_2e8.key != (unsafe_Pointer)0x0) {
                piVar8 = *(internal_abi_Type **)local_2e8.elem;
                if (piVar8 == (internal_abi_Type *)0x0) {
                  sVar45.len = uVar17;
                  sVar45.str = pcVar22;
                }
                else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                  a0_18.len = uVar17;
                  a0_18.str = pcVar22;
                  sVar45 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_18,
                                      **(string **)((int)local_2e8.elem + 8));
                }
                else {
                  sVar45.len = uVar17;
                  sVar45.str = pcVar22;
                }
                local_3e8 = sVar45.len;
                local_328 = sVar45.str;
                runtime::runtime_mapiternext(&local_2e8);
                uVar17 = local_3e8;
                pcVar22 = local_328;
              }
              uVar21 = local_3e0;
              uVar17 = local_3d8;
              piVar28 = local_320;
            }
          }
        }
        piVar28 = piVar28 + 2;
        uVar21 = uVar21 + 1;
      }
    }
  }
  substr.len = 4;
  substr.str = "var_";
  uVar17 = strings::strings_Index(s_03,substr);
  uVar21 = 0;
  uVar26 = extraout_RBX_00;
  iVar20 = extraout_RSI;
  pcVar22 = substr.len;
LAB_00e265cc:
  a0_02.len = iVar20;
  a0_02.str = pcVar22;
  paVar24 = local_2f0;
  if ((int)uVar21 <= (int)uVar17) {
    uVar21 = uVar17 + 4;
    local_408 = uVar17;
    do {
      pcVar22 = a0_02.str;
      a0_03.len = uVar26;
      a0_03.str = (char *)a0_02.len;
      sVar10.len = uVar26;
      sVar10.str = (char *)a0_02.len;
      if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex();
      }
      paVar2 = (paVar24->Choices).array;
      piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      local_400 = uVar21;
      if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e27015:
        uVar27 = 0;
      }
      else {
        uVar1 = (piVar3->Type).Hash;
        puVar6 = (paVar2->Delta).Content.data;
        if (uVar1 == 0x778cdb8) {
          if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e27015;
          uVar27 = puVar6[1];
          a0_03 = sVar10;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e27015;
          piVar28 = (int *)*puVar6;
          uVar26 = puVar6[1];
          uVar25 = 0;
          a0_03 = (string)ZEXT816(0);
          local_3d8 = uVar26;
          while( true ) {
            uVar27 = a0_03.len;
            if ((int)uVar26 <= (int)uVar25) break;
            piVar7 = (internal_abi_MapType *)*piVar28;
            if (piVar7 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar7->Type).Hash;
              prVar29 = (runtime_hmap *)piVar28[1];
              local_3e0 = uVar25;
              local_320 = piVar28;
              if (uVar1 == 0x778cdb8) {
                if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                  a0_03 = runtime::runtime_concatstring2
                                    ((runtime_tmpBuf *)0x0,a0_03,*(string *)prVar29);
                  uVar17 = local_408;
                  uVar25 = local_3e0;
                  paVar24 = local_2f0;
                  pcVar22 = extraout_RDI;
                  uVar21 = local_400;
                  uVar26 = local_3d8;
                  piVar28 = local_320;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                piVar30 = &map_string_interface______Map_type;
                if (piVar7 == &map_string_interface______Map_type) {
                  local_428 = uVar27;
                  local_348 = a0_03.str;
                  runtime::runtime_duffzero_0047438b(&local_308);
                  runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                  uVar17 = local_428;
                  pcVar23 = local_348;
                  pcVar22 = extraout_RDI_00;
                  while (a0_03.len = uVar17, a0_03.str = pcVar23,
                        local_2e8.key != (unsafe_Pointer)0x0) {
                    piVar8 = *(internal_abi_Type **)local_2e8.elem;
                    if (piVar8 == (internal_abi_Type *)0x0) {
                      sVar44.len = uVar17;
                      sVar44.str = pcVar23;
                    }
                    else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                      a0_17.len = uVar17;
                      a0_17.str = pcVar23;
                      sVar44 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_17,
                                          **(string **)((int)local_2e8.elem + 8));
                    }
                    else {
                      sVar44.len = uVar17;
                      sVar44.str = pcVar23;
                    }
                    local_3e8 = sVar44.len;
                    local_328 = sVar44.str;
                    runtime::runtime_mapiternext(&local_2e8);
                    uVar17 = local_3e8;
                    pcVar23 = local_328;
                    pcVar22 = extraout_RDI_01;
                  }
                  uVar17 = local_408;
                  uVar25 = local_3e0;
                  paVar24 = local_2f0;
                  uVar21 = local_400;
                  uVar26 = local_3d8;
                  piVar28 = local_320;
                }
              }
            }
            piVar28 = piVar28 + 2;
            uVar25 = uVar25 + 1;
          }
        }
      }
      uVar26 = a0_03.len;
      a0_02.len = (int)a0_03.str;
      a0_02.str = pcVar22;
      sVar9.len = (int)a0_03.str;
      sVar9.str = pcVar22;
      if ((int)uVar21 < (int)uVar27) {
        if ((int)((uVar21 - uVar17) + -4) < 0x33) {
          if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex();
          }
          paVar2 = (paVar24->Choices).array;
          piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e270c2:
            sVar47 = (string)ZEXT816(0);
          }
          else {
            uVar1 = (piVar3->Type).Hash;
            psVar4 = (paVar2->Delta).Content.data;
            if (uVar1 == 0x778cdb8) {
              if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e270c2;
              a0_02 = sVar9;
              sVar47 = *psVar4;
            }
            else {
              if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
              goto LAB_00e270c2;
              piVar28 = (int *)psVar4->str;
              uVar25 = psVar4->len;
              uVar26 = 0;
              a0_02 = (string)ZEXT816(0);
              local_3d8 = uVar25;
              while( true ) {
                if ((int)uVar25 <= (int)uVar26) break;
                piVar7 = (internal_abi_MapType *)*piVar28;
                if (piVar7 != (internal_abi_MapType *)0x0) {
                  uVar1 = (piVar7->Type).Hash;
                  prVar29 = (runtime_hmap *)piVar28[1];
                  local_3e0 = uVar26;
                  local_320 = piVar28;
                  if (uVar1 == 0x778cdb8) {
                    if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                      a0_02 = runtime::runtime_concatstring2
                                        ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar29);
                      uVar17 = local_408;
                      uVar21 = local_400;
                      paVar24 = local_2f0;
                      uVar26 = local_3e0;
                      uVar25 = local_3d8;
                      piVar28 = local_320;
                    }
                  }
                  else if (uVar1 == 0x38a195a4) {
                    piVar30 = &map_string_interface______Map_type;
                    if (piVar7 == &map_string_interface______Map_type) {
                      local_430 = a0_02.len;
                      local_350 = a0_02.str;
                      runtime::runtime_duffzero_0047438b(&local_308);
                      runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                      uVar17 = local_430;
                      pcVar22 = local_350;
                      while (a0_02.len = uVar17, a0_02.str = pcVar22,
                            local_2e8.key != (unsafe_Pointer)0x0) {
                        piVar8 = *(internal_abi_Type **)local_2e8.elem;
                        if (piVar8 == (internal_abi_Type *)0x0) {
                          sVar43.len = uVar17;
                          sVar43.str = pcVar22;
                        }
                        else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                          a0_16.len = uVar17;
                          a0_16.str = pcVar22;
                          sVar43 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_16,
                                              **(string **)((int)local_2e8.elem + 8));
                        }
                        else {
                          sVar43.len = uVar17;
                          sVar43.str = pcVar22;
                        }
                        local_3e8 = sVar43.len;
                        local_328 = sVar43.str;
                        runtime::runtime_mapiternext(&local_2e8);
                        uVar17 = local_3e8;
                        pcVar22 = local_328;
                      }
                      uVar17 = local_408;
                      uVar21 = local_400;
                      paVar24 = local_2f0;
                      uVar26 = local_3e0;
                      uVar25 = local_3d8;
                      piVar28 = local_320;
                    }
                  }
                }
                piVar28 = piVar28 + 2;
                uVar26 = uVar26 + 1;
              }
              sVar47 = a0_02;
            }
          }
          if ((uint)sVar47.len <= uVar21) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex(uVar21);
          }
          if ((byte)sVar47.str[uVar21] < 0x61) {
            uVar26 = 0;
          }
          else {
            if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex();
            }
            paVar2 = (paVar24->Choices).array;
            piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e27b2f:
              sVar47 = (string)ZEXT816(0);
            }
            else {
              uVar1 = (piVar3->Type).Hash;
              psVar4 = (paVar2->Delta).Content.data;
              if (uVar1 == 0x778cdb8) {
                if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e27b2f;
                sVar47 = *psVar4;
              }
              else {
                if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                goto LAB_00e27b2f;
                piVar28 = (int *)psVar4->str;
                uVar25 = psVar4->len;
                uVar26 = 0;
                a0_02 = (string)ZEXT816(0);
                local_3d8 = uVar25;
                while( true ) {
                  if ((int)uVar25 <= (int)uVar26) break;
                  piVar7 = (internal_abi_MapType *)*piVar28;
                  if (piVar7 != (internal_abi_MapType *)0x0) {
                    uVar1 = (piVar7->Type).Hash;
                    prVar29 = (runtime_hmap *)piVar28[1];
                    local_3e0 = uVar26;
                    local_320 = piVar28;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                        a0_02 = runtime::runtime_concatstring2
                                          ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar29);
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                    else if (uVar1 == 0x38a195a4) {
                      piVar30 = &map_string_interface______Map_type;
                      if (piVar7 == &map_string_interface______Map_type) {
                        local_438 = a0_02.len;
                        local_358 = a0_02.str;
                        runtime::runtime_duffzero_0047438b(&local_308);
                        runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                        uVar17 = local_438;
                        pcVar22 = local_358;
                        while (a0_02.len = uVar17, a0_02.str = pcVar22,
                              local_2e8.key != (unsafe_Pointer)0x0) {
                          piVar8 = *(internal_abi_Type **)local_2e8.elem;
                          if (piVar8 == (internal_abi_Type *)0x0) {
                            sVar42.len = uVar17;
                            sVar42.str = pcVar22;
                          }
                          else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type))
                          {
                            a0_15.len = uVar17;
                            a0_15.str = pcVar22;
                            sVar42 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_15,
                                                **(string **)((int)local_2e8.elem + 8));
                          }
                          else {
                            sVar42.len = uVar17;
                            sVar42.str = pcVar22;
                          }
                          local_3e8 = sVar42.len;
                          local_328 = sVar42.str;
                          runtime::runtime_mapiternext(&local_2e8);
                          uVar17 = local_3e8;
                          pcVar22 = local_328;
                        }
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                  }
                  piVar28 = piVar28 + 2;
                  uVar26 = uVar26 + 1;
                }
                sVar47 = a0_02;
              }
            }
            if ((uint)sVar47.len <= uVar21) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex(uVar21);
            }
            uVar26 = CONCAT71((int7)(uVar26 >> 8),(byte)sVar47.str[uVar21] < 0x7b);
          }
          if ((char)uVar26 == '\0') {
            if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex(0,uVar26,0);
            }
            paVar2 = (paVar24->Choices).array;
            piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e27bcf:
              sVar47 = (string)ZEXT816(0);
            }
            else {
              uVar1 = (piVar3->Type).Hash;
              psVar4 = (paVar2->Delta).Content.data;
              if (uVar1 == 0x778cdb8) {
                if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e27bcf;
                sVar47 = *psVar4;
              }
              else {
                if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                goto LAB_00e27bcf;
                piVar28 = (int *)psVar4->str;
                uVar25 = psVar4->len;
                uVar26 = 0;
                a0_02 = (string)ZEXT816(0);
                local_3d8 = uVar25;
                while( true ) {
                  if ((int)uVar25 <= (int)uVar26) break;
                  piVar7 = (internal_abi_MapType *)*piVar28;
                  if (piVar7 != (internal_abi_MapType *)0x0) {
                    uVar1 = (piVar7->Type).Hash;
                    prVar29 = (runtime_hmap *)piVar28[1];
                    local_3e0 = uVar26;
                    local_320 = piVar28;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                        a0_02 = runtime::runtime_concatstring2
                                          ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar29);
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                    else if (uVar1 == 0x38a195a4) {
                      piVar30 = &map_string_interface______Map_type;
                      if (piVar7 == &map_string_interface______Map_type) {
                        local_440 = a0_02.len;
                        local_360 = a0_02.str;
                        runtime::runtime_duffzero_0047438b(&local_308);
                        runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                        uVar17 = local_440;
                        pcVar22 = local_360;
                        while (a0_02.len = uVar17, a0_02.str = pcVar22,
                              local_2e8.key != (unsafe_Pointer)0x0) {
                          piVar8 = *(internal_abi_Type **)local_2e8.elem;
                          if (piVar8 == (internal_abi_Type *)0x0) {
                            sVar41.len = uVar17;
                            sVar41.str = pcVar22;
                          }
                          else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type))
                          {
                            a0_14.len = uVar17;
                            a0_14.str = pcVar22;
                            sVar41 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_14,
                                                **(string **)((int)local_2e8.elem + 8));
                          }
                          else {
                            sVar41.len = uVar17;
                            sVar41.str = pcVar22;
                          }
                          local_3e8 = sVar41.len;
                          local_328 = sVar41.str;
                          runtime::runtime_mapiternext(&local_2e8);
                          uVar17 = local_3e8;
                          pcVar22 = local_328;
                        }
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                  }
                  piVar28 = piVar28 + 2;
                  uVar26 = uVar26 + 1;
                }
                sVar47 = a0_02;
              }
            }
            if ((uint)sVar47.len <= uVar21) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex(uVar21,uVar26,sVar47.len);
            }
            if ((byte)sVar47.str[uVar21] < 0x41) {
              uVar26 = 0;
            }
            else {
              if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(0,uVar26,0);
              }
              paVar2 = (paVar24->Choices).array;
              piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e27c6f:
                sVar47 = (string)ZEXT816(0);
              }
              else {
                uVar1 = (piVar3->Type).Hash;
                psVar4 = (paVar2->Delta).Content.data;
                if (uVar1 == 0x778cdb8) {
                  if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e27c6f;
                  sVar47 = *psVar4;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                  goto LAB_00e27c6f;
                  piVar28 = (int *)psVar4->str;
                  uVar25 = psVar4->len;
                  uVar26 = 0;
                  a0_02 = (string)ZEXT816(0);
                  local_3d8 = uVar25;
                  while( true ) {
                    if ((int)uVar25 <= (int)uVar26) break;
                    piVar7 = (internal_abi_MapType *)*piVar28;
                    if (piVar7 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar7->Type).Hash;
                      prVar29 = (runtime_hmap *)piVar28[1];
                      local_3e0 = uVar26;
                      local_320 = piVar28;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                          a0_02 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar29);
                          uVar17 = local_408;
                          uVar21 = local_400;
                          paVar24 = local_2f0;
                          uVar26 = local_3e0;
                          uVar25 = local_3d8;
                          piVar28 = local_320;
                        }
                      }
                      else if (uVar1 == 0x38a195a4) {
                        piVar30 = &map_string_interface______Map_type;
                        if (piVar7 == &map_string_interface______Map_type) {
                          local_448 = a0_02.len;
                          local_368 = a0_02.str;
                          runtime::runtime_duffzero_0047438b(&local_308);
                          runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                          uVar17 = local_448;
                          pcVar22 = local_368;
                          while (a0_02.len = uVar17, a0_02.str = pcVar22,
                                local_2e8.key != (unsafe_Pointer)0x0) {
                            piVar8 = *(internal_abi_Type **)local_2e8.elem;
                            if (piVar8 == (internal_abi_Type *)0x0) {
                              sVar40.len = uVar17;
                              sVar40.str = pcVar22;
                            }
                            else if ((piVar8->Hash == 0x778cdb8) &&
                                    (piVar8 == &string___String_type)) {
                              a0_13.len = uVar17;
                              a0_13.str = pcVar22;
                              sVar40 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,a0_13,
                                                  **(string **)((int)local_2e8.elem + 8));
                            }
                            else {
                              sVar40.len = uVar17;
                              sVar40.str = pcVar22;
                            }
                            local_3e8 = sVar40.len;
                            local_328 = sVar40.str;
                            runtime::runtime_mapiternext(&local_2e8);
                            uVar17 = local_3e8;
                            pcVar22 = local_328;
                          }
                          uVar17 = local_408;
                          uVar21 = local_400;
                          paVar24 = local_2f0;
                          uVar26 = local_3e0;
                          uVar25 = local_3d8;
                          piVar28 = local_320;
                        }
                      }
                    }
                    piVar28 = piVar28 + 2;
                    uVar26 = uVar26 + 1;
                  }
                  sVar47 = a0_02;
                }
              }
              if ((uint)sVar47.len <= uVar21) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(uVar21,uVar26,sVar47.len);
              }
              uVar26 = CONCAT71((int7)(uVar26 >> 8),(byte)sVar47.str[uVar21] < 0x5b);
            }
          }
          else {
            uVar26 = 1;
          }
          if ((char)uVar26 == '\0') {
            if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex(0,uVar26,0);
            }
            paVar2 = (paVar24->Choices).array;
            piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e27d0f:
              sVar47 = (string)ZEXT816(0);
            }
            else {
              uVar1 = (piVar3->Type).Hash;
              psVar4 = (paVar2->Delta).Content.data;
              if (uVar1 == 0x778cdb8) {
                if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e27d0f;
                sVar47 = *psVar4;
              }
              else {
                if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                goto LAB_00e27d0f;
                piVar28 = (int *)psVar4->str;
                uVar25 = psVar4->len;
                uVar26 = 0;
                a0_02 = (string)ZEXT816(0);
                local_3d8 = uVar25;
                while( true ) {
                  if ((int)uVar25 <= (int)uVar26) break;
                  piVar7 = (internal_abi_MapType *)*piVar28;
                  if (piVar7 != (internal_abi_MapType *)0x0) {
                    uVar1 = (piVar7->Type).Hash;
                    prVar29 = (runtime_hmap *)piVar28[1];
                    local_3e0 = uVar26;
                    local_320 = piVar28;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                        a0_02 = runtime::runtime_concatstring2
                                          ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar29);
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                    else if (uVar1 == 0x38a195a4) {
                      piVar30 = &map_string_interface______Map_type;
                      if (piVar7 == &map_string_interface______Map_type) {
                        local_450 = a0_02.len;
                        local_370 = a0_02.str;
                        runtime::runtime_duffzero_0047438b(&local_308);
                        runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                        uVar17 = local_450;
                        pcVar22 = local_370;
                        while (a0_02.len = uVar17, a0_02.str = pcVar22,
                              local_2e8.key != (unsafe_Pointer)0x0) {
                          piVar8 = *(internal_abi_Type **)local_2e8.elem;
                          if (piVar8 == (internal_abi_Type *)0x0) {
                            sVar39.len = uVar17;
                            sVar39.str = pcVar22;
                          }
                          else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type))
                          {
                            a0_12.len = uVar17;
                            a0_12.str = pcVar22;
                            sVar39 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_12,
                                                **(string **)((int)local_2e8.elem + 8));
                          }
                          else {
                            sVar39.len = uVar17;
                            sVar39.str = pcVar22;
                          }
                          local_3e8 = sVar39.len;
                          local_328 = sVar39.str;
                          runtime::runtime_mapiternext(&local_2e8);
                          uVar17 = local_3e8;
                          pcVar22 = local_328;
                        }
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                  }
                  piVar28 = piVar28 + 2;
                  uVar26 = uVar26 + 1;
                }
                sVar47 = a0_02;
              }
            }
            if ((uint)sVar47.len <= uVar21) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex(uVar21,uVar26,sVar47.len);
            }
            if ((byte)sVar47.str[uVar21] < 0x30) {
              uVar26 = 0;
            }
            else {
              if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(0,uVar26,0);
              }
              paVar2 = (paVar24->Choices).array;
              piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e27daf:
                sVar47 = (string)ZEXT816(0);
              }
              else {
                uVar1 = (piVar3->Type).Hash;
                psVar4 = (paVar2->Delta).Content.data;
                if (uVar1 == 0x778cdb8) {
                  if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e27daf;
                  sVar47 = *psVar4;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                  goto LAB_00e27daf;
                  piVar28 = (int *)psVar4->str;
                  uVar25 = psVar4->len;
                  uVar26 = 0;
                  a0_02 = (string)ZEXT816(0);
                  local_3d8 = uVar25;
                  while( true ) {
                    if ((int)uVar25 <= (int)uVar26) break;
                    piVar7 = (internal_abi_MapType *)*piVar28;
                    if (piVar7 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar7->Type).Hash;
                      prVar29 = (runtime_hmap *)piVar28[1];
                      local_3e0 = uVar26;
                      local_320 = piVar28;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                          a0_02 = runtime::runtime_concatstring2
                                            ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar29);
                          uVar17 = local_408;
                          uVar21 = local_400;
                          paVar24 = local_2f0;
                          uVar26 = local_3e0;
                          uVar25 = local_3d8;
                          piVar28 = local_320;
                        }
                      }
                      else if (uVar1 == 0x38a195a4) {
                        piVar30 = &map_string_interface______Map_type;
                        if (piVar7 == &map_string_interface______Map_type) {
                          local_458 = a0_02.len;
                          local_378 = a0_02.str;
                          runtime::runtime_duffzero_0047438b(&local_308);
                          runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                          uVar17 = local_458;
                          pcVar22 = local_378;
                          while (a0_02.len = uVar17, a0_02.str = pcVar22,
                                local_2e8.key != (unsafe_Pointer)0x0) {
                            piVar8 = *(internal_abi_Type **)local_2e8.elem;
                            if (piVar8 == (internal_abi_Type *)0x0) {
                              sVar38.len = uVar17;
                              sVar38.str = pcVar22;
                            }
                            else if ((piVar8->Hash == 0x778cdb8) &&
                                    (piVar8 == &string___String_type)) {
                              a0_11.len = uVar17;
                              a0_11.str = pcVar22;
                              sVar38 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,a0_11,
                                                  **(string **)((int)local_2e8.elem + 8));
                            }
                            else {
                              sVar38.len = uVar17;
                              sVar38.str = pcVar22;
                            }
                            local_3e8 = sVar38.len;
                            local_328 = sVar38.str;
                            runtime::runtime_mapiternext(&local_2e8);
                            uVar17 = local_3e8;
                            pcVar22 = local_328;
                          }
                          uVar17 = local_408;
                          uVar21 = local_400;
                          paVar24 = local_2f0;
                          uVar26 = local_3e0;
                          uVar25 = local_3d8;
                          piVar28 = local_320;
                        }
                      }
                    }
                    piVar28 = piVar28 + 2;
                    uVar26 = uVar26 + 1;
                  }
                  sVar47 = a0_02;
                }
              }
              if ((uint)sVar47.len <= uVar21) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(uVar21,uVar26,sVar47.len);
              }
              uVar26 = CONCAT71((int7)(uVar26 >> 8),(byte)sVar47.str[uVar21] < 0x3a);
            }
          }
          else {
            uVar26 = 1;
          }
          if ((char)uVar26 == '\0') {
            if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex(0,uVar26,0);
            }
            paVar2 = (paVar24->Choices).array;
            piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e27e4c:
              sVar47 = (string)ZEXT816(0);
            }
            else {
              uVar1 = (piVar3->Type).Hash;
              psVar4 = (paVar2->Delta).Content.data;
              if (uVar1 == 0x778cdb8) {
                if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e27e4c;
                sVar47 = *psVar4;
              }
              else {
                if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                goto LAB_00e27e4c;
                piVar28 = (int *)psVar4->str;
                uVar25 = psVar4->len;
                uVar26 = 0;
                a0_02 = (string)ZEXT816(0);
                local_3d8 = uVar25;
                while( true ) {
                  if ((int)uVar25 <= (int)uVar26) break;
                  piVar7 = (internal_abi_MapType *)*piVar28;
                  if (piVar7 != (internal_abi_MapType *)0x0) {
                    uVar1 = (piVar7->Type).Hash;
                    prVar29 = (runtime_hmap *)piVar28[1];
                    local_3e0 = uVar26;
                    local_320 = piVar28;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                        a0_02 = runtime::runtime_concatstring2
                                          ((runtime_tmpBuf *)0x0,a0_02,*(string *)prVar29);
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                    else if (uVar1 == 0x38a195a4) {
                      piVar30 = &map_string_interface______Map_type;
                      if (piVar7 == &map_string_interface______Map_type) {
                        local_460 = a0_02.len;
                        local_380 = a0_02.str;
                        runtime::runtime_duffzero_0047438b(&local_308);
                        runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                        uVar17 = local_460;
                        pcVar22 = local_380;
                        while (a0_02.len = uVar17, a0_02.str = pcVar22,
                              local_2e8.key != (unsafe_Pointer)0x0) {
                          piVar8 = *(internal_abi_Type **)local_2e8.elem;
                          if (piVar8 == (internal_abi_Type *)0x0) {
                            sVar37.len = uVar17;
                            sVar37.str = pcVar22;
                          }
                          else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type))
                          {
                            a0_10.len = uVar17;
                            a0_10.str = pcVar22;
                            sVar37 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_10,
                                                **(string **)((int)local_2e8.elem + 8));
                          }
                          else {
                            sVar37.len = uVar17;
                            sVar37.str = pcVar22;
                          }
                          local_3e8 = sVar37.len;
                          local_328 = sVar37.str;
                          runtime::runtime_mapiternext(&local_2e8);
                          uVar17 = local_3e8;
                          pcVar22 = local_328;
                        }
                        uVar17 = local_408;
                        uVar21 = local_400;
                        paVar24 = local_2f0;
                        uVar26 = local_3e0;
                        uVar25 = local_3d8;
                        piVar28 = local_320;
                      }
                    }
                  }
                  piVar28 = piVar28 + 2;
                  uVar26 = uVar26 + 1;
                }
                sVar47 = a0_02;
              }
            }
            if ((uint)sVar47.len <= uVar21) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex(uVar21,uVar26,sVar47.len);
            }
            uVar26 = (uint)(sVar47.str[uVar21] == '_');
          }
          else {
            uVar26 = 1;
          }
        }
        else {
          uVar26 = 0;
        }
      }
      else {
        uVar26 = 0;
      }
      if ((char)uVar26 == '\0') goto LAB_00e265e6;
      uVar21 = uVar21 + 1;
    } while( true );
  }
LAB_00e268d2:
  pvVar16 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                        .Type,paVar24);
  v.data = pvVar16;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
  ;
  mVar53 = encoding/json::encoding_json_Marshal(v);
  local_490 = mVar53.~r0.cap;
  local_498 = mVar53.~r0.len;
  local_3b0 = mVar53.~r0.array;
  if (local_4c9 == '\0') {
    paVar19 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    iVar18 = *(int *)(iStack0000000000000038 + 0x58);
    puVar5 = *(uint8 **)(iStack0000000000000038 + 0x48);
    (paVar19->Event).len = *(int *)(iStack0000000000000038 + 0x50);
    (paVar19->Event).cap = iVar18;
    (paVar19->Event).array = puVar5;
    (paVar19->Data).len = local_498;
    (paVar19->Data).cap = local_490;
    (paVar19->Data).array = local_3b0;
    uStack0000000000000028 = uStack0000000000000028 + 1;
    if (uStack0000000000000030 < uStack0000000000000028) {
      local_310 = paVar19;
      rVar49 = runtime::runtime_growslice
                         (local_308,uStack0000000000000028,uStack0000000000000030,1,
                          &app/pkg/r3labs/sse::_app_pkg_r3labs_sse_Event___Pointer_type.Type);
      uStack0000000000000030 = rVar49.cap;
      uStack0000000000000028 = rVar49.len;
      local_318 = rVar49.array;
      paVar19 = local_310;
    }
    else {
      local_318 = local_308;
    }
    *(app_pkg_r3labs_sse_Event **)(local_318 + uStack0000000000000028 * 8 + -8) = paVar19;
  }
  else {
    if (uStack0000000000000030 < uStack0000000000000028 - 1) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceAcap(local_3b0,local_498,uStack0000000000000028 - 1);
    }
    paVar19 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
    iVar20 = *(int *)(local_308 + uStack0000000000000028 * 8 + -8);
    iVar18 = *(int *)(iVar20 + 0x58);
    puVar5 = *(uint8 **)(iVar20 + 0x48);
    (paVar19->Event).len = *(int *)(iVar20 + 0x50);
    (paVar19->Event).cap = iVar18;
    (paVar19->Event).array = puVar5;
    (paVar19->Data).len = local_498;
    (paVar19->Data).cap = local_490;
    (paVar19->Data).array = local_3b0;
    local_318 = local_308;
    if (uStack0000000000000030 < uStack0000000000000028) {
      local_310 = paVar19;
      rVar49 = runtime::runtime_growslice
                         (local_308,uStack0000000000000028,uStack0000000000000030,1,
                          &app/pkg/r3labs/sse::_app_pkg_r3labs_sse_Event___Pointer_type.Type);
      uStack0000000000000030 = rVar49.cap;
      uStack0000000000000028 = rVar49.len;
      local_318 = rVar49.array;
      paVar19 = local_310;
    }
    *(app_pkg_r3labs_sse_Event **)(local_318 + uStack0000000000000028 * 8 + -8) = paVar19;
  }
  if ((local_2f0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(0,uStack0000000000000028,0);
  }
  paVar2 = (local_2f0->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  local_3e0 = uStack0000000000000028;
  local_3d8 = uStack0000000000000030;
  if (piVar3 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (paVar2->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 == (internal_abi_SliceType *)&string___String_type) {
        s_01 = *psVar4;
        goto LAB_00e26bb3;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      piVar28 = (int *)psVar4->str;
      uVar17 = psVar4->len;
      iVar20 = 0;
      s_01 = (string)ZEXT816(0);
      local_3e8 = uVar17;
      while( true ) {
        if ((int)uVar17 <= iVar20) break;
        piVar7 = (internal_abi_MapType *)*piVar28;
        if (piVar7 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar7->Type).Hash;
          prVar29 = (runtime_hmap *)piVar28[1];
          local_3f0 = iVar20;
          local_320 = piVar28;
          if (uVar1 == 0x778cdb8) {
            if (piVar7 == (internal_abi_MapType *)&string___String_type) {
              s_01 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_01,*(string *)prVar29);
              iVar20 = local_3f0;
              uVar17 = local_3e8;
              piVar28 = local_320;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar7 == &map_string_interface______Map_type) {
              local_488 = s_01.len;
              local_3a8 = s_01.str;
              runtime::runtime_duffzero_0047438b(&local_308);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar29,&local_2e8);
              uVar17 = local_488;
              pcVar22 = local_3a8;
              while (s_01.len = uVar17, s_01.str = pcVar22, local_2e8.key != (unsafe_Pointer)0x0) {
                piVar8 = *(internal_abi_Type **)local_2e8.elem;
                if (piVar8 == (internal_abi_Type *)0x0) {
                  sVar32.len = uVar17;
                  sVar32.str = pcVar22;
                }
                else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                  a0_05.len = uVar17;
                  a0_05.str = pcVar22;
                  sVar32 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_05,
                                      **(string **)((int)local_2e8.elem + 8));
                }
                else {
                  sVar32.len = uVar17;
                  sVar32.str = pcVar22;
                }
                local_3f8 = sVar32.len;
                local_308 = sVar32.str;
                runtime::runtime_mapiternext(&local_2e8);
                uVar17 = local_3f8;
                pcVar22 = local_308;
              }
              iVar20 = local_3f0;
              uVar17 = local_3e8;
              piVar28 = local_320;
            }
          }
        }
        piVar28 = piVar28 + 2;
        iVar20 = iVar20 + 1;
      }
      goto LAB_00e26bb3;
    }
  }
  s_01 = (string)ZEXT816(0);
LAB_00e26bb3:
  local_488 = s_01.len;
  local_3a8 = s_01.str;
  substr_01.len = 6;
  substr_01.str = "<<var_";
  local_4c8 = strings::strings_Index(s_01,substr_01);
  if ((int)local_4c8 < 0) {
    uVar17 = local_3e0;
  }
  else {
                    /* Unresolved local var: int endIdx@[???] */
    if (local_488 < local_4c8) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB();
    }
    s_00.len = local_488 - local_4c8;
    s_00.str = local_3a8 + (-s_00.len >> 0x3f & local_4c8);
    substr_02.len = 2;
    substr_02.str = ">>";
    iVar18 = strings::strings_Index(s_00,substr_02);
    uVar17 = iVar18 + local_4c8;
    if ((int)local_4c8 < (int)uVar17) {
                    /* Unresolved local var: string codeParam@[???]
                       Unresolved local var: error err@[???] */
      if (local_488 < uVar17) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAlen();
      }
      if (uVar17 < local_4c8 + 2) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceB(local_4c8 + 2);
      }
      mVar56 = (*((self->potApi).tab)->GetResult)
                         ((self->potApi).data,in_stack_fffffffffffff9c8,in_stack_fffffffffffff9d8);
      if (mVar56.~r1.tab != (error_itab *)0x0) {
        mVar54.~r0.len = local_3e0;
        mVar54.~r0.array = (app_pkg_r3labs_sse_Event **)local_318;
        mVar54.~r0.cap = local_3d8;
        mVar54.~r1.tab = (runtime_itab *)mVar56.~r1.tab;
        mVar54.~r1.data = mVar56.~r1.data;
        return mVar54;
      }
      uVar17 = local_3e0 - 1;
      if (local_3d8 < local_3e0 - 1) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceAcap(mVar56.~r0.array,mVar56.~r0.len);
      }
    }
    else {
      uVar17 = local_3e0;
    }
  }
  mVar55.~r0.len = uVar17;
  mVar55.~r0.array = (app_pkg_r3labs_sse_Event **)local_318;
  mVar55.~r0.cap = local_3d8;
  mVar55.~r1 = (error)ZEXT816(0);
  return mVar55;
LAB_00e265e6:
  if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(0,uVar26,0);
  }
  paVar2 = (paVar24->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e26666:
    a0_01 = (string)ZEXT816(0);
  }
  else {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (paVar2->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e26666;
      a0_01 = *psVar4;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e26666;
      piVar28 = (int *)psVar4->str;
      uVar26 = psVar4->len;
      uVar25 = 0;
      a0_01 = (string)ZEXT816(0);
      local_3d8 = uVar26;
      while( true ) {
        if ((int)uVar26 <= (int)uVar25) break;
        piVar7 = (internal_abi_MapType *)*piVar28;
        if (piVar7 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar7->Type).Hash;
          prVar29 = (runtime_hmap *)piVar28[1];
          local_3e0 = uVar25;
          local_320 = piVar28;
          if (uVar1 == 0x778cdb8) {
            if (piVar7 == (internal_abi_MapType *)&string___String_type) {
              a0_01 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,*(string *)prVar29)
              ;
              uVar17 = local_408;
              uVar21 = local_400;
              uVar25 = local_3e0;
              uVar26 = local_3d8;
              piVar28 = local_320;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            piVar30 = &map_string_interface______Map_type;
            if (piVar7 == &map_string_interface______Map_type) {
              local_468 = a0_01.len;
              local_388 = a0_01.str;
              runtime::runtime_duffzero_0047438b(&local_308);
              runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
              uVar17 = local_468;
              pcVar22 = local_388;
              while (a0_01.len = uVar17, a0_01.str = pcVar22, local_2e8.key != (unsafe_Pointer)0x0)
              {
                piVar8 = *(internal_abi_Type **)local_2e8.elem;
                if (piVar8 == (internal_abi_Type *)0x0) {
                  sVar36.len = uVar17;
                  sVar36.str = pcVar22;
                }
                else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                  a0_09.len = uVar17;
                  a0_09.str = pcVar22;
                  sVar36 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_09,
                                      **(string **)((int)local_2e8.elem + 8));
                }
                else {
                  sVar36.len = uVar17;
                  sVar36.str = pcVar22;
                }
                local_3e8 = sVar36.len;
                local_328 = sVar36.str;
                runtime::runtime_mapiternext(&local_2e8);
                uVar17 = local_3e8;
                pcVar22 = local_328;
              }
              uVar17 = local_408;
              uVar21 = local_400;
              uVar25 = local_3e0;
              uVar26 = local_3d8;
              piVar28 = local_320;
            }
          }
        }
        piVar28 = piVar28 + 2;
        uVar25 = uVar25 + 1;
      }
    }
  }
  if ((uint)a0_01.len < uVar21) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceAlen();
  }
  if (uVar21 < uVar17) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB();
  }
  potVal.len = uVar21 - uVar17;
  local_3c8 = (uint8 *)(a0_01.str + (-potVal.len >> 0x3f & uVar17));
  c.data = pvStack0000000000000018;
  c.tab = prStack0000000000000010;
  potVal.str = local_3c8;
  local_4b8 = potVal.len;
  new = app/internal/pkg/intid::app_internal_pkg_intid_PotVarString(c,potVal);
  iVar20 = new.len;
  sVar11.len = iVar20;
  sVar11.str = local_3d0;
  sVar12.len = iVar20;
  sVar12.str = local_3d0;
  if (iVar20 == 0) {
    uVar17 = local_400;
  }
  else {
    if ((local_2f0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,iVar20,0);
    }
    paVar2 = (local_2f0->Choices).array;
    piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e26776:
      s_02 = (string)ZEXT816(0);
      sVar11 = sVar12;
    }
    else {
      uVar1 = (piVar3->Type).Hash;
      psVar4 = (paVar2->Delta).Content.data;
      if (uVar1 == 0x778cdb8) {
        if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e26776;
        s_02 = *psVar4;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e26776;
        piVar28 = (int *)psVar4->str;
        uVar17 = psVar4->len;
        uVar21 = 0;
        s_02 = (string)ZEXT816(0);
        local_3d8 = uVar17;
        sVar11 = new;
        while( true ) {
          local_4c0 = sVar11.len;
          local_3d0 = sVar11.str;
          if ((int)uVar17 <= (int)uVar21) break;
          piVar7 = (internal_abi_MapType *)*piVar28;
          if (piVar7 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar7->Type).Hash;
            prVar29 = (runtime_hmap *)piVar28[1];
            local_3e0 = uVar21;
            local_320 = piVar28;
            if (uVar1 == 0x778cdb8) {
              if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                s_02 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_02,*(string *)prVar29)
                ;
                new.len = local_4c0;
                new.str = local_3d0;
                uVar21 = local_3e0;
                uVar17 = local_3d8;
                piVar28 = local_320;
                sVar11 = new;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              piVar30 = &map_string_interface______Map_type;
              if (piVar7 == &map_string_interface______Map_type) {
                local_470 = s_02.len;
                local_390 = s_02.str;
                runtime::runtime_duffzero_0047438b(&local_308);
                runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
                uVar17 = local_470;
                pcVar22 = local_390;
                while( true ) {
                  sVar11.len = local_4c0;
                  sVar11.str = local_3d0;
                  s_02.len = uVar17;
                  s_02.str = pcVar22;
                  if (local_2e8.key == (unsafe_Pointer)0x0) break;
                  piVar8 = *(internal_abi_Type **)local_2e8.elem;
                  if (piVar8 == (internal_abi_Type *)0x0) {
                    sVar35.len = uVar17;
                    sVar35.str = pcVar22;
                  }
                  else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                    a0_08.len = uVar17;
                    a0_08.str = pcVar22;
                    sVar35 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_08,
                                        **(string **)((int)local_2e8.elem + 8));
                  }
                  else {
                    sVar35.len = uVar17;
                    sVar35.str = pcVar22;
                  }
                  local_3e8 = sVar35.len;
                  local_328 = sVar35.str;
                  runtime::runtime_mapiternext(&local_2e8);
                  uVar17 = local_3e8;
                  pcVar22 = local_328;
                }
                new.len = local_4c0;
                new.str = local_3d0;
                uVar21 = local_3e0;
                uVar17 = local_3d8;
                piVar28 = local_320;
              }
            }
          }
          piVar28 = piVar28 + 2;
          uVar21 = uVar21 + 1;
        }
      }
    }
    local_4c0 = sVar11.len;
    local_3d0 = sVar11.str;
    old.len = local_4b8;
    old.str = (char *)local_3c8;
    sVar47 = strings::strings_Replace(s_02,old,(string)new,1);
    pvVar16 = runtime::runtime_convTstring(sVar47);
    if ((local_2f0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(0,local_2f0,0);
    }
    paVar2 = (local_2f0->Choices).array;
    (paVar2->Delta).Content.tab = (interface____itab *)&string___String_type;
    (paVar2->Delta).Content.data = pvVar16;
    uVar17 = (local_4c0 - local_4b8) + local_400;
  }
  if ((local_2f0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(0,local_2f0,0);
  }
  paVar2 = (local_2f0->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  paVar24 = local_2f0;
  local_400 = uVar17;
  if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e26825:
    uVar25 = 0;
  }
  else {
    uVar1 = (piVar3->Type).Hash;
    puVar6 = (paVar2->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e26825;
      uVar25 = puVar6[1];
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e26825;
      piVar28 = (int *)*puVar6;
      uVar21 = puVar6[1];
      uVar26 = 0;
      a0_00 = (string)ZEXT816(0);
      local_3d8 = uVar21;
      while( true ) {
        uVar25 = a0_00.len;
        if ((int)uVar21 <= (int)uVar26) break;
        piVar7 = (internal_abi_MapType *)*piVar28;
        if (piVar7 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar7->Type).Hash;
          prVar29 = (runtime_hmap *)piVar28[1];
          local_3e0 = uVar26;
          local_320 = piVar28;
          if (uVar1 == 0x778cdb8) {
            if (piVar7 == (internal_abi_MapType *)&string___String_type) {
              a0_00 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,*(string *)prVar29)
              ;
              uVar17 = local_400;
              uVar26 = local_3e0;
              uVar21 = local_3d8;
              paVar24 = local_2f0;
              piVar28 = local_320;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar7 == &map_string_interface______Map_type) {
              local_478 = uVar25;
              local_398 = a0_00.str;
              runtime::runtime_duffzero_0047438b(&local_308);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar29,&local_2e8);
              uVar17 = local_478;
              pcVar22 = local_398;
              while (a0_00.len = uVar17, a0_00.str = pcVar22, local_2e8.key != (unsafe_Pointer)0x0)
              {
                piVar8 = *(internal_abi_Type **)local_2e8.elem;
                if (piVar8 == (internal_abi_Type *)0x0) {
                  sVar34.len = uVar17;
                  sVar34.str = pcVar22;
                }
                else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                  a0_07.len = uVar17;
                  a0_07.str = pcVar22;
                  sVar34 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_07,
                                      **(string **)((int)local_2e8.elem + 8));
                }
                else {
                  sVar34.len = uVar17;
                  sVar34.str = pcVar22;
                }
                local_3e8 = sVar34.len;
                local_328 = sVar34.str;
                runtime::runtime_mapiternext(&local_2e8);
                uVar17 = local_3e8;
                pcVar22 = local_328;
              }
              uVar17 = local_400;
              uVar26 = local_3e0;
              uVar21 = local_3d8;
              paVar24 = local_2f0;
              piVar28 = local_320;
            }
          }
        }
        piVar28 = piVar28 + 2;
        uVar26 = uVar26 + 1;
      }
    }
  }
  if (uVar25 == uVar17) goto LAB_00e268d2;
  if ((paVar24->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(0,paVar24,0);
  }
  paVar2 = (paVar24->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (paVar2->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 == (internal_abi_SliceType *)&string___String_type) {
        a0 = *psVar4;
        goto LAB_00e268c4;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      piVar28 = (int *)psVar4->str;
      uVar21 = psVar4->len;
      uVar26 = 0;
      a0 = (string)ZEXT816(0);
      local_3d8 = uVar21;
      while( true ) {
        if ((int)uVar21 <= (int)uVar26) break;
        piVar7 = (internal_abi_MapType *)*piVar28;
        if (piVar7 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar7->Type).Hash;
          prVar29 = (runtime_hmap *)piVar28[1];
          local_3e0 = uVar26;
          local_320 = piVar28;
          if (uVar1 == 0x778cdb8) {
            if (piVar7 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)prVar29);
              uVar17 = local_400;
              uVar26 = local_3e0;
              uVar21 = local_3d8;
              paVar24 = local_2f0;
              piVar28 = local_320;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            piVar30 = &map_string_interface______Map_type;
            if (piVar7 == &map_string_interface______Map_type) {
              local_480 = a0.len;
              local_3a0 = a0.str;
              runtime::runtime_duffzero_0047438b(&local_308);
              runtime::runtime_mapiterinit(piVar30,prVar29,&local_2e8);
              uVar17 = local_480;
              pcVar22 = local_3a0;
              while (a0.len = uVar17, a0.str = pcVar22, local_2e8.key != (unsafe_Pointer)0x0) {
                piVar8 = *(internal_abi_Type **)local_2e8.elem;
                if (piVar8 == (internal_abi_Type *)0x0) {
                  sVar33.len = uVar17;
                  sVar33.str = pcVar22;
                }
                else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                  a0_06.len = uVar17;
                  a0_06.str = pcVar22;
                  sVar33 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_06,
                                      **(string **)((int)local_2e8.elem + 8));
                }
                else {
                  sVar33.len = uVar17;
                  sVar33.str = pcVar22;
                }
                local_3e8 = sVar33.len;
                local_328 = sVar33.str;
                runtime::runtime_mapiternext(&local_2e8);
                uVar17 = local_3e8;
                pcVar22 = local_328;
              }
              uVar17 = local_400;
              uVar26 = local_3e0;
              uVar21 = local_3d8;
              paVar24 = local_2f0;
              piVar28 = local_320;
            }
          }
        }
        piVar28 = piVar28 + 2;
        uVar26 = uVar26 + 1;
      }
      goto LAB_00e268c4;
    }
  }
  a0 = (string)ZEXT816(0);
LAB_00e268c4:
  uVar21 = a0.len;
  if (uVar21 < uVar17) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicSliceB(uVar17,paVar24,uVar21);
  }
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: string potKey@[???]
                       Unresolved local var: string potVal@[???] */
  s.len = uVar21 - uVar17;
  s.str = a0.str + ((int)-(uVar21 - uVar17) >> 0x3f & uVar17);
  substr_00.len = 4;
  substr_00.str = "var_";
  iVar18 = strings::strings_Index(s,substr_00);
  uVar17 = iVar18 + local_400;
  uVar21 = local_400;
  uVar26 = s.len;
  iVar20 = extraout_RSI_00;
  pcVar22 = substr_00.len;
  goto LAB_00e265cc;
}

