// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew  (FUNC-0xe1ffe0, entry 0xe1ffe0)


/* WARNING: Removing unreachable block (ram,0x00e213ab) */
/* WARNING: Removing unreachable block (ram,0x00e216d0) */
/* WARNING: Removing unreachable block (ram,0x00e20ee7) */
/* WARNING: Removing unreachable block (ram,0x00e217da) */
/* WARNING: Removing unreachable block (ram,0x00e20d07) */
/* WARNING: Removing unreachable block (ram,0x00e20cb6) */
/* WARNING: Removing unreachable block (ram,0x00e20c0b) */
/* WARNING: Removing unreachable block (ram,0x00e20c47) */
/* WARNING: Removing unreachable block (ram,0x00e2179e) */
/* WARNING: Removing unreachable block (ram,0x00e20eb9) */
/* WARNING: Removing unreachable block (ram,0x00e21632) */
/* WARNING: Removing unreachable block (ram,0x00e211d8) */
/* WARNING: Removing unreachable block (ram,0x00e21516) */
/* WARNING: Removing unreachable block (ram,0x00e20393) */
/* WARNING: Removing unreachable block (ram,0x00e201ba) */
/* WARNING: Removing unreachable block (ram,0x00e202a0) */
/* WARNING: Removing unreachable block (ram,0x00e2020d) */
/* WARNING: Removing unreachable block (ram,0x00e202f0) */
/* WARNING: Removing unreachable block (ram,0x00e2033b) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message messages,
   string ~r0, string ~r1, error ~r2, int ~r3)
   Golang function info: {@address 021e98a8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3900
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew(8, struct? {8, 8},
   struct? {8, 8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   processSensitiveQuestionNew(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_string_string_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__processSensitiveQuestionNew
          (app_internal_web_service_chat_service_service *self)

{
  sdword *psVar1;
  void *self_00;
  GetRandomRejectLibrary *pGVar2;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message messages;
  string sVar3;
  string sVar4;
  string sVar5;
  string sVar6;
  string sVar7;
  string sVar8;
  string sVar9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar12;
  app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryParam
  aVar13;
  bool bVar14;
  bool bVar15;
  uint32 uVar16;
  struct___F_uintptr__X0_func_int___X1_int__ *fn;
  string *srcPtr;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar17;
  runtime_hmap *h;
  undefined8 *puVar18;
  int *piVar19;
  unsafe_Pointer in_RCX;
  int iVar20;
  app_internal_web_service_chat_service_SensitiveRst *paVar21;
  app_internal_web_service_chat_service_SensitiveRst *paVar22;
  uint8 *puVar23;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  int num;
  char *pcVar24;
  char *in_RSI;
  uint8 *puVar25;
  app_internal_web_service_chat_service_SensitiveRst *in_RDI;
  int in_R8;
  uint8 *puVar26;
  uint8 *puVar27;
  int iVar28;
  uint8 *puVar29;
  uint uVar30;
  uint8 *puVar31;
  char *pcVar32;
  uint8 *puVar33;
  bool bVar34;
  unsafe_Pointer pvVar35;
  runtime_mapextra *prVar36;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  string val;
  string val_00;
  string val_01;
  string val_02;
  string val_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
  string sVar37;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  any v;
  string sVar38;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message messages_00;
  __app_internal_web_service_chat_service_SensitiveRst _Var39;
  __string _Var40;
  multireturn___string_int_ mVar41;
  multireturn___byte_error_ mVar42;
  multireturn_string_string_error_int_ mVar43;
  multireturn_string_string_error_int_ mVar44;
  multireturn_app_internal_web_repository_api_repo_freq_limit_info_repo_freq_limit_info_entity_GetRandomRejectLibraryResponse_error_int_
  mVar45;
  string s;
  string ky;
  multireturn_unsafe_Pointer_bool_ mVar46;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvStack0000000000000010;
  unsafe_Pointer pvStack0000000000000018;
  app_internal_web_service_chat_service_SensitiveRst *paStack0000000000000020;
  char *pcStack0000000000000028;
  int iStack0000000000000030;
  undefined1 auStackY_780 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffff900;
  unsafe_Pointer in_stack_fffffffffffff908;
  string in_stack_fffffffffffff910;
  undefined1 in_stack_fffffffffffff920 [80];
  undefined1 local_680 [48];
  app_internal_web_service_chat_service_SensitiveRst local_650;
  int local_5a0;
  char *local_598;
  uint8 *local_590;
  uint8 *local_588;
  string *local_580;
  runtime_hmap *local_578;
  char *local_570;
  string *local_568;
  app_internal_web_service_chat_service_SensitiveRst *local_560;
  string *local_558;
  string *local_550;
  undefined8 *local_548;
  uint8 *local_540;
  uint8 *local_538;
  app_internal_web_service_chat_service_SensitiveRst *local_530;
  struct___F_uintptr__X0__sync_WaitGroup__X1_core_Context__X2__string__X3__chat_service_service__X4__bool__X5__bool__X6_int__X7_int__X8_int__X9___string__X10___string__X11___chat_service_SensitiveRst__
  *local_528;
  app_internal_web_service_chat_service_SensitiveRst *local_520;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_518;
  sync_WaitGroup *local_510;
  string *local_508;
  bool *local_500;
  bool *local_4f8;
  int local_4f0;
  string *psStack_4e8;
  int local_4e0;
  int iStack_4d8;
  char *local_4d0;
  int iStack_4c8;
  int local_4c0;
  string *psStack_4b8;
  int local_4b0;
  int iStack_4a8;
  char *local_4a0;
  int iStack_498;
  undefined1 local_490 [12];
  uint32 uStack_484;
  undefined1 *local_480;
  runtime_mapextra *prStack_478;
  unsafe_Pointer local_470;
  runtime_mapextra *prStack_468;
  uint8 *local_460;
  int local_458;
  uint8 *local_450;
  int local_448;
  string *local_430;
  char *local_428;
  char *local_420;
  undefined8 local_418;
  undefined8 local_410;
  undefined8 local_408;
  undefined1 local_400 [16];
  internal_abi_SliceType *local_3f0;
  undefined8 *local_3e8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_390;
  undefined1 local_388 [89];
  char local_32f;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_308;
  undefined1 local_300 [89];
  char local_2a7;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_280;
  runtime_mapextra *aprStack_278 [10];
  undefined1 local_228 [48];
  undefined1 local_1f8 [144];
  undefined1 local_168 [8];
  int *local_160;
  int local_158;
  string local_128;
  undefined8 local_118;
  int local_110;
  undefined1 local_b8 [8];
  int *local_b0;
  int local_a8;
  int local_90;
  string local_58;
  
  pvVar35 = (unsafe_Pointer)0x0;
  prVar36 = (runtime_mapextra *)0x0;
  pvStack0000000000000018 = in_RCX;
  pvStack0000000000000010 = in_RBX;
  pcStack0000000000000028 = in_RSI;
  paStack0000000000000020 = in_RDI;
  iStack0000000000000030 = in_R8;
                    /* Unresolved local var: int splitIdx@[???]
                       Unresolved local var: int num@[???]
                       Unresolved local var: int textNum@[???]
                       Unresolved local var: int splitIdxImg@[???]
                       Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: string * &safetyReplyMode@[???]
                       Unresolved local var: bool * &isSafetyReplyModelAdrNull@[???]
                       Unresolved local var: bool * &safeReplyEnabled@[???]
                       Unresolved local var: int errIdx@[???]
                       Unresolved local var: int rejectIdx@[???]
                       Unresolved local var: int whiteAnswerIdx@[???]
                       Unresolved local var: int safeModelIdx@[???]
                       Unresolved local var: int dataMaskIdx@[???]
                       Unresolved local var: int observeIdx@[???]
                       Unresolved local var: int noneIdx@[???]
                       Unresolved local var: int finalIdx@[???]
                       Unresolved local var: []string questionAllArr@[???]
                       Unresolved local var: []string imgUrlArr@[???]
                       Unresolved local var: []app/internal/web/service/chat_service.SensitiveRst.5
                       sensitiveRst@[???]
                       Unresolved local var: []string rejectLabels@[???]
                       Unresolved local var: string * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (local_680 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  messages_00.len = (int)pcStack0000000000000028;
  messages_00.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       paStack0000000000000020;
  messages_00.cap = iStack0000000000000030;
  local_518 = pvStack0000000000000010;
  mVar41 = app_internal_web_service_chat_service_getSplitMessages(messages_00);
  local_650.Reply.str = (char *)mVar41.~r1;
  local_650.SensitiveInputMask.str = mVar41.~r0.cap;
  local_650.SensitiveLabel.str = mVar41.~r0.len;
  local_558 = mVar41.~r0.array;
  messages.len = (int)pcStack0000000000000028;
  messages.array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
       paStack0000000000000020;
                    /* Unresolved local var: int i@[???] */
  messages.cap = iStack0000000000000030;
  mVar41 = app_internal_web_service_chat_service_getImgUrl(messages);
  local_650.Action.len = mVar41.~r1;
  local_650.SensitiveWord.len = mVar41.~r0.cap;
  local_650.SensitiveWord.str = mVar41.~r0.len;
  local_550 = mVar41.~r0.array;
  local_588 = (uint8 *)(local_650.SensitiveWord.str + (int)local_650.SensitiveLabel.str);
  local_510 = runtime::runtime_newobject(&sync::sync_WaitGroup___Struct_type.Type);
  sync::sync___WaitGroup__Add(local_510,(int)local_588);
  _Var39 = runtime::runtime_makeslice
                     (&app_internal_web_service_chat_service_SensitiveRst___Struct_type.Type,
                      (int)local_588,(int)local_588);
  local_520 = _Var39.array;
  local_508 = runtime::runtime_newobject(&string___String_type);
  local_508->len = 0xc;
  local_508->str = (char *)&DAT_010fa3a1;
  local_4f8 = runtime::runtime_newobject(&bool___Bool_type);
  local_500 = runtime::runtime_newobject(&bool___Bool_type);
  *local_500 = true;
  iVar20 = 0;
  while (iVar20 < (int)local_588) {
    local_650.SensitiveSuggest.len = iVar20;
    local_528 = runtime::runtime_newobject
                          (&struct___F_uintptr__X0__sync_WaitGroup__X1_core_Context__X2__string__X3__chat_service_service__X4__bool__X5__bool__X6_int__X7_int__X8_int__X9___string__X10___string__X11___chat_service_SensitiveRst_____Struct_type
                            .Type);
    local_528->F = (uintptr)
                   app_internal_web_service_chat_service___service__processSensitiveQuestionNew_func1
    ;
    local_528->X0 = local_510;
    (local_528->X1).tab = local_518;
    (local_528->X1).data = pvStack0000000000000018;
    local_528->X2 = local_508;
    local_528->X3 = self;
    local_528->X4 = local_500;
    local_528->X5 = local_4f8;
    local_528->X6 = (int)local_650.SensitiveLabel.str;
    local_528->X7 = (int)local_650.Reply.str;
    local_528->X8 = local_650.Action.len;
    (local_528->X9).len = (int)local_650.SensitiveLabel.str;
    (local_528->X9).cap = (int)local_650.SensitiveInputMask.str;
    (local_528->X9).array = (string *)local_558;
    (local_528->X10).len = (int)local_650.SensitiveWord.str;
    (local_528->X10).cap = local_650.SensitiveWord.len;
    (local_528->X10).array = (string *)local_550;
    (local_528->X11).len = (int)local_588;
    (local_528->X11).cap = (int)local_588;
    (local_528->X11).array = local_520;
    fn = runtime::runtime_newobject(&struct___F_uintptr__X0_func_int___X1_int_____Struct_type.Type);
    fn->F = (uintptr)
            app_internal_web_service_chat_service___service__processSensitiveQuestionNew_func2;
    fn->X0 = (func_int_ *)local_528;
    fn->X1 = local_650.SensitiveSuggest.len;
    runtime::runtime_newproc((runtime_funcval *)fn);
    iVar20 = local_650.SensitiveSuggest.len + 1;
  }
  sync::sync___WaitGroup__Wait(local_510);
  local_650.SensitiveInput.str = (char *)0x0;
  puVar26 = (uint8 *)0xffffffffffffffff;
  puVar27 = (uint8 *)0xffffffffffffffff;
  puVar29 = (uint8 *)0xffffffffffffffff;
  pcVar24 = (char *)0x0;
  puVar31 = (uint8 *)0xffffffffffffffff;
  paVar22 = &local_650;
  puVar33 = (uint8 *)0xffffffffffffffff;
  local_650.SensitiveRiskLevel = -1;
  local_650.SensitiveEvidences.array = (uint8 *)0xffffffffffffffff;
  paVar21 = local_520;
  puVar23 = local_588;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: app/internal/web/service/chat_service.SensitiveRst.5
                       val@[???] */
  for (puVar25 = (uint8 *)0x0; local_560 = paVar22, (int)puVar25 < (int)puVar23;
      puVar25 = puVar25 + 1) {
    local_650.SensitiveLabel.len = local_650.SensitiveRiskLevel;
    runtime::runtime_duffcopy_004746a6(local_b8,paVar21);
    local_650.SensitiveRiskLevel = local_650.SensitiveLabel.len;
    if (local_90 == 0) {
      if (((local_a8 == 6) && ((sdword)*local_b0 == 0x656a6572)) &&
         (*(short *)((int)local_b0 + 4) == 0x7463)) {
        sVar38.len = 1;
        sVar38.str = "|";
        local_650.Action.str = (char *)puVar31;
        local_650.Reply.len = (int)puVar29;
        local_650.SensitiveInput.len = (int)pcVar24;
        local_650.SensitiveInputMask.len = (int)puVar26;
        local_650.SensitiveEvidences.len = (int)puVar27;
        local_590 = puVar25;
        local_530 = paVar21;
        _Var40 = strings::strings_genSplit(local_58,sVar38,0,-1);
        num = _Var40.len;
        pcVar24 = local_650.SensitiveInput.str + num;
        if ((uint)local_650.SensitiveInput.len < pcVar24) {
          local_650._0_8_ = num;
          local_580 = _Var40.array;
          _Var40 = runtime::runtime_growslice
                             (local_560,(int)pcVar24,local_650.SensitiveInput.len,num,
                              &string___String_type);
          local_598 = (char *)_Var40.cap;
          pcVar24 = (char *)_Var40.len;
          local_560 = (app_internal_web_service_chat_service_SensitiveRst *)_Var40.array;
          srcPtr = local_580;
          num = local_650._0_8_;
        }
        else {
          srcPtr = _Var40.array;
          local_598 = (char *)local_650.SensitiveInput.len;
        }
        iVar28 = (int)pcVar24 - (int)local_650.SensitiveInput.str;
        iVar20 = (int)local_650.SensitiveInput.str - (int)local_598;
        uVar30 = (int)local_650.SensitiveInput.str << 4;
        local_650.SensitiveInput.str = pcVar24;
        runtime::runtime_typedslicecopy
                  (&string___String_type,
                   (unsafe_Pointer)((int)&local_560->IsHistory + (uVar30 & iVar20 >> 0x3f)),iVar28,
                   srcPtr,num);
        local_650.SensitiveRiskLevel = local_650.SensitiveLabel.len;
        paVar21 = local_530;
        puVar23 = local_588;
        puVar25 = local_590;
        puVar26 = (uint8 *)local_650.SensitiveInputMask.len;
        puVar27 = (uint8 *)local_650.SensitiveEvidences.len;
        puVar29 = (uint8 *)local_650.Reply.len;
        pcVar24 = local_598;
        puVar31 = (uint8 *)local_650.Action.str;
        paVar22 = local_560;
        puVar33 = local_590;
      }
      else if (((local_a8 == 0xc) && (*local_b0 == 0x6e615f6574696877)) &&
              ((sdword)local_b0[1] == 0x72657773)) {
        puVar31 = puVar25;
      }
      else if (((local_a8 == 10) && (*local_b0 == 0x646f6d5f65666173)) &&
              ((short)local_b0[1] == 0x6c65)) {
        puVar29 = puVar25;
      }
      else if (((local_a8 == 9) && (*local_b0 == 0x73616d5f61746164)) && ((char)local_b0[1] == 'k'))
      {
        puVar27 = puVar25;
      }
      else if (((local_a8 == 7) && ((sdword)*local_b0 == 0x6573626f)) &&
              ((*(short *)((int)local_b0 + 4) == 0x7672 && (*(char *)((int)local_b0 + 6) == 'e'))))
      {
        puVar26 = puVar25;
      }
      else if ((local_a8 == 4) && ((sdword)*local_b0 == 0x656e6f6e)) {
        local_650.SensitiveRiskLevel = (int)puVar25;
      }
    }
    else {
      local_650.SensitiveEvidences.array = puVar25;
    }
    paVar21 = paVar21 + 1;
    local_650.SensitiveEvidences.cap = local_650.SensitiveRiskLevel;
  }
  if (local_650.SensitiveEvidences.array == (uint8 *)0xffffffffffffffff) {
    if (puVar33 == (uint8 *)0xffffffffffffffff) {
      if (puVar31 == (uint8 *)0xffffffffffffffff) {
        if (puVar29 == (uint8 *)0xffffffffffffffff) {
          if (puVar27 == (uint8 *)0xffffffffffffffff) {
            if (puVar26 == (uint8 *)0xffffffffffffffff) {
              if ((uint8 *)local_650.SensitiveRiskLevel == (uint8 *)0xffffffffffffffff) {
                local_650.SensitiveRiskLevel = -1;
              }
            }
            else {
              local_650.SensitiveRiskLevel = (int)puVar26;
            }
          }
          else {
            local_650.SensitiveRiskLevel = (int)puVar27;
          }
        }
        else {
          local_650.SensitiveRiskLevel = (int)puVar29;
        }
      }
      else {
        local_650.SensitiveRiskLevel = (int)puVar31;
      }
    }
    else {
      local_650.SensitiveRiskLevel = (int)puVar33;
    }
  }
  else {
    local_650.SensitiveRiskLevel = (int)local_650.SensitiveEvidences.array;
  }
  if ((uint8 *)local_650.SensitiveRiskLevel == (uint8 *)0xffffffffffffffff) {
    mVar43.~r0.len = 4;
    mVar43.~r0.str = (uint8 *)"none";
    mVar43.~r1.str = (uint8 *)0x0;
    mVar43.~r1.len = 0;
    mVar43.~r2.tab = (runtime_itab *)0x0;
    mVar43.~r2.data = (void *)0x0;
    mVar43.~r3 = 0;
    return mVar43;
  }
  ctx.data = pvStack0000000000000018;
  ctx.tab = (runtime_itab *)local_518;
  bVar14 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar14) {
    if (local_588 <= (uint)local_650.SensitiveRiskLevel) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    local_590 = (uint8 *)(local_650.SensitiveRiskLevel * 0xb0);
    val.len = local_520[local_650.SensitiveRiskLevel].SensitiveInput.len;
    val.str = local_520[local_650.SensitiveRiskLevel].SensitiveInput.str;
    runtime::runtime_convTstring(val);
    sVar3.len = (int)in_stack_fffffffffffff908;
    sVar3.str = (char *)in_stack_fffffffffffff900;
    (*local_518->Set)(pvStack0000000000000018,sVar3,(interface___)in_stack_fffffffffffff910);
    val_00.len = *(int *)((int)&(local_520->SensitiveInputMask).len + (int)local_590);
    val_00.str = *(char **)(local_590 + (int)&(local_520->SensitiveInputMask).str);
    runtime::runtime_convTstring(val_00);
    sVar4.len = (int)in_stack_fffffffffffff908;
    sVar4.str = (char *)in_stack_fffffffffffff900;
    (*local_518->Set)(pvStack0000000000000018,sVar4,(interface___)in_stack_fffffffffffff910);
    val_01.len = *(int *)((int)&(local_520->SensitiveLabel).len + (int)local_590);
    val_01.str = *(char **)(local_590 + (int)&(local_520->SensitiveLabel).str);
    runtime::runtime_convTstring(val_01);
    sVar5.len = (int)in_stack_fffffffffffff908;
    sVar5.str = (char *)in_stack_fffffffffffff900;
    (*local_518->Set)(pvStack0000000000000018,sVar5,(interface___)in_stack_fffffffffffff910);
    val_02.len = *(int *)((int)&(local_520->SensitiveWord).len + (int)local_590);
    val_02.str = *(char **)(local_590 + (int)&(local_520->SensitiveWord).str);
    runtime::runtime_convTstring(val_02);
    sVar6.len = (int)in_stack_fffffffffffff908;
    sVar6.str = (char *)in_stack_fffffffffffff900;
    (*local_518->Set)(pvStack0000000000000018,sVar6,(interface___)in_stack_fffffffffffff910);
    val_03.len = *(int *)((int)&(local_520->SensitiveSuggest).len + (int)local_590);
    val_03.str = *(char **)(local_590 + (int)&(local_520->SensitiveSuggest).str);
    runtime::runtime_convTstring(val_03);
    sVar7.len = (int)in_stack_fffffffffffff908;
    sVar7.str = (char *)in_stack_fffffffffffff900;
    (*local_518->Set)(pvStack0000000000000018,sVar7,(interface___)in_stack_fffffffffffff910);
    runtime::runtime_convT64(*(uint64 *)(local_590 + (int)&local_520->SensitiveRiskLevel));
    sVar8.len = (int)in_stack_fffffffffffff908;
    sVar8.str = (char *)in_stack_fffffffffffff900;
    (*local_518->Set)(pvStack0000000000000018,sVar8,(interface___)in_stack_fffffffffffff910);
  }
  if (local_588 <= (uint)local_650.SensitiveRiskLevel) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  local_590 = (uint8 *)(local_650.SensitiveRiskLevel * 0xb0);
  iVar20 = local_520[local_650.SensitiveRiskLevel].Action.len;
  piVar19 = (int *)local_520[local_650.SensitiveRiskLevel].Action.str;
  if (((((((iVar20 == 10) && (*piVar19 == 0x646f6d5f65666173)) && ((short)piVar19[1] == 0x6c65)) ||
        (((iVar20 == 6 && ((sdword)*piVar19 == 0x656a6572)) &&
         (*(short *)((int)piVar19 + 4) == 0x7463)))) ||
       (((iVar20 == 9 && (*piVar19 == 0x73616d5f61746164)) && ((char)piVar19[1] == 'k')))) ||
      ((((iVar20 == 7 && ((sdword)*piVar19 == 0x6573626f)) &&
        (*(short *)((int)piVar19 + 4) == 0x7672)) && (*(char *)((int)piVar19 + 6) == 'e')))) &&
     (ctx_00.data = pvStack0000000000000018, ctx_00.tab = (runtime_itab *)local_518,
     bVar14 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00), !bVar14)) {
    sVar9.len = (int)in_stack_fffffffffffff908;
    sVar9.str = (char *)in_stack_fffffffffffff900;
    (*local_518->Set)(pvStack0000000000000018,sVar9,(interface___)in_stack_fffffffffffff910);
  }
  iVar20 = 0x646f6d5f65666173;
  piVar19 = *(int **)((int)&(local_520->Action).str + (int)local_590);
  puVar23 = local_590;
  paVar22 = local_520;
  if (((*(int *)((int)&(local_520->Action).len + (int)local_590) == 10) &&
      (*piVar19 == 0x646f6d5f65666173)) && ((short)piVar19[1] == 0x6c65)) {
    if ((*local_4f8 != false) || (*local_500 == false)) {
      iVar20 = local_508->len;
      piVar19 = (int *)local_508->str;
      if ((iVar20 == 6) &&
         (((sdword)*piVar19 == 0x656a6572 && (*(short *)((int)piVar19 + 4) == 0x7463)))) {
        *(undefined8 *)((int)&(local_520->Action).len + (int)local_590) = 6;
        *(char **)((int)&(local_520->Action).str + (int)local_590) = "reject";
        sVar37 = app/internal/web/repository/api_repo/sensitive_word_repo::
                 app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                           ();
        *(int *)((int)&(local_520->Reply).len + (int)local_590) = sVar37.len;
        *(uint8 **)((int)&(local_520->Reply).str + (int)local_590) = sVar37.str;
      }
      else if (((iVar20 == 0xc) && (*piVar19 == 0x6d5f6c616d726f6e)) &&
              ((sdword)piVar19[1] == 0x6c65646f)) {
        *(undefined8 *)((int)&(local_520->Action).len + (int)local_590) = 4;
        *(char **)((int)&(local_520->Action).str + (int)local_590) = "none";
      }
      else if (((iVar20 == 7) && ((sdword)*piVar19 == 0x6573626f)) &&
              ((*(short *)((int)piVar19 + 4) == 0x7672 && (*(char *)((int)piVar19 + 6) == 'e')))) {
        *(undefined8 *)((int)&(local_520->Action).len + (int)local_590) = 7;
        *(char **)((int)&(local_520->Action).str + (int)local_590) = "observe";
      }
    }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???]
                       Unresolved local var: []interface_{} imageContent@[???]
                       Unresolved local var: interface_{} val2@[???] */
    iVar20 = 0x646f6d5f65666173;
    pcVar24 = (char *)0x0;
    puVar23 = local_590;
    paVar22 = local_520;
    paVar21 = paStack0000000000000020;
    pcVar32 = pcStack0000000000000028;
    while( true ) {
      bVar34 = SBORROW8((int)pcVar32,(int)pcVar24);
      iVar28 = (int)pcVar32 - (int)pcVar24;
      bVar14 = pcVar32 == pcVar24;
      if ((int)pcVar32 <= (int)pcVar24) break;
      runtime::runtime_duffcopy_004746de(local_400,paVar21);
      if (local_3f0 == &__interface______Slice_type) {
        puVar18 = (undefined8 *)*local_3e8;
        local_650.SensitiveSuggest.str = (char *)local_3e8[1];
        iVar28 = 0;
        local_598 = pcVar24;
        local_530 = paVar21;
        while( true ) {
          pcVar24 = local_598;
          paVar21 = local_530;
          if ((int)local_650.SensitiveSuggest.str <= iVar28) break;
          if ((internal_abi_MapType *)*puVar18 != &map_string_interface______Map_type) {
                    /* WARNING: Subroutine does not return */
            runtime::runtime_panicdottypeE
                      ((runtime__type *)*puVar18,&map_string_interface______Map_type.Type,
                       &interface______Interface_type.Type);
          }
          ky.len = 4;
          ky.str = "type";
          local_5a0 = iVar28;
          local_548 = puVar18;
          piVar19 = runtime::runtime_mapaccess1_faststr
                              (&map_string_interface______Map_type,(runtime_hmap *)puVar18[1],ky);
          if (((internal_abi_Type *)*piVar19 == &string___String_type) &&
             (bVar15 = runtime::runtime_efaceeq
                                 (&string___String_type,(unsafe_Pointer)piVar19[1],&gostr_image_url)
             , bVar15)) {
            bVar34 = SBORROW8((int)pcStack0000000000000028,(int)local_598);
            iVar28 = (int)pcStack0000000000000028 - (int)local_598;
            bVar14 = pcStack0000000000000028 == local_598;
            iVar20 = 0x646f6d5f65666173;
            puVar23 = local_590;
            paVar22 = local_520;
            goto LAB_00e21786;
          }
          puVar18 = local_548 + 2;
          iVar20 = 0x646f6d5f65666173;
          iVar28 = local_5a0 + 1;
          puVar23 = local_590;
          paVar22 = local_520;
          pcVar32 = pcStack0000000000000028;
        }
      }
      paVar21 = (app_internal_web_service_chat_service_SensitiveRst *)&paVar21->SensitiveWord;
      pcVar24 = pcVar24 + 1;
    }
LAB_00e21786:
    if (!bVar14 && bVar34 == iVar28 < 0) {
      *(undefined8 *)((int)&(paVar22->Action).len + (int)puVar23) = 6;
      *(char **)((int)&(paVar22->Action).str + (int)puVar23) = "reject";
      sVar37 = app/internal/web/repository/api_repo/sensitive_word_repo::
               app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                         ();
      *(int *)((int)&(local_520->Reply).len + (int)local_590) = sVar37.len;
      *(uint8 **)((int)&(local_520->Reply).str + (int)local_590) = sVar37.str;
      iVar20 = 0x646f6d5f65666173;
      puVar23 = local_590;
      paVar22 = local_520;
    }
  }
  piVar19 = *(int **)((int)&(paVar22->Action).str + (int)puVar23);
  if (*(int *)((int)&(paVar22->Action).len + (int)puVar23) == 10) {
    if (*piVar19 == iVar20) {
      if ((short)piVar19[1] == 0x6c65) {
        if (*(char *)((int)&paVar22->IsHistory + (int)puVar23) != '\0') {
          c.data = pvStack0000000000000018;
          c.tab = (runtime_itab *)local_518;
                    /* Unresolved local var: error err2@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???] */
          app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString(c);
          local_280 = pvVar35;
          aprStack_278[0] = prVar36;
          runtime::runtime_duffzero_00474382(aprStack_278);
          vVar10.data = in_stack_fffffffffffff908;
          vVar10.tab = in_stack_fffffffffffff900;
          pmVar17 = (*((self->admManageApi).tab)->GetKeyInfo)
                              ((self->admManageApi).data,local_518,vVar10,in_stack_fffffffffffff910)
          ;
          local_280 = in_stack_fffffffffffff900;
          runtime::runtime_duffcopy_004746d0(aprStack_278,auStackY_780 + 0x88);
          local_308 = local_280;
          runtime::runtime_duffcopy_004746d0(local_300,aprStack_278);
          puVar23 = local_590;
          paVar22 = local_520;
          if ((pmVar17 ==
               (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
                *)0x0) && (local_2a7 != '\0')) {
            *(undefined8 *)((int)&(local_520->Action).len + (int)local_590) = 6;
            *(char **)((int)&(local_520->Action).str + (int)local_590) = "reject";
            *(undefined8 *)((int)&(local_520->Reply).len + (int)local_590) = 0x30;
            *(undefined **)((int)&(local_520->Reply).str + (int)local_590) = &DAT_01128185;
          }
        }
      }
    }
  }
  piVar19 = *(int **)((int)&(paVar22->Action).str + (int)puVar23);
  if (*(int *)((int)&(paVar22->Action).len + (int)puVar23) == 9) {
    if (*piVar19 == 0x73616d5f61746164) {
      if ((char)piVar19[1] == 'k') {
        h = (runtime_hmap *)runtime::runtime_makemap_small();
        paVar22 = local_520;
        puVar23 = local_588;
        local_578 = (runtime_hmap *)h;
        for (pcVar24 = (char *)0x0; (int)pcVar24 < (int)puVar23; pcVar24 = pcVar24 + 1) {
          runtime::runtime_duffcopy_004746a6(local_168,paVar22);
          if (local_158 == 9) {
            if (*local_160 == 0x73616d5f61746164) {
              if ((char)local_160[1] == 'k') {
                local_5a0 = local_110;
                local_538 = (uint8 *)local_118;
                local_598 = pcVar24;
                local_530 = paVar22;
                puVar18 = runtime::runtime_mapassign_faststr
                                    (&map_string_string___Map_type,h,local_128);
                puVar18[1] = local_5a0;
                *puVar18 = local_538;
                h = (runtime_hmap *)local_578;
                paVar22 = local_530;
                puVar23 = local_588;
                pcVar24 = local_598;
              }
            }
          }
          paVar22 = paVar22 + 1;
        }
        v.data = h;
        v.tab = (interface____itab *)&map_string_string___Map_type;
        mVar42 = encoding/json::encoding_json_Marshal(v);
        sVar38 = runtime::runtime_slicebytetostring
                           ((runtime_tmpBuf *)0x0,mVar42.~r0.array,mVar42.~r0.len);
        *(int *)((int)&(local_520->Reply).len + (int)local_590) = sVar38.len;
        *(char **)((int)&(local_520->Reply).str + (int)local_590) = sVar38.str;
        puVar23 = local_590;
        paVar22 = local_520;
      }
    }
  }
  psVar1 = *(sdword **)((int)&(paVar22->Action).str + (int)puVar23);
  if (((*(int *)((int)&(paVar22->Action).len + (int)puVar23) == 6) && (*psVar1 == 0x656a6572)) &&
     ((short)psVar1[1] == 0x7463)) {
    c_00.data = pvStack0000000000000018;
    c_00.tab = (runtime_itab *)local_518;
                    /* Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/freq_limit_info_repo/freq_limit_info_entity.GetRandomRejectLibraryResponse
                       randomRejectRst@[???] */
    sVar37 = app/internal/pkg/intid::app_internal_pkg_intid_AppString(c_00);
    local_588 = (uint8 *)sVar37.len;
    local_538 = sVar37.str;
    c_01.data = pvStack0000000000000018;
    c_01.tab = (runtime_itab *)local_518;
    sVar37 = app/internal/pkg/intid::app_internal_pkg_intid_LocationString(c_01);
    local_598 = (char *)sVar37.len;
    local_540 = sVar37.str;
                    /* Unresolved local var: map[string]struct_{} seen@[???]
                       Unresolved local var: []string result@[???]
                       Unresolved local var: string s@[???]
                       Unresolved local var: bool exists@[???] */
    local_490._0_8_ = pvVar35;
    unique0x100023c1 = prVar36;
    local_480 = pvVar35;
    prStack_478 = prVar36;
    local_470 = pvVar35;
    prStack_468 = prVar36;
    runtime::runtime_duffzero_00474379(local_228);
    local_480 = local_1f8;
    uVar16 = runtime::runtime_fastrand();
    uStack_484 = uVar16;
    _Var40 = runtime::runtime_makeslice(&string___String_type,0,(int)local_650.SensitiveInput.str);
    local_430 = _Var40.array;
    pcVar24 = (char *)0x0;
    iVar20 = 0;
    paVar22 = local_560;
    local_420 = local_650.SensitiveInput.str;
    while (iVar20 < (int)local_650.SensitiveInput.str) {
      local_570 = *(char **)paVar22;
      local_650.Err.tab = (error_itab *)(paVar22->Action).str;
      local_650.Err.data = pcVar24;
      local_650.ErrCode = (int)local_420;
      local_5a0 = iVar20;
      local_568 = local_430;
      local_530 = paVar22;
      mVar46 = runtime::runtime_mapaccess2_faststr
                         (&map_string_struct______Map_type,(runtime_hmap *)local_490,
                          *(string *)paVar22);
      if (mVar46.~r1 == false) {
        s.len = (int)local_650.Err.tab;
        s.str = local_570;
        runtime::runtime_mapassign_faststr
                  (&map_string_struct______Map_type,(runtime_hmap *)local_490,s);
        pcVar24 = (char *)((int)local_650.Err.data + 1);
        if ((uint)local_650.ErrCode < pcVar24) {
          _Var40 = runtime::runtime_growslice
                             (local_568,(int)pcVar24,local_650.ErrCode,1,&string___String_type);
          local_420 = (char *)_Var40.cap;
          pcVar24 = (char *)_Var40.len;
          local_430 = _Var40.array;
        }
        else {
          local_430 = local_568;
          local_420 = (char *)local_650.ErrCode;
        }
        local_430[(int)(pcVar24 + -1)].len = (int)local_650.Err.tab;
        local_430[(int)(pcVar24 + -1)].str = local_570;
      }
      else {
        local_430 = local_568;
        local_420 = (char *)local_650.ErrCode;
        pcVar24 = local_650.Err.data;
      }
      paVar22 = (app_internal_web_service_chat_service_SensitiveRst *)&(local_530->Action).len;
      iVar20 = local_5a0 + 1;
    }
    runtime::runtime_duffcopy_004746ec(&local_460,&DAT_01b06238);
    local_460 = local_538;
    local_458 = (int)local_588;
    local_450 = local_540;
    local_448 = (int)local_598;
    local_418 = *(undefined8 *)((int)&(local_520->SensitiveEvidences).array + (int)local_590);
    local_410 = *(undefined8 *)((int)&(local_520->SensitiveEvidences).len + (int)local_590);
    local_408 = *(undefined8 *)((int)&(local_520->SensitiveEvidences).cap + (int)local_590);
    self_00 = (self->randomRejectLibrary).data;
    pGVar2 = ((self->randomRejectLibrary).tab)->GetRandomRejectLibrary;
    local_428 = pcVar24;
    runtime::runtime_duffcopy_004746ec(auStackY_780 + 0x80,&local_460);
    vVar11.data = in_stack_fffffffffffff908;
    vVar11.tab = in_stack_fffffffffffff900;
    aVar13.Location.str = (char *)in_stack_fffffffffffff920._0_8_;
    aVar13.Location.len = in_stack_fffffffffffff920._8_8_;
    aVar13.TenantId.str = (char *)in_stack_fffffffffffff920._16_8_;
    aVar13.TenantId.len = in_stack_fffffffffffff920._24_8_;
    aVar13.LabelList.array = (string *)in_stack_fffffffffffff920._32_8_;
    aVar13.LabelList.len = in_stack_fffffffffffff920._40_8_;
    aVar13.LabelList.cap = in_stack_fffffffffffff920._48_8_;
    aVar13.Evidences.array = (uint8 *)in_stack_fffffffffffff920._56_8_;
    aVar13.Evidences.len = in_stack_fffffffffffff920._64_8_;
    aVar13.Evidences.cap = in_stack_fffffffffffff920._72_8_;
    aVar13.App = in_stack_fffffffffffff910;
    mVar45 = (*pGVar2)(self_00,vVar11,aVar13);
    iStack_4c8 = mVar45.~r0.Data.len;
    local_4d0 = mVar45.~r0.Data.str;
    iStack_4d8 = mVar45.~r0.Messages.cap;
    local_4e0 = mVar45.~r0.Messages.len;
    psStack_4e8 = mVar45.~r0.Messages.array;
    local_4f0 = mVar45.~r0.StatusCode;
    if (((mVar45.~r1.tab == (error_itab *)0x0) && (local_4f0 == 0)) && (iStack_4c8 != 0)) {
      *(int *)((int)&(local_520->Reply).len + (int)local_590) = iStack_4c8;
      *(char **)((int)&(local_520->Reply).str + (int)local_590) = local_4d0;
    }
    puVar23 = local_590;
    paVar22 = local_520;
    if (*(char *)((int)&local_520->IsHistory + (int)local_590) != '\0') {
      c_02.data = pvStack0000000000000018;
      c_02.tab = (runtime_itab *)local_518;
      local_4c0 = local_4f0;
      psStack_4b8 = psStack_4e8;
      local_4b0 = local_4e0;
      iStack_4a8 = iStack_4d8;
      local_4a0 = local_4d0;
      iStack_498 = iStack_4c8;
                    /* Unresolved local var: error err2@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???] */
      app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString(c_02);
      local_280 = pvVar35;
      aprStack_278[0] = prVar36;
      runtime::runtime_duffzero_00474382(aprStack_278);
      vVar12.data = in_stack_fffffffffffff908;
      vVar12.tab = in_stack_fffffffffffff900;
      pmVar17 = (*((self->admManageApi).tab)->GetKeyInfo)
                          ((self->admManageApi).data,local_518,vVar12,in_stack_fffffffffffff910);
      local_280 = in_stack_fffffffffffff900;
      runtime::runtime_duffcopy_004746d0(aprStack_278,auStackY_780 + 0x88);
      local_390 = local_280;
      runtime::runtime_duffcopy_004746d0(local_388,aprStack_278);
      if ((pmVar17 ==
           (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
            *)0x0) && (local_32f != '\0')) {
        *(undefined8 *)((int)&(local_520->Reply).len + (int)local_590) = 0x30;
        *(undefined **)((int)&(local_520->Reply).str + (int)local_590) = &DAT_01128185;
      }
      puVar23 = local_590;
      paVar22 = local_520;
    }
  }
  mVar44.~r0.len = *(undefined8 *)((int)&(paVar22->Action).len + (int)puVar23);
  mVar44.~r0.str = (uint8 *)*(undefined8 *)((int)&(paVar22->Action).str + (int)puVar23);
  mVar44.~r1.len = *(undefined8 *)((int)&(paVar22->Reply).len + (int)puVar23);
  mVar44.~r1.str = (uint8 *)*(undefined8 *)((int)&(paVar22->Reply).str + (int)puVar23);
  mVar44.~r2.data = (void *)*(undefined8 *)((int)&(paVar22->Err).data + (int)puVar23);
  mVar44.~r2.tab = (runtime_itab *)*(undefined8 *)((int)&(paVar22->Err).tab + (int)puVar23);
  mVar44.~r3 = *(undefined8 *)((int)&paVar22->ErrCode + (int)puVar23);
  return mVar44;
}

