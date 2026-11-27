// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImages  (FUNC-0xe67060, entry 0xe67060)


/* DWARF original prototype: void
   app/internal/router/middleware.checkParamRangeForImages(app/internal/web/service/images_service/entity.ImagesText2ImgParam
   params, bool ~r0, string ~r1)
   Golang function info: {@address 021f2fa0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1005
   Golang stacktrace signature: func app/internal/router/middleware.checkParamRangeForImages() ???
    */

multireturn_bool_string_
app/internal/router/middleware::app_internal_router_middleware_checkParamRangeForImages
          (app_internal_web_service_images_service_entity_ImagesText2ImgParam params)

{
  int iVar1;
  multireturn_bool_string_ mVar2;
  multireturn_bool_string_ mVar3;
  multireturn_bool_string_ mVar4;
  multireturn_bool_string_ mVar5;
  multireturn_bool_string_ mVar6;
  multireturn_bool_string_ mVar7;
  multireturn_bool_string_ mVar8;
  multireturn_bool_string_ mVar9;
  multireturn_bool_string_ mVar10;
  multireturn_bool_string_ mVar11;
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (((((params.Style.len != 8) || (*(int *)params.Style.str != 0x7475637265706170)) &&
       ((params.Style.len != 9 ||
        ((*(int *)params.Style.str != 0x697473696c616572 || (params.Style.str[8] != 99)))))) &&
      ((params.Style.len != 7 ||
       (((*(sdword *)params.Style.str != 0x74726163 || (*(short *)(params.Style.str + 4) != 0x6f6f))
        || (params.Style.str[6] != 0x6e)))))) &&
     (((params.Style.len != 2 || (*(short *)params.Style.str != 0x4743)) &&
      ((params.Style.len != 10 ||
       ((*(int *)params.Style.str != 0x697473696c616572 ||
        (*(short *)(params.Style.str + 8) != 0x3363)))))))) {
    mVar2.~r1.str = (uint8 *)s_style_0111819a;
    mVar2.~r0 = true;
    mVar2.~r1.len = 0x23;
    return mVar2;
  }
  iVar1 = runtime::runtime_countrunes((string)params.Prompt);
  if (1000 < iVar1) {
    mVar11.~r1.str = (uint8 *)s_prompt_1000_0111234c;
    mVar11.~r0 = true;
    mVar11.~r1.len = 0x1f;
    return mVar11;
  }
  iVar1 = runtime::runtime_countrunes((string)params.NegativePrompt);
  if (1000 < iVar1) {
    mVar10.~r1.str = (uint8 *)s_negative_prompt_1000_0111f777;
    mVar10.~r0 = true;
    mVar10.~r1.len = 0x28;
    return mVar10;
  }
  if ((params.Width != (int *)0x0) && (0x7f8 < *params.Width - 8U)) {
    mVar3.~r1.str = (uint8 *)s_width_>_8_<_2048_0110b1fd;
    mVar3.~r0 = true;
    mVar3.~r1.len = 0x1a;
    return mVar3;
  }
  if ((params.Height != (int *)0x0) && (0x7f8 < *params.Height - 8U)) {
    mVar4.~r1.str = (uint8 *)s_height_>_8_<_2048_0110c7f2;
    mVar4.~r0 = true;
    mVar4.~r1.len = 0x1b;
    return mVar4;
  }
  if ((params.Samples != (int *)0x0) && (3 < *params.Samples - 1U)) {
    mVar5.~r1.str = (uint8 *)s_samples_>_1_<_4_01109cac;
    mVar5.~r0 = true;
    mVar5.~r1.len = 0x19;
    return mVar5;
  }
  if ((params.NumInferenceSteps != (int *)0x0) && (0x1e < *params.NumInferenceSteps - 0x14U)) {
    mVar6.~r1.str = (uint8 *)s_num_inference_steps_>_20_<_50_0111e266;
    mVar6.~r0 = true;
    mVar6.~r1.len = 0x27;
    return mVar6;
  }
  if ((params.Seed != (int *)0x0) && (*params.Seed < 1)) {
    mVar7.~r1.str = (uint8 *)s_seed_>0_010fce6a;
    mVar7.~r0 = true;
    mVar7.~r1.len = 0xf;
    return mVar7;
  }
  if ((params.GuidanceScale != (float64 *)0x0) &&
     (((double)*params.GuidanceScale < 7.5 || (15.0 < (double)*params.GuidanceScale)))) {
    mVar8.~r1.str = (uint8 *)s_guidance_scale_>_7_5_<_15_011181bd;
    mVar8.~r0 = true;
    mVar8.~r1.len = 0x23;
    return mVar8;
  }
  if ((params.Strength != (float64 *)0x0) &&
     (((double)*params.Strength < 0.0 || (1.0 < (double)*params.Strength)))) {
    mVar9.~r1.str = (uint8 *)s_strength_>_0_<_1_0110b217;
    mVar9.~r0 = true;
    mVar9.~r1.len = 0x1a;
    return mVar9;
  }
  return (multireturn_bool_string_)ZEXT117(0);
}

