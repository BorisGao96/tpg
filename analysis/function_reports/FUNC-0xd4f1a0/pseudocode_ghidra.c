// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.init  (FUNC-0xd4f1a0, entry 0xd4f1a0)


/* WARNING: Removing unreachable block (ram,0x00d4f22b) */
/* WARNING: Removing unreachable block (ram,0x00d4f1e8) */
/* WARNING: Removing unreachable block (ram,0x00d4f275) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.init(void)
   Golang function info: {@address 021ca488 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:80
   Golang stacktrace signature: func app/internal/web/repository/api_repo/sensitive_word_repo.init()
   ??? */

void app/internal/web/repository/api_repo/sensitive_word_repo::
     app_internal_web_repository_api_repo_sensitive_word_repo_init(void)

{
  map_string_string h;
  undefined8 *puVar1;
  string s;
  string s_00;
  string s_01;
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  h = (map_string_string)runtime::runtime_makemap_small();
  s.len = 8;
  s.str = "POLITICS";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s);
  puVar1[1] = 1;
  *puVar1 = "1";
  s_00.len = 4;
  s_00.str = "PORN";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_00);
  puVar1[1] = 1;
  *puVar1 = &DAT_01aeddb0;
  s_01.len = 8;
  s_01.str = "VIOLENCE";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s_01);
  puVar1[1] = 1;
  *puVar1 = &DAT_01aee568;
  app_internal_web_repository_api_repo_sensitive_word_repo_RiskTypeMap = h;
  return;
}

