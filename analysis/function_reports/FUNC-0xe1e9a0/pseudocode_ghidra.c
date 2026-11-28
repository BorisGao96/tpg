// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.trimMessagesImgBase64  (FUNC-0xe1e9a0, entry 0xe1e9a0)


/* WARNING: Removing unreachable block (ram,0x00e1eee2) */
/* WARNING: Removing unreachable block (ram,0x00e1edd6) */
/* WARNING: Removing unreachable block (ram,0x00e1ee2f) */
/* WARNING: Removing unreachable block (ram,0x00e1ee8f) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.trimMessagesImgBase64([]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   messages, []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   ~r0)
   Golang function info: {@address 021e97a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3813
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.trimMessagesImgBase64(struct? {8, 8, 8}) ??? */

__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
app/internal/web/service/chat_service::app_internal_web_service_chat_service_trimMessagesImgBase64
          (__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
           messages)

{
  uint32 uVar1;
  int iVar2;
  int iVar3;
  internal_abi_SliceType *piVar4;
  string *psVar5;
  int iVar6;
  internal_abi_MapType *piVar7;
  internal_abi_Type *piVar8;
  bool bVar9;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar10;
  int *piVar11;
  int iVar12;
  undefined8 *puVar13;
  unsafe_Pointer pvVar14;
  int iVar15;
  int iVar16;
  char *pcVar17;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *src;
  int iVar18;
  int iVar19;
  internal_abi_MapType *t;
  runtime_hmap *prVar20;
  string sVar21;
  string s;
  string s_00;
  string sVar22;
  __string _Var23;
  __byte val;
  string a1;
  string a0;
  string ky;
  string ky_00;
  string substr;
  string ky_01;
  string sep;
  string s_01;
  string s_02;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  messages_spill;
  char *local_118;
  runtime_hmap *local_110;
  undefined8 *local_108;
  char *local_100;
  int *local_f8;
  runtime_hmap *local_f0;
  undefined8 *local_e8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_e0;
  runtime_hiter local_d8;
  undefined1 local_78 [16];
  internal_abi_SliceType *local_68;
  undefined8 *local_60;
  
  paVar10 = messages.array;
  while (&local_118 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: int key@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  iVar18 = 0;
  src = paVar10;
  do {
    if (messages.len <= iVar18) {
      return messages;
    }
    runtime::runtime_duffcopy_004746de(local_78,src);
                    /* Unresolved local var: []interface_{} imageContent@[???] */
    if ((((local_68 != (internal_abi_SliceType *)0x0) &&
         (uVar1 = (local_68->Type).Hash, uVar1 != 0x778cdb8)) && (uVar1 == 0xd99de76)) &&
       (local_68 == &__interface______Slice_type)) {
      puVar13 = (undefined8 *)*local_60;
      iVar2 = local_60[1];
      iVar3 = local_60[2];
      local_108 = puVar13;
      local_e0 = src;
                    /* Unresolved local var: int key2@[???]
                       Unresolved local var: interface_{} val2@[???] */
      for (iVar19 = 0; iVar19 < iVar2; iVar19 = iVar19 + 1) {
        if ((internal_abi_MapType *)*puVar13 != &map_string_interface______Map_type) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicdottypeE
                    ((runtime__type *)*puVar13,&map_string_interface______Map_type.Type,
                     &interface______Interface_type.Type);
        }
        local_f0 = (runtime_hmap *)puVar13[1];
        sVar21.len = 4;
        sVar21.str = "type";
        local_e8 = puVar13;
        piVar11 = runtime::runtime_mapaccess1_faststr
                            (&map_string_interface______Map_type,local_f0,sVar21);
                    /* Unresolved local var: map[string]interface_{} imageContentUrl@[???] */
        if ((((internal_abi_Type *)*piVar11 == &string___String_type) &&
            (bVar9 = runtime::runtime_efaceeq
                               (&string___String_type,(unsafe_Pointer)piVar11[1],&gostr_image_url),
            bVar9)) &&
           (ky.len = 9, ky.str = "image_url",
           piVar11 = runtime::runtime_mapaccess1_faststr
                               (&map_string_interface______Map_type,local_f0,ky),
           (internal_abi_MapType *)*piVar11 == &map_string_interface______Map_type)) {
          local_110 = (runtime_hmap *)piVar11[1];
          ky_00.len = 3;
          ky_00.str = "url";
          piVar11 = runtime::runtime_mapaccess1_faststr
                              (&map_string_interface______Map_type,local_110,ky_00);
          piVar4 = (internal_abi_SliceType *)*piVar11;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00e1ec7e:
            s_00 = (string)ZEXT816(0);
          }
          else {
            uVar1 = (piVar4->Type).Hash;
            psVar5 = (string *)piVar11[1];
            if (uVar1 == 0x778cdb8) {
              if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e1ec7e;
              s_00 = *psVar5;
            }
            else {
              if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type))
              goto LAB_00e1ec7e;
              piVar11 = (int *)psVar5->str;
              iVar6 = psVar5->len;
              iVar15 = 0;
              s_00 = (string)ZEXT816(0);
              while( true ) {
                iVar16 = s_00.len;
                if (iVar6 <= iVar15) break;
                piVar7 = (internal_abi_MapType *)*piVar11;
                if (piVar7 != (internal_abi_MapType *)0x0) {
                  uVar1 = (piVar7->Type).Hash;
                  prVar20 = (runtime_hmap *)piVar11[1];
                  local_f8 = piVar11;
                  if (uVar1 == 0x778cdb8) {
                    if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                      s_00 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,s_00,*(string *)prVar20);
                      piVar11 = local_f8;
                    }
                  }
                  else if ((uVar1 == 0x38a195a4) && (piVar7 == &map_string_interface______Map_type))
                  {
                    local_118 = s_00.str;
                    runtime::runtime_duffzero_0047438b(&local_f8);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar20,&local_d8);
                    pcVar17 = local_118;
                    while (s_00.len = iVar16, s_00.str = pcVar17,
                          local_d8.key != (unsafe_Pointer)0x0) {
                      piVar8 = *(internal_abi_Type **)local_d8.elem;
                      if (piVar8 == (internal_abi_Type *)0x0) {
                        sVar22.len = iVar16;
                        sVar22.str = pcVar17;
                      }
                      else if ((piVar8->Hash == 0x778cdb8) && (piVar8 == &string___String_type)) {
                        a0.len = iVar16;
                        a0.str = pcVar17;
                        sVar22 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0,
                                            **(string **)((int)local_d8.elem + 8));
                      }
                      else {
                        sVar22.len = iVar16;
                        sVar22.str = pcVar17;
                      }
                      iVar16 = sVar22.len;
                      local_100 = sVar22.str;
                      runtime::runtime_mapiternext(&local_d8);
                      pcVar17 = local_100;
                    }
                    piVar11 = local_f8;
                  }
                }
                piVar11 = piVar11 + 2;
                iVar15 = iVar15 + 1;
              }
            }
          }
          substr.len = 0xb;
          substr.str = "data:image/";
          iVar12 = strings::strings_Index(s_00,substr);
          if (-1 < iVar12) {
            ky_01.len = 3;
            ky_01.str = "url";
                    /* Unresolved local var: []string urlArr@[???] */
            piVar11 = runtime::runtime_mapaccess1_faststr
                                (&map_string_interface______Map_type,local_110,ky_01);
            piVar4 = (internal_abi_SliceType *)*piVar11;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00e1ed43:
              s = (string)ZEXT816(0);
            }
            else {
              uVar1 = (piVar4->Type).Hash;
              psVar5 = (string *)piVar11[1];
              if (uVar1 == 0x778cdb8) {
                if (piVar4 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e1ed43;
                s = *psVar5;
              }
              else {
                if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type))
                goto LAB_00e1ed43;
                piVar11 = (int *)psVar5->str;
                iVar6 = psVar5->len;
                s = (string)ZEXT816(0);
                for (iVar15 = 0; iVar15 < iVar6; iVar15 = iVar15 + 1) {
                  piVar7 = (internal_abi_MapType *)*piVar11;
                  if (piVar7 != (internal_abi_MapType *)0x0) {
                    uVar1 = (piVar7->Type).Hash;
                    prVar20 = (runtime_hmap *)piVar11[1];
                    local_f8 = piVar11;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar7 == (internal_abi_MapType *)&string___String_type) {
                        s = runtime::runtime_concatstring2
                                      ((runtime_tmpBuf *)0x0,s,*(string *)prVar20);
                        piVar11 = local_f8;
                      }
                    }
                    else if (uVar1 == 0x38a195a4) {
                      t = &map_string_interface______Map_type;
                      if (piVar7 == &map_string_interface______Map_type) {
                        runtime::runtime_duffzero_0047438b(&local_f8);
                        runtime::runtime_mapiterinit(t,prVar20,&local_d8);
                        while (local_d8.key != (unsafe_Pointer)0x0) {
                          piVar8 = *(internal_abi_Type **)local_d8.elem;
                          if (((piVar8 != (internal_abi_Type *)0x0) && (piVar8->Hash == 0x778cdb8))
                             && (piVar8 == &string___String_type)) {
                            s = runtime::runtime_concatstring2
                                          ((runtime_tmpBuf *)0x0,s,
                                           **(string **)((int)local_d8.elem + 8));
                          }
                          local_100 = s.str;
                          runtime::runtime_mapiternext(&local_d8);
                          s.len = s.len;
                          s.str = local_100;
                        }
                        piVar11 = local_f8;
                      }
                    }
                  }
                  piVar11 = piVar11 + 2;
                }
              }
            }
            sep.len = 8;
            sep.str = ";base64,";
            _Var23 = strings::strings_genSplit(s,sep,0,-1);
            if (_Var23.len == 2) {
              a1.len = 8;
              a1.str = ";base64,";
              sVar21 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,*_Var23.array,a1);
              local_f8 = runtime::runtime_convTstring(sVar21);
              s_01.len = 3;
              s_01.str = "url";
              puVar13 = runtime::runtime_mapassign_faststr
                                  (&map_string_interface______Map_type,local_110,s_01);
              *puVar13 = &string___String_type;
              puVar13[1] = local_f8;
              s_02.len = 9;
              s_02.str = "image_url";
              puVar13 = runtime::runtime_mapassign_faststr
                                  (&map_string_interface______Map_type,local_f0,s_02);
              *puVar13 = &map_string_interface______Map_type;
              puVar13[1] = local_110;
            }
          }
        }
        local_108[iVar19 * 2] = &map_string_interface______Map_type;
                    /* Unresolved local var: map[string]interface_{} imageContentDetail@[???] */
        local_108[iVar19 * 2 + 1] = local_f0;
        puVar13 = local_e8 + 2;
      }
      val.len = iVar2;
      val.array = (uint8 *)local_108;
      val.cap = iVar3;
      pvVar14 = runtime::runtime_convTslice(val);
      paVar10[iVar18].Content._type = (internal_abi_Type *)&__interface______Slice_type;
      paVar10[iVar18].Content.data = pvVar14;
      src = local_e0;
    }
    src = src + 1;
    iVar18 = iVar18 + 1;
  } while( true );
}

