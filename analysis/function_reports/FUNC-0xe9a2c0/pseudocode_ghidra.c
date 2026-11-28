// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetIntentResultNew  (FUNC-0xe9a2c0, entry 0xe9a2c0)


/* WARNING: Removing unreachable block (ram,0x00e9ac18) */
/* WARNING: Removing unreachable block (ram,0x00e9af4f) */
/* WARNING: Removing unreachable block (ram,0x00e9ae4c) */
/* WARNING: Removing unreachable block (ram,0x00e9ae09) */
/* WARNING: Removing unreachable block (ram,0x00e9a5e0) */
/* WARNING: Removing unreachable block (ram,0x00e9b24e) */
/* WARNING: Removing unreachable block (ram,0x00e9a80e) */
/* WARNING: Removing unreachable block (ram,0x00e9ad91) */
/* WARNING: Removing unreachable block (ram,0x00e9adc2) */
/* WARNING: Removing unreachable block (ram,0x00e9ab6e) */
/* WARNING: Removing unreachable block (ram,0x00e9a9a2) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetIntentResultNew(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param, string ~r0)
   Golang function info: {@address 021f5e78 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:624
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).GetIntentResultNew(???, struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*middleware) GetIntentResultNew(core.Context,
   chat_service.CompletionsParam) string
   Golang method in type {@address 010d6da0 *middleware.middleware} */

string app/internal/router/middleware::
       app_internal_router_middleware___middleware__GetIntentResultNew
                 (app_internal_router_middleware_middleware *self,
                 v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
                 app_internal_web_service_chat_service_CompletionsParam param_3)

{
  uint32 uVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  runtime_hmap *prVar6;
  internal_abi_Type *piVar7;
  string sVar8;
  string sVar9;
  string sVar10;
  encoding_json_RawMessage eVar11;
  string sVar12;
  string sVar13;
  bool bVar14;
  int iVar16;
  unsafe_Pointer pvVar17;
  char cVar15;
  struct___F_uintptr__X0_string__X1_string__X2___string__X3__middleware_middleware__X4_core_Context__
  *fn;
  void *self_00;
  uint oldCap;
  char *pcVar18;
  uint newLen;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar23;
  uintptr *oldPtr;
  int *piVar24;
  internal_abi_MapType *piVar25;
  undefined8 uVar26;
  string s;
  any v;
  string sVar27;
  any v_00;
  any v_01;
  string val;
  string sVar28;
  error eVar29;
  string sVar30;
  string sVar31;
  string sVar32;
  string s_00;
  string sVar33;
  string sVar34;
  string sVar35;
  string s_01;
  string sVar36;
  string sVar37;
  string a2;
  string sVar38;
  string sVar39;
  string a1;
  string sVar40;
  __string elems;
  __string elems_00;
  __byte _Var41;
  __string _Var42;
  multireturn___byte_error_ mVar43;
  multireturn_encoding_json_RawMessage_error_int_ mVar44;
  string sep;
  string sep_00;
  string sep_01;
  any v_02;
  any v_03;
  string a1_00;
  string sep_02;
  string a0;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  multireturn_float64_error_ mVar45;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string in_stack_fffffffffffffd78;
  interface___ in_stack_fffffffffffffd88;
  int in_stack_fffffffffffffd98;
  int local_238;
  int local_218;
  int local_208;
  uint local_200;
  uint local_1f8;
  int local_1f0;
  int local_1e8;
  int local_1e0;
  int local_1d8;
  int local_1d0;
  char *local_1c8;
  char *local_1c0;
  uint8 *local_1b8;
  uint8 *local_1b0;
  char *local_1a8;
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
  struct___Intent_string__json___意图识别_____ *local_140;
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
                       Unresolved local var: app/internal/router/middleware.PromptJsonStruct.9
                       promptContent@[???]
                       Unresolved local var: app/internal/router/middleware.RequestModelParam.10
                       params@[???] */
  self_00 = param_2.data;
  pvVar19 = param_2.tab;
  uVar26 = 0;
  while (&local_208 <= CURRENT_G.stackguard0) {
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
  local_1d0 = param_3.Messages.len;
  iVar20 = 0;
  oldCap = 0;
  oldPtr = &runtime_zerobase;
  newLen = 0;
  sVar27 = (string)ZEXT816(0);
  while( true ) {
    iVar21 = sVar27.len;
    pcVar18 = sVar27.str;
    local_1c0 = pcVar18;
    if (param_3.Messages.len <= iVar20) break;
    runtime::runtime_duffcopy_004746de(&local_78,param_3.Messages.array);
    sVar13.len = local_218;
    sVar13.str = local_1a0;
    sVar12.len = local_218;
    sVar12.str = local_1a0;
    sVar10.len = iVar21;
    sVar10.str = pcVar18;
    sVar9.len = iVar21;
    sVar9.str = pcVar18;
    sVar8.len = iVar21;
    sVar8.str = pcVar18;
    sVar39.len = iVar21;
    sVar39.str = pcVar18;
    if ((local_70 == 6) && ((sdword)*local_78 == 0x74737973)) {
      if (*(short *)((int)local_78 + 4) != 0x6d65) goto LAB_00e9a3ca;
    }
    else {
LAB_00e9a3ca:
      local_200 = newLen;
      local_1f8 = oldCap;
      local_1d8 = iVar20;
      local_188 = (string *)oldPtr;
      local_148 = param_3.Messages.array;
      if ((local_70 == 4) && ((sdword)*local_78 == 0x72657375)) {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e9a497:
          a1 = (string)ZEXT816(0);
        }
        else {
          uVar1 = (local_68->Type).Hash;
          if (uVar1 == 0x778cdb8) {
            if (local_68 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e9a497;
            a1 = *local_60;
          }
          else {
            if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
            goto LAB_00e9a497;
            piVar24 = (int *)local_60->str;
            iVar20 = local_60->len;
            iVar21 = 0;
            a1 = (string)ZEXT816(0);
            local_1e0 = iVar20;
            while( true ) {
              if (iVar20 <= iVar21) break;
              piVar5 = (internal_abi_MapType *)*piVar24;
              if (piVar5 != (internal_abi_MapType *)0x0) {
                uVar1 = (piVar5->Type).Hash;
                prVar6 = (runtime_hmap *)piVar24[1];
                local_1e8 = iVar21;
                local_180 = piVar24;
                if (uVar1 == 0x778cdb8) {
                  if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                    a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)prVar6);
                    iVar21 = local_1e8;
                    piVar24 = local_180;
                    iVar20 = local_1e0;
                  }
                }
                else if ((uVar1 == 0x38a195a4) &&
                        (piVar25 = &map_string_interface______Map_type,
                        piVar5 == &map_string_interface______Map_type)) {
                  local_198 = a1.str;
                  runtime::runtime_duffzero_0047438b(&local_f8);
                  runtime::runtime_mapiterinit(piVar25,prVar6,&local_d8);
                  iVar20 = a1.len;
                  pcVar18 = local_198;
                  while (a1.len = iVar20, a1.str = pcVar18, local_d8.key != (unsafe_Pointer)0x0) {
                    piVar7 = *(internal_abi_Type **)local_d8.elem;
                    if (piVar7 == (internal_abi_Type *)0x0) {
                      sVar40.len = iVar20;
                      sVar40.str = pcVar18;
                    }
                    else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                      a0_03.len = iVar20;
                      a0_03.str = pcVar18;
                      sVar40 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_03,
                                          **(string **)((int)local_d8.elem + 8));
                    }
                    else {
                      sVar40.len = iVar20;
                      sVar40.str = pcVar18;
                    }
                    local_1f0 = sVar40.len;
                    local_158 = sVar40.str;
                    runtime::runtime_mapiternext(&local_d8);
                    iVar20 = local_1f0;
                    pcVar18 = local_158;
                  }
                  iVar21 = local_1e8;
                  piVar24 = local_180;
                  iVar20 = local_1e0;
                }
              }
              piVar24 = piVar24 + 2;
              iVar21 = iVar21 + 1;
            }
          }
        }
        a0_02.len = 6;
        a0_02.str = "human:";
        sVar39 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0_02,a1);
        param_3.Messages.array = local_148;
        param_3.Messages.len = local_1d0;
        iVar20 = local_1d8;
        oldCap = local_1f8;
        oldPtr = (uintptr *)local_188;
        newLen = local_200;
      }
      else {
        sVar39 = sVar10;
        if (local_70 == 9) {
          sVar39 = sVar8;
          if (*local_78 == 0x6e61747369737361) {
            sVar39 = sVar9;
            if ((char)local_78[1] == 't') {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e9a56e:
                a2 = (string)ZEXT816(0);
                sVar13 = sVar12;
              }
              else {
                uVar1 = (local_68->Type).Hash;
                if (uVar1 == 0x778cdb8) {
                  if (local_68 != (internal_abi_SliceType *)&string___String_type)
                  goto LAB_00e9a56e;
                  a2 = *local_60;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
                  goto LAB_00e9a56e;
                  piVar24 = (int *)local_60->str;
                  iVar20 = local_60->len;
                  a2 = (string)ZEXT816(0);
                  iVar22 = 0;
                  local_1e0 = iVar20;
                  while( true ) {
                    local_218 = a2.len;
                    local_1a0 = a2.str;
                    local_238 = sVar27.len;
                    pcVar18 = sVar27.str;
                    if (iVar20 <= iVar22) break;
                    piVar5 = (internal_abi_MapType *)*piVar24;
                    if (piVar5 == (internal_abi_MapType *)0x0) {
LAB_00e9b40c:
                    }
                    else {
                      uVar1 = (piVar5->Type).Hash;
                      prVar6 = (runtime_hmap *)piVar24[1];
                      local_1e8 = iVar22;
                      local_180 = piVar24;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar5 != (internal_abi_MapType *)&string___String_type)
                        goto LAB_00e9b40c;
                        a2 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,a2,*(string *)prVar6);
                        iVar20 = local_1e0;
                        iVar22 = local_1e8;
                        pcVar18 = local_1c0;
                        iVar21 = local_238;
                        piVar24 = local_180;
                      }
                      else {
                        if ((uVar1 != 0x38a195a4) ||
                           (piVar25 = &map_string_interface______Map_type,
                           piVar5 != &map_string_interface______Map_type)) goto LAB_00e9b40c;
                        runtime::runtime_duffzero_0047438b(&local_f8);
                        runtime::runtime_mapiterinit(piVar25,prVar6,&local_d8);
                        while (a2.len = local_218, a2.str = local_1a0,
                              local_d8.key != (unsafe_Pointer)0x0) {
                          piVar7 = *(internal_abi_Type **)local_d8.elem;
                          if (piVar7 == (internal_abi_Type *)0x0) {
                            sVar38.len = local_218;
                            sVar38.str = local_1a0;
                          }
                          else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type))
                          {
                            a0_01.len = local_218;
                            a0_01.str = local_1a0;
                            sVar38 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_01,
                                                **(string **)((int)local_d8.elem + 8));
                          }
                          else {
                            sVar38.len = local_218;
                            sVar38.str = local_1a0;
                          }
                          local_218 = sVar38.len;
                          local_1a0 = sVar38.str;
                          runtime::runtime_mapiternext(&local_d8);
                        }
                        iVar20 = local_1e0;
                        iVar22 = local_1e8;
                        pcVar18 = local_1c0;
                        iVar21 = local_238;
                        piVar24 = local_180;
                      }
                    }
                    sVar27.len = local_238;
                    sVar27.str = pcVar18;
                    piVar24 = piVar24 + 2;
                    iVar22 = iVar22 + 1;
                  }
                  sVar13 = a2;
                }
              }
              local_218 = sVar13.len;
              local_1a0 = sVar13.str;
              a1_00.len = 8;
              a1_00.str = 
              "\nsystem:%s %s:%d_logger_un-limit48828125infinitystrconv.parsing ParseIntsignal: truncatereadlinkunlinkatopenfdatFuncTypePANIC=%vscavengepollDescrwmutexWrwmutexRtraceBufdeadlockraceFinipanicnilcgocheckrunnable is not  pointer packed=BAD RANK status unknown(trigger= npages= nalloc= nfreed=) errno=[signal GODEBUG= newval= mcount= bytes, , errno=\n-----\n\n stack=[ minLC=  maxpc= \tstack=[ minutes etypes CurveID(DOWNGRD\x01DOWNGRD"
              ;
              a0_00.len = iVar21;
              a0_00.str = pcVar18;
              sVar37 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,a1_00,a2);
              local_1c0 = sVar37.str;
              newLen = local_200 + 1;
              if (local_1f8 < newLen) {
                _Var42 = runtime::runtime_growslice
                                   (local_188,newLen,local_1f8,1,&string___String_type);
                oldCap = _Var42.cap;
                newLen = _Var42.len;
                oldPtr = (uintptr *)_Var42.array;
                sVar37.len = sVar37.len;
                sVar37.str = local_1c0;
              }
              else {
                oldCap = local_1f8;
                oldPtr = (uintptr *)local_188;
              }
              ((string *)((int)oldPtr + (newLen - 1) * 0x10))->len = sVar37.len;
              ((string *)((int)oldPtr + (newLen - 1) * 0x10))->str = sVar37.str;
              param_3.Messages.array = local_148;
              param_3.Messages.len = local_1d0;
              iVar20 = local_1d8;
              sVar39 = (string)ZEXT816(0);
            }
          }
        }
      }
    }
    param_3.Messages.array = param_3.Messages.array + 1;
    iVar20 = iVar20 + 1;
    sVar27 = sVar39;
  }
  if (iVar21 != 0) {
    newLen = newLen + 1;
    if (oldCap < newLen) {
      _Var42 = runtime::runtime_growslice(oldPtr,newLen,oldCap,1,&string___String_type);
      oldCap = _Var42.cap;
      newLen = _Var42.len;
      oldPtr = (uintptr *)_Var42.array;
      sVar27.len = iVar21;
      sVar27.str = local_1c0;
    }
    ((string *)((int)oldPtr + (newLen - 1) * 0x10))->len = sVar27.len;
    ((string *)((int)oldPtr + (newLen - 1) * 0x10))->str = sVar27.str;
  }
  _Var42.len = newLen;
  _Var42.array = (string *)oldPtr;
  _Var42.cap = oldCap;
  sep.len = 1;
  sep.str = "\n";
  local_200 = newLen;
  local_1f8 = oldCap;
  local_188 = (string *)oldPtr;
  s = strings::strings_Join(_Var42,sep);
  while( true ) {
    local_208 = s.len;
                    /* Unresolved local var: struct_{_Intent_string_"json:\"意图识别\""_} *
                       &rstMap@[???]
                       Unresolved local var: string val@[???]
                       Unresolved local var: []string valArr@[???]
                       Unresolved local var: float64 valFloat@[???]
                       Unresolved local var: error err@[???] */
    local_190 = s.str;
    if ((int)local_200 < 2) {
      bVar14 = false;
    }
    else {
      iVar16 = runtime::runtime_countrunes(s);
      bVar14 = 7000 < iVar16;
      s.len = local_208;
      s.str = local_190;
    }
    local_190 = s.str;
    if (!bVar14) break;
    if (local_200 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(1,s.len,0);
    }
    elems.cap = local_1f8 - 1;
    local_200 = local_200 - 1;
    local_188 = (string *)((int)&local_188->str + (uint)((dword)((int)-elems.cap >> 0x3f) & 0x10));
    elems.len = local_200;
    elems.array = local_188;
    sep_00.len = 1;
    sep_00.str = "\n";
    local_1f8 = elems.cap;
    s = strings::strings_Join(elems,sep_00);
  }
  elems_00.len = local_200;
  elems_00.array = local_188;
  elems_00.cap = local_1f8;
  sep_01.len = 1;
  sep_01.str = "\n";
  local_120 = strings::strings_Join(elems_00,sep_01);
  local_130 = &DAT_01101fad;
  uStack_128 = 0x13;
  pvVar17 = runtime::runtime_convT
                      (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type,
                       &local_130);
  v.data = pvVar17;
  v.tab = (interface____itab *)&app_internal_router_middleware_PromptJsonStruct___Struct_type;
  mVar43 = encoding/json::encoding_json_Marshal(v);
  local_1b0 = mVar43.~r0.array;
  local_150 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                          .Type);
  (*local_150)[0].Role.len = 4;
  (*local_150)[0].Role.str = "user";
  sVar27 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b0,mVar43.~r0.len);
  pvVar17 = runtime::runtime_convTstring(sVar27);
  (*local_150)[0].Content.tab = (interface____itab *)&string___String_type;
  (*local_150)[0].Content.data = pvVar17;
  _Var41.len = 1;
  _Var41.array = (uint8 *)local_150;
  _Var41.cap = 1;
  pvVar17 = runtime::runtime_convTslice(_Var41);
  v_00.data = pvVar17;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
  ;
  mVar43 = encoding/json::encoding_json_Marshal(v_00);
  iStack_f0 = mVar43.~r0.cap;
  local_f8 = mVar43.~r0.len;
  local_100 = mVar43.~r0.array;
  local_110 = &DAT_0110b299;
  uStack_108 = 0x1a;
  uStack_e0 = 0x200;
  local_e8 = uVar26;
  bVar14 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar14) {
    (*pvVar19->Set)(self_00,in_stack_fffffffffffffd78,in_stack_fffffffffffffd88);
  }
  pvVar17 = runtime::runtime_convT
                      (&app_internal_router_middleware_RequestModelParam___Struct_type.Type,
                       &local_110);
  v_01.data = pvVar17;
  v_01.tab = (interface____itab *)&app_internal_router_middleware_RequestModelParam___Struct_type;
  mVar43 = encoding/json::encoding_json_Marshal(v_01);
  if (mVar43.~r1.tab != (error_itab *)0x0) {
    sVar27 = (*(mVar43.~r1.tab)->Error)(mVar43.~r1.data);
    local_1d0 = sVar27.len;
    local_158 = sVar27.str;
    local_160 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_160)[0].tab = (interface____itab *)&string___String_type;
    (*local_160)[0].data = &gostr_post_intent_completions_marshal_p;
    val.len = local_1d0;
    val.str = local_158;
    pvVar17 = runtime::runtime_convTstring(val);
    (*local_160)[1].tab = (interface____itab *)&string___String_type;
    (*local_160)[1].data = pvVar17;
    args.len = 2;
    args.array = (interface___ *)local_160;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    sVar28.len = 3;
    sVar28.str = "llm";
    return sVar28;
  }
  eVar11.cap = in_stack_fffffffffffffd98;
  eVar11.array = (uint8 *)in_stack_fffffffffffffd88.tab;
  eVar11.len = (int)in_stack_fffffffffffffd88.data;
  mVar44 = (*((self->llmModelApi).tab)->GetResult)
                     ((self->llmModelApi).data,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffffd78
                      ,eVar11,param_2.tab._0_1_);
  iVar16 = mVar44.~r0.len;
  local_1b8 = mVar44.~r0.array;
  if (mVar44.~r1.tab != (error_itab *)0x0) {
    sVar32.len = 3;
    sVar32.str = "llm";
    return sVar32;
  }
  v_02.data = local_138;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  eVar29 = encoding/json::encoding_json_Unmarshal((__byte)mVar44.~r0,v_02);
  if (eVar29.tab != (error_itab *)0x0) {
    local_170 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_170)[0].tab = (interface____itab *)&string___String_type;
    (*local_170)[0].data = &gostr_unmarshal_llm_model_response_err;
    sVar27 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b8,iVar16);
    pvVar17 = runtime::runtime_convTstring(sVar27);
    (*local_170)[1].tab = (interface____itab *)&string___String_type;
    (*local_170)[1].data = pvVar17;
    args_01.len = 2;
    args_01.array = (interface___ *)local_170;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    sVar31.len = 3;
    sVar31.str = "llm";
    return sVar31;
  }
  if ((local_138->Choices).len == 0) {
    local_168 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_168)[0].tab = (interface____itab *)&string___String_type;
    (*local_168)[0].data = &gostr_unmarshal_llm_model_response_cho;
    sVar27 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b8,iVar16);
    pvVar17 = runtime::runtime_convTstring(sVar27);
    (*local_168)[1].tab = (interface____itab *)&string___String_type;
    (*local_168)[1].data = pvVar17;
    args_00.len = 2;
    args_00.array = (interface___ *)local_168;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    sVar30.len = 3;
    sVar30.str = "llm";
    return sVar30;
  }
  local_140 = runtime::runtime_newobject
                        (&struct___Intent_string__json___意图识别________Struct_type.Type);
  (local_140->Intent).str = (char *)0x0;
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
    psVar4 = (paVar2->Message).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 == (internal_abi_SliceType *)&string___String_type) {
        s_01 = *psVar4;
        goto LAB_00e9ac76;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)psVar4->str;
      iVar20 = psVar4->len;
      iVar21 = 0;
      s_01 = (string)ZEXT816(0);
      local_1d0 = iVar20;
      while( true ) {
        if (iVar20 <= iVar21) break;
        piVar5 = (internal_abi_MapType *)(paVar23->Role).str;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          prVar6 = (runtime_hmap *)(paVar23->Role).len;
          local_1d8 = iVar21;
          local_148 = paVar23;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              s_01 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_01,*(string *)prVar6);
              iVar21 = local_1d8;
              iVar20 = local_1d0;
              paVar23 = local_148;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar5 == &map_string_interface______Map_type) {
              local_1a8 = s_01.str;
              runtime::runtime_duffzero_0047438b(&local_f8);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar6,&local_d8);
              iVar20 = s_01.len;
              pcVar18 = local_1a8;
              while (s_01.len = iVar20, s_01.str = pcVar18, local_d8.key != (unsafe_Pointer)0x0) {
                piVar7 = *(internal_abi_Type **)local_d8.elem;
                if (piVar7 == (internal_abi_Type *)0x0) {
                  sVar36.len = iVar20;
                  sVar36.str = pcVar18;
                }
                else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                  a0.len = iVar20;
                  a0.str = pcVar18;
                  sVar36 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0,**(string **)((int)local_d8.elem + 8)
                                     );
                }
                else {
                  sVar36.len = iVar20;
                  sVar36.str = pcVar18;
                }
                local_1e0 = sVar36.len;
                local_158 = sVar36.str;
                runtime::runtime_mapiternext(&local_d8);
                iVar20 = local_1e0;
                pcVar18 = local_158;
              }
              iVar21 = local_1d8;
              iVar20 = local_1d0;
              paVar23 = local_148;
            }
          }
        }
        paVar23 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)&paVar23->Content;
        iVar21 = iVar21 + 1;
      }
      goto LAB_00e9ac76;
    }
  }
  s_01 = (string)ZEXT816(0);
LAB_00e9ac76:
  _Var41 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_01);
  v_03.data = local_140;
  v_03.tab = (interface____itab *)&_struct___Intent_string__json___意图识别________Pointer_type;
  eVar29 = encoding/json::encoding_json_Unmarshal(_Var41,v_03);
  if (eVar29.tab != (error_itab *)0x0) {
    local_178 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_178)[0].tab = (interface____itab *)&string___String_type;
    (*local_178)[0].data = &gostr_unmarshal_llm_model_response_map;
    sVar27 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_1b8,iVar16);
    pvVar17 = runtime::runtime_convTstring(sVar27);
    (*local_178)[1].tab = (interface____itab *)&string___String_type;
    (*local_178)[1].data = pvVar17;
    args_02.len = 2;
    args_02.array = (interface___ *)local_178;
    args_02.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
    sVar35.len = 3;
    sVar35.str = "llm";
    return sVar35;
  }
  local_1d0 = (local_140->Intent).len;
  if (local_1d0 != 0) {
    local_1c8 = (local_140->Intent).str;
    cVar15 = runtime::runtime_memequal(local_1c8 + local_1d0 + -1,"}",1);
    if (cVar15 == '\0') {
      iVar20 = local_1d0;
    }
    else {
      iVar20 = local_1d0 + -1;
    }
    s_00.len = iVar20;
    s_00.str = local_1c8;
    sep_02.len = 4;
    sep_02.str = "RAG:";
    _Var42 = strings::strings_genSplit(s_00,sep_02,0,-1);
    if (_Var42.len == 2) {
      mVar45 = strconv::strconv_ParseFloat(_Var42.array[1],0x40);
      if (mVar45.~r1.tab == (error_itab *)0x0) {
        fn = runtime::runtime_newobject
                       (&struct___F_uintptr__X0_string__X1_string__X2___string__X3__middleware_middleware__X4_core_Context_____Struct_type
                         .Type);
        fn->F = (uintptr)app_internal_router_middleware___middleware__GetIntentResultNew_func1;
        (fn->X0).len = local_208;
        (fn->X0).str = local_190;
        (fn->X1).len = iVar20;
        (fn->X1).str = local_1c8;
        (fn->X2).len = local_200;
        (fn->X2).cap = local_1f8;
        (fn->X2).array = local_188;
        fn->X3 = self;
        (fn->X4).tab = pvVar19;
        (fn->X4).data = self_00;
        runtime::runtime_newproc((runtime_funcval *)fn);
        if (0.6 <= (double)mVar45.~r0) {
          bVar14 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                             ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
          if (!bVar14) {
            (*pvVar19->Set)(self_00,in_stack_fffffffffffffd78,in_stack_fffffffffffffd88);
          }
          sVar34.len = 6;
          sVar34.str = "search";
          return sVar34;
        }
      }
    }
  }
  sVar33.len = 3;
  sVar33.str = "llm";
  return sVar33;
}

