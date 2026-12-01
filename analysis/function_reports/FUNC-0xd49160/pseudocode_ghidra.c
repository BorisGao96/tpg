// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/sensitive_word_repo::app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveImageForm  (FUNC-0xd49160, entry 0xd49160)


/* WARNING: Removing unreachable block (ram,0x00d496f7) */
/* WARNING: Removing unreachable block (ram,0x00d49637) */
/* WARNING: Removing unreachable block (ram,0x00d49580) */
/* WARNING: Removing unreachable block (ram,0x00d494c3) */
/* WARNING: Removing unreachable block (ram,0x00d493e3) */
/* WARNING: Removing unreachable block (ram,0x00d4931a) */
/* WARNING: Removing unreachable block (ram,0x00d4924d) */
/* WARNING: Removing unreachable block (ram,0x00d49294) */
/* WARNING: Removing unreachable block (ram,0x00d49362) */
/* WARNING: Removing unreachable block (ram,0x00d4942c) */
/* WARNING: Removing unreachable block (ram,0x00d49504) */
/* WARNING: Removing unreachable block (ram,0x00d495b9) */
/* WARNING: Removing unreachable block (ram,0x00d49670) */
/* WARNING: Removing unreachable block (ram,0x00d49740) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveImageForm(string app,
   string location, string content,
   map[string]app/internal/web/repository/api_repo/sensitive_word_repo.UniSensitiveAbilityStage
   abilityStage, string passthrough, net/url.Values ~r0, error ~r1)
   Golang function info: {@address 021ca0c0 "Flags: []"}
   Golang source:
   /go/src/app/internal/web/repository/api_repo/sensitive_word_repo/repo_result.go:333
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/sensitive_word_repo.buildUniSensitiveImageForm(struct? {8,
   8}, struct? {8, 8}, struct? {8, 8}, 8, struct? {8, 8}) ??? */

multireturn_net_url_Values_error__conflict
app/internal/web/repository/api_repo/sensitive_word_repo::
app_internal_web_repository_api_repo_sensitive_word_repo_buildUniSensitiveImageForm
          (string app,string location,string content,
          map_string_app_internal_web_repository_api_repo_sensitive_word_repo_UniSensitiveAbilityStage
          abilityStage,string passthrough)

{
  undefined1 auVar1 [24];
  undefined8 *puVar2;
  string *psVar3;
  uint uVar4;
  any v;
  string sVar5;
  __string _Var6;
  multireturn___byte_error_ mVar7;
  string s;
  string s_00;
  string s_01;
  string s_02;
  string s_03;
  string s_04;
  string app_spill;
  string location_spill;
  string content_spill;
  map_string_app_internal_web_repository_api_repo_sensitive_word_repo_UniSensitiveAbilityStage
  abilityStage_spill;
  string passthrough_spill;
  undefined8 *local_28;
  undefined8 *local_20;
  undefined8 *local_18;
  runtime_hmap *local_10;
  
                    /* Unresolved local var: net/url.Values qs@[???]
                       Unresolved local var: []uint8 abilityStageJSON@[???]
                       Unresolved local var: error err@[???] */
  while (&local_28 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  v.data = abilityStage;
  v.tab = (interface____itab *)&map_string_sensitive_word_repo_UniSensitiveAbilityStage___Map_type;
  mVar7 = encoding/json::encoding_json_Marshal(v);
  if (mVar7.~r1.tab != (error_itab *)0x0) {
    auVar1._16_8_ = 0;
    auVar1._0_8_ = mVar7.~r1.tab;
    auVar1._8_8_ = mVar7.~r1.data;
    return (multireturn_net_url_Values_error__conflict)(auVar1 << 0x40);
  }
  local_10 = runtime::runtime_makemap_small();
  sVar5.len = 3;
  sVar5.str = "app";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,sVar5);
  uVar4 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar4) {
    local_18 = puVar2;
    _Var6 = runtime::runtime_growslice(psVar3,uVar4,puVar2[2],1,&string___String_type);
    uVar4 = _Var6.len;
    psVar3 = _Var6.array;
    local_18[2] = _Var6.cap;
    *local_18 = psVar3;
    puVar2 = local_18;
  }
  puVar2[1] = uVar4;
  psVar3[uVar4 - 1].len = app.len;
  psVar3[uVar4 - 1].str = (char *)app.str;
  s.len = 8;
  s.str = "location";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s);
  uVar4 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar4) {
    local_20 = puVar2;
    _Var6 = runtime::runtime_growslice(psVar3,uVar4,puVar2[2],1,&string___String_type);
    uVar4 = _Var6.len;
    psVar3 = _Var6.array;
    local_20[2] = _Var6.cap;
    *local_20 = psVar3;
    puVar2 = local_20;
  }
  puVar2[1] = uVar4;
  psVar3[uVar4 - 1].len = location.len;
  psVar3[uVar4 - 1].str = (char *)location.str;
  s_00.len = 7;
  s_00.str = "content";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_00);
  uVar4 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar4) {
    local_28 = puVar2;
    _Var6 = runtime::runtime_growslice(psVar3,uVar4,puVar2[2],1,&string___String_type);
    uVar4 = _Var6.len;
    psVar3 = _Var6.array;
    local_28[2] = _Var6.cap;
    *local_28 = psVar3;
    puVar2 = local_28;
  }
  puVar2[1] = uVar4;
  psVar3[uVar4 - 1].len = content.len;
  psVar3[uVar4 - 1].str = (char *)content.str;
  sVar5 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,mVar7.~r0.array,mVar7.~r0.len);
  s_01.len = 0xd;
  s_01.str = "ability_stage";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_01);
  uVar4 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar4) {
    _Var6 = runtime::runtime_growslice(psVar3,uVar4,puVar2[2],1,&string___String_type);
    uVar4 = _Var6.len;
    psVar3 = _Var6.array;
    puVar2[2] = _Var6.cap;
    *puVar2 = psVar3;
  }
  puVar2[1] = uVar4;
  psVar3[uVar4 - 1].len = sVar5.len;
  psVar3[uVar4 - 1].str = sVar5.str;
  s_02.len = 9;
  s_02.str = "l3_labels";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_02);
  uVar4 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar4) {
    _Var6 = runtime::runtime_growslice(psVar3,uVar4,puVar2[2],1,&string___String_type);
    uVar4 = _Var6.len;
    psVar3 = _Var6.array;
    puVar2[2] = _Var6.cap;
    *puVar2 = psVar3;
  }
  puVar2[1] = uVar4;
  psVar3[uVar4 - 1].len = 4;
  psVar3[uVar4 - 1].str = "true";
  s_03.len = 9;
  s_03.str = "hit_words";
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_03);
  uVar4 = puVar2[1] + 1;
  psVar3 = (string *)*puVar2;
  if ((uint)puVar2[2] < uVar4) {
    _Var6 = runtime::runtime_growslice(psVar3,uVar4,puVar2[2],1,&string___String_type);
    uVar4 = _Var6.len;
    psVar3 = _Var6.array;
    puVar2[2] = _Var6.cap;
    *puVar2 = psVar3;
  }
  puVar2[1] = uVar4;
  psVar3[uVar4 - 1].len = 4;
  psVar3[uVar4 - 1].str = "true";
  if (passthrough.len != 0) {
    s_04.len = 0xb;
    s_04.str = "passthrough";
    puVar2 = runtime::runtime_mapassign_faststr
                       (&net/url::net_url_Values___Map_type,(runtime_hmap *)local_10,s_04);
    uVar4 = puVar2[1] + 1;
    psVar3 = (string *)*puVar2;
    if ((uint)puVar2[2] < uVar4) {
      _Var6 = runtime::runtime_growslice(psVar3,uVar4,puVar2[2],1,&string___String_type);
      uVar4 = _Var6.len;
      psVar3 = _Var6.array;
      puVar2[2] = _Var6.cap;
      *puVar2 = psVar3;
    }
    puVar2[1] = uVar4;
    psVar3[uVar4 - 1].len = passthrough.len;
    psVar3[uVar4 - 1].str = (char *)passthrough.str;
  }
  return (multireturn_net_url_Values_error__conflict)ZEXT824(local_10);
}

