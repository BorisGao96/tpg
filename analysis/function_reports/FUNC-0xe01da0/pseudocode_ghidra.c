// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processVector  (FUNC-0xe01da0, entry 0xe01da0)


/* WARNING: Removing unreachable block (ram,0x00e022e0) */
/* WARNING: Removing unreachable block (ram,0x00e023d1) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processVector(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, sync.Map * dispatchMap,
   app/internal/web/service/chat_service.CompletionsParam param,
   app/internal/web/service/chat_service.CompletionsParam ~r0, string ~r1, error ~r2, int ~r3)
   Golang function info: {@address 021e8b88 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1223
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).processVector(???, struct? {???, ???}, ???) ???
   Golang signature [params_missing, return_info_missing]: func (*service) processVector(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__processVector
          (app_internal_web_service_chat_service_service *self)

{
  uint32 uVar1;
  internal_abi_SliceType *piVar2;
  string *psVar3;
  internal_abi_MapType *piVar4;
  runtime_hmap *prVar5;
  internal_abi_Type *piVar6;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  char cVar7;
  bool bVar8;
  int extraout_RAX;
  int iVar9;
  runtime_hmap *prVar10;
  int *piVar11;
  void *in_RCX;
  char *pcVar12;
  int iVar13;
  int iVar14;
  uint uVar15;
  runtime_itab *in_RBX;
  sync_Map *in_RDI;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *extraout_R8;
  int extraout_R9;
  undefined8 *puVar16;
  bool bVar17;
  undefined8 uVar18;
  undefined8 uVar19;
  string sVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  string sVar21;
  string a0;
  string sVar22;
  __byte _Var23;
  interface___ iVar24;
  interface___ iVar25;
  any v;
  any v_00;
  interface___ iVar26;
  interface___ iVar27;
  interface___ iVar28;
  interface___ iVar29;
  interface___ iVar30;
  interface___ iVar31;
  interface___ iVar32;
  string a0_00;
  string a0_01;
  string a0_02;
  interface___ iVar33;
  app_internal_web_service_chat_service_service *self_spill;
  undefined1 uStack0000000000000010;
  int *in_stack_00000018;
  uint in_stack_00000020;
  undefined1 uStack0000000000000138;
  undefined8 uStack0000000000000160;
  undefined1 uStack0000000000000168;
  undefined1 auStackY_8b0 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffff7d0;
  string in_stack_fffffffffffff7e0;
  undefined1 local_7b0 [384];
  int local_630;
  int local_628;
  int local_620;
  int local_618;
  int local_610;
  int local_608;
  int local_600;
  uint local_5f8;
  char *local_5f0;
  int local_5e8;
  char *local_5e0;
  undefined8 *local_5d8;
  char *local_5d0;
  int *local_5c8;
  sync_Map *local_5c0;
  map_string_string *local_5b8;
  map_string_string *local_5b0;
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult_error_int__x86_64
  *local_5a8;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *local_580;
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_InterventionAnswerResult_error_int__x86_64
  *local_570;
  undefined1 local_558 [32];
  runtime_hiter local_538;
  runtime_hiter local_4d8;
  undefined1 local_478 [16];
  internal_abi_SliceType *local_468;
  undefined8 *local_460;
  undefined1 local_408 [32];
  int *local_3e8;
  int local_3e0;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: bool vectorEnable@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: string vectorContent@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/sensitive_word_repo.InterventionAnswerResult
                       vectorResult@[???] */
  uVar18 = 0;
  uVar19 = 0;
  while (local_7b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  uStack0000000000000160 = uVar18;
  _uStack0000000000000168 = uVar19;
  local_5c0 = in_RDI;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  c_05.data = in_RCX;
  c_05.tab = in_RBX;
  sVar20 = app/internal/pkg/intid::app_internal_pkg_intid_RetrievalWhiteAnswer(c_05);
  if (sVar20.len != 0) {
    iVar24.data = runtime_staticuint64s + 1;
    iVar24.tab = (interface____itab *)&bool___Bool_type;
    iVar29.data = &gostr_2_1;
    iVar29.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(local_5c0,iVar29,iVar24);
    c.data = in_RCX;
    c.tab = in_RBX;
    sVar20 = app/internal/pkg/intid::app_internal_pkg_intid_RetrievalWhiteAnswer(c);
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *)
           sVar20.str;
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_8b0 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: []string vectorEnableApikey@[???] */
    local_630 = local_3e0;
                    /* Unresolved local var: string tmp@[???] */
    iVar9 = 0;
    while( true ) {
      bVar17 = SBORROW8(iVar9,local_630);
      iVar13 = iVar9 - local_630;
      if (local_630 <= iVar9) break;
      local_620 = local_3e8[1];
      local_5e8 = *local_3e8;
      c_00.data = in_RCX;
      c_00.tab = in_RBX;
      local_5f8 = iVar9;
      local_5c8 = local_3e8;
      sVar20 = app/internal/pkg/intid::app_internal_pkg_intid_ApiKeyString(c_00);
      if (sVar20.len < local_620) {
        cVar7 = '\0';
      }
      else {
        cVar7 = runtime::runtime_memequal(sVar20.str,local_5e8);
      }
      if (cVar7 != '\0') {
        bVar17 = SBORROW8(local_5f8,local_630);
        iVar13 = local_5f8 - local_630;
        break;
      }
      local_3e8 = local_5c8 + 2;
      iVar9 = local_5f8 + 1;
    }
    bVar17 = bVar17 != iVar13 < 0;
  }
  else {
    bVar17 = false;
  }
  if ((in_stack_00000020 == 0) || (!bVar17)) {
    iVar25.data = runtime_staticuint64s + 1;
    iVar25.tab = (interface____itab *)&bool___Bool_type;
    iVar30.data = &gostr_2_2;
    iVar30.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(local_5c0,iVar30,iVar25);
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *)
           0x0;
  }
  local_5f8 = in_stack_00000020;
  piVar11 = in_stack_00000018;
  uVar15 = in_stack_00000020;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???]
                       Unresolved local var: []interface_{} imageContent@[???]
                       Unresolved local var: interface_{} val2@[???] */
  for (iVar9 = 0; iVar9 < (int)uVar15; iVar9 = iVar9 + 1) {
    runtime::runtime_duffcopy_004746de(local_478,piVar11);
    if (local_468 == &__interface______Slice_type) {
      puVar16 = (undefined8 *)*local_460;
      local_610 = local_460[1];
      iVar13 = 0;
      local_600 = iVar9;
      local_5c8 = piVar11;
      while( true ) {
        iVar9 = local_600;
        piVar11 = local_5c8;
        if (local_610 <= iVar13) break;
        if ((internal_abi_MapType *)*puVar16 != &map_string_interface______Map_type) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicdottypeE
                    ((runtime__type *)*puVar16,&map_string_interface______Map_type.Type,
                     &interface______Interface_type.Type);
        }
        sVar21.len = 4;
        sVar21.str = "type";
        local_608 = iVar13;
        local_5d8 = puVar16;
        piVar11 = runtime::runtime_mapaccess1_faststr
                            (&map_string_interface______Map_type,(runtime_hmap *)puVar16[1],sVar21);
        if (((internal_abi_Type *)*piVar11 == &string___String_type) &&
           (bVar8 = runtime::runtime_efaceeq
                              (&string___String_type,(unsafe_Pointer)piVar11[1],&gostr_image_url),
           bVar8)) {
          iVar28.data = runtime_staticuint64s + 1;
          iVar28.tab = (interface____itab *)&bool___Bool_type;
          iVar33.data = &gostr_2_2;
          iVar33.tab = (interface____itab *)&string___String_type;
          sync::sync___Map__Swap(local_5c0,iVar33,iVar28);
          runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
          return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_
                  *)0x0;
        }
        puVar16 = local_5d8 + 2;
        iVar13 = local_608 + 1;
        uVar15 = local_5f8;
      }
    }
    piVar11 = piVar11 + 0xe;
  }
  if (in_stack_00000020 <= in_stack_00000020 - 1) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(in_stack_00000020 - 1);
  }
  piVar2 = (internal_abi_SliceType *)in_stack_00000018[in_stack_00000020 * 0xe + -0xc];
  psVar3 = (string *)in_stack_00000018[in_stack_00000020 * 0xe + -0xb];
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar2 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar2->Type).Hash;
    if (uVar1 == 0x778cdb8) {
      if (piVar2 == (internal_abi_SliceType *)&string___String_type) {
        a0 = *psVar3;
        goto LAB_00e0219a;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar2 == &__interface______Slice_type)) {
      piVar11 = (int *)psVar3->str;
      uVar15 = psVar3->len;
      iVar9 = 0;
      a0 = (string)ZEXT816(0);
      local_5f8 = uVar15;
      while( true ) {
        if ((int)uVar15 <= iVar9) break;
        piVar4 = (internal_abi_MapType *)*piVar11;
        if (piVar4 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar4->Type).Hash;
          prVar5 = (runtime_hmap *)piVar11[1];
          local_600 = iVar9;
          local_5c8 = piVar11;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)prVar5);
              iVar9 = local_600;
              uVar15 = local_5f8;
              piVar11 = local_5c8;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar4 == &map_string_interface______Map_type) {
              local_618 = a0.len;
              local_5e0 = a0.str;
              runtime::runtime_duffzero_0047438b(&local_538.startBucket);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar5,&local_4d8);
              iVar9 = local_618;
              pcVar12 = local_5e0;
              while (a0.len = iVar9, a0.str = pcVar12, local_4d8.key != (unsafe_Pointer)0x0) {
                piVar6 = *(internal_abi_Type **)local_4d8.elem;
                if (piVar6 == (internal_abi_Type *)0x0) {
                  sVar22.len = iVar9;
                  sVar22.str = pcVar12;
                }
                else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                  a0_02.len = iVar9;
                  a0_02.str = pcVar12;
                  sVar22 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_02,
                                      **(string **)((int)local_4d8.elem + 8));
                }
                else {
                  sVar22.len = iVar9;
                  sVar22.str = pcVar12;
                }
                local_608 = sVar22.len;
                local_5d0 = sVar22.str;
                runtime::runtime_mapiternext(&local_4d8);
                iVar9 = local_608;
                pcVar12 = local_5d0;
              }
              iVar9 = local_600;
              uVar15 = local_5f8;
              piVar11 = local_5c8;
            }
          }
        }
        piVar11 = piVar11 + 2;
        iVar9 = iVar9 + 1;
      }
      goto LAB_00e0219a;
    }
  }
  a0 = (string)ZEXT816(0);
LAB_00e0219a:
  if (in_stack_00000020 <= in_stack_00000020 - 1) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(in_stack_00000020 - 1);
  }
  if (in_stack_00000018[in_stack_00000020 * 0xe + -0xd] == 6) {
    if (*(sdword *)in_stack_00000018[in_stack_00000020 * 0xe + -0xe] == 0x74737973) {
      if ((short)((sdword *)in_stack_00000018[in_stack_00000020 * 0xe + -0xe])[1] == 0x6d65) {
        c_01.data = in_RCX;
        c_01.tab = in_RBX;
        local_618 = a0.len;
        local_5e0 = a0.str;
        sVar20 = app/internal/pkg/intid::app_internal_pkg_intid_ParamSystemPromptTplParamString
                           (c_01);
        a0.len = local_618;
        a0.str = local_5e0;
        bVar17 = sVar20.len != 0;
      }
      else {
        bVar17 = false;
      }
    }
    else {
      bVar17 = false;
    }
  }
  else {
    bVar17 = false;
  }
  local_618 = a0.len;
  local_5e0 = a0.str;
  if (bVar17) {
                    /* Unresolved local var: map[string]string * &tmp@[???] */
    local_5b0 = runtime::runtime_newobject(&map_string_string___Map_type.Type);
    prVar10 = runtime::runtime_makemap_small();
    *local_5b0 = (map_string_string)prVar10;
    c_04.data = in_RCX;
    c_04.tab = in_RBX;
    sVar20 = app/internal/pkg/intid::app_internal_pkg_intid_ParamSystemPromptTplParamString(c_04);
    _Var23 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar20);
    v_00.data = local_5b0;
    v_00.tab = (interface____itab *)&_map_string_string___Pointer_type;
    encoding/json::encoding_json_Unmarshal(_Var23,v_00);
    a0.len = local_618;
    a0.str = local_5e0;
    prVar5 = *local_5b0;
    if (prVar5 == (runtime_hmap *)0x0) {
      iVar14 = 0;
    }
    else {
      iVar14 = prVar5->count;
    }
    if (0 < iVar14) {
                    /* Unresolved local var: string val@[???] */
      runtime::runtime_duffzero_0047438b(local_558);
      runtime::runtime_mapiterinit(&map_string_string___Map_type,prVar5,&local_538);
      iVar9 = 0;
      pcVar12 = (char *)0x0;
      while (a0.len = local_618, a0.str = local_5e0, local_538.key != (unsafe_Pointer)0x0) {
        a0_00.len = iVar9;
        a0_00.str = pcVar12;
        sVar21 = runtime::runtime_concatstring2
                           ((runtime_tmpBuf *)0x0,a0_00,*(string *)local_538.elem);
        local_628 = sVar21.len;
        local_5f0 = sVar21.str;
        runtime::runtime_mapiternext(&local_538);
        iVar9 = local_628;
        pcVar12 = local_5f0;
      }
    }
  }
  else {
    if (in_stack_00000020 <= in_stack_00000020 - 1) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(in_stack_00000020 - 1);
    }
    if (in_stack_00000018[in_stack_00000020 * 0xe + -0xd] == 4) {
      if (*(sdword *)in_stack_00000018[in_stack_00000020 * 0xe + -0xe] == 0x72657375) {
        c_02.data = in_RCX;
        c_02.tab = in_RBX;
        sVar20 = app/internal/pkg/intid::app_internal_pkg_intid_ParamUserPromptTplParamString(c_02);
        a0.len = local_618;
        a0.str = local_5e0;
        bVar17 = sVar20.len != 0;
      }
      else {
        bVar17 = false;
      }
    }
    else {
      bVar17 = false;
    }
    local_618 = a0.len;
    local_5e0 = a0.str;
    if (bVar17) {
                    /* Unresolved local var: map[string]string * &tmp@[???] */
      local_5b8 = runtime::runtime_newobject(&map_string_string___Map_type.Type);
      prVar10 = runtime::runtime_makemap_small();
      *local_5b8 = (map_string_string)prVar10;
      c_03.data = in_RCX;
      c_03.tab = in_RBX;
      sVar20 = app/internal/pkg/intid::app_internal_pkg_intid_ParamUserPromptTplParamString(c_03);
      _Var23 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sVar20);
      v.data = local_5b8;
      v.tab = (interface____itab *)&_map_string_string___Pointer_type;
      encoding/json::encoding_json_Unmarshal(_Var23,v);
      prVar5 = *local_5b8;
      if (prVar5 == (runtime_hmap *)0x0) {
        iVar14 = 0;
      }
      else {
        iVar14 = prVar5->count;
      }
      if (0 < iVar14) {
                    /* Unresolved local var: string val@[???] */
        runtime::runtime_duffzero_0047438b(local_558);
        runtime::runtime_mapiterinit(&map_string_string___Map_type,prVar5,&local_538);
        iVar9 = 0;
        pcVar12 = (char *)0x0;
        while (local_538.key != (unsafe_Pointer)0x0) {
          a0_01.len = iVar9;
          a0_01.str = pcVar12;
          sVar21 = runtime::runtime_concatstring2
                             ((runtime_tmpBuf *)0x0,a0_01,*(string *)local_538.elem);
          local_628 = sVar21.len;
          local_5f0 = sVar21.str;
          runtime::runtime_mapiternext(&local_538);
          iVar9 = local_628;
          pcVar12 = local_5f0;
        }
      }
      a0.len = local_618;
      a0.str = local_5e0;
    }
  }
  local_618 = a0.len;
  local_5e0 = a0.str;
  local_5a8 = (*((self->sensitiveWord).tab)->InterventionAnswer)
                        ((self->sensitiveWord).data,in_RBX,in_stack_fffffffffffff7d0,
                         in_stack_fffffffffffff7e0);
  local_570 = local_5a8;
  if (extraout_R9 == 0) {
    iVar27.data = runtime_staticuint64s + 1;
    iVar27.tab = (interface____itab *)&bool___Bool_type;
    iVar32.data = &gostr_2_2;
    iVar32.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(local_5c0,iVar32,iVar27);
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *)
           0x0;
  }
  iVar26.data = runtime_staticuint64s + 1;
  iVar26.tab = (interface____itab *)&bool___Bool_type;
  iVar31.data = &gostr_2_1;
  iVar31.tab = (interface____itab *)&string___String_type;
  local_580 = extraout_R8;
  sync::sync___Map__Swap(local_5c0,iVar31,iVar26);
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
  return local_580;
}

