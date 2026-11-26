// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.getMultiModalText  (FUNC-0xe646c0, entry 0xe646c0)


/* WARNING: Removing unreachable block (ram,0x00e64a98) */
/* WARNING: Removing unreachable block (ram,0x00e64805) */
/* DWARF original prototype: void
   app/internal/router/middleware.getMultiModalText([]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   messages, []string ~r0)
   Golang function info: {@address 021f2ca0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:643
   Golang stacktrace signature: func app/internal/router/middleware.getMultiModalText(struct? {8, 8,
   8}) ??? */

__string app/internal/router/middleware::app_internal_router_middleware_getMultiModalText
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
  uint oldCap;
  char *pcVar11;
  uintptr *oldPtr;
  uint newLen;
  undefined8 *puVar12;
  runtime_hmap *h;
  int iVar13;
  string a0;
  string sVar14;
  __string _Var15;
  __string _Var16;
  string ky;
  string ky_00;
  string a0_00;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  messages_spill;
  int local_138;
  uintptr local_130;
  int local_128;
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
  
                    /* Unresolved local var: []string textArr@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  src = messages.array;
  while (&local_138 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  iVar10 = 0;
  oldCap = 0;
  oldPtr = &runtime_zerobase;
  newLen = 0;
  do {
    if (messages.len <= iVar10) {
      _Var16.len = newLen;
      _Var16.array = (string *)oldPtr;
      _Var16.cap = oldCap;
      return _Var16;
    }
    runtime::runtime_duffcopy_004746de(local_78,src);
    if (local_68 != (internal_abi_SliceType *)0x0) {
      uVar1 = (local_68->Type).Hash;
      local_128 = iVar10;
      local_e0 = src;
      if (uVar1 == 0x778cdb8) {
        if (local_68 == (internal_abi_SliceType *)&string___String_type) {
          newLen = newLen + 1;
                    /* Unresolved local var: string inputStr@[???] */
          uVar2 = local_60[1];
          pcVar11 = (char *)*local_60;
          if (oldCap < newLen) {
            local_100 = (char *)*local_60;
            _Var15 = runtime::runtime_growslice(oldPtr,newLen,oldCap,1,&string___String_type);
            oldCap = _Var15.cap;
            newLen = _Var15.len;
            oldPtr = (uintptr *)_Var15.array;
            pcVar11 = local_100;
          }
          ((string *)((int)oldPtr + (newLen - 1) * 0x10))->len = uVar2;
          ((string *)((int)oldPtr + (newLen - 1) * 0x10))->str = pcVar11;
          src = local_e0;
          iVar10 = local_128;
        }
      }
      else if ((uVar1 == 0xd99de76) && (local_68 == &__interface______Slice_type)) {
        puVar12 = (undefined8 *)*local_60;
        local_130 = local_60[1];
        iVar13 = 0;
        while( true ) {
          src = local_e0;
          iVar10 = local_128;
          if ((int)local_130 <= iVar13) break;
          if ((internal_abi_MapType *)*puVar12 != &map_string_interface______Map_type) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicdottypeE
                      ((runtime__type *)*puVar12,&map_string_interface______Map_type.Type,
                       &interface______Interface_type.Type);
          }
          local_118 = (runtime_hmap *)puVar12[1];
          ky.len = 4;
          ky.str = "type";
          local_138 = iVar13;
          local_110 = (string *)oldPtr;
          local_e8 = puVar12;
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
LAB_00e64a24:
                a0 = (string)ZEXT816(0);
              }
              else {
                uVar1 = (piVar3->Type).Hash;
                psVar4 = (string *)piVar8[1];
                if (uVar1 == 0x778cdb8) {
                  if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e64a24;
                  a0 = *psVar4;
                }
                else {
                  if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type))
                  goto LAB_00e64a24;
                  piVar8 = (int *)psVar4->str;
                  iVar10 = psVar4->len;
                  iVar13 = 0;
                  a0 = (string)ZEXT816(0);
                  while( true ) {
                    iVar9 = a0.len;
                    if (iVar10 <= iVar13) break;
                    piVar5 = (internal_abi_MapType *)*piVar8;
                    if (piVar5 != (internal_abi_MapType *)0x0) {
                      uVar1 = (piVar5->Type).Hash;
                      h = (runtime_hmap *)piVar8[1];
                      local_f0 = piVar8;
                      if (uVar1 == 0x778cdb8) {
                        if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                          a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h)
                          ;
                          piVar8 = local_f0;
                        }
                      }
                      else if ((uVar1 == 0x38a195a4) &&
                              (piVar5 == &map_string_interface______Map_type)) {
                        local_108 = a0.str;
                        runtime::runtime_duffzero_0047438b(&local_f8);
                        runtime::runtime_mapiterinit
                                  (&map_string_interface______Map_type,h,&local_d8);
                        pcVar11 = local_108;
                        while (a0.len = iVar9, a0.str = pcVar11, local_d8.key != (unsafe_Pointer)0x0
                              ) {
                          piVar6 = *(internal_abi_Type **)local_d8.elem;
                          if (piVar6 == (internal_abi_Type *)0x0) {
                            sVar14.len = iVar9;
                            sVar14.str = pcVar11;
                          }
                          else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type))
                          {
                            a0_00.len = iVar9;
                            a0_00.str = pcVar11;
                            sVar14 = runtime::runtime_concatstring2
                                               ((runtime_tmpBuf *)0x0,a0_00,
                                                **(string **)((int)local_d8.elem + 8));
                          }
                          else {
                            sVar14.len = iVar9;
                            sVar14.str = pcVar11;
                          }
                          iVar9 = sVar14.len;
                          local_f8 = sVar14.str;
                          runtime::runtime_mapiternext(&local_d8);
                          pcVar11 = local_f8;
                        }
                        piVar8 = local_f0;
                      }
                    }
                    piVar8 = piVar8 + 2;
                    iVar13 = iVar13 + 1;
                  }
                }
              }
              newLen = newLen + 1;
              if (oldCap < newLen) {
                local_120 = a0.str;
                _Var15 = runtime::runtime_growslice(local_110,newLen,oldCap,1,&string___String_type)
                ;
                oldCap = _Var15.cap;
                newLen = _Var15.len;
                oldPtr = (uintptr *)_Var15.array;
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
          puVar12 = local_e8 + 2;
          iVar13 = local_138 + 1;
        }
      }
    }
    src = src + 1;
    iVar10 = iVar10 + 1;
                    /* Unresolved local var: interface_{} val2@[???] */
  } while( true );
}

