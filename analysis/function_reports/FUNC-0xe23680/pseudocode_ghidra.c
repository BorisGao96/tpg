// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream  (FUNC-0xe23680, entry 0xe23680)


/* WARNING: Removing unreachable block (ram,0x00e23be4) */
/* WARNING: Removing unreachable block (ram,0x00e2391a) */
/* WARNING: Removing unreachable block (ram,0x00e23a20) */
/* WARNING: Removing unreachable block (ram,0x00e23c25) */
/* WARNING: Removing unreachable block (ram,0x00e23eac) */
/* WARNING: Removing unreachable block (ram,0x00e23e09) */
/* WARNING: Removing unreachable block (ram,0x00e2394d) */
/* WARNING: Removing unreachable block (ram,0x00e23a6f) */
/* WARNING: Removing unreachable block (ram,0x00e23f25) */
/* WARNING: Removing unreachable block (ram,0x00e23b6f) */
/* WARNING: Removing unreachable block (ram,0x00e23e60) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, encoding/json.RawMessage answer, bool
   ~r0, bool ~r1, encoding/json.RawMessage ~r2, error ~r3, int ~r4)
   Golang function info: {@address 021e99e0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4244
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream(8, struct?
   {8, 8}, struct? {8, 8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   processSensitiveAnswerNewForNotStream(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_bool_bool_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream
          (app_internal_web_service_chat_service_service *self)

{
  byte bVar1;
  uint32 uVar2;
  internal_abi_MapType *piVar3;
  runtime_hmap *h;
  internal_abi_Type *piVar4;
  __byte data;
  string sVar5;
  string sVar6;
  int iVar7;
  unsafe_Pointer pvVar8;
  uint8 *puVar9;
  struct___F_uintptr__X0_func_int___X1_int__ *fn;
  unsafe_Pointer in_RCX;
  uint uVar10;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  uint newLen;
  int in_RSI;
  int iVar12;
  uint8 *in_RDI;
  int iVar13;
  int iVar14;
  uint in_R8;
  char *pcVar15;
  uint uVar16;
  byte *pbVar17;
  int *piVar18;
  internal_abi_MapType *t;
  undefined8 uVar19;
  undefined8 uVar20;
  string sVar21;
  string sVar22;
  any v;
  string a1;
  string sVar23;
  __rune _Var24;
  __app_internal_web_service_chat_service_SensitiveAnswerRst _Var25;
  runtime_slice rVar26;
  multireturn___byte_error_ mVar27;
  any v_00;
  multireturn_bool_bool_encoding_json_RawMessage_error_int_ mVar28;
  multireturn_bool_bool_encoding_json_RawMessage_error_int_ mVar29;
  multireturn_bool_bool_encoding_json_RawMessage_error_int_ mVar30;
  string a0;
  string s;
  string a0_00;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000010;
  unsafe_Pointer pvStack0000000000000018;
  uint8 *puStack0000000000000020;
  int iStack0000000000000028;
  uint uStack0000000000000030;
  int local_1c8;
  int local_1b0;
  int local_1a8;
  int local_1a0;
  undefined8 *local_198;
  char *local_190;
  char *local_188;
  char *local_180;
  int *local_178;
  struct___F_uintptr__X0__sync_WaitGroup__X1____int32__X2__chat_service_service__X3_core_Context__X4___chat_service_SensitiveAnswerRst__X5__int__X6__string__X7__string__
  *local_170;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *local_168;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_160;
  sync_WaitGroup *local_158;
  string *local_150;
  __int32 *local_148;
  string *local_140;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_138;
  int *local_130;
  undefined8 local_128;
  undefined8 uStack_120;
  undefined8 local_118;
  undefined8 uStack_110;
  undefined8 local_108;
  undefined8 uStack_100;
  runtime_hiter local_f8;
  undefined1 local_98 [16];
  internal_abi_SliceType *local_88;
  string *local_80;
  string local_78;
  
  uVar19 = 0;
  uVar20 = 0;
  pvStack0000000000000018 = in_RCX;
  pvStack0000000000000010 = in_RBX;
  iStack0000000000000028 = in_RSI;
  puStack0000000000000020 = in_RDI;
  uStack0000000000000030 = in_R8;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &messages@[???]
                       Unresolved local var: string * &msgContent@[???]
                       Unresolved local var: string * &reasoningContent@[???]
                       Unresolved local var: string questionAll@[???]
                       Unresolved local var: string reasoningContentAll@[???]
                       Unresolved local var:
                       [][]app/internal/web/service/chat_service.SensitiveAnswerRst.6
                       sensitiveRstAll@[???]
                       Unresolved local var: encoding/json.RawMessage answerNew@[DW_OP_reg5(RDI);
                       DW_OP_piece: 8; DW_OP_reg5(RDI); DW_OP_piece: 8; DW_OP_reg4(RSI);
                       DW_OP_piece: 8; DW_OP_reg8(R8); DW_OP_piece: 8]
                       Unresolved local var: []uint8 answerTmp@[???]
                       Unresolved local var: error err@[???] */
  while (&local_1b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_160 = pvStack0000000000000010;
                    /* Unresolved local var:
                       []app/internal/web/service/chat_service.SensitiveAnswerRst.6 row@[???] */
  local_138 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
  data.len = iStack0000000000000028;
  data.array = puStack0000000000000020;
  data.cap = uStack0000000000000030;
  v_00.data = local_138;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(data,v_00);
  local_140 = runtime::runtime_newobject(&string___String_type);
  local_140->str = (char *)0x0;
  local_150 = runtime::runtime_newobject(&string___String_type);
  local_150->str = (char *)0x0;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponseChoices
                       msg@[???] */
  paVar11 = (local_138->Choices).array;
  local_1a0 = (local_138->Choices).len;
  iVar12 = 0;
  iVar13 = 0;
  sVar22 = (string)ZEXT816(0);
  pcVar15 = (char *)0x0;
  do {
    local_190 = sVar22.str;
    local_188 = pcVar15;
    if (local_1a0 <= iVar12) {
      local_128 = uVar19;
      uStack_120 = uVar20;
      local_118 = uVar19;
      uStack_110 = uVar20;
      local_108 = uVar19;
      uStack_100 = uVar20;
      local_130 = runtime::runtime_newobject(&int___Int_type);
      uVar10 = 2;
      local_198 = &local_128;
      newLen = 2;
      while (*local_130 < 2) {
        local_148 = runtime::runtime_newobject(&__int32___Slice_type.Type);
        sVar21.len = iVar13;
        sVar21.str = local_188;
        _Var24 = runtime::runtime_stringtoslicerune((int32 (*) [32])0x0,sVar21);
        local_148->len = _Var24.len;
        local_148->cap = _Var24.cap;
        local_148->array = _Var24.array;
        if (*local_130 == 0) {
          s.len = sVar22.len;
          s.str = local_190;
          _Var24 = runtime::runtime_stringtoslicerune((int32 (*) [32])0x0,s);
          local_148->len = _Var24.len;
          local_148->cap = _Var24.cap;
          local_148->array = _Var24.array;
        }
        local_158 = runtime::runtime_newobject(&sync::sync_WaitGroup___Struct_type.Type);
        iVar12 = local_148->len;
        iVar14 = iVar12 / 300 + (iVar12 >> 0x3f);
        if (iVar12 != iVar14 * 300) {
          iVar14 = iVar14 + 1;
        }
        _Var25 = runtime::runtime_makeslice
                           (&app_internal_web_service_chat_service_SensitiveAnswerRst___Struct_type.
                             Type,iVar14,iVar14);
        local_168 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
                     *)_Var25.array;
        sync::sync___WaitGroup__Add(local_158,iVar14);
                    /* Unresolved local var: int i@[???] */
        for (iVar12 = 0; iVar12 < local_148->len; iVar12 = iVar12 + 300) {
          local_170 = runtime::runtime_newobject
                                (&struct___F_uintptr__X0__sync_WaitGroup__X1____int32__X2__chat_service_service__X3_core_Context__X4___chat_service_SensitiveAnswerRst__X5__int__X6__string__X7__string_____Struct_type
                                  .Type);
          local_170->F = (uintptr)
                         app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream_func1
          ;
          local_170->X0 = local_158;
          local_170->X1 = local_148;
          local_170->X2 = self;
          (local_170->X3).tab = local_160;
          (local_170->X3).data = pvStack0000000000000018;
          (local_170->X4).len = iVar14;
          (local_170->X4).cap = iVar14;
          (local_170->X4).array =
               (app_internal_web_service_chat_service_SensitiveAnswerRst *)local_168;
          local_170->X5 = local_130;
          local_170->X6 = local_150;
          local_170->X7 = local_140;
          fn = runtime::runtime_newobject
                         (&struct___F_uintptr__X0_func_int___X1_int_____Struct_type.Type);
          fn->F = (uintptr)
                  app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream_func2
          ;
          fn->X0 = (func_int_ *)local_170;
          fn->X1 = iVar12;
          runtime::runtime_newproc((runtime_funcval *)fn);
        }
        sync::sync___WaitGroup__Wait(local_158);
        newLen = newLen + 1;
        if (uVar10 < newLen) {
          rVar26 = runtime::runtime_growslice
                             (local_198,newLen,uVar10,1,
                              &__app_internal_web_service_chat_service_SensitiveAnswerRst___Slice_type
                               .Type);
          uVar10 = rVar26.cap;
          newLen = rVar26.len;
          local_198 = rVar26.array;
        }
        local_198[newLen * 3 + -2] = iVar14;
        local_198[newLen * 3 + -1] = iVar14;
        local_198[newLen * 3 + -3] = local_168;
        *local_130 = *local_130 + 1;
      }
      if ((local_138->Choices).len != 0) {
        pvVar8 = runtime::runtime_convTstring(*local_140);
        if ((local_138->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(0,local_138,0);
        }
        paVar11 = (local_138->Choices).array;
        (paVar11->Message).Content.tab = (interface____itab *)&string___String_type;
        (paVar11->Message).Content.data = pvVar8;
        if ((local_138->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex(0,local_138,0);
        }
        paVar11 = (local_138->Choices).array;
        pcVar15 = local_150->str;
        (paVar11->Message).ReasoningContent.len = local_150->len;
        (paVar11->Message).ReasoningContent.str = pcVar15;
      }
      pvVar8 = runtime::runtime_convT
                         (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                           .Type,local_138);
      v.data = pvVar8;
      v.tab = (interface____itab *)
              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
      ;
      mVar27 = encoding/json::encoding_json_Marshal(v);
      puVar9 = mVar27.~r0.array;
      uVar10 = mVar27.~r0.cap;
      iVar7 = mVar27.~r0.len;
      if (mVar27.~r1.tab != (error_itab *)0x0) {
        puVar9 = puStack0000000000000020;
        uVar10 = uStack0000000000000030;
        iVar7 = iStack0000000000000028;
      }
      iVar13 = 0;
      do {
        if ((int)newLen <= iVar13) {
          return (multireturn_bool_bool_encoding_json_RawMessage_error_int_)
                 ZEXT4050(CONCAT832(uVar10,CONCAT1616(CONCAT88(iVar7,puVar9),ZEXT816(0))));
        }
        pbVar17 = (byte *)*local_198;
        for (iVar12 = 0; iVar12 < (int)local_198[1]; iVar12 = iVar12 + 1) {
          uVar16 = CONCAT71(0,*pbVar17);
          bVar1 = pbVar17[1];
          mVar28.~r4._6_2_ = (undefined2)*(undefined8 *)(pbVar17 + 0x10);
          if (*(int *)(pbVar17 + 8) != 0) {
            mVar30.~r2.array._6_1_ = bVar1;
            mVar30._0_8_ = uVar16;
            mVar30.~r2._7_7_ = 0;
            mVar30._24_8_ = iVar7;
            mVar30.~r2._14_8_ = puVar9;
            mVar30._40_8_ = *(int *)(pbVar17 + 8);
            mVar30.~r3._6_8_ = uVar10;
            mVar30.~r4._6_2_ = mVar28.~r4._6_2_;
            return mVar30;
          }
          if (*pbVar17 != 0) {
            mVar29.~r2.array._6_1_ = bVar1;
            mVar29._0_8_ = uVar16;
            mVar29.~r2._7_7_ = 0;
            mVar29._24_8_ = iVar7;
            mVar29.~r2._14_8_ = puVar9;
            mVar29._40_8_ = (void *)0x0;
            mVar29.~r3._6_8_ = uVar10;
            mVar29.~r4._6_2_ = mVar28.~r4._6_2_;
            return mVar29;
          }
          if (bVar1 != 0) {
            mVar28._24_8_ = iVar7;
            mVar28.~r2._14_8_ = puVar9;
            mVar28._40_8_ = (void *)0x0;
            mVar28.~r3._6_8_ = uVar10;
            mVar28._0_16_ = ZEXT116(bVar1) << 0x40;
            return mVar28;
          }
          pbVar17 = pbVar17 + 0x20;
        }
        local_198 = local_198 + 3;
        iVar13 = iVar13 + 1;
      } while( true );
    }
    local_1a8 = iVar12;
    local_168 = paVar11;
    runtime::runtime_duffcopy_004746c2(local_98,paVar11);
    sVar6.len = local_1c8;
    sVar6.str = local_180;
    sVar5.len = local_1c8;
    sVar5.str = local_180;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
    if (local_88 == (internal_abi_SliceType *)0x0) {
LAB_00e238ac:
      a1 = (string)ZEXT816(0);
      sVar6 = sVar5;
    }
    else {
      uVar2 = (local_88->Type).Hash;
      if (uVar2 == 0x778cdb8) {
        if (local_88 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e238ac;
        a1 = *local_80;
      }
      else {
        if ((uVar2 != 0xd99de76) || (local_88 != &__interface______Slice_type)) goto LAB_00e238ac;
        piVar18 = (int *)local_80->str;
        iVar12 = local_80->len;
        a1 = (string)ZEXT816(0);
        iVar14 = 0;
        local_1b0 = iVar12;
        while( true ) {
          local_1c8 = a1.len;
          local_180 = a1.str;
          if (iVar12 <= iVar14) break;
          piVar3 = (internal_abi_MapType *)*piVar18;
          if (piVar3 == (internal_abi_MapType *)0x0) {
LAB_00e24090:
          }
          else {
            uVar2 = (piVar3->Type).Hash;
            h = (runtime_hmap *)piVar18[1];
            local_178 = piVar18;
            if (uVar2 == 0x778cdb8) {
              if (piVar3 != (internal_abi_MapType *)&string___String_type) goto LAB_00e24090;
              a1 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a1,*(string *)h);
              iVar12 = local_1b0;
              pcVar15 = local_188;
              piVar18 = local_178;
            }
            else {
              if ((uVar2 != 0x38a195a4) ||
                 (t = &map_string_interface______Map_type,
                 piVar3 != &map_string_interface______Map_type)) goto LAB_00e24090;
              runtime::runtime_duffzero_0047438b(&local_118);
              runtime::runtime_mapiterinit(t,h,&local_f8);
              while (a1.len = local_1c8, a1.str = local_180, local_f8.key != (unsafe_Pointer)0x0) {
                piVar4 = *(internal_abi_Type **)local_f8.elem;
                if (piVar4 == (internal_abi_Type *)0x0) {
                  sVar23.len = local_1c8;
                  sVar23.str = local_180;
                }
                else if ((piVar4->Hash == 0x778cdb8) && (piVar4 == &string___String_type)) {
                  a0_00.len = local_1c8;
                  a0_00.str = local_180;
                  sVar23 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_00,
                                      **(string **)((int)local_f8.elem + 8));
                }
                else {
                  sVar23.len = local_1c8;
                  sVar23.str = local_180;
                }
                local_1c8 = sVar23.len;
                local_180 = sVar23.str;
                runtime::runtime_mapiternext(&local_f8);
              }
              iVar12 = local_1b0;
              pcVar15 = local_188;
              piVar18 = local_178;
            }
          }
          piVar18 = piVar18 + 2;
          iVar14 = iVar14 + 1;
        }
        sVar6 = a1;
      }
    }
    local_1c8 = sVar6.len;
    local_180 = sVar6.str;
    a0.len = iVar13;
    a0.str = pcVar15;
    sVar21 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
    iVar13 = sVar21.len;
    local_188 = sVar21.str;
    sVar22.len = sVar22.len;
    sVar22.str = local_190;
    sVar22 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,sVar22,local_78);
    local_140->len = iVar13;
    local_140->str = local_188;
    *local_150 = sVar22;
    paVar11 = local_168 + 1;
    iVar12 = local_1a8 + 1;
    pcVar15 = local_188;
                    /* Unresolved local var: int * &j@[???]
                       Unresolved local var: int num@[???]
                       Unresolved local var: []int32 * &questionAllRune@[???]
                       Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var:
                       []app/internal/web/service/chat_service.SensitiveAnswerRst.6
                       sensitiveRst@[???] */
  } while( true );
}

