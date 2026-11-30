// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.func1  (FUNC-0xd50ba0, entry 0xd50ba0)


/* WARNING: Removing unreachable block (ram,0x00d51999) */
/* WARNING: Removing unreachable block (ram,0x00d51608) */
/* WARNING: Removing unreachable block (ram,0x00d51302) */
/* WARNING: Removing unreachable block (ram,0x00d51163) */
/* WARNING: Removing unreachable block (ram,0x00d513cf) */
/* WARNING: Removing unreachable block (ram,0x00d51960) */
/* WARNING: Removing unreachable block (ram,0x00d5158f) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.func1(app/pkg/r3labs/sse.Event
   * msg)
   Golang function info: {@address 021ca5d0 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:149
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResult.func1(8) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/so_model_repo::
     app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_func1(_closure *_context)

{
  _closureF *p_Var1;
  _closureF *p_Var2;
  _closureF *p_Var3;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *paVar4;
  bool bVar5;
  char cVar6;
  int in_RAX;
  unsafe_Pointer pvVar7;
  time_Duration tVar8;
  int iVar9;
  error_itab *extraout_RBX;
  uint uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  string sVar13;
  string pattern;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar14;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  any v;
  time_Time tVar15;
  multireturn___byte_error_ mVar16;
  any v_00;
  any v_01;
  string old;
  string old_00;
  string new;
  string new_00;
  __interface___ args;
  multireturn_bool_error_ mVar17;
  int iStack0000000000000008;
  _closure local_2b0;
  _closureF *local_2a8;
  int local_2a0;
  char *local_298;
  _closureF *local_290;
  _closureF *local_288;
  uint8 *local_280;
  runtime_hchan *local_278;
  sync_Once *local_270;
  char *local_268;
  _closureF *local_260;
  _closureF *local_258;
  _closureF *local_250;
  app_pkg_r3labs_sse_Event *local_248;
  uint8 (*local_240) [7];
  interface___ (*local_238) [2];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *local_230;
  time_Time *local_228;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_220;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse
  *local_218;
  _closureF *local_210;
  _closureF *local_208;
  _closureF *local_200;
  _closureF *local_1f8;
  func__ local_1f0;
  _closureF *p_Stack_1e8;
  func__ local_1e0;
  _closureF *p_Stack_1d8;
  time_Duration local_1d0;
  _closureF *p_Stack_1c8;
  _closureF *local_1c0;
  undefined *local_1b8;
  undefined8 uStack_1b0;
  _closureF *local_1a8;
  _closureF *p_Stack_1a0;
  int local_198;
  _closureF *p_Stack_190;
  _closureF *local_188;
  undefined *local_180;
  undefined8 uStack_178;
  _closureF *local_170;
  _closureF *p_Stack_168;
  time_Duration local_160;
  _closureF *p_Stack_158;
  _closureF *local_150;
  undefined *local_148;
  undefined8 uStack_140;
  _closureF *local_138;
  _closureF *p_Stack_130;
  undefined8 local_128;
  _closureF *p_Stack_120;
  _closureF *local_118;
  undefined *puStack_110;
  undefined8 local_108;
  undefined8 uStack_100;
  undefined8 local_f8;
  undefined8 uStack_f0;
  undefined8 local_e8;
  uint8 *puStack_e0;
  int local_d8;
  char *pcStack_d0;
  int local_c8;
  _closureF *p_Stack_c0;
  _closureF *local_b8;
  undefined8 uStack_b0;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
  *local_a8;
  int local_a0;
  int local_98;
  _closureF *local_90;
  _closureF *local_88;
  _closureF *local_80;
  string local_78;
  
  uVar11 = 0;
  uVar12 = 0;
  iStack0000000000000008 = in_RAX;
                    /* Unresolved local var: bool isStreamJson@[???]
                       Unresolved local var: bool * &isChinese@[???]
                       Unresolved local var: bool * &isFirst@[???]
                       Unresolved local var: time.Time * &sTime@[???]
                       Unresolved local var: int64 * &modelWordMaxIntervalCost@[???]
                       Unresolved local var: int created@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       * &modelConfig@[???]
                       Unresolved local var: sync.Once * &once@[???]
                       Unresolved local var: chan_struct_{} replySig@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event replyChan@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: string modelType@[???]
                       Unresolved local var: string apikeyShort@[???]
                       Unresolved local var: string requestId@[???]
                       Unresolved local var: string msgDataStr@[???]
                       Unresolved local var: string res@[???]
                       Unresolved local var: []uint8 replyJson@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       reply@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_2b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_2b0.F = _context[1].F;
  local_258 = _context[2].F;
  local_260 = _context[3].F;
  p_Var1 = _context[4].F;
  local_250 = _context[8].F;
  local_1f8 = _context[5].F;
  local_210 = _context[10].F;
  p_Var2 = _context[0xb].F;
  p_Var3 = _context[0xd].F;
  local_208 = _context[0xe].F;
  local_288 = _context[0x10].F;
  local_200 = _context[6].F;
  local_290 = _context[0xc].F;
  local_228 = (time_Time *)_context[7].F;
  local_2a8 = _context[9].F;
  local_270 = (sync_Once *)_context[0xf].F;
  local_278 = (runtime_hchan *)_context[0x11].F;
  sVar13 = runtime::runtime_slicebytetostring
                     ((runtime_tmpBuf *)0x0,*(uint8 **)(iStack0000000000000008 + 0x78),
                      *(int *)(iStack0000000000000008 + 0x80));
  pvVar7 = runtime::runtime_convTstring(sVar13);
  (**(code **)(local_2b0.F + 0x170))(local_258,"infer_pod_ip",0xc,&string___String_type,pvVar7);
  bVar5 = unicode/utf8::unicode_utf8_Valid(*(__byte *)(iStack0000000000000008 + 0x30));
  if (!bVar5) {
    local_128 = 0x3ff0000000000000;
    p_Stack_120 = local_260;
    puStack_110 = &DAT_010fb42b;
    local_108 = 0xd;
    local_118 = p_Var1;
    uStack_100 = uVar12;
    local_f8 = uVar11;
    uStack_f0 = uVar12;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  }
  sVar13 = runtime::runtime_slicebytetostring
                     ((runtime_tmpBuf *)0x0,*(uint8 **)(iStack0000000000000008 + 0x30),
                      *(int *)(iStack0000000000000008 + 0x38));
  old.len = 4;
  old.str = "<br>";
  new.len = 1;
  new.str = "\n";
  sVar13 = strings::strings_Replace(sVar13,old,new,-1);
  if (*local_1f8 != (_closureF)0x0) {
    old_00.len = 1;
    old_00.str = ",";
    new_00.len = 3;
    new_00.str = s__010e9961;
    sVar13 = strings::strings_Replace(sVar13,old_00,new_00,-1);
  }
  uVar10 = sVar13.len;
  local_268 = sVar13.str;
  pattern.len = 0xf;
  pattern.str = s________0____010fd392;
  mVar17 = regexp::regexp_MatchString(pattern,sVar13);
  pattern.len = mVar17.~r1.tab;
  *local_1f8 = (_closureF)mVar17.~r0;
  if ((int)uVar10 < 6) {
    cVar6 = '\0';
  }
  else {
    cVar6 = runtime::runtime_memequal(local_268,"data: ",6);
    pattern.len = extraout_RBX;
  }
  if (cVar6 == '\0') {
    local_298 = local_268;
  }
  else {
    if (uVar10 < 6) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicSliceB(6,pattern.len);
    }
    uVar10 = uVar10 - 6;
    local_298 = local_268 + ((dword)((int)-uVar10 >> 0x3f) & 6);
  }
  if (*local_200 == (_closureF)0x0) {
    tVar15 = time::time_Now();
    tVar8 = time::time_Time_Sub((time_Time)tVar15,*local_228);
    if (*(int *)local_210 < tVar8 / 1000000) {
      tVar15 = time::time_Now();
      tVar8 = time::time_Time_Sub((time_Time)tVar15,*local_228);
      *(int *)local_210 = tVar8 / 1000000;
    }
    tVar15 = time::time_Now();
    local_1d0 = time::time_Time_Sub((time_Time)tVar15,*local_228);
    p_Stack_1c8 = local_260;
    local_1b8 = &DAT_010f7061;
    uStack_1b0 = 9;
    local_1a8 = local_250;
    p_Stack_1a0 = local_2a8;
    local_1c0 = p_Var1;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    tVar15 = time::time_Now();
    local_228->wall = tVar15.wall;
    local_228->ext = tVar15.ext;
    local_228->loc = (time_Location *)tVar15.loc;
  }
  else {
    tVar15 = time::time_Now();
    tVar8 = time::time_Time_Sub((time_Time)tVar15,*local_228);
    pvVar7 = runtime::runtime_convT64(tVar8 / 1000000);
    (**(code **)(local_2b0.F + 0x170))
              (local_258,"model_first_word_cost",0x15,&int64___Int64_type,pvVar7);
    tVar15 = time::time_Now();
    local_160 = time::time_Time_Sub((time_Time)tVar15,*local_228);
    p_Stack_158 = local_260;
    local_148 = &DAT_010f7058;
    uStack_140 = 9;
    local_138 = local_250;
    p_Stack_130 = local_2a8;
    local_150 = p_Var1;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    tVar15 = time::time_Now();
    local_2a0 = time::time_Time_Sub((time_Time)tVar15,*local_228);
    c.data = local_258;
    c.tab = (runtime_itab *)local_2b0.F;
    iVar9 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c);
    local_198 = iVar9 / 1000 + 1;
    if (local_198 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicdivide();
    }
    if (local_198 == -1) {
      local_198 = -local_2a0;
    }
    else {
      local_198 = local_2a0 / local_198;
    }
    p_Stack_190 = local_260;
    local_180 = &DAT_010fe838;
    uStack_178 = 0x10;
    local_170 = local_250;
    p_Stack_168 = local_2a8;
    local_188 = p_Var1;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
               v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
    tVar15 = time::time_Now();
    local_228->wall = tVar15.wall;
    local_228->ext = tVar15.ext;
    local_228->loc = (time_Location *)tVar15.loc;
    *local_200 = (_closureF)0x0;
  }
  c_00.data = local_258;
  c_00.tab = (runtime_itab *)local_2b0.F;
  sVar14 = app/internal/pkg/intid::app_internal_pkg_intid_RequestModelString(c_00);
  runtime::runtime_duffzero_00474374(&local_c8);
  local_88 = local_290;
  local_90 = p_Var2;
  local_80 = p_Var3;
  local_78 = sVar14;
  local_230 = *runtime::runtime_newobject
                         (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           _1_app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices___Array_type
                           .Type);
  sVar13.len = uVar10;
  sVar13.str = local_298;
  pvVar7 = runtime::runtime_convTstring(sVar13);
  (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
     *)&local_230->Delta)->Delta).Content.tab = (interface____itab *)&string___String_type;
  (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
     *)&local_230->Delta)->Delta).Content.data = pvVar7;
  local_a8 = local_230;
  local_a0 = 1;
  local_98 = 1;
  if (local_208[0x38] != (_closureF)0x0) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???] */
    local_218 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                            .Type);
    v_00.data = local_218;
    v_00.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
    ;
    encoding/json::encoding_json_Unmarshal(*(__byte *)(iStack0000000000000008 + 0x30),v_00);
    if (local_218->InputTokenNum < local_218->RealPrefixCacheLength) {
      local_218->RealPrefixCacheLength = local_218->InputTokenNum;
    }
    if ((local_218->Choices).len == 0) {
      bVar5 = true;
    }
    else {
      paVar4 = (local_218->Choices).array;
      if ((internal_abi_Type *)(paVar4->Delta).Content.tab == &string___String_type) {
        bVar5 = runtime::runtime_efaceeq
                          (&string___String_type,(paVar4->Delta).Content.data,&DAT_01af1490);
      }
      else {
        bVar5 = false;
      }
    }
    if (bVar5 != false) {
      local_1e0.F = app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_func1_1;
      p_Stack_1d8 = local_288;
      if (local_270->done == 0) {
        sync::sync___Once__doSlow(local_270,&local_1e0);
      }
      if (*local_200 != (_closureF)0x0) {
        local_238 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
        (*local_238)[0].tab = (interface____itab *)&string___String_type;
        (*local_238)[0].data = &gostr_request_so_model_err_choices_emp;
        sVar13 = runtime::runtime_slicebytetostring
                           ((runtime_tmpBuf *)0x0,*(uint8 **)(iStack0000000000000008 + 0x30),
                            *(int *)(iStack0000000000000008 + 0x38));
        pvVar7 = runtime::runtime_convTstring(sVar13);
        (*local_238)[1].tab = (interface____itab *)&string___String_type;
        (*local_238)[1].data = pvVar7;
        c_01.data = local_258;
        c_01.tab = (runtime_itab *)local_2b0.F;
        args.len = 2;
        args.array = (interface___ *)local_238;
        args.cap = 2;
        app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args);
      }
      return;
    }
    if ((local_218->Choices).len == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    if (local_a0 == 0) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    paVar4 = (local_218->Choices).array;
    pvVar7 = (paVar4->Delta).Content.data;
    (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
       *)&local_a8->Delta)->Delta).Content.tab = (paVar4->Delta).Content.tab;
    (((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
       *)&local_a8->Delta)->Delta).Content.data = pvVar7;
    if (0 < local_218->InputTokenNum) {
      pvVar7 = runtime::runtime_convT64(local_218->InputTokenNum);
      (**(code **)(local_2b0.F + 0x170))(local_258,"prompt_tokens",0xd,&int___Int_type,pvVar7);
    }
    if (0 < local_218->OutputTokenNum) {
      pvVar7 = runtime::runtime_convT64(local_218->OutputTokenNum);
      (**(code **)(local_2b0.F + 0x170))(local_258,"completion_tokens",0x11,&int___Int_type,pvVar7);
    }
    if ((0 < local_218->InputTokenNum) && (0 < local_218->OutputTokenNum)) {
      pvVar7 = runtime::runtime_convT64(local_218->InputTokenNum + local_218->OutputTokenNum);
      (**(code **)(local_2b0.F + 0x170))(local_258,"total_tokens",0xc,&int___Int_type,pvVar7);
    }
    pvVar7 = runtime::runtime_convT64(local_218->RealPrefixCacheLength);
    (**(code **)(local_2b0.F + 0x170))
              (local_258,"prompt_cache_hit_tokens",0x17,&int___Int_type,pvVar7);
  }
  if ((int)p_Var1 < 0x13) {
    cVar6 = '\0';
  }
  else {
    cVar6 = runtime::runtime_memequal(local_260,"360GPT_S2_V10_AGENT",0x13);
  }
  if (cVar6 == '\0') {
    if ((int)p_Var1 < 0x15) {
      cVar6 = '\0';
    }
    else {
      cVar6 = runtime::runtime_memequal(local_260,"360GPT_S2_V10.1_AGENT",0x15);
    }
  }
  else {
    cVar6 = '\x01';
  }
  if (cVar6 == '\0') {
    if ((int)p_Var1 < 0x16) {
      cVar6 = '\0';
    }
    else {
      cVar6 = runtime::runtime_memequal(local_260,"360gpt-turbo-32k-agent",0x16);
    }
  }
  else {
    cVar6 = '\x01';
  }
  if (cVar6 == '\0') {
    if ((int)p_Var1 < 0x13) {
      cVar6 = '\0';
    }
    else {
      cVar6 = runtime::runtime_memequal(local_260,"360gpt-pro-4k-agent",0x13);
    }
  }
  else {
    cVar6 = '\x01';
  }
  if (cVar6 == '\0') {
    if ((int)p_Var1 < 0x13) {
      cVar6 = '\0';
    }
    else {
      cVar6 = runtime::runtime_memequal(local_260,"360gpt-pro-8k-agent",0x13);
    }
  }
  else {
    cVar6 = '\x01';
  }
  if ((cVar6 != '\0') &&
     (bVar5 = encoding/json::encoding_json_Valid(*(__byte *)(iStack0000000000000008 + 0x30)), bVar5)
     ) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiResponse
                       * &response@[???] */
    local_220 = runtime::runtime_newobject
                          (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                            ::
                            app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                            .Type);
    v_01.data = local_220;
    v_01.tab = (interface____itab *)
               &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                _app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Pointer_type
    ;
    encoding/json::encoding_json_Unmarshal(*(__byte *)(iStack0000000000000008 + 0x30),v_01);
    paVar4 = (local_220->Choices).array;
    if ((paVar4 != (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponseChoices
                    *)0x0) && (iVar9 = (local_220->Choices).len, iVar9 != 0)) {
      local_98 = (local_220->Choices).cap;
      local_a8 = paVar4;
      local_a0 = iVar9;
    }
  }
  pvVar7 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
                       .Type,&local_a8);
  v.data = pvVar7;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiResponse___Struct_type
  ;
  mVar16 = encoding/json::encoding_json_Marshal(v);
  local_280 = mVar16.~r0.array;
  local_240 = runtime::runtime_newobject(&_7_uint8___Array_type.Type);
  *(uint8 *)((int)local_240 + 0) = 0x6d;
  *(uint8 *)((int)local_240 + 1) = 0x65;
  *(uint8 *)((int)local_240 + 2) = 0x73;
  *(uint8 *)((int)local_240 + 3) = 0x73;
  *(uint8 *)((int)local_240 + 3) = 0x73;
  *(uint8 *)((int)local_240 + 4) = 0x61;
  *(uint8 *)((int)local_240 + 5) = 0x67;
  *(uint8 *)((int)local_240 + 6) = 0x65;
  local_248 = runtime::runtime_newobject
                        (&app/pkg/r3labs/sse::app_pkg_r3labs_sse_Event___Struct_type.Type);
  (local_248->Event).len = 7;
  (local_248->Event).cap = 7;
  (local_248->Event).array = *local_240;
  (local_248->Data).len = mVar16.~r0.len;
  (local_248->Data).cap = mVar16.~r0.cap;
  (local_248->Data).array = local_280;
  runtime::runtime_chansend1(local_278,&local_248);
  local_1f0.F = app_internal_web_repository_api_repo_so_model_repo___repo__GetResult_func1_2;
  p_Stack_1e8 = local_288;
  if (local_270->done == 0) {
    sync::sync___Once__doSlow(local_270,&local_1f0);
  }
  pcStack_d0 = "Token Usage";
  local_c8 = 0xb;
  local_e8 = 0x3ff0000000000000;
  puStack_e0 = local_78.str;
  local_d8 = local_78.len;
  p_Stack_c0 = local_250;
  local_b8 = local_2a8;
  uStack_b0 = 0;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
             v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  return;
}

