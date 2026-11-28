// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch  (FUNC-0xe93500, entry 0xe93500)


/* WARNING: Removing unreachable block (ram,0x00e94825) */
/* WARNING: Removing unreachable block (ram,0x00e9473a) */
/* WARNING: Removing unreachable block (ram,0x00e94d54) */
/* WARNING: Removing unreachable block (ram,0x00e93f53) */
/* WARNING: Removing unreachable block (ram,0x00e93e95) */
/* WARNING: Removing unreachable block (ram,0x00e93e02) */
/* WARNING: Removing unreachable block (ram,0x00e93b3f) */
/* WARNING: Removing unreachable block (ram,0x00e935a2) */
/* WARNING: Removing unreachable block (ram,0x00e93d80) */
/* WARNING: Removing unreachable block (ram,0x00e93e55) */
/* WARNING: Removing unreachable block (ram,0x00e93f00) */
/* WARNING: Removing unreachable block (ram,0x00e95359) */
/* WARNING: Removing unreachable block (ram,0x00e949a2) */
/* WARNING: Removing unreachable block (ram,0x00e946ef) */
/* WARNING: Removing unreachable block (ram,0x00e938e2) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByWebSearch(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param,
   app/internal/web/service/chat_service.CompletionsParam ~r0, error ~r1, error ~r1, int ~r2, int
   ~r2)
   Golang function info: {@address 021f5a70 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:99
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).updateParamByWebSearch(???, struct? {???, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   updateParamByWebSearch(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *
app/internal/router/middleware::app_internal_router_middleware___middleware__updateParamByWebSearch
          (app_internal_router_middleware_middleware *self)

{
  uint32 uVar1;
  internal_abi_SliceType *piVar2;
  int *piVar3;
  sdword *psVar4;
  string *psVar5;
  internal_abi_MapType *piVar6;
  internal_abi_Type *piVar7;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  char cVar8;
  bool bVar9;
  app_internal_web_service_chat_service_CompletionsParam *paVar10;
  undefined8 *puVar11;
  errors_errorString *peVar12;
  struct___F_uintptr__X0__openai_model_entity_WebSearchStruct__X1__string__X2_chan_bool__X3_chan_bool__
  *fn;
  struct___F_uintptr__X0__openai_model_entity_WebSearchStruct__X1____string__X2__middleware_middleware__X3_core_Context__X4_string__X5__chat_service_CompletionsParam__X6_chan_bool__
  *fn_00;
  struct___F_uintptr__X0__chat_service_CompletionsParam__X1__middleware_middleware__X2_core_Context__X3__int__X4_chan_bool__
  *fn_01;
  time_Duration tVar13;
  uint64 uVar14;
  int iVar15;
  uint uVar16;
  unsafe_Pointer pvVar17;
  void *in_RCX;
  char *pcVar18;
  int iVar19;
  uint uVar20;
  int iVar21;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  char *pcVar22;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar23;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_WebSearchStruct
  *paVar24;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ToolStruct *paVar25;
  runtime_hmap *prVar26;
  internal_abi_MapType *piVar27;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar28;
  unsafe_Pointer pvVar29;
  string sVar30;
  string sVar31;
  string val;
  string val_00;
  string format;
  string val_01;
  string val_02;
  string val_03;
  string format_00;
  string a0;
  string sVar32;
  string s;
  string sVar33;
  string s_00;
  string sVar34;
  string s_01;
  string sVar35;
  string s_02;
  string sVar36;
  string sVar37;
  string sVar38;
  time_Time tVar39;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var40;
  string sVar41;
  string a1;
  string a1_00;
  time_Time tVar42;
  string substr;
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
  multireturn_int_bool_ mVar43;
  string a2;
  string new;
  string new_00;
  app_internal_router_middleware_middleware *self_spill;
  undefined1 uStack0000000000000010;
  undefined1 uStack0000000000000138;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_
  *pmStack0000000000000160;
  undefined1 uStack0000000000000168;
  string in_stack_fffffffffffffcd0;
  interface___ in_stack_fffffffffffffce0;
  int local_2b0;
  int local_2a8;
  int local_2a0;
  int local_298;
  int local_290;
  int local_288;
  int local_280;
  int local_278;
  int local_270;
  uint local_268;
  int64 local_260;
  uint64 local_258;
  uint local_250;
  uint16 local_248 [4];
  char *local_240;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_WebSearchStruct
  *local_238;
  char *local_230;
  uint8 *local_228;
  char *local_220;
  char *local_218;
  char *local_210;
  char *local_208;
  char *local_200;
  char *local_1f8;
  char *local_1f0;
  char *local_1e8;
  runtime_hchan *local_1e0;
  runtime_hchan *local_1d8;
  runtime_hchan *local_1d0;
  runtime_hchan *local_1c8;
  char *local_1c0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_1b8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_1b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_1a8;
  time_Location *local_1a0;
  int *local_198;
  __string *local_190;
  int *local_188;
  app_internal_web_service_chat_service_CompletionsParam *local_180;
  string *local_178;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_170;
  errors_errorString *peStack_168;
  code *local_160;
  app_internal_web_service_chat_service_CompletionsParam *paStack_158;
  runtime_scase local_150;
  runtime_hchan *local_140;
  unsafe_Pointer pvStack_138;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_130;
  unsafe_Pointer pvStack_128;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_120;
  unsafe_Pointer pvStack_118;
  int *local_110;
  int iStack_108;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_FunctionStruct
  *local_100;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_WebSearchStruct
  *paStack_f8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_RetrievalStruct
  *local_f0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_BrowserStruct
  *paStack_e8;
  runtime_hiter local_e0;
  int local_80 [14];
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *local_10;
  
  pmVar28 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  pvVar29 = (unsafe_Pointer)0x0;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &param@[???]
                       Unresolved local var: int webSearchCnt@[???]
                       Unresolved local var: int webSearchIndex@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.WebSearchStruct
                       * webSearchCfg@[???]
                       Unresolved local var: chan_bool chConfig@[???]
                       Unresolved local var: chan_bool chIntent@[???]
                       Unresolved local var: chan_bool chIntentSearch@[???]
                       Unresolved local var: chan_bool chSplit@[???]
                       Unresolved local var: string * &action@[???]
                       Unresolved local var: []string * &searchKeywords@[???]
                       Unresolved local var: int * &rstLen@[???]
                       Unresolved local var: time.Weekday dayOfWeek@[???]
                       Unresolved local var: bool isHasContext@[???]
                       Unresolved local var: string query@[???]
                       Unresolved local var: string searchRst@[???]
                       Unresolved local var: string currentTime@[???]
                       Unresolved local var: string[7] weekdays@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_2b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pmStack0000000000000160 = pmVar28;
  _uStack0000000000000168 = pvVar29;
  local_10 = pmVar28;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  local_170 = pmVar28;
  peStack_168 = pvVar29;
  paVar10 = runtime::runtime_newobject
                      (&app/internal/web/service/chat_service::
                        app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  (paVar10->Model).str = (char *)self_spill;
  local_198 = &(paVar10->Model).len;
  local_180 = paVar10;
  runtime::runtime_duffcopy_0047461a(local_198,&uStack0000000000000010);
  local_160 = app_internal_router_middleware___middleware__updateParamByWebSearch_func1;
  local_10 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
             &local_160;
  iVar19 = (paVar10->Tools).len;
  paStack_158 = paVar10;
  if (iVar19 == 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
         (paVar10->Model).str;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
    local_170 = pmVar28;
    peStack_168 = pvVar29;
    (**(code **)local_10)();
    return local_170;
  }
  paVar25 = (paVar10->Tools).array;
  iVar21 = 0;
  pcVar22 = (char *)0xffffffffffffffff;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       val@[???] */
  for (pcVar18 = (char *)0x0; (int)pcVar18 < iVar19; pcVar18 = pcVar18 + 1) {
    local_110 = (int *)(paVar25->Type).str;
    iStack_108 = (paVar25->Type).len;
    local_100 = paVar25->Function;
    paStack_f8 = paVar25->WebSearch;
    local_f0 = paVar25->Retrieval;
    paStack_e8 = paVar25->Browser;
    if (((iStack_108 == 10) && (*local_110 == 0x726165735f626577)) &&
       ((short)local_110[1] == 0x6863)) {
      iVar21 = iVar21 + 1;
      pcVar22 = pcVar18;
    }
    paVar25 = paVar25 + 1;
  }
  if (iVar21 == 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
         (paVar10->Model).str;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
    local_170 = pmVar28;
    peStack_168 = pvVar29;
    (**(code **)local_10)();
    return local_170;
  }
  if (1 < iVar21) {
    puVar11 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x2784);
    iVar19 = puVar11[1];
    local_240 = (char *)*puVar11;
    peVar12 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar12->s).len = iVar19;
    (peVar12->s).str = local_240;
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
         (local_180->Model).str;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
    local_170 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &errors::_errors_errorString__implements__error__itab;
    peStack_168 = peVar12;
    (**(code **)local_10)();
    return local_170;
  }
  if ((char *)(paVar10->Tools).len <= pcVar22) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(pcVar22);
  }
  paVar24 = (paVar10->Tools).array[(int)pcVar22].WebSearch;
  iVar19 = (paVar24->SearchQuery).len;
  local_238 = paVar24;
  if (iVar19 == 0) {
    iVar19 = (paVar10->Messages).len;
    if (iVar19 == 0) {
      sVar37.len = 0;
      sVar37.str = pcVar22;
      local_220 = (char *)0x0;
    }
    else {
      paVar23 = (paVar10->Messages).array;
      if (paVar23[iVar19 + -1].Role.len == 4) {
        if (*(sdword *)paVar23[iVar19 + -1].Role.str == 0x72657375) {
          piVar2 = (internal_abi_SliceType *)paVar23[iVar19 + -1].Content.tab;
          puVar11 = paVar23[iVar19 + -1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e93856:
            sVar37.len = 0;
            sVar37.str = pcVar22;
            local_220 = (char *)0x0;
          }
          else {
            uVar1 = (piVar2->Type).Hash;
            if (uVar1 == 0x778cdb8) {
              if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e93856;
              sVar37.len = puVar11[1];
              sVar37.str = pcVar22;
              local_220 = (char *)*puVar11;
            }
            else {
              if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type))
              goto LAB_00e93856;
              paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                         *)*puVar11;
              uVar16 = puVar11[1];
              uVar20 = 0;
              sVar37 = (string)ZEXT816(0);
              local_250 = uVar16;
              while( true ) {
                local_220 = sVar37.str;
                if ((int)uVar16 <= (int)uVar20) break;
                piVar6 = (internal_abi_MapType *)(paVar23->Role).str;
                if (piVar6 != (internal_abi_MapType *)0x0) {
                  uVar1 = (piVar6->Type).Hash;
                  prVar26 = (runtime_hmap *)(paVar23->Role).len;
                  local_268 = uVar20;
                  local_1a8 = paVar23;
                  if (uVar1 == 0x778cdb8) {
                    if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                      sVar37 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,sVar37,*(string *)prVar26);
                      paVar10 = local_180;
                      uVar20 = local_268;
                      paVar24 = local_238;
                      uVar16 = local_250;
                      paVar23 = local_1a8;
                    }
                  }
                  else if (uVar1 == 0x38a195a4) {
                    piVar27 = &map_string_interface______Map_type;
                    if (piVar6 == &map_string_interface______Map_type) {
                      local_290 = sVar37.len;
                      local_1f0 = local_220;
                      runtime::runtime_duffzero_0047438b(&local_100);
                      runtime::runtime_mapiterinit(piVar27,prVar26,&local_e0);
                      iVar19 = local_290;
                      pcVar18 = local_1f0;
                      while (sVar37.len = iVar19, sVar37.str = pcVar18,
                            local_e0.key != (unsafe_Pointer)0x0) {
                        piVar7 = *(internal_abi_Type **)local_e0.elem;
                        if (piVar7 == (internal_abi_Type *)0x0) {
                          sVar38.len = iVar19;
                          sVar38.str = pcVar18;
                        }
                        else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                          a0_06.len = iVar19;
                          a0_06.str = pcVar18;
                          sVar38 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_06,
                                              **(string **)((int)local_e0.elem + 8));
                        }
                        else {
                          sVar38.len = iVar19;
                          sVar38.str = pcVar18;
                        }
                        local_270 = sVar38.len;
                        local_1c0 = sVar38.str;
                        runtime::runtime_mapiternext(&local_e0);
                        iVar19 = local_270;
                        pcVar18 = local_1c0;
                      }
                      paVar10 = local_180;
                      uVar20 = local_268;
                      paVar24 = local_238;
                      uVar16 = local_250;
                      paVar23 = local_1a8;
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
          sVar37.len = 0;
          sVar37.str = pcVar22;
          local_220 = (char *)0x0;
        }
      }
      else {
        sVar37.len = 0;
        sVar37.str = pcVar22;
        local_220 = (char *)0x0;
      }
    }
    iVar19 = sVar37.len;
  }
  else {
    local_220 = (paVar24->SearchQuery).str;
  }
  if (iVar19 == 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
         (paVar10->Model).str;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
    local_170 = pmVar28;
    peStack_168 = pvVar29;
    (**(code **)local_10)();
    return local_170;
  }
  if ((paVar24->SearchMode).len == 0x1a) {
    cVar8 = runtime::runtime_memequal((paVar24->SearchMode).str,"original_search_prioritize",0x1a);
    if (cVar8 == '\0') {
      paVar10 = local_180;
      paVar24 = local_238;
    }
    else {
      iVar21 = (local_180->Model).len;
      piVar3 = (int *)(local_180->Model).str;
      if ((((iVar21 == 0xd) && (*piVar3 == 0x6b65657370656564)) && ((sdword)piVar3[1] == 0x6168632d)
          ) && (*(char *)((int)piVar3 + 0xc) == 't')) {
        bVar9 = true;
      }
      else if (((iVar21 == 6) && ((sdword)*piVar3 == 0x2d747067)) &&
              (*(short *)((int)piVar3 + 4) == 0x6f34)) {
        bVar9 = true;
      }
      else {
        if (iVar21 == 0xb) {
          if (*piVar3 == 0x61684365736e6553) {
            if ((short)piVar3[1] == 0x2d74) {
              if (*(char *)((int)piVar3 + 10) == '5') {
                bVar9 = true;
                goto LAB_00e93b22;
              }
              bVar9 = false;
            }
            else {
              bVar9 = false;
            }
          }
          else {
            bVar9 = false;
          }
        }
        else {
          bVar9 = iVar21 + -6 < 0;
        }
        if (SBORROW8(iVar21,6) == bVar9) {
          cVar8 = runtime::runtime_memequal(piVar3,"360GPT",6);
        }
        else {
          cVar8 = '\0';
        }
        if (cVar8 == '\0') {
          substr.len = 6;
          substr.str = "360gpt";
          iVar15 = strings::strings_Index(local_180->Model,substr);
          bVar9 = -1 < iVar15;
        }
        else {
          bVar9 = true;
        }
      }
LAB_00e93b22:
      if (!bVar9) {
        pmStack0000000000000160 =
             (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
             (local_180->Model).str;
        runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
        local_170 = pmVar28;
        peStack_168 = pvVar29;
        (**(code **)local_10)();
        return local_170;
      }
      (local_238->SearchMode).len = 4;
      (local_238->SearchMode).str = "auto";
      paVar10 = local_180;
      paVar24 = local_238;
    }
  }
  if (((paVar24->SearchMode).len == 4) && (*(sdword *)(paVar24->SearchMode).str == 0x656e6f6e)) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
         (paVar10->Model).str;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
    local_170 = pmVar28;
    peStack_168 = pvVar29;
    (**(code **)local_10)();
    return local_170;
  }
  local_1c8 = runtime::runtime_makechan(&chan_bool___Chan_type,1);
  local_1d0 = runtime::runtime_makechan(&chan_bool___Chan_type,1);
  local_1d8 = runtime::runtime_makechan(&chan_bool___Chan_type,1);
  local_1e0 = runtime::runtime_makechan(&chan_bool___Chan_type,1);
  local_178 = runtime::runtime_newobject(&string___String_type);
  local_178->str = (char *)0x0;
  local_190 = runtime::runtime_newobject(&__string___Slice_type.Type);
  local_190->array = (string *)&runtime_zerobase;
  local_188 = runtime::runtime_newobject(&int___Int_type);
  *local_188 = 500;
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__openai_model_entity_WebSearchStruct__X1__string__X2_chan_bool__X3_chan_bool_____Struct_type
                   .Type);
  fn->F = (uintptr)app_internal_router_middleware___middleware__updateParamByWebSearch_func2;
  fn->X0 = local_238;
  fn->X1 = local_178;
  fn->X2 = local_1d0;
  fn->X3 = local_1d8;
  runtime::runtime_newproc((runtime_funcval *)fn);
  fn_00 = runtime::runtime_newobject
                    (&struct___F_uintptr__X0__openai_model_entity_WebSearchStruct__X1____string__X2__middleware_middleware__X3_core_Context__X4_string__X5__chat_service_CompletionsParam__X6_chan_bool_____Struct_type
                      .Type);
  fn_00->F = (uintptr)app_internal_router_middleware___middleware__updateParamByWebSearch_func3;
  fn_00->X0 = local_238;
  fn_00->X1 = local_190;
  fn_00->X2 = self;
  (fn_00->X3).tab = in_RBX;
  (fn_00->X3).data = in_RCX;
  (fn_00->X4).len = iVar19;
  (fn_00->X4).str = local_220;
  fn_00->X5 = local_180;
  fn_00->X6 = local_1e0;
  runtime::runtime_newproc((runtime_funcval *)fn_00);
  fn_01 = runtime::runtime_newobject
                    (&struct___F_uintptr__X0__chat_service_CompletionsParam__X1__middleware_middleware__X2_core_Context__X3__int__X4_chan_bool_____Struct_type
                      .Type);
  fn_01->F = (uintptr)app_internal_router_middleware___middleware__updateParamByWebSearch_func4;
  fn_01->X0 = local_180;
  fn_01->X1 = self;
  (fn_01->X2).tab = in_RBX;
  (fn_01->X2).data = in_RCX;
  fn_01->X3 = local_188;
  fn_01->X4 = local_1c8;
  runtime::runtime_newproc((runtime_funcval *)fn_01);
  local_140 = local_1d0;
  local_150.c = local_1d8;
  local_150.elem = pvVar29;
  pvStack_138 = pvVar29;
  mVar43 = runtime::runtime_selectgo(&local_150,local_248,(uintptr *)0x0,0,2,true);
  if (mVar43.~r0 == 0) {
    runtime::runtime_chanrecv1(local_1c8,(unsafe_Pointer)0x0);
    runtime::runtime_chanrecv1(local_1e0,(unsafe_Pointer)0x0);
  }
  if (((local_178->len != 6) || (*(sdword *)local_178->str != 0x72616573)) ||
     ((short)*(sdword *)((int)local_178->str + 4) != 0x6863)) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
         (local_180->Model).str;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
    local_170 = pmVar28;
    peStack_168 = pvVar29;
    (**(code **)local_10)();
    return local_170;
  }
  tVar39 = time::time_Now();
  local_1a0 = tVar39.loc;
  local_260 = tVar39.ext;
  local_258 = tVar39.wall;
  sVar30 = app_internal_router_middleware___middleware__getWebSearchResult(self);
  val.len = sVar30.len;
  local_228 = sVar30.str;
  ctx.data = in_RCX;
  ctx.tab = (runtime_itab *)in_RBX;
  bVar9 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar9) {
    tVar39 = time::time_Now();
    tVar42.ext = local_260;
    tVar42.wall = local_258;
    tVar42.loc = (time_Location *)local_1a0;
    tVar13 = time::time_Time_Sub((time_Time)tVar39,tVar42);
    runtime::runtime_convT64(tVar13 / 1000000);
    (*in_RBX->Set)(in_RCX,in_stack_fffffffffffffcd0,in_stack_fffffffffffffce0);
  }
  if (val.len == 0) {
    pmStack0000000000000160 =
         (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
         (local_180->Model).str;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
    local_170 = pmVar28;
    peStack_168 = pvVar29;
    (**(code **)local_10)();
    return local_170;
  }
  runtime::runtime_duffcopy_004746de(local_80,&::gostr_HAN_);
  tVar39 = time::time_Now();
  uVar14 = time::time_Time_abs((time_Time)tVar39);
                    /* Unresolved local var: uint64 sec@[???] */
  iVar21 = uVar14 + ((uVar14 + 0x15180) / 0x93a80) * -0x93a80;
  iVar19 = iVar21 + 0x15180;
  local_250 = (iVar21 + SUB168(SEXT816(-0x3dd1baf98d76b549) * SEXT816(iVar19),8) + 0x15180 >> 0x10)
              - (iVar19 >> 0x3f);
  tVar39 = time::time_Now();
  sVar41.len = 0x15;
  sVar41.str = s_2006_1_2_15_04_01104aaa;
  sVar37 = time::time_Time_Format((time_Time)tVar39,sVar41);
  if (6 < local_250) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(local_250,sVar37.len,7);
  }
  a1.len = 3;
  a1.str = s__010e9961;
  a2.len = local_80[local_250 * 2 + 1];
  a2.str = (char *)local_80[local_250 * 2];
  sVar31 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,sVar37,a1,a2);
                    /* Unresolved local var: string tmp@[???] */
  if ((local_180->Messages).len == 0) {
    bVar9 = false;
  }
  else {
    paVar23 = (local_180->Messages).array;
    if ((paVar23->Role).len == 6) {
      psVar4 = (sdword *)(paVar23->Role).str;
      if (*psVar4 == 0x74737973) {
        if ((short)psVar4[1] == 0x6d65) {
          piVar2 = (internal_abi_SliceType *)(paVar23->Content).tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e9430a:
            s_02 = (string)ZEXT816(0);
          }
          else {
            uVar1 = (piVar2->Type).Hash;
            psVar5 = (paVar23->Content).data;
            if (uVar1 == 0x778cdb8) {
              if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e9430a;
              s_02 = *psVar5;
            }
            else {
              if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type))
              goto LAB_00e9430a;
              paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                         *)psVar5->str;
              uVar16 = psVar5->len;
              uVar20 = 0;
              s_02 = (string)ZEXT816(0);
              local_250 = uVar16;
              while( true ) {
                local_288 = sVar31.len;
                local_1e8 = sVar31.str;
                if ((int)uVar16 <= (int)uVar20) break;
                piVar6 = (internal_abi_MapType *)(paVar23->Role).str;
                if (piVar6 != (internal_abi_MapType *)0x0) {
                  uVar1 = (piVar6->Type).Hash;
                  prVar26 = (runtime_hmap *)(paVar23->Role).len;
                  local_268 = uVar20;
                  local_1a8 = paVar23;
                  if (uVar1 == 0x778cdb8) {
                    if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                      s_02 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,s_02,*(string *)prVar26);
                      sVar31.len = local_288;
                      sVar31.str = local_1e8;
                      uVar20 = local_268;
                      uVar16 = local_250;
                      paVar23 = local_1a8;
                    }
                  }
                  else if (uVar1 == 0x38a195a4) {
                    piVar27 = &map_string_interface______Map_type;
                    if (piVar6 == &map_string_interface______Map_type) {
                      local_298 = s_02.len;
                      local_1f8 = s_02.str;
                      runtime::runtime_duffzero_0047438b(&local_100);
                      runtime::runtime_mapiterinit(piVar27,prVar26,&local_e0);
                      iVar19 = local_298;
                      pcVar18 = local_1f8;
                      while( true ) {
                        sVar31.len = local_288;
                        sVar31.str = local_1e8;
                        s_02.len = iVar19;
                        s_02.str = pcVar18;
                        if (local_e0.key == (unsafe_Pointer)0x0) break;
                        piVar7 = *(internal_abi_Type **)local_e0.elem;
                        if (piVar7 == (internal_abi_Type *)0x0) {
                          sVar36.len = iVar19;
                          sVar36.str = pcVar18;
                        }
                        else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                          a0_05.len = iVar19;
                          a0_05.str = pcVar18;
                          sVar36 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_05,
                                              **(string **)((int)local_e0.elem + 8));
                        }
                        else {
                          sVar36.len = iVar19;
                          sVar36.str = pcVar18;
                        }
                        local_270 = sVar36.len;
                        local_1c0 = sVar36.str;
                        runtime::runtime_mapiternext(&local_e0);
                        iVar19 = local_270;
                        pcVar18 = local_1c0;
                      }
                      uVar20 = local_268;
                      uVar16 = local_250;
                      paVar23 = local_1a8;
                    }
                  }
                }
                paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                           *)&paVar23->Content;
                uVar20 = uVar20 + 1;
              }
            }
          }
          local_288 = sVar31.len;
          local_1e8 = sVar31.str;
          substr_01.len = 0xd;
          substr_01.str = "{{#context#}}";
          uVar16 = strings::strings_Index(s_02,substr_01);
          bVar9 = (int)uVar16 < 0;
          if (!bVar9) {
            if ((local_180->Messages).len == 0) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex();
            }
            paVar23 = (local_180->Messages).array;
            piVar2 = (internal_abi_SliceType *)(paVar23->Content).tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            local_250 = uVar16;
            if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e952c9:
              s_01 = (string)ZEXT816(0);
            }
            else {
              uVar1 = (piVar2->Type).Hash;
              psVar5 = (paVar23->Content).data;
              if (uVar1 == 0x778cdb8) {
                if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e952c9;
                s_01 = *psVar5;
              }
              else {
                if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type))
                goto LAB_00e952c9;
                paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                           *)psVar5->str;
                uVar16 = psVar5->len;
                iVar19 = 0;
                s_01 = (string)ZEXT816(0);
                local_268 = uVar16;
                while( true ) {
                  if ((int)uVar16 <= iVar19) break;
                  piVar6 = (internal_abi_MapType *)(paVar23->Role).str;
                  if (piVar6 != (internal_abi_MapType *)0x0) {
                    uVar1 = (piVar6->Type).Hash;
                    prVar26 = (runtime_hmap *)(paVar23->Role).len;
                    local_270 = iVar19;
                    local_1a8 = paVar23;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                        s_01 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,s_01,*(string *)prVar26);
                        iVar19 = local_270;
                        uVar16 = local_268;
                        paVar23 = local_1a8;
                      }
                    }
                    else if (uVar1 == 0x38a195a4) {
                      piVar27 = &map_string_interface______Map_type;
                      if (piVar6 == &map_string_interface______Map_type) {
                        local_2a0 = s_01.len;
                        local_200 = s_01.str;
                        runtime::runtime_duffzero_0047438b(&local_100);
                        runtime::runtime_mapiterinit(piVar27,prVar26,&local_e0);
                        iVar19 = local_2a0;
                        pcVar18 = local_200;
                        while (s_01.len = iVar19, s_01.str = pcVar18,
                              local_e0.key != (unsafe_Pointer)0x0) {
                          piVar7 = *(internal_abi_Type **)local_e0.elem;
                          if (piVar7 == (internal_abi_Type *)0x0) {
                            sVar35.len = iVar19;
                            sVar35.str = pcVar18;
                          }
                          else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type))
                          {
                            a0_04.len = iVar19;
                            a0_04.str = pcVar18;
                            sVar35 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_04,
                                                **(string **)((int)local_e0.elem + 8));
                          }
                          else {
                            sVar35.len = iVar19;
                            sVar35.str = pcVar18;
                          }
                          local_278 = sVar35.len;
                          local_1c0 = sVar35.str;
                          runtime::runtime_mapiternext(&local_e0);
                          iVar19 = local_278;
                          pcVar18 = local_1c0;
                        }
                        iVar19 = local_270;
                        uVar16 = local_268;
                        paVar23 = local_1a8;
                      }
                    }
                  }
                  paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                             *)&paVar23->Content;
                  iVar19 = iVar19 + 1;
                }
              }
            }
            old_00.len = 0xd;
            old_00.str = "{{#context#}}";
            new_00.len = val.len;
            new_00.str = (char *)local_228;
            sVar37 = strings::strings_Replace(s_01,old_00,new_00,-1);
            pvVar17 = runtime::runtime_convTstring(sVar37);
            if ((local_180->Messages).len == 0) {
                    /* WARNING: Subroutine does not return */
              runtime::runtime_panicIndex();
            }
            paVar23 = (local_180->Messages).array;
            (paVar23->Content).tab = (interface____itab *)&string___String_type;
            bVar9 = (int)local_250 < 0;
            (paVar23->Content).data = pvVar17;
          }
          sVar31.len = local_288;
          sVar31.str = local_1e8;
          bVar9 = !bVar9;
        }
        else {
          bVar9 = false;
        }
      }
      else {
        bVar9 = false;
      }
    }
    else {
      bVar9 = false;
    }
  }
  iVar19 = (local_180->Messages).len;
  if (iVar19 != 0) {
    paVar23 = (local_180->Messages).array;
    if ((paVar23[iVar19 + -1].Role.len == 4) &&
       (*(sdword *)paVar23[iVar19 + -1].Role.str == 0x72657375)) {
      piVar2 = (internal_abi_SliceType *)paVar23[iVar19 + -1].Content.tab;
      psVar5 = paVar23[iVar19 + -1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
      if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e94581:
        s_00 = (string)ZEXT816(0);
      }
      else {
        uVar1 = (piVar2->Type).Hash;
        if (uVar1 == 0x778cdb8) {
          if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e94581;
          s_00 = *psVar5;
        }
        else {
          if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e94581;
          paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                     *)psVar5->str;
          uVar16 = psVar5->len;
          uVar20 = 0;
          s_00 = (string)ZEXT816(0);
          local_250 = uVar16;
          while( true ) {
            local_288 = sVar31.len;
            local_1e8 = sVar31.str;
            if ((int)uVar16 <= (int)uVar20) break;
            piVar6 = (internal_abi_MapType *)(paVar23->Role).str;
            if (piVar6 != (internal_abi_MapType *)0x0) {
              uVar1 = (piVar6->Type).Hash;
              prVar26 = (runtime_hmap *)(paVar23->Role).len;
              local_268 = uVar20;
              local_1a8 = paVar23;
              if (uVar1 == 0x778cdb8) {
                if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                  s_00 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,s_00,*(string *)prVar26);
                  sVar31.len = local_288;
                  sVar31.str = local_1e8;
                  uVar20 = local_268;
                  uVar16 = local_250;
                  paVar23 = local_1a8;
                }
              }
              else if (uVar1 == 0x38a195a4) {
                piVar27 = &map_string_interface______Map_type;
                if (piVar6 == &map_string_interface______Map_type) {
                  local_2a8 = s_00.len;
                  local_208 = s_00.str;
                  runtime::runtime_duffzero_0047438b(&local_100);
                  runtime::runtime_mapiterinit(piVar27,prVar26,&local_e0);
                  iVar19 = local_2a8;
                  pcVar18 = local_208;
                  while( true ) {
                    sVar31.len = local_288;
                    sVar31.str = local_1e8;
                    s_00.len = iVar19;
                    s_00.str = pcVar18;
                    if (local_e0.key == (unsafe_Pointer)0x0) break;
                    piVar7 = *(internal_abi_Type **)local_e0.elem;
                    if (piVar7 == (internal_abi_Type *)0x0) {
                      sVar34.len = iVar19;
                      sVar34.str = pcVar18;
                    }
                    else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                      a0_03.len = iVar19;
                      a0_03.str = pcVar18;
                      sVar34 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_03,
                                          **(string **)((int)local_e0.elem + 8));
                    }
                    else {
                      sVar34.len = iVar19;
                      sVar34.str = pcVar18;
                    }
                    local_270 = sVar34.len;
                    local_1c0 = sVar34.str;
                    runtime::runtime_mapiternext(&local_e0);
                    iVar19 = local_270;
                    pcVar18 = local_1c0;
                  }
                  uVar20 = local_268;
                  uVar16 = local_250;
                  paVar23 = local_1a8;
                }
              }
            }
            paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                       *)&paVar23->Content;
            uVar20 = uVar20 + 1;
          }
        }
      }
      local_288 = sVar31.len;
      local_1e8 = sVar31.str;
      substr_00.len = 0xd;
      substr_00.str = "{{#context#}}";
      iVar15 = strings::strings_Index(s_00,substr_00);
      if (-1 < iVar15) {
        uVar20 = (local_180->Messages).len;
        uVar16 = uVar20 - 1;
        if (uVar20 <= uVar16) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(uVar16);
        }
        paVar23 = (local_180->Messages).array;
        local_268 = uVar20 * 0x70;
        piVar2 = (internal_abi_SliceType *)paVar23[uVar20 - 1].Content.tab;
        psVar5 = paVar23[uVar20 - 1].Content.data;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        local_250 = uVar16;
        if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e94cbe:
          s = (string)ZEXT816(0);
        }
        else {
          uVar1 = (piVar2->Type).Hash;
          if (uVar1 == 0x778cdb8) {
            if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e94cbe;
            s = *psVar5;
          }
          else {
            if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e94cbe;
            paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                       *)psVar5->str;
            iVar19 = psVar5->len;
            iVar21 = 0;
            s = (string)ZEXT816(0);
            local_270 = iVar19;
            while( true ) {
              if (iVar19 <= iVar21) break;
              piVar6 = (internal_abi_MapType *)(paVar23->Role).str;
              if (piVar6 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar6->Type).Hash;
                prVar26 = (runtime_hmap *)(paVar23->Role).len;
                local_278 = iVar21;
                local_1a8 = paVar23;
                if (uVar1 == 0x778cdb8) {
                  if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                    s = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s,*(string *)prVar26);
                    iVar21 = local_278;
                    iVar19 = local_270;
                    paVar23 = local_1a8;
                  }
                }
                else if (uVar1 == 0x38a195a4) {
                  piVar27 = &map_string_interface______Map_type;
                  if (piVar6 == &map_string_interface______Map_type) {
                    local_2b0 = s.len;
                    local_210 = s.str;
                    runtime::runtime_duffzero_0047438b(&local_100);
                    runtime::runtime_mapiterinit(piVar27,prVar26,&local_e0);
                    iVar19 = local_2b0;
                    pcVar18 = local_210;
                    while (s.len = iVar19, s.str = pcVar18, local_e0.key != (unsafe_Pointer)0x0) {
                      piVar7 = *(internal_abi_Type **)local_e0.elem;
                      if (piVar7 == (internal_abi_Type *)0x0) {
                        sVar33.len = iVar19;
                        sVar33.str = pcVar18;
                      }
                      else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                        a0_02.len = iVar19;
                        a0_02.str = pcVar18;
                        sVar33 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0_02,
                                            **(string **)((int)local_e0.elem + 8));
                      }
                      else {
                        sVar33.len = iVar19;
                        sVar33.str = pcVar18;
                      }
                      local_280 = sVar33.len;
                      local_1c0 = sVar33.str;
                      runtime::runtime_mapiternext(&local_e0);
                      iVar19 = local_280;
                      pcVar18 = local_1c0;
                    }
                    iVar21 = local_278;
                    iVar19 = local_270;
                    paVar23 = local_1a8;
                  }
                }
              }
              paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                         *)&paVar23->Content;
              iVar21 = iVar21 + 1;
            }
          }
        }
        old.len = 0xd;
        old.str = "{{#context#}}";
        new.len = val.len;
        new.str = (char *)local_228;
        sVar37 = strings::strings_Replace(s,old,new,-1);
        pvVar17 = runtime::runtime_convTstring(sVar37);
        if ((uint)(local_180->Messages).len <= local_250) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(local_250);
        }
        paVar23 = (local_180->Messages).array;
        *(internal_abi_Type **)((local_268 - 0x60) + (int)paVar23) = &string___String_type;
        *(unsafe_Pointer *)((local_268 - 0x58) + (int)paVar23) = pvVar17;
        bVar9 = true;
      }
      sVar31.len = local_288;
      sVar31.str = local_1e8;
    }
  }
  local_288 = sVar31.len;
  local_1e8 = sVar31.str;
  if (bVar9) goto LAB_00e94843;
  if (((((local_180->Messages).len == 0) ||
       (paVar23 = (local_180->Messages).array, (paVar23->Role).len != 6)) ||
      (psVar4 = (sdword *)(paVar23->Role).str, *psVar4 != 0x74737973)) ||
     ((short)psVar4[1] != 0x6d65)) {
    val.str = (char *)local_228;
    local_130 = pmVar28;
    pvStack_128 = pvVar29;
    local_120 = pmVar28;
    pvStack_118 = pvVar29;
                    /* Unresolved local var: string tmp@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messageTmp@[???] */
    pvStack_128 = runtime::runtime_convTstring(val);
    local_130 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &string___String_type;
    val_00.len = local_288;
    val_00.str = local_1e8;
    pvStack_118 = runtime::runtime_convTstring(val_00);
    local_120 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &string___String_type;
    format.len = 0x37e;
    format.str = s___1__2__3__4_____________________01140c28;
    a.len = 2;
    a.array = (any *)&local_130;
    a.cap = 2;
    sVar37 = fmt::fmt_Sprintf(format,a);
    val_01.len = sVar37.len;
    local_230 = sVar37.str;
    _Var40 = runtime::runtime_makeslice
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                         .Type,1,1);
    local_1a8 = _Var40.array;
    (local_1a8->Role).len = 6;
    (local_1a8->Role).str = (char *)&DAT_010f2512;
    val_01.str = local_230;
    pvVar17 = runtime::runtime_convTstring(val_01);
    (local_1a8->Content).tab = (interface____itab *)&string___String_type;
    (local_1a8->Content).data = pvVar17;
    local_250 = (local_180->Messages).len;
    uVar16 = local_250 + 1;
    paVar23 = (local_180->Messages).array;
    if (uVar16 < 2) {
      uVar20 = 1;
      local_1b8 = local_1a8;
    }
    else {
      local_1b0 = paVar23;
      _Var40 = runtime::runtime_growslice
                         (local_1a8,uVar16,1,local_250,
                          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                           .Type);
      uVar20 = _Var40.cap;
      uVar16 = _Var40.len;
      local_1b8 = _Var40.array;
      paVar23 = local_1b0;
    }
    local_268 = uVar16;
    iVar15 = local_250;
    local_250 = uVar20;
    runtime::runtime_typedslicecopy
              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                .Type,(char *)((int)&(local_1b8->Role).str +
                              (uint)((dword)((int)-(uVar20 - 1) >> 0x3f) & 0x70)),uVar16 - 1,paVar23
               ,iVar15);
    (local_180->Messages).len = local_268;
    (local_180->Messages).cap = local_250;
    (local_180->Messages).array = local_1b8;
  }
  else {
    piVar2 = (internal_abi_SliceType *)(paVar23->Content).tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e94627:
      a0 = (string)ZEXT816(0);
    }
    else {
      uVar1 = (piVar2->Type).Hash;
      psVar5 = (paVar23->Content).data;
      if (uVar1 == 0x778cdb8) {
        if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e94627;
        a0 = *psVar5;
      }
      else {
        if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type)) goto LAB_00e94627;
        paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)psVar5->str;
        uVar16 = psVar5->len;
        uVar20 = 0;
        a0 = (string)ZEXT816(0);
        local_250 = uVar16;
        while( true ) {
          local_288 = sVar31.len;
          local_1e8 = sVar31.str;
          if ((int)uVar16 <= (int)uVar20) break;
          piVar6 = (internal_abi_MapType *)(paVar23->Role).str;
          if (piVar6 != (internal_abi_MapType *)0x0) {
            uVar1 = (piVar6->Type).Hash;
            prVar26 = (runtime_hmap *)(paVar23->Role).len;
            local_268 = uVar20;
            local_1a8 = paVar23;
            if (uVar1 == 0x778cdb8) {
              if (piVar6 == (internal_abi_MapType *)&string___String_type) {
                a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)prVar26);
                sVar31.len = local_288;
                sVar31.str = local_1e8;
                uVar20 = local_268;
                uVar16 = local_250;
                paVar23 = local_1a8;
              }
            }
            else if (uVar1 == 0x38a195a4) {
              if (piVar6 == &map_string_interface______Map_type) {
                local_218 = a0.str;
                runtime::runtime_duffzero_0047438b(&local_100);
                runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar26,&local_e0);
                iVar19 = a0.len;
                pcVar18 = local_218;
                while( true ) {
                  sVar31.len = local_288;
                  sVar31.str = local_1e8;
                  a0.len = iVar19;
                  a0.str = pcVar18;
                  if (local_e0.key == (unsafe_Pointer)0x0) break;
                  piVar7 = *(internal_abi_Type **)local_e0.elem;
                  if (piVar7 == (internal_abi_Type *)0x0) {
                    sVar32.len = iVar19;
                    sVar32.str = pcVar18;
                  }
                  else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                    a0_01.len = iVar19;
                    a0_01.str = pcVar18;
                    sVar32 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a0_01,
                                        **(string **)((int)local_e0.elem + 8));
                  }
                  else {
                    sVar32.len = iVar19;
                    sVar32.str = pcVar18;
                  }
                  local_270 = sVar32.len;
                  local_1c0 = sVar32.str;
                  runtime::runtime_mapiternext(&local_e0);
                  iVar19 = local_270;
                  pcVar18 = local_1c0;
                }
                uVar20 = local_268;
                uVar16 = local_250;
                paVar23 = local_1a8;
              }
            }
          }
          paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                     *)&paVar23->Content;
          uVar20 = uVar20 + 1;
        }
      }
    }
    local_288 = sVar31.len;
    local_1e8 = sVar31.str;
    local_218 = a0.str;
    val_02.len = val.len;
    val_02.str = (char *)local_228;
    local_130 = pmVar28;
    pvStack_128 = pvVar29;
    local_120 = pmVar28;
    pvStack_118 = pvVar29;
    pvStack_128 = runtime::runtime_convTstring(val_02);
    local_130 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &string___String_type;
    val_03.len = local_288;
    val_03.str = local_1e8;
    pvStack_118 = runtime::runtime_convTstring(val_03);
    local_120 = (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
                &string___String_type;
    format_00.len = 0xc0;
    format_00.str = s____________s____________s_0113bc5e;
    a_00.len = 2;
    a_00.array = (any *)&local_130;
    a_00.cap = 2;
    sVar37 = fmt::fmt_Sprintf(format_00,a_00);
    a1_00.len = 1;
    a1_00.str = "\n";
    a0_00.len = a0.len;
    a0_00.str = local_218;
    sVar37 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,a1_00,sVar37);
    pvVar17 = runtime::runtime_convTstring(sVar37);
    if ((local_180->Messages).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    paVar23 = (local_180->Messages).array;
    (paVar23->Content).tab = (interface____itab *)&string___String_type;
    (paVar23->Content).data = pvVar17;
  }
  sVar31.len = local_288;
  sVar31.str = local_1e8;
LAB_00e94843:
  local_288 = sVar31.len;
  local_1e8 = sVar31.str;
  pmStack0000000000000160 =
       (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
       (local_180->Model).str;
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,local_198);
  local_170 = pmVar28;
  peStack_168 = pvVar29;
  (**(code **)local_10)();
  return local_170;
}

