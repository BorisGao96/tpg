// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream  (FUNC-0xe108e0, entry 0xe108e0)


/* WARNING: Removing unreachable block (ram,0x00e11837) */
/* WARNING: Removing unreachable block (ram,0x00e113ce) */
/* WARNING: Removing unreachable block (ram,0x00e114d1) */
/* WARNING: Removing unreachable block (ram,0x00e11690) */
/* WARNING: Removing unreachable block (ram,0x00e115d0) */
/* WARNING: Removing unreachable block (ram,0x00e10fd8) */
/* WARNING: Removing unreachable block (ram,0x00e10e3a) */
/* WARNING: Removing unreachable block (ram,0x00e10bf4) */
/* WARNING: Removing unreachable block (ram,0x00e10936) */
/* WARNING: Removing unreachable block (ram,0x00e10c33) */
/* WARNING: Removing unreachable block (ram,0x00e10f26) */
/* WARNING: Removing unreachable block (ram,0x00e11040) */
/* WARNING: Removing unreachable block (ram,0x00e115f7) */
/* WARNING: Removing unreachable block (ram,0x00e116b7) */
/* WARNING: Removing unreachable block (ram,0x00e114f8) */
/* WARNING: Removing unreachable block (ram,0x00e113f5) */
/* WARNING: Removing unreachable block (ram,0x00e11860) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context cReq,
   app/internal/web/service/chat_service.CompletionsParam params, encoding/json.RawMessage ~r0,
   error ~r1, int ~r2)
   Golang function info: {@address 021e9108 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2440
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream(???, struct? {???,
   ???}) ???
   Golang signature [from_rtti_method]: func (*service) doProcessQuestionNotStream(core.Context,
   chat_service.CompletionsParam) (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__doProcessQuestionNotStream
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsParam param_3)

{
  error_itab *peVar1;
  bool bVar2;
  time_Duration tVar3;
  unsafe_Pointer pvVar4;
  github_com_pkg_errors_fundamental *pgVar5;
  struct___F_uintptr__X0__chat_service_CompletionsParam__X1__string__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__sync_Map__X7__chat_service_ErrorInfoStr__
  *psVar6;
  struct___F_uintptr__X0__sync_Map__X1_bool__X2__json_RawMessage__X3__error__X4__int__X5__chat_service_service__X6__core_context__X7__chat_service_CompletionsParam__X8__chat_service_ErrorInfoStr__
  *fn;
  internal_abi_Type *piVar7;
  unsafe_Pointer pvVar8;
  string sVar9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string val;
  time_Time tVar10;
  multireturn_int_int_string_ mVar11;
  multireturn_encoding_json_RawMessage_error_int_ mVar12;
  multireturn_encoding_json_RawMessage_error_int_ mVar13;
  multireturn_encoding_json_RawMessage_error_int_ mVar14;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  multireturn_encoding_json_RawMessage_error_int_ mVar18;
  multireturn_encoding_json_RawMessage_error_int_ mVar19;
  interface___ iVar20;
  interface___ iVar21;
  interface___ iVar22;
  interface___ iVar23;
  interface___ iVar24;
  interface___ iVar25;
  interface___ iVar26;
  interface___ iVar27;
  interface___ iVar28;
  interface___ iVar29;
  string sVar30;
  string sVar31;
  interface___ iVar32;
  interface___ iVar33;
  interface___ iVar34;
  interface___ iVar35;
  interface___ iVar36;
  interface___ iVar37;
  interface___ iVar38;
  interface___ iVar39;
  interface___ iVar40;
  interface___ iVar41;
  string sVar42;
  string sVar43;
  string sVar44;
  string sVar45;
  string sVar46;
  __interface___ _Var47;
  time_Time tVar48;
  multireturn_interface____bool_ mVar49;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 local_260 [120];
  undefined1 local_1e8 [269];
  char local_db;
  char local_da;
  char local_d9;
  char local_d8;
  char local_d7;
  char local_d6;
  char local_d5;
  char local_d4;
  bool local_d3;
  char local_d2;
  char local_d1;
  uint64 local_d0;
  int local_c8;
  int local_c0;
  int64 local_b8;
  uint64 local_b0;
  uint8 *local_a8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_context *local_a0;
  go_uber_org_zap_SugaredLogger *local_98;
  github_com_pkg_errors_stack *local_90;
  time_Location *local_88;
  int *local_80;
  string *local_78;
  string *local_70;
  error *local_68;
  error *local_60;
  error *local_58;
  int *local_50;
  int *local_48;
  int *local_40;
  encoding_json_RawMessage *local_38;
  app_internal_web_service_chat_service_CompletionsParam *local_30;
  app_internal_web_service_chat_service_ErrorInfoStr *local_28;
  sync_Map *local_20;
  internal_abi_Type *local_18;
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
                       Unresolved local var: encoding/json.RawMessage * &reply@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.context *
                       c@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool isPreReportError@[???]
                       Unresolved local var: bool isPreReportSuc@[???]
                       Unresolved local var: string errMsg@[???] */
  piVar7 = (internal_abi_Type *)0x0;
  pvVar8 = (unsafe_Pointer)0x0;
  while (local_1e8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_30 = runtime::runtime_newobject
                       (&app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type);
  (local_30->Model).str = param_3.Model.str;
  local_80 = &(local_30->Model).len;
  runtime::runtime_duffcopy_0047461a(local_80,&param_3.Model.len);
  local_20 = runtime::runtime_newobject(&sync::sync_Map___Struct_type.Type);
  local_28 = runtime::runtime_newobject
                       (&app_internal_web_service_chat_service_ErrorInfoStr___Struct_type.Type);
  (local_28->Error).tab = (error_itab *)piVar7;
  (local_28->Error).data = pvVar8;
  local_78 = runtime::runtime_newobject(&string___String_type);
  local_78->str = (char *)0x0;
  local_70 = runtime::runtime_newobject(&string___String_type);
  local_70->str = (char *)0x0;
  local_68 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_68->tab = (error_itab *)piVar7;
  local_68->data = pvVar8;
  local_60 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_60->tab = (error_itab *)piVar7;
  local_60->data = pvVar8;
  local_58 = runtime::runtime_newobject(&error___Interface_type.Type);
  local_58->tab = (error_itab *)piVar7;
  local_58->data = pvVar8;
  local_50 = runtime::runtime_newobject(&int___Int_type);
  local_48 = runtime::runtime_newobject(&int___Int_type);
  local_40 = runtime::runtime_newobject(&int___Int_type);
  local_38 = runtime::runtime_newobject(&encoding/json::encoding_json_RawMessage___Slice_type.Type);
  local_38->array = (uint8 *)0x0;
  tVar10 = time::time_Now();
  local_88 = tVar10.loc;
  local_b8 = tVar10.ext;
  local_b0 = tVar10.wall;
  local_a0 = (*(param_2.tab)->Copy)(param_2.data);
  mVar11 = app_internal_web_service_chat_service___service__preReportUse(self);
  local_c8 = mVar11.~r2.len;
  local_a8 = mVar11.~r2.str;
  local_c0 = mVar11.~r1;
  local_d0 = mVar11.~r0;
  tVar10 = time::time_Now();
  tVar48.ext = local_b8;
  tVar48.wall = local_b0;
  tVar48.loc = (time_Location *)local_88;
  tVar3 = time::time_Time_Sub((time_Time)tVar10,tVar48);
  pvVar4 = runtime::runtime_convT64(tVar3 / 1000000);
  iVar20.data = pvVar4;
  iVar20.tab = (interface____itab *)&int64___Int64_type;
  sVar9.len = 0xf;
  sVar9.str = "pre_report_cost";
  github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_a0->ctx,sVar9,iVar20);
  if (local_c0 != 0) {
    local_28->ErrorCode = local_c0;
    local_90 = github.com/pkg/errors::github_com_pkg_errors_callers();
    pgVar5 = runtime::runtime_newobject
                       (&github.com/pkg/errors::github_com_pkg_errors_fundamental___Struct_type.Type
                       );
    (pgVar5->msg).len = local_c8;
    (pgVar5->msg).str = (char *)local_a8;
    pgVar5->stack = (github_com_pkg_errors_stack *)local_90;
    (local_28->Error).tab =
         (error_itab *)
         &github.com/pkg/errors::_github_com_pkg_errors_fundamental__implements__error__itab;
    (local_28->Error).data = pgVar5;
  }
  iVar28.data = &gostr_1_0;
  iVar28.tab = (interface____itab *)&string___String_type;
  mVar49 = sync::sync___Map__Load(local_20,iVar28);
  local_d2 = mVar49.~r1;
  iVar29.data = &gostr_1_1;
  iVar29.tab = (interface____itab *)&string___String_type;
  mVar49 = sync::sync___Map__Load(local_20,iVar29);
  local_d3 = mVar49.~r1;
  if (local_d2 != '\0') {
    bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil
                      ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2);
    if (!bVar2) {
      sVar9 = strconv::strconv_FormatInt(local_c0,10);
      pvVar4 = runtime::runtime_convTstring(sVar9);
      iVar21.data = pvVar4;
      iVar21.tab = (interface____itab *)&string___String_type;
      sVar30.len = 6;
      sVar30.str = "status";
      github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_a0->ctx,sVar30,iVar21)
      ;
      pvVar4 = runtime::runtime_convT64(local_d0);
      iVar22.data = pvVar4;
      iVar22.tab = (interface____itab *)&int___Int_type;
      sVar31.len = 9;
      sVar31.str = "http_code";
      github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_a0->ctx,sVar31,iVar22)
      ;
      c.data = local_a0;
      c.tab = (runtime_itab *)
              &v.src.corp.qihoo.net/soweb/go-lego/gin-core::
               _v_src_corp_qihoo_net_soweb_go_lego_gin_core_context__implements__core_Context__itab;
      local_98 = (go_uber_org_zap_SugaredLogger *)
                 app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
      val = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_18 = piVar7;
      pvStack_10 = pvVar8;
      pvStack_10 = runtime::runtime_convTstring((string)val);
      local_18 = &string___String_type;
      _Var47.len = 1;
      _Var47.array = (interface___ *)&local_18;
      _Var47.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_98,_Var47);
    }
    mVar12.~r2 = local_28->ErrorCode;
    mVar12.~r1 = local_28->Error;
    mVar12.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar12;
  }
  psVar6 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__chat_service_CompletionsParam__X1__string__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__sync_Map__X7__chat_service_ErrorInfoStr_____Struct_type
                       .Type);
  psVar6->F = (uintptr)
              app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func1;
  psVar6->X0 = local_30;
  psVar6->X1 = local_78;
  psVar6->X2 = local_68;
  psVar6->X3 = local_50;
  psVar6->X4 = self;
  psVar6->X5 = local_a0;
  psVar6->X6 = local_20;
  psVar6->X7 = local_28;
  runtime::runtime_newproc((runtime_funcval *)psVar6);
  psVar6 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__chat_service_CompletionsParam__X1__string__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__sync_Map__X7__chat_service_ErrorInfoStr_____Struct_type
                       .Type);
  psVar6->F = (uintptr)
              app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func2;
  psVar6->X0 = local_30;
  psVar6->X1 = local_70;
  psVar6->X2 = local_60;
  psVar6->X3 = local_48;
  psVar6->X4 = self;
  psVar6->X5 = local_a0;
  psVar6->X6 = local_20;
  psVar6->X7 = local_28;
  runtime::runtime_newproc((runtime_funcval *)psVar6);
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__sync_Map__X1_bool__X2__json_RawMessage__X3__error__X4__int__X5__chat_service_service__X6__core_context__X7__chat_service_CompletionsParam__X8__chat_service_ErrorInfoStr_____Struct_type
                   .Type);
  fn->F = (uintptr)app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func3
  ;
  fn->X0 = local_20;
  fn->X1 = local_d3;
  fn->X2 = local_38;
  fn->X3 = local_58;
  fn->X4 = local_40;
  fn->X5 = self;
  fn->X6 = local_a0;
  fn->X7 = local_30;
  fn->X8 = local_28;
  runtime::runtime_newproc((runtime_funcval *)fn);
  while( true ) {
    do {
                    /* Unresolved local var: bool isModelError@[???]
                       Unresolved local var: bool isModelGenerate@[???]
                       Unresolved local var: bool isVectorError@[???]
                       Unresolved local var: bool isVectorWhiteAnswer@[???]
                       Unresolved local var: bool isVectorNotHit@[???]
                       Unresolved local var: bool isRiskQuestionError@[???]
                       Unresolved local var: bool isRiskQuestionWhiteAnswer@[???]
                       Unresolved local var: bool isRiskQuestionReject@[???]
                       Unresolved local var: bool isRiskQuestionNotHit@[???]
                       Unresolved local var: bool isRiskQuestionSafeModel@[???] */
      time::time_Sleep(10000000);
      iVar32.data = &gostr_2_0;
      iVar32.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar32);
      local_d9 = mVar49.~r1;
      iVar33.data = &gostr_2_1;
      iVar33.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar33);
      local_db = mVar49.~r1;
      iVar34.data = &gostr_2_2;
      iVar34.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar34);
      local_da = mVar49.~r1;
      iVar35.data = &gostr_3_0;
      iVar35.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar35);
      local_d4 = mVar49.~r1;
      iVar36.data = &gostr_3_1;
      iVar36.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar36);
      local_d8 = mVar49.~r1;
      iVar37.data = &gostr_3_4;
      iVar37.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar37);
      local_d6 = mVar49.~r1;
      iVar38.data = &gostr_3_3;
      iVar38.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar38);
      local_d5 = mVar49.~r1;
      iVar39.data = &gostr_3_2;
      iVar39.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar39);
      local_d7 = mVar49.~r1;
      iVar40.data = &gostr_4_0;
      iVar40.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar40);
      local_d1 = mVar49.~r1;
      iVar41.data = &gostr_4_1;
      iVar41.tab = (interface____itab *)&string___String_type;
      mVar49 = sync::sync___Map__Load(local_20,iVar41);
      if (((local_d9 != '\0') || (local_d4 != '\0')) || (local_d1 != '\0')) {
        mVar19.~r2 = local_28->ErrorCode;
        mVar19.~r1 = local_28->Error;
        mVar19.~r0 = (encoding_json_RawMessage)ZEXT824(0);
        return mVar19;
      }
    } while (local_d3 == false);
    if (local_db != '\0') break;
    if (local_d3 != false) {
      if ((local_da != '\0') && (local_d8 != '\0')) break;
      if (local_d3 != false) {
        if ((local_da != '\0') && (local_d6 != '\0')) {
          iVar23.data = &gostr_RiskQuestionReject;
          iVar23.tab = (interface____itab *)&string___String_type;
          sVar42.len = 0x10;
          sVar42.str = "reply_rst_source";
          github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set
                    (local_a0->ctx,sVar42,iVar23);
          runtime::runtime_duffcopy_0047461a(local_260,local_80);
          mVar15 = app_internal_web_service_chat_service___service__doProcessSensitiveInputRejectNotStream
                             (self);
          mVar13.~r2 = mVar15.~r2;
          mVar13.~r1.data = mVar15.~r1.data;
          local_38->len = mVar15.~r0.len;
          local_38->cap = mVar15.~r0.cap;
          local_38->array = mVar15.~r0.array;
          (local_28->Error).tab = mVar15.~r1.tab;
          (local_28->Error).data = mVar13.~r1.data;
          local_28->ErrorCode = mVar13.~r2;
          mVar13.~r1.tab = (local_28->Error).tab;
          mVar13.~r0 = *local_38;
          return mVar13;
        }
        if (local_d3 != false) {
          if (((local_da != '\0') && (local_d5 != '\0')) && (mVar49.~r1 != false)) {
            iVar24.data = &gostr_ModelGenerate;
            iVar24.tab = (interface____itab *)&string___String_type;
            sVar43.len = 0x10;
            sVar43.str = "reply_rst_source";
            github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set
                      (local_a0->ctx,sVar43,iVar24);
            runtime::runtime_duffcopy_0047461a(local_260,local_80);
            mVar15 = app_internal_web_service_chat_service___service__processMainNotStream(self);
            mVar14.~r2 = mVar15.~r2;
            mVar14.~r1.data = mVar15.~r1.data;
            local_38->len = mVar15.~r0.len;
            local_38->cap = mVar15.~r0.cap;
            local_38->array = mVar15.~r0.array;
            (local_28->Error).tab = mVar15.~r1.tab;
            (local_28->Error).data = mVar14.~r1.data;
            local_28->ErrorCode = mVar14.~r2;
            mVar14.~r1.tab = (local_28->Error).tab;
            mVar14.~r0 = *local_38;
            return mVar14;
          }
          if (((local_d3 != false) && (local_da != '\0')) && (local_d7 != '\0')) {
            iVar25.data = &gostr_RiskQuestionSafeModel;
            iVar25.tab = (interface____itab *)&string___String_type;
            sVar44.len = 0x10;
            sVar44.str = "reply_rst_source";
            github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set
                      (local_a0->ctx,sVar44,iVar25);
            runtime::runtime_duffcopy_0047461a(local_260,local_80);
            mVar15 = app_internal_web_service_chat_service___service__processModelGenerateNotStream
                               (self);
            mVar17.~r2 = mVar15.~r2;
            mVar17.~r1.data = mVar15.~r1.data;
            local_38->len = mVar15.~r0.len;
            local_38->cap = mVar15.~r0.cap;
            local_38->array = mVar15.~r0.array;
            (local_28->Error).tab = mVar15.~r1.tab;
            (local_28->Error).data = mVar17.~r1.data;
            local_28->ErrorCode = mVar17.~r2;
            peVar1 = (local_28->Error).tab;
            if (peVar1 == (error_itab *)0x0) {
              runtime::runtime_duffcopy_0047461a(local_260,local_80);
              mVar15 = app_internal_web_service_chat_service___service__processMainNotStream(self);
              mVar16.~r2 = mVar15.~r2;
              mVar16.~r1.data = mVar15.~r1.data;
              local_38->len = mVar15.~r0.len;
              local_38->cap = mVar15.~r0.cap;
              local_38->array = mVar15.~r0.array;
              (local_28->Error).tab = mVar15.~r1.tab;
              (local_28->Error).data = mVar16.~r1.data;
              local_28->ErrorCode = mVar16.~r2;
              mVar16.~r1.tab = (local_28->Error).tab;
              mVar16.~r0 = *local_38;
              return mVar16;
            }
            mVar17.~r1.tab = peVar1;
            mVar17.~r0 = (encoding_json_RawMessage)ZEXT824(0);
            return mVar17;
          }
        }
      }
    }
  }
                    /* Unresolved local var: string tmpWhiteAnswer@[???] */
  if (local_d3 == false) {
    bVar2 = true;
  }
  else if (local_db == '\0') {
    bVar2 = local_d3 == false;
  }
  else {
    iVar26.data = &gostr_VectorWhiteAnswer;
    iVar26.tab = (interface____itab *)&string___String_type;
    sVar45.len = 0x10;
    sVar45.str = "reply_rst_source";
    github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_a0->ctx,sVar45,iVar26);
    bVar2 = local_d3 == false;
  }
  if (((!bVar2) && (local_da != '\0')) && (local_d8 != '\0')) {
    iVar27.data = &gostr_RiskQuestionWhiteAnswer;
    iVar27.tab = (interface____itab *)&string___String_type;
    sVar46.len = 0x10;
    sVar46.str = "reply_rst_source";
    github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_a0->ctx,sVar46,iVar27);
  }
  runtime::runtime_duffcopy_0047461a(local_260,local_80);
  mVar15 = app_internal_web_service_chat_service___service__doProcessWhiteAnswerNotStream(self);
  mVar18.~r2 = mVar15.~r2;
  mVar18.~r1.data = mVar15.~r1.data;
  local_38->len = mVar15.~r0.len;
  local_38->cap = mVar15.~r0.cap;
  local_38->array = mVar15.~r0.array;
  (local_28->Error).tab = mVar15.~r1.tab;
  (local_28->Error).data = mVar18.~r1.data;
  local_28->ErrorCode = mVar18.~r2;
  mVar18.~r1.tab = (local_28->Error).tab;
  mVar18.~r0 = *local_38;
  return mVar18;
}

