// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/images_service/entity::app/internal/web/service/images_service/entity.init  (FUNC-0xd45ac0, entry 0xd45ac0)


/* DWARF original prototype: void app/internal/web/service/images_service/entity.init(void)
   Golang function info: {@address 021c9728 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/images_service/entity/param.go:57
   Golang stacktrace signature: func app/internal/web/service/images_service/entity.init() ??? */

void app/internal/web/service/images_service/entity::
     app_internal_web_service_images_service_entity_init(void)

{
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  app_internal_web_service_images_service_entity_map_init_0();
  return;
}

