// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.messagesDataMask  (FUNC-0xe1f340, entry 0xe1f340)


/* WARNING: Removing unreachable block (ram,0x00e1f46e) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.messagesDataMask([]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   messages, string input, string mask,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message ~r0)
   Golang function info: {@address 021e97f8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3845
   Golang stacktrace signature: func app/internal/web/service/chat_service.messagesDataMask(struct?
   {8, 8, 8}, struct? {8, 8}, struct? {8, 8}) ??? */

__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
app/internal/web/service/chat_service::app_internal_web_service_chat_service_messagesDataMask
          (__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
           messages,string input,string mask)

{
  uint32 uVar1;
  int iVar2;
  internal_abi_MapType *piVar3;
  internal_abi_SliceType *piVar4;
  string *psVar5;
  internal_abi_Type *piVar6;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar7;
  unsafe_Pointer pvVar8;
  int iVar9;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *src;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int *piVar14;
  internal_abi_MapType *t;
  runtime_hmap *prVar15;
  string sVar16;
  string old;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  messages_spill;
  string input_spill;
  string mask_spill;
  int *local_158;
  int *local_150;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_148;
  char *local_140;
  runtime_hiter local_138;
  runtime_hiter local_d8;
  undefined1 local_78 [16];
  internal_abi_SliceType *local_68;
  string *local_60;
  
  iVar10 = input.len;
  paVar7 = messages.array;
  while (&local_150 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  iVar13 = 0;
  src = paVar7;
  iVar11 = iVar10;
  do {
    if (messages.len <= iVar13) {
      return messages;
    }
    runtime::runtime_duffcopy_004746de(local_78,src);
    if (local_68 != (internal_abi_SliceType *)0x0) {
      uVar1 = (local_68->Type).Hash;
      local_148 = src;
      if (uVar1 == 0x778cdb8) {
        if (local_68 == (internal_abi_SliceType *)&string___String_type) {
          old.len = iVar11;
          old.str = (char *)input.str;
          sVar16 = strings::strings_Replace(*local_60,old,(string)mask,-1);
          pvVar8 = runtime::runtime_convTstring(sVar16);
          paVar7[iVar13].Content._type = (internal_abi_Type *)&string___String_type;
          paVar7[iVar13].Content.data = pvVar8;
          src = local_148;
          iVar11 = iVar10;
        }
      }
      else if ((uVar1 == 0xd99de76) && (local_68 == &__interface______Slice_type)) {
                    /* Unresolved local var: interface_{} val2@[???] */
        piVar14 = (int *)local_60->str;
        iVar2 = local_60->len;
        for (iVar12 = 0; iVar12 < iVar2; iVar12 = iVar12 + 1) {
          piVar3 = (internal_abi_MapType *)*piVar14;
          if (piVar3 != (internal_abi_MapType *)0x0) {
            if (((piVar3->Type).Hash == 0x38a195a4) &&
               (piVar3 == &map_string_interface______Map_type)) {
              prVar15 = (runtime_hmap *)piVar14[1];
                    /* Unresolved local var: string key3@[???]
                       Unresolved local var: interface_{} val3@[???] */
              local_150 = piVar14;
              runtime::runtime_duffzero_0047438b(&local_138.startBucket);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar15,&local_d8);
              while (local_d8.key != (undefined8 *)0x0) {
                if ((*(int *)((int)local_d8.key + 8) == 4) &&
                   (**(sdword **)local_d8.key == 0x74786574)) {
                  piVar4 = *(internal_abi_SliceType **)local_d8.elem;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
                  if (piVar4 == (internal_abi_SliceType *)0x0) {
LAB_00e1f663:
                    sVar16 = (string)ZEXT816(0);
                  }
                  else {
                    uVar1 = (piVar4->Type).Hash;
                    psVar5 = *(string **)((int)local_d8.elem + 8);
                    if (uVar1 == 0x778cdb8) {
                      if (piVar4 != (internal_abi_SliceType *)&string___String_type)
                      goto LAB_00e1f663;
                      sVar16 = *psVar5;
                    }
                    else {
                      if ((uVar1 != 0xd99de76) || (piVar4 != &__interface______Slice_type))
                      goto LAB_00e1f663;
                      piVar14 = (int *)psVar5->str;
                      iVar11 = psVar5->len;
                      sVar16 = (string)ZEXT816(0);
                      for (iVar9 = 0; iVar9 < iVar11; iVar9 = iVar9 + 1) {
                        piVar3 = (internal_abi_MapType *)*piVar14;
                        if (piVar3 != (internal_abi_MapType *)0x0) {
                          uVar1 = (piVar3->Type).Hash;
                          prVar15 = (runtime_hmap *)piVar14[1];
                          local_158 = piVar14;
                          if (uVar1 == 0x778cdb8) {
                            if (piVar3 == (internal_abi_MapType *)&string___String_type) {
                              sVar16 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,sVar16,*(string *)prVar15);
                              piVar14 = local_158;
                            }
                          }
                          else if (uVar1 == 0x38a195a4) {
                            t = &map_string_interface______Map_type;
                            if (piVar3 == &map_string_interface______Map_type) {
                              runtime::runtime_duffzero_0047438b(&local_158);
                              runtime::runtime_mapiterinit(t,prVar15,&local_138);
                              while (local_138.key != (unsafe_Pointer)0x0) {
                                piVar6 = *(internal_abi_Type **)local_138.elem;
                                if (((piVar6 != (internal_abi_Type *)0x0) &&
                                    (piVar6->Hash == 0x778cdb8)) &&
                                   (piVar6 == &string___String_type)) {
                                  sVar16 = runtime::runtime_concatstring2
                                                     ((runtime_tmpBuf *)0x0,sVar16,
                                                      **(string **)((int)local_138.elem + 8));
                                }
                                local_140 = sVar16.str;
                                runtime::runtime_mapiternext(&local_138);
                                sVar16.len = sVar16.len;
                                sVar16.str = local_140;
                              }
                              piVar14 = local_158;
                            }
                          }
                        }
                        piVar14 = piVar14 + 2;
                      }
                    }
                  }
                  sVar16 = strings::strings_Replace(sVar16,(string)input,(string)mask,-1);
                  runtime::runtime_convTstring(sVar16);
                }
                runtime::runtime_mapiternext(&local_d8);
              }
              src = local_148;
              iVar11 = iVar10;
              piVar14 = local_150;
            }
          }
          piVar14 = piVar14 + 2;
        }
      }
    }
    src = src + 1;
    iVar13 = iVar13 + 1;
  } while( true );
}

