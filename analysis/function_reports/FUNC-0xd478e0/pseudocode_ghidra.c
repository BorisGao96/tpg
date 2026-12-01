// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getSoSensitiveDomain  (FUNC-0xd478e0, entry 0xd478e0)


/* WARNING: Removing unreachable block (ram,0x00d47a02) */
/* WARNING: Removing unreachable block (ram,0x00d47977) */
/* WARNING: Removing unreachable block (ram,0x00d479ba) */
/* WARNING: Removing unreachable block (ram,0x00d47a45) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.getSoSensitiveDomain(string ~r0)
   Golang function info: {@address 021c9f78 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:203
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.getSoSensitiveDomain() ??? */

string app/internal/web/repository/api_repo/sensitive_word_repo::
       app_internal_web_repository_api_repo_sensitive_word_repo_getSoSensitiveDomain(void)

{
  uint32 uVar1;
  undefined8 *puVar2;
  uint8 *puVar3;
  int iVar4;
  unsafe_Pointer pvVar5;
  runtime_mapextra *prVar6;
  string sVar7;
  string s;
  string s_00;
  string s_01;
  string sVar8;
  undefined1 local_148 [12];
  uint32 uStack_13c;
  undefined1 *local_138;
  runtime_mapextra *prStack_130;
  unsafe_Pointer local_128;
  runtime_mapextra *prStack_120;
  undefined1 local_118 [48];
  undefined1 local_e8 [224];
  
                    /* Unresolved local var: map[string]string domain@[???]
                       Unresolved local var: string rst@[???] */
  pvVar5 = (unsafe_Pointer)0x0;
  prVar6 = (runtime_mapextra *)0x0;
  while (local_e8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_148._0_8_ = pvVar5;
  unique0x100001e0 = prVar6;
  local_138 = pvVar5;
  prStack_130 = prVar6;
  local_128 = pvVar5;
  prStack_120 = prVar6;
  runtime::runtime_duffzero_0047434b(local_148);
  local_138 = local_118;
  uVar1 = runtime::runtime_fastrand();
  uStack_13c = uVar1;
  sVar8.len = 4;
  sVar8.str = "shbt";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_148,sVar8);
  puVar2[1] = 0x17;
  *puVar2 = &DAT_0110807a;
  s.len = 4;
  s.str = "shyc";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_148,s);
  puVar2[1] = 0x1a;
  *puVar2 = &DAT_0110bf65;
  s_00.len = 4;
  s_00.str = "zzzc";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_148,s_00);
  puVar2[1] = 0x19;
  *puVar2 = &DAT_0110a9c2;
  s_01.len = 4;
  s_01.str = "zzdt";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_148,s_01);
  puVar2[1] = 0x1a;
  *puVar2 = &DAT_0110bf7f;
  sVar8 = (string)(*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                            (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data);
  puVar2 = runtime::runtime_mapaccess1_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_148,sVar8);
  iVar4 = puVar2[1];
  puVar3 = (uint8 *)*puVar2;
  if (iVar4 == 0) {
    iVar4 = 0x17;
    puVar3 = &DAT_0110807a;
  }
  sVar7.len = iVar4;
  sVar7.str = puVar3;
  return sVar7;
}

