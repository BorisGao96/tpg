// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/log::app/internal/pkg/log.init  (FUNC-0xd1c460, entry 0xd1c460)


/* WARNING: Removing unreachable block (ram,0x00d1c478) */
/* DWARF original prototype: void app/internal/pkg/log.init(void)
   Golang function info: {@address 021c5490 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/log/log.go:79
   Golang stacktrace signature: func app/internal/pkg/log.init() ??? */

void app/internal/pkg/log::app_internal_pkg_log_init(void)

{
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  app_internal_pkg_log_mlog = (map_string__go_uber_org_zap_Logger)runtime::runtime_makemap_small();
  return;
}

