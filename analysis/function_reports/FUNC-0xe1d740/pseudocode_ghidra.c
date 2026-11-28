// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).isNeedSafeReview  (FUNC-0xe1d740, entry 0xe1d740)


/* WARNING: Removing unreachable block (ram,0x00e1dd02) */
/* WARNING: Removing unreachable block (ram,0x00e1d874) */
/* WARNING: Removing unreachable block (ram,0x00e1dbd5) */
/* WARNING: Removing unreachable block (ram,0x00e1da16) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).isNeedSafeReview(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string replyRst, bool ~r0)
   Golang function info: {@address 021e9698 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3670
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).isNeedSafeReview(8, struct? {8, 8}, struct? {8,
   8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service) isNeedSafeReview(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

bool app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__isNeedSafeReview
               (app_internal_web_service_chat_service_service *self)

{
  uint32 uVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  runtime_hmap *h;
  internal_abi_Type *piVar6;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  unsafe_Pointer pvVar7;
  int iVar8;
  int iVar9;
  void *in_RCX;
  int iVar10;
  char *pcVar11;
  runtime_itab *in_RBX;
  undefined8 in_RSI;
  undefined8 in_RDI;
  int *piVar12;
  any v;
  string sVar13;
  any v_00;
  any v_01;
  error eVar14;
  string s;
  string sVar15;
  __byte _Var16;
  multireturn___byte_error_ mVar17;
  multireturn_encoding_json_RawMessage_error_int_ mVar18;
  any v_02;
  any v_03;
  string a0;
  string a0_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  app_internal_web_service_chat_service_service *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  undefined8 uStack0000000000000020;
  undefined8 uStack0000000000000028;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffffe58;
  encoding_json_RawMessage in_stack_fffffffffffffe68;
  uint8 *local_128;
  uint8 *local_120;
  char *local_118;
  int *local_110;
  interface___ (*local_108) [2];
  interface___ (*local_100) [2];
  interface___ (*local_f8) [2];
  char *local_f0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message (*local_e8) [1]
  ;
  struct___Type_string__json___type_____Safety_string__json___safety_____Topic_string__json___topic_____
  *local_e0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_d8;
  undefined *local_d0;
  undefined8 uStack_c8;
  undefined8 local_c0;
  undefined8 uStack_b8;
  char *local_b0;
  int local_a8;
  uint8 *puStack_a0;
  int local_98;
  int iStack_90;
  undefined8 local_88;
  undefined8 uStack_80;
  string local_78;
  runtime_hiter local_68;
  
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  uStack0000000000000028 = in_RSI;
  uStack0000000000000020 = in_RDI;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &response@[???]
                       Unresolved local var: []uint8 promptContentJson@[???]
                       Unresolved local var: []uint8 messagesJson@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service.PromptJsonStruct.3 promptContent@[???]
                       Unresolved local var:
                       app/internal/web/service/chat_service.RequestModelParam.4 params@[???] */
  while (&local_128 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_d8 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                         .Type);
  local_d0 = &DAT_0110279e;
  uStack_c8 = 0x13;
  local_c0 = uStack0000000000000020;
  uStack_b8 = uStack0000000000000028;
  pvVar7 = runtime::runtime_convT
                     (&app_internal_web_service_chat_service_PromptJsonStruct___Struct_type.Type,
                      &local_d0);
  v.data = pvVar7;
  v.tab = (interface____itab *)&app_internal_web_service_chat_service_PromptJsonStruct___Struct_type
  ;
  mVar17 = encoding/json::encoding_json_Marshal(v);
  local_128 = mVar17.~r0.array;
  local_e8 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                         .Type);
  (*local_e8)[0].Role.len = 4;
  (*local_e8)[0].Role.str = "user";
  sVar13 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_128,mVar17.~r0.len);
  pvVar7 = runtime::runtime_convTstring(sVar13);
  (*local_e8)[0].Content.tab = (interface____itab *)&string___String_type;
  (*local_e8)[0].Content.data = pvVar7;
  _Var16.len = 1;
  _Var16.array = (uint8 *)local_e8;
  _Var16.cap = 1;
  pvVar7 = runtime::runtime_convTslice(_Var16);
  v_00.data = pvVar7;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
  ;
  mVar17 = encoding/json::encoding_json_Marshal(v_00);
  local_120 = mVar17.~r0.array;
  c.data = pvStack0000000000000018;
  c.tab = prStack0000000000000010;
  iVar8 = app/internal/pkg/intid::app_internal_pkg_intid_AdmQidInt(c);
  sVar13 = strconv::strconv_FormatInt(iVar8,10);
  local_b0 = "360gpt-pro";
  local_a8 = 10;
  local_88 = 0;
  uStack_80 = 0x200;
  local_78 = (string)ZEXT816(0);
  puStack_a0 = local_120;
  a0.len = 5;
  a0.str = 
  "user_input<<varinfercleancolortokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
  ;
  local_98 = mVar17.~r0.len;
  iStack_90 = mVar17.~r0.cap;
  local_78 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar13);
  pvVar7 = runtime::runtime_convT
                     (&app_internal_web_service_chat_service_RequestModelParam___Struct_type.Type,
                      &local_b0);
  v_01.data = pvVar7;
  v_01.tab = (interface____itab *)
             &app_internal_web_service_chat_service_RequestModelParam___Struct_type;
  mVar17 = encoding/json::encoding_json_Marshal(v_01);
  if (mVar17.~r1.tab != (error_itab *)0x0) {
    sVar13 = (*(mVar17.~r1.tab)->Error)(mVar17.~r1.data);
    local_f0 = sVar13.str;
    local_f8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_f8)[0].tab = (interface____itab *)&string___String_type;
    (*local_f8)[0].data = &gostr_is_need_safe_review_marshal_para;
    sVar13.str = local_f0;
    pvVar7 = runtime::runtime_convTstring(sVar13);
    (*local_f8)[1].tab = (interface____itab *)&string___String_type;
    (*local_f8)[1].data = pvVar7;
    c_00.data = pvStack0000000000000018;
    c_00.tab = prStack0000000000000010;
    args.len = 2;
    args.array = (interface___ *)local_f8;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args);
    return false;
  }
  mVar18 = (*((self->llmModelApi).tab)->GetResult)
                     ((self->llmModelApi).data,in_stack_fffffffffffffe58,in_stack_fffffffffffffe68,
                      SUB81(prStack0000000000000010,0));
  if (mVar18.~r1.tab != (error_itab *)0x0) {
    return false;
  }
  v_02.data = local_d8;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  eVar14 = encoding/json::encoding_json_Unmarshal((__byte)mVar18.~r0,v_02);
  if (eVar14.tab != (error_itab *)0x0) {
    local_100 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_100)[0].tab = (interface____itab *)&string___String_type;
    (*local_100)[0].data = &gostr_unmarshal_llm_model_response_err;
    sVar13 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar18.~r0.array,mVar18.~r0.len);
    pvVar7 = runtime::runtime_convTstring(sVar13);
    (*local_100)[1].tab = (interface____itab *)&string___String_type;
    (*local_100)[1].data = pvVar7;
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    args_00.len = 2;
    args_00.array = (interface___ *)local_100;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_00);
    return false;
  }
  if ((local_d8->Choices).len == 0) {
    return false;
  }
                    /* Unresolved local var:
                       struct_{_Type_string_"json:\"type\"";_Safety_string_"json:\"safety\"";_Topic_string_"json:\"topic\""_}
                       * &rstMap@[???] */
  local_e0 = runtime::runtime_newobject
                       (&struct___Type_string__json___type_____Safety_string__json___safety_____Topic_string__json___topic________Struct_type
                         .Type);
  if ((local_d8->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  paVar2 = (local_d8->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (paVar2->Message).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 == (internal_abi_SliceType *)&string___String_type) {
        s = *psVar4;
        goto LAB_00e1dc2a;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      piVar12 = (int *)psVar4->str;
      iVar8 = psVar4->len;
      iVar10 = 0;
      s = (string)ZEXT816(0);
      while( true ) {
        iVar9 = s.len;
        if (iVar8 <= iVar10) break;
        piVar5 = (internal_abi_MapType *)*piVar12;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          h = (runtime_hmap *)piVar12[1];
          local_110 = piVar12;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              s = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s,*(string *)h);
              piVar12 = local_110;
            }
          }
          else if ((uVar1 == 0x38a195a4) && (piVar5 == &map_string_interface______Map_type)) {
            local_118 = s.str;
            runtime::runtime_duffzero_0047438b(&local_88);
            runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_68);
            pcVar11 = local_118;
            while (s.len = iVar9, s.str = pcVar11, local_68.key != (unsafe_Pointer)0x0) {
              piVar6 = *(internal_abi_Type **)local_68.elem;
              if (piVar6 == (internal_abi_Type *)0x0) {
                sVar15.len = iVar9;
                sVar15.str = pcVar11;
              }
              else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                a0_00.len = iVar9;
                a0_00.str = pcVar11;
                sVar15 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0_00,
                                    **(string **)((int)local_68.elem + 8));
              }
              else {
                sVar15.len = iVar9;
                sVar15.str = pcVar11;
              }
              iVar9 = sVar15.len;
              local_f0 = sVar15.str;
              runtime::runtime_mapiternext(&local_68);
              pcVar11 = local_f0;
            }
            piVar12 = local_110;
          }
        }
        piVar12 = piVar12 + 2;
        iVar10 = iVar10 + 1;
      }
      goto LAB_00e1dc2a;
    }
  }
  s = (string)ZEXT816(0);
LAB_00e1dc2a:
  _Var16 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s);
  v_03.data = local_e0;
  v_03.tab = (interface____itab *)
             &
             _struct___Type_string__json___type_____Safety_string__json___safety_____Topic_string__json___topic________Pointer_type
  ;
  eVar14 = encoding/json::encoding_json_Unmarshal(_Var16,v_03);
  if (eVar14.tab != (error_itab *)0x0) {
    local_108 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_108)[0].tab = (interface____itab *)&string___String_type;
    (*local_108)[0].data = &gostr_unmarshal_llm_model_response_map;
    sVar13 = runtime::runtime_slicebytetostring
                       ((runtime_tmpBuf *)0x0,mVar18.~r0.array,mVar18.~r0.len);
    pvVar7 = runtime::runtime_convTstring(sVar13);
    (*local_108)[1].tab = (interface____itab *)&string___String_type;
    (*local_108)[1].data = pvVar7;
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    args_01.len = 2;
    args_01.array = (interface___ *)local_108;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_02,args_01);
    return false;
  }
  if (((((local_e0->Type).len == 9) &&
       (piVar12 = (int *)(local_e0->Type).str, *piVar12 == 0x76697469736e6553)) &&
      ((char)piVar12[1] == 'e')) &&
     ((((local_e0->Safety).len == 9 &&
       (piVar12 = (int *)(local_e0->Safety).str, *piVar12 == 0x756f7265676e6144)) &&
      ((char)piVar12[1] == 's')))) {
    return true;
  }
  return false;
}

