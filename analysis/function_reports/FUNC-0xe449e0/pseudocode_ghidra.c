// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.trimMessagesImgBase64  (FUNC-0xe449e0, entry 0xe449e0)


/* WARNING: Removing unreachable block (ram,0x00e44b13) */
/* WARNING: Removing unreachable block (ram,0x00e44e36) */
/* WARNING: Removing unreachable block (ram,0x00e44e8f) */
/* WARNING: Removing unreachable block (ram,0x00e44eef) */
/* DWARF original prototype: void
   app/internal/router/middleware.trimMessagesImgBase64([]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   messages, []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   ~r0)
   Golang function info: {@address 021f0de8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:63
   Golang stacktrace signature: func app/internal/router/middleware.trimMessagesImgBase64(struct?
   {8, 8, 8}) ??? */

__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
app/internal/router/middleware::app_internal_router_middleware_trimMessagesImgBase64
          (__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
           messages)

{
  uint32 uVar1;
  internal_abi_SliceType *piVar2;
  string *psVar3;
  int iVar4;
  internal_abi_MapType *piVar5;
  internal_abi_Type *piVar6;
  bool bVar7;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar8;
  unsafe_Pointer pvVar9;
  int *piVar10;
  int iVar11;
  undefined8 *puVar12;
  int iVar13;
  int iVar14;
  char *pcVar15;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *src;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  internal_abi_MapType *t;
  runtime_hmap *prVar20;
  string sVar21;
  string s;
  string s_00;
  string sVar22;
  __byte val;
  __string _Var23;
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
  
  paVar8 = messages.array;
  while (&local_118 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: int key@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  iVar16 = 0;
  src = paVar8;
  do {
    if (messages.len <= iVar16) {
      return messages;
    }
    runtime::runtime_duffcopy_004746de(local_78,src);
    local_e0 = src;
    if (local_68 == &__interface______Slice_type) {
      puVar12 = (undefined8 *)*local_60;
      iVar19 = local_60[1];
      iVar17 = local_60[2];
      local_108 = puVar12;
                    /* Unresolved local var: int key2@[???]
                       Unresolved local var: interface_{} val2@[???] */
      for (iVar18 = 0; iVar18 < iVar19; iVar18 = iVar18 + 1) {
        if ((internal_abi_MapType *)*puVar12 != &map_string_interface______Map_type) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicdottypeE
                    ((runtime__type *)*puVar12,&map_string_interface______Map_type.Type,
                     &interface______Interface_type.Type);
        }
        local_f0 = (runtime_hmap *)puVar12[1];
        sVar21.len = 4;
        sVar21.str = "type";
        local_e8 = puVar12;
        piVar10 = runtime::runtime_mapaccess1_faststr
                            (&map_string_interface______Map_type,local_f0,sVar21);
                    /* Unresolved local var: map[string]interface_{} imageContentUrl@[???] */
        if ((((internal_abi_Type *)*piVar10 == &string___String_type) &&
            (bVar7 = runtime::runtime_efaceeq
                               (&string___String_type,(unsafe_Pointer)piVar10[1],&gostr_image_url),
            bVar7)) &&
           (ky.len = 9, ky.str = "image_url",
           piVar10 = runtime::runtime_mapaccess1_faststr
                               (&map_string_interface______Map_type,local_f0,ky),
           (internal_abi_MapType *)*piVar10 == &map_string_interface______Map_type)) {
          local_110 = (runtime_hmap *)piVar10[1];
          ky_00.len = 3;
          ky_00.str = "url";
          piVar10 = runtime::runtime_mapaccess1_faststr
                              (&map_string_interface______Map_type,local_110,ky_00);
          piVar2 = (internal_abi_SliceType *)*piVar10;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
          if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e44ce3:
            s_00 = (string)ZEXT816(0);
          }
          else {
            uVar1 = (piVar2->Type).Hash;
            psVar3 = (string *)piVar10[1];
            if (uVar1 == 0x778cdb8) {
              if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e44ce3;
              s_00 = *psVar3;
            }
            else {
              if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type))
              goto LAB_00e44ce3;
              piVar10 = (int *)psVar3->str;
              iVar4 = psVar3->len;
              iVar13 = 0;
              s_00 = (string)ZEXT816(0);
              while( true ) {
                iVar14 = s_00.len;
                if (iVar4 <= iVar13) break;
                piVar5 = (internal_abi_MapType *)*piVar10;
                if (piVar5 != (internal_abi_MapType *)0x0) {
                  uVar1 = (piVar5->Type).Hash;
                  prVar20 = (runtime_hmap *)piVar10[1];
                  local_f8 = piVar10;
                  if (uVar1 == 0x778cdb8) {
                    if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                      s_00 = runtime::runtime_concatstring2
                                       ((runtime_tmpBuf *)0x0,s_00,*(string *)prVar20);
                      piVar10 = local_f8;
                    }
                  }
                  else if ((uVar1 == 0x38a195a4) && (piVar5 == &map_string_interface______Map_type))
                  {
                    local_118 = s_00.str;
                    runtime::runtime_duffzero_0047438b(&local_f8);
                    runtime::runtime_mapiterinit
                              (&map_string_interface______Map_type,prVar20,&local_d8);
                    pcVar15 = local_118;
                    while (s_00.len = iVar14, s_00.str = pcVar15,
                          local_d8.key != (unsafe_Pointer)0x0) {
                      piVar6 = *(internal_abi_Type **)local_d8.elem;
                      if (piVar6 == (internal_abi_Type *)0x0) {
                        sVar22.len = iVar14;
                        sVar22.str = pcVar15;
                      }
                      else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                        a0.len = iVar14;
                        a0.str = pcVar15;
                        sVar22 = runtime::runtime_concatstring2
                                           ((runtime_tmpBuf *)0x0,a0,
                                            **(string **)((int)local_d8.elem + 8));
                      }
                      else {
                        sVar22.len = iVar14;
                        sVar22.str = pcVar15;
                      }
                      iVar14 = sVar22.len;
                      local_100 = sVar22.str;
                      runtime::runtime_mapiternext(&local_d8);
                      pcVar15 = local_100;
                    }
                    piVar10 = local_f8;
                  }
                }
                piVar10 = piVar10 + 2;
                iVar13 = iVar13 + 1;
              }
            }
          }
          substr.len = 0xb;
          substr.str = "data:image/";
          iVar11 = strings::strings_Index(s_00,substr);
          if (-1 < iVar11) {
            ky_01.len = 3;
            ky_01.str = "url";
                    /* Unresolved local var: []string urlArr@[???] */
            piVar10 = runtime::runtime_mapaccess1_faststr
                                (&map_string_interface______Map_type,local_110,ky_01);
            piVar2 = (internal_abi_SliceType *)*piVar10;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            if (piVar2 == (internal_abi_SliceType *)0x0) {
LAB_00e44da3:
              s = (string)ZEXT816(0);
            }
            else {
              uVar1 = (piVar2->Type).Hash;
              psVar3 = (string *)piVar10[1];
              if (uVar1 == 0x778cdb8) {
                if (piVar2 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e44da3;
                s = *psVar3;
              }
              else {
                if ((uVar1 != 0xd99de76) || (piVar2 != &__interface______Slice_type))
                goto LAB_00e44da3;
                piVar10 = (int *)psVar3->str;
                iVar4 = psVar3->len;
                s = (string)ZEXT816(0);
                for (iVar13 = 0; iVar13 < iVar4; iVar13 = iVar13 + 1) {
                  piVar5 = (internal_abi_MapType *)*piVar10;
                  if (piVar5 != (internal_abi_MapType *)0x0) {
                    uVar1 = (piVar5->Type).Hash;
                    prVar20 = (runtime_hmap *)piVar10[1];
                    local_f8 = piVar10;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar5 == (internal_abi_MapType *)&string___String_type) {
                        s = runtime::runtime_concatstring2
                                      ((runtime_tmpBuf *)0x0,s,*(string *)prVar20);
                        piVar10 = local_f8;
                      }
                    }
                    else if (uVar1 == 0x38a195a4) {
                      t = &map_string_interface______Map_type;
                      if (piVar5 == &map_string_interface______Map_type) {
                        runtime::runtime_duffzero_0047438b(&local_f8);
                        runtime::runtime_mapiterinit(t,prVar20,&local_d8);
                        while (local_d8.key != (unsafe_Pointer)0x0) {
                          piVar6 = *(internal_abi_Type **)local_d8.elem;
                          if (((piVar6 != (internal_abi_Type *)0x0) && (piVar6->Hash == 0x778cdb8))
                             && (piVar6 == &string___String_type)) {
                            s = runtime::runtime_concatstring2
                                          ((runtime_tmpBuf *)0x0,s,
                                           **(string **)((int)local_d8.elem + 8));
                          }
                          local_100 = s.str;
                          runtime::runtime_mapiternext(&local_d8);
                          s.len = s.len;
                          s.str = local_100;
                        }
                        piVar10 = local_f8;
                      }
                    }
                  }
                  piVar10 = piVar10 + 2;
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
              puVar12 = runtime::runtime_mapassign_faststr
                                  (&map_string_interface______Map_type,local_110,s_01);
              *puVar12 = &string___String_type;
              puVar12[1] = local_f8;
              s_02.len = 9;
              s_02.str = "image_url";
              puVar12 = runtime::runtime_mapassign_faststr
                                  (&map_string_interface______Map_type,local_f0,s_02);
              *puVar12 = &map_string_interface______Map_type;
              puVar12[1] = local_110;
            }
          }
        }
        local_108[iVar18 * 2] = &map_string_interface______Map_type;
                    /* Unresolved local var: map[string]interface_{} imageContentDetail@[???] */
        local_108[iVar18 * 2 + 1] = local_f0;
        puVar12 = local_e8 + 2;
      }
      puVar12 = local_108;
    }
    else {
      iVar19 = 0;
      iVar17 = 0;
      puVar12 = (undefined8 *)0x0;
    }
    val.len = iVar19;
    val.array = (uint8 *)puVar12;
    val.cap = iVar17;
    pvVar9 = runtime::runtime_convTslice(val);
    paVar8[iVar16].Content._type = (internal_abi_Type *)&__interface______Slice_type;
                    /* Unresolved local var: []interface_{} imageContent@[???] */
    paVar8[iVar16].Content.data = pvVar9;
    src = local_e0 + 1;
    iVar16 = iVar16 + 1;
  } while( true );
}

