// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForEvaluate  (FUNC-0xe659e0, entry 0xe659e0)


/* DWARF original prototype: void
   app/internal/router/middleware.checkParamRangeForEvaluate(app/internal/web/service/chat_service.CompletionsEvaluateParam
   params, bool ~r0, string ~r1)
   Golang function info: {@address 021f2d98 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:826
   Golang stacktrace signature: func app/internal/router/middleware.checkParamRangeForEvaluate() ???
    */

multireturn_bool_string_
app/internal/router/middleware::app_internal_router_middleware_checkParamRangeForEvaluate
          (app_internal_web_service_chat_service_CompletionsEvaluateParam params)

{
  char cVar1;
  uint32 uVar2;
  int iVar3;
  undefined8 *puVar4;
  int64 *piVar5;
  bool bVar6;
  unsafe_Pointer pvVar7;
  runtime_mapextra *prVar8;
  string sVar9;
  string a0;
  string substr;
  string s;
  string s_00;
  string s_01;
  multireturn_bool_string_ mVar10;
  multireturn_bool_string_ mVar11;
  multireturn_bool_string_ mVar12;
  multireturn_bool_string_ mVar13;
  multireturn_bool_string_ mVar14;
  multireturn_bool_string_ mVar15;
  multireturn_bool_string_ mVar16;
  multireturn_bool_string_ mVar17;
  multireturn_bool_string_ mVar18;
  multireturn_bool_string_ mVar19;
  multireturn_bool_string_ mVar20;
  multireturn_bool_string_ mVar21;
  undefined1 local_108 [12];
  uint32 uStack_fc;
  undefined1 *local_f8;
  runtime_mapextra *prStack_f0;
  unsafe_Pointer local_e8;
  runtime_mapextra *prStack_e0;
  undefined1 local_d8 [40];
  undefined1 local_b0 [168];
  
  pvVar7 = (unsafe_Pointer)0x0;
  prVar8 = (runtime_mapextra *)0x0;
  while (local_b0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (params.Model.len < 3) {
    cVar1 = '\0';
  }
  else {
    cVar1 = runtime::runtime_memequal(params.Model.str,"gpt",3);
  }
  if (cVar1 == '\0') {
    if ((params.Model.len < 6) ||
       (cVar1 = runtime::runtime_memequal(params.Model.str,"360GPT",6), cVar1 == '\0')) {
      substr.len = 6;
      substr.str = "360gpt";
      iVar3 = strings::strings_Index((string)params.Model,substr);
      bVar6 = -1 < iVar3;
    }
    else {
      bVar6 = true;
    }
    if (bVar6) {
      if ((params.MaxTokens != (int *)0x0) && (0x7ff < *params.MaxTokens - 1U)) {
        mVar10.~r1.str = (uint8 *)s_max_tokens_>0_<_2048_01110dfd;
        mVar10.~r0 = true;
        mVar10.~r1.len = 0x1e;
        return mVar10;
      }
      if ((params.Temperature != (float64 *)0x0) &&
         (((double)*params.Temperature < 0.0 || (1.0 < (double)*params.Temperature)))) {
        mVar11.~r1.str = (uint8 *)s_temperature_>_0_<_1_0110f658;
        mVar11.~r0 = true;
        mVar11.~r1.len = 0x1d;
        return mVar11;
      }
      if ((params.TopP != (float64 *)0x0) &&
         (((double)*params.TopP < 0.0 || (1.0 < (double)*params.TopP)))) {
        mVar12.~r1.str = (uint8 *)s_top_p_>_0_<_1_011072a4;
        mVar12.~r0 = true;
        mVar12.~r1.len = 0x17;
        return mVar12;
      }
      if ((params.TopK != (int *)0x0) && (0x400 < (uint)*params.TopK)) {
        mVar13.~r1.str = (uint8 *)s_top_k_>_0_<_1024_0110b1c9;
        mVar13.~r0 = true;
        mVar13.~r1.len = 0x1a;
        return mVar13;
      }
      if ((params.RepetitionPenalty != (float64 *)0x0) &&
         (((double)*params.RepetitionPenalty < 1.0 || (2.0 < (double)*params.RepetitionPenalty)))) {
        mVar14.~r1.str = (uint8 *)s_repetition_penalty_>_1_<_2_01119a24;
        mVar14.~r0 = true;
        mVar14.~r1.len = 0x24;
        return mVar14;
      }
      if ((params.Beam != (int *)0x0) && (4 < *params.Beam - 1U)) {
        mVar15.~r1.str = (uint8 *)s_beam_>_1_<_5_01105cee;
        mVar15.~r0 = true;
        mVar15.~r1.len = 0x16;
        return mVar15;
      }
      if ((params.NumBeams != (int *)0x0) && (4 < *params.NumBeams - 1U)) {
        mVar16.~r1.str = (uint8 *)s_num_beams_>_1_<_5_0110c7d7;
        mVar16.~r0 = true;
        mVar16.~r1.len = 0x1b;
        return mVar16;
      }
    }
  }
  else {
                    /* Unresolved local var: map[string]int modelMaxTokensMap@[???]
                       Unresolved local var: int maxTokensLimit@[???] */
    local_108._0_8_ = pvVar7;
    unique0x100003cb = prVar8;
    local_f8 = pvVar7;
    prStack_f0 = prVar8;
    local_e8 = pvVar7;
    prStack_e0 = prVar8;
    runtime::runtime_duffzero_00474362(local_108);
    local_f8 = local_d8;
    uVar2 = runtime::runtime_fastrand();
    uStack_fc = uVar2;
    sVar9.len = 0x11;
    sVar9.str = "gpt-3.5-turbo-16k";
    puVar4 = runtime::runtime_mapassign_faststr
                       (&map_string_int___Map_type,(runtime_hmap *)local_108,sVar9);
    *puVar4 = 0x4000;
    s.len = 0xd;
    s.str = "gpt-3.5-turbo";
    puVar4 = runtime::runtime_mapassign_faststr
                       (&map_string_int___Map_type,(runtime_hmap *)local_108,s);
    *puVar4 = 0x1000;
    s_00.len = 5;
    s_00.str = "gpt-4";
    puVar4 = runtime::runtime_mapassign_faststr
                       (&map_string_int___Map_type,(runtime_hmap *)local_108,s_00);
    *puVar4 = 0x2000;
    s_01.len = 9;
    s_01.str = "gpt-4-32k";
    puVar4 = runtime::runtime_mapassign_faststr
                       (&map_string_int___Map_type,(runtime_hmap *)local_108,s_01);
    *puVar4 = 0x8000;
    piVar5 = runtime::runtime_mapaccess1_faststr
                       (&map_string_int___Map_type,(runtime_hmap *)local_108,(string)params.Model);
    if (params.MaxTokens != (int *)0x0) {
      if ((*params.MaxTokens < 1) || (*piVar5 < *params.MaxTokens)) {
        sVar9 = strconv::strconv_FormatInt(*piVar5,10);
        a0.len = 0x1a;
        a0.str = &DAT_0110b1af;
        sVar9 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,sVar9);
        mVar17.~r1.str = (uint8 *)sVar9.str;
        mVar17.~r0 = true;
        mVar17.~r1.len = sVar9.len;
        return mVar17;
      }
    }
    if ((params.Temperature != (float64 *)0x0) &&
       (((double)*params.Temperature < 0.0 || (2.0 < (double)*params.Temperature)))) {
      mVar18.~r1.str = (uint8 *)s_temperature_>_0_<_2_0110f63b;
      mVar18.~r0 = true;
      mVar18.~r1.len = 0x1d;
      return mVar18;
    }
    if ((params.TopP != (float64 *)0x0) &&
       (((double)*params.TopP <= 0.0 || (1.0 < (double)*params.TopP)))) {
      mVar19.~r1.str = (uint8 *)s_top_p_>0_<_1_01105cd8;
      mVar19.~r0 = true;
      mVar19.~r1.len = 0x16;
      return mVar19;
    }
    if ((params.FrequencyPenalty != (float64 *)0x0) &&
       (((double)*params.FrequencyPenalty < -2.0 || (2.0 < (double)*params.FrequencyPenalty)))) {
      mVar20.~r1.str = (uint8 *)s_frequency_penalty_>__2_<_2_01119a00;
      mVar20.~r0 = true;
      mVar20.~r1.len = 0x24;
      return mVar20;
    }
    if ((params.PresencePenalty != (float64 *)0x0) &&
       (((double)*params.PresencePenalty < -2.0 || (2.0 < (double)*params.PresencePenalty)))) {
      mVar21.~r1.str = (uint8 *)s_presence_penalty_>__2_<_2_01118177;
      mVar21.~r0 = true;
      mVar21.~r1.len = 0x23;
      return mVar21;
    }
  }
  return (multireturn_bool_string_)ZEXT117(0);
}

