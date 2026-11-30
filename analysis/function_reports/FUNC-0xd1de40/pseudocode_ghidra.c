// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/adm_manage_api_repo::app/internal/web/repository/api_repo/adm_manage_api_repo.GetPreReportAction  (FUNC-0xd1de40, entry 0xd1de40)


/* WARNING: Removing unreachable block (ram,0x00d1e459) */
/* WARNING: Removing unreachable block (ram,0x00d1e3ce) */
/* WARNING: Removing unreachable block (ram,0x00d1e348) */
/* WARNING: Removing unreachable block (ram,0x00d1e2c2) */
/* WARNING: Removing unreachable block (ram,0x00d1e236) */
/* WARNING: Removing unreachable block (ram,0x00d1e1ab) */
/* WARNING: Removing unreachable block (ram,0x00d1e125) */
/* WARNING: Removing unreachable block (ram,0x00d1e099) */
/* WARNING: Removing unreachable block (ram,0x00d1e00e) */
/* WARNING: Removing unreachable block (ram,0x00d1df88) */
/* WARNING: Removing unreachable block (ram,0x00d1df02) */
/* WARNING: Removing unreachable block (ram,0x00d1debb) */
/* WARNING: Removing unreachable block (ram,0x00d1df45) */
/* WARNING: Removing unreachable block (ram,0x00d1dfcb) */
/* WARNING: Removing unreachable block (ram,0x00d1e056) */
/* WARNING: Removing unreachable block (ram,0x00d1e0e2) */
/* WARNING: Removing unreachable block (ram,0x00d1e168) */
/* WARNING: Removing unreachable block (ram,0x00d1e1ee) */
/* WARNING: Removing unreachable block (ram,0x00d1e279) */
/* WARNING: Removing unreachable block (ram,0x00d1e305) */
/* WARNING: Removing unreachable block (ram,0x00d1e38b) */
/* WARNING: Removing unreachable block (ram,0x00d1e416) */
/* WARNING: Removing unreachable block (ram,0x00d1e4a2) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/adm_manage_api_repo.GetPreReportAction(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c, string ~r0)
   Golang function info: {@address 021c6000 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/adm_manage_api_repo/repo_result.go:78
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/adm_manage_api_repo.GetPreReportAction(struct? {8, 8}) ???
    */

string app/internal/web/repository/api_repo/adm_manage_api_repo::
       app_internal_web_repository_api_repo_adm_manage_api_repo_GetPreReportAction
                 (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c)

{
  string sVar1;
  bool bVar2;
  runtime_hmap *h;
  undefined8 *puVar3;
  int iVar4;
  unsafe_Pointer pvVar5;
  runtime_mapextra *prVar6;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  string s_07;
  string s_08;
  string s_09;
  string s_10;
  string s_11;
  string s_12;
  string s_13;
  string s_14;
  string s_15;
  string s_16;
  string s_17;
  string s_18;
  string s_19;
  string s_20;
  string s_21;
  multireturn_unsafe_Pointer_bool_ mVar7;
  undefined1 uStack0000000000000000;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  undefined1 local_38 [16];
  unsafe_Pointer local_28;
  runtime_mapextra *prStack_20;
  unsafe_Pointer local_18;
  runtime_mapextra *prStack_10;
  
                    /* Unresolved local var: map[string]string pathActionMap@[???] */
  pvVar5 = (unsafe_Pointer)0x0;
  prVar6 = (runtime_mapextra *)0x0;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_38._0_8_ = pvVar5;
  local_38._8_8_ = prVar6;
  local_28 = pvVar5;
  prStack_20 = prVar6;
  local_18 = pvVar5;
  prStack_10 = prVar6;
  h = runtime::runtime_makemap(&map_string_string___Map_type,0x17,(runtime_hmap *)local_38);
  s.len = 0x13;
  s.str = "/v1/images/text2img";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s);
  puVar3[1] = 6;
  *puVar3 = &DAT_010f2986;
  s_00.len = 0x12;
  s_00.str = "/v1/images/img2img";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_00);
  puVar3[1] = 0xd;
  *puVar3 = &DAT_010fb404;
  s_01.len = 0x17;
  s_01.str = "/v1/images/panorama_gen";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_01);
  puVar3[1] = 0xb;
  *puVar3 = &DAT_010f9325;
  s_02.len = 0x11;
  s_02.str = "/v1/images/doodle";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_02);
  puVar3[1] = 10;
  *puVar3 = &DAT_010f8286;
  s_03.len = 0x17;
  s_03.str = "/v1/images/box_text_gen";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_03);
  puVar3[1] = 0xb;
  *puVar3 = &DAT_010f9330;
  s_04.len = 0x19;
  s_04.str = "/v1/images/style_transfer";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_04);
  puVar3[1] = 0x12;
  *puVar3 = &DAT_0110102f;
  s_05.len = 0xd;
  s_05.str = "/v1/images/sr";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_05);
  puVar3[1] = 0xd;
  *puVar3 = &DAT_010faee3;
  s_06.len = 0x10;
  s_06.str = "/v1/images/infer";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_06);
  puVar3[1] = 0xe;
  *puVar3 = &DAT_010fc277;
  s_07.len = 0x20;
  s_07.str = "/v1/images/extract_image_feature";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_07);
  puVar3[1] = 0x10;
  *puVar3 = &DAT_010fe818;
  s_08.len = 0x1c;
  s_08.str = "/v1/images/sam_click_matting";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_08);
  puVar3[1] = 0x10;
  *puVar3 = &DAT_010fe818;
  s_09.len = 0x18;
  s_09.str = "/v1/images/sam_auto_mask";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_09);
  puVar3[1] = 0x10;
  *puVar3 = &DAT_010fe818;
  s_10.len = 0x10;
  s_10.str = "/v1/images/clean";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_10);
  puVar3[1] = 0xc;
  *puVar3 = &DAT_010fa3b9;
  s_11.len = 0x18;
  s_11.str = "/v1/images/article_image";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_11);
  puVar3[1] = 0xd;
  *puVar3 = &DAT_010fb411;
  s_12.len = 0x13;
  s_12.str = "/v1/images/id_photo";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_12);
  puVar3[1] = 0xd;
  *puVar3 = &DAT_010fb41e;
  s_13.len = 0x13;
  s_13.str = "/v1/images/ad_image";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_13);
  puVar3[1] = 8;
  *puVar3 = &DAT_010f5b67;
  s_14.len = 0x16;
  s_14.str = "/v1/images/scene_image";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_14);
  puVar3[1] = 0xb;
  *puVar3 = &DAT_010f933b;
  s_15.len = 0x14;
  s_15.str = "/v1/images/change_bg";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_15);
  puVar3[1] = 0xc;
  *puVar3 = &DAT_010fa3c5;
  s_16.len = 0x10;
  s_16.str = "/v1/images/color";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_16);
  puVar3[1] = 0xb;
  *puVar3 = &DAT_010f9346;
  s_17.len = 0xe;
  s_17.str = "/v1/images/ocr";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_17);
  puVar3[1] = 9;
  *puVar3 = &DAT_010f7046;
  s_18.len = 0x1c;
  s_18.str = "/v1/images/auto_rm_watermark";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_18);
  puVar3[1] = 0x17;
  *puVar3 = &DAT_01107aff;
  s_19.len = 0x14;
  s_19.str = "/v1/images/ocr_table";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_19);
  puVar3[1] = 0xf;
  *puVar3 = &DAT_010fd374;
  s_20.len = 0x10;
  s_20.str = "/v1/audio/speech";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_20);
  puVar3[1] = 0x12;
  *puVar3 = &DAT_01101041;
  s_21.len = 0x16;
  s_21.str = "/v1/images/simple_draw";
  puVar3 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,h,s_21);
  puVar3[1] = 0x11;
  *puVar3 = &DAT_010ffc70;
  bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(c);
  if (!bVar2) {
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: string action@[???] */
    iVar4 = (*(code *)c.tab[10].inter)(c.data);
    mVar7 = runtime::runtime_mapaccess2_faststr
                      (&map_string_string___Map_type,h,*(string *)(*(int *)(iVar4 + 0x10) + 0x38));
    if (mVar7.~r1 != false) {
      sVar1 = *mVar7.~r0;
      pvVar5 = runtime::runtime_convTstring((string)*mVar7.~r0);
      (**(code **)&c.tab[0xb].hash)(c.data,"api-key-action",0xe,&string___String_type,pvVar5);
      return sVar1;
    }
  }
  return (string)ZEXT816(0);
}

