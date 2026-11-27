// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.checkParamRangeForImagesSR  (FUNC-0xe7b5a0, entry 0xe7b5a0)


/* DWARF original prototype: void
   app/internal/router/middleware.checkParamRangeForImagesSR(app/internal/web/service/images_service/entity.ImagesSRParam
   params, bool ~r0, string ~r1)
   Golang function info: {@address 021f4070 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:2995
   Golang stacktrace signature: func app/internal/router/middleware.checkParamRangeForImagesSR() ???
    */

multireturn_bool_string_
app/internal/router/middleware::app_internal_router_middleware_checkParamRangeForImagesSR
          (app_internal_web_service_images_service_entity_ImagesSRParam params)

{
  uint32 uVar1;
  undefined1 *puVar2;
  unsafe_Pointer pvVar3;
  runtime_mapextra *prVar4;
  string s;
  string s_00;
  string s_01;
  multireturn_unsafe_Pointer_bool_ mVar5;
  multireturn_bool_string_ mVar6;
  multireturn_bool_string_ mVar7;
  multireturn_bool_string_ mVar8;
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
  
  pvVar3 = (unsafe_Pointer)0x0;
  prVar4 = (runtime_mapextra *)0x0;
  while (&local_138 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((params.Factor != (float64 *)0x0) &&
     (((double)*params.Factor < 1.0 || (4.0 < (double)*params.Factor)))) {
    mVar6.~r1.str = (uint8 *)s_factor_>_1_<_4_011088ac;
    mVar6.~r0 = true;
    mVar6.~r1.len = 0x18;
    return mVar6;
  }
  if (params.ApplyType != (string *)0x0) {
                    /* Unresolved local var: map[string]bool applyTypeMap@[???] */
    local_168 = (undefined1  [8])pvVar3;
    uStack_160 = prVar4;
    local_158 = pvVar3;
    prStack_150 = prVar4;
    local_148 = pvVar3;
    prStack_140 = prVar4;
    local_a0 = pvVar3;
    prStack_98 = prVar4;
    runtime::runtime_duffzero_00474379(local_c8);
    local_158 = &local_a0;
    uVar1 = runtime::runtime_fastrand();
    uStack_160._4_4_ = uVar1;
    s.len = 6;
    s.str = "noface";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_168,s);
    *puVar2 = 1;
                    /* Unresolved local var: bool ok@[???] */
    mVar5 = runtime::runtime_mapaccess2_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_168,
                       (string)*params.ApplyType);
    if (mVar5.~r1 == false) {
      mVar8.~r1.str = (uint8 *)s_apply_type_01105d30;
      mVar8.~r0 = true;
      mVar8.~r1.len = 0x16;
      return mVar8;
    }
  }
  if (params.SrcS3 != (string *)0x0) {
                    /* Unresolved local var: map[string]bool s3Map@[???] */
    local_198._0_8_ = pvVar3;
    unique0x1000021c = prVar4;
    local_188 = pvVar3;
    prStack_180 = prVar4;
    local_178 = pvVar3;
    prStack_170 = prVar4;
    local_138 = pvVar3;
    prStack_130 = prVar4;
    runtime::runtime_duffzero_00474379(&uStack_160);
    local_188 = &local_138;
    uVar1 = runtime::runtime_fastrand();
    uStack_18c = uVar1;
    s_00.len = 8;
    s_00.str = "aimember";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_00);
    *puVar2 = 1;
    s_01.len = 5;
    s_01.str = "zhitu";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&map_string_bool___Map_type,(runtime_hmap *)local_198,s_01);
    *puVar2 = 1;
                    /* Unresolved local var: bool ok@[???] */
    mVar5 = runtime::runtime_mapaccess2_faststr
                      (&map_string_bool___Map_type,(runtime_hmap *)local_198,(string)*params.SrcS3);
    if (mVar5.~r1 == false) {
      mVar7.~r1.str = (uint8 *)s_src_s3_01100a59;
      mVar7.~r0 = true;
      mVar7.~r1.len = 0x12;
      return mVar7;
    }
  }
  return (multireturn_bool_string_)ZEXT117(0);
}

