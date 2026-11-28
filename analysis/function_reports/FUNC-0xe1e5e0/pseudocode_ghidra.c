// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.getImgUrl  (FUNC-0xe1e5e0, entry 0xe1e5e0)


/* WARNING: Removing unreachable block (ram,0x00e1e928) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.getImgUrl([]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
   messages, []string ~r0, int ~r1)
   Golang function info: {@address 021e9748 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3773
   Golang stacktrace signature: func app/internal/web/service/chat_service.getImgUrl(struct? {8, 8,
   8}) ??? */

multireturn___string_int_
app/internal/web/service/chat_service::app_internal_web_service_chat_service_getImgUrl
          (__app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
           messages)

{
  int iVar1;
  runtime_hmap *h;
  uintptr uVar2;
  bool bVar3;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *src;
  int *piVar4;
  undefined8 *puVar5;
  int iVar6;
  uint oldCap;
  uint newLen;
  int iVar7;
  uintptr *puVar8;
  uint uVar9;
  char *pcVar10;
  __string _Var11;
  multireturn___string_int_ mVar12;
  string ky;
  string ky_00;
  string ky_01;
  string ky_02;
  string ky_03;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  messages_spill;
  string *local_a0;
  runtime_hmap *local_98;
  char *local_90;
  undefined8 *local_88;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_80;
  undefined1 local_78 [16];
  internal_abi_SliceType *local_68;
  undefined8 *local_60;
  
                    /* Unresolved local var: int splitIdx@[???]
                       Unresolved local var: []string imageUrlArr@[???] */
  src = messages.array;
  while (&local_a0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  iVar6 = 0;
  newLen = 0;
  oldCap = 0;
  puVar8 = &runtime_zerobase;
  uVar9 = 0;
  do {
    if (messages.len <= iVar6) {
      mVar12.~r0.len = newLen;
      mVar12.~r0.array = (string *)puVar8;
      mVar12.~r1 = uVar9;
      mVar12.~r0.cap = oldCap;
      return mVar12;
    }
    runtime::runtime_duffcopy_004746de(local_78,src);
    if (iVar6 == messages.len + -1) {
      uVar9 = newLen;
    }
    if (local_68 == &__interface______Slice_type) {
      puVar5 = (undefined8 *)*local_60;
      iVar1 = local_60[1];
      local_80 = src;
      for (iVar7 = 0; src = local_80, iVar7 < iVar1; iVar7 = iVar7 + 1) {
        if ((internal_abi_MapType *)*puVar5 != &map_string_interface______Map_type) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicdottypeE
                    ((runtime__type *)*puVar5,&map_string_interface______Map_type.Type,
                     &interface______Interface_type.Type);
        }
        h = (runtime_hmap *)puVar5[1];
        ky.len = 4;
        ky.str = "type";
        local_a0 = (string *)puVar8;
        local_88 = puVar5;
        piVar4 = runtime::runtime_mapaccess1_faststr(&map_string_interface______Map_type,h,ky);
        if ((internal_abi_Type *)*piVar4 == &string___String_type) {
          bVar3 = runtime::runtime_efaceeq
                            (&string___String_type,(unsafe_Pointer)piVar4[1],&gostr_image_url);
          if (bVar3) {
            ky_00.len = 9;
            ky_00.str = "image_url";
            piVar4 = runtime::runtime_mapaccess1_faststr
                               (&map_string_interface______Map_type,h,ky_00);
            if (*piVar4 == 0) {
              puVar8 = (uintptr *)local_a0;
            }
            else {
              ky_01.len = 9;
              ky_01.str = "image_url";
              piVar4 = runtime::runtime_mapaccess1_faststr
                                 (&map_string_interface______Map_type,h,ky_01);
              if ((internal_abi_MapType *)*piVar4 == &map_string_interface______Map_type) {
                local_98 = (runtime_hmap *)piVar4[1];
              }
              else {
                local_98 = (runtime_hmap *)0x0;
              }
              ky_02.len = 3;
              ky_02.str = "url";
              piVar4 = runtime::runtime_mapaccess1_faststr
                                 (&map_string_interface______Map_type,local_98,ky_02);
              if (*piVar4 == 0) {
                puVar8 = (uintptr *)local_a0;
              }
              else {
                ky_03.len = 3;
                ky_03.str = "url";
                puVar5 = runtime::runtime_mapaccess1_faststr
                                   (&map_string_interface______Map_type,local_98,ky_03);
                if ((runtime__type *)*puVar5 != &string___String_type) {
                    /* WARNING: Subroutine does not return */
                  runtime::runtime_panicdottypeE
                            ((runtime__type *)*puVar5,&string___String_type,
                             &interface______Interface_type.Type);
                }
                newLen = newLen + 1;
                pcVar10 = *(char **)puVar5[1];
                uVar2 = ((uintptr *)puVar5[1])[1];
                if (oldCap < newLen) {
                  local_90 = pcVar10;
                  _Var11 = runtime::runtime_growslice
                                     (local_a0,newLen,oldCap,1,&string___String_type);
                  oldCap = _Var11.cap;
                  newLen = _Var11.len;
                  puVar8 = (uintptr *)_Var11.array;
                  pcVar10 = local_90;
                }
                else {
                  puVar8 = (uintptr *)local_a0;
                }
                ((string *)((int)puVar8 + (newLen - 1) * 0x10))->len = uVar2;
                ((string *)((int)puVar8 + (newLen - 1) * 0x10))->str = pcVar10;
              }
            }
          }
          else {
            puVar8 = (uintptr *)local_a0;
          }
        }
        else {
          puVar8 = (uintptr *)local_a0;
        }
        puVar5 = local_88 + 2;
      }
    }
    src = src + 1;
    iVar6 = iVar6 + 1;
                    /* Unresolved local var: []interface_{} imageContent@[???]
                       Unresolved local var: interface_{} val2@[???]
                       Unresolved local var: map[string]interface_{} imageUrl@[???] */
  } while( true );
}

