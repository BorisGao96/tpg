// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/images_service/entity::app/internal/web/service/images_service/entity.map.init.0  (FUNC-0xd45ae0, entry 0xd45ae0)


/* WARNING: Removing unreachable block (ram,0x00d4604b) */
/* WARNING: Removing unreachable block (ram,0x00d45fc5) */
/* WARNING: Removing unreachable block (ram,0x00d45f39) */
/* WARNING: Removing unreachable block (ram,0x00d45eae) */
/* WARNING: Removing unreachable block (ram,0x00d45e28) */
/* WARNING: Removing unreachable block (ram,0x00d45da2) */
/* WARNING: Removing unreachable block (ram,0x00d45d16) */
/* WARNING: Removing unreachable block (ram,0x00d45c8b) */
/* WARNING: Removing unreachable block (ram,0x00d45c05) */
/* WARNING: Removing unreachable block (ram,0x00d45b79) */
/* WARNING: Removing unreachable block (ram,0x00d45b36) */
/* WARNING: Removing unreachable block (ram,0x00d45bc2) */
/* WARNING: Removing unreachable block (ram,0x00d45c48) */
/* WARNING: Removing unreachable block (ram,0x00d45cce) */
/* WARNING: Removing unreachable block (ram,0x00d45d59) */
/* WARNING: Removing unreachable block (ram,0x00d45de5) */
/* WARNING: Removing unreachable block (ram,0x00d45e6b) */
/* WARNING: Removing unreachable block (ram,0x00d45ef6) */
/* WARNING: Removing unreachable block (ram,0x00d45f82) */
/* WARNING: Removing unreachable block (ram,0x00d46008) */
/* WARNING: Removing unreachable block (ram,0x00d46095) */
/* DWARF original prototype: void app/internal/web/service/images_service/entity.map.init.0(void)
   Golang function info: {@address 021c9768 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/images_service/entity/param.go:57
   Golang stacktrace signature: func app/internal/web/service/images_service/entity.map.init.0() ???
    */

void app/internal/web/service/images_service/entity::
     app_internal_web_service_images_service_entity_map_init_0(void)

{
  map_string_string h;
  undefined8 *puVar1;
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
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  h = (map_string_string)
      runtime::runtime_makemap(&map_string_string___Map_type,0x15,(runtime_hmap *)0x0);
  s.len = 0x13;
  s.str = "/v1/images/text2img";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s);
  puVar1[1] = 8;
  *puVar1 = &DAT_010f5b4f;
  s_00.len = 0x12;
  s_00.str = "/v1/images/img2img";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_00);
  puVar1[1] = 7;
  *puVar1 = &DAT_010f424d;
  s_01.len = 0x17;
  s_01.str = "/v1/images/panorama_gen";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_01);
  puVar1[1] = 0xb;
  *puVar1 = &DAT_010f931a;
  s_02.len = 0x11;
  s_02.str = "/v1/images/doodle";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_02);
  puVar1[1] = 6;
  *puVar1 = &DAT_010f297a;
  s_03.len = 0x17;
  s_03.str = "/v1/images/box_text_gen";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_03);
  puVar1[1] = 10;
  *puVar1 = &DAT_010f8268;
  s_04.len = 0x19;
  s_04.str = "/v1/images/style_transfer";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_04);
  puVar1[1] = 0xd;
  *puVar1 = &DAT_010fb3ea;
  s_05.len = 0xd;
  s_05.str = "/v1/images/sr";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_05);
  puVar1[1] = 2;
  *puVar1 = &DAT_010e9166;
  s_06.len = 0x10;
  s_06.str = "/v1/images/infer";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_06);
  puVar1[1] = 5;
  *puVar1 = &DAT_010ef2c3;
  s_07.len = 0x20;
  s_07.str = "/v1/images/extract_image_feature";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_07);
  puVar1[1] = 0xe;
  *puVar1 = &DAT_010fc25b;
  s_08.len = 0x1c;
  s_08.str = "/v1/images/sam_click_matting";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_08);
  puVar1[1] = 0xe;
  *puVar1 = &DAT_010fc25b;
  s_09.len = 0x18;
  s_09.str = "/v1/images/sam_auto_mask";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_09);
  puVar1[1] = 0xe;
  *puVar1 = &DAT_010fc25b;
  s_10.len = 0x10;
  s_10.str = "/v1/images/clean";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_10);
  puVar1[1] = 5;
  *puVar1 = &DAT_010ef2c8;
  s_11.len = 0x18;
  s_11.str = "/v1/images/article_image";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_11);
  puVar1[1] = 0xc;
  *puVar1 = &DAT_010fa3ad;
  s_12.len = 0x13;
  s_12.str = "/v1/images/id_photo";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_12);
  puVar1[1] = 7;
  *puVar1 = &DAT_010f4254;
  s_13.len = 0x13;
  s_13.str = "/v1/images/ad_image";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_13);
  puVar1[1] = 7;
  *puVar1 = &DAT_010f425b;
  s_14.len = 0x16;
  s_14.str = "/v1/images/scene_image";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_14);
  puVar1[1] = 10;
  *puVar1 = &DAT_010f8272;
  s_15.len = 0x14;
  s_15.str = "/v1/images/change_bg";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_15);
  puVar1[1] = 8;
  *puVar1 = &DAT_010f5b57;
  s_16.len = 0x10;
  s_16.str = "/v1/images/color";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_16);
  puVar1[1] = 5;
  *puVar1 = &DAT_010ef2cd;
  s_17.len = 0xe;
  s_17.str = "/v1/images/ocr";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_17);
  puVar1[1] = 3;
  *puVar1 = "ocr";
  s_18.len = 0x14;
  s_18.str = "/v1/images/ocr_table";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_18);
  puVar1[1] = 8;
  *puVar1 = &DAT_010f5b5f;
  s_19.len = 0x16;
  s_19.str = "/v1/images/simple_draw";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_19);
  puVar1[1] = 10;
  *puVar1 = &DAT_010f827c;
  app_internal_web_service_images_service_entity_imageTypeMap = h;
  return;
}

