// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionStream  (FUNC-0xe048e0, entry 0xe048e0)


/* WARNING: Removing unreachable block (ram,0x00e05a82) */
/* WARNING: Removing unreachable block (ram,0x00e05468) */
/* WARNING: Removing unreachable block (ram,0x00e05591) */
/* WARNING: Removing unreachable block (ram,0x00e05716) */
/* WARNING: Removing unreachable block (ram,0x00e05084) */
/* WARNING: Removing unreachable block (ram,0x00e04f66) */
/* WARNING: Removing unreachable block (ram,0x00e04c74) */
/* WARNING: Removing unreachable block (ram,0x00e04936) */
/* WARNING: Removing unreachable block (ram,0x00e04c35) */
/* WARNING: Removing unreachable block (ram,0x00e04e7a) */
/* WARNING: Removing unreachable block (ram,0x00e05018) */
/* WARNING: Removing unreachable block (ram,0x00e05180) */
/* WARNING: Removing unreachable block (ram,0x00e05866) */
/* WARNING: Removing unreachable block (ram,0x00e055c4) */
/* WARNING: Removing unreachable block (ram,0x00e054a0) */
/* WARNING: Removing unreachable block (ram,0x00e05ab5) */
/* WARNING: Removing unreachable block (ram,0x00e05899) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context cReq,
   app/internal/web/service/chat_service.CompletionsParam params, encoding/json.RawMessage ~r0,
   error ~r1, int ~r2)
   Golang function info: {@address 021e8cc8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1474
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).doProcessQuestionStream(???, struct? {???, ???})
   ???
   Golang signature [from_rtti_method]: func (*service) doProcessQuestionStream(core.Context,
   chat_service.CompletionsParam) (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__doProcessQuestionStream
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsParam param_3)

{
  bool bVar1;
  time_Duration tVar2;
  unsafe_Pointer pvVar3;
  github_com_pkg_errors_fundamental *pgVar4;
  struct___F_uintptr__X0__chat_service_CompletionsParam__X1__string__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__sync_Map__X7__chat_service_ErrorInfoStr__
  *psVar5;
  struct___F_uintptr__X0__sync_Map__X1_bool__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__chat_service_CompletionsParam__X7_chan_struct_____X8_chan__sse_Event__X9__chat_service_ErrorInfoStr__
  *fn;
  struct___F_uintptr__X0_core_Context__X1__core_context__ *fn_00;
  struct___F_uintptr__X0__error__X1__int__X2__chat_service_service__X3__core_context__X4__sync_Map__X5__chat_service_CompletionsParam__X6_chan_struct_____X7_chan__sse_Event__X8_chan_struct_____
  *fn_01;
  struct___F_uintptr__X0__chat_service_service__X1_core_Context__ *psVar6;
  void *self_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar7;
  internal_abi_Type *piVar8;
  unsafe_Pointer pvVar9;
  string sVar10;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string val;
  time_Time tVar11;
  multireturn_int_int_string_ mVar12;
  multireturn_string_error_int_ mVar13;
  multireturn_encoding_json_RawMessage_error_int_ mVar14;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  multireturn_encoding_json_RawMessage_error_int_ mVar18;
  multireturn_encoding_json_RawMessage_error_int_ mVar19;
  multireturn_encoding_json_RawMessage_error_int_ mVar20;
  multireturn_encoding_json_RawMessage_error_int_ mVar21;
  interface___ iVar22;
  interface___ iVar23;
  interface___ iVar24;
  interface___ iVar25;
  interface___ iVar26;
  interface___ iVar27;
  interface___ iVar28;
  interface___ iVar29;
  multireturn_int_bool_ mVar30;
  interface___ iVar31;
  interface___ iVar32;
  string sVar33;
  string sVar34;
  interface___ iVar35;
  interface___ iVar36;
  interface___ iVar37;
  interface___ iVar38;
  interface___ iVar39;
  interface___ iVar40;
  interface___ iVar41;
  interface___ iVar42;
  interface___ iVar43;
  string sVar44;
  string sVar45;
  string sVar46;
  string sVar47;
  string sVar48;
  __interface___ _Var49;
  time_Time tVar50;
  multireturn_interface____bool_ mVar51;
  multireturn_bool_bool_ mVar52;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 local_2e0 [120];
  undefined1 local_268 [278];
  char local_152;
  char local_151;
  char local_150;
  char local_14f;
  char local_14e;
  char local_14d;
  char local_14c;
  char local_14b;
  bool local_14a;
  char local_149;
  int local_148;
  int local_140;
  uint64 local_138;
  int local_130;
  int local_128;
  int64 local_120;
  uint64 local_118;
  uint16 local_110 [4];
  char *local_108;
  uint8 *local_100;
  runtime_hchan *local_f8;
  runtime_hchan *local_f0;
  runtime_hchan *local_e8;
  runtime_hchan *local_e0;
  runtime_hchan *local_d8;
  uint8 *local_d0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_context *local_c8;
  go_uber_org_zap_SugaredLogger *local_c0;
  github_com_pkg_errors_stack *local_b8;
  time_Location *local_b0;
  int *local_a8;
  string *local_a0;
  string *local_98;
  error *local_90;
  error *local_88;
  error *local_80;
  error *local_78;
  int *local_70;
  int *local_68;
  int *local_60;
  int *local_58;
  app_internal_web_service_chat_service_CompletionsParam *local_50;
  app_internal_web_service_chat_service_ErrorInfoStr *local_48;
  sync_Map *local_40;
  internal_abi_Type *local_38;
  unsafe_Pointer pvStack_30;
  runtime_scase local_28;
  runtime_hchan *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &params@[???]
                       Unresolved local var: sync.Map * &dispatchMap@[???]
                       Unresolved local var: app/internal/web/service/chat_service.ErrorInfoStr *
                       &errorInfo@[???]
                       Unresolved local var: string * &whiteAnswerVector@[???]
                       Unresolved local var: string * &whiteAnswerSensitive@[???]
                       Unresolved local var: error * &tmpErrVector@[???]
                       Unresolved local var: error * &tmpErrSensitive@[???]
                       Unresolved local var: error * &tmpErrModel@[???]
                       Unresolved local var: int * &tmpErrCodeVector@[???]
                       Unresolved local var: int * &tmpErrCodeSensitive@[???]
                       Unresolved local var: int * &tmpErrCodeModel@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChan@[???]
                       Unresolved local var: chan_struct_{} replySig@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChanSafe@[???]
                       Unresolved local var: chan_struct_{} replySigSafe@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.context *
                       c@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool isPreReportError@[???]
                       Unresolved local var: bool isPreReportSuc@[???]
                       Unresolved local var: string errMsg@[???]
                       Unresolved local var: string streamId@[???]
                       Unresolved local var: error err@[???] */
  self_00 = param_2.data;
  pvVar7 = param_2.tab;
  piVar8 = (internal_abi_Type *)0x0;
  pvVar9 = (unsafe_Pointer)0x0;
  while (local_268 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_50 = runtime::runtime_newobject
                       (&app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  (local_50->Model).str = param_3.Model.str;
  local_a8 = &(local_50->Model).len;
  runtime::runtime_duffcopy_0047461a(local_a8,&param_3.Model.len);
  local_40 = runtime::runtime_newobject(&sync::sync_Map___Struct_type.Type);
  local_48 = runtime::runtime_newobject
                       (&app_internal_web_service_chat_service_ErrorInfoStr___Struct_type.Type);
  (local_48->Error).tab = (error_itab *)piVar8;
  (local_48->Error).data = pvVar9;
  local_a0 = runtime::runtime_newobject(&string___String_type);
  local_a0->str = (char *)0x0;
  local_98 = runtime::runtime_newobject(&string___String_type);
  local_98->str = (char *)0x0;
  local_90 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_90->tab = (error_itab *)piVar8;
  local_90->data = pvVar9;
  local_88 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_88->tab = (error_itab *)piVar8;
  local_88->data = pvVar9;
  local_78 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_78->tab = (error_itab *)piVar8;
  local_78->data = pvVar9;
  local_70 = runtime::runtime_newobject(&int___Int_type);
  local_68 = runtime::runtime_newobject(&int___Int_type);
  local_58 = runtime::runtime_newobject(&int___Int_type);
  local_d8 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_e8 = runtime::runtime_makechan(&chan_struct______Chan_type,1);
  local_e0 = runtime::runtime_makechan(&chan__sse_Event___Chan_type,0x1000);
  local_f0 = runtime::runtime_makechan(&chan_struct______Chan_type,1);
  tVar11 = time::time_Now();
  local_b0 = tVar11.loc;
  local_120 = tVar11.ext;
  local_118 = tVar11.wall;
  local_c8 = (*pvVar7->Copy)(self_00);
  mVar12 = app_internal_web_service_chat_service___service__preReportUse(self);
  local_130 = mVar12.~r2.len;
  local_d0 = mVar12.~r2.str;
  local_128 = mVar12.~r1;
  local_138 = mVar12.~r0;
  tVar11 = time::time_Now();
  tVar50.ext = local_120;
  tVar50.wall = local_118;
  tVar50.loc = (time_Location *)local_b0;
  tVar2 = time::time_Time_Sub((time_Time)tVar11,tVar50);
  pvVar3 = runtime::runtime_convT64(tVar2 / 1000000);
  iVar22.data = pvVar3;
  iVar22.tab = (interface____itab *)&int64___Int64_type;
  sVar10.len = 0xf;
  sVar10.str = "pre_report_cost";
  github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_c8->ctx,sVar10,iVar22);
  if (local_128 != 0) {
    local_48->ErrorCode = local_128;
    local_b8 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar4 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar4->msg).len = local_130;
    (pgVar4->msg).str = (char *)local_d0;
    pgVar4->stack = (github_com_pkg_errors_stack *)local_b8;
    (local_48->Error).tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    (local_48->Error).data = pgVar4;
  }
  iVar31.data = &gostr_1_0;
  iVar31.tab = (interface____itab *)&string___String_type;
  mVar51 = sync::sync___Map__Load(local_40,iVar31);
  local_149 = mVar51.~r1;
  iVar32.data = &gostr_1_1;
  iVar32.tab = (interface____itab *)&string___String_type;
  mVar51 = sync::sync___Map__Load(local_40,iVar32);
  local_14a = mVar51.~r1;
  if (local_149 != '\0') {
    bVar1 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    if (!bVar1) {
      sVar10 = strconv::strconv_FormatInt(local_128,10);
      pvVar3 = runtime::runtime_convTstring(sVar10);
      iVar23.data = pvVar3;
      iVar23.tab = (interface____itab *)&string___String_type;
      sVar33.len = 6;
      sVar33.str = "status";
      github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_c8->ctx,sVar33,iVar23)
      ;
      pvVar3 = runtime::runtime_convT64(local_138);
      iVar24.data = pvVar3;
      iVar24.tab = (interface____itab *)&int___Int_type;
      sVar34.len = 9;
      sVar34.str = "http_code";
      github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_c8->ctx,sVar34,iVar24)
      ;
      c.data = local_c8;
      c.tab = (runtime_itab *)
              &v.src.corp.qihoo.net/soweb/go-lego/gin-core::
               _v_src_corp_qihoo_net_soweb_go_lego_gin_core_context__implements__core_Context__itab;
      local_c0 = (go_uber_org_zap_SugaredLogger *)
                 app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
      val = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_38 = piVar8;
      pvStack_30 = pvVar9;
      pvStack_30 = runtime::runtime_convTstring((string)val);
      local_38 = &string___String_type;
      _Var49.len = 1;
      _Var49.array = (interface___ *)&local_38;
      _Var49.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_c0,_Var49);
    }
    mVar14.~r2 = local_48->ErrorCode;
    mVar14.~r1 = local_48->Error;
    mVar14.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar14;
  }
  psVar5 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__chat_service_CompletionsParam__X1__string__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__sync_Map__X7__chat_service_ErrorInfoStr_____Struct_type
                       .Type);
  psVar5->F = (uintptr)
              app_internal_web_service_chat_service___service__doProcessQuestionStream_func1;
  psVar5->X0 = local_50;
  psVar5->X1 = local_a0;
  psVar5->X2 = local_90;
  psVar5->X3 = local_70;
  psVar5->X4 = self;
  psVar5->X5 = local_c8;
  psVar5->X6 = local_40;
  psVar5->X7 = local_48;
  runtime::runtime_newproc((runtime_funcval *)psVar5);
  psVar5 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__chat_service_CompletionsParam__X1__string__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__sync_Map__X7__chat_service_ErrorInfoStr_____Struct_type
                       .Type);
  psVar5->F = (uintptr)
              app_internal_web_service_chat_service___service__doProcessQuestionStream_func2;
  psVar5->X0 = local_50;
  psVar5->X1 = local_98;
  psVar5->X2 = local_88;
  psVar5->X3 = local_68;
  psVar5->X4 = self;
  psVar5->X5 = local_c8;
  psVar5->X6 = local_40;
  psVar5->X7 = local_48;
  runtime::runtime_newproc((runtime_funcval *)psVar5);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__sync_Map__X1_bool__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__chat_service_CompletionsParam__X7_chan_struct_____X8_chan__sse_Event__X9__chat_service_ErrorInfoStr_____Struct_type
                   .Type);
  fn->F = (uintptr)app_internal_web_service_chat_service___service__doProcessQuestionStream_func3;
  fn->X0 = local_40;
  fn->X1 = local_14a;
  fn->X2 = local_78;
  fn->X3 = local_58;
  fn->X4 = self;
  fn->X5 = local_c8;
  fn->X6 = local_50;
  fn->X7 = local_e8;
  fn->X8 = local_d8;
  fn->X9 = local_48;
  runtime::runtime_newproc((runtime_funcval *)fn);
  mVar13 = app_internal_web_service_chat_service___service__streamInit(self);
  local_140 = mVar13.~r0.len;
  local_100 = mVar13.~r0.str;
  if (mVar13.~r1.tab != (runtime_itab *)0x0) {
    mVar15.~r1.tab = (error_itab *)mVar13.~r1.tab;
    mVar15.~r1.data = (unsafe_Pointer)mVar13.~r1.data;
    mVar15.~r2 = mVar13.~r2;
    mVar15.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar15;
  }
                    /* Unresolved local var: bool isVectorError@[???]
                       Unresolved local var: bool isVectorWhiteAnswer@[???]
                       Unresolved local var: bool isVectorNotHit@[???]
                       Unresolved local var: bool isRiskQuestionError@[???]
                       Unresolved local var: bool isRiskQuestionWhiteAnswer@[???]
                       Unresolved local var: bool isRiskQuestionReject@[???]
                       Unresolved local var: bool isRiskQuestionNotHit@[???]
                       Unresolved local var: bool isRiskQuestionSafeModel@[???]
                       Unresolved local var: bool isModelError@[???] */
  fn_00 = runtime::runtime_newobject
                    (&struct___F_uintptr__X0_core_Context__X1__core_context_____Struct_type.Type);
  fn_00->F = (uintptr)app_internal_web_service_chat_service___service__doProcessQuestionStream_func4
  ;
  (fn_00->X0).tab = pvVar7;
  (fn_00->X0).data = self_00;
  fn_00->X1 = local_c8;
  runtime::runtime_newproc((runtime_funcval *)fn_00);
  while( true ) {
    do {
      time::time_Sleep(10000000);
      iVar35.data = &gostr_2_0;
      iVar35.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar35);
      local_150 = mVar51.~r1;
      iVar36.data = &gostr_2_1;
      iVar36.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar36);
      local_152 = mVar51.~r1;
      iVar37.data = &gostr_2_2;
      iVar37.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar37);
      local_151 = mVar51.~r1;
      iVar38.data = &gostr_3_0;
      iVar38.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar38);
      local_14b = mVar51.~r1;
      iVar39.data = &gostr_3_1;
      iVar39.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar39);
      local_14f = mVar51.~r1;
      iVar40.data = &gostr_3_4;
      iVar40.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar40);
      local_14d = mVar51.~r1;
      iVar41.data = &gostr_3_3;
      iVar41.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar41);
      local_14c = mVar51.~r1;
      iVar42.data = &gostr_3_2;
      iVar42.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar42);
      local_14e = mVar51.~r1;
      iVar43.data = &gostr_4_0;
      iVar43.tab = (interface____itab *)&string___String_type;
      mVar51 = sync::sync___Map__Load(local_40,iVar43);
      if (((local_150 != '\0') || (local_14b != '\0')) || (mVar51.~r1 != false)) {
        mVar21.~r2 = local_48->ErrorCode;
        mVar21.~r1 = local_48->Error;
        mVar21.~r0 = (encoding_json_RawMessage)ZEXT824(0);
        return mVar21;
      }
    } while (local_14a == false);
    if (local_152 != '\0') break;
    if (local_14a != false) {
      if ((local_151 != '\0') && (local_14f != '\0')) break;
      if (local_14a != false) {
        if ((local_151 != '\0') && (local_14d != '\0')) {
          iVar25.data = &gostr_RiskQuestionReject;
          iVar25.tab = (interface____itab *)&string___String_type;
          sVar44.len = 0x10;
          sVar44.str = "reply_rst_source";
          github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set
                    (local_c8->ctx,sVar44,iVar25);
          psVar6 = runtime::runtime_newobject
                             (&struct___F_uintptr__X0__chat_service_service__X1_core_Context_____Struct_type
                               .Type);
          psVar6->F = (uintptr)
                      app_internal_web_service_chat_service___service__doProcessQuestionStream_func6
          ;
          psVar6->X0 = self;
          (psVar6->X1).tab = pvVar7;
          (psVar6->X1).data = self_00;
          runtime::runtime_newproc((runtime_funcval *)psVar6);
          runtime::runtime_duffcopy_0047461a(local_2e0,local_a8);
          app_internal_web_service_chat_service___service__doProcessSensitiveInputReject(self);
          mVar16.~r1.tab = (error_itab *)0x0;
          mVar16.~r1.data = (unsafe_Pointer)0x0;
          mVar16.~r0.array = (uint8 *)0x0;
          mVar16.~r0.len = 0;
          mVar16.~r0.cap = 0;
          mVar16.~r2 = 0;
          return mVar16;
        }
        if (local_14a != false) {
          if ((local_151 == '\0') || (local_14c == '\0')) {
            if (((local_14a != false) && (local_151 != '\0')) && (local_14e != '\0')) {
                    /* Unresolved local var: error * &tmpErrSafeModel@[???]
                       Unresolved local var: int * &tmpErrCodeSafeModel@[???]
                       Unresolved local var: chan_struct_{} replySigSafeError@[???] */
              local_80 = runtime::runtime_newobject(&error___Interface_type.Type);
              local_80->tab = (error_itab *)piVar8;
              local_80->data = pvVar9;
              local_60 = runtime::runtime_newobject(&int___Int_type);
              local_f8 = runtime::runtime_makechan(&chan_struct______Chan_type,1);
              fn_01 = runtime::runtime_newobject
                                (&struct___F_uintptr__X0__error__X1__int__X2__chat_service_service__X3__core_context__X4__sync_Map__X5__chat_service_CompletionsParam__X6_chan_struct_____X7_chan__sse_Event__X8_chan_struct________Struct_type
                                  .Type);
              fn_01->F = (uintptr)
                         app_internal_web_service_chat_service___service__doProcessQuestionStream_func8
              ;
              fn_01->X0 = local_80;
              fn_01->X1 = local_60;
              fn_01->X2 = self;
              fn_01->X3 = local_c8;
              fn_01->X4 = local_40;
              fn_01->X5 = local_50;
              fn_01->X6 = local_f0;
              fn_01->X7 = local_e0;
              fn_01->X8 = local_f8;
              runtime::runtime_newproc((runtime_funcval *)fn_01);
              local_18 = local_f0;
              local_28.c = local_f8;
              local_28.elem = pvVar9;
              pvStack_10 = pvVar9;
              mVar30 = runtime::runtime_selectgo(&local_28,local_110,(uintptr *)0x0,0,2,true);
              if (mVar30.~r0 == 0) {
                mVar19.~r2 = *local_60;
                mVar19.~r1 = *local_80;
                mVar19.~r0 = (encoding_json_RawMessage)ZEXT824(0);
                return mVar19;
              }
              iVar27.data = &gostr_RiskQuestionSafeModel;
              iVar27.tab = (interface____itab *)&string___String_type;
              sVar46.len = 0x10;
              sVar46.str = "reply_rst_source";
              github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set
                        (local_c8->ctx,sVar46,iVar27);
              psVar6 = runtime::runtime_newobject
                                 (&struct___F_uintptr__X0__chat_service_service__X1_core_Context_____Struct_type
                                   .Type);
              psVar6->F = (uintptr)
                          app_internal_web_service_chat_service___service__doProcessQuestionStream_func9
              ;
              psVar6->X0 = self;
              (psVar6->X1).tab = pvVar7;
              (psVar6->X1).data = self_00;
              runtime::runtime_newproc((runtime_funcval *)psVar6);
              runtime::runtime_duffcopy_0047461a(local_2e0,local_a8);
              app_internal_web_service_chat_service___service__processMain(self);
              mVar18.~r1.tab = (error_itab *)0x0;
              mVar18.~r1.data = (unsafe_Pointer)0x0;
              mVar18.~r0.array = (uint8 *)0x0;
              mVar18.~r0.len = 0;
              mVar18.~r0.cap = 0;
              mVar18.~r2 = 0;
              return mVar18;
            }
          }
          else {
            mVar52 = runtime::runtime_selectnbrecv((unsafe_Pointer)0x0,local_e8);
            if (mVar52.~r0 != false) {
              iVar26.data = &gostr_ModelGenerate;
              iVar26.tab = (interface____itab *)&string___String_type;
              sVar45.len = 0x10;
              sVar45.str = "reply_rst_source";
              github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set
                        (local_c8->ctx,sVar45,iVar26);
              psVar6 = runtime::runtime_newobject
                                 (&struct___F_uintptr__X0__chat_service_service__X1_core_Context_____Struct_type
                                   .Type);
              psVar6->F = (uintptr)
                          app_internal_web_service_chat_service___service__doProcessQuestionStream_func7
              ;
              psVar6->X0 = self;
              (psVar6->X1).tab = pvVar7;
              (psVar6->X1).data = self_00;
              runtime::runtime_newproc((runtime_funcval *)psVar6);
              runtime::runtime_duffcopy_0047461a(local_2e0,local_a8);
              app_internal_web_service_chat_service___service__processMain(self);
              mVar17.~r1.tab = (error_itab *)0x0;
              mVar17.~r1.data = (unsafe_Pointer)0x0;
              mVar17.~r0.array = (uint8 *)0x0;
              mVar17.~r0.len = 0;
              mVar17.~r0.cap = 0;
              mVar17.~r2 = 0;
              return mVar17;
            }
          }
        }
      }
    }
  }
                    /* Unresolved local var: string tmpWhiteAnswer@[???] */
  if (local_14a == false) {
    local_148 = 0;
    local_108 = (char *)0x0;
    bVar1 = true;
  }
  else if (local_152 == '\0') {
    bVar1 = local_14a == false;
    local_148 = 0;
    local_108 = (char *)0x0;
  }
  else {
    iVar28.data = &gostr_VectorWhiteAnswer;
    iVar28.tab = (interface____itab *)&string___String_type;
    sVar47.len = 0x10;
    sVar47.str = "reply_rst_source";
    github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_c8->ctx,sVar47,iVar28);
    local_108 = local_a0->str;
    local_148 = local_a0->len;
    bVar1 = local_14a == false;
  }
  if (((!bVar1) && (local_151 != '\0')) && (local_14f != '\0')) {
    iVar29.data = &gostr_RiskQuestionWhiteAnswer;
    iVar29.tab = (interface____itab *)&string___String_type;
    sVar48.len = 0x10;
    sVar48.str = "reply_rst_source";
    github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_c8->ctx,sVar48,iVar29);
    local_108 = local_98->str;
    local_148 = local_98->len;
  }
  psVar6 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__chat_service_service__X1_core_Context_____Struct_type
                       .Type);
  psVar6->F = (uintptr)
              app_internal_web_service_chat_service___service__doProcessQuestionStream_func5;
  psVar6->X0 = self;
  (psVar6->X1).tab = pvVar7;
  (psVar6->X1).data = self_00;
  runtime::runtime_newproc((runtime_funcval *)psVar6);
  runtime::runtime_duffcopy_0047461a(local_2e0,local_a8);
  app_internal_web_service_chat_service___service__doProcessWhiteAnswer(self);
  mVar20.~r1.tab = (error_itab *)0x0;
  mVar20.~r1.data = (unsafe_Pointer)0x0;
  mVar20.~r0.array = (uint8 *)0x0;
  mVar20.~r0.len = 0;
  mVar20.~r0.cap = 0;
  mVar20.~r2 = 0;
  return mVar20;
}

