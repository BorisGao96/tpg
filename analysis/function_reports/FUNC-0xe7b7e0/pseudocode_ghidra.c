// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImagesInfer  (FUNC-0xe7b7e0, entry 0xe7b7e0)


/* DWARF original prototype: void
   app/internal/router/middleware.checkParamRangeForImagesInfer(app/internal/web/service/images_service/entity.ImagesInferParam
   params, bool ~r0, string ~r1)
   Golang function info: {@address 021f40c0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3032
   Golang stacktrace signature: func app/internal/router/middleware.checkParamRangeForImagesInfer()
   ??? */

multireturn_bool_string_
app/internal/router/middleware::app_internal_router_middleware_checkParamRangeForImagesInfer
          (app_internal_web_service_images_service_entity_ImagesInferParam params)

{
  uint32 uVar1;
  undefined1 *puVar2;
  unsafe_Pointer pvVar3;
  runtime_mapextra *prVar4;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  multireturn_unsafe_Pointer_bool_ mVar5;
  multireturn_bool_string_ mVar6;
  multireturn_bool_string_ mVar7;
  multireturn_bool_string_ mVar8;
  undefined1 local_260 [12];
  uint32 uStack_254;
  unsafe_Pointer *local_250;
  runtime_mapextra *prStack_248;
  unsafe_Pointer local_240;
  runtime_mapextra *prStack_238;
  undefined1 local_230 [12];
  uint32 uStack_224;
  unsafe_Pointer *local_220;
  runtime_mapextra *prStack_218;
  unsafe_Pointer local_210;
  runtime_mapextra *prStack_208;
  undefined1 local_200 [8];
  undefined8 uStack_1f8;
  unsafe_Pointer *local_1f0;
  runtime_mapextra *prStack_1e8;
  unsafe_Pointer local_1e0;
  runtime_mapextra *prStack_1d8;
  unsafe_Pointer local_1d0;
  runtime_mapextra *prStack_1c8;
  undefined1 local_160 [40];
  unsafe_Pointer local_138;
  runtime_mapextra *prStack_130;
  undefined1 local_c8 [40];
  unsafe_Pointer local_a0;
  runtime_mapextra *prStack_98;
  
  pvVar3 = (unsafe_Pointer)0x0;
  prVar4 = (runtime_mapextra *)0x0;
  while (local_200 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (params.ApplyType != (string *)0x0) {
                    /* Unresolved local var: map[string]bool applyTypeMap@[???] */
    local_200 = (undefined1  [8])pvVar3;
    uStack_1f8 = prVar4;
    local_1f0 = pvVar3;
    prStack_1e8 = prVar4;
    local_1e0 = pvVar3;
    prStack_1d8 = prVar4;
    local_a0 = pvVar3;
    prStack_98 = prVar4;
    runtime::runtime_duffzero_00474379(local_c8);
    local_1f0 = &local_a0;
    uVar1 = runtime::runtime_fastrand();
    uStack_1f8._4_4_ = uVar1;
    s.len = 5;
    s.str = "human";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_200,s);
    *puVar2 = 1;
    s_00.len = 6;
    s_00.str = "object";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_200,s_00);
    *puVar2 = 1;
                    /* Unresolved local var: bool ok@[???] */
    mVar5 = runtime::runtime_mapaccess2_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_200,
                       (string)*params.ApplyType);
    if (mVar5.~r1 == false) {
      mVar8.~r1.str = (uint8 *)s_apply_type_01105d30;
      mVar8.~r0 = true;
      mVar8.~r1.len = 0x16;
      return mVar8;
    }
  }
  if (params.SelectOutput != (string *)0x0) {
                    /* Unresolved local var: map[string]bool m@[???] */
    local_230._0_8_ = pvVar3;
    unique0x1000031c = prVar4;
    local_220 = pvVar3;
    prStack_218 = prVar4;
    local_210 = pvVar3;
    prStack_208 = prVar4;
    local_138 = pvVar3;
    prStack_130 = prVar4;
    runtime::runtime_duffzero_00474379(local_160);
    local_220 = &local_138;
    uVar1 = runtime::runtime_fastrand();
    uStack_224 = uVar1;
    s_01.len = 0xc;
    s_01.str = "matting_only";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_230,s_01);
    *puVar2 = 1;
                    /* Unresolved local var: bool ok@[???] */
    mVar5 = runtime::runtime_mapaccess2_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_230,
                       (string)*params.SelectOutput);
    if (mVar5.~r1 == false) {
      mVar7.~r1.str = (uint8 *)s_select_output_01109cde;
      mVar7.~r0 = true;
      mVar7.~r1.len = 0x19;
      return mVar7;
    }
  }
  if (params.SrcS3 != (string *)0x0) {
                    /* Unresolved local var: map[string]bool s3Map@[???] */
    local_260._0_8_ = pvVar3;
    unique0x100002ec = prVar4;
    local_250 = pvVar3;
    prStack_248 = prVar4;
    local_240 = pvVar3;
    prStack_238 = prVar4;
    local_1d0 = pvVar3;
    prStack_1c8 = prVar4;
    runtime::runtime_duffzero_00474379(&uStack_1f8);
    local_250 = &local_1d0;
    uVar1 = runtime::runtime_fastrand();
    uStack_254 = uVar1;
    s_02.len = 8;
    s_02.str = "aimember";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_260,s_02);
    *puVar2 = 1;
    s_03.len = 5;
    s_03.str = "zhitu";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_260,s_03);
    *puVar2 = 1;
                    /* Unresolved local var: bool ok@[???] */
    mVar5 = runtime::runtime_mapaccess2_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_260,(string)*params.SrcS3);
    if (mVar5.~r1 == false) {
      mVar6.~r1.str = (uint8 *)s_src_s3_01100a59;
      mVar6.~r0 = true;
      mVar6.~r1.len = 0x12;
      return mVar6;
    }
  }
  return (multireturn_bool_string_)ZEXT117(0);
}

