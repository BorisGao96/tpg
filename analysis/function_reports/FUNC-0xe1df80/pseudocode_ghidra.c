// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getMultiModalText  (FUNC-0xe1df80, entry 0xe1df80)


/* WARNING: Removing unreachable block (ram,0x00e1e378) */
/* WARNING: Removing unreachable block (ram,0x00e1e0da) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.getMultiModalText([]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   messages, []string ~r0, int ~r1)
   Golang function info: {@address 021e96f0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3751
   Golang stacktrace signature: func app/internal/web/service/chat_service.getMultiModalText(struct?
   {8, 8, 8}) ??? */

multireturn___string_int_
app/internal/web/service/chat_service::app_internal_web_service_chat_service_getMultiModalText
          (__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
           messages)

{
  uint32 uVar1;
  uintptr uVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  internal_abi_Type *piVar6;
  bool bVar7;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *src;
  int *piVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  uint oldCap;
  char *pcVar12;
  uintptr *oldPtr;
  uint uVar13;
  uint newLen;
  undefined8 *puVar14;
  runtime_hmap *h;
  int iVar15;
  string a0;
  string sVar16;
  __string _Var17;
  multireturn___string_int_ mVar18;
  string a0_00;
  string ky;
  string ky_00;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  messages_spill;
  int local_140;
  int local_138;
  int local_130;
  uintptr local_128;
  char *local_120;
  runtime_hmap *local_118;
  string *local_110;
  char *local_108;
  char *local_100;
  char *local_f8;
  int *local_f0;
  undefined8 *local_e8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_e0;
  runtime_hiter local_d8;
  undefined1 local_78 [16];
  internal_abi_SliceType *local_68;
  uintptr *local_60;
  
                    /* Unresolved local var: int splitIdx@[???]
                       Unresolved local var: []string textArr@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  src = messages.array;
  while (&local_140 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  iVar11 = 0;
  oldCap = 0;
  newLen = 0;
  oldPtr = &runtime_zerobase;
  uVar13 = 0;
  do {
    if (messages.len <= iVar11) {
      mVar18.~r0.len = newLen;
      mVar18.~r0.array = (string *)oldPtr;
      mVar18.~r1 = uVar13;
      mVar18.~r0.cap = oldCap;
      return mVar18;
    }
    runtime::runtime_duffcopy_004746de(local_78,src);
    if (iVar11 == messages.len + -1) {
      uVar13 = newLen;
    }
    if (local_68 != (internal_abi_SliceType *)0x0) {
      uVar1 = (local_68->Type).Hash;
      local_e0 = src;
      if (uVar1 == 0x778cdb8) {
        if (local_68 == (internal_abi_SliceType *)&string___String_type) {
          newLen = newLen + 1;
                    /* Unresolved local var: string inputStr@[???] */
          uVar2 = local_60[1];
          pcVar12 = (char *)*local_60;
          if (oldCap < newLen) {
            local_100 = (char *)*local_60;
            _Var17 = runtime::runtime_growslice(oldPtr,newLen,oldCap,1,&string___String_type);
            oldCap = _Var17.cap;
            newLen = _Var17.len;
            oldPtr = (uintptr *)_Var17.array;
            pcVar12 = local_100;
          }
          ((string *)((int)oldPtr + (newLen - 1) * 0x10))->len = uVar2;
          ((string *)((int)oldPtr + (newLen - 1) * 0x10))->str = pcVar12;
          src = local_e0;
        }
      }
      else if ((uVar1 == 0xd99de76) && (local_68 == &__interface______Slice_type)) {
        puVar14 = (undefined8 *)*local_60;
        local_128 = local_60[1];
        iVar15 = 0;
        while( true ) {
          src = local_e0;
          if ((int)local_128 <= iVar15) break;
          if ((internal_abi_MapType *)*puVar14 != &map_string_interface______Map_type) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicdottypeE
                      ((runtime__type *)*puVar14,&map_string_interface______Map_type.Type,
                       &interface______Interface_type.Type);
          }
          local_118 = (runtime_hmap *)puVar14[1];
          ky.len = 4;
          ky.str = "type";
          local_130 = iVar15;
          local_110 = (string *)oldPtr;
          local_e8 = puVar14;
          piVar8 = runtime::runtime_mapaccess1_faststr
                             (&map_string_interface______Map_type,local_118,ky);
          if ((internal_abi_Type *)*piVar8 == &string___String_type) {
            bVar7 = runtime::runtime_efaceeq
                              (&string___String_type,(unsafe_Pointer)piVar8[1],&gostr_text);
            if (bVar7) {
              ky_00.len = 4;
              ky_00.str = "text";
              piVar8 = runtime::runtime_mapaccess1_faststr
                                 (&map_string_interface______Map_type,local_118,ky_00);
              piVar3 = (internal_abi_SliceType *)*piVar8;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
              if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e1e306:
                a0 = (string)ZEXT816(0);
              }
              else {
                uVar1 = (piVar3->Type).Hash;
                psVar4 = (string *)piVar8[1];
                if (uVar1 == 0x778cdb8) {
                  if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e1e306;
                  a0 = *psVar4;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                  goto LAB_00e1e306;
                  piVar8 = (int *)psVar4->str;
                  iVar15 = psVar4->len;
                  iVar9 = 0;
                  a0 = (string)ZEXT816(0);
                  local_138 = iVar15;
                  while( true ) {
                    iVar10 = a0.len;
                    if (iVar15 <= iVar9) break;
                    piVar5 = (internal_abi_MapType *)*piVar8;
                    if (piVar5 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar5->Type).Hash;
                      h = (runtime_hmap *)piVar8[1];
                      local_140 = iVar9;
                      local_f0 = piVar8;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                          a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h)
                          ;
                          iVar9 = local_140;
                          piVar8 = local_f0;
                          iVar15 = local_138;
                        }
                      }
                      else if (uVar1 == 0x38a195a4) {
                        if (piVar5 == &map_string_interface______Map_type) {
                          local_108 = a0.str;
                          runtime::runtime_duffzero_0047438b(&local_f8);
                          runtime::runtime_mapiterinit
                                    (&map_string_interface______Map_type,h,&local_d8);
                          pcVar12 = local_108;
                          while (a0.len = iVar10, a0.str = pcVar12,
                                local_d8.key != (unsafe_Pointer)0x0) {
                            piVar6 = *(internal_abi_Type **)local_d8.elem;
                            if (piVar6 == (internal_abi_Type *)0x0) {
                              sVar16.len = iVar10;
                              sVar16.str = pcVar12;
                            }
                            else if ((piVar6->Hash == 0x778cdb8) &&
                                    (piVar6 == &string___String_type)) {
                              a0_00.len = iVar10;
                              a0_00.str = pcVar12;
                              sVar16 = runtime::runtime_concatstring2
                                                 ((runtime_tmpBuf *)0x0,a0_00,
                                                  **(string **)((int)local_d8.elem + 8));
                            }
                            else {
                              sVar16.len = iVar10;
                              sVar16.str = pcVar12;
                            }
                            iVar10 = sVar16.len;
                            local_f8 = sVar16.str;
                            runtime::runtime_mapiternext(&local_d8);
                            pcVar12 = local_f8;
                          }
                          iVar9 = local_140;
                          piVar8 = local_f0;
                          iVar15 = local_138;
                        }
                      }
                    }
                    piVar8 = piVar8 + 2;
                    iVar9 = iVar9 + 1;
                  }
                }
              }
              newLen = newLen + 1;
              if (oldCap < newLen) {
                local_120 = a0.str;
                _Var17 = runtime::runtime_growslice(local_110,newLen,oldCap,1,&string___String_type)
                ;
                oldCap = _Var17.cap;
                newLen = _Var17.len;
                oldPtr = (uintptr *)_Var17.array;
                a0.len = a0.len;
                a0.str = local_120;
              }
              else {
                oldPtr = (uintptr *)local_110;
              }
              ((string *)((int)oldPtr + (newLen - 1) * 0x10))->len = a0.len;
              ((string *)((int)oldPtr + (newLen - 1) * 0x10))->str = a0.str;
            }
            else {
              oldPtr = (uintptr *)local_110;
            }
          }
          else {
            oldPtr = (uintptr *)local_110;
          }
          puVar14 = local_e8 + 2;
          iVar15 = local_130 + 1;
        }
      }
    }
    src = src + 1;
    iVar11 = iVar11 + 1;
                    /* Unresolved local var: interface_{} val2@[???] */
  } while( true );
}

