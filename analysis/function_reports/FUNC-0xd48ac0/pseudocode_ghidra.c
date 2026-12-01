// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveForm  (FUNC-0xd48ac0, entry 0xd48ac0)


/* WARNING: Removing unreachable block (ram,0x00d49058) */
/* WARNING: Removing unreachable block (ram,0x00d48f98) */
/* WARNING: Removing unreachable block (ram,0x00d48ee9) */
/* WARNING: Removing unreachable block (ram,0x00d48e30) */
/* WARNING: Removing unreachable block (ram,0x00d48d4d) */
/* WARNING: Removing unreachable block (ram,0x00d48c83) */
/* WARNING: Removing unreachable block (ram,0x00d48bba) */
/* WARNING: Removing unreachable block (ram,0x00d48c02) */
/* WARNING: Removing unreachable block (ram,0x00d48ccc) */
/* WARNING: Removing unreachable block (ram,0x00d48d94) */
/* WARNING: Removing unreachable block (ram,0x00d48e71) */
/* WARNING: Removing unreachable block (ram,0x00d48f22) */
/* WARNING: Removing unreachable block (ram,0x00d48fd1) */
/* WARNING: Removing unreachable block (ram,0x00d490a0) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveForm(string app, string
   location, string content, []string abilityList, string passthrough, net/url.Values ~r0, error
   ~r1)
   Golang function info: {@address 021ca068 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:314
   Golang stacktrace signature: [partial] func
   app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveForm(struct? {8, 8},
   struct? {8, 8}, struct? {8, 8}, struct? {8, 8, 8}, struct? {8, ...}) ??? */

multireturn_net_url_Values_error__conflict
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo_buildUniSensitiveForm
          (string app,string location,string content,__string abilityList,string passthrough)

{
  undefined1 auVar1 [24];
  unsafe_Pointer pvVar2;
  undefined8 *puVar3;
  string *psVar4;
  uint uVar5;
  any v;
  string sVar6;
  __string _Var7;
  multireturn___byte_error_ mVar8;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string app_spill;
  string location_spill;
  string content_spill;
  __string abilityList_spill;
  undefined8 *local_28;
  undefined8 *local_20;
  undefined8 *local_18;
  runtime_hmap *local_10;
  
                    /* Unresolved local var: net/url.Values qs@[???]
                       Unresolved local var: []uint8 abilityListJSON@[???]
                       Unresolved local var: error err@[???] */
  while (&local_28 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  pvVar2 = runtime::runtime_convTslice((__byte)abilityList);
  v.data = pvVar2;
  v.tab = (interface____itab *)&__string___Slice_type;
  mVar8 = encoding/json::encoding_json_Marshal(v);
  if (mVar8.~r1.tab != (error_itab *)0x0) {
    auVar1._16_8_ = 0;
    auVar1._0_8_ = mVar8.~r1.tab;
    auVar1._8_8_ = mVar8.~r1.data;
    return (multireturn_net_url_Values_error__conflict)(auVar1 << 0x40);
  }
  local_10 = runtime::runtime_makemap_small();
  sVar6.len = 3;
  sVar6.str = "app";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,sVar6);
  uVar5 = puVar3[1] + 1;
  psVar4 = (string *)*puVar3;
  if ((uint)puVar3[2] < uVar5) {
    local_18 = puVar3;
    _Var7 = runtime::runtime_growslice(psVar4,uVar5,puVar3[2],1,&string___String_type);
    uVar5 = _Var7.len;
    psVar4 = _Var7.array;
    local_18[2] = _Var7.cap;
    *local_18 = psVar4;
    puVar3 = local_18;
  }
  puVar3[1] = uVar5;
  psVar4[uVar5 - 1].len = app.len;
  psVar4[uVar5 - 1].str = (char *)app.str;
  s.len = 8;
  s.str = "location";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s);
  uVar5 = puVar3[1] + 1;
  psVar4 = (string *)*puVar3;
  if ((uint)puVar3[2] < uVar5) {
    local_20 = puVar3;
    _Var7 = runtime::runtime_growslice(psVar4,uVar5,puVar3[2],1,&string___String_type);
    uVar5 = _Var7.len;
    psVar4 = _Var7.array;
    local_20[2] = _Var7.cap;
    *local_20 = psVar4;
    puVar3 = local_20;
  }
  puVar3[1] = uVar5;
  psVar4[uVar5 - 1].len = location.len;
  psVar4[uVar5 - 1].str = (char *)location.str;
  s_00.len = 7;
  s_00.str = "content";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_00);
  uVar5 = puVar3[1] + 1;
  psVar4 = (string *)*puVar3;
  if ((uint)puVar3[2] < uVar5) {
    local_28 = puVar3;
    _Var7 = runtime::runtime_growslice(psVar4,uVar5,puVar3[2],1,&string___String_type);
    uVar5 = _Var7.len;
    psVar4 = _Var7.array;
    local_28[2] = _Var7.cap;
    *local_28 = psVar4;
    puVar3 = local_28;
  }
  puVar3[1] = uVar5;
  psVar4[uVar5 - 1].len = content.len;
  psVar4[uVar5 - 1].str = (char *)content.str;
  sVar6 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar8.~r0.array,mVar8.~r0.len);
  s_01.len = 0xc;
  s_01.str = "ability_list";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_01);
  uVar5 = puVar3[1] + 1;
  psVar4 = (string *)*puVar3;
  if ((uint)puVar3[2] < uVar5) {
    _Var7 = runtime::runtime_growslice(psVar4,uVar5,puVar3[2],1,&string___String_type);
    uVar5 = _Var7.len;
    psVar4 = _Var7.array;
    puVar3[2] = _Var7.cap;
    *puVar3 = psVar4;
  }
  puVar3[1] = uVar5;
  psVar4[uVar5 - 1].len = sVar6.len;
  psVar4[uVar5 - 1].str = sVar6.str;
  s_02.len = 9;
  s_02.str = "l3_labels";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_02);
  uVar5 = puVar3[1] + 1;
  psVar4 = (string *)*puVar3;
  if ((uint)puVar3[2] < uVar5) {
    _Var7 = runtime::runtime_growslice(psVar4,uVar5,puVar3[2],1,&string___String_type);
    uVar5 = _Var7.len;
    psVar4 = _Var7.array;
    puVar3[2] = _Var7.cap;
    *puVar3 = psVar4;
  }
  puVar3[1] = uVar5;
  psVar4[uVar5 - 1].len = 4;
  psVar4[uVar5 - 1].str = "true";
  s_03.len = 9;
  s_03.str = "hit_words";
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_03);
  uVar5 = puVar3[1] + 1;
  psVar4 = (string *)*puVar3;
  if ((uint)puVar3[2] < uVar5) {
    _Var7 = runtime::runtime_growslice(psVar4,uVar5,puVar3[2],1,&string___String_type);
    uVar5 = _Var7.len;
    psVar4 = _Var7.array;
    puVar3[2] = _Var7.cap;
    *puVar3 = psVar4;
  }
  puVar3[1] = uVar5;
  psVar4[uVar5 - 1].len = 4;
  psVar4[uVar5 - 1].str = "true";
  if (passthrough.len != 0) {
    s_04.len = 0xb;
    s_04.str = "passthrough";
    puVar3 = runtime::runtime_mapassign_faststr
                       (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_04);
    uVar5 = puVar3[1] + 1;
    psVar4 = (string *)*puVar3;
    if ((uint)puVar3[2] < uVar5) {
      _Var7 = runtime::runtime_growslice(psVar4,uVar5,puVar3[2],1,&string___String_type);
      uVar5 = _Var7.len;
      psVar4 = _Var7.array;
      puVar3[2] = _Var7.cap;
      *puVar3 = psVar4;
    }
    puVar3[1] = uVar5;
    psVar4[uVar5 - 1].len = passthrough.len;
    psVar4[uVar5 - 1].str = (char *)passthrough.str;
  }
  return (multireturn_net_url_Values_error__conflict)ZEXT824(local_10);
}

