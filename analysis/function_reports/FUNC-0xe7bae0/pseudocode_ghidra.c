// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImagesSimpleDraw  (FUNC-0xe7bae0, entry 0xe7bae0)


/* DWARF original prototype: void
   app/internal/router/middleware.checkParamRangeForImagesSimpleDraw(app/internal/web/service/images_service/entity.ImagesSimpleDrawParam
   params, bool ~r0, string ~r1)
   Golang function info: {@address 021f4110 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3126
   Golang stacktrace signature: func
   app/internal/router/middleware.checkParamRangeForImagesSimpleDraw() ??? */

multireturn_bool_string_
app/internal/router/middleware::app_internal_router_middleware_checkParamRangeForImagesSimpleDraw
          (app_internal_web_service_images_service_entity_ImagesSimpleDrawParam params)

{
  bool bVar1;
  uint32 uVar2;
  undefined1 *puVar3;
  int iVar4;
  unsafe_Pointer pvVar5;
  runtime_mapextra *prVar6;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  multireturn_unsafe_Pointer_bool_ mVar7;
  multireturn_bool_string_ mVar8;
  multireturn_bool_string_ mVar9;
  multireturn_bool_string_ mVar10;
  multireturn_bool_string_ mVar11;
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
  
                    /* Unresolved local var: map[string]bool applyTypeMap@[???] */
  pvVar5 = (unsafe_Pointer)0x0;
  prVar6 = (runtime_mapextra *)0x0;
  while (&local_138 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_168 = (undefined1  [8])pvVar5;
  uStack_160 = prVar6;
  local_158 = pvVar5;
  prStack_150 = prVar6;
  local_148 = pvVar5;
  prStack_140 = prVar6;
  local_a0 = pvVar5;
  prStack_98 = prVar6;
  runtime::runtime_duffzero_00474379(local_c8);
  local_158 = &local_a0;
  uVar2 = runtime::runtime_fastrand();
  uStack_160._4_4_ = uVar2;
  s_00.len = 5;
  s_00.str = "image";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&map_string_bool___Map_type,(runtime_hmap *)local_168,s_00);
  *puVar3 = 1;
  s_01.len = 4;
  s_01.str = "text";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&map_string_bool___Map_type,(runtime_hmap *)local_168,s_01);
  *puVar3 = 1;
                    /* Unresolved local var: bool ok@[???] */
  mVar7 = runtime::runtime_mapaccess2_faststr
                    (&map_string_bool___Map_type,(runtime_hmap *)local_168,(string)params.ApplyType)
  ;
  if (mVar7.~r1 == false) {
    mVar11.~r1.str = (uint8 *)s_apply_type_01105d30;
    mVar11.~r0 = true;
    mVar11.~r1.len = 0x16;
    return mVar11;
  }
  if ((params.ApplyType.len == 4) && (*(sdword *)params.ApplyType.str == 0x74786574)) {
                    /* Unresolved local var: string text@[???] */
    if ((params.InitText)->len == 0) {
      bVar1 = true;
    }
    else {
      s.len = (params.InitText)->len;
      s.str = (char *)(params.InitText)->str;
      iVar4 = runtime::runtime_countrunes(s);
      bVar1 = 0x32 < iVar4;
    }
    if (bVar1) {
      mVar8.~r1.str = (uint8 *)s_init_text_>0_<_50_01125248;
      mVar8.~r0 = true;
      mVar8.~r1.len = 0x2d;
      return mVar8;
    }
  }
  if ((((params.ApplyType.len == 5) && (*(sdword *)params.ApplyType.str == 0x67616d69)) &&
      (params.ApplyType.str[4] == 0x65)) && ((params.InitImage)->len == 0)) {
    mVar9.~r1.str = (uint8 *)s_init_image_>0_0111e28d;
    mVar9.~r0 = true;
    mVar9.~r1.len = 0x27;
    return mVar9;
  }
  if (params.SrcS3 != (string *)0x0) {
                    /* Unresolved local var: map[string]bool s3Map@[???] */
    local_198._0_8_ = pvVar5;
    unique0x100002ba = prVar6;
    local_188 = pvVar5;
    prStack_180 = prVar6;
    local_178 = pvVar5;
    prStack_170 = prVar6;
    local_138 = pvVar5;
    prStack_130 = prVar6;
    runtime::runtime_duffzero_00474379(&uStack_160);
    local_188 = &local_138;
    uVar2 = runtime::runtime_fastrand();
    uStack_18c = uVar2;
    s_02.len = 8;
    s_02.str = "aimember";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_02);
    *puVar3 = 1;
    s_03.len = 5;
    s_03.str = "zhitu";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_03);
    *puVar3 = 1;
                    /* Unresolved local var: bool ok@[???] */
    mVar7 = runtime::runtime_mapaccess2_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_198,(string)*params.SrcS3);
    if (mVar7.~r1 == false) {
      mVar10.~r1.str = (uint8 *)s_src_s3_01100a59;
      mVar10.~r0 = true;
      mVar10.~r1.len = 0x12;
      return mVar10;
    }
  }
  return (multireturn_bool_string_)ZEXT117(0);
}

