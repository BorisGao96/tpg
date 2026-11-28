// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByPrompt  (FUNC-0xe8a2c0, entry 0xe8a2c0)


/* WARNING: Removing unreachable block (ram,0x00e8a733) */
/* WARNING: Removing unreachable block (ram,0x00e8ab82) */
/* WARNING: Removing unreachable block (ram,0x00e8b4c0) */
/* WARNING: Removing unreachable block (ram,0x00e8ce8c) */
/* WARNING: Removing unreachable block (ram,0x00e8c4af) */
/* WARNING: Removing unreachable block (ram,0x00e8c2b9) */
/* WARNING: Removing unreachable block (ram,0x00e8cd1c) */
/* WARNING: Removing unreachable block (ram,0x00e8a931) */
/* WARNING: Removing unreachable block (ram,0x00e8a539) */
/* WARNING: Removing unreachable block (ram,0x00e8dd24) */
/* WARNING: Removing unreachable block (ram,0x00e8d852) */
/* WARNING: Removing unreachable block (ram,0x00e8cd69) */
/* WARNING: Removing unreachable block (ram,0x00e8c371) */
/* WARNING: Removing unreachable block (ram,0x00e8c3e3) */
/* WARNING: Removing unreachable block (ram,0x00e8bca0) */
/* WARNING: Removing unreachable block (ram,0x00e8ce19) */
/* WARNING: Removing unreachable block (ram,0x00e8ab33) */
/* WARNING: Removing unreachable block (ram,0x00e8a782) */
/* WARNING: Removing unreachable block (ram,0x00e8c9d0) */
/* WARNING: Removing unreachable block (ram,0x00e8c26c) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByPrompt(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, bool isDispatch,
   app/internal/web/service/chat_service.CompletionsParam ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021f5670 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_prompt.go:78
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).updateParamByPrompt(???, struct? {???, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   updateParamByPrompt(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *
app/internal/router/middleware::app_internal_router_middleware___middleware__updateParamByPrompt
          (app_internal_router_middleware_middleware *self)

{
  uint32 uVar1;
  internal_abi_SliceType *piVar2;
  uint8 *puVar3;
  int *piVar4;
  internal_abi_MapType *piVar5;
  internal_abi_Type *piVar6;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar7;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar8;
  string sVar9;
  string sVar10;
  bool bVar11;
  uint32 uVar12;
  runtime_hmap *prVar13;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar14;
  string *psVar15;
  unsafe_Pointer pvVar16;
  multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
  *pmVar17;
  uint64 val;
  unsafe_Pointer pvVar18;
  undefined1 *puVar19;
  github_com_pkg_errors_fundamental *pgVar20;
  undefined8 *puVar21;
  int iVar22;
  void *in_RCX;
  char *extraout_RCX;
  char *pcVar23;
  uint uVar24;
  string *psVar25;
  runtime_itab *in_RBX;
  unsafe_Pointer extraout_RBX;
  int extraout_RBX_00;
  int extraout_RSI;
  int extraout_RSI_00;
  char in_DIL;
  app_internal_router_middleware_middleware *extraout_RDI;
  app_internal_router_middleware_middleware *extraout_RDI_00;
  runtime_hmap *prVar26;
  internal_abi_MapType *piVar27;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar28;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar29;
  runtime_mapextra *prVar30;
  error eVar31;
  string val_00;
  undefined1 auVar32 [16];
  string val_01;
  string val_02;
  string s;
  string val_03;
  string s_00;
  string s_01;
  string s_02;
  string val_04;
  string val_05;
  string val_06;
  string s_03;
  string sVar33;
  string s_04;
  string sVar34;
  string val_07;
  string a0;
  string s_05;
  string sVar35;
  string s_06;
  string sVar36;
  string s_07;
  string sVar37;
  string s_08;
  string sVar38;
  string s_09;
  string sVar39;
  string s_10;
  string sVar40;
  string s_11;
  string sVar41;
  string sVar42;
  string sVar43;
  __byte data;
  __string _Var44;
  __string elems;
  __byte _Var45;
  multireturn___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_int_
  mVar46;
  any v;
  any v_00;
  any v_01;
  any v_02;
  any v_03;
  any v_04;
  string a1;
  string a1_00;
  string sep;
  string sep_00;
  string sep_01;
  string sep_02;
  string sep_03;
  string sep_04;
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
  string a0_12;
  string a0_13;
  string a0_14;
  string a0_15;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  multireturn_unsafe_Pointer_bool_ mVar47;
  app_internal_router_middleware_middleware *self_spill;
  undefined8 uStack0000000000000010;
  undefined8 *in_stack_00000018;
  uint in_stack_00000020;
  int in_stack_00000028;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct
  *in_stack_00000058;
  int in_stack_00000060;
  int in_stack_00000068;
  int in_stack_00000080;
  int in_stack_00000088;
  int in_stack_000000a8;
  int in_stack_00000100;
  int in_stack_00000108;
  int in_stack_00000118;
  undefined1 uStack0000000000000138;
  app_internal_router_middleware_middleware *paStack0000000000000160;
  undefined1 uStack0000000000000168;
  undefined1 auStackY_9d0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffff6b0;
  unsafe_Pointer in_stack_fffffffffffff6b8;
  char *in_stack_fffffffffffff6c0;
  int in_stack_fffffffffffff6c8;
  string *local_900;
  uint uStack_8f8;
  undefined8 local_8f0;
  string *psStack_8e8;
  uint local_8e0;
  undefined8 uStack_8d8;
  undefined1 local_8d0 [56];
  char *local_898;
  int local_890;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_888;
  int local_850;
  int local_848;
  int local_840;
  int local_838;
  int local_830;
  int local_828;
  int local_820;
  int local_818;
  undefined8 local_810;
  undefined8 local_808;
  int local_800;
  AbortWithError *local_7f8;
  int local_7f0;
  int local_7e8;
  int local_7e0;
  int local_7d8;
  int local_7d0;
  int local_7c8;
  int local_7c0;
  int local_7b8;
  unsafe_Pointer local_7b0;
  int local_7a8;
  int local_7a0;
  int local_798;
  int local_790;
  int local_788;
  int local_780;
  int local_778;
  int local_770;
  int local_768;
  int local_760;
  int local_758;
  int local_750;
  int local_748;
  int local_740;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_738;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_730;
  int local_728;
  int local_720;
  int local_718;
  uint local_710;
  uint8 local_708 [32];
  uint8 local_6e8 [32];
  uint8 local_6c8 [32];
  uint8 local_6a8 [32];
  uint8 local_688 [32];
  uint8 local_668 [32];
  string *local_648;
  string *local_640;
  char *local_638;
  char *local_630;
  undefined8 local_628;
  undefined8 local_620;
  char *local_618;
  char *local_610;
  char *local_608;
  char *local_600;
  char *local_5f8;
  char *local_5f0;
  sdword *local_5e8;
  runtime_hmap *local_5e0;
  app_internal_router_middleware_middleware *local_5d8;
  app_internal_router_middleware_middleware *local_5d0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_5c8;
  multireturn___app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateMessage_string_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateModelParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateVarParams_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_PromptTemplateDatasetsParams___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct_string_error_int__x86_64
  *local_5c0;
  char *local_5b8;
  char *local_5b0;
  char *local_5a8;
  char *local_5a0;
  char *local_598;
  char *local_590;
  char *local_588;
  char *local_580;
  char *local_578;
  char *local_570;
  char *local_568;
  char *local_560;
  unsafe_Pointer local_558;
  unsafe_Pointer local_550;
  interface___ (*local_548) [2];
  char *local_540;
  interface___ (*local_538) [2];
  string *local_530;
  github_com_pkg_errors_stack *local_528;
  interface___ (*local_520) [3];
  interface___ (*local_518) [3];
  char *local_510;
  map_string_string *local_508;
  map_string_string *local_500;
  app_internal_router_middleware_PromptJsonStruct_conflict1 *local_4f8;
  app_internal_router_middleware_PromptJsonStruct_conflict1 *local_4f0;
  app_internal_router_middleware_PromptJsonStruct_conflict1 *local_4e8;
  app_internal_router_middleware_PromptJsonStruct_conflict1 *local_4e0;
  string *local_4d8;
  uint uStack_4d0;
  undefined8 local_4c8;
  string *psStack_4c0;
  uint local_4b8;
  undefined8 uStack_4b0;
  string *local_4a8;
  uint uStack_4a0;
  undefined8 local_498;
  string *psStack_490;
  uint local_488;
  undefined8 uStack_480;
  string *local_478;
  uint uStack_470;
  undefined8 local_468;
  string *psStack_460;
  uint local_458;
  undefined8 uStack_450;
  string *local_448;
  uint uStack_440;
  undefined8 local_438;
  string *psStack_430;
  uint local_428;
  undefined8 uStack_420;
  undefined1 local_418 [12];
  uint32 uStack_40c;
  unsafe_Pointer *local_408;
  runtime_mapextra *prStack_400;
  unsafe_Pointer local_3f8;
  runtime_mapextra *prStack_3f0;
  undefined1 local_3e8 [12];
  uint32 uStack_3dc;
  unsafe_Pointer *local_3d8;
  runtime_mapextra *prStack_3d0;
  unsafe_Pointer local_3c8;
  runtime_mapextra *prStack_3c0;
  string *local_3b8;
  runtime_mapextra *prStack_3b0;
  unsafe_Pointer local_3a8;
  runtime_mapextra *prStack_3a0;
  unsafe_Pointer local_398;
  runtime_mapextra *prStack_390;
  int local_388 [2];
  int local_378;
  int local_370;
  int local_368;
  int local_360;
  int local_358;
  int local_338 [2];
  int local_328;
  int local_320;
  int local_318;
  int local_310;
  int local_308;
  undefined1 local_2e8 [80];
  undefined1 local_298 [32];
  undefined1 local_278 [48];
  undefined1 local_248 [48];
  undefined1 local_218 [32];
  runtime_hiter local_1f8;
  runtime_hiter local_198;
  unsafe_Pointer local_138;
  runtime_mapextra *prStack_130;
  undefined1 local_c8 [40];
  unsafe_Pointer local_a0;
  runtime_mapextra *prStack_98;
  
                    /* Unresolved local var: map[string]string promptParamsMapAll@[???]
                       Unresolved local var: map[string]bool promptParamsMapInTpl@[???]
                       Unresolved local var: map[string]bool promptParamsMapInSystemTpl@[???]
                       Unresolved local var: int tokenNum@[???]
                       Unresolved local var: string promptPrefixFlag@[???]
                       Unresolved local var: string promptPrefixSystem@[???]
                       Unresolved local var: string promptPrefixUser@[???]
                       Unresolved local var: string promptPrefix@[???]
                       Unresolved local var: string * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.cap@[???]
                       Unresolved local var: int ~R0.len@[???] */
  pvVar18 = (unsafe_Pointer)0x0;
  prVar30 = (runtime_mapextra *)0x0;
  while (local_8d0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  paStack0000000000000160 = pvVar18;
  _uStack0000000000000168 = prVar30;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  local_5e0 = runtime::runtime_makemap_small();
  local_3e8._0_8_ = pvVar18;
  unique0x10004d39 = prVar30;
  local_3d8 = pvVar18;
  prStack_3d0 = prVar30;
  local_3c8 = pvVar18;
  prStack_3c0 = prVar30;
  local_a0 = pvVar18;
  prStack_98 = prVar30;
  runtime::runtime_duffzero_00474379(local_c8);
  local_3d8 = &local_a0;
  uVar12 = runtime::runtime_fastrand();
  uStack_3dc = uVar12;
  local_418._0_8_ = pvVar18;
  unique0x10004d09 = prVar30;
  local_408 = pvVar18;
  prStack_400 = prVar30;
  local_3f8 = pvVar18;
  prStack_3f0 = prVar30;
  local_138 = pvVar18;
  prStack_130 = prVar30;
  runtime::runtime_duffzero_00474379(&local_198.oldoverflow);
  local_408 = &local_138;
  uVar12 = runtime::runtime_fastrand();
  uStack_40c = uVar12;
  if (in_stack_00000020 == 0) {
    bVar11 = false;
  }
  else if (in_stack_00000018[1] == 6) {
    if (*(sdword *)*in_stack_00000018 == 0x74737973) {
      if ((short)((sdword *)*in_stack_00000018)[1] == 0x6d65) {
        piVar2 = (internal_abi_SliceType *)in_stack_00000018[2];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8a4d5:
          sVar42 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (piVar2->Type).Hash;
          psVar15 = (string *)in_stack_00000018[3];
          if (uVar1 == 0x778cdb8) {
            if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8a4d5;
            sVar42 = *psVar15;
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8a4d5;
            psVar25 = (string *)psVar15->str;
            uVar24 = psVar15->len;
            iVar22 = 0;
            sVar42 = (string)ZEXT816(0);
            local_710 = uVar24;
            while( true ) {
              if ((int)uVar24 <= iVar22) break;
              piVar5 = (internal_abi_MapType *)psVar25->str;
              if (piVar5 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar5->Type).Hash;
                prVar26 = (runtime_hmap *)psVar25->len;
                local_720 = iVar22;
                local_530 = psVar25;
                if (uVar1 == 0x778cdb8) {
                  if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                    sVar42 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,sVar42,*(string *)prVar26);
                    iVar22 = local_720;
                    uVar24 = local_710;
                    psVar25 = local_530;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  if (piVar5 == &map_string_interface______Map_type) {
                    local_750 = sVar42.len;
                    local_560 = sVar42.str;
                    runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar26,&local_198);
                    iVar22 = local_750;
                    pcVar23 = local_560;
                    while (sVar42.len = iVar22, sVar42.str = pcVar23,
                          local_198.key != (unsafe_Pointer)0x0) {
                      piVar6 = *(internal_abi_Type **)local_198.elem;
                      if (piVar6 == (internal_abi_Type *)0x0) {
                        sVar43.len = iVar22;
                        sVar43.str = pcVar23;
                      }
                      else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                        a0_15.len = iVar22;
                        a0_15.str = pcVar23;
                        sVar43 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0_15,
                                            **(string **)((int)local_198.elem + 8));
                      }
                      else {
                        sVar43.len = iVar22;
                        sVar43.str = pcVar23;
                      }
                      local_728 = sVar43.len;
                      local_540 = sVar43.str;
                      runtime::runtime_mapiternext(&local_198);
                      iVar22 = local_728;
                      pcVar23 = local_540;
                    }
                    iVar22 = local_720;
                    uVar24 = local_710;
                    psVar25 = local_530;
                  }
                }
              }
              psVar25 = psVar25 + 1;
              iVar22 = iVar22 + 1;
            }
          }
        }
        _Var45 = runtime::runtime_stringtoslicebyte(&local_668,sVar42);
        bVar11 = encoding/json::encoding_json_Valid(_Var45);
      }
      else {
        bVar11 = false;
      }
    }
    else {
      bVar11 = false;
    }
  }
  else {
    bVar11 = false;
  }
  if (bVar11 != false) {
                    /* Unresolved local var: app/internal/router/middleware.PromptJsonStruct *
                       &promptJson@[???]
                       Unresolved local var: map[string]string * &promptParamsMap@[???]
                       Unresolved local var: error err@[???] */
    local_4e0 = runtime::runtime_newobject
                          (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type);
    local_500 = runtime::runtime_newobject(&map_string_string___Map_type.Type);
    prVar13 = runtime::runtime_makemap_small();
    *local_500 = (map_string_string)prVar13;
    if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    piVar2 = (internal_abi_SliceType *)in_stack_00000018[2];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8a5e9:
      s_11 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar2->Type).Hash;
      psVar15 = (string *)in_stack_00000018[3];
      if (uVar1 == 0x778cdb8) {
        if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8a5e9;
        s_11 = *psVar15;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8a5e9;
        psVar25 = (string *)psVar15->str;
        uVar24 = psVar15->len;
        iVar22 = 0;
        s_11 = (string)ZEXT816(0);
        local_710 = uVar24;
        while( true ) {
          if ((int)uVar24 <= iVar22) break;
          piVar5 = (internal_abi_MapType *)psVar25->str;
          if (piVar5 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar5->Type).Hash;
            prVar26 = (runtime_hmap *)psVar25->len;
            local_720 = iVar22;
            local_530 = psVar25;
            if (uVar1 == 0x778cdb8) {
              if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                s_11 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_11,*(string *)prVar26)
                ;
                iVar22 = local_720;
                uVar24 = local_710;
                psVar25 = local_530;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              piVar27 = &map_string_interface______Map_type;
              if (piVar5 == &map_string_interface______Map_type) {
                local_758 = s_11.len;
                local_568 = s_11.str;
                runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                runtime::runtime_mapiterinit(piVar27,prVar26,&local_198);
                iVar22 = local_758;
                pcVar23 = local_568;
                while (s_11.len = iVar22, s_11.str = pcVar23, local_198.key != (unsafe_Pointer)0x0)
                {
                  piVar6 = *(internal_abi_Type **)local_198.elem;
                  if (piVar6 == (internal_abi_Type *)0x0) {
                    sVar41.len = iVar22;
                    sVar41.str = pcVar23;
                  }
                  else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                    a0_14.len = iVar22;
                    a0_14.str = pcVar23;
                    sVar41 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_14,
                                        **(string **)((int)local_198.elem + 8));
                  }
                  else {
                    sVar41.len = iVar22;
                    sVar41.str = pcVar23;
                  }
                  local_728 = sVar41.len;
                  local_540 = sVar41.str;
                  runtime::runtime_mapiternext(&local_198);
                  iVar22 = local_728;
                  pcVar23 = local_540;
                }
                iVar22 = local_720;
                uVar24 = local_710;
                psVar25 = local_530;
              }
            }
          }
          psVar25 = psVar25 + 1;
          iVar22 = iVar22 + 1;
        }
      }
    }
    _Var45 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_11);
    v.data = local_4e0;
    v.tab = (interface____itab *)&_app_internal_router_middleware_PromptJsonStruct___Pointer_type;
    eVar31 = encoding/json::encoding_json_Unmarshal(_Var45,v);
    if (((eVar31.tab == (error_itab *)0x0) && ((local_4e0->PromptId).len != 0)) &&
       (puVar3 = (local_4e0->PromptTemplateParams).array, puVar3 != (uint8 *)0x0)) {
      _Var45.len = (local_4e0->PromptTemplateParams).len;
      _Var45.array = puVar3;
      _Var45.cap = (local_4e0->PromptTemplateParams).cap;
      v_00.data = local_500;
      v_00.tab = (interface____itab *)&_map_string_string___Pointer_type;
      eVar31 = encoding/json::encoding_json_Unmarshal(_Var45,v_00);
      local_550 = eVar31.data;
      local_730 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                  eVar31.tab;
      if (local_730 !=
          (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0) {
        auVar32 = (*(code *)(local_730->~r0).Messages.len)(local_550);
        local_710 = auVar32._8_8_;
        local_510 = auVar32._0_8_;
        local_518 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
        (*local_518)[0].tab = (interface____itab *)&string___String_type;
        (*local_518)[0].data = &gostr_unmarshal_prompt_template_params;
        val_00.len = local_710;
        val_00.str = local_510;
        pvVar18 = runtime::runtime_convTstring(val_00);
        (*local_518)[1].tab = (interface____itab *)&string___String_type;
        (*local_518)[1].data = pvVar18;
        sVar42 = runtime::runtime_slicebytetostring
                           ((runtime_tmpBuf *)0x0,(local_4e0->PromptTemplateParams).array,
                            (local_4e0->PromptTemplateParams).len);
        pvVar18 = runtime::runtime_convTstring(sVar42);
        (*local_518)[2].tab = (interface____itab *)&string___String_type;
        (*local_518)[2].data = pvVar18;
        c.data = in_RCX;
        c.tab = in_RBX;
        args.len = 3;
        args.array = (interface___ *)local_518;
        args.cap = 3;
        app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
        runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
        return local_730;
      }
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string val@[???] */
      prVar26 = *local_500;
      runtime::runtime_duffzero_0047438b(local_218);
      runtime::runtime_mapiterinit(&map_string_string___Map_type,prVar26,&local_1f8);
      while (local_1f8.key != (string *)0x0) {
        local_808 = *(undefined8 *)((int)local_1f8.elem + 8);
        local_620 = *(undefined8 *)local_1f8.elem;
        puVar21 = runtime::runtime_mapassign_faststr
                            (&map_string_string___Map_type,(runtime_hmap *)local_5e0,
                             *(string *)local_1f8.key);
        puVar21[1] = local_808;
        *puVar21 = local_620;
        runtime::runtime_mapiternext(&local_1f8);
      }
    }
  }
  if (in_stack_00000020 == 0) {
    bVar11 = false;
  }
  else if (in_stack_00000018[in_stack_00000020 * 0xe + -0xd] == 4) {
    if (*(sdword *)in_stack_00000018[in_stack_00000020 * 0xe + -0xe] == 0x72657375) {
      piVar2 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 * 0xe + -0xc];
      psVar15 = (string *)in_stack_00000018[in_stack_00000020 * 0xe + -0xb];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8a8d6:
        s_10 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar2->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8a8d6;
          s_10 = *psVar15;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8a8d6;
          psVar25 = (string *)psVar15->str;
          uVar24 = psVar15->len;
          iVar22 = 0;
          s_10 = (string)ZEXT816(0);
          local_710 = uVar24;
          while( true ) {
            if ((int)uVar24 <= iVar22) break;
            piVar5 = (internal_abi_MapType *)psVar25->str;
            if (piVar5 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar5->Type).Hash;
              prVar26 = (runtime_hmap *)psVar25->len;
              local_720 = iVar22;
              local_530 = psVar25;
              if (uVar1 == 0x778cdb8) {
                if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                  s_10 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,s_10,*(string *)prVar26);
                  iVar22 = local_720;
                  uVar24 = local_710;
                  psVar25 = local_530;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                if (piVar5 == &map_string_interface______Map_type) {
                  local_760 = s_10.len;
                  local_570 = s_10.str;
                  runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                  runtime::runtime_mapiterinit
                            (&map_string_interface______Map_type,prVar26,&local_198);
                  iVar22 = local_760;
                  pcVar23 = local_570;
                  while (s_10.len = iVar22, s_10.str = pcVar23, local_198.key != (unsafe_Pointer)0x0
                        ) {
                    piVar6 = *(internal_abi_Type **)local_198.elem;
                    if (piVar6 == (internal_abi_Type *)0x0) {
                      sVar40.len = iVar22;
                      sVar40.str = pcVar23;
                    }
                    else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                      a0_13.len = iVar22;
                      a0_13.str = pcVar23;
                      sVar40 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_13,
                                          **(string **)((int)local_198.elem + 8));
                    }
                    else {
                      sVar40.len = iVar22;
                      sVar40.str = pcVar23;
                    }
                    local_728 = sVar40.len;
                    local_540 = sVar40.str;
                    runtime::runtime_mapiternext(&local_198);
                    iVar22 = local_728;
                    pcVar23 = local_540;
                  }
                  iVar22 = local_720;
                  uVar24 = local_710;
                  psVar25 = local_530;
                }
              }
            }
            psVar25 = psVar25 + 1;
            iVar22 = iVar22 + 1;
          }
        }
      }
      _Var45 = runtime::runtime_stringtoslicebyte(&local_688,s_10);
      bVar11 = encoding/json::encoding_json_Valid(_Var45);
    }
    else {
      bVar11 = false;
    }
  }
  else {
    bVar11 = false;
  }
  if (bVar11 != false) {
                    /* Unresolved local var: app/internal/router/middleware.PromptJsonStruct *
                       &promptJson@[???]
                       Unresolved local var: map[string]string * &promptParamsMap@[???]
                       Unresolved local var: error err@[???] */
    local_4e8 = runtime::runtime_newobject
                          (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type);
    local_508 = runtime::runtime_newobject(&map_string_string___Map_type.Type);
    prVar13 = runtime::runtime_makemap_small();
    *local_508 = (map_string_string)prVar13;
    if (in_stack_00000020 <= in_stack_00000020 - 1) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(in_stack_00000020 - 1);
    }
    piVar2 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 * 0xe + -0xc];
    psVar15 = (string *)in_stack_00000018[in_stack_00000020 * 0xe + -0xb];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8a9f3:
      s_09 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar2->Type).Hash;
      if (uVar1 == 0x778cdb8) {
        if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8a9f3;
        s_09 = *psVar15;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8a9f3;
        psVar25 = (string *)psVar15->str;
        uVar24 = psVar15->len;
        iVar22 = 0;
        s_09 = (string)ZEXT816(0);
        local_710 = uVar24;
        while( true ) {
          if ((int)uVar24 <= iVar22) break;
          piVar5 = (internal_abi_MapType *)psVar25->str;
          if (piVar5 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar5->Type).Hash;
            prVar26 = (runtime_hmap *)psVar25->len;
            local_720 = iVar22;
            local_530 = psVar25;
            if (uVar1 == 0x778cdb8) {
              if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                s_09 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_09,*(string *)prVar26)
                ;
                iVar22 = local_720;
                uVar24 = local_710;
                psVar25 = local_530;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              piVar27 = &map_string_interface______Map_type;
              if (piVar5 == &map_string_interface______Map_type) {
                local_768 = s_09.len;
                local_578 = s_09.str;
                runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                runtime::runtime_mapiterinit(piVar27,prVar26,&local_198);
                iVar22 = local_768;
                pcVar23 = local_578;
                while (s_09.len = iVar22, s_09.str = pcVar23, local_198.key != (unsafe_Pointer)0x0)
                {
                  piVar6 = *(internal_abi_Type **)local_198.elem;
                  if (piVar6 == (internal_abi_Type *)0x0) {
                    sVar39.len = iVar22;
                    sVar39.str = pcVar23;
                  }
                  else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                    a0_12.len = iVar22;
                    a0_12.str = pcVar23;
                    sVar39 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_12,
                                        **(string **)((int)local_198.elem + 8));
                  }
                  else {
                    sVar39.len = iVar22;
                    sVar39.str = pcVar23;
                  }
                  local_728 = sVar39.len;
                  local_540 = sVar39.str;
                  runtime::runtime_mapiternext(&local_198);
                  iVar22 = local_728;
                  pcVar23 = local_540;
                }
                iVar22 = local_720;
                uVar24 = local_710;
                psVar25 = local_530;
              }
            }
          }
          psVar25 = psVar25 + 1;
          iVar22 = iVar22 + 1;
        }
      }
    }
    _Var45 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_09);
    v_01.data = local_4e8;
    v_01.tab = (interface____itab *)&_app_internal_router_middleware_PromptJsonStruct___Pointer_type
    ;
    eVar31 = encoding/json::encoding_json_Unmarshal(_Var45,v_01);
    if (((eVar31.tab == (error_itab *)0x0) && ((local_4e8->PromptId).len != 0)) &&
       (puVar3 = (local_4e8->PromptTemplateParams).array, puVar3 != (uint8 *)0x0)) {
      data.len = (local_4e8->PromptTemplateParams).len;
      data.array = puVar3;
      data.cap = (local_4e8->PromptTemplateParams).cap;
      v_02.data = local_508;
      v_02.tab = (interface____itab *)&_map_string_string___Pointer_type;
      eVar31 = encoding/json::encoding_json_Unmarshal(data,v_02);
      local_558 = eVar31.data;
      local_738 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                  eVar31.tab;
      if (local_738 !=
          (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0) {
        auVar32 = (*(code *)(local_738->~r0).Messages.len)(local_558);
        local_710 = auVar32._8_8_;
        local_510 = auVar32._0_8_;
        local_520 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
        (*local_520)[0].tab = (interface____itab *)&string___String_type;
        (*local_520)[0].data = &gostr_unmarshal_prompt_template_params;
        val_01.len = local_710;
        val_01.str = local_510;
        pvVar18 = runtime::runtime_convTstring(val_01);
        (*local_520)[1].tab = (interface____itab *)&string___String_type;
        (*local_520)[1].data = pvVar18;
        sVar42 = runtime::runtime_slicebytetostring
                           ((runtime_tmpBuf *)0x0,(local_4e8->PromptTemplateParams).array,
                            (local_4e8->PromptTemplateParams).len);
        pvVar18 = runtime::runtime_convTstring(sVar42);
        (*local_520)[2].tab = (interface____itab *)&string___String_type;
        (*local_520)[2].data = pvVar18;
        c_00.data = in_RCX;
        c_00.tab = in_RBX;
        args_00.len = 3;
        args_00.array = (interface___ *)local_520;
        args_00.cap = 3;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args_00);
        runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
        return local_738;
      }
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string val@[???] */
      prVar26 = *local_508;
      runtime::runtime_duffzero_0047438b(local_218);
      runtime::runtime_mapiterinit(&map_string_string___Map_type,prVar26,&local_1f8);
      while (local_1f8.key != (string *)0x0) {
        local_810 = *(undefined8 *)((int)local_1f8.elem + 8);
        local_628 = *(undefined8 *)local_1f8.elem;
        puVar21 = runtime::runtime_mapassign_faststr
                            (&map_string_string___Map_type,(runtime_hmap *)local_5e0,
                             *(string *)local_1f8.key);
        puVar21[1] = local_810;
        *puVar21 = local_628;
        runtime::runtime_mapiternext(&local_1f8);
      }
    }
  }
  if (in_stack_00000020 == 0) {
    local_7d0 = 0;
    local_5e8 = (sdword *)0x0;
  }
  else if (((in_stack_00000018[1] == 6) && (*(sdword *)*in_stack_00000018 == 0x74737973)) &&
          ((short)((sdword *)*in_stack_00000018)[1] == 0x6d65)) {
    piVar2 = (internal_abi_SliceType *)in_stack_00000018[2];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8acd6:
      s_08 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar2->Type).Hash;
      psVar15 = (string *)in_stack_00000018[3];
      if (uVar1 == 0x778cdb8) {
        if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8acd6;
        s_08 = *psVar15;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8acd6;
        psVar25 = (string *)psVar15->str;
        uVar24 = psVar15->len;
        iVar22 = 0;
        s_08 = (string)ZEXT816(0);
        local_710 = uVar24;
        while( true ) {
          if ((int)uVar24 <= iVar22) break;
          piVar5 = (internal_abi_MapType *)psVar25->str;
          if (piVar5 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar5->Type).Hash;
            prVar26 = (runtime_hmap *)psVar25->len;
            local_720 = iVar22;
            local_530 = psVar25;
            if (uVar1 == 0x778cdb8) {
              if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                s_08 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_08,*(string *)prVar26)
                ;
                iVar22 = local_720;
                psVar25 = local_530;
                uVar24 = local_710;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar5 == &map_string_interface______Map_type) {
                local_770 = s_08.len;
                local_580 = s_08.str;
                runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar26,&local_198)
                ;
                iVar22 = local_770;
                pcVar23 = local_580;
                while (s_08.len = iVar22, s_08.str = pcVar23, local_198.key != (unsafe_Pointer)0x0)
                {
                  piVar6 = *(internal_abi_Type **)local_198.elem;
                  if (piVar6 == (internal_abi_Type *)0x0) {
                    sVar38.len = iVar22;
                    sVar38.str = pcVar23;
                  }
                  else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                    a0_11.len = iVar22;
                    a0_11.str = pcVar23;
                    sVar38 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_11,
                                        **(string **)((int)local_198.elem + 8));
                  }
                  else {
                    sVar38.len = iVar22;
                    sVar38.str = pcVar23;
                  }
                  local_728 = sVar38.len;
                  local_540 = sVar38.str;
                  runtime::runtime_mapiternext(&local_198);
                  iVar22 = local_728;
                  pcVar23 = local_540;
                }
                iVar22 = local_720;
                psVar25 = local_530;
                uVar24 = local_710;
              }
            }
          }
          psVar25 = psVar25 + 1;
          iVar22 = iVar22 + 1;
        }
      }
    }
    _Var45 = runtime::runtime_stringtoslicebyte(&local_6a8,s_08);
    bVar11 = encoding/json::encoding_json_Valid(_Var45);
    if (bVar11) {
      local_7d0 = 6;
      local_5e8 = &DAT_010f2512;
    }
    else {
      local_7d0 = 0;
      local_5e8 = (sdword *)0x0;
    }
  }
  else if (in_stack_00000020 == 0) {
    local_7d0 = 0;
    local_5e8 = (sdword *)0x0;
  }
  else if (in_stack_00000018[in_stack_00000020 * 0xe + -0xd] == 4) {
    if (*(sdword *)in_stack_00000018[in_stack_00000020 * 0xe + -0xe] == 0x72657375) {
      piVar2 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 * 0xe + -0xc];
      psVar15 = (string *)in_stack_00000018[in_stack_00000020 * 0xe + -0xb];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8ad96:
        s_07 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar2->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8ad96;
          s_07 = *psVar15;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8ad96;
          psVar25 = (string *)psVar15->str;
          uVar24 = psVar15->len;
          iVar22 = 0;
          s_07 = (string)ZEXT816(0);
          local_710 = uVar24;
          while( true ) {
            if ((int)uVar24 <= iVar22) break;
            piVar5 = (internal_abi_MapType *)psVar25->str;
            if (piVar5 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar5->Type).Hash;
              prVar26 = (runtime_hmap *)psVar25->len;
              local_720 = iVar22;
              local_530 = psVar25;
              if (uVar1 == 0x778cdb8) {
                if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                  s_07 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,s_07,*(string *)prVar26);
                  iVar22 = local_720;
                  uVar24 = local_710;
                  psVar25 = local_530;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                if (piVar5 == &map_string_interface______Map_type) {
                  local_778 = s_07.len;
                  local_588 = s_07.str;
                  runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                  runtime::runtime_mapiterinit
                            (&map_string_interface______Map_type,prVar26,&local_198);
                  iVar22 = local_778;
                  pcVar23 = local_588;
                  while (s_07.len = iVar22, s_07.str = pcVar23, local_198.key != (unsafe_Pointer)0x0
                        ) {
                    piVar6 = *(internal_abi_Type **)local_198.elem;
                    if (piVar6 == (internal_abi_Type *)0x0) {
                      sVar37.len = iVar22;
                      sVar37.str = pcVar23;
                    }
                    else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                      a0_10.len = iVar22;
                      a0_10.str = pcVar23;
                      sVar37 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_10,
                                          **(string **)((int)local_198.elem + 8));
                    }
                    else {
                      sVar37.len = iVar22;
                      sVar37.str = pcVar23;
                    }
                    local_728 = sVar37.len;
                    local_540 = sVar37.str;
                    runtime::runtime_mapiternext(&local_198);
                    iVar22 = local_728;
                    pcVar23 = local_540;
                  }
                  iVar22 = local_720;
                  uVar24 = local_710;
                  psVar25 = local_530;
                }
              }
            }
            psVar25 = psVar25 + 1;
            iVar22 = iVar22 + 1;
          }
        }
      }
      _Var45 = runtime::runtime_stringtoslicebyte(&local_6c8,s_07);
      bVar11 = encoding/json::encoding_json_Valid(_Var45);
      if (bVar11) {
        local_7d0 = 4;
        local_5e8 = (sdword *)0x10ea553;
      }
      else {
        local_7d0 = 0;
        local_5e8 = (sdword *)0x0;
      }
    }
    else {
      local_7d0 = 0;
      local_5e8 = (sdword *)0x0;
    }
  }
  else {
    local_7d0 = 0;
    local_5e8 = (sdword *)0x0;
  }
  if (in_stack_00000020 == 0) {
    bVar11 = false;
  }
  else if (in_stack_00000018[1] == 6) {
    if (*(sdword *)*in_stack_00000018 == 0x74737973) {
      if ((short)((sdword *)*in_stack_00000018)[1] == 0x6d65) {
        piVar2 = (internal_abi_SliceType *)in_stack_00000018[2];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8ae8a:
          s_06 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (piVar2->Type).Hash;
          psVar15 = (string *)in_stack_00000018[3];
          if (uVar1 == 0x778cdb8) {
            if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8ae8a;
            s_06 = *psVar15;
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8ae8a;
            psVar25 = (string *)psVar15->str;
            uVar24 = psVar15->len;
            iVar22 = 0;
            s_06 = (string)ZEXT816(0);
            local_710 = uVar24;
            while( true ) {
              if ((int)uVar24 <= iVar22) break;
              piVar5 = (internal_abi_MapType *)psVar25->str;
              if (piVar5 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar5->Type).Hash;
                prVar26 = (runtime_hmap *)psVar25->len;
                local_720 = iVar22;
                local_530 = psVar25;
                if (uVar1 == 0x778cdb8) {
                  if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                    s_06 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,s_06,*(string *)prVar26);
                    uVar24 = local_710;
                    iVar22 = local_720;
                    psVar25 = local_530;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  if (piVar5 == &map_string_interface______Map_type) {
                    local_780 = s_06.len;
                    local_590 = s_06.str;
                    runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar26,&local_198);
                    iVar22 = local_780;
                    pcVar23 = local_590;
                    while (s_06.len = iVar22, s_06.str = pcVar23,
                          local_198.key != (unsafe_Pointer)0x0) {
                      piVar6 = *(internal_abi_Type **)local_198.elem;
                      if (piVar6 == (internal_abi_Type *)0x0) {
                        sVar36.len = iVar22;
                        sVar36.str = pcVar23;
                      }
                      else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                        a0_09.len = iVar22;
                        a0_09.str = pcVar23;
                        sVar36 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0_09,
                                            **(string **)((int)local_198.elem + 8));
                      }
                      else {
                        sVar36.len = iVar22;
                        sVar36.str = pcVar23;
                      }
                      local_728 = sVar36.len;
                      local_540 = sVar36.str;
                      runtime::runtime_mapiternext(&local_198);
                      iVar22 = local_728;
                      pcVar23 = local_540;
                    }
                    uVar24 = local_710;
                    iVar22 = local_720;
                    psVar25 = local_530;
                  }
                }
              }
              psVar25 = psVar25 + 1;
              iVar22 = iVar22 + 1;
            }
          }
        }
        _Var45 = runtime::runtime_stringtoslicebyte(&local_6e8,s_06);
        bVar11 = encoding/json::encoding_json_Valid(_Var45);
      }
      else {
        bVar11 = false;
      }
    }
    else {
      bVar11 = false;
    }
  }
  else {
    bVar11 = false;
  }
  if (bVar11 == false) {
    local_7d8 = 0;
    local_5f0 = (char *)0x0;
  }
  else {
                    /* Unresolved local var: app/internal/router/middleware.PromptJsonStruct *
                       &promptJson@[???]
                       Unresolved local var: error err@[???] */
    local_4f0 = runtime::runtime_newobject
                          (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type);
    if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    piVar2 = (internal_abi_SliceType *)in_stack_00000018[2];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8af53:
      s_05 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar2->Type).Hash;
      psVar15 = (string *)in_stack_00000018[3];
      if (uVar1 == 0x778cdb8) {
        if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8af53;
        s_05 = *psVar15;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8af53;
        psVar25 = (string *)psVar15->str;
        uVar24 = psVar15->len;
        iVar22 = 0;
        s_05 = (string)ZEXT816(0);
        local_710 = uVar24;
        while( true ) {
          if ((int)uVar24 <= iVar22) break;
          piVar5 = (internal_abi_MapType *)psVar25->str;
          if (piVar5 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar5->Type).Hash;
            prVar26 = (runtime_hmap *)psVar25->len;
            local_720 = iVar22;
            local_530 = psVar25;
            if (uVar1 == 0x778cdb8) {
              if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                s_05 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_05,*(string *)prVar26)
                ;
                iVar22 = local_720;
                uVar24 = local_710;
                psVar25 = local_530;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar5 == &map_string_interface______Map_type) {
                local_788 = s_05.len;
                local_598 = s_05.str;
                runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar26,&local_198)
                ;
                iVar22 = local_788;
                pcVar23 = local_598;
                while (s_05.len = iVar22, s_05.str = pcVar23, local_198.key != (unsafe_Pointer)0x0)
                {
                  piVar6 = *(internal_abi_Type **)local_198.elem;
                  if (piVar6 == (internal_abi_Type *)0x0) {
                    sVar35.len = iVar22;
                    sVar35.str = pcVar23;
                  }
                  else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                    a0_08.len = iVar22;
                    a0_08.str = pcVar23;
                    sVar35 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_08,
                                        **(string **)((int)local_198.elem + 8));
                  }
                  else {
                    sVar35.len = iVar22;
                    sVar35.str = pcVar23;
                  }
                  local_728 = sVar35.len;
                  local_540 = sVar35.str;
                  runtime::runtime_mapiternext(&local_198);
                  iVar22 = local_728;
                  pcVar23 = local_540;
                }
                iVar22 = local_720;
                uVar24 = local_710;
                psVar25 = local_530;
              }
            }
          }
          psVar25 = psVar25 + 1;
          iVar22 = iVar22 + 1;
        }
      }
    }
    _Var45 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_05);
    v_03.data = local_4f0;
    v_03.tab = (interface____itab *)&_app_internal_router_middleware_PromptJsonStruct___Pointer_type
    ;
    eVar31 = encoding/json::encoding_json_Unmarshal(_Var45,v_03);
    if (eVar31.tab == (error_itab *)0x0) {
      iVar22 = (local_4f0->PromptId).len;
      if (iVar22 == 0) {
        local_7d8 = 0;
        local_5f0 = (char *)0x0;
      }
      else if ((local_4f0->PromptTemplateParams).array == (uint8 *)0x0) {
        local_7d8 = 0;
        local_5f0 = (char *)0x0;
      }
      else {
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateMessage
                       messageTpl@[???]
                       Unresolved local var: string modelTypeTpl@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       toolsParamTpl@[???]
                       Unresolved local var: string version@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string tmpResult@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateModelParams
                       paramTpl@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateVarParams
                       varParamTpl@[???] */
        if (in_DIL == '\0') {
          val_02.len = iVar22;
          val_02.str = (local_4f0->PromptId).str;
          pvVar16 = runtime::runtime_convTstring(val_02);
          (**(code **)&in_RBX[0xb].hash)
                    (in_RCX,"system_prompt_id",0x10,&string___String_type,pvVar16);
          sVar42 = runtime::runtime_slicebytetostring
                             ((runtime_tmpBuf *)0x0,(local_4f0->PromptTemplateParams).array,
                              (local_4f0->PromptTemplateParams).len);
          pvVar16 = runtime::runtime_convTstring(sVar42);
          (**(code **)&in_RBX[0xb].hash)
                    (in_RCX,"system_prompt_tpl_param",0x17,&string___String_type,pvVar16);
        }
        runtime::runtime_duffzero_00474390(local_278);
        vVar7.data = in_stack_fffffffffffff6b8;
        vVar7.tab = in_stack_fffffffffffff6b0;
        sVar9.len = in_stack_fffffffffffff6c8;
        sVar9.str = in_stack_fffffffffffff6c0;
        local_3b8 = pvVar18;
        prStack_3b0 = prVar30;
        local_3a8 = pvVar18;
        prStack_3a0 = prVar30;
        local_398 = pvVar18;
        prStack_390 = prVar30;
        pvVar14 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                  (*((self->promptTemplate).tab)->GetPromptTemplate)
                            ((self->promptTemplate).data,in_RBX,vVar7,sVar9);
        pmVar29 = local_888;
        local_630 = local_898;
        pmVar28 = local_888;
        iVar22 = local_890;
        local_7c0 = extraout_RSI;
        local_5d0 = extraout_RDI;
        runtime::runtime_duffcopy_004746fa(local_248,auStackY_9d0 + 0x80);
        local_3b8 = local_900;
        prStack_3b0 = (runtime_mapextra *)uStack_8f8;
        local_3a8 = (unsafe_Pointer)local_8f0;
        prStack_3a0 = (runtime_mapextra *)psStack_8e8;
        local_398 = (unsafe_Pointer)local_8e0;
        prStack_390 = (runtime_mapextra *)uStack_8d8;
        runtime::runtime_duffcopy_004746fa(local_298,local_248);
        local_448 = local_3b8;
        uStack_440 = (uint)prStack_3b0;
        local_438 = local_3a8;
        psStack_430 = (string *)prStack_3a0;
        local_428 = (uint)local_398;
        uStack_420 = prStack_390;
        runtime::runtime_duffcopy_004746fa(local_338,local_298);
        local_4a8 = local_448;
        uStack_4a0 = uStack_440;
        local_498 = local_438;
        psStack_490 = psStack_430;
        local_488 = local_428;
        uStack_480 = uStack_420;
        if (pmVar28 !=
            (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0) {
          runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
          return pmVar29;
        }
        if (uStack0000000000000010 == 0) {
          self_spill = local_5d0;
          uStack0000000000000010 = local_7c0;
        }
        if (in_stack_00000080 == 0) {
          in_stack_00000080 = local_318;
        }
        if (in_stack_00000088 == 0) {
          in_stack_00000088 = local_308;
        }
        if (in_stack_000000a8 == 0) {
          in_stack_000000a8 = local_328;
        }
        if (in_stack_00000100 == 0) {
          in_stack_00000100 = local_320;
        }
        if (in_stack_00000108 == 0) {
          in_stack_00000108 = local_310;
        }
        if (in_stack_00000118 == 0) {
          in_stack_00000118 = local_338[0];
        }
        local_7b0 = extraout_RBX;
        local_818 = iVar22;
        local_5c8 = pvVar14;
        if (in_stack_00000058 ==
            (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *
            )0x0) {
          in_stack_fffffffffffff6b8 = extraout_RBX;
          in_stack_fffffffffffff6c0 = extraout_RCX;
          mVar46 = app_internal_router_middleware___middleware__replaceToolsQueryValue(self);
          in_stack_00000068 = mVar46.~r0.cap;
          in_stack_00000060 = mVar46.~r0.len;
          in_stack_00000058 = mVar46.~r0.array;
          if (mVar46.~r1 != 0) {
            local_528 = github.com/pkg/errors::github_com_pkg_errors_callers();
            pgVar20 = runtime::runtime_newobject
                                (&github.com/pkg/errors::
                                  github_com_pkg_errors_fundamental___Struct_type.Type);
            (pgVar20->msg).len = 0x2f;
            (pgVar20->msg).str = "prompt template params miss tools search query ";
            pgVar20->stack = (github_com_pkg_errors_stack *)local_528;
            paStack0000000000000160 = self_spill;
            runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
            return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                   &github.com/pkg/errors::
                    _github_com_pkg_errors_fundamental__implements__error__itab;
          }
          in_stack_fffffffffffff6b0 = pvVar14;
        }
        if (local_7b0 == (unsafe_Pointer)0x0) {
          a0 = (string)ZEXT816(0);
          local_7d8 = 0;
          local_5f0 = (char *)0x0;
        }
        else if (local_5c8->_type == (runtime__type *)0x6) {
          if ((sdword)(local_5c8->inter->Type).Size_ == 0x74737973) {
            if (*(short *)((int)&(local_5c8->inter->Type).Size_ + 4) == 0x6d65) {
                    /* Unresolved local var: string tmpSplit@[???]
                       Unresolved local var: []string tplArr2@[???]
                       Unresolved local var: []string tplArr@[???] */
              local_7f8 = local_5c8->AbortWithError;
              local_610 = *(char **)&local_5c8->hash;
              sep.len = 2;
              sep.str = "{{";
              _Var44 = strings::strings_genSplit(*(string *)&local_5c8->hash,sep,0,-1);
              if (_Var44.len == 0) {
                local_7d8 = 0;
                local_5f0 = (char *)0x0;
              }
              else {
                local_7d8 = (_Var44.array)->len;
                local_5f0 = (_Var44.array)->str;
              }
              s.len = (int)local_7f8;
              s.str = local_610;
              sep_00.len = 2;
              sep_00.str = "}}";
              _Var44 = strings::strings_genSplit(s,sep_00,0,-1);
              psVar15 = _Var44.array;
              if (_Var44.len == 0) {
                a0 = (string)ZEXT816(0);
              }
              else {
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: string val@[???] */
                iVar22 = 0;
                a0 = (string)ZEXT816(0);
                local_838 = _Var44.len;
                while( true ) {
                  if (local_838 <= iVar22) break;
                  local_740 = iVar22;
                  local_530 = psVar15;
                  if (iVar22 == local_838 + -1) {
                    a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*psVar15);
                  }
                  else {
                    sep_04.len = 2;
                    sep_04.str = "{{";
                    local_7e8 = a0.len;
                    local_600 = a0.str;
                    /* Unresolved local var: []string startArr@[???] */
                    _Var44 = strings::strings_genSplit(*psVar15,sep_04,0,-1);
                    if (_Var44.len == 2) {
                      local_840 = _Var44.len;
                      local_828 = _Var44.cap;
                      local_640 = _Var44.array;
                      puVar19 = runtime::runtime_mapassign_faststr
                                          (&map_string_bool___Map_type,(runtime_hmap *)local_418,
                                           _Var44.array[1]);
                      *puVar19 = 1;
                      piVar4 = (int *)local_640[1].str;
                      if (((local_640[1].len == 9) && (*piVar4 == 0x747865746e6f6323)) &&
                         ((char)piVar4[1] == '#')) {
                        local_640[1].len = 0xd;
                        local_640[1].str = "{{#context#}}";
                      }
                      else {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: string realVal@[???] */
                        mVar47 = runtime::runtime_mapaccess2_faststr
                                           (&map_string_string___Map_type,(runtime_hmap *)local_5e0,
                                            local_640[1]);
                        if (mVar47.~r1 == false) {
                          local_548 = runtime::runtime_newobject(&_2_interface______Array_type.Type)
                          ;
                          (*local_548)[0].tab = (interface____itab *)&string___String_type;
                          (*local_548)[0].data = &gostr_prompt_template_params_miss;
                          pvVar18 = runtime::runtime_convTstring(*(string *)&local_5c8->hash);
                          (*local_548)[1].tab = (interface____itab *)&string___String_type;
                          (*local_548)[1].data = pvVar18;
                          c_02.data = in_RCX;
                          c_02.tab = in_RBX;
                          args_02.len = 2;
                          args_02.array = (interface___ *)local_548;
                          args_02.cap = 2;
                          app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_02);
                          local_528 = github.com/pkg/errors::github_com_pkg_errors_callers();
                          pgVar20 = runtime::runtime_newobject
                                              (&github.com/pkg/errors::
                                                github_com_pkg_errors_fundamental___Struct_type.Type
                                              );
                          (pgVar20->msg).len = 0x1b;
                          (pgVar20->msg).str = "prompt template params miss";
                          pgVar20->stack = (github_com_pkg_errors_stack *)local_528;
                          paStack0000000000000160 = self_spill;
                          runtime::runtime_duffcopy_0047461a
                                    (&uStack0000000000000168,&uStack0000000000000010);
                          return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_
                                  *)&github.com/pkg/errors::
                                     _github_com_pkg_errors_fundamental__implements__error__itab;
                        }
                        pcVar23 = *(char **)mVar47.~r0;
                        local_640[1].len = *(int *)((int)mVar47.~r0 + 8);
                        local_640[1].str = pcVar23;
                      }
                      _Var44.len = local_840;
                      _Var44.array = local_640;
                      _Var44.cap = local_828;
                      sVar42 = strings::strings_Join(_Var44,(string)ZEXT816(0));
                      a0_07.len = local_7e8;
                      a0_07.str = local_600;
                      a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_07,sVar42);
                    }
                    else {
                      a0.len = local_7e8;
                      a0.str = local_600;
                    }
                  }
                  psVar15 = local_530 + 1;
                  iVar22 = local_740 + 1;
                }
              }
            }
            else {
              a0 = (string)ZEXT816(0);
              local_7d8 = 0;
              local_5f0 = (char *)0x0;
            }
          }
          else {
            a0 = (string)ZEXT816(0);
            local_7d8 = 0;
            local_5f0 = (char *)0x0;
          }
        }
        else {
          a0 = (string)ZEXT816(0);
          local_7d8 = 0;
          local_5f0 = (char *)0x0;
        }
        pvVar16 = runtime::runtime_convTstring(a0);
        if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex();
        }
        in_stack_00000018[2] = &string___String_type;
        in_stack_00000018[3] = pvVar16;
        if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex();
        }
        if (((internal_abi_Type *)in_stack_00000018[2] == &string___String_type) &&
           (bVar11 = runtime::runtime_efaceeq
                               (&string___String_type,(unsafe_Pointer)in_stack_00000018[3],
                                &DAT_01af1490), bVar11)) {
          if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicSliceB(1);
          }
          in_stack_00000028 = in_stack_00000028 + -1;
          in_stack_00000020 = in_stack_00000020 - 1;
          in_stack_00000018 =
               (undefined8 *)
               ((int)in_stack_00000018 + (uint)((dword)(-in_stack_00000028 >> 0x3f) & 0x70));
        }
        if (in_DIL == '\0') {
          val_07.len = local_818;
          val_07.str = local_630;
          pvVar16 = runtime::runtime_convTstring(val_07);
          (**(code **)&in_RBX[0xb].hash)
                    (in_RCX,"user_prompt_id_version",0x16,&string___String_type,pvVar16);
          local_710 = local_488;
          psVar15 = psStack_490;
          uVar24 = local_488;
          for (iVar22 = 0; iVar22 < (int)uVar24; iVar22 = iVar22 + 1) {
            if ((int *)psVar15->str != (int *)0x0) {
              if (*(int *)psVar15->str == 0) {
                a0_06.len = 0x1b;
                a0_06.str = "is_system_risk_control_pre_";
                local_720 = iVar22;
                local_530 = psVar15;
                sVar42 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0_06,*(string *)&psVar15->len);
                (**(code **)&in_RBX[0xb].hash)
                          (in_RCX,sVar42.str,sVar42.len,&bool___Bool_type,runtime_staticuint64s);
                iVar22 = local_720;
                psVar15 = local_530;
                uVar24 = local_710;
              }
            }
            psVar15 = (string *)&psVar15[1].len;
          }
        }
      }
    }
    else {
      local_7d8 = 0;
      local_5f0 = (char *)0x0;
    }
  }
  if (in_stack_00000020 == 0) {
    bVar11 = false;
  }
  else if (in_stack_00000018[in_stack_00000020 * 0xe + -0xd] == 4) {
    if (*(sdword *)in_stack_00000018[in_stack_00000020 * 0xe + -0xe] == 0x72657375) {
      piVar2 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 * 0xe + -0xc];
      psVar15 = (string *)in_stack_00000018[in_stack_00000020 * 0xe + -0xb];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8b656:
        s_04 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar2->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8b656;
          s_04 = *psVar15;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8b656;
          psVar25 = (string *)psVar15->str;
          uVar24 = psVar15->len;
          iVar22 = 0;
          s_04 = (string)ZEXT816(0);
          local_710 = uVar24;
          while( true ) {
            if ((int)uVar24 <= iVar22) break;
            piVar5 = (internal_abi_MapType *)psVar25->str;
            if (piVar5 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar5->Type).Hash;
              prVar26 = (runtime_hmap *)psVar25->len;
              local_720 = iVar22;
              local_530 = psVar25;
              if (uVar1 == 0x778cdb8) {
                if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                  s_04 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,s_04,*(string *)prVar26);
                  iVar22 = local_720;
                  uVar24 = local_710;
                  psVar25 = local_530;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                piVar27 = &map_string_interface______Map_type;
                if (piVar5 == &map_string_interface______Map_type) {
                  local_790 = s_04.len;
                  local_5a0 = s_04.str;
                  runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
                  runtime::runtime_mapiterinit(piVar27,prVar26,&local_198);
                  iVar22 = local_790;
                  pcVar23 = local_5a0;
                  while (s_04.len = iVar22, s_04.str = pcVar23, local_198.key != (unsafe_Pointer)0x0
                        ) {
                    piVar6 = *(internal_abi_Type **)local_198.elem;
                    if (piVar6 == (internal_abi_Type *)0x0) {
                      sVar34.len = iVar22;
                      sVar34.str = pcVar23;
                    }
                    else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                      a0_05.len = iVar22;
                      a0_05.str = pcVar23;
                      sVar34 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_05,
                                          **(string **)((int)local_198.elem + 8));
                    }
                    else {
                      sVar34.len = iVar22;
                      sVar34.str = pcVar23;
                    }
                    local_728 = sVar34.len;
                    local_540 = sVar34.str;
                    runtime::runtime_mapiternext(&local_198);
                    iVar22 = local_728;
                    pcVar23 = local_540;
                  }
                  iVar22 = local_720;
                  uVar24 = local_710;
                  psVar25 = local_530;
                }
              }
            }
            psVar25 = psVar25 + 1;
            iVar22 = iVar22 + 1;
          }
        }
      }
      _Var45 = runtime::runtime_stringtoslicebyte(&local_708,s_04);
      bVar11 = encoding/json::encoding_json_Valid(_Var45);
    }
    else {
      bVar11 = false;
    }
  }
  else {
    bVar11 = false;
  }
  if (bVar11 == false) {
    iVar22 = 0;
    pcVar23 = (char *)0x0;
    goto LAB_00e8bd80;
  }
                    /* Unresolved local var: app/internal/router/middleware.PromptJsonStruct *
                       &promptJson@[???]
                       Unresolved local var: error err@[???] */
  local_4f8 = runtime::runtime_newobject
                        (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type);
  if (in_stack_00000020 <= in_stack_00000020 - 1) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(in_stack_00000020 - 1);
  }
  piVar2 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 * 0xe + -0xc];
  psVar15 = (string *)in_stack_00000018[in_stack_00000020 * 0xe + -0xb];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e8b71a:
    s_03 = (string)ZEXT816(0);
  }
  else {
    uVar1 = (piVar2->Type).Hash;
    if (uVar1 == 0x778cdb8) {
      if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8b71a;
      s_03 = *psVar15;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e8b71a;
      psVar25 = (string *)psVar15->str;
      uVar24 = psVar15->len;
      iVar22 = 0;
      s_03 = (string)ZEXT816(0);
      local_710 = uVar24;
      while( true ) {
        if ((int)uVar24 <= iVar22) break;
        piVar5 = (internal_abi_MapType *)psVar25->str;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          prVar26 = (runtime_hmap *)psVar25->len;
          local_720 = iVar22;
          local_530 = psVar25;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              s_03 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_03,*(string *)prVar26);
              iVar22 = local_720;
              uVar24 = local_710;
              psVar25 = local_530;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar5 == &map_string_interface______Map_type) {
              local_798 = s_03.len;
              local_5a8 = s_03.str;
              runtime::runtime_duffzero_0047438b(&local_1f8.startBucket);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar26,&local_198);
              iVar22 = local_798;
              pcVar23 = local_5a8;
              while (s_03.len = iVar22, s_03.str = pcVar23, local_198.key != (unsafe_Pointer)0x0) {
                piVar6 = *(internal_abi_Type **)local_198.elem;
                if (piVar6 == (internal_abi_Type *)0x0) {
                  sVar33.len = iVar22;
                  sVar33.str = pcVar23;
                }
                else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                  a0_04.len = iVar22;
                  a0_04.str = pcVar23;
                  sVar33 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_04,
                                      **(string **)((int)local_198.elem + 8));
                }
                else {
                  sVar33.len = iVar22;
                  sVar33.str = pcVar23;
                }
                local_728 = sVar33.len;
                local_540 = sVar33.str;
                runtime::runtime_mapiternext(&local_198);
                iVar22 = local_728;
                pcVar23 = local_540;
              }
              iVar22 = local_720;
              uVar24 = local_710;
              psVar25 = local_530;
            }
          }
        }
        psVar25 = psVar25 + 1;
        iVar22 = iVar22 + 1;
      }
    }
  }
  _Var45 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_03);
  v_04.data = local_4f8;
  v_04.tab = (interface____itab *)&_app_internal_router_middleware_PromptJsonStruct___Pointer_type;
  eVar31 = encoding/json::encoding_json_Unmarshal(_Var45,v_04);
  if (eVar31.tab == (error_itab *)0x0) {
    iVar22 = (local_4f8->PromptId).len;
    if (iVar22 == 0) {
      iVar22 = 0;
      pcVar23 = (char *)0x0;
    }
    else if ((local_4f8->PromptTemplateParams).array == (uint8 *)0x0) {
      iVar22 = 0;
      pcVar23 = (char *)0x0;
    }
    else {
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateMessage
                       messageTpl@[???]
                       Unresolved local var: string modelTypeTpl@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       toolsParamTpl@[???]
                       Unresolved local var: string version@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateModelParams
                       paramTpl@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.PromptTemplateVarParams
                       varParamTpl@[???] */
      if (in_DIL == '\0') {
        val_03.len = iVar22;
        val_03.str = (local_4f8->PromptId).str;
        pvVar16 = runtime::runtime_convTstring(val_03);
        (**(code **)&in_RBX[0xb].hash)(in_RCX,"user_prompt_id",0xe,&string___String_type,pvVar16);
        sVar42 = runtime::runtime_slicebytetostring
                           ((runtime_tmpBuf *)0x0,(local_4f8->PromptTemplateParams).array,
                            (local_4f8->PromptTemplateParams).len);
        pvVar16 = runtime::runtime_convTstring(sVar42);
        (**(code **)&in_RBX[0xb].hash)
                  (in_RCX,"user_prompt_tpl_param",0x15,&string___String_type,pvVar16);
      }
      runtime::runtime_duffzero_00474390(local_278);
      vVar8.data = in_stack_fffffffffffff6b8;
      vVar8.tab = in_stack_fffffffffffff6b0;
      sVar10.len = in_stack_fffffffffffff6c8;
      sVar10.str = in_stack_fffffffffffff6c0;
      local_3b8 = pvVar18;
      prStack_3b0 = prVar30;
      local_3a8 = pvVar18;
      prStack_3a0 = prVar30;
      local_398 = pvVar18;
      prStack_390 = prVar30;
      pmVar17 = (*((self->promptTemplate).tab)->GetPromptTemplate)
                          ((self->promptTemplate).data,in_RBX,vVar8,sVar10);
      local_638 = local_898;
      pmVar29 = local_888;
      local_7c8 = extraout_RSI_00;
      local_5d8 = extraout_RDI_00;
      runtime::runtime_duffcopy_004746fa(local_248,auStackY_9d0 + 0x80);
      local_3b8 = local_900;
      prStack_3b0 = (runtime_mapextra *)uStack_8f8;
      local_3a8 = (unsafe_Pointer)local_8f0;
      prStack_3a0 = (runtime_mapextra *)psStack_8e8;
      local_398 = (unsafe_Pointer)local_8e0;
      prStack_390 = (runtime_mapextra *)uStack_8d8;
      runtime::runtime_duffcopy_004746fa(local_2e8,local_248);
      local_478 = local_3b8;
      uStack_470 = (uint)prStack_3b0;
      local_468 = local_3a8;
      psStack_460 = (string *)prStack_3a0;
      local_458 = (uint)local_398;
      uStack_450 = prStack_390;
      runtime::runtime_duffcopy_004746fa(local_388,local_2e8);
      local_4d8 = local_478;
      uStack_4d0 = uStack_470;
      local_4c8 = local_468;
      psStack_4c0 = psStack_460;
      local_4b8 = local_458;
      uStack_4b0 = uStack_450;
      if (pmVar29 !=
          (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0) {
        paStack0000000000000160 = self_spill;
        runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
        return local_888;
      }
      if (uStack0000000000000010 == 0) {
        self_spill = local_5d8;
        uStack0000000000000010 = local_7c8;
      }
      if (in_stack_00000080 == 0) {
        in_stack_00000080 = local_368;
      }
      if (in_stack_00000088 == 0) {
        in_stack_00000088 = local_358;
      }
      if (in_stack_000000a8 == 0) {
        in_stack_000000a8 = local_378;
      }
      if (in_stack_00000100 == 0) {
        in_stack_00000100 = local_370;
      }
      if (in_stack_00000108 == 0) {
        in_stack_00000108 = local_360;
      }
      if (in_stack_00000118 == 0) {
        in_stack_00000118 = local_388[0];
      }
      local_7b8 = extraout_RBX_00;
      local_820 = local_890;
      local_5c0 = pmVar17;
      if (in_stack_00000058 ==
          (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *)
          0x0) {
        mVar46 = app_internal_router_middleware___middleware__replaceToolsQueryValue(self);
        in_stack_00000068 = mVar46.~r0.cap;
        in_stack_00000060 = mVar46.~r0.len;
        in_stack_00000058 = mVar46.~r0.array;
        if (mVar46.~r1 != 0) {
          local_528 = github.com/pkg/errors::github_com_pkg_errors_callers();
          pgVar20 = runtime::runtime_newobject
                              (&github.com/pkg/errors::
                                github_com_pkg_errors_fundamental___Struct_type.Type);
          (pgVar20->msg).len = 0x2f;
          (pgVar20->msg).str = "prompt template params miss tools search query ";
          pgVar20->stack = (github_com_pkg_errors_stack *)local_528;
          paStack0000000000000160 = self_spill;
          runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
          return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                 &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab
          ;
        }
      }
      if (local_7b8 == 0) {
        iVar22 = 0;
        pcVar23 = (char *)0x0;
      }
      else {
        uVar24 = (local_7b8 + -1) * 0x20;
        if (*(undefined **)((int)local_5c0 + uVar24 + 8) == &DAT_00000004) {
          if (**(sdword **)((int)local_5c0 + uVar24) == 0x72657375) {
                    /* Unresolved local var: string tmpSplit@[???]
                       Unresolved local var: []string tplArr2@[???]
                       Unresolved local var: string tmpResult@[???]
                       Unresolved local var: []string tplArr@[???] */
            local_800 = *(int *)(uVar24 + 0x18 + (int)local_5c0);
            local_618 = *(char **)(uVar24 + 0x10 + (int)local_5c0);
            s_00.len = local_800;
            s_00.str = local_618;
            sep_01.len = 2;
            sep_01.str = "{{";
            local_710 = uVar24;
            _Var44 = strings::strings_genSplit(s_00,sep_01,0,-1);
            if (_Var44.len == 0) {
              local_7e0 = 0;
              local_5f8 = (char *)0x0;
            }
            else {
              local_7e0 = (_Var44.array)->len;
              local_5f8 = (_Var44.array)->str;
            }
            s_01.len = local_800;
            s_01.str = local_618;
            sep_02.len = 2;
            sep_02.str = "}}";
            _Var44 = strings::strings_genSplit(s_01,sep_02,0,-1);
            psVar15 = _Var44.array;
            if (_Var44.len != 0) {
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: string val@[???] */
              iVar22 = 0;
              val_05 = (string)ZEXT816(0);
              local_848 = _Var44.len;
              while( true ) {
                if (local_848 <= iVar22) break;
                local_748 = iVar22;
                local_530 = psVar15;
                if (iVar22 == local_848 + -1) {
                  val_05 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,val_05,*psVar15);
                }
                else {
                  sep_03.len = 2;
                  sep_03.str = "{{";
                  local_7f0 = val_05.len;
                  local_608 = val_05.str;
                    /* Unresolved local var: []string startArr@[???] */
                  _Var44 = strings::strings_genSplit(*psVar15,sep_03,0,-1);
                  if (_Var44.len == 2) {
                    local_850 = _Var44.len;
                    local_830 = _Var44.cap;
                    local_648 = _Var44.array;
                    puVar19 = runtime::runtime_mapassign_faststr
                                        (&map_string_bool___Map_type,(runtime_hmap *)local_3e8,
                                         _Var44.array[1]);
                    *puVar19 = 1;
                    piVar4 = (int *)local_648[1].str;
                    if (((local_648[1].len == 9) && (*piVar4 == 0x747865746e6f6323)) &&
                       ((char)piVar4[1] == '#')) {
                      local_648[1].len = 0xd;
                      local_648[1].str = "{{#context#}}";
                    }
                    else {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: string realVal@[???] */
                      mVar47 = runtime::runtime_mapaccess2_faststr
                                         (&map_string_string___Map_type,(runtime_hmap *)local_5e0,
                                          local_648[1]);
                      if (mVar47.~r1 == false) {
                        local_538 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
                        (*local_538)[0].tab = (interface____itab *)&string___String_type;
                        (*local_538)[0].data = &gostr_prompt_template_params_miss;
                        val_06.len = *(int *)((int)&(local_5c0->~r2).RepetitionPenalty + local_710);
                        val_06.str = *(char **)((int)&(local_5c0->~r2).MaxTokens + local_710);
                        pvVar18 = runtime::runtime_convTstring(val_06);
                        (*local_538)[1].tab = (interface____itab *)&string___String_type;
                        (*local_538)[1].data = pvVar18;
                        c_01.data = in_RCX;
                        c_01.tab = in_RBX;
                        args_01.len = 2;
                        args_01.array = (interface___ *)local_538;
                        args_01.cap = 2;
                        app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_01);
                        local_528 = github.com/pkg/errors::github_com_pkg_errors_callers();
                        pgVar20 = runtime::runtime_newobject
                                            (&github.com/pkg/errors::
                                              github_com_pkg_errors_fundamental___Struct_type.Type);
                        (pgVar20->msg).len = 0x1b;
                        (pgVar20->msg).str = "prompt template params miss";
                        pgVar20->stack = (github_com_pkg_errors_stack *)local_528;
                        paStack0000000000000160 = self_spill;
                        runtime::runtime_duffcopy_0047461a
                                  (&uStack0000000000000168,&uStack0000000000000010);
                        return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_
                                *)&github.com/pkg/errors::
                                   _github_com_pkg_errors_fundamental__implements__error__itab;
                      }
                      pcVar23 = *(char **)mVar47.~r0;
                      local_648[1].len = *(int *)((int)mVar47.~r0 + 8);
                      local_648[1].str = pcVar23;
                    }
                    elems.len = local_850;
                    elems.array = local_648;
                    elems.cap = local_830;
                    sVar42 = strings::strings_Join(elems,(string)ZEXT816(0));
                    a0_03.len = local_7f0;
                    a0_03.str = local_608;
                    val_05 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_03,sVar42);
                  }
                  else {
                    val_05.len = local_7f0;
                    val_05.str = local_608;
                  }
                }
                psVar15 = local_530 + 1;
                iVar22 = local_748 + 1;
              }
              local_710 = in_stack_00000020;
              pvVar18 = runtime::runtime_convTstring(val_05);
              if (in_stack_00000020 <= local_710 - 1) {
                    /* WARNING: Subroutine does not return */
                runtime::runtime_panicIndex(local_710 - 1);
              }
              in_stack_00000018[local_710 * 0xe + -0xc] = &string___String_type;
              in_stack_00000018[local_710 * 0xe + -0xb] = pvVar18;
            }
            iVar22 = local_7e0;
            pcVar23 = local_5f8;
          }
          else {
            iVar22 = 0;
            pcVar23 = (char *)0x0;
          }
        }
        else {
          iVar22 = 0;
          pcVar23 = (char *)0x0;
        }
      }
      if (in_DIL == '\0') {
        val_04.len = local_820;
        val_04.str = local_638;
        local_718 = iVar22;
        local_510 = pcVar23;
        pvVar18 = runtime::runtime_convTstring(val_04);
        (**(code **)&in_RBX[0xb].hash)
                  (in_RCX,"user_prompt_id_version",0x16,&string___String_type,pvVar18);
        local_710 = uStack_4d0;
        psVar15 = local_4d8;
        uVar24 = uStack_4d0;
        for (iVar22 = 0; iVar22 < (int)uVar24; iVar22 = iVar22 + 1) {
          if ((int *)psVar15->str != (int *)0x0) {
            if (*(int *)psVar15->str == 0) {
              a0_02.len = 0x14;
              a0_02.str = "is_risk_control_pre_";
              local_720 = iVar22;
              local_530 = psVar15;
              sVar42 = runtime::runtime_concatstring2
                                 ((runtime_tmpBuf *)0x0,a0_02,*(string *)&psVar15->len);
              (**(code **)&in_RBX[0xb].hash)
                        (in_RCX,sVar42.str,sVar42.len,&bool___Bool_type,runtime_staticuint64s);
              iVar22 = local_720;
              psVar15 = local_530;
              uVar24 = local_710;
            }
          }
          psVar15 = (string *)&psVar15[1].len;
        }
        iVar22 = local_718;
        pcVar23 = local_510;
      }
    }
  }
  else {
    iVar22 = 0;
    pcVar23 = (char *)0x0;
  }
LAB_00e8bd80:
  if (((local_7d0 == 6) && (*local_5e8 == 0x74737973)) && ((short)local_5e8[1] == 0x6d65)) {
    iVar22 = local_7d8;
    pcVar23 = local_5f0;
  }
  else if (local_7d0 == 4) {
    if (*local_5e8 != 0x72657375) {
      iVar22 = 0;
      pcVar23 = (char *)0x0;
    }
  }
  else {
    iVar22 = 0;
    pcVar23 = (char *)0x0;
  }
  s_02.len = iVar22;
  s_02.str = pcVar23;
  val = runtime::runtime_countrunes(s_02);
  pvVar18 = runtime::runtime_convT64(val);
  (**(code **)&in_RBX[0xb].hash)(in_RCX,"prompt_prefix_tokens",0x14,&int___Int_type,pvVar18);
                    /* Unresolved local var: string key@[???] */
  runtime::runtime_duffzero_0047438b(local_218);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,(runtime_hmap *)local_5e0,&local_1f8);
  while (local_1f8.key != (string *)0x0) {
    local_5b0 = *(char **)local_1f8.key;
    local_7a0 = *(int *)((int)local_1f8.key + 8);
                    /* Unresolved local var: bool ok@[???] */
    mVar47 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_3e8,
                        *(string *)local_1f8.key);
    if (mVar47.~r1 == false) {
      a1.len = local_7a0;
      a1.str = local_5b0;
      a0_00.len = 0x14;
      a0_00.str = "is_risk_control_pre_";
      sVar42 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_00,a1);
      (**(code **)&in_RBX[0xb].hash)
                (in_RCX,sVar42.str,sVar42.len,&bool___Bool_type,runtime_staticuint64s);
    }
    runtime::runtime_mapiternext(&local_1f8);
  }
                    /* Unresolved local var: string key@[???] */
  runtime::runtime_duffzero_0047438b(local_218);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,(runtime_hmap *)local_5e0,&local_1f8);
  while (local_1f8.key != (string *)0x0) {
    local_5b8 = *(char **)local_1f8.key;
    local_7a8 = *(int *)((int)local_1f8.key + 8);
                    /* Unresolved local var: bool ok@[???] */
    mVar47 = runtime::runtime_mapaccess2_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_418,
                        *(string *)local_1f8.key);
    if (mVar47.~r1 == false) {
      a1_00.len = local_7a8;
      a1_00.str = local_5b8;
      a0_01.len = 0x1b;
      a0_01.str = "is_system_risk_control_pre_";
      sVar42 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_01,a1_00);
      (**(code **)&in_RBX[0xb].hash)
                (in_RCX,sVar42.str,sVar42.len,&bool___Bool_type,runtime_staticuint64s);
    }
    runtime::runtime_mapiternext(&local_1f8);
  }
  paStack0000000000000160 = self_spill;
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
  return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
}

