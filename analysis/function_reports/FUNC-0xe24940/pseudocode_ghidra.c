// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerCommon  (FUNC-0xe24940, entry 0xe24940)


/* WARNING: Removing unreachable block (ram,0x00e24ae9) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerCommon(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string word, bool ~r0, bool ~r1,
   string ~r2, error ~r3, int ~r4)
   Golang function info: {@address 021e9b18 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4380
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerCommon(8, struct? {8, 8},
   struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   processSensitiveAnswerCommon(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_bool_bool_string_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__processSensitiveAnswerCommon
          (app_internal_web_service_chat_service_service *self)

{
  undefined1 auVar1 [18];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_03;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_04;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_05;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_06;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_07;
  string val;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  string sVar3;
  string val_00;
  string val_01;
  bool bVar4;
  int extraout_RAX;
  string (*pasVar5) [1];
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_ *pmVar6;
  unsafe_Pointer pvVar7;
  go_uber_org_zap_SugaredLogger *self_00;
  void *in_RCX;
  undefined2 extraout_BX;
  runtime_itab *in_RBX;
  int in_RSI;
  char *in_RDI;
  undefined8 uVar8;
  undefined8 uVar9;
  string sVar10;
  string sVar11;
  string sep;
  string sep_00;
  string field;
  string field_00;
  string field_01;
  string field_02;
  multireturn_unsafe_Pointer_bool_ mVar12;
  __interface___ _Var13;
  __interface___ _Var14;
  __interface___ _Var15;
  __interface___ _Var16;
  __interface___ _Var17;
  __interface___ _Var18;
  __interface___ _Var19;
  __interface___ _Var20;
  multireturn_bool_bool_string_error_int_ mVar21;
  multireturn_bool_bool_string_error_int_ mVar22;
  multireturn_bool_bool_string_error_int_ mVar23;
  app_internal_web_service_chat_service_service *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *pcStack0000000000000020;
  int iStack0000000000000028;
  undefined1 auStackY_938 [128];
  char *in_stack_fffffffffffff758;
  int in_stack_fffffffffffff760;
  __string in_stack_fffffffffffff768;
  string in_stack_fffffffffffff780;
  undefined1 local_838 [384];
  go_uber_org_zap_SugaredLogger *local_6b8;
  string (*local_6b0) [1];
  internal_abi_Type *local_6a8;
  string *psStack_6a0;
  internal_abi_Type *local_698;
  string *psStack_690;
  internal_abi_Type *local_688;
  unsafe_Pointer pvStack_680;
  internal_abi_Type *local_678;
  string *psStack_670;
  internal_abi_Type *local_668;
  unsafe_Pointer pvStack_660;
  internal_abi_Type *local_658;
  string *psStack_650;
  internal_abi_Type *local_648;
  unsafe_Pointer pvStack_640;
  internal_abi_Type *local_638;
  string *psStack_630;
  internal_abi_Type *local_628;
  unsafe_Pointer pvStack_620;
  internal_abi_Type *local_618;
  string *psStack_610;
  internal_abi_Type *local_608;
  unsafe_Pointer pvStack_600;
  internal_abi_Type *local_5f8;
  string *psStack_5f0;
  internal_abi_Type *local_5e8;
  unsafe_Pointer pvStack_5e0;
  internal_abi_Type *local_5d8;
  string *psStack_5d0;
  internal_abi_Type *local_5c8;
  unsafe_Pointer pvStack_5c0;
  char *local_5b8;
  undefined1 local_5b0 [96];
  int *local_550;
  int local_548;
  __string local_538;
  __string local_520;
  char *local_508;
  int local_500;
  char *local_4e0;
  undefined8 auStack_4d8 [26];
  undefined1 local_408 [352];
  runtime_hmap *local_2a8;
  undefined1 local_208 [512];
  
  uVar8 = 0;
  uVar9 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  iStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: []string abilityList@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/sensitive_word_repo.UniResult
                       result@[???] */
  while (local_838 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_6b0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_6b0)[0].len = 5;
  (*local_6b0)[0].str =
       "SW-01user_input<<varinfercleancolortokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
  ;
  c.data = pvStack0000000000000018;
  c.tab = prStack0000000000000010;
  bVar4 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool(c);
  if (bVar4) {
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    runtime::runtime_duffzero_004742f8(local_208);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_208,auStackY_938 + 0x80);
    runtime::runtime_duffcopy_00474580(local_408,local_208);
    if (extraout_RAX == 0) {
      sVar10.len = 6;
      sVar10.str = "output";
                    /* Unresolved local var: []string abilityList@[???]
                       Unresolved local var: bool ok@[???] */
      mVar12 = runtime::runtime_mapaccess2_faststr(&map_string___string___Map_type,local_2a8,sVar10)
      ;
      if ((mVar12.~r1 == false) || (*(int *)((int)mVar12.~r0 + 8) == 0)) {
        pasVar5 = runtime::runtime_newobject(&_1_string___Array_type.Type);
        (*pasVar5)[0].len = 5;
        (*pasVar5)[0].str =
             "SW-01user_input<<varinfercleancolortokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
        ;
      }
    }
  }
  local_4e0 = (char *)uVar8;
  auStack_4d8[0] = uVar9;
  runtime::runtime_duffzero_00474362(&local_508);
  vVar2.data = (unsafe_Pointer)0x9;
  vVar2.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)&DAT_010f703d;
  sVar3.len = in_stack_fffffffffffff760;
  sVar3.str = in_stack_fffffffffffff758;
  pmVar6 = (*((self->sensitiveWord).tab)->UniSensitive)
                     ((self->sensitiveWord).data,prStack0000000000000010,vVar2,sVar3,
                      in_stack_fffffffffffff768,in_stack_fffffffffffff780);
  local_4e0 = in_stack_fffffffffffff758;
  runtime::runtime_duffcopy_0047468a(auStack_4d8,auStackY_938 + 0x98);
  local_5b8 = local_4e0;
  runtime::runtime_duffcopy_0047468a(local_5b0,auStack_4d8);
  if (pmVar6 != (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
                 *)0x0) {
    auVar1._8_2_ = extraout_BX;
    auVar1._0_8_ = pmVar6;
    auVar1._10_8_ = 0;
    mVar23._24_18_ = auVar1 << 0x40;
    mVar23._0_24_ = ZEXT824(0);
    return mVar23;
  }
  if ((((local_548 == 6) &&
       ((((sdword)*local_550 == 0x454a4552 && (*(short *)((int)local_550 + 4) == 0x5443)) ||
        (((sdword)*local_550 == 0x49564552 && (*(short *)((int)local_550 + 4) == 0x5745)))))) ||
      ((local_548 == 8 && (*local_550 == 0x4b53414d41544144)))) ||
     ((local_548 == 7 &&
      ((((sdword)*local_550 == 0x4553424f && (*(short *)((int)local_550 + 4) == 0x5652)) &&
       (*(char *)((int)local_550 + 6) == 'E')))))) {
    ctx.data = pvStack0000000000000018;
    ctx.tab = prStack0000000000000010;
    bVar4 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
    if (!bVar4) {
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"sensitive_pos",0xd,&string___String_type,&gostr_answer);
      sep.len = 1;
      sep.str = "|";
      sVar10 = strings::strings_Join(local_520,sep);
      pvVar7 = runtime::runtime_convTstring(sVar10);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"sensitive_word",0xe,&string___String_type,pvVar7);
      val.len = iStack0000000000000028;
      val.str = pcStack0000000000000020;
      pvVar7 = runtime::runtime_convTstring(val);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"sensitive_input",0xf,&string___String_type,pvVar7);
      val_01.len = local_500;
      val_01.str = local_508;
      pvVar7 = runtime::runtime_convTstring(val_01);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"sensitive_input_mask",0x14,&string___String_type,pvVar7);
      sep_00.len = 1;
      sep_00.str = "|";
      sVar10 = strings::strings_Join(local_538,sep_00);
      pvVar7 = runtime::runtime_convTstring(sVar10);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"sensitive_label",0xf,&string___String_type,pvVar7);
      val_00.len = local_548;
      val_00.str = (char *)local_550;
      pvVar7 = runtime::runtime_convTstring(val_00);
      (**(code **)&prStack0000000000000010[0xb].hash)
                (pvStack0000000000000018,"sensitive_suggest",0x11,&string___String_type,pvVar7);
    }
    c_00.data = pvStack0000000000000018;
    c_00.tab = prStack0000000000000010;
    local_6b8 = (go_uber_org_zap_SugaredLogger *)
                app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_ParamMessageString(c_01);
    local_5d8 = &string___String_type;
    psStack_5d0 = &gostr_messages;
    local_5c8 = (internal_abi_Type *)uVar8;
    pvStack_5c0 = (unsafe_Pointer)uVar9;
    pvStack_5c0 = runtime::runtime_convTstring((string)sVar11);
    local_5c8 = &string___String_type;
    _Var13.len = 2;
    _Var13.array = (interface___ *)&local_5d8;
    _Var13.cap = 2;
    local_6b8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_6b8,_Var13);
    c_02.data = pvStack0000000000000018;
    c_02.tab = prStack0000000000000010;
    sVar11 = app/internal/pkg/intid::app_internal_pkg_intid_CompletionReplyRstString(c_02);
    local_5f8 = &string___String_type;
    psStack_5f0 = &gostr_reply_rst;
    local_5e8 = (internal_abi_Type *)uVar8;
    pvStack_5e0 = (unsafe_Pointer)uVar9;
    pvStack_5e0 = runtime::runtime_convTstring((string)sVar11);
    local_5e8 = &string___String_type;
    _Var14.len = 2;
    _Var14.array = (interface___ *)&local_5f8;
    _Var14.cap = 2;
    local_6b8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_6b8,_Var14);
    c_03.data = pvStack0000000000000018;
    c_03.tab = prStack0000000000000010;
    sVar11.len = 0xd;
    sVar11.str = (uint8 *)"sensitive_pos";
    sVar11 = app_internal_web_service_chat_service_getTraceFieldData(c_03,sVar11);
    local_618 = &string___String_type;
    psStack_610 = &gostr_sensitive_pos;
    local_608 = (internal_abi_Type *)uVar8;
    pvStack_600 = (unsafe_Pointer)uVar9;
    pvStack_600 = runtime::runtime_convTstring((string)sVar11);
    local_608 = &string___String_type;
    _Var15.len = 2;
    _Var15.array = (interface___ *)&local_618;
    _Var15.cap = 2;
    local_6b8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_6b8,_Var15);
    c_04.data = pvStack0000000000000018;
    c_04.tab = prStack0000000000000010;
    field.len = 0xe;
    field.str = (uint8 *)"sensitive_word";
    sVar11 = app_internal_web_service_chat_service_getTraceFieldData(c_04,field);
    local_638 = &string___String_type;
    psStack_630 = &gostr_sensitive_word;
    local_628 = (internal_abi_Type *)uVar8;
    pvStack_620 = (unsafe_Pointer)uVar9;
    pvStack_620 = runtime::runtime_convTstring((string)sVar11);
    local_628 = &string___String_type;
    _Var16.len = 2;
    _Var16.array = (interface___ *)&local_638;
    _Var16.cap = 2;
    local_6b8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_6b8,_Var16);
    c_05.data = pvStack0000000000000018;
    c_05.tab = prStack0000000000000010;
    field_00.len = 0xf;
    field_00.str = (uint8 *)"sensitive_input";
    sVar11 = app_internal_web_service_chat_service_getTraceFieldData(c_05,field_00);
    local_658 = &string___String_type;
    psStack_650 = &gostr_sensitive_input;
    local_648 = (internal_abi_Type *)uVar8;
    pvStack_640 = (unsafe_Pointer)uVar9;
    pvStack_640 = runtime::runtime_convTstring((string)sVar11);
    local_648 = &string___String_type;
    _Var17.len = 2;
    _Var17.array = (interface___ *)&local_658;
    _Var17.cap = 2;
    local_6b8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_6b8,_Var17);
    c_06.data = pvStack0000000000000018;
    c_06.tab = prStack0000000000000010;
    field_01.len = 0x12;
    field_01.str = (uint8 *)"sensitive_strategy";
    sVar11 = app_internal_web_service_chat_service_getTraceFieldData(c_06,field_01);
    local_678 = &string___String_type;
    psStack_670 = &gostr_sensitive_strategy;
    local_668 = (internal_abi_Type *)uVar8;
    pvStack_660 = (unsafe_Pointer)uVar9;
    pvStack_660 = runtime::runtime_convTstring((string)sVar11);
    local_668 = &string___String_type;
    _Var18.len = 2;
    _Var18.array = (interface___ *)&local_678;
    _Var18.cap = 2;
    local_6b8 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_6b8,_Var18);
    c_07.data = pvStack0000000000000018;
    c_07.tab = prStack0000000000000010;
    field_02.len = 0xf;
    field_02.str = (uint8 *)"sensitive_label";
    sVar11 = app_internal_web_service_chat_service_getTraceFieldData(c_07,field_02);
    local_698 = &string___String_type;
    psStack_690 = &gostr_sensitive_label;
    local_688 = (internal_abi_Type *)uVar8;
    pvStack_680 = (unsafe_Pointer)uVar9;
    pvStack_680 = runtime::runtime_convTstring((string)sVar11);
    local_688 = &string___String_type;
    _Var19.len = 2;
    _Var19.array = (interface___ *)&local_698;
    _Var19.cap = 2;
    self_00 = go.uber.org/zap::go_uber_org_zap___SugaredLogger__With(local_6b8,_Var19);
    local_6a8 = &string___String_type;
    psStack_6a0 = &gostr_sensitive_reject;
    _Var20.len = 1;
    _Var20.array = (interface___ *)&local_6a8;
    _Var20.cap = 1;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(self_00,_Var20);
    if ((local_548 == 6) &&
       ((((sdword)*local_550 == 0x454a4552 && (*(short *)((int)local_550 + 4) == 0x5443)) ||
        (((sdword)*local_550 == 0x49564552 && (*(short *)((int)local_550 + 4) == 0x5745)))))) {
      mVar21._24_18_ = ZEXT818(0);
      mVar21._0_24_ = ZEXT824(1);
      return mVar21;
    }
    if ((local_548 == 8) && (*local_550 == 0x4b53414d41544144)) {
      return (multireturn_bool_bool_string_error_int_)
             ZEXT3242(CONCAT824(local_500,CONCAT816(local_508,ZEXT816(1) << 0x40)));
    }
  }
  mVar22._24_18_ = ZEXT818(0);
  mVar22._0_24_ = ZEXT824(0);
  return mVar22;
}

