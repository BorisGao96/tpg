// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryResult  (FUNC-0xe97cc0, entry 0xe97cc0)


/* WARNING: Removing unreachable block (ram,0x00e98546) */
/* WARNING: Removing unreachable block (ram,0x00e98627) */
/* WARNING: Removing unreachable block (ram,0x00e97fc0) */
/* WARNING: Removing unreachable block (ram,0x00e989a8) */
/* WARNING: Removing unreachable block (ram,0x00e981a6) */
/* WARNING: Removing unreachable block (ram,0x00e984a6) */
/* WARNING: Removing unreachable block (ram,0x00e982e2) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetSkillCategoryResult(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, string ~r0)
   Golang function info: {@address 021f5c98 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:407
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).GetSkillCategoryResult(???, struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*middleware) GetSkillCategoryResult(core.Context,
   chat_service.CompletionsParam) string
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__GetSkillCategoryResult
                 (app_internal_router_middleware_middleware *self,
                 v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
                 app_internal_web_service_chat_service_CompletionsParam param_3)

{
  uint32 uVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar2;
  internal_abi_SliceType *piVar3;
  internal_abi_MapType *piVar4;
  runtime_hmap *prVar5;
  internal_abi_Type *piVar6;
  string sVar7;
  string sVar8;
  string sVar9;
  encoding_json_RawMessage eVar10;
  string sVar11;
  string sVar12;
  bool bVar13;
  string *psVar14;
  int iVar15;
  unsafe_Pointer pvVar16;
  uint oldCap;
  char *pcVar17;
  uint newLen;
  int iVar18;
  char *pcVar19;
  int iVar20;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar21;
  int *piVar22;
  internal_abi_MapType *piVar23;
  undefined8 uVar24;
  any v;
  any v_00;
  any v_01;
  string val;
  error eVar25;
  string val_00;
  string s;
  string sVar26;
  string sVar27;
  string a2;
  string sVar28;
  string sVar29;
  string a1;
  string sVar30;
  __string elems;
  __string elems_00;
  __byte _Var31;
  __string _Var32;
  multireturn___byte_error_ mVar33;
  multireturn_encoding_json_RawMessage_error_int_ mVar34;
  string sep;
  string sep_00;
  string sep_01;
  any v_02;
  any v_03;
  string a1_00;
  string a0;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string in_stack_fffffffffffffda0;
  interface___ in_stack_fffffffffffffdb0;
  int in_stack_fffffffffffffdc0;
  string local_220;
  int local_210;
  int local_208;
  int local_200;
  int local_1f8;
  uint local_1f0;
  uint local_1e8;
  int local_1e0;
  int local_1d8;
  int local_1d0;
  int local_1c8;
  int local_1c0;
  char *local_1b8;
  uint8 *local_1b0;
  uint8 *local_1a8;
  char *local_1a0;
  char *local_198;
  char *local_190;
  string *local_188;
  int *local_180;
  interface___ (*local_178) [2];
  interface___ (*local_170) [2];
  interface___ (*local_168) [2];
  interface___ (*local_160) [2];
  char *local_158;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  (*local_150) [1];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_148;
  string *local_140;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_138;
  undefined *local_130;
  undefined8 uStack_128;
  string local_120;
  undefined *local_110;
  undefined8 uStack_108;
  uint8 *local_100;
  int local_f8;
  int iStack_f0;
  undefined8 local_e8;
  undefined8 uStack_e0;
  runtime_hiter local_d8;
  int *local_78;
  int local_70;
  internal_abi_SliceType *local_68;
  string *local_60;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &response@[???]
                       Unresolved local var: []string contentMsgArr@[???]
                       Unresolved local var: string tmp@[???]
                       Unresolved local var: string history@[???]
                       Unresolved local var: []uint8 promptContentJson@[???]
                       Unresolved local var: []uint8 messagesJson@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: app/internal/router/middleware.PromptJsonStruct.6
                       promptContent@[???]
                       Unresolved local var: app/internal/router/middleware.RequestModelParam.7
                       params@[???] */
  uVar24 = 0;
  while (&local_1e0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_138 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  local_1c0 = param_3.Messages.len;
  iVar18 = 0;
  sVar29 = (string)ZEXT816(0);
  oldCap = 0;
  psVar14 = &local_220;
  newLen = 0;
  while( true ) {
    pcVar19 = (char *)sVar29.len;
    pcVar17 = sVar29.str;
    local_220.str = pcVar19;
    local_1b8 = pcVar17;
    if (param_3.Messages.len <= iVar18) break;
    runtime::runtime_duffcopy_004746de(&local_78,param_3.Messages.array);
    sVar12.len = local_200;
    sVar12.str = local_198;
    sVar11.len = local_200;
    sVar11.str = local_198;
    sVar9.len = (int)pcVar19;
    sVar9.str = pcVar17;
    sVar8.len = (int)pcVar19;
    sVar8.str = pcVar17;
    sVar7.len = (int)pcVar19;
    sVar7.str = pcVar17;
    sVar29.len = (int)pcVar19;
    sVar29.str = pcVar17;
    if ((local_70 == 6) && ((sdword)*local_78 == 0x74737973)) {
      if (*(short *)((int)local_78 + 4) != 0x6d65) goto LAB_00e97db3;
    }
    else {
LAB_00e97db3:
      local_1f0 = newLen;
      local_1e8 = oldCap;
      local_1c8 = iVar18;
      local_188 = psVar14;
      local_148 = param_3.Messages.array;
      if ((local_70 == 4) && ((sdword)*local_78 == 0x72657375)) {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e97e77:
          a1 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (local_68->Type).Hash;
          if (uVar1 == 0x778cdb8) {
            if (local_68 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e97e77;
            a1 = *local_60;
          }
          else {
            if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
            goto LAB_00e97e77;
            piVar22 = (int *)local_60->str;
            iVar18 = local_60->len;
            iVar20 = 0;
            a1 = (string)ZEXT816(0);
            local_1d0 = iVar18;
            while( true ) {
              if (iVar18 <= iVar20) break;
              piVar4 = (internal_abi_MapType *)*piVar22;
              if (piVar4 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar4->Type).Hash;
                prVar5 = (runtime_hmap *)piVar22[1];
                local_1d8 = iVar20;
                local_180 = piVar22;
                if (uVar1 == 0x778cdb8) {
                  if (piVar4 == (internal_abi_MapType *)&string___String_type) {
                    a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)prVar5);
                    iVar20 = local_1d8;
                    piVar22 = local_180;
                    iVar18 = local_1d0;
                  }
                }
                else if ((uVar1 == 0x38a195a4) &&
                        (piVar23 = &map_string_interface______Map_type,
                        piVar4 == &map_string_interface______Map_type)) {
                  local_1f8 = a1.len;
                  local_190 = a1.str;
                  runtime::runtime_duffzero_0047438b(&local_f8);
                  runtime::runtime_mapiterinit(piVar23,prVar5,&local_d8);
                  iVar18 = local_1f8;
                  pcVar17 = local_190;
                  while (a1.len = iVar18, a1.str = pcVar17, local_d8.key != (unsafe_Pointer)0x0) {
                    piVar6 = *(internal_abi_Type **)local_d8.elem;
                    if (piVar6 == (internal_abi_Type *)0x0) {
                      sVar30.len = iVar18;
                      sVar30.str = pcVar17;
                    }
                    else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                      a0_03.len = iVar18;
                      a0_03.str = pcVar17;
                      sVar30 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_03,
                                          **(string **)((int)local_d8.elem + 8));
                    }
                    else {
                      sVar30.len = iVar18;
                      sVar30.str = pcVar17;
                    }
                    local_1e0 = sVar30.len;
                    local_158 = sVar30.str;
                    runtime::runtime_mapiternext(&local_d8);
                    iVar18 = local_1e0;
                    pcVar17 = local_158;
                  }
                  iVar20 = local_1d8;
                  piVar22 = local_180;
                  iVar18 = local_1d0;
                }
              }
              piVar22 = piVar22 + 2;
              iVar20 = iVar20 + 1;
            }
          }
        }
        a0_02.len = 6;
        a0_02.str = "human:";
        sVar29 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_02,a1);
        param_3.Messages.array = local_148;
        param_3.Messages.len = local_1c0;
        iVar18 = local_1c8;
        oldCap = local_1e8;
        psVar14 = local_188;
        newLen = local_1f0;
      }
      else {
        sVar29 = sVar9;
        if (local_70 == 9) {
          sVar29 = sVar7;
          if (*local_78 == 0x6e61747369737361) {
            sVar29 = sVar8;
            if ((char)local_78[1] == 't') {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e97f4e:
                a2 = (string)ZEXT816(0);
                sVar12 = sVar11;
              }
              else {
                uVar1 = (local_68->Type).Hash;
                if (uVar1 == 0x778cdb8) {
                  if (local_68 != (internal_abi_SliceType *)&string___String_type)
                  goto LAB_00e97f4e;
                  a2 = *local_60;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
                  goto LAB_00e97f4e;
                  piVar22 = (int *)local_60->str;
                  iVar18 = local_60->len;
                  a2 = (string)ZEXT816(0);
                  iVar20 = 0;
                  local_1d0 = iVar18;
                  while( true ) {
                    local_200 = a2.len;
                    local_198 = a2.str;
                    if (iVar18 <= iVar20) break;
                    piVar4 = (internal_abi_MapType *)*piVar22;
                    if (piVar4 == (internal_abi_MapType *)0x0) {
LAB_00e98b54:
                    }
                    else {
                      uVar1 = (piVar4->Type).Hash;
                      prVar5 = (runtime_hmap *)piVar22[1];
                      local_1d8 = iVar20;
                      local_180 = piVar22;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar4 != (internal_abi_MapType *)&string___String_type)
                        goto LAB_00e98b54;
                        a2 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a2,*(string *)prVar5);
                        iVar18 = local_1d0;
                        iVar20 = local_1d8;
                        pcVar17 = local_1b8;
                        pcVar19 = local_220.str;
                        piVar22 = local_180;
                      }
                      else {
                        if ((uVar1 != 0x38a195a4) ||
                           (piVar23 = &map_string_interface______Map_type,
                           piVar4 != &map_string_interface______Map_type)) goto LAB_00e98b54;
                        runtime::runtime_duffzero_0047438b(&local_f8);
                        runtime::runtime_mapiterinit(piVar23,prVar5,&local_d8);
                        while (a2.len = local_200, a2.str = local_198,
                              local_d8.key != (unsafe_Pointer)0x0) {
                          piVar6 = *(internal_abi_Type **)local_d8.elem;
                          if (piVar6 == (internal_abi_Type *)0x0) {
                            sVar28.len = local_200;
                            sVar28.str = local_198;
                          }
                          else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type))
                          {
                            a0_01.len = local_200;
                            a0_01.str = local_198;
                            sVar28 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_01,
                                                **(string **)((int)local_d8.elem + 8));
                          }
                          else {
                            sVar28.len = local_200;
                            sVar28.str = local_198;
                          }
                          local_200 = sVar28.len;
                          local_198 = sVar28.str;
                          runtime::runtime_mapiternext(&local_d8);
                        }
                        iVar18 = local_1d0;
                        iVar20 = local_1d8;
                        pcVar17 = local_1b8;
                        pcVar19 = local_220.str;
                        piVar22 = local_180;
                      }
                    }
                    piVar22 = piVar22 + 2;
                    iVar20 = iVar20 + 1;
                  }
                  sVar12 = a2;
                }
              }
              local_200 = sVar12.len;
              local_198 = sVar12.str;
              a1_00.len = 8;
              a1_00.str = 
              "\nsystem:%s %s:%d_logger_un-limit48828125infinitystrconv.parsing ParseIntsignal: truncatereadlinkunlinkatopenfdatFuncTypePANIC=%vscavengepollDescrwmutexWrwmutexRtraceBufdeadlockraceFinipanicnilcgocheckrunnable is not  pointer packed=BAD RANK status unknown(trigger= npages= nalloc= nfreed=) errno=[signal GODEBUG= newval= mcount= bytes, , errno=\n-----\n\n stack=[ minLC=  maxpc= \tstack=[ minutes etypes CurveID(DOWNGRD\x01DOWNGRD"
              ;
              a0_00.len = (int)pcVar19;
              a0_00.str = pcVar17;
              sVar27 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,a1_00,a2);
              local_220.str = (char *)sVar27.len;
              local_1b8 = sVar27.str;
              newLen = local_1f0 + 1;
              if (local_1e8 < newLen) {
                _Var32 = runtime::runtime_growslice
                                   (local_188,newLen,local_1e8,1,&string___String_type);
                oldCap = _Var32.cap;
                newLen = _Var32.len;
                psVar14 = _Var32.array;
                sVar27.len = (int)local_220.str;
                sVar27.str = local_1b8;
              }
              else {
                oldCap = local_1e8;
                psVar14 = local_188;
              }
              psVar14[newLen - 1].len = sVar27.len;
              psVar14[newLen - 1].str = sVar27.str;
              param_3.Messages.array = local_148;
              param_3.Messages.len = local_1c0;
              iVar18 = local_1c8;
              sVar29 = (string)ZEXT816(0);
            }
          }
        }
      }
    }
    param_3.Messages.array = param_3.Messages.array + 1;
    iVar18 = iVar18 + 1;
  }
  if (pcVar19 != (char *)0x0) {
    newLen = newLen + 1;
    if (oldCap < newLen) {
      _Var32 = runtime::runtime_growslice(psVar14,newLen,oldCap,1,&string___String_type);
      oldCap = _Var32.cap;
      newLen = _Var32.len;
      psVar14 = _Var32.array;
      sVar29.len = (int)local_220.str;
      sVar29.str = local_1b8;
    }
    local_220.str = (char *)sVar29.len;
    local_1b8 = sVar29.str;
    pcVar17 = local_1b8;
    psVar14[newLen - 1].len = (int)local_220.str;
    psVar14[newLen - 1].str = pcVar17;
    sVar29.len = (int)local_220.str;
    sVar29.str = local_1b8;
  }
  local_220.str = (char *)sVar29.len;
  local_1b8 = sVar29.str;
  _Var32.len = newLen;
  _Var32.array = psVar14;
  _Var32.cap = oldCap;
  sep.len = 1;
  sep.str = "\n";
  local_1f0 = newLen;
  local_1e8 = oldCap;
  local_188 = psVar14;
  sVar29 = strings::strings_Join(_Var32,sep);
  while( true ) {
    if ((int)local_1f0 < 2) {
      bVar13 = false;
    }
    else {
      iVar15 = runtime::runtime_countrunes(sVar29);
      bVar13 = 7000 < iVar15;
    }
    if (!bVar13) break;
    if (local_1f0 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(1);
    }
    elems.cap = local_1e8 - 1;
    local_1f0 = local_1f0 - 1;
    local_188 = (string *)((int)&local_188->str + (uint)((dword)((int)-elems.cap >> 0x3f) & 0x10));
    elems.len = local_1f0;
    elems.array = local_188;
    sep_00.len = 1;
    sep_00.str = "\n";
    local_1e8 = elems.cap;
    sVar29 = strings::strings_Join(elems,sep_00);
  }
  elems_00.len = local_1f0;
  elems_00.array = local_188;
  elems_00.cap = local_1e8;
  sep_01.len = 1;
  sep_01.str = "\n";
  local_120 = strings::strings_Join(elems_00,sep_01);
  local_130 = &DAT_01101f9a;
  uStack_128 = 0x13;
  pvVar16 = runtime::runtime_convT
                      (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type,
                       &local_130);
  v.data = pvVar16;
  v.tab = (interface____itab *)&app_internal_router_middleware_PromptJsonStruct___Struct_type;
  mVar33 = encoding/json::encoding_json_Marshal(v);
  local_210 = mVar33.~r0.len;
  local_1a8 = mVar33.~r0.array;
  local_150 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                          .Type);
  (*local_150)[0].Role.len = 4;
  (*local_150)[0].Role.str = "user";
  sVar29 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1a8,local_210);
  pvVar16 = runtime::runtime_convTstring(sVar29);
  (*local_150)[0].Content.tab = (interface____itab *)&string___String_type;
  (*local_150)[0].Content.data = pvVar16;
  _Var31.len = 1;
  _Var31.array = (uint8 *)local_150;
  _Var31.cap = 1;
  pvVar16 = runtime::runtime_convTslice(_Var31);
  v_00.data = pvVar16;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
  ;
  mVar33 = encoding/json::encoding_json_Marshal(v_00);
  iStack_f0 = mVar33.~r0.cap;
  local_f8 = mVar33.~r0.len;
  local_100 = mVar33.~r0.array;
  local_110 = &DAT_0110b299;
  uStack_108 = 0x1a;
  uStack_e0 = 0x200;
  local_e8 = uVar24;
  pvVar16 = runtime::runtime_convT
                      (&app_internal_router_middleware_RequestModelParam___Struct_type.Type,
                       &local_110);
  v_01.data = pvVar16;
  v_01.tab = (interface____itab *)&app_internal_router_middleware_RequestModelParam___Struct_type;
  mVar33 = encoding/json::encoding_json_Marshal(v_01);
  if (mVar33.~r1.tab != (error_itab *)0x0) {
    sVar29 = (*(mVar33.~r1.tab)->Error)(mVar33.~r1.data);
    local_1c0 = sVar29.len;
    local_158 = sVar29.str;
    local_160 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_160)[0].tab = (interface____itab *)&string___String_type;
    (*local_160)[0].data = &gostr_post_skill_category_completions_m;
    val.len = local_1c0;
    val.str = local_158;
    pvVar16 = runtime::runtime_convTstring(val);
    (*local_160)[1].tab = (interface____itab *)&string___String_type;
    (*local_160)[1].data = pvVar16;
    args.len = 2;
    args.array = (interface___ *)local_160;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    return (string)ZEXT816(0);
  }
  eVar10.cap = in_stack_fffffffffffffdc0;
  eVar10.array = (uint8 *)in_stack_fffffffffffffdb0.tab;
  eVar10.len = (int)in_stack_fffffffffffffdb0.data;
  mVar34 = (*((self->llmModelApi).tab)->GetResult)
                     ((self->llmModelApi).data,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffffda0
                      ,eVar10,param_2.tab._0_1_);
  local_220.len = mVar34.~r0.len;
  local_1b0 = mVar34.~r0.array;
  if (mVar34.~r1.tab != (error_itab *)0x0) {
    return (string)ZEXT816(0);
  }
  v_02.data = local_138;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  eVar25 = encoding/json::encoding_json_Unmarshal((__byte)mVar34.~r0,v_02);
  if (eVar25.tab != (error_itab *)0x0) {
    local_170 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_170)[0].tab = (interface____itab *)&string___String_type;
    (*local_170)[0].data = &gostr_unmarshal_llm_model_response_err;
    sVar29 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b0,local_220.len);
    pvVar16 = runtime::runtime_convTstring(sVar29);
    (*local_170)[1].tab = (interface____itab *)&string___String_type;
    (*local_170)[1].data = pvVar16;
    args_01.len = 2;
    args_01.array = (interface___ *)local_170;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    return (string)ZEXT816(0);
  }
  if ((local_138->Choices).len == 0) {
    local_168 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_168)[0].tab = (interface____itab *)&string___String_type;
    (*local_168)[0].data = &gostr_unmarshal_llm_model_response_cho;
    sVar29 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b0,local_220.len);
    pvVar16 = runtime::runtime_convTstring(sVar29);
    (*local_168)[1].tab = (interface____itab *)&string___String_type;
    (*local_168)[1].data = pvVar16;
    args_00.len = 2;
    args_00.array = (interface___ *)local_168;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    return (string)ZEXT816(0);
  }
                    /* Unresolved local var: struct_{_Category_string_"json:\"类别\""_} *
                       &rstMap@[???] */
  local_140 = &runtime::runtime_newobject
                         (&struct___Category_string__json___类别________Struct_type.Type)->
               Category;
  local_140->str = (char *)0x0;
  if ((local_138->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  paVar2 = (local_138->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar3->Type).Hash;
    psVar14 = (paVar2->Message).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 == (internal_abi_SliceType *)&string___String_type) {
        s = *psVar14;
        goto LAB_00e98594;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      paVar21 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)psVar14->str;
      iVar18 = psVar14->len;
      iVar20 = 0;
      s = (string)ZEXT816(0);
      local_1c0 = iVar18;
      while( true ) {
        if (iVar18 <= iVar20) break;
        piVar4 = (internal_abi_MapType *)(paVar21->Role).str;
        if (piVar4 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar4->Type).Hash;
          prVar5 = (runtime_hmap *)(paVar21->Role).len;
          local_1c8 = iVar20;
          local_148 = paVar21;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 == (internal_abi_MapType *)&string___String_type) {
              s = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s,*(string *)prVar5);
              iVar20 = local_1c8;
              iVar18 = local_1c0;
              paVar21 = local_148;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar4 == &map_string_interface______Map_type) {
              local_208 = s.len;
              local_1a0 = s.str;
              runtime::runtime_duffzero_0047438b(&local_f8);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar5,&local_d8);
              iVar18 = local_208;
              pcVar17 = local_1a0;
              while (s.len = iVar18, s.str = pcVar17, local_d8.key != (unsafe_Pointer)0x0) {
                piVar6 = *(internal_abi_Type **)local_d8.elem;
                if (piVar6 == (internal_abi_Type *)0x0) {
                  sVar26.len = iVar18;
                  sVar26.str = pcVar17;
                }
                else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                  a0.len = iVar18;
                  a0.str = pcVar17;
                  sVar26 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0,**(string **)((int)local_d8.elem + 8)
                                     );
                }
                else {
                  sVar26.len = iVar18;
                  sVar26.str = pcVar17;
                }
                local_1d0 = sVar26.len;
                local_158 = sVar26.str;
                runtime::runtime_mapiternext(&local_d8);
                iVar18 = local_1d0;
                pcVar17 = local_158;
              }
              iVar20 = local_1c8;
              iVar18 = local_1c0;
              paVar21 = local_148;
            }
          }
        }
        paVar21 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)&paVar21->Content;
        iVar20 = iVar20 + 1;
      }
      goto LAB_00e98594;
    }
  }
  s = (string)ZEXT816(0);
LAB_00e98594:
  _Var31 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s);
  v_03.data = local_140;
  v_03.tab = (interface____itab *)&_struct___Category_string__json___类别________Pointer_type;
  eVar25 = encoding/json::encoding_json_Unmarshal(_Var31,v_03);
  if (eVar25.tab != (error_itab *)0x0) {
    local_178 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_178)[0].tab = (interface____itab *)&string___String_type;
    (*local_178)[0].data = &gostr_unmarshal_llm_model_response_map;
    sVar29 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b0,local_220.len);
    pvVar16 = runtime::runtime_convTstring(sVar29);
    (*local_178)[1].tab = (interface____itab *)&string___String_type;
    (*local_178)[1].data = pvVar16;
    args_02.len = 2;
    args_02.array = (interface___ *)local_178;
    args_02.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
    return (string)ZEXT816(0);
  }
  bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if ((!bVar13) && (local_140->len != 0)) {
    val_00.len = local_140->len;
    val_00.str = local_140->str;
    runtime::runtime_convTstring(val_00);
    (*(param_2.tab)->Set)(param_2.data,in_stack_fffffffffffffda0,in_stack_fffffffffffffdb0);
  }
  return *local_140;
}

