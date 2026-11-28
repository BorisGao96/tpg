// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResult  (FUNC-0xe968e0, entry 0xe968e0)


/* WARNING: Removing unreachable block (ram,0x00e971d1) */
/* WARNING: Removing unreachable block (ram,0x00e972c7) */
/* WARNING: Removing unreachable block (ram,0x00e96be0) */
/* WARNING: Removing unreachable block (ram,0x00e976e8) */
/* WARNING: Removing unreachable block (ram,0x00e96dc6) */
/* WARNING: Removing unreachable block (ram,0x00e97126) */
/* WARNING: Removing unreachable block (ram,0x00e96f48) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetIntentResult(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, string ~r0, string ~r1)
   Golang function info: {@address 021f5c48 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:302
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).GetIntentResult(???, struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*middleware) GetIntentResult(core.Context,
   chat_service.CompletionsParam) (string, string)
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_string_string_
app/internal/router/middleware::app_internal_router_middleware___middleware__GetIntentResult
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
  void *self_00;
  uint oldCap;
  char *pcVar17;
  uint newLen;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar18;
  int iVar19;
  char *pcVar20;
  int iVar21;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar22;
  int *piVar23;
  internal_abi_MapType *piVar24;
  undefined8 uVar25;
  any v;
  any v_00;
  any v_01;
  string val;
  error eVar26;
  string val_00;
  string s;
  string sVar27;
  string sVar28;
  string a2;
  string sVar29;
  string sVar30;
  string a1;
  string sVar31;
  __string elems;
  __string elems_00;
  __byte _Var32;
  __string _Var33;
  multireturn_string_string_ mVar34;
  multireturn_string_string_ mVar35;
  multireturn_string_string_ mVar36;
  multireturn_string_string_ mVar37;
  multireturn_string_string_ mVar38;
  multireturn_string_string_ mVar39;
  multireturn_string_string_ mVar40;
  multireturn___byte_error_ mVar41;
  multireturn_encoding_json_RawMessage_error_int_ mVar42;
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
  struct___Intent_string__json___意图识别_____Category_string__json___类别_____ *local_140;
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
                       Unresolved local var: app/internal/router/middleware.PromptJsonStruct.3
                       promptContent@[???]
                       Unresolved local var: app/internal/router/middleware.RequestModelParam.4
                       params@[???] */
  self_00 = param_2.data;
  pvVar18 = param_2.tab;
  uVar25 = 0;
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
  iVar19 = 0;
  sVar30 = (string)ZEXT816(0);
  oldCap = 0;
  psVar14 = &local_220;
  newLen = 0;
  while( true ) {
    pcVar20 = (char *)sVar30.len;
    pcVar17 = sVar30.str;
    local_220.str = pcVar20;
    local_1b8 = pcVar17;
    if (param_3.Messages.len <= iVar19) break;
    runtime::runtime_duffcopy_004746de(&local_78,param_3.Messages.array);
    sVar12.len = local_200;
    sVar12.str = local_198;
    sVar11.len = local_200;
    sVar11.str = local_198;
    sVar9.len = (int)pcVar20;
    sVar9.str = pcVar17;
    sVar8.len = (int)pcVar20;
    sVar8.str = pcVar17;
    sVar7.len = (int)pcVar20;
    sVar7.str = pcVar17;
    sVar30.len = (int)pcVar20;
    sVar30.str = pcVar17;
    if ((local_70 == 6) && ((sdword)*local_78 == 0x74737973)) {
      if (*(short *)((int)local_78 + 4) != 0x6d65) goto LAB_00e969d3;
    }
    else {
LAB_00e969d3:
      local_1f0 = newLen;
      local_1e8 = oldCap;
      local_1c8 = iVar19;
      local_188 = psVar14;
      local_148 = param_3.Messages.array;
      if ((local_70 == 4) && ((sdword)*local_78 == 0x72657375)) {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e96a97:
          a1 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (local_68->Type).Hash;
          if (uVar1 == 0x778cdb8) {
            if (local_68 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e96a97;
            a1 = *local_60;
          }
          else {
            if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
            goto LAB_00e96a97;
            piVar23 = (int *)local_60->str;
            iVar19 = local_60->len;
            iVar21 = 0;
            a1 = (string)ZEXT816(0);
            local_1d0 = iVar19;
            while( true ) {
              if (iVar19 <= iVar21) break;
              piVar4 = (internal_abi_MapType *)*piVar23;
              if (piVar4 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar4->Type).Hash;
                prVar5 = (runtime_hmap *)piVar23[1];
                local_1d8 = iVar21;
                local_180 = piVar23;
                if (uVar1 == 0x778cdb8) {
                  if (piVar4 == (internal_abi_MapType *)&string___String_type) {
                    a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)prVar5);
                    iVar21 = local_1d8;
                    piVar23 = local_180;
                    iVar19 = local_1d0;
                  }
                }
                else if ((uVar1 == 0x38a195a4) &&
                        (piVar24 = &map_string_interface______Map_type,
                        piVar4 == &map_string_interface______Map_type)) {
                  local_1f8 = a1.len;
                  local_190 = a1.str;
                  runtime::runtime_duffzero_0047438b(&local_f8);
                  runtime::runtime_mapiterinit(piVar24,prVar5,&local_d8);
                  iVar19 = local_1f8;
                  pcVar17 = local_190;
                  while (a1.len = iVar19, a1.str = pcVar17, local_d8.key != (unsafe_Pointer)0x0) {
                    piVar6 = *(internal_abi_Type **)local_d8.elem;
                    if (piVar6 == (internal_abi_Type *)0x0) {
                      sVar31.len = iVar19;
                      sVar31.str = pcVar17;
                    }
                    else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                      a0_03.len = iVar19;
                      a0_03.str = pcVar17;
                      sVar31 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_03,
                                          **(string **)((int)local_d8.elem + 8));
                    }
                    else {
                      sVar31.len = iVar19;
                      sVar31.str = pcVar17;
                    }
                    local_1e0 = sVar31.len;
                    local_158 = sVar31.str;
                    runtime::runtime_mapiternext(&local_d8);
                    iVar19 = local_1e0;
                    pcVar17 = local_158;
                  }
                  iVar21 = local_1d8;
                  piVar23 = local_180;
                  iVar19 = local_1d0;
                }
              }
              piVar23 = piVar23 + 2;
              iVar21 = iVar21 + 1;
            }
          }
        }
        a0_02.len = 6;
        a0_02.str = "human:";
        sVar30 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_02,a1);
        param_3.Messages.array = local_148;
        param_3.Messages.len = local_1c0;
        iVar19 = local_1c8;
        oldCap = local_1e8;
        psVar14 = local_188;
        newLen = local_1f0;
      }
      else {
        sVar30 = sVar9;
        if (local_70 == 9) {
          sVar30 = sVar7;
          if (*local_78 == 0x6e61747369737361) {
            sVar30 = sVar8;
            if ((char)local_78[1] == 't') {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e96b6e:
                a2 = (string)ZEXT816(0);
                sVar12 = sVar11;
              }
              else {
                uVar1 = (local_68->Type).Hash;
                if (uVar1 == 0x778cdb8) {
                  if (local_68 != (internal_abi_SliceType *)&string___String_type)
                  goto LAB_00e96b6e;
                  a2 = *local_60;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
                  goto LAB_00e96b6e;
                  piVar23 = (int *)local_60->str;
                  iVar19 = local_60->len;
                  a2 = (string)ZEXT816(0);
                  iVar21 = 0;
                  local_1d0 = iVar19;
                  while( true ) {
                    local_200 = a2.len;
                    local_198 = a2.str;
                    if (iVar19 <= iVar21) break;
                    piVar4 = (internal_abi_MapType *)*piVar23;
                    if (piVar4 == (internal_abi_MapType *)0x0) {
LAB_00e97894:
                    }
                    else {
                      uVar1 = (piVar4->Type).Hash;
                      prVar5 = (runtime_hmap *)piVar23[1];
                      local_1d8 = iVar21;
                      local_180 = piVar23;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar4 != (internal_abi_MapType *)&string___String_type)
                        goto LAB_00e97894;
                        a2 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a2,*(string *)prVar5);
                        iVar19 = local_1d0;
                        iVar21 = local_1d8;
                        pcVar17 = local_1b8;
                        pcVar20 = local_220.str;
                        piVar23 = local_180;
                      }
                      else {
                        if ((uVar1 != 0x38a195a4) ||
                           (piVar24 = &map_string_interface______Map_type,
                           piVar4 != &map_string_interface______Map_type)) goto LAB_00e97894;
                        runtime::runtime_duffzero_0047438b(&local_f8);
                        runtime::runtime_mapiterinit(piVar24,prVar5,&local_d8);
                        while (a2.len = local_200, a2.str = local_198,
                              local_d8.key != (unsafe_Pointer)0x0) {
                          piVar6 = *(internal_abi_Type **)local_d8.elem;
                          if (piVar6 == (internal_abi_Type *)0x0) {
                            sVar29.len = local_200;
                            sVar29.str = local_198;
                          }
                          else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type))
                          {
                            a0_01.len = local_200;
                            a0_01.str = local_198;
                            sVar29 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_01,
                                                **(string **)((int)local_d8.elem + 8));
                          }
                          else {
                            sVar29.len = local_200;
                            sVar29.str = local_198;
                          }
                          local_200 = sVar29.len;
                          local_198 = sVar29.str;
                          runtime::runtime_mapiternext(&local_d8);
                        }
                        iVar19 = local_1d0;
                        iVar21 = local_1d8;
                        pcVar17 = local_1b8;
                        pcVar20 = local_220.str;
                        piVar23 = local_180;
                      }
                    }
                    piVar23 = piVar23 + 2;
                    iVar21 = iVar21 + 1;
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
              a0_00.len = (int)pcVar20;
              a0_00.str = pcVar17;
              sVar28 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,a1_00,a2);
              local_220.str = (char *)sVar28.len;
              local_1b8 = sVar28.str;
              newLen = local_1f0 + 1;
              if (local_1e8 < newLen) {
                _Var33 = runtime::runtime_growslice
                                   (local_188,newLen,local_1e8,1,&string___String_type);
                oldCap = _Var33.cap;
                newLen = _Var33.len;
                psVar14 = _Var33.array;
                sVar28.len = (int)local_220.str;
                sVar28.str = local_1b8;
              }
              else {
                oldCap = local_1e8;
                psVar14 = local_188;
              }
              psVar14[newLen - 1].len = sVar28.len;
              psVar14[newLen - 1].str = sVar28.str;
              param_3.Messages.array = local_148;
              param_3.Messages.len = local_1c0;
              iVar19 = local_1c8;
              sVar30 = (string)ZEXT816(0);
            }
          }
        }
      }
    }
    param_3.Messages.array = param_3.Messages.array + 1;
    iVar19 = iVar19 + 1;
  }
  if (pcVar20 != (char *)0x0) {
    newLen = newLen + 1;
    if (oldCap < newLen) {
      _Var33 = runtime::runtime_growslice(psVar14,newLen,oldCap,1,&string___String_type);
      oldCap = _Var33.cap;
      newLen = _Var33.len;
      psVar14 = _Var33.array;
      sVar30.len = (int)local_220.str;
      sVar30.str = local_1b8;
    }
    local_220.str = (char *)sVar30.len;
    local_1b8 = sVar30.str;
    pcVar17 = local_1b8;
    psVar14[newLen - 1].len = (int)local_220.str;
    psVar14[newLen - 1].str = pcVar17;
    sVar30.len = (int)local_220.str;
    sVar30.str = local_1b8;
  }
  local_220.str = (char *)sVar30.len;
  local_1b8 = sVar30.str;
  _Var33.len = newLen;
  _Var33.array = psVar14;
  _Var33.cap = oldCap;
  sep.len = 1;
  sep.str = "\n";
  local_1f0 = newLen;
  local_1e8 = oldCap;
  local_188 = psVar14;
  sVar30 = strings::strings_Join(_Var33,sep);
  while( true ) {
    if ((int)local_1f0 < 2) {
      bVar13 = false;
    }
    else {
      iVar15 = runtime::runtime_countrunes(sVar30);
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
    sVar30 = strings::strings_Join(elems,sep_00);
  }
  elems_00.len = local_1f0;
  elems_00.array = local_188;
  elems_00.cap = local_1e8;
  sep_01.len = 1;
  sep_01.str = "\n";
  local_120 = strings::strings_Join(elems_00,sep_01);
  local_130 = &DAT_01101f74;
  uStack_128 = 0x13;
  pvVar16 = runtime::runtime_convT
                      (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type,
                       &local_130);
  v.data = pvVar16;
  v.tab = (interface____itab *)&app_internal_router_middleware_PromptJsonStruct___Struct_type;
  mVar41 = encoding/json::encoding_json_Marshal(v);
  local_210 = mVar41.~r0.len;
  local_1a8 = mVar41.~r0.array;
  local_150 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                          .Type);
  (*local_150)[0].Role.len = 4;
  (*local_150)[0].Role.str = "user";
  sVar30 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1a8,local_210);
  pvVar16 = runtime::runtime_convTstring(sVar30);
  (*local_150)[0].Content.tab = (interface____itab *)&string___String_type;
  (*local_150)[0].Content.data = pvVar16;
  _Var32.len = 1;
  _Var32.array = (uint8 *)local_150;
  _Var32.cap = 1;
  pvVar16 = runtime::runtime_convTslice(_Var32);
  v_00.data = pvVar16;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
  ;
  mVar41 = encoding/json::encoding_json_Marshal(v_00);
  iStack_f0 = mVar41.~r0.cap;
  local_f8 = mVar41.~r0.len;
  local_100 = mVar41.~r0.array;
  local_110 = &DAT_01101f87;
  uStack_108 = 0x13;
  uStack_e0 = 0x200;
  local_e8 = uVar25;
  bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar13) {
    (*pvVar18->Set)(self_00,in_stack_fffffffffffffda0,in_stack_fffffffffffffdb0);
  }
  pvVar16 = runtime::runtime_convT
                      (&app_internal_router_middleware_RequestModelParam___Struct_type.Type,
                       &local_110);
  v_01.data = pvVar16;
  v_01.tab = (interface____itab *)&app_internal_router_middleware_RequestModelParam___Struct_type;
  mVar41 = encoding/json::encoding_json_Marshal(v_01);
  if (mVar41.~r1.tab != (error_itab *)0x0) {
    sVar30 = (*(mVar41.~r1.tab)->Error)(mVar41.~r1.data);
    local_1c0 = sVar30.len;
    local_158 = sVar30.str;
    local_160 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_160)[0].tab = (interface____itab *)&string___String_type;
    (*local_160)[0].data = &gostr_post_intent_completions_marshal_p;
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
    mVar34.~r0.len = 3;
    mVar34.~r0.str = "llm";
    mVar34.~r1 = (string)ZEXT816(0);
    return mVar34;
  }
  eVar10.cap = in_stack_fffffffffffffdc0;
  eVar10.array = (uint8 *)in_stack_fffffffffffffdb0.tab;
  eVar10.len = (int)in_stack_fffffffffffffdb0.data;
  mVar42 = (*((self->llmModelApi).tab)->GetResult)
                     ((self->llmModelApi).data,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffffda0
                      ,eVar10,param_2.tab._0_1_);
  local_220.len = mVar42.~r0.len;
  local_1b0 = mVar42.~r0.array;
  if (mVar42.~r1.tab != (error_itab *)0x0) {
    mVar37.~r0.len = 3;
    mVar37.~r0.str = "llm";
    mVar37.~r1 = (string)ZEXT816(0);
    return mVar37;
  }
  v_02.data = local_138;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  eVar26 = encoding/json::encoding_json_Unmarshal((__byte)mVar42.~r0,v_02);
  if (eVar26.tab != (error_itab *)0x0) {
    local_170 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_170)[0].tab = (interface____itab *)&string___String_type;
    (*local_170)[0].data = &gostr_unmarshal_llm_model_response_err;
    sVar30 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b0,local_220.len);
    pvVar16 = runtime::runtime_convTstring(sVar30);
    (*local_170)[1].tab = (interface____itab *)&string___String_type;
    (*local_170)[1].data = pvVar16;
    args_01.len = 2;
    args_01.array = (interface___ *)local_170;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    mVar36.~r0.len = 3;
    mVar36.~r0.str = "llm";
    mVar36.~r1 = (string)ZEXT816(0);
    return mVar36;
  }
  if ((local_138->Choices).len == 0) {
    local_168 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_168)[0].tab = (interface____itab *)&string___String_type;
    (*local_168)[0].data = &gostr_unmarshal_llm_model_response_cho;
    sVar30 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b0,local_220.len);
    pvVar16 = runtime::runtime_convTstring(sVar30);
    (*local_168)[1].tab = (interface____itab *)&string___String_type;
    (*local_168)[1].data = pvVar16;
    args_00.len = 2;
    args_00.array = (interface___ *)local_168;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    mVar35.~r0.len = 3;
    mVar35.~r0.str = "llm";
    mVar35.~r1 = (string)ZEXT816(0);
    return mVar35;
  }
                    /* Unresolved local var:
                       struct_{_Intent_string_"json:\"意图识别\"";_Category_string_"json:\"类别\""_}
                       * &rstMap@[???] */
  local_140 = runtime::runtime_newobject
                        (&struct___Intent_string__json___意图识别_____Category_string__json___类别________Struct_type
                          .Type);
  (local_140->Intent).str = (char *)0x0;
  (local_140->Category).str = (char *)0x0;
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
        goto LAB_00e97237;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      paVar22 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)psVar14->str;
      iVar19 = psVar14->len;
      iVar21 = 0;
      s = (string)ZEXT816(0);
      local_1c0 = iVar19;
      while( true ) {
        if (iVar19 <= iVar21) break;
        piVar4 = (internal_abi_MapType *)(paVar22->Role).str;
        if (piVar4 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar4->Type).Hash;
          prVar5 = (runtime_hmap *)(paVar22->Role).len;
          local_1c8 = iVar21;
          local_148 = paVar22;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 == (internal_abi_MapType *)&string___String_type) {
              s = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s,*(string *)prVar5);
              iVar21 = local_1c8;
              iVar19 = local_1c0;
              paVar22 = local_148;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar4 == &map_string_interface______Map_type) {
              local_208 = s.len;
              local_1a0 = s.str;
              runtime::runtime_duffzero_0047438b(&local_f8);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar5,&local_d8);
              iVar19 = local_208;
              pcVar17 = local_1a0;
              while (s.len = iVar19, s.str = pcVar17, local_d8.key != (unsafe_Pointer)0x0) {
                piVar6 = *(internal_abi_Type **)local_d8.elem;
                if (piVar6 == (internal_abi_Type *)0x0) {
                  sVar27.len = iVar19;
                  sVar27.str = pcVar17;
                }
                else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                  a0.len = iVar19;
                  a0.str = pcVar17;
                  sVar27 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0,**(string **)((int)local_d8.elem + 8)
                                     );
                }
                else {
                  sVar27.len = iVar19;
                  sVar27.str = pcVar17;
                }
                local_1d0 = sVar27.len;
                local_158 = sVar27.str;
                runtime::runtime_mapiternext(&local_d8);
                iVar19 = local_1d0;
                pcVar17 = local_158;
              }
              iVar21 = local_1c8;
              iVar19 = local_1c0;
              paVar22 = local_148;
            }
          }
        }
        paVar22 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)&paVar22->Content;
        iVar21 = iVar21 + 1;
      }
      goto LAB_00e97237;
    }
  }
  s = (string)ZEXT816(0);
LAB_00e97237:
  _Var32 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s);
  v_03.data = local_140;
  v_03.tab = (interface____itab *)
             &
             _struct___Intent_string__json___意图识别_____Category_string__json___类别________Pointer_type
  ;
  eVar26 = encoding/json::encoding_json_Unmarshal(_Var32,v_03);
  if (eVar26.tab != (error_itab *)0x0) {
    local_178 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_178)[0].tab = (interface____itab *)&string___String_type;
    (*local_178)[0].data = &gostr_unmarshal_llm_model_response_map;
    sVar30 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b0,local_220.len);
    pvVar16 = runtime::runtime_convTstring(sVar30);
    (*local_178)[1].tab = (interface____itab *)&string___String_type;
    (*local_178)[1].data = pvVar16;
    args_02.len = 2;
    args_02.array = (interface___ *)local_178;
    args_02.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
    mVar38.~r0.len = 3;
    mVar38.~r0.str = "llm";
    mVar38.~r1 = (string)ZEXT816(0);
    return mVar38;
  }
  bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if ((!bVar13) && (iVar19 = (local_140->Category).len, iVar19 != 0)) {
    val_00.len = iVar19;
    val_00.str = (local_140->Category).str;
    runtime::runtime_convTstring(val_00);
    (*pvVar18->Set)(self_00,in_stack_fffffffffffffda0,in_stack_fffffffffffffdb0);
  }
  iVar19 = (local_140->Intent).len;
  if (iVar19 != 0) {
    if (iVar19 < 8) {
      bVar13 = false;
    }
    else {
      bVar13 = *(int *)(local_140->Intent).str == 0x7da2b4e79c90e67b;
    }
    if (bVar13) {
      bVar13 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                         ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
      if (!bVar13) {
        (*pvVar18->Set)(self_00,in_stack_fffffffffffffda0,in_stack_fffffffffffffdb0);
      }
      mVar39.~r0.len = 6;
      mVar39.~r0.str = "search";
      mVar39.~r1 = local_140->Category;
      return mVar39;
    }
  }
  mVar40.~r0.len = 3;
  mVar40.~r0.str = "llm";
  mVar40.~r1 = local_140->Category;
  return mVar40;
}

