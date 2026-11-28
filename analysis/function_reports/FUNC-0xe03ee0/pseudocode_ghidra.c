// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processModelGenerateNotStream  (FUNC-0xe03ee0, entry 0xe03ee0)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processModelGenerateNotStream(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, sync.Map * dispatchMap,
   app/internal/web/service/chat_service.CompletionsParam params, encoding/json.RawMessage ~r0,
   error ~r1, int ~r2)
   Golang function info: {@address 021e8c78 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1390
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).processModelGenerateNotStream(???, struct? {???,
   ???}, ???) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   processModelGenerateNotStream(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__processModelGenerateNotStream
          (app_internal_web_service_chat_service_service *self)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx_02;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  bool bVar3;
  char cVar4;
  time_Duration tVar5;
  unsafe_Pointer pvVar6;
  int extraout_RAX;
  void *in_RCX;
  runtime_itab *in_RBX;
  sync_Map *in_RDI;
  internal_abi_Type *piVar7;
  undefined8 uVar8;
  string sVar9;
  string sVar10;
  time_Time tVar11;
  __uint8 _Var12;
  multireturn_encoding_json_RawMessage_error_int_ mVar13;
  multireturn_encoding_json_RawMessage_error_int_ mVar14;
  multireturn_encoding_json_RawMessage_error_int_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  multireturn_string_encoding_json_RawMessage_error_int_ mVar18;
  interface___ iVar19;
  interface___ iVar20;
  interface___ iVar21;
  interface___ iVar22;
  interface___ iVar23;
  interface___ iVar24;
  interface___ iVar25;
  interface___ iVar26;
  time_Time tVar27;
  __interface___ _Var28;
  __interface___ _Var29;
  __interface___ _Var30;
  app_internal_web_service_chat_service_service *self_spill;
  undefined1 uStack0000000000000010;
  app_internal_web_service_chat_service_service *paStack0000000000000160;
  runtime_itab *prStack0000000000000168;
  void *pvStack0000000000000170;
  sync_Map *psStack0000000000000178;
  undefined1 auStackY_710 [128];
  unsafe_Pointer in_stack_fffffffffffff978;
  string in_stack_fffffffffffff980;
  encoding_json_RawMessage in_stack_fffffffffffff990;
  undefined1 local_610 [384];
  int local_490;
  int local_488;
  int local_480;
  int local_478;
  int local_470;
  error_itab *local_468;
  uint64 local_460;
  int64 local_458;
  uint8 *local_450;
  uint8 *local_448;
  void *local_440;
  go_uber_org_zap_SugaredLogger *local_438;
  runtime_itab *local_430;
  time_Location *local_428;
  sync_Map *local_420;
  internal_abi_Type *local_418;
  unsafe_Pointer pvStack_410;
  undefined1 local_408 [432];
  char local_258;
  char local_257;
  undefined1 local_208 [512];
  
  piVar7 = (internal_abi_Type *)0x0;
  uVar8 = 0;
  paStack0000000000000160 = self;
  pvStack0000000000000170 = in_RCX;
  prStack0000000000000168 = in_RBX;
  psStack0000000000000178 = in_RDI;
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: bool useSaasSafetyReplyModel@[???]
                       Unresolved local var: bool useAscendSafetyReplyModel@[???]
                       Unresolved local var: encoding/json.RawMessage reply@[???]
                       Unresolved local var: string newModel@[???]
                       Unresolved local var: encoding/json.RawMessage modelParams@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  while (local_610 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_420 = psStack0000000000000178;
  tVar11 = time::time_Now();
  local_428 = tVar11.loc;
  local_458 = tVar11.ext;
  local_460 = tVar11.wall;
  runtime::runtime_duffcopy_0047461a(auStackY_710 + 0x88,&uStack0000000000000010);
  mVar18 = app_internal_web_service_chat_service___service__getModelParam(paStack0000000000000160);
  local_470 = mVar18.~r3;
  local_440 = mVar18.~r2.data;
  local_430 = mVar18.~r2.tab;
  local_478 = mVar18.~r1.cap;
  local_480 = mVar18.~r1.len;
  local_448 = mVar18.~r1.array;
  _uStack0000000000000010 = mVar18.~r0.len;
  ctx.data = pvStack0000000000000170;
  ctx.tab = prStack0000000000000168;
  bVar3 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar3) {
    tVar11 = time::time_Now();
    tVar27.ext = local_458;
    tVar27.wall = local_460;
    tVar27.loc = (time_Location *)local_428;
    tVar5 = time::time_Time_Sub((time_Time)tVar11,tVar27);
    pvVar6 = runtime::runtime_convT64(tVar5 / 1000000);
    (**(code **)&prStack0000000000000168[0xb].hash)
              (pvStack0000000000000170,"get_model_param_cost",0x14,&int64___Int64_type,pvVar6);
  }
  if (local_430 != (runtime_itab *)0x0) {
    ctx_00.data = pvStack0000000000000170;
    ctx_00.tab = prStack0000000000000168;
    bVar3 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_00);
    if (!bVar3) {
      sVar9 = strconv::strconv_FormatInt(local_470,10);
      pvVar6 = runtime::runtime_convTstring(sVar9);
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"status",6,&string___String_type,pvVar6);
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1148);
      if (local_470 == 0x27a2) {
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1150);
      }
      _Var12 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_470);
      sVar9 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var12.array,_Var12.len);
      pvVar6 = runtime::runtime_convTstring(sVar9);
      (**(code **)&prStack0000000000000168[0xb].hash)
                (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar6);
      c.data = pvStack0000000000000170;
      c.tab = prStack0000000000000168;
      local_438 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
      sVar10 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                         (paStack0000000000000160);
      local_418 = piVar7;
      pvStack_410 = (unsafe_Pointer)uVar8;
      pvStack_410 = runtime::runtime_convTstring((string)sVar10);
      local_418 = &string___String_type;
      _Var28.len = 1;
      _Var28.array = (interface___ *)&local_418;
      _Var28.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_438,_Var28);
    }
    iVar19.data = runtime_staticuint64s + 1;
    iVar19.tab = (interface____itab *)&bool___Bool_type;
    iVar23.data = &gostr_4_0;
    iVar23.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(local_420,iVar23,iVar19);
    mVar13.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_470);
    mVar13.~r1.data = local_440;
    mVar13.~r1.tab = local_430;
    mVar13.~r2 = local_470;
    return mVar13;
  }
  runtime::runtime_duffzero_004742f8(local_208);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_208,auStackY_710 + 0x80);
  runtime::runtime_duffcopy_00474580(local_408,local_208);
  if (extraout_RAX != 0) {
    local_258 = '\0';
    local_257 = '\0';
  }
  if (local_258 == '\0') {
    if (local_257 == '\0') {
      if (_uStack0000000000000010 < 0x1f) {
        cVar4 = '\0';
      }
      else {
        cVar4 = runtime::runtime_memequal(mVar18.~r0.str,"360gpt-turbo-32k-responsibility",0x1f);
      }
    }
    else {
      cVar4 = '\0';
    }
  }
  else {
    cVar4 = '\0';
  }
  if (cVar4 == '\0') {
    vVar2.data = in_stack_fffffffffffff978;
    vVar2.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)self_spill;
    mVar14 = (*((paStack0000000000000160->openaiModel).tab)->GetResultNotStream)
                       ((paStack0000000000000160->openaiModel).data,vVar2,in_stack_fffffffffffff980,
                        in_stack_fffffffffffff990);
    local_488 = mVar14.~r0.cap;
    local_468 = mVar14.~r1.tab;
    local_490 = mVar14.~r0.len;
    local_450 = mVar14.~r0.array;
    if (local_468 != (error_itab *)0x0) {
      ctx_02.data = pvStack0000000000000170;
      ctx_02.tab = prStack0000000000000168;
      local_470 = mVar14.~r2;
      local_440 = mVar14.~r1.data;
      bVar3 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_02);
      if (!bVar3) {
        sVar9 = strconv::strconv_FormatInt(local_470,10);
        pvVar6 = runtime::runtime_convTstring(sVar9);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"status",6,&string___String_type,pvVar6);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1148);
        if (local_470 == 0x2795) {
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1150);
        }
        _Var12 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_470);
        sVar9 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var12.array,_Var12.len);
        pvVar6 = runtime::runtime_convTstring(sVar9);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar6);
        c_01.data = pvStack0000000000000170;
        c_01.tab = prStack0000000000000168;
        local_438 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_01);
        sVar10 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (paStack0000000000000160);
        local_418 = piVar7;
        pvStack_410 = (unsafe_Pointer)uVar8;
        pvStack_410 = runtime::runtime_convTstring((string)sVar10);
        local_418 = &string___String_type;
        _Var30.len = 1;
        _Var30.array = (interface___ *)&local_418;
        _Var30.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_438,_Var30);
      }
      iVar22.data = runtime_staticuint64s + 1;
      iVar22.tab = (interface____itab *)&bool___Bool_type;
      iVar26.data = &gostr_4_0;
      iVar26.tab = (interface____itab *)&string___String_type;
      sync::sync___Map__Swap(local_420,iVar26,iVar22);
      mVar17.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_470);
      mVar17.~r1.data = local_440;
      mVar17.~r1.tab = (runtime_itab *)local_468;
      mVar17.~r2 = local_470;
      return mVar17;
    }
  }
  else {
    vVar1.data = in_stack_fffffffffffff978;
    vVar1.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)self_spill;
    mVar14 = (*((paStack0000000000000160->soModel).tab)->GetResultNotStream)
                       ((paStack0000000000000160->soModel).data,vVar1,in_stack_fffffffffffff980,
                        in_stack_fffffffffffff990);
    local_488 = mVar14.~r0.cap;
    local_468 = mVar14.~r1.tab;
    local_490 = mVar14.~r0.len;
    local_450 = mVar14.~r0.array;
    if (local_468 != (error_itab *)0x0) {
      ctx_01.data = pvStack0000000000000170;
      ctx_01.tab = prStack0000000000000168;
      local_470 = mVar14.~r2;
      local_440 = mVar14.~r1.data;
      bVar3 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx_01);
      if (!bVar3) {
        sVar9 = strconv::strconv_FormatInt(local_470,10);
        pvVar6 = runtime::runtime_convTstring(sVar9);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"status",6,&string___String_type,pvVar6);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1148);
        if (local_470 == 0x279f) {
          (**(code **)&prStack0000000000000168[0xb].hash)
                    (pvStack0000000000000170,"http_code",9,&int___Int_type,&DAT_01af1150);
        }
        _Var12 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_470);
        sVar9 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var12.array,_Var12.len);
        pvVar6 = runtime::runtime_convTstring(sVar9);
        (**(code **)&prStack0000000000000168[0xb].hash)
                  (pvStack0000000000000170,"reply_rst",9,&string___String_type,pvVar6);
        c_00.data = pvStack0000000000000170;
        c_00.tab = prStack0000000000000168;
        local_438 = (go_uber_org_zap_SugaredLogger *)
                    app/internal/pkg/log::app_internal_pkg_log_NewLogger(c_00);
        sVar10 = app_internal_web_service_chat_service___service__getCompletionTraceLogData
                           (paStack0000000000000160);
        local_418 = piVar7;
        pvStack_410 = (unsafe_Pointer)uVar8;
        pvStack_410 = runtime::runtime_convTstring((string)sVar10);
        local_418 = &string___String_type;
        _Var29.len = 1;
        _Var29.array = (interface___ *)&local_418;
        _Var29.cap = 1;
        go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_438,_Var29);
      }
      iVar20.data = runtime_staticuint64s + 1;
      iVar20.tab = (interface____itab *)&bool___Bool_type;
      iVar24.data = &gostr_4_0;
      iVar24.tab = (interface____itab *)&string___String_type;
      sync::sync___Map__Swap(local_420,iVar24,iVar20);
      mVar15.~r0 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_470);
      mVar15.~r1.data = local_440;
      mVar15.~r1.tab = (runtime_itab *)local_468;
      mVar15.~r2 = local_470;
      return mVar15;
    }
  }
  iVar21.data = runtime_staticuint64s + 1;
  iVar21.tab = (interface____itab *)&bool___Bool_type;
  iVar25.data = &gostr_4_1;
  iVar25.tab = (interface____itab *)&string___String_type;
  sync::sync___Map__Swap(local_420,iVar25,iVar21);
  mVar16.~r0.len = local_490;
  mVar16.~r0.array = local_450;
  mVar16.~r0.cap = local_488;
  mVar16.~r1.tab = (runtime_itab *)0x0;
  mVar16.~r1.data = (void *)0x0;
  mVar16.~r2 = 0;
  return mVar16;
}

