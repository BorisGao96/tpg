// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForAudioSpeech  (FUNC-0xe7bd80, entry 0xe7bd80)


/* DWARF original prototype: void
   app/internal/router/middleware.checkParamRangeForAudioSpeech(app/internal/web/service/audio_service/entity.AudioSpeechParam
   params, bool ~r0, string ~r1)
   Golang function info: {@address 021f4160 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3160
   Golang stacktrace signature: func app/internal/router/middleware.checkParamRangeForAudioSpeech()
   ??? */

multireturn_bool_string_
app/internal/router/middleware::app_internal_router_middleware_checkParamRangeForAudioSpeech
          (app_internal_web_service_audio_service_entity_AudioSpeechParam params)

{
  uint32 uVar1;
  int iVar2;
  undefined1 *puVar3;
  unsafe_Pointer pvVar4;
  runtime_mapextra *prVar5;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  multireturn_unsafe_Pointer_bool_ mVar6;
  multireturn_bool_string_ mVar7;
  multireturn_bool_string_ mVar8;
  multireturn_bool_string_ mVar9;
  multireturn_bool_string_ mVar10;
  multireturn_bool_string_ mVar11;
  multireturn_bool_string_ mVar12;
  multireturn_bool_string_ mVar13;
  undefined1 local_198 [12];
  uint32 uStack_18c;
  unsafe_Pointer *local_188;
  runtime_mapextra *prStack_180;
  unsafe_Pointer local_178;
  runtime_mapextra *prStack_170;
  undefined1 local_168 [8];
  undefined8 uStack_160;
  unsafe_Pointer *local_158;
  runtime_mapextra *prStack_150;
  unsafe_Pointer local_148;
  runtime_mapextra *prStack_140;
  unsafe_Pointer local_138;
  runtime_mapextra *prStack_130;
  undefined1 local_c8 [40];
  unsafe_Pointer local_a0;
  runtime_mapextra *prStack_98;
  
                    /* Unresolved local var: map[string]bool genderTypeMap@[???] */
  pvVar4 = (unsafe_Pointer)0x0;
  prVar5 = (runtime_mapextra *)0x0;
  while (&local_138 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((params.Input.len == 0) ||
     (iVar2 = runtime::runtime_countrunes((string)params.Input), 10000 < iVar2)) {
    mVar7.~r1.str = (uint8 *)s_input_>0_<_10000_01123efc;
    mVar7.~r0 = true;
    mVar7.~r1.len = 0x2c;
    return mVar7;
  }
  local_168 = (undefined1  [8])pvVar4;
  uStack_160 = prVar5;
  local_158 = pvVar4;
  prStack_150 = prVar5;
  local_148 = pvVar4;
  prStack_140 = prVar5;
  local_a0 = pvVar4;
  prStack_98 = prVar5;
  runtime::runtime_duffzero_00474379(local_c8);
  local_158 = &local_a0;
  uVar1 = runtime::runtime_fastrand();
  uStack_160._4_4_ = uVar1;
  s.len = 6;
  s.str = "female";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&map_string_bool___Map_type,(runtime_hmap *)local_168,s);
  *puVar3 = 1;
  s_00.len = 4;
  s_00.str = "male";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&map_string_bool___Map_type,(runtime_hmap *)local_168,s_00);
  *puVar3 = 1;
                    /* Unresolved local var: bool ok@[???] */
  mVar6 = runtime::runtime_mapaccess2_faststr
                    (&map_string_bool___Map_type,(runtime_hmap *)local_168,(string)params.Gender);
  if (mVar6.~r1 == false) {
    mVar13.~r1.str = (uint8 *)s_gender_01100a6b;
    mVar13.~r0 = true;
    mVar13.~r1.len = 0x12;
    return mVar13;
  }
  if ((params.Voice != (int *)0x0) && (0x11a < (uint)*params.Voice)) {
    mVar8.~r1.str = (uint8 *)s_voice_>_0_<_282_01109cf7;
    mVar8.~r0 = true;
    mVar8.~r1.len = 0x19;
    return mVar8;
  }
  if ((params.SampleRate != (int *)0x0) && (24000 < (uint)*params.SampleRate)) {
    mVar9.~r1.str = (uint8 *)s_sample_rate_>_0_<_24000_01115461;
    mVar9.~r0 = true;
    mVar9.~r1.len = 0x21;
    return mVar9;
  }
  if ((params.Volume != (float64 *)0x0) &&
     (((double)*params.Volume < 0.0 || (3.0 < (double)*params.Volume)))) {
    mVar10.~r1.str = (uint8 *)s_volume_>_0_<_3_0_0110b265;
    mVar10.~r0 = true;
    mVar10.~r1.len = 0x1a;
    return mVar10;
  }
  if ((params.Speed != (float64 *)0x0) &&
     (((double)*params.Speed < 0.0 || (3.0 < (double)*params.Speed)))) {
    mVar11.~r1.str = (uint8 *)s_speed_>_0_<_3_0_01109d10;
    mVar11.~r0 = true;
    mVar11.~r1.len = 0x19;
    return mVar11;
  }
  if (params.ResponseFormat != (string *)0x0) {
                    /* Unresolved local var: map[string]bool resFormatMap@[???] */
    local_198._0_8_ = pvVar4;
    unique0x100003d3 = prVar5;
    local_188 = pvVar4;
    prStack_180 = prVar5;
    local_178 = pvVar4;
    prStack_170 = prVar5;
    local_138 = pvVar4;
    prStack_130 = prVar5;
    runtime::runtime_duffzero_00474379(&uStack_160);
    local_188 = &local_138;
    uVar1 = runtime::runtime_fastrand();
    uStack_18c = uVar1;
    s_01.len = 6;
    s_01.str = "base64";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_01);
    *puVar3 = 1;
    s_02.len = 3;
    s_02.str = "mp3";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_02);
    *puVar3 = 1;
    s_03.len = 4;
    s_03.str = "opus";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_03);
    *puVar3 = 1;
    s_04.len = 3;
    s_04.str = "aac";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_04);
    *puVar3 = 1;
    s_05.len = 4;
    s_05.str = "flac";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_05);
    *puVar3 = 1;
    s_06.len = 3;
    s_06.str = "wav";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_06);
    *puVar3 = 1;
    s_07.len = 3;
    s_07.str = "pcm";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_07);
    *puVar3 = 1;
                    /* Unresolved local var: bool ok@[???] */
    mVar6 = runtime::runtime_mapaccess2_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_198,
                       (string)*params.ResponseFormat);
    if (mVar6.~r1 == false) {
      mVar12.~r1.str = (uint8 *)s_response_format_base64__mp3__opu_011367bb;
      mVar12.~r0 = true;
      mVar12.~r1.len = 0x4d;
      return mVar12;
    }
  }
  return (multireturn_bool_string_)ZEXT117(0);
}

