// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSearchKeywordsResult  (FUNC-0xe9ba60, entry 0xe9ba60)


/* WARNING: Removing unreachable block (ram,0x00e9c486) */
/* WARNING: Removing unreachable block (ram,0x00e9c74f) */
/* WARNING: Removing unreachable block (ram,0x00e9c184) */
/* WARNING: Removing unreachable block (ram,0x00e9c10d) */
/* WARNING: Removing unreachable block (ram,0x00e9ca68) */
/* WARNING: Removing unreachable block (ram,0x00e9c132) */
/* WARNING: Removing unreachable block (ram,0x00e9c62a) */
/* WARNING: Removing unreachable block (ram,0x00e9c52d) */
/* WARNING: Removing unreachable block (ram,0x00e9c2ac) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetSearchKeywordsResult(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string query,
   app/internal/web/service/chat_service.CompletionsParam param, []string ~r0)
   Golang function info: {@address 021f5f10 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:756
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).GetSearchKeywordsResult(???, struct? {???, ???},
   struct? {???, ???}) ???
   Golang signature [from_rtti_method]: func (*middleware) GetSearchKeywordsResult(core.Context,
   string, chat_service.CompletionsParam) []string
   Golang method in type {@address 010d6da0 *middleware.middleware} */

__string app/internal/router/middleware::
         app_internal_router_middleware___middleware__GetSearchKeywordsResult
                   (app_internal_router_middleware_middleware *self,
                   v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,string param_3,
                   app_internal_web_service_chat_service_CompletionsParam param_4)

{
  uint32 uVar1;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseChoices
  *paVar2;
  internal_abi_SliceType *piVar3;
  internal_abi_MapType *piVar4;
  internal_abi_Type *piVar5;
  encoding_json_RawMessage eVar6;
  string sVar7;
  string sVar8;
  string sVar9;
  string sVar10;
  bool bVar11;
  net_http_Request *pnVar12;
  int iVar13;
  uint64 uVar14;
  unsafe_Pointer pvVar15;
  int iVar16;
  char *pcVar17;
  uint newLen;
  int *piVar18;
  int iVar19;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar20;
  runtime_hmap *prVar21;
  internal_abi_MapType *t;
  string sVar22;
  string s;
  any v;
  any v_00;
  any v_01;
  string val;
  error eVar23;
  string s_00;
  string sVar24;
  string sVar25;
  string a2;
  string sVar26;
  string a0;
  string sVar27;
  __string elems;
  time_Time tVar28;
  __byte _Var29;
  __string _Var30;
  multireturn_string_error_int_ mVar31;
  multireturn___byte_error_ mVar32;
  multireturn_encoding_json_RawMessage_error_int_ mVar33;
  string sep;
  string sep_00;
  string sVar34;
  string a1;
  any v_02;
  any v_03;
  string sep_01;
  string a1_00;
  string a1_01;
  string sep_02;
  string sVar35;
  string a0_00;
  string a0_01;
  string a0_02;
  string a0_03;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  __interface___ args_02;
  __interface___ args_03;
  string a2_00;
  string a2_01;
  string a3;
  app_internal_router_middleware_middleware *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  string param_3_spill;
  string in_stack_fffffffffffffce0;
  string in_stack_fffffffffffffcf0;
  int in_stack_fffffffffffffd00;
  string local_2d8;
  int local_2c8;
  int local_2c0;
  int local_2b8;
  int local_2b0;
  int local_2a8;
  int local_2a0;
  uint local_298;
  uint local_290;
  int local_288;
  int local_280;
  int local_278;
  int local_270;
  uint local_268;
  char *local_260;
  uint8 *local_258;
  uint8 *local_250;
  char *local_248;
  char *local_240;
  char *local_238;
  char *local_230;
  char *local_228;
  string *local_220;
  int *local_218;
  interface___ (*local_210) [2];
  interface___ (*local_208) [2];
  interface___ (*local_200) [2];
  interface___ (*local_1f8) [2];
  interface___ (*local_1f0) [2];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  (*local_1e8) [2];
  char *local_1e0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_1d8;
  app_internal_router_middleware_SearchQueryStu *local_1d0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse
  *local_1c8;
  undefined *local_1c0;
  undefined8 uStack_1b8;
  uint8 *local_1b0;
  int local_1a8;
  int iStack_1a0;
  undefined *local_198;
  undefined8 local_190;
  string local_188;
  char *local_178;
  int local_170;
  char *local_168;
  int local_160;
  char *local_158;
  int local_150;
  runtime_hiter local_148;
  int local_e8 [14];
  int *local_78;
  int local_70;
  internal_abi_SliceType *local_68;
  string *local_60;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamResponse
                       * &response@[???]
                       Unresolved local var: time.Weekday dayOfWeek@[???]
                       Unresolved local var: string forwardFor@[???]
                       Unresolved local var: []string ipArr@[???]
                       Unresolved local var: string ip@[???]
                       Unresolved local var: string location@[???]
                       Unresolved local var: []string contentMsgArr@[???]
                       Unresolved local var: string tmp@[???]
                       Unresolved local var: string history@[???]
                       Unresolved local var: string currentTime@[???]
                       Unresolved local var: []uint8 promptContentJson@[???]
                       Unresolved local var: []uint8 messagesJson@[???]
                       Unresolved local var: []uint8 paramJson@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: encoding/json.RawMessage res@[???]
                       Unresolved local var: string[7] weekdays@[???]
                       Unresolved local var: app/internal/router/middleware.PromptJsonStruct.12
                       promptContent@[???]
                       Unresolved local var: app/internal/router/middleware.RequestModelParam.13
                       params@[???] */
  while (&local_2a0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_1c8 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Struct_type
                          .Type);
  runtime::runtime_duffcopy_004746de(local_e8,&::gostr_HAN_);
  pnVar12 = (*(param_2.tab)->Request)(param_2.data);
  sVar35.len = 0xf;
  sVar35.str = "X-Forwarded-For";
  sVar22 = net/textproto::net_textproto_MIMEHeader_Get(pnVar12->Header,sVar35);
  sep_02.len = 1;
  sep_02.str = ",";
  strings::strings_genSplit(sVar22,sep_02,0,-1);
  mVar31 = (*((self->locationApi).tab)->GetResult)
                     ((self->locationApi).data,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffffce0
                      ,in_stack_fffffffffffffcf0);
  local_2c0 = mVar31.~r0.len;
  local_248 = mVar31.~r0.str;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
  local_268 = param_4.Messages.len;
  sVar22 = (string)ZEXT816(0);
  _Var30.cap = 0;
  _Var30.array = &local_2d8;
  newLen = 0;
  iVar16 = 0;
  while( true ) {
    local_298 = newLen;
    local_290 = _Var30.cap;
    local_220 = _Var30.array;
    if (param_4.Messages.len <= iVar16) break;
    runtime::runtime_duffcopy_004746de(&local_78,param_4.Messages.array);
    sVar7.len = local_278;
    sVar7.str = local_1e0;
    sVar10.len = local_278;
    sVar10.str = local_1e0;
    sVar9.len = local_2b0;
    sVar9.str = local_238;
    sVar8.len = local_2b0;
    sVar8.str = local_238;
    if (((local_70 != 6) || ((sdword)*local_78 != 0x74737973)) ||
       (*(short *)((int)local_78 + 4) != 0x6d65)) {
      local_270 = iVar16;
      local_1d8 = param_4.Messages.array;
      if ((local_70 == 4) && ((sdword)*local_78 == 0x72657375)) {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
        if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e9bcea:
          a0.len = 0;
          a0.str = local_230;
          pcVar17 = (char *)0x0;
        }
        else {
          uVar1 = (local_68->Type).Hash;
          if (uVar1 == 0x778cdb8) {
            if (local_68 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e9bcea;
            a0.len = local_60->len;
            a0.str = local_230;
            pcVar17 = local_60->str;
          }
          else {
            if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
            goto LAB_00e9bcea;
            piVar18 = (int *)local_60->str;
            iVar16 = local_60->len;
            a0 = (string)ZEXT816(0);
            iVar19 = 0;
            local_278 = iVar16;
            while( true ) {
              local_230 = a0.str;
              if (iVar16 <= iVar19) break;
              piVar4 = (internal_abi_MapType *)*piVar18;
              if (piVar4 == (internal_abi_MapType *)0x0) {
LAB_00e9cf2c:
              }
              else {
                uVar1 = (piVar4->Type).Hash;
                prVar21 = (runtime_hmap *)piVar18[1];
                local_280 = iVar19;
                local_218 = piVar18;
                if (uVar1 == 0x778cdb8) {
                  if (piVar4 != (internal_abi_MapType *)&string___String_type) goto LAB_00e9cf2c;
                  a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)prVar21);
                  iVar19 = local_280;
                  piVar18 = local_218;
                  iVar16 = local_278;
                }
                else {
                  if ((uVar1 != 0x38a195a4) || (piVar4 != &map_string_interface______Map_type))
                  goto LAB_00e9cf2c;
                  local_2a8 = a0.len;
                  runtime::runtime_duffzero_0047438b(&local_168);
                  runtime::runtime_mapiterinit
                            (&map_string_interface______Map_type,prVar21,&local_148);
                  iVar16 = local_2a8;
                  while (a0.len = iVar16, a0.str = local_230, local_148.key != (unsafe_Pointer)0x0)
                  {
                    piVar5 = *(internal_abi_Type **)local_148.elem;
                    if (piVar5 == (internal_abi_Type *)0x0) {
                      sVar27.len = iVar16;
                      sVar27.str = local_230;
                    }
                    else if ((piVar5->Hash == 0x778cdb8) && (piVar5 == &string___String_type)) {
                      a0_03.len = iVar16;
                      a0_03.str = local_230;
                      sVar27 = runtime::runtime_concatstring2
                                         ((runtime_tmpBuf *)0x0,a0_03,
                                          **(string **)((int)local_148.elem + 8));
                    }
                    else {
                      sVar27.len = iVar16;
                      sVar27.str = local_230;
                    }
                    local_288 = sVar27.len;
                    local_230 = sVar27.str;
                    runtime::runtime_mapiternext(&local_148);
                    iVar16 = local_288;
                  }
                  iVar19 = local_280;
                  piVar18 = local_218;
                  iVar16 = local_278;
                }
              }
              piVar18 = piVar18 + 2;
              iVar19 = iVar19 + 1;
            }
            pcVar17 = local_230;
          }
        }
        local_230 = a0.str;
        a1_01.len = a0.len;
        a1_01.str = pcVar17;
        a0_02.len = 6;
        a0_02.str = "User:\"";
        a2_01.len = 1;
        a2_01.str = "\"";
        sVar22 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_02,a1_01,a2_01);
        iVar16 = local_270;
        param_4.Messages.array = local_1d8;
        param_4.Messages.len = local_268;
        _Var30.cap = local_290;
        _Var30.array = local_220;
        newLen = local_298;
      }
      else if (local_70 == 9) {
        if (*local_78 == 0x6e61747369737361) {
          if ((char)local_78[1] == 't') {
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
            if (local_68 == (internal_abi_SliceType *)0x0) {
LAB_00e9bdcf:
              a2 = (string)ZEXT816(0);
              sVar9 = sVar8;
              sVar7 = sVar10;
            }
            else {
              uVar1 = (local_68->Type).Hash;
              if (uVar1 == 0x778cdb8) {
                if (local_68 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e9bdcf;
                a2 = *local_60;
              }
              else {
                if ((uVar1 != 0xd99de76) || (local_68 != &__interface______Slice_type))
                goto LAB_00e9bdcf;
                piVar18 = (int *)local_60->str;
                iVar16 = local_60->len;
                a2 = (string)ZEXT816(0);
                iVar19 = 0;
                local_280 = iVar16;
                sVar7 = sVar22;
                while( true ) {
                  local_2b0 = a2.len;
                  local_238 = a2.str;
                  local_278 = sVar7.len;
                  local_1e0 = sVar7.str;
                  if (iVar16 <= iVar19) break;
                  piVar4 = (internal_abi_MapType *)*piVar18;
                  if (piVar4 == (internal_abi_MapType *)0x0) {
LAB_00e9cc2b:
                  }
                  else {
                    uVar1 = (piVar4->Type).Hash;
                    prVar21 = (runtime_hmap *)piVar18[1];
                    local_288 = iVar19;
                    local_218 = piVar18;
                    if (uVar1 == 0x778cdb8) {
                      if (piVar4 != (internal_abi_MapType *)&string___String_type)
                      goto LAB_00e9cc2b;
                      a2 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a2,*(string *)prVar21);
                      sVar22.len = local_278;
                      sVar22.str = local_1e0;
                      iVar16 = local_280;
                      piVar18 = local_218;
                      iVar19 = local_288;
                      sVar7 = sVar22;
                    }
                    else {
                      if ((uVar1 != 0x38a195a4) ||
                         (t = &map_string_interface______Map_type,
                         piVar4 != &map_string_interface______Map_type)) goto LAB_00e9cc2b;
                      runtime::runtime_duffzero_0047438b(&local_168);
                      runtime::runtime_mapiterinit(t,prVar21,&local_148);
                      while( true ) {
                        a2.len = local_2b0;
                        a2.str = local_238;
                        sVar7.len = local_278;
                        sVar7.str = local_1e0;
                        if (local_148.key == (unsafe_Pointer)0x0) break;
                        piVar5 = *(internal_abi_Type **)local_148.elem;
                        if (piVar5 == (internal_abi_Type *)0x0) {
                          sVar26.len = local_2b0;
                          sVar26.str = local_238;
                        }
                        else if ((piVar5->Hash == 0x778cdb8) && (piVar5 == &string___String_type)) {
                          a0_01.len = local_2b0;
                          a0_01.str = local_238;
                          sVar26 = runtime::runtime_concatstring2
                                             ((runtime_tmpBuf *)0x0,a0_01,
                                              **(string **)((int)local_148.elem + 8));
                        }
                        else {
                          sVar26.len = local_2b0;
                          sVar26.str = local_238;
                        }
                        local_2b0 = sVar26.len;
                        local_238 = sVar26.str;
                        runtime::runtime_mapiternext(&local_148);
                      }
                      sVar22.len = local_278;
                      sVar22.str = local_1e0;
                      iVar16 = local_280;
                      piVar18 = local_218;
                      iVar19 = local_288;
                    }
                  }
                  piVar18 = piVar18 + 2;
                  iVar19 = iVar19 + 1;
                }
                sVar9 = a2;
              }
            }
            local_278 = sVar7.len;
            local_1e0 = sVar7.str;
            local_2b0 = sVar9.len;
            local_238 = sVar9.str;
            a1_00.len = 0xc;
            a1_00.str = "\nAssistant:\"";
            a3.len = 1;
            a3.str = "\"";
            sVar25 = runtime::runtime_concatstring4((runtime_tmpBuf *)0x0,sVar22,a1_00,a2,a3);
            newLen = local_298 + 1;
            if (local_290 < newLen) {
              local_2d8.str = (char *)sVar25.len;
              local_260 = sVar25.str;
              _Var30 = runtime::runtime_growslice
                                 (local_220,newLen,local_290,1,&string___String_type);
              _Var30.cap = _Var30.cap;
              newLen = _Var30.len;
              _Var30.array = _Var30.array;
              sVar25.len = (int)local_2d8.str;
              sVar25.str = local_260;
            }
            else {
              _Var30.cap = local_290;
              _Var30.array = local_220;
            }
            _Var30.array[newLen - 1].len = sVar25.len;
            _Var30.array[newLen - 1].str = sVar25.str;
            sVar22 = (string)ZEXT816(0);
            iVar16 = local_270;
            param_4.Messages.array = local_1d8;
            param_4.Messages.len = local_268;
          }
        }
      }
    }
    param_4.Messages.array = param_4.Messages.array + 1;
    iVar16 = iVar16 + 1;
  }
  _Var30.len = newLen;
  _Var30.array = _Var30.array;
  _Var30.cap = _Var30.cap;
  sep.len = 1;
  sep.str = "\n";
  s = strings::strings_Join(_Var30,sep);
  while( true ) {
    local_2a0 = s.len;
    local_228 = s.str;
    if ((int)local_298 < 2) {
      bVar11 = false;
    }
    else {
      iVar13 = runtime::runtime_countrunes(s);
      s.len = local_2a0;
      s.str = local_228;
      bVar11 = 7000 < iVar13;
    }
    local_228 = s.str;
    if (!bVar11) break;
    if (local_298 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(1,s.len,0);
    }
    elems.cap = local_290 - 1;
    local_298 = local_298 - 1;
    local_220 = (string *)((int)&local_220->str + (uint)((dword)((int)-elems.cap >> 0x3f) & 0x10));
    elems.len = local_298;
    elems.array = local_220;
    sep_00.len = 1;
    sep_00.str = "\n";
    local_290 = elems.cap;
    s = strings::strings_Join(elems,sep_00);
  }
  tVar28 = time::time_Now();
  uVar14 = time::time_Time_abs((time_Time)tVar28);
                    /* Unresolved local var: uint64 sec@[???] */
  iVar19 = uVar14 + ((uVar14 + 0x15180) / 0x93a80) * -0x93a80;
  iVar16 = iVar19 + 0x15180;
  local_268 = (iVar19 + SUB168(SEXT816(-0x3dd1baf98d76b549) * SEXT816(iVar16),8) + 0x15180 >> 0x10)
              - (iVar16 >> 0x3f);
  tVar28 = time::time_Now();
  sVar34.len = 0x13;
  sVar34.str = "2006-01-02 15:04:05";
  sVar22 = time::time_Time_Format((time_Time)tVar28,sVar34);
  if (6 < local_268) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(local_268,sVar22.len,7);
  }
  a1.len = 1;
  a1.str = " ";
  a2_00.len = local_e8[local_268 * 2 + 1];
  a2_00.str = (char *)local_e8[local_268 * 2];
  sVar22 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,sVar22,a1,a2_00);
  runtime::runtime_duffzero_00474390(&local_1c8);
  local_198 = &DAT_01101fd3;
  local_190 = 0x13;
  local_168 = local_248;
  local_160 = local_2c0;
  local_158 = local_228;
  local_150 = local_2a0;
  local_188 = sVar22;
  local_178 = param_3.str;
  local_170 = param_3.len;
  pvVar15 = runtime::runtime_convT
                      (&app_internal_router_middleware_PromptJsonStruct___Struct_type.Type,
                       &local_198);
  v.data = pvVar15;
  v.tab = (interface____itab *)&app_internal_router_middleware_PromptJsonStruct___Struct_type;
  mVar32 = encoding/json::encoding_json_Marshal(v);
  local_2c8 = mVar32.~r0.len;
  local_250 = mVar32.~r0.array;
  local_1e8 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          _2_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Array_type
                          .Type);
  (*local_1e8)[0].Role.len = 6;
  (*local_1e8)[0].Role.str = (char *)&DAT_010f2512;
  sVar22 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_250,local_2c8);
  pvVar15 = runtime::runtime_convTstring(sVar22);
  (*local_1e8)[0].Content.tab = (interface____itab *)&string___String_type;
  (*local_1e8)[0].Content.data = pvVar15;
  (*local_1e8)[1].Role.len = 4;
  (*local_1e8)[1].Role.str = "user";
  sVar22 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_250,local_2c8);
  pvVar15 = runtime::runtime_convTstring(sVar22);
  (*local_1e8)[1].Content.tab = (interface____itab *)&string___String_type;
  (*local_1e8)[1].Content.data = pvVar15;
  _Var29.len = 2;
  _Var29.array = (uint8 *)local_1e8;
  _Var29.cap = 2;
  pvVar15 = runtime::runtime_convTslice(_Var29);
  v_00.data = pvVar15;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Slice_type
  ;
  mVar32 = encoding/json::encoding_json_Marshal(v_00);
  iStack_1a0 = mVar32.~r0.cap;
  local_1a8 = mVar32.~r0.len;
  local_1b0 = mVar32.~r0.array;
  local_1c0 = &DAT_0110b2b3;
  uStack_1b8 = 0x1a;
  pvVar15 = runtime::runtime_convT
                      (&app_internal_router_middleware_RequestModelParam___Struct_type.Type,
                       &local_1c0);
  v_01.data = pvVar15;
  v_01.tab = (interface____itab *)&app_internal_router_middleware_RequestModelParam___Struct_type;
  mVar32 = encoding/json::encoding_json_Marshal(v_01);
  if (mVar32.~r1.tab != (error_itab *)0x0) {
    sVar22 = (*(mVar32.~r1.tab)->Error)(mVar32.~r1.data);
    local_268 = sVar22.len;
    local_1e0 = sVar22.str;
    local_1f0 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_1f0)[0].tab = (interface____itab *)&string___String_type;
    (*local_1f0)[0].data = &gostr_post_generate_search_keyword_com;
    val.len = local_268;
    val.str = local_1e0;
    pvVar15 = runtime::runtime_convTstring(val);
    (*local_1f0)[1].tab = (interface____itab *)&string___String_type;
    (*local_1f0)[1].data = pvVar15;
    args.len = 2;
    args.array = (interface___ *)local_1f0;
    args.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    return (__string)ZEXT824(0x2298dc0);
  }
  eVar6.cap = in_stack_fffffffffffffd00;
  eVar6.array = (uint8 *)in_stack_fffffffffffffcf0.str;
  eVar6.len = in_stack_fffffffffffffcf0.len;
  mVar33 = (*((self->llmModelApi).tab)->GetResult)
                     ((self->llmModelApi).data,
                      (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffffce0
                      ,eVar6,param_2.tab._0_1_);
  local_2d8.len = mVar33.~r0.len;
  local_258 = mVar33.~r0.array;
  if (mVar33.~r1.tab != (error_itab *)0x0) {
    return (__string)ZEXT824(0x2298dc0);
  }
  v_02.data = local_1c8;
  v_02.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponse___Pointer_type
  ;
  eVar23 = encoding/json::encoding_json_Unmarshal((__byte)mVar33.~r0,v_02);
  if (eVar23.tab != (error_itab *)0x0) {
    local_200 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_200)[0].tab = (interface____itab *)&string___String_type;
    (*local_200)[0].data = &gostr_unmarshal_llm_model_response_err;
    sVar22 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_258,local_2d8.len);
    pvVar15 = runtime::runtime_convTstring(sVar22);
    (*local_200)[1].tab = (interface____itab *)&string___String_type;
    (*local_200)[1].data = pvVar15;
    args_01.len = 2;
    args_01.array = (interface___ *)local_200;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_01);
    return (__string)ZEXT824(0x2298dc0);
  }
  if ((local_1c8->Choices).len == 0) {
    local_1f8 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_1f8)[0].tab = (interface____itab *)&string___String_type;
    (*local_1f8)[0].data = &gostr_unmarshal_search_keywords_llm_mo;
    sVar22 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_258,local_2d8.len);
    pvVar15 = runtime::runtime_convTstring(sVar22);
    (*local_1f8)[1].tab = (interface____itab *)&string___String_type;
    (*local_1f8)[1].data = pvVar15;
    args_00.len = 2;
    args_00.array = (interface___ *)local_1f8;
    args_00.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
    return (__string)ZEXT824(0x2298dc0);
  }
                    /* Unresolved local var: app/internal/router/middleware.SearchQueryStu.14 *
                       &rstMap@[???] */
  local_1d0 = runtime::runtime_newobject
                        (&app_internal_router_middleware_SearchQueryStu___Struct_type.Type);
  (local_1d0->SearchQuery).array = (string *)0x0;
  if ((local_1c8->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  paVar2 = (local_1c8->Choices).array;
  piVar3 = (internal_abi_SliceType *)(paVar2->Message).Content.tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 != (internal_abi_SliceType *)0x0) {
    uVar1 = (piVar3->Type).Hash;
    _Var30.array = (paVar2->Message).Content.data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 == (internal_abi_SliceType *)&string___String_type) {
        s_00 = *_Var30.array;
        goto LAB_00e9c58f;
      }
    }
    else if ((uVar1 == 0xd99de76) && (piVar3 == &__interface______Slice_type)) {
      paVar20 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)(_Var30.array)->str;
      _Var30.cap = (_Var30.array)->len;
      iVar16 = 0;
      s_00 = (string)ZEXT816(0);
      local_268 = _Var30.cap;
      while( true ) {
        if ((int)_Var30.cap <= iVar16) break;
        piVar4 = (internal_abi_MapType *)(paVar20->Role).str;
        if (piVar4 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar4->Type).Hash;
          prVar21 = (runtime_hmap *)(paVar20->Role).len;
          local_270 = iVar16;
          local_1d8 = paVar20;
          if (uVar1 == 0x778cdb8) {
            if (piVar4 == (internal_abi_MapType *)&string___String_type) {
              s_00 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,s_00,*(string *)prVar21);
              iVar16 = local_270;
              _Var30.cap = local_268;
              paVar20 = local_1d8;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar4 == &map_string_interface______Map_type) {
              local_2b8 = s_00.len;
              local_240 = s_00.str;
              runtime::runtime_duffzero_0047438b(&local_168);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,prVar21,&local_148);
              iVar16 = local_2b8;
              pcVar17 = local_240;
              while (s_00.len = iVar16, s_00.str = pcVar17, local_148.key != (unsafe_Pointer)0x0) {
                piVar5 = *(internal_abi_Type **)local_148.elem;
                if (piVar5 == (internal_abi_Type *)0x0) {
                  sVar24.len = iVar16;
                  sVar24.str = pcVar17;
                }
                else if ((piVar5->Hash == 0x778cdb8) && (piVar5 == &string___String_type)) {
                  a0_00.len = iVar16;
                  a0_00.str = pcVar17;
                  sVar24 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_00,
                                      **(string **)((int)local_148.elem + 8));
                }
                else {
                  sVar24.len = iVar16;
                  sVar24.str = pcVar17;
                }
                local_278 = sVar24.len;
                local_1e0 = sVar24.str;
                runtime::runtime_mapiternext(&local_148);
                iVar16 = local_278;
                pcVar17 = local_1e0;
              }
              iVar16 = local_270;
              _Var30.cap = local_268;
              paVar20 = local_1d8;
            }
          }
        }
        paVar20 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)&paVar20->Content;
        iVar16 = iVar16 + 1;
      }
      goto LAB_00e9c58f;
    }
  }
  s_00 = (string)ZEXT816(0);
LAB_00e9c58f:
  _Var29 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s_00);
  v_03.data = local_1d0;
  v_03.tab = (interface____itab *)&_app_internal_router_middleware_SearchQueryStu___Pointer_type;
  eVar23 = encoding/json::encoding_json_Unmarshal(_Var29,v_03);
  if (eVar23.tab != (error_itab *)0x0) {
    local_210 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_210)[0].tab = (interface____itab *)&string___String_type;
    (*local_210)[0].data = &gostr_unmarshal_llm_model_response_map;
    sVar22 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_258,local_2d8.len);
    pvVar15 = runtime::runtime_convTstring(sVar22);
    (*local_210)[1].tab = (interface____itab *)&string___String_type;
    (*local_210)[1].data = pvVar15;
    args_03.len = 2;
    args_03.array = (interface___ *)local_210;
    args_03.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_03);
    return (__string)ZEXT824(0x2298dc0);
  }
  if ((local_1d0->SearchQuery).len == 0) {
    local_208 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_208)[0].tab = (interface____itab *)&string___String_type;
    (*local_208)[0].data = &gostr_unmarshal_llm_model_response_sea;
    sVar22 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_258,local_2d8.len);
    pvVar15 = runtime::runtime_convTstring(sVar22);
    (*local_208)[1].tab = (interface____itab *)&string___String_type;
    (*local_208)[1].data = pvVar15;
    args_02.len = 2;
    args_02.array = (interface___ *)local_208;
    args_02.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_02);
  }
  bVar11 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                     ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
  if (!bVar11) {
    sep_01.len = 1;
    sep_01.str = "|";
    sVar22 = strings::strings_Join(local_1d0->SearchQuery,sep_01);
    runtime::runtime_convTstring(sVar22);
    (*(param_2.tab)->Set)
              (param_2.data,in_stack_fffffffffffffce0,(interface___)in_stack_fffffffffffffcf0);
  }
  return local_1d0->SearchQuery;
}

