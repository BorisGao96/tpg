// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByRetrieval  (FUNC-0xe8f760, entry 0xe8f760)


/* WARNING: Removing unreachable block (ram,0x00e90d0b) */
/* WARNING: Removing unreachable block (ram,0x00e912e4) */
/* WARNING: Removing unreachable block (ram,0x00e91880) */
/* WARNING: Removing unreachable block (ram,0x00e90cba) */
/* WARNING: Removing unreachable block (ram,0x00e8fd28) */
/* WARNING: Removing unreachable block (ram,0x00e8ff27) */
/* WARNING: Removing unreachable block (ram,0x00e901b8) */
/* WARNING: Removing unreachable block (ram,0x00e90027) */
/* WARNING: Removing unreachable block (ram,0x00e8fe27) */
/* WARNING: Removing unreachable block (ram,0x00e8fb04) */
/* WARNING: Removing unreachable block (ram,0x00e902b1) */
/* WARNING: Removing unreachable block (ram,0x00e90f40) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByRetrieval(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param,
   app/internal/web/service/chat_service.CompletionsParam ~r0, error ~r1, error ~r1, int ~r2, int
   ~r2)
   Golang function info: {@address 021f5878 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_retrieval.go:93
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).updateParamByRetrieval(???, struct? {???, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   updateParamByRetrieval(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *
app/internal/router/middleware::app_internal_router_middleware___middleware__updateParamByRetrieval
          (app_internal_router_middleware_middleware *self)

{
  uint32 uVar1;
  sdword *psVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  internal_abi_Type *piVar6;
  string s;
  string sVar7;
  string ky;
  string ky_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  char cVar9;
  uint32 uVar11;
  bool bVar10;
  undefined8 *puVar12;
  errors_errorString *peVar13;
  int extraout_RAX;
  int *piVar14;
  int extraout_RAX_00;
  int iVar15;
  int iVar16;
  uint uVar17;
  unsafe_Pointer pvVar18;
  void *in_RCX;
  char *pcVar19;
  uint uVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  int iVar21;
  char *pcVar22;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar23;
  runtime_hmap *prVar24;
  internal_abi_MapType *piVar25;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar26;
  runtime_mapextra *prVar27;
  string sVar28;
  string val;
  string format;
  string val_00;
  string val_01;
  string format_00;
  string a0;
  string sVar29;
  string s_00;
  string sVar30;
  string s_01;
  string sVar31;
  string s_02;
  string sVar32;
  string s_03;
  string sVar33;
  string sVar34;
  string sVar35;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var36;
  string a1;
  string substr;
  string ky_01;
  string substr_00;
  string old;
  string substr_01;
  string old_00;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  string a0_04;
  string a0_05;
  string a0_06;
  __any a;
  __any a_00;
  string new;
  string new_00;
  app_internal_router_middleware_middleware *self_spill;
  undefined8 uStack0000000000000010;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  *in_stack_00000018;
  uint in_stack_00000020;
  uint in_stack_00000028;
  undefined8 *in_stack_00000058;
  char *in_stack_00000060;
  undefined1 uStack0000000000000138;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_
  *pmStack0000000000000160;
  undefined1 uStack0000000000000168;
  undefined1 auStackY_e48 [128];
  string in_stack_fffffffffffff238;
  string in_stack_fffffffffffff248;
  undefined1 local_d48 [390];
  char local_bc2;
  undefined1 local_bc1;
  undefined8 local_bc0;
  int local_bb8;
  int local_bb0;
  int local_ba8;
  int local_ba0;
  int local_b98;
  int local_b90;
  int local_b88;
  int local_b80;
  int local_b78;
  int local_b70;
  int local_b68;
  int local_b60;
  int local_b58;
  int local_b50;
  int local_b48;
  int local_b40;
  int local_b38;
  int local_b30;
  int local_b28;
  int local_b20;
  uint local_b18;
  uint local_b10;
  char *local_b08;
  char *local_b00;
  char *local_af8;
  char *local_af0;
  char *local_ae8;
  char *local_ae0;
  char *local_ad8;
  char *local_ad0;
  uint8 *local_ac8;
  char *local_ac0;
  undefined8 *local_ab8;
  char *local_ab0;
  runtime_hmap *local_aa8;
  char *local_aa0;
  char *local_a98;
  char *local_a90;
  char *local_a88;
  char *local_a80;
  char *local_a78;
  char *local_a70;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_a68;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_a60;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_a58;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_a50;
  runtime_mapextra *prStack_a48;
  code *local_a40;
  app_internal_router_middleware_middleware **ppaStack_a38;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_a30;
  runtime_mapextra *prStack_a28;
  int *local_a20;
  int iStack_a18;
  undefined8 local_a10;
  undefined8 uStack_a08;
  undefined8 local_a00;
  undefined8 uStack_9f8;
  undefined1 local_9f0 [12];
  uint32 uStack_9e4;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_9e0;
  runtime_mapextra *prStack_9d8;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_9d0;
  runtime_mapextra *prStack_9c8;
  runtime_hiter local_9c0;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ local_960;
  undefined1 local_750 [320];
  undefined1 local_610 [336];
  char *local_4c0;
  int local_4b8;
  undefined1 local_410 [152];
  runtime_hmap *local_378;
  undefined1 local_210 [512];
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_10;
  
  pmVar26 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  prVar27 = (runtime_mapextra *)0x0;
                    /* Unresolved local var: int retrievalCnt@[???]
                       Unresolved local var: int retrievalIndex@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.RetrievalStruct
                       * retrievalCfg@[???]
                       Unresolved local var: int rstLen@[???]
                       Unresolved local var: bool isHasContext@[???]
                       Unresolved local var: string query@[???]
                       Unresolved local var: string searchRst@[???]
                       Unresolved local var: string retrievalPromptTpl@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_d48 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_bc1 = 0;
  pmStack0000000000000160 = pmVar26;
  _uStack0000000000000168 = prVar27;
  local_10 = pmVar26;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  local_bc0 = 0;
  local_a40 = app_internal_router_middleware___middleware__updateParamByRetrieval_func1;
  ppaStack_a38 = &self_spill;
  local_10 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
             &local_a40;
  local_bc1 = 1;
  local_a50 = pmVar26;
  prStack_a48 = prVar27;
  if (in_stack_00000060 == (char *)0x0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_bc0 = 0;
    local_bc1 = 0;
    local_a50 = pmVar26;
    prStack_a48 = prVar27;
    (**(code **)local_10)();
    return local_a50;
  }
  iVar21 = 0;
  pcVar22 = (char *)0xffffffffffffffff;
  puVar12 = in_stack_00000058;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       val@[???] */
  for (pcVar19 = (char *)0x0; (int)pcVar19 < (int)in_stack_00000060; pcVar19 = pcVar19 + 1) {
    local_a20 = (int *)*puVar12;
    iStack_a18 = puVar12[1];
    local_a10 = puVar12[2];
    uStack_a08 = puVar12[3];
    local_a00 = puVar12[4];
    uStack_9f8 = puVar12[5];
    if (((iStack_a18 == 9) && (*local_a20 == 0x6176656972746572)) && ((char)local_a20[1] == 'l')) {
      iVar21 = iVar21 + 1;
      pcVar22 = pcVar19;
    }
    puVar12 = puVar12 + 6;
  }
  if (iVar21 == 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_bc0 = 0;
    local_bc1 = 0;
    local_a50 = pmVar26;
    prStack_a48 = prVar27;
    (**(code **)local_10)();
    return local_a50;
  }
  if (1 < iVar21) {
    puVar12 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x2786);
    local_b88 = puVar12[1];
    local_ad8 = (char *)*puVar12;
    peVar13 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar13->s).len = local_b88;
    (peVar13->s).str = local_ad8;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_a50 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    local_bc0 = 0x2786;
    local_bc1 = 0;
    prStack_a48 = (runtime_mapextra *)peVar13;
    (**(code **)local_10)();
    return local_a50;
  }
  if (in_stack_00000060 <= pcVar22) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(pcVar22);
  }
  local_ab8 = (undefined8 *)in_stack_00000058[(int)pcVar22 * 6 + 4];
  iVar21 = local_ab8[1];
  psVar2 = (sdword *)*local_ab8;
  if ((((iVar21 != 6) || (*psVar2 != 0x61776c61)) || ((short)psVar2[1] != 0x7379)) && (iVar21 != 0))
  {
    if ((iVar21 == 4) && (*psVar2 == 0x656e6f6e)) {
      pmStack0000000000000160 =
           (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
           self_spill;
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      local_bc0 = 0;
      local_bc1 = 0;
      local_a50 = pmVar26;
      prStack_a48 = prVar27;
      (**(code **)local_10)();
      return local_a50;
    }
    puVar12 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x2785);
    local_b90 = puVar12[1];
    local_ae0 = (char *)*puVar12;
    peVar13 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar13->s).len = local_b90;
    (peVar13->s).str = local_ae0;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_a50 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    local_bc0 = 0x2785;
    local_bc1 = 0;
    prStack_a48 = (runtime_mapextra *)peVar13;
    (**(code **)local_10)();
    return local_a50;
  }
  if (local_ab8[0xc] == 0) {
    puVar12 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x2779);
    local_b98 = puVar12[1];
    local_ae8 = (char *)*puVar12;
    peVar13 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar13->s).len = local_b98;
    (peVar13->s).str = local_ae8;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_a50 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    local_bc0 = 0x2779;
    local_bc1 = 0;
    prStack_a48 = (runtime_mapextra *)peVar13;
    (**(code **)local_10)();
    return local_a50;
  }
  if (local_ab8[6] == 0) {
    local_ab8[6] = 3;
  }
  if (0x14 < (uint)local_ab8[6]) {
    puVar12 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x2787);
    local_ba0 = puVar12[1];
    local_af0 = (char *)*puVar12;
    peVar13 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar13->s).len = local_ba0;
    (peVar13->s).str = local_af0;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_a50 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    local_bc0 = 0x2787;
    local_bc1 = 0;
    prStack_a48 = (runtime_mapextra *)peVar13;
    (**(code **)local_10)();
    return local_a50;
  }
  if (((double)local_ab8[7] < 0.0) || (1.0 < (double)local_ab8[7])) {
    puVar12 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x2778);
    local_ba8 = puVar12[1];
    local_af8 = (char *)*puVar12;
    peVar13 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar13->s).len = local_ba8;
    (peVar13->s).str = local_af8;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_a50 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    local_bc0 = 0x2778;
    local_bc1 = 0;
    prStack_a48 = (runtime_mapextra *)peVar13;
    (**(code **)local_10)();
    return local_a50;
  }
  if (((double)local_ab8[8] < 0.0) || (1.0 < (double)local_ab8[8])) {
    puVar12 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x27a9);
    local_bb0 = puVar12[1];
    local_b00 = (char *)*puVar12;
    peVar13 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar13->s).len = local_bb0;
    (peVar13->s).str = local_b00;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_a50 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    local_bc0 = 0x27a9;
    local_bc1 = 0;
    prStack_a48 = (runtime_mapextra *)peVar13;
    (**(code **)local_10)();
    return local_a50;
  }
  iVar21 = local_ab8[10];
  if (((iVar21 != 0) &&
      (((piVar14 = (int *)local_ab8[9], iVar21 != 6 || ((sdword)*piVar14 != 0x6d726f6e)) ||
       (*(short *)((int)piVar14 + 4) != 0x6c61)))) &&
     (((iVar21 != 9 || (*piVar14 != 0x6e65767265746e69)) || ((char)piVar14[1] != 'e')))) {
    puVar12 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x27aa);
    local_bb8 = puVar12[1];
    local_b08 = (char *)*puVar12;
    peVar13 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar13->s).len = local_bb8;
    (peVar13->s).str = local_b08;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_a50 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    local_bc0 = 0x27aa;
    local_bc1 = 0;
    prStack_a48 = (runtime_mapextra *)peVar13;
    (**(code **)local_10)();
    return local_a50;
  }
  sVar34.len = local_ab8[5];
  sVar34.str = pcVar22;
  if (local_ab8[5] == 0) {
    if (in_stack_00000020 == 0) {
      sVar34.len = 0;
      local_ab0 = (char *)0x0;
    }
    else if (in_stack_00000018[in_stack_00000020 - 1].Role.len == 4) {
      if (*(sdword *)in_stack_00000018[in_stack_00000020 - 1].Role.str == 0x72657375) {
        piVar3 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 - 1].Content.tab;
        puVar12 = in_stack_00000018[in_stack_00000020 - 1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e8fc96:
          sVar34.len = 0;
          local_ab0 = (char *)0x0;
        }
        else {
          uVar1 = (piVar3->Type).Hash;
          if (uVar1 == 0x778cdb8) {
            if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e8fc96;
            sVar34.len = puVar12[1];
            local_ab0 = (char *)*puVar12;
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e8fc96;
            paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                       *)*puVar12;
            uVar17 = puVar12[1];
            uVar20 = 0;
            sVar34 = (string)ZEXT816(0);
            local_b10 = uVar17;
            while( true ) {
              local_ab0 = sVar34.str;
              if ((int)uVar17 <= (int)uVar20) break;
              piVar5 = (internal_abi_MapType *)(paVar23->Role).str;
              if (piVar5 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar5->Type).Hash;
                prVar24 = (runtime_hmap *)(paVar23->Role).len;
                local_b18 = uVar20;
                local_a58 = paVar23;
                if (uVar1 == 0x778cdb8) {
                  if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                    sVar34 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,sVar34,*(string *)prVar24);
                    uVar20 = local_b18;
                    uVar17 = local_b10;
                    paVar23 = local_a58;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  piVar25 = &map_string_interface______Map_type;
                  if (piVar5 == &map_string_interface______Map_type) {
                    local_b38 = sVar34.len;
                    local_a78 = local_ab0;
                    runtime::runtime_duffzero_0047438b(&local_9e0);
                    runtime::runtime_mapiterinit(piVar25,prVar24,&local_9c0);
                    iVar21 = local_b38;
                    pcVar19 = local_a78;
                    while (sVar34.len = iVar21, sVar34.str = pcVar19,
                          local_9c0.key != (unsafe_Pointer)0x0) {
                      piVar6 = *(internal_abi_Type **)local_9c0.elem;
                      if (piVar6 == (internal_abi_Type *)0x0) {
                        sVar35.len = iVar21;
                        sVar35.str = pcVar19;
                      }
                      else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                        a0_06.len = iVar21;
                        a0_06.str = pcVar19;
                        sVar35 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0_06,
                                            **(string **)((int)local_9c0.elem + 8));
                      }
                      else {
                        sVar35.len = iVar21;
                        sVar35.str = pcVar19;
                      }
                      local_b20 = sVar35.len;
                      local_a70 = sVar35.str;
                      runtime::runtime_mapiternext(&local_9c0);
                      iVar21 = local_b20;
                      pcVar19 = local_a70;
                    }
                    uVar20 = local_b18;
                    uVar17 = local_b10;
                    paVar23 = local_a58;
                  }
                }
              }
              paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                         *)&paVar23->Content;
              uVar20 = uVar20 + 1;
            }
          }
        }
      }
      else {
        sVar34.len = 0;
        local_ab0 = (char *)0x0;
      }
    }
    else {
      sVar34.len = 0;
      local_ab0 = (char *)0x0;
    }
  }
  else {
    local_ab0 = (char *)local_ab8[4];
  }
  local_b68 = sVar34.len;
  if (local_b68 == 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_bc0 = 0;
    local_bc1 = 0;
    local_a50 = pmVar26;
    prStack_a48 = prVar27;
    (**(code **)local_10)();
    return local_a50;
  }
  if ((uStack0000000000000010 < 6) ||
     (cVar9 = runtime::runtime_memequal(self_spill,"360GPT",6), cVar9 == '\0')) {
    s.len = uStack0000000000000010;
    s.str = (char *)self_spill;
    substr.len = 6;
    substr.str = "360gpt";
    iVar15 = strings::strings_Index(s,substr);
    bVar10 = -1 < iVar15;
  }
  else {
    bVar10 = true;
  }
  if (bVar10) {
    sVar7.len = uStack0000000000000010;
    sVar7.str = (char *)self_spill;
                    /* Unresolved local var: string realModel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
    vVar8.data = in_RCX;
    vVar8.tab = in_RBX;
    app_internal_router_middleware___middleware__getModelRedirect(self,vVar8,sVar7);
    runtime::runtime_duffzero_0047433d(local_750);
    (*((self->admManageApi).tab)->GetModelConfig)
              ((self->admManageApi).data,in_RBX,
               (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffff238,
               in_stack_fffffffffffff248);
    runtime::runtime_duffcopy_00474628(local_750,auStackY_e48 + 0x80);
    runtime::runtime_duffcopy_00474628(&local_960.~r0.StreamOptions,local_750);
  }
  else {
                    /* Unresolved local var: map[string]int modelPromptTokensMap@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    local_9f0._0_8_ = pmVar26;
    unique0x10002af6 = prVar27;
    local_9e0 = pmVar26;
    prStack_9d8 = prVar27;
    local_9d0 = pmVar26;
    prStack_9c8 = prVar27;
    runtime::runtime_duffzero_00474362(&local_9c0.overflow);
    local_9e0 = &local_960;
    uVar11 = runtime::runtime_fastrand();
    uStack_9e4 = uVar11;
    runtime::runtime_duffzero_004742f8(local_210);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_210,auStackY_e48 + 0x80);
    runtime::runtime_duffcopy_00474580(local_410,local_210);
    if (extraout_RAX == 0) {
      ky_01.len = 0xd;
      ky_01.str = "prompt_tokens";
                    /* Unresolved local var: map[string]map[string]int openaiModelConfig@[???] */
      puVar12 = runtime::runtime_mapaccess1_faststr
                          (&map_string_map_string_int___Map_type,local_378,ky_01);
      local_aa8 = (runtime_hmap *)*puVar12;
    }
    else {
      local_aa8 = (runtime_hmap *)local_9f0;
    }
    ky.len = uStack0000000000000010;
    ky.str = (char *)self_spill;
    piVar14 = runtime::runtime_mapaccess1_faststr(&map_string_int___Map_type,local_aa8,ky);
    if (0 < *piVar14) {
      ky_00.len = uStack0000000000000010;
      ky_00.str = (char *)self_spill;
      runtime::runtime_mapaccess1_faststr(&map_string_int___Map_type,local_aa8,ky_00);
    }
  }
  sVar28 = app_internal_router_middleware___middleware__getRetrievalResult(self);
  local_b78 = sVar28.len;
  local_ac8 = sVar28.str;
  if (local_b78 == 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_bc0 = 0;
    local_bc1 = 0;
    local_a50 = pmVar26;
    prStack_a48 = prVar27;
    (**(code **)local_10)();
    return local_a50;
  }
  ctx.data = in_RCX;
  ctx.tab = (runtime_itab *)in_RBX;
  bVar10 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar10) {
    (*in_RBX->Set)(in_RCX,in_stack_fffffffffffff238,(interface___)in_stack_fffffffffffff248);
  }
  c.data = in_RCX;
  c.tab = (runtime_itab *)in_RBX;
  sVar28 = app/internal/pkg/intid::app_internal_pkg_intid_RetrievalWhiteAnswer(c);
  if (sVar28.len != 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill
    ;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    local_bc0 = 0;
    local_bc1 = 0;
    local_a50 = pmVar26;
    prStack_a48 = prVar27;
    (**(code **)local_10)();
    return local_a50;
  }
  if (in_stack_00000020 == 0) {
    local_bc2 = false;
  }
  else if ((in_stack_00000018->Role).len == 6) {
    psVar2 = (sdword *)(in_stack_00000018->Role).str;
    if (*psVar2 == 0x74737973) {
      if ((short)psVar2[1] == 0x6d65) {
        piVar3 = (internal_abi_SliceType *)(in_stack_00000018->Content).tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e90836:
          s_03 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (piVar3->Type).Hash;
          psVar4 = (in_stack_00000018->Content).data;
          if (uVar1 == 0x778cdb8) {
            if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e90836;
            s_03 = *psVar4;
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e90836;
            paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                       *)psVar4->str;
            uVar17 = psVar4->len;
            uVar20 = 0;
            s_03 = (string)ZEXT816(0);
            local_b10 = uVar17;
            while( true ) {
              if ((int)uVar17 <= (int)uVar20) break;
              piVar5 = (internal_abi_MapType *)(paVar23->Role).str;
              if (piVar5 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar5->Type).Hash;
                prVar24 = (runtime_hmap *)(paVar23->Role).len;
                local_b18 = uVar20;
                local_a58 = paVar23;
                if (uVar1 == 0x778cdb8) {
                  if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                    s_03 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,s_03,*(string *)prVar24);
                    uVar20 = local_b18;
                    uVar17 = local_b10;
                    paVar23 = local_a58;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  if (piVar5 == &map_string_interface______Map_type) {
                    local_b40 = s_03.len;
                    local_a80 = s_03.str;
                    runtime::runtime_duffzero_0047438b(&local_9e0);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar24,&local_9c0);
                    iVar21 = local_b40;
                    pcVar19 = local_a80;
                    while (s_03.len = iVar21, s_03.str = pcVar19,
                          local_9c0.key != (unsafe_Pointer)0x0) {
                      piVar6 = *(internal_abi_Type **)local_9c0.elem;
                      if (piVar6 == (internal_abi_Type *)0x0) {
                        sVar33.len = iVar21;
                        sVar33.str = pcVar19;
                      }
                      else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                        a0_05.len = iVar21;
                        a0_05.str = pcVar19;
                        sVar33 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0_05,
                                            **(string **)((int)local_9c0.elem + 8));
                      }
                      else {
                        sVar33.len = iVar21;
                        sVar33.str = pcVar19;
                      }
                      local_b20 = sVar33.len;
                      local_a70 = sVar33.str;
                      runtime::runtime_mapiternext(&local_9c0);
                      iVar21 = local_b20;
                      pcVar19 = local_a70;
                    }
                    uVar20 = local_b18;
                    uVar17 = local_b10;
                    paVar23 = local_a58;
                  }
                }
              }
              paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                         *)&paVar23->Content;
              uVar20 = uVar20 + 1;
            }
          }
        }
        substr_01.len = 0xd;
        substr_01.str = "{{#context#}}";
        uVar17 = strings::strings_Index(s_03,substr_01);
        bVar10 = (int)uVar17 < 0;
        if (!bVar10) {
          if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex();
          }
          piVar3 = (internal_abi_SliceType *)(in_stack_00000018->Content).tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          local_b10 = uVar17;
          if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e91809:
            s_02 = (string)ZEXT816(0);
          }
          else {
            uVar1 = (piVar3->Type).Hash;
            psVar4 = (in_stack_00000018->Content).data;
            if (uVar1 == 0x778cdb8) {
              if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e91809;
              s_02 = *psVar4;
            }
            else {
              if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
              goto LAB_00e91809;
              paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                         *)psVar4->str;
              uVar17 = psVar4->len;
              iVar21 = 0;
              s_02 = (string)ZEXT816(0);
              local_b18 = uVar17;
              while( true ) {
                if ((int)uVar17 <= iVar21) break;
                piVar5 = (internal_abi_MapType *)(paVar23->Role).str;
                if (piVar5 != (internal_abi_MapType *)0x0) {
                  uVar1 = (piVar5->Type).Hash;
                  prVar24 = (runtime_hmap *)(paVar23->Role).len;
                  local_b20 = iVar21;
                  local_a58 = paVar23;
                  if (uVar1 == 0x778cdb8) {
                    if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                      s_02 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,s_02,*(string *)prVar24);
                      iVar21 = local_b20;
                      uVar17 = local_b18;
                      paVar23 = local_a58;
                    }
                  }
                  else if (uVar1 == 0x38a195a4) {
                    piVar25 = &map_string_interface______Map_type;
                    if (piVar5 == &map_string_interface______Map_type) {
                      local_b48 = s_02.len;
                      local_a88 = s_02.str;
                      runtime::runtime_duffzero_0047438b(&local_9e0);
                      runtime::runtime_mapiterinit(piVar25,prVar24,&local_9c0);
                      iVar21 = local_b48;
                      pcVar19 = local_a88;
                      while (s_02.len = iVar21, s_02.str = pcVar19,
                            local_9c0.key != (unsafe_Pointer)0x0) {
                        piVar6 = *(internal_abi_Type **)local_9c0.elem;
                        if (piVar6 == (internal_abi_Type *)0x0) {
                          sVar32.len = iVar21;
                          sVar32.str = pcVar19;
                        }
                        else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                          a0_04.len = iVar21;
                          a0_04.str = pcVar19;
                          sVar32 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_04,
                                              **(string **)((int)local_9c0.elem + 8));
                        }
                        else {
                          sVar32.len = iVar21;
                          sVar32.str = pcVar19;
                        }
                        local_b28 = sVar32.len;
                        local_a70 = sVar32.str;
                        runtime::runtime_mapiternext(&local_9c0);
                        iVar21 = local_b28;
                        pcVar19 = local_a70;
                      }
                      iVar21 = local_b20;
                      uVar17 = local_b18;
                      paVar23 = local_a58;
                    }
                  }
                }
                paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                           *)&paVar23->Content;
                iVar21 = iVar21 + 1;
              }
            }
          }
          old_00.len = 0xd;
          old_00.str = "{{#context#}}";
          new_00.len = local_b78;
          new_00.str = (char *)local_ac8;
          sVar34 = strings::strings_Replace(s_02,old_00,new_00,-1);
          pvVar18 = runtime::runtime_convTstring(sVar34);
          if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicIndex();
          }
          (in_stack_00000018->Content).tab = (interface____itab *)&string___String_type;
          bVar10 = (int)local_b10 < 0;
          (in_stack_00000018->Content).data = pvVar18;
        }
        local_bc2 = !bVar10;
      }
      else {
        local_bc2 = false;
      }
    }
    else {
      local_bc2 = false;
    }
  }
  else {
    local_bc2 = false;
  }
  if (((in_stack_00000020 != 0) && (in_stack_00000018[in_stack_00000020 - 1].Role.len == 4)) &&
     (*(sdword *)in_stack_00000018[in_stack_00000020 - 1].Role.str == 0x72657375)) {
    piVar3 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 - 1].Content.tab;
    psVar4 = in_stack_00000018[in_stack_00000020 - 1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e90aaa:
      s_01 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar3->Type).Hash;
      if (uVar1 == 0x778cdb8) {
        if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e90aaa;
        s_01 = *psVar4;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e90aaa;
        paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)psVar4->str;
        uVar17 = psVar4->len;
        uVar20 = 0;
        s_01 = (string)ZEXT816(0);
        local_b10 = uVar17;
        while( true ) {
          if ((int)uVar17 <= (int)uVar20) break;
          piVar5 = (internal_abi_MapType *)(paVar23->Role).str;
          if (piVar5 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar5->Type).Hash;
            prVar24 = (runtime_hmap *)(paVar23->Role).len;
            local_b18 = uVar20;
            local_a58 = paVar23;
            if (uVar1 == 0x778cdb8) {
              if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                s_01 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_01,*(string *)prVar24)
                ;
                uVar20 = local_b18;
                uVar17 = local_b10;
                paVar23 = local_a58;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar5 == &map_string_interface______Map_type) {
                local_b50 = s_01.len;
                local_a90 = s_01.str;
                runtime::runtime_duffzero_0047438b(&local_9e0);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar24,&local_9c0)
                ;
                iVar21 = local_b50;
                pcVar19 = local_a90;
                while (s_01.len = iVar21, s_01.str = pcVar19, local_9c0.key != (unsafe_Pointer)0x0)
                {
                  piVar6 = *(internal_abi_Type **)local_9c0.elem;
                  if (piVar6 == (internal_abi_Type *)0x0) {
                    sVar31.len = iVar21;
                    sVar31.str = pcVar19;
                  }
                  else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                    a0_03.len = iVar21;
                    a0_03.str = pcVar19;
                    sVar31 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_03,
                                        **(string **)((int)local_9c0.elem + 8));
                  }
                  else {
                    sVar31.len = iVar21;
                    sVar31.str = pcVar19;
                  }
                  local_b20 = sVar31.len;
                  local_a70 = sVar31.str;
                  runtime::runtime_mapiternext(&local_9c0);
                  iVar21 = local_b20;
                  pcVar19 = local_a70;
                }
                uVar20 = local_b18;
                uVar17 = local_b10;
                paVar23 = local_a58;
              }
            }
          }
          paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                     *)&paVar23->Content;
          uVar20 = uVar20 + 1;
        }
      }
    }
    substr_00.len = 0xd;
    substr_00.str = "{{#context#}}";
    iVar15 = strings::strings_Index(s_01,substr_00);
    if (-1 < iVar15) {
      uVar17 = in_stack_00000020 - 1;
      if (in_stack_00000020 <= uVar17) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex(uVar17);
      }
      local_b18 = in_stack_00000020 * 0x70;
      piVar3 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 - 1].Content.tab;
      psVar4 = in_stack_00000018[in_stack_00000020 - 1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      local_b10 = uVar17;
      if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e9125e:
        s_00 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar3->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e9125e;
          s_00 = *psVar4;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e9125e;
          paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                     *)psVar4->str;
          iVar21 = psVar4->len;
          iVar16 = 0;
          s_00 = (string)ZEXT816(0);
          local_b20 = iVar21;
          while( true ) {
            if (iVar21 <= iVar16) break;
            piVar5 = (internal_abi_MapType *)(paVar23->Role).str;
            if (piVar5 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar5->Type).Hash;
              prVar24 = (runtime_hmap *)(paVar23->Role).len;
              local_b28 = iVar16;
              local_a58 = paVar23;
              if (uVar1 == 0x778cdb8) {
                if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                  s_00 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,s_00,*(string *)prVar24);
                  iVar16 = local_b28;
                  iVar21 = local_b20;
                  paVar23 = local_a58;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                piVar25 = &map_string_interface______Map_type;
                if (piVar5 == &map_string_interface______Map_type) {
                  local_b58 = s_00.len;
                  local_a98 = s_00.str;
                  runtime::runtime_duffzero_0047438b(&local_9e0);
                  runtime::runtime_mapiterinit(piVar25,prVar24,&local_9c0);
                  iVar21 = local_b58;
                  pcVar19 = local_a98;
                  while (s_00.len = iVar21, s_00.str = pcVar19, local_9c0.key != (unsafe_Pointer)0x0
                        ) {
                    piVar6 = *(internal_abi_Type **)local_9c0.elem;
                    if (piVar6 == (internal_abi_Type *)0x0) {
                      sVar30.len = iVar21;
                      sVar30.str = pcVar19;
                    }
                    else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                      a0_02.len = iVar21;
                      a0_02.str = pcVar19;
                      sVar30 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_02,
                                          **(string **)((int)local_9c0.elem + 8));
                    }
                    else {
                      sVar30.len = iVar21;
                      sVar30.str = pcVar19;
                    }
                    local_b30 = sVar30.len;
                    local_a70 = sVar30.str;
                    runtime::runtime_mapiternext(&local_9c0);
                    iVar21 = local_b30;
                    pcVar19 = local_a70;
                  }
                  iVar16 = local_b28;
                  iVar21 = local_b20;
                  paVar23 = local_a58;
                }
              }
            }
            paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                       *)&paVar23->Content;
            iVar16 = iVar16 + 1;
          }
        }
      }
      old.len = 0xd;
      old.str = "{{#context#}}";
      new.len = local_b78;
      new.str = (char *)local_ac8;
      sVar34 = strings::strings_Replace(s_00,old,new,-1);
      pvVar18 = runtime::runtime_convTstring(sVar34);
      if (in_stack_00000020 <= local_b10) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex(local_b10);
      }
      *(internal_abi_Type **)((local_b18 - 0x60) + (int)in_stack_00000018) = &string___String_type;
      *(unsafe_Pointer *)((local_b18 - 0x58) + (int)in_stack_00000018) = pvVar18;
      local_bc2 = '\x01';
    }
  }
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_e48 + 0x80);
  runtime::runtime_duffcopy_00474580(local_610,local_210);
  if (extraout_RAX_00 == 0) {
                    /* Unresolved local var: string tplTmp@[???] */
    iVar21 = 0x3a3;
    if (local_4b8 != 0) {
      iVar21 = local_4b8;
    }
    pcVar19 = &DAT_01140fa6;
    if (local_4b8 != 0) {
      pcVar19 = local_4c0;
    }
  }
  else {
    iVar21 = 0x3a3;
    pcVar19 = &DAT_01140fa6;
  }
  if (local_bc2 != '\0') goto LAB_00e90df5;
  local_b70 = iVar21;
  local_ac0 = pcVar19;
  if ((((in_stack_00000020 == 0) || ((in_stack_00000018->Role).len != 6)) ||
      (psVar2 = (sdword *)(in_stack_00000018->Role).str, *psVar2 != 0x74737973)) ||
     ((short)psVar2[1] != 0x6d65)) {
    val.len = local_b78;
    val.str = (char *)local_ac8;
    local_a30 = pmVar26;
    prStack_a28 = prVar27;
                    /* Unresolved local var: string tmp@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messageTmp@[???] */
    prStack_a28 = runtime::runtime_convTstring(val);
    local_a30 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &string___String_type;
    format.len = local_b70;
    format.str = local_ac0;
    a.len = 1;
    a.array = (any *)&local_a30;
    a.cap = 1;
    sVar34 = fmt::fmt_Sprintf(format,a);
    local_b80 = sVar34.len;
    local_ad0 = sVar34.str;
    _Var36 = runtime::runtime_makeslice
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                         .Type,1,1);
    local_a58 = _Var36.array;
    (local_a58->Role).len = 6;
    (local_a58->Role).str = (char *)&DAT_010f2512;
    val_00.len = local_b80;
    val_00.str = local_ad0;
    pvVar18 = runtime::runtime_convTstring(val_00);
    (local_a58->Content).tab = (interface____itab *)&string___String_type;
    (local_a58->Content).data = pvVar18;
    uVar17 = in_stack_00000020 + 1;
    if (uVar17 < 2) {
      uVar20 = 1;
      local_a68 = local_a58;
    }
    else {
      local_b10 = in_stack_00000020;
      local_a60 = in_stack_00000018;
      _Var36 = runtime::runtime_growslice
                         (local_a58,uVar17,1,in_stack_00000020,
                          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                           .Type);
      uVar20 = _Var36.cap;
      uVar17 = _Var36.len;
      local_a68 = _Var36.array;
      in_stack_00000020 = local_b10;
      in_stack_00000018 = local_a60;
    }
    local_b18 = uVar17;
    local_b10 = uVar20;
    runtime::runtime_typedslicecopy
              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                .Type,(char *)((int)&(local_a68->Role).str +
                              (uint)((dword)((int)-(uVar20 - 1) >> 0x3f) & 0x70)),uVar17 - 1,
               in_stack_00000018,in_stack_00000020);
    in_stack_00000018 = local_a68;
    in_stack_00000020 = local_b18;
    in_stack_00000028 = local_b10;
    goto LAB_00e90df5;
  }
                    /* Unresolved local var: string tmp@[???] */
  piVar3 = (internal_abi_SliceType *)(in_stack_00000018->Content).tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e90c1d:
    a0 = (string)ZEXT816(0);
  }
  else {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (in_stack_00000018->Content).data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e90c1d;
      a0 = *psVar4;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e90c1d;
      paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)psVar4->str;
      uVar17 = psVar4->len;
      uVar20 = 0;
      a0 = (string)ZEXT816(0);
      local_b10 = uVar17;
      while( true ) {
        if ((int)uVar17 <= (int)uVar20) break;
        piVar5 = (internal_abi_MapType *)(paVar23->Role).str;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          prVar24 = (runtime_hmap *)(paVar23->Role).len;
          local_b18 = uVar20;
          local_a58 = paVar23;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)prVar24);
              uVar20 = local_b18;
              uVar17 = local_b10;
              paVar23 = local_a58;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            piVar25 = &map_string_interface______Map_type;
            if (piVar5 == &map_string_interface______Map_type) {
              local_b60 = a0.len;
              local_aa0 = a0.str;
              runtime::runtime_duffzero_0047438b(&local_9e0);
              runtime::runtime_mapiterinit(piVar25,prVar24,&local_9c0);
              iVar21 = local_b60;
              pcVar19 = local_aa0;
              while (a0.len = iVar21, a0.str = pcVar19, local_9c0.key != (unsafe_Pointer)0x0) {
                piVar6 = *(internal_abi_Type **)local_9c0.elem;
                if (piVar6 == (internal_abi_Type *)0x0) {
                  sVar29.len = iVar21;
                  sVar29.str = pcVar19;
                }
                else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                  a0_01.len = iVar21;
                  a0_01.str = pcVar19;
                  sVar29 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_01,
                                      **(string **)((int)local_9c0.elem + 8));
                }
                else {
                  sVar29.len = iVar21;
                  sVar29.str = pcVar19;
                }
                local_b20 = sVar29.len;
                local_a70 = sVar29.str;
                runtime::runtime_mapiternext(&local_9c0);
                iVar21 = local_b20;
                pcVar19 = local_a70;
              }
              uVar20 = local_b18;
              uVar17 = local_b10;
              paVar23 = local_a58;
            }
          }
        }
        paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)&paVar23->Content;
        uVar20 = uVar20 + 1;
      }
    }
  }
  local_b60 = a0.len;
  local_aa0 = a0.str;
  val_01.len = local_b78;
  val_01.str = (char *)local_ac8;
  local_a30 = pmVar26;
  prStack_a28 = prVar27;
  prStack_a28 = runtime::runtime_convTstring(val_01);
  local_a30 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
              &string___String_type;
  format_00.len = local_b70;
  format_00.str = local_ac0;
  a_00.len = 1;
  a_00.array = (any *)&local_a30;
  a_00.cap = 1;
  sVar34 = fmt::fmt_Sprintf(format_00,a_00);
  a1.len = 1;
  a1.str = "\n";
  a0_00.len = local_b60;
  a0_00.str = local_aa0;
  sVar34 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,a1,sVar34);
  pvVar18 = runtime::runtime_convTstring(sVar34);
  if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  (in_stack_00000018->Content).tab = (interface____itab *)&string___String_type;
  (in_stack_00000018->Content).data = pvVar18;
LAB_00e90df5:
  pmStack0000000000000160 =
       (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)self_spill;
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
  local_bc0 = 0;
  local_bc1 = 0;
  local_a50 = pmVar26;
  prStack_a48 = prVar27;
  (**(code **)local_10)();
  return local_a50;
}

