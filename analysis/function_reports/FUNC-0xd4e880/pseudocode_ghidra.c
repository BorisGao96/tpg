// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.getAuthHeader  (FUNC-0xd4e880, entry 0xd4e880)


/* WARNING: Removing unreachable block (ram,0x00d4ef64) */
/* WARNING: Removing unreachable block (ram,0x00d4eeb9) */
/* WARNING: Removing unreachable block (ram,0x00d4ef0e) */
/* WARNING: Removing unreachable block (ram,0x00d4efba) */
/* WARNING: Removing unreachable block (ram,0x00d4eb2f) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.getAuthHeader(map[string]string params,
   string ak, string sk, map[string]string ~r0)
   Golang function info: {@address 021ca380 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:710
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.getAuthHeader(8, struct? {8, 8}, struct?
   {8, 8}) ??? */

map_string_string
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo_getAuthHeader
          (map_string_string params,string ak,string sk)

{
  int iVar1;
  int iVar2;
  unsafe_Pointer pvVar3;
  string *psVar4;
  undefined8 *puVar5;
  uint oldCap;
  int iVar6;
  char *pcVar7;
  internal_abi_Type *piVar8;
  undefined8 uVar9;
  string sVar10;
  string sVar11;
  sort_Interface data;
  string val;
  string format;
  string sVar12;
  time_Time tVar13;
  __string _Var14;
  __byte _Var15;
  __uint8 _Var16;
  string a1;
  string a1_00;
  string ky;
  string s;
  string s_00;
  string s_01;
  string s_02;
  __any a;
  __any a_00;
  __any a_01;
  map_string_string params_spill;
  string ak_spill;
  string sk_spill;
  int local_1e8;
  uint8 local_1e0 [32];
  uint8 local_1c0 [32];
  char *local_1a0;
  char *local_198;
  string *local_190;
  char *local_188;
  char *local_180;
  char *local_178;
  map_string_string local_170;
  uint8 *local_168;
  string *local_160;
  string *local_158;
  map_string_string local_150;
  internal_abi_Type *local_148;
  unsafe_Pointer pvStack_140;
  uint local_138;
  int local_130;
  time_Location *local_128;
  uint local_120;
  int local_118;
  time_Location *local_110;
  internal_abi_Type *local_108;
  unsafe_Pointer pvStack_100;
  internal_abi_Type *local_f8;
  unsafe_Pointer pvStack_f0;
  internal_abi_Type *local_e8;
  unsafe_Pointer pvStack_e0;
  runtime_hiter local_d8;
  uint8 *local_78;
  int local_70;
  char *local_68;
  undefined8 local_60;
  char *local_58;
  int local_50;
  char *local_48;
  undefined8 local_40;
  char *local_38;
  int local_30;
  char *local_28;
  undefined8 local_20;
  string local_18;
  
                    /* Unresolved local var: string nowTime@[???]
                       Unresolved local var: string randNum@[???]
                       Unresolved local var: []string keys@[???]
                       Unresolved local var: string strParams@[???]
                       Unresolved local var: string sign@[???]
                       Unresolved local var: string splice@[???]
                       Unresolved local var: string auth@[???] */
  piVar8 = (internal_abi_Type *)0x0;
  uVar9 = 0;
  while (&local_1e8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_150 = params;
  tVar13 = time::time_Now();
  local_110 = tVar13.loc;
  local_118 = tVar13.ext;
  local_120 = tVar13.wall;
  sVar11.len = local_118;
  if ((int)local_120 < 0) {
    sVar11.len = ((local_120 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  local_148 = piVar8;
  pvStack_140 = (unsafe_Pointer)uVar9;
  pvStack_140 = runtime::runtime_convT64(sVar11.len - 0xe7791f700);
  local_148 = &int64___Int64_type;
  sVar10.len = 2;
  sVar10.str = "%d";
  a.len = 1;
  a.array = (any *)&local_148;
  a.cap = 1;
  sVar10 = fmt::fmt_Sprintf(sVar10,a);
  local_198 = sVar10.str;
  tVar13 = time::time_Now();
  local_128 = tVar13.loc;
  local_130 = tVar13.ext;
  local_138 = tVar13.wall;
  if ((int)local_138 < 0) {
    sVar11.len = ((local_138 & 0x7fffffffffffffff) >> 0x1e) + 0xdd7b17f80;
  }
  else {
    sVar11.len = local_130;
  }
  math/rand::math_rand_Seed
            (sVar11.len * 1000000000 + (int)(sdword)((dword)tVar13.wall & 0x3fffffff) +
             -0x5e4dfc14c2e60000);
  iVar2 = math/rand::math_rand_Intn(8999);
  local_148 = piVar8;
  pvStack_140 = (unsafe_Pointer)uVar9;
  pvStack_140 = runtime::runtime_convT64(iVar2 + 1000);
  local_148 = &int___Int_type;
  sVar11.len = 2;
  sVar11.str = "%d";
  a_00.len = 1;
  a_00.array = (any *)&local_148;
  a_00.cap = 1;
  sVar11 = fmt::fmt_Sprintf(sVar11,a_00);
  sVar11.len = sVar11.len;
  local_1a0 = sVar11.str;
                    /* Unresolved local var: string key@[???] */
  runtime::runtime_duffzero_0047438b(&local_f8);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,(runtime_hmap *)local_150,&local_d8);
  oldCap = 0;
  _Var14.len = 0;
  local_158 = (string *)0x0;
  while (local_d8.key != (undefined8 *)0x0) {
    _Var14.len = _Var14.len + 1;
    iVar6 = *(int *)((int)local_d8.key + 8);
    pcVar7 = *(char **)local_d8.key;
    if (oldCap < _Var14.len) {
      local_180 = *(char **)local_d8.key;
      _Var14 = runtime::runtime_growslice(local_158,_Var14.len,oldCap,1,&string___String_type);
      oldCap = _Var14.cap;
      _Var14.len = _Var14.len;
      local_158 = _Var14.array;
      pcVar7 = local_180;
    }
    local_158[_Var14.len - 1].len = iVar6;
    local_158[_Var14.len - 1].str = pcVar7;
    local_190 = local_158;
    runtime::runtime_mapiternext(&local_d8);
    local_158 = local_190;
  }
  _Var15.len = _Var14.len;
  _Var15.array = (uint8 *)local_158;
  _Var15.cap = oldCap;
  pvVar3 = runtime::runtime_convTslice(_Var15);
  data.data = pvVar3;
  data.tab = (sort_Interface_itab *)&sort::sort_StringSlice__implements__sort_Interface__itab;
  sort::sort_Sort(data);
  sVar12 = (string)ZEXT816(0);
                    /* Unresolved local var: string key@[???] */
  iVar6 = 0;
  psVar4 = local_158;
  while (iVar6 < (int)_Var14.len) {
    local_188 = psVar4->str;
    iVar1 = psVar4->len;
    local_1e8 = iVar6;
    local_160 = psVar4;
    local_108 = piVar8;
    pvStack_100 = (unsafe_Pointer)uVar9;
    local_f8 = piVar8;
    pvStack_f0 = (unsafe_Pointer)uVar9;
    local_e8 = piVar8;
    pvStack_e0 = (unsafe_Pointer)uVar9;
    pvStack_100 = runtime::runtime_convTstring((string)sVar12);
    local_108 = &string___String_type;
    val.len = iVar1;
    val.str = local_188;
    pvStack_f0 = runtime::runtime_convTstring(val);
    local_f8 = &string___String_type;
    ky.len = iVar1;
    ky.str = local_188;
    psVar4 = runtime::runtime_mapaccess1_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_150,ky);
    pvStack_e0 = runtime::runtime_convTstring(*psVar4);
    local_e8 = &string___String_type;
    format.len = 7;
    format.str = "%s%s=%s";
    a_01.len = 3;
    a_01.array = (any *)&local_108;
    a_01.cap = 3;
    sVar12 = (string)fmt::fmt_Sprintf(format,a_01);
    psVar4 = local_160 + 1;
    iVar6 = local_1e8 + 1;
  }
  sVar12 = app_internal_web_repository_api_repo_sensitive_word_repo_md5Encode(sVar12);
  a1.len = sVar11.len;
  a1.str = local_1a0;
  sVar12 = (string)runtime::runtime_concatstring2(&local_1c0,(string)sVar12,a1);
  sVar12 = app_internal_web_repository_api_repo_sensitive_word_repo_md5Encode(sVar12);
  runtime::runtime_duffzero_00474386(&local_d8.bucket);
  local_60 = 1;
  local_68 = "\n";
  local_58 = local_198;
  local_40 = 1;
  local_48 = "\n";
  local_38 = local_1a0;
  local_20 = 1;
  local_28 = "\n";
  _Var14.len = 7;
  _Var14.array = (string *)&local_78;
  _Var14.cap = 7;
  local_78 = ak.str;
  local_70 = ak.len;
  local_50 = sVar10.len;
  local_30 = sVar11.len;
  local_18 = sVar12;
  sVar11 = runtime::runtime_concatstrings(&local_1e0,_Var14);
  _Var15 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,sVar11);
  _Var16.cap = _Var15.cap;
  local_1e8 = _Var15.len;
  local_168 = _Var15.array;
  _Var15 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,(string)sk);
  _Var16.len = local_1e8;
  _Var16.array = local_168;
  _Var16 = app_internal_web_repository_api_repo_sensitive_word_repo_hashMacSha1
                     (_Var16,(__uint8)_Var15);
  sVar11 = encoding/base64::encoding_base64___Encoding__EncodeToString
                     ((encoding_base64_Encoding *)encoding_base64_StdEncoding,(__uint8)_Var16);
  a1_00.len = 1;
  a1_00.str = ":";
  sVar11 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,(string)ak,a1_00,sVar11);
  local_178 = sVar11.str;
  local_170 = (map_string_string)runtime::runtime_makemap_small();
  s.len = 8;
  s.str = "Auth-Ver";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_170,s);
  puVar5[1] = 3;
  *puVar5 = "1.0";
  s_00.len = 0xd;
  s_00.str = "Authorization";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_170,s_00);
  puVar5[1] = sVar11.len;
  *puVar5 = local_178;
  s_01.len = 9;
  s_01.str = "Auth-Time";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_170,s_01);
  puVar5[1] = sVar10.len;
  *puVar5 = local_198;
  s_02.len = 8;
  s_02.str = "Rand-Num";
  puVar5 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,(runtime_hmap *)local_170,s_02);
  puVar5[1] = sVar11.len;
  *puVar5 = local_1a0;
  return local_170;
}

