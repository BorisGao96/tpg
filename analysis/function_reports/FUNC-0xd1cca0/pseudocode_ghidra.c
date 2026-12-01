// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/audio_service/entity::app/internal/web/service/audio_service/entity.init  (FUNC-0xd1cca0, entry 0xd1cca0)


/* WARNING: Removing unreachable block (ram,0x00d1cceb) */
/* DWARF original prototype: void app/internal/web/service/audio_service/entity.init(void)
   Golang function info: {@address 021c59a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/audio_service/entity/param.go:13
   Golang stacktrace signature: func app/internal/web/service/audio_service/entity.init() ??? */

void app/internal/web/service/audio_service/entity::
     app_internal_web_service_audio_service_entity_init(void)

{
  map_string_string h;
  undefined8 *puVar1;
  string s;
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  h = (map_string_string)runtime::runtime_makemap_small();
  s.len = 0x10;
  s.str = "/v1/audio/speech";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s);
  puVar1[1] = 6;
  *puVar1 = &DAT_010f2938;
  app_internal_web_service_audio_service_entity_audioTypeMap = h;
  return;
}

