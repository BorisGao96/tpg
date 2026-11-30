// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/code::app/internal/web/code.map.init.0  (FUNC-0xd17620, entry 0xd17620)


/* WARNING: Removing unreachable block (ram,0x00d176e4) */
/* WARNING: Removing unreachable block (ram,0x00d176c2) */
/* DWARF original prototype: void app/internal/web/code.map.init.0(void)
   Golang function info: {@address 021c34b0 "Flags: []"}
   Golang source: /go/src/app/internal/web/code/code.go:508
   Golang stacktrace signature: func app/internal/web/code.map.init.0() ??? */

void app/internal/web/code::app_internal_web_code_map_init_0(void)

{
  int iVar1;
  char *pcVar2;
  map_int_string h;
  undefined8 *puVar3;
  int iVar4;
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  h = (map_int_string)runtime::runtime_makemap(&map_int_string___Map_type,0x130,(runtime_hmap *)0x0)
  ;
  for (iVar4 = 0; iVar4 < 0x130; iVar4 = iVar4 + 1) {
    iVar1 = (&::gostr_HAN_)[iVar4].len;
    pcVar2 = (&::gostr_HAN_)[iVar4].str;
    puVar3 = runtime::runtime_mapassign_fast64
                       (&map_int_string___Map_type,(runtime_hmap *)h,(&DAT_01b1b408)[iVar4]);
    puVar3[1] = iVar1;
    *puVar3 = pcVar2;
  }
  app_internal_web_code_codeText = h;
  return;
}

