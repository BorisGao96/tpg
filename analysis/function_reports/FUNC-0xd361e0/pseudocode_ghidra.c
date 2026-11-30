// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1  (FUNC-0xd361e0, entry 0xd361e0)


/* WARNING: Removing unreachable block (ram,0x00d36a82) */
/* WARNING: Removing unreachable block (ram,0x00d36625) */
/* WARNING: Removing unreachable block (ram,0x00d367c2) */
/* WARNING: Removing unreachable block (ram,0x00d36ac0) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1(app/pkg/r3labs/sse.Event
   * msg)
   Golang function info: {@address 021c85a8 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:189
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1(8) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/openai_model_repo::
     app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_func1
               (_closure *_context)

{
  runtime_itab *prVar1;
  _closureF *p_Var2;
  _closureF *p_Var3;
  _closureF *p_Var4;
  uint64 uVar5;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *paVar6;
  int *piVar7;
  int iVar8;
  int in_RAX;
  interface___ (*paiVar9) [1];
  unsafe_Pointer pvVar10;
  time_Duration tVar11;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string a0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string sVar12;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  any v;
  time_Time tVar13;
  multireturn___byte_error_ mVar14;
  any v_00;
  string a1;
  string a2;
  __interface___ args;
  int iStack0000000000000008;
  uint8 *local_1f0;
  runtime_hchan *local_1e8;
  _closureF *local_1e0;
  uint8 *local_1d8;
  _closureF *local_1d0;
  _closureF *local_1c8;
  app_pkg_r3labs_sse_Event *local_1c0;
  uint8 (*local_1b8) [7];
  time_Time *local_1b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_1a8;
  sync_Once *local_1a0;
  _closureF *local_198;
  _closureF *local_190;
  func__ local_188;
  _closureF *p_Stack_180;
  func__ local_178;
  _closureF *p_Stack_170;
  func__ local_168;
  _closureF *p_Stack_160;
  time_Duration local_158;
  _closureF *p_Stack_150;
  _closureF *local_148;
  undefined *local_140;
  undefined8 uStack_138;
  _closureF *local_130;
  _closureF *p_Stack_128;
  time_Duration local_120;
  _closureF *p_Stack_118;
  _closureF *local_110;
  undefined *local_108;
  undefined8 uStack_100;
  _closureF *local_f8;
  _closureF *p_Stack_f0;
  undefined8 local_e8;
  _closureF *p_Stack_e0;
  _closureF *local_d8;
  char *pcStack_d0;
  int local_c8;
  _closureF *p_Stack_c0;
  _closureF *local_b8;
  undefined8 uStack_b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *local_a8;
  int local_a0;
  int local_98;
  int local_90;
  uint8 *local_88;
  int local_80;
  string local_78;
  
  iStack0000000000000008 = in_RAX;
                    /* Unresolved local var: sync.Once * &once@[???]
                       Unresolved local var: chan_struct_{} replySig@[???]
                       Unresolved local var: bool * &isFirst@[???]
                       Unresolved local var: time.Time * &sTime@[???]
                       Unresolved local var: int64 * &modelWordMaxIntervalCost@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChan@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: string modelType@[???]
                       Unresolved local var: string apikeyShort@[???]
                       Unresolved local var: string id@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       reply@[???] */
  while (&local_1f0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_1a0 = (sync_Once *)_context[1].F;
  local_1b0 = (time_Time *)_context[6].F;
  prVar1 = (runtime_itab *)_context[4].F;
  local_1d0 = _context[5].F;
  local_1c8 = _context[9].F;
  p_Var2 = _context[10].F;
  p_Var3 = _context[8].F;
  p_Var4 = _context[2].F;
  local_190 = _context[3].F;
  local_1e0 = _context[7].F;
  local_198 = _context[0xb].F;
  local_1e8 = (runtime_hchan *)_context[0xc].F;
  if (((*(int *)(iStack0000000000000008 + 0x38) == 6) &&
      (**(sdword **)(iStack0000000000000008 + 0x30) == 0x4e4f445b)) &&
     ((short)(*(sdword **)(iStack0000000000000008 + 0x30))[1] == 0x5d45)) {
    local_168.F = app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_func1_1;
    p_Stack_160 = p_Var4;
    if (local_1a0->done == 0) {
      sync::sync___Once__doSlow(local_1a0,&local_168);
    }
    if (*local_190 != (_closureF)0x0) {
      paiVar9 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
      (*paiVar9)[0].tab = (interface____itab *)&string___String_type;
      (*paiVar9)[0].data = &gostr_request_openai_err_first_done;
      c.data = local_1d0;
      c.tab = prVar1;
      args.len = 1;
      args.array = (interface___ *)paiVar9;
      args.cap = 1;
      app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
    }
    return;
  }
  local_1a8 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                          .Type);
  v_00.data = local_1a8;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
  ;
  encoding/json::encoding_json_Unmarshal(*(__byte *)(iStack0000000000000008 + 0x30),v_00);
  if (local_1a8->Usage !=
      (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamResponseUsage
       *)0x0) {
    uVar5 = local_1a8->Usage->PromptTokens;
    if (0 < (int)uVar5) {
      pvVar10 = runtime::runtime_convT64(uVar5);
      (**(code **)&prVar1[0xb].hash)(local_1d0,"prompt_tokens",0xd,&int___Int_type,pvVar10);
    }
    uVar5 = local_1a8->Usage->CompletionTokens;
    if (0 < (int)uVar5) {
      pvVar10 = runtime::runtime_convT64(uVar5);
      (**(code **)&prVar1[0xb].hash)(local_1d0,"completion_tokens",0x11,&int___Int_type,pvVar10);
    }
    uVar5 = local_1a8->Usage->TotalTokens;
    if (0 < (int)uVar5) {
      pvVar10 = runtime::runtime_convT64(uVar5);
      (**(code **)&prVar1[0xb].hash)(local_1d0,"total_tokens",0xc,&int___Int_type,pvVar10);
    }
  }
  if ((local_1a8->Choices).len == 0) {
    local_178.F = app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_func1_2;
    if (local_1a0->done == 0) {
      p_Stack_170 = p_Var4;
      sync::sync___Once__doSlow(local_1a0,&local_178);
    }
    return;
  }
  if (*local_190 == (_closureF)0x0) {
    tVar13 = time::time_Now();
    tVar11 = time::time_Time_Sub((time_Time)tVar13,*local_1b0);
    if (*(int *)local_198 < tVar11 / 1000000) {
      tVar13 = time::time_Now();
      tVar11 = time::time_Time_Sub((time_Time)tVar13,*local_1b0);
      *(int *)local_198 = tVar11 / 1000000;
    }
    tVar13 = time::time_Now();
    local_158 = time::time_Time_Sub((time_Time)tVar13,*local_1b0);
    p_Stack_150 = local_1e0;
    local_140 = &DAT_010f7061;
    uStack_138 = 9;
    local_130 = local_1c8;
    local_148 = p_Var3;
    p_Stack_128 = p_Var2;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    tVar13 = time::time_Now();
    local_1b0->wall = tVar13.wall;
    local_1b0->ext = tVar13.ext;
    local_1b0->loc = (time_Location *)tVar13.loc;
  }
  else {
    tVar13 = time::time_Now();
    tVar11 = time::time_Time_Sub((time_Time)tVar13,*local_1b0);
    pvVar10 = runtime::runtime_convT64(tVar11 / 1000000);
    (**(code **)&prVar1[0xb].hash)
              (local_1d0,"model_first_word_cost",0x15,&int64___Int64_type,pvVar10);
    tVar13 = time::time_Now();
    local_120 = time::time_Time_Sub((time_Time)tVar13,*local_1b0);
    p_Stack_118 = local_1e0;
    local_108 = &DAT_010f7058;
    uStack_100 = 9;
    local_f8 = local_1c8;
    local_110 = p_Var3;
    p_Stack_f0 = p_Var2;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    tVar13 = time::time_Now();
    local_1b0->wall = tVar13.wall;
    local_1b0->ext = tVar13.ext;
    local_1b0->loc = (time_Location *)tVar13.loc;
    *local_190 = (_closureF)0x0;
  }
  if ((((local_1a8->Choices).len != 0) &&
      (paVar6 = (local_1a8->Choices).array, (paVar6->FinishReason).len == 0xe)) &&
     ((piVar7 = (int *)(paVar6->FinishReason).str, *piVar7 == 0x5f746e65746e6f63 &&
      (((sdword)piVar7[1] == 0x746c6966 && (*(short *)((int)piVar7 + 0xc) == 0x7265)))))) {
    (**(code **)&prVar1[0xb].hash)(local_1d0,"third_risk",10,&bool___Bool_type,0x2212ac8);
  }
  c_00.data = local_1d0;
  c_00.tab = prVar1;
  a0 = app/internal/pkg/intid::app_internal_pkg_intid_RequestIdString(c_00);
  iVar8 = (local_1a8->Id).len;
  if (iVar8 != 0) {
    a1.len = 1;
    a1.str = "|";
    a2.len = iVar8;
    a2.str = (local_1a8->Id).str;
    a0 = (string)runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,(string)a0,a1,a2);
  }
  local_1d8 = a0.str;
  pcStack_d0 = "Token Usage";
  local_c8 = 0xb;
  local_e8 = 0x3ff0000000000000;
  p_Stack_e0 = local_1e0;
  p_Stack_c0 = local_1c8;
  uStack_b0 = 0;
  local_d8 = p_Var3;
  local_b8 = p_Var2;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  c_01.data = local_1d0;
  c_01.tab = prVar1;
  sVar12 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_01);
  runtime::runtime_duffzero_00474374(&local_c8);
  local_90 = local_1a8->Created;
  local_88 = local_1d8;
  local_a8 = (local_1a8->Choices).array;
  local_a0 = (local_1a8->Choices).len;
  local_98 = (local_1a8->Choices).cap;
  local_80 = a0.len;
  local_78 = sVar12;
  pvVar10 = runtime::runtime_convT
                      (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                        app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                        .Type,&local_a8);
  v.data = pvVar10;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
  ;
  mVar14 = encoding/json::encoding_json_Marshal(v);
  local_1f0 = mVar14.~r0.array;
  local_1b8 = runtime::runtime_newobject(&_7_uint8___Array_type.Type);
  *(uint8 *)((int)local_1b8 + 0) = 0x6d;
  *(uint8 *)((int)local_1b8 + 1) = 0x65;
  *(uint8 *)((int)local_1b8 + 2) = 0x73;
  *(uint8 *)((int)local_1b8 + 3) = 0x73;
  *(uint8 *)((int)local_1b8 + 3) = 0x73;
  *(uint8 *)((int)local_1b8 + 4) = 0x61;
  *(uint8 *)((int)local_1b8 + 5) = 0x67;
  *(uint8 *)((int)local_1b8 + 6) = 0x65;
  local_1c0 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (local_1c0->Event).len = 7;
  (local_1c0->Event).cap = 7;
  (local_1c0->Event).array = *local_1b8;
  (local_1c0->Data).len = mVar14.~r0.len;
  (local_1c0->Data).cap = mVar14.~r0.cap;
  (local_1c0->Data).array = local_1f0;
  runtime::runtime_chansend1(local_1e8,&local_1c0);
  local_188.F = app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_func1_3;
  if (local_1a0->done == 0) {
    p_Stack_180 = p_Var4;
    sync::sync___Once__doSlow(local_1a0,&local_188);
  }
  return;
}

