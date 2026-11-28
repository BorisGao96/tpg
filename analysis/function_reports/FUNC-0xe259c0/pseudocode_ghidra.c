// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.needConcat  (FUNC-0xe259c0, entry 0xe259c0)


/* WARNING: Type propagation algorithm not settling */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.needConcat([]*app/pkg/r3labs/sse.Event bufferData, bool
   ~r0)
   Golang function info: {@address 021e9c20 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4457
   Golang stacktrace signature: func app/internal/web/service/chat_service.needConcat(struct? {8, 8,
   8}) ??? */

bool app/internal/web/service/chat_service::app_internal_web_service_chat_service_needConcat
               (___app_pkg_r3labs_sse_Event bufferData)

{
  uint32 uVar1;
  app_pkg_r3labs_sse_Event *paVar2;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *paVar3;
  internal_abi_SliceType *piVar4;
  string *psVar5;
  internal_abi_MapType *piVar6;
  internal_abi_Type *piVar7;
  __byte data;
  bool bVar8;
  char cVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  char *pcVar15;
  unsafe_Pointer pvVar16;
  unsafe_Pointer extraout_RBX;
  uint uVar17;
  uint uVar18;
  char **ppcVar19;
  char *pcVar20;
  runtime_hmap *h;
  error eVar21;
  string s;
  string pattern;
  string a0;
  string sVar22;
  any v;
  string a0_00;
  string substr;
  string substr_00;
  string s_00;
  multireturn_bool_error_ mVar23;
  ___app_pkg_r3labs_sse_Event bufferData_spill;
  char *local_108;
  char *local_100;
  char **local_f8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_f0;
  runtime_hiter local_e8;
  char *local_88;
  undefined8 local_80;
  char *local_78;
  undefined8 local_70;
  undefined *local_68;
  undefined8 local_60;
  char *local_58;
  undefined8 local_50;
  undefined *local_48;
  undefined8 local_40;
  char *local_38;
  undefined8 local_30;
  char *local_28;
  undefined8 local_20;
  char *local_18;
  undefined8 local_10;
  
                    /* Unresolved local var: int idxEnd@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???]
                       Unresolved local var: bool isMatch@[???]
                       Unresolved local var: int idxStart@[???]
                       Unresolved local var: []uint8 lastElem@[???]
                       Unresolved local var: string lastElemContent@[???]
                       Unresolved local var: []string prefixArr@[???] */
  while (&local_f0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (bufferData.len == 0) {
    return false;
  }
  paVar2 = bufferData.array[bufferData.len + -1];
  data.array = (paVar2->Data).array;
  data.len = (paVar2->Data).len;
  data.cap = (paVar2->Data).cap;
  local_f0 = runtime::runtime_newobject
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                         .Type);
  v.data = local_f0;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
  ;
  eVar21 = encoding/json::encoding_json_Unmarshal(data,v);
  pvVar16 = eVar21.data;
  if ((local_f0->Choices).len == 0) {
    return false;
  }
  paVar3 = (local_f0->Choices).array;
  if ((internal_abi_Type *)(paVar3->Delta).Content.tab == &string___String_type) {
    bVar8 = runtime::runtime_efaceeq
                      (&string___String_type,(paVar3->Delta).Content.data,&DAT_01af1490);
    pvVar16 = extraout_RBX;
  }
  else {
    bVar8 = false;
  }
  if (bVar8 != false) {
    return false;
  }
  if ((local_f0->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(0,pvVar16,0);
  }
  paVar3 = (local_f0->Choices).array;
  piVar4 = (internal_abi_SliceType *)(paVar3->Delta).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar4 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar4->Type).Hash;
    psVar5 = (paVar3->Delta).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar4 == (internal_abi_SliceType *)&string___String_type) {
        a0 = *psVar5;
        goto LAB_00e25b10;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar4 == &__interface______Slice_type)) {
      ppcVar19 = (char **)psVar5->str;
      iVar10 = psVar5->len;
      iVar13 = 0;
      a0 = (string)ZEXT816(0);
      while( true ) {
        iVar14 = a0.len;
        if (iVar10 <= iVar13) break;
        piVar6 = (internal_abi_MapType *)*ppcVar19;
        if (piVar6 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar6->Type).Hash;
          h = (runtime_hmap *)ppcVar19[1];
          local_f8 = ppcVar19;
          if (uVar1 == 0x778cdb8) {
            if (piVar6 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h);
              ppcVar19 = local_f8;
            }
          }
          else if ((uVar1 == 0x38a195a4) && (piVar6 == &map_string_interface______Map_type)) {
            local_108 = a0.str;
            runtime::runtime_duffzero_0047438b(&local_108);
            runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_e8);
            pcVar15 = local_108;
            while (a0.len = iVar14, a0.str = pcVar15, local_e8.key != (unsafe_Pointer)0x0) {
              piVar7 = *(internal_abi_Type **)local_e8.elem;
              if (piVar7 == (internal_abi_Type *)0x0) {
                sVar22.len = iVar14;
                sVar22.str = pcVar15;
              }
              else if ((piVar7->Hash == 0x778cdb8) && (piVar7 == &string___String_type)) {
                a0_00.len = iVar14;
                a0_00.str = pcVar15;
                sVar22 = runtime::runtime_concatstring2
                                   ((runtime_tmpBuf *)0x0,a0_00,
                                    **(string **)((int)local_e8.elem + 8));
              }
              else {
                sVar22.len = iVar14;
                sVar22.str = pcVar15;
              }
              iVar14 = sVar22.len;
              local_100 = sVar22.str;
              runtime::runtime_mapiternext(&local_e8);
              pcVar15 = local_100;
            }
            ppcVar19 = local_f8;
          }
        }
        ppcVar19 = ppcVar19 + 2;
        iVar13 = iVar13 + 1;
      }
      goto LAB_00e25b10;
    }
  }
  a0 = (string)ZEXT816(0);
LAB_00e25b10:
  iVar13 = a0.len;
  local_108 = a0.str;
  runtime::runtime_duffzero_00474382(&local_88);
  local_80 = 1;
  local_88 = "<";
  local_70 = 2;
  local_78 = "<<";
  local_60 = 5;
  local_68 = &DAT_010ef2be;
  local_50 = 6;
  local_58 = "<<var_";
  local_40 = 1;
  local_48 = &DAT_01aedb30;
  local_30 = 2;
  local_38 = "va";
  local_20 = 3;
  local_28 = "var";
  local_10 = 4;
  local_18 = "var_";
                    /* Unresolved local var: string val@[???] */
  ppcVar19 = &local_88;
  iVar10 = 0;
  do {
    uVar17 = a0.len;
    if (7 < iVar10) {
      substr.len = 6;
      substr.str = "<<var_";
      iVar11 = strings::strings_LastIndex(a0,substr);
      s.len = iVar13;
      s.str = local_108;
      substr_00.len = 2;
      substr_00.str = ">>";
      iVar12 = strings::strings_LastIndex(s,substr_00);
      if ((-1 < iVar11) && (iVar12 < iVar11)) {
        return true;
      }
      pattern.len = 0x1a;
      pattern.str = "^.*var_[a-zA-Z0-9_]{1,50}$";
      s_00.len = iVar13;
      s_00.str = local_108;
      mVar23 = regexp::regexp_MatchString(pattern,s_00);
      if (mVar23.~r0 == false) {
        return false;
      }
      return true;
    }
    pcVar15 = ppcVar19[1];
    if ((int)pcVar15 <= (int)uVar17) {
      uVar18 = uVar17 - (int)pcVar15;
      if (uVar17 < uVar18) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicSliceB(uVar18,uVar17,uVar17);
      }
      pcVar20 = (char *)(uVar17 - uVar18);
      if (pcVar15 == pcVar20) {
        local_f8 = ppcVar19;
        cVar9 = runtime::runtime_memequal
                          (a0.str + (uVar18 & -(int)pcVar20 >> 0x3f),*ppcVar19,pcVar20);
        a0.len = iVar13;
        a0.str = local_108;
        ppcVar19 = local_f8;
      }
      else {
        cVar9 = '\0';
      }
      if (cVar9 != '\0') {
        return true;
      }
    }
    ppcVar19 = ppcVar19 + 2;
    iVar10 = iVar10 + 1;
  } while( true );
}

