// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).getFreeEndpoint  (FUNC-0xd36e80, entry 0xd36e80)


/* WARNING: Removing unreachable block (ram,0x00d3714c) */
/* WARNING: Removing unreachable block (ram,0x00d370b4) */
/* WARNING: Removing unreachable block (ram,0x00d373d7) */
/* WARNING: Removing unreachable block (ram,0x00d372cc) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).getFreeEndpoint(app/internal/web/repository/api_repo/openai_model_repo.repo
   * r, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, string modelType, int maxToken,
   string ~r0, string ~r1, string ~r2)
   Golang function info: {@address 021c8878 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:288
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).getFreeEndpoint(8, struct? {8, 8},
   struct? {8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*repo) getFreeEndpoint(???) ???
   Golang method in type {@address 01076700 *openai_model_repo.repo} */

multireturn_string_string_string_
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo___repo__getFreeEndpoint
          (app_internal_web_repository_api_repo_openai_model_repo_repo *self)

{
  undefined1 auVar1 [24];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  string a1;
  string s;
  string ky;
  char cVar2;
  uint32 uVar3;
  int extraout_RAX;
  interface___ (*paiVar4) [1];
  undefined8 *puVar5;
  string *psVar6;
  unsafe_Pointer pvVar7;
  uint uVar8;
  void *in_RCX;
  int iVar9;
  undefined8 uVar10;
  int iVar11;
  runtime_itab *in_RBX;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ApiKeyBaseUrl *src;
  int in_RSI;
  undefined8 uVar12;
  char *in_RDI;
  byte bVar13;
  undefined1 *puVar14;
  runtime_mapextra *prVar15;
  any v;
  error eVar16;
  string sVar17;
  string val;
  __byte _Var18;
  multireturn___byte_error_ mVar19;
  multireturn_string_string_string_ mVar20;
  multireturn_string_string_string_ mVar21;
  any v_00;
  __interface___ args;
  __interface___ args_00;
  __interface___ args_01;
  string ky_00;
  string a0;
  multireturn_unsafe_Pointer_bool_ mVar22;
  app_internal_web_repository_api_repo_openai_model_repo_repo *self_spill;
  runtime_itab *prStack0000000000000010;
  void *pvStack0000000000000018;
  char *pcStack0000000000000020;
  int iStack0000000000000028;
  undefined1 auStack_d80 [128];
  undefined1 local_d00 [384];
  int local_b80;
  int local_b78;
  runtime_hmap *local_b70;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ApiKeyBaseUrl
  *local_b60;
  interface___ (*local_b58) [2];
  char *local_b50;
  interface___ (*local_b48) [1];
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ApiKeyBaseUrl
  *local_b40;
  undefined1 local_b38 [12];
  uint32 uStack_b2c;
  undefined8 *local_b28;
  runtime_mapextra *prStack_b20;
  undefined1 *local_b18;
  runtime_mapextra *prStack_b10;
  undefined1 local_b08 [12];
  uint32 uStack_afc;
  undefined1 *local_af8;
  runtime_mapextra *prStack_af0;
  undefined1 *local_ae8;
  runtime_mapextra *prStack_ae0;
  runtime_hiter local_ad8;
  undefined1 local_a78 [16];
  undefined8 local_a68;
  int local_a60;
  undefined8 local_a18;
  int local_a10;
  undefined8 local_a08;
  int local_a00;
  string local_9a8;
  undefined1 local_998 [24];
  undefined8 local_980;
  int local_978;
  uint local_970;
  undefined1 local_958 [48];
  undefined1 local_928 [272];
  undefined1 local_818 [24];
  runtime_hmap *local_800;
  undefined1 local_618 [512];
  undefined8 local_418 [130];
  
  puVar14 = (undefined1 *)0x0;
  prVar15 = (runtime_mapextra *)0x0;
                    /* Unresolved local var: map[string]struct_{_ApiUrl_string_"json:\"api_url\""_}
                       rateLimitCfg@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ApiKeyBaseUrl
                       * &apiKeyBaseUrl@[???]
                       Unresolved local var:
                       map[string]app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ApiKeyBaseUrl
                       apiKeyBaseUrlMap@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ApiKeyBaseUrl
                       random@[???] */
  bVar13 = 0;
  pvStack0000000000000018 = in_RCX;
  prStack0000000000000010 = in_RBX;
  iStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
  while (local_d00 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  local_b08._0_8_ = puVar14;
  unique0x100009af = prVar15;
  local_af8 = puVar14;
  prStack_af0 = prVar15;
  local_ae8 = puVar14;
  prStack_ae0 = prVar15;
  runtime::runtime_duffzero_0047434b(local_958);
  local_af8 = local_928;
  uVar3 = runtime::runtime_fastrand();
  uStack_afc = uVar3;
  runtime::runtime_duffzero_004742f8(local_618);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_618,auStack_d80);
  runtime::runtime_duffcopy_00474580(local_818,local_618);
  if (extraout_RAX == 0) {
                    /* Unresolved local var: map[string][]app/configs.OpenaiResourceCfg
                       callPer@[???]
                       Unresolved local var: error err2@[???]
                       Unresolved local var: []app/configs.OpenaiResourceCfg valRst@[???]
                       Unresolved local var: []uint8 tmp@[???] */
    local_b70 = local_800;
    sVar17.len = iStack0000000000000028;
    sVar17.str = pcStack0000000000000020;
                    /* Unresolved local var: bool ok@[???]
                       Unresolved local var: []app/configs.OpenaiResourceCfg val@[???] */
    mVar22 = runtime::runtime_mapaccess2_faststr
                       (&map_string___configs_OpenaiResourceCfg___Map_type,local_800,sVar17);
    puVar5 = mVar22.~r0;
    if (mVar22.~r1 == false) {
      ky_00.len = 7;
      ky_00.str = "default";
      puVar5 = runtime::runtime_mapaccess1_faststr
                         (&map_string___configs_OpenaiResourceCfg___Map_type,local_b70,ky_00);
      uVar10 = *puVar5;
      uVar12 = puVar5[1];
      iVar11 = puVar5[2];
    }
    else {
      uVar10 = *puVar5;
      uVar12 = puVar5[1];
      iVar11 = puVar5[2];
    }
    _Var18.len = uVar12;
    _Var18.array = (uint8 *)uVar10;
    _Var18.cap = iVar11;
    pvVar7 = runtime::runtime_convTslice(_Var18);
    v.data = pvVar7;
    v.tab = (interface____itab *)&app/configs::__app_configs_OpenaiResourceCfg___Slice_type;
    mVar19 = encoding/json::encoding_json_Marshal(v);
    if (mVar19.~r1.tab == (error_itab *)0x0) {
      sVar17 = runtime::runtime_slicebytetostring
                         ((runtime_tmpBuf *)0x0,mVar19.~r0.array,mVar19.~r0.len);
      local_b78 = sVar17.len;
      local_b50 = sVar17.str;
      s.len = iStack0000000000000028;
      s.str = pcStack0000000000000020;
      puVar5 = runtime::runtime_mapassign_faststr
                         (&map_string_struct___ApiUrl_string__json___api_url________Map_type,
                          (runtime_hmap *)local_b08,s);
      puVar5[1] = local_b78;
      *puVar5 = local_b50;
    }
    else {
      local_b48 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
      a1.len = iStack0000000000000028;
      a1.str = pcStack0000000000000020;
      a0.len = 0x27;
      a0.str = "model openai resource config read fail:";
      sVar17 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,a1);
      pvVar7 = runtime::runtime_convTstring(sVar17);
      (*local_b48)[0].tab = (interface____itab *)&string___String_type;
      (*local_b48)[0].data = pvVar7;
      c_00.data = pvStack0000000000000018;
      c_00.tab = prStack0000000000000010;
      args_00.len = 1;
      args_00.array = (interface___ *)local_b48;
      args_00.cap = 1;
      app/internal/pkg/log::app_internal_pkg_log_Error(c_00,args_00);
    }
  }
  else {
    paiVar4 = runtime::runtime_newobject(&_1_interface______Array_type.Type);
    (*paiVar4)[0].tab = (interface____itab *)&string___String_type;
    (*paiVar4)[0].data = &gostr_model_openai_resource_config_rea;
    c.data = pvStack0000000000000018;
    c.tab = prStack0000000000000010;
    args.len = 1;
    args.array = (interface___ *)paiVar4;
    args.cap = 1;
    app/internal/pkg/log::app_internal_pkg_log_Error(c,args);
  }
  local_b40 = runtime::runtime_newobject
                        (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                          ::
                          __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ApiKeyBaseUrl___Slice_type
                          .Type);
  local_b40->array =
       (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ApiKeyBaseUrl *)
       &runtime_zerobase;
  ky.len = iStack0000000000000028;
  ky.str = pcStack0000000000000020;
  psVar6 = runtime::runtime_mapaccess1_faststr
                     (&map_string_struct___ApiUrl_string__json___api_url________Map_type,
                      (runtime_hmap *)local_b08,ky);
  _Var18 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*psVar6);
  v_00.data = local_b40;
  v_00.tab = (interface____itab *)
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              ___app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_ApiKeyBaseUrl___Pointer_type
  ;
  eVar16 = encoding/json::encoding_json_Unmarshal(_Var18,v_00);
  if (eVar16.tab != (error_itab *)0x0) {
    sVar17 = (*(eVar16.tab)->Error)(eVar16.data);
    local_b78 = sVar17.len;
    local_b50 = sVar17.str;
    local_b58 = runtime::runtime_newobject(&_2_interface______Array_type.Type);
    (*local_b58)[0].tab = (interface____itab *)&string___String_type;
    (*local_b58)[0].data = &gostr_unmarshal_api_key_base_url_err;
    val.len = local_b78;
    val.str = local_b50;
    pvVar7 = runtime::runtime_convTstring(val);
    (*local_b58)[1].tab = (interface____itab *)&string___String_type;
    (*local_b58)[1].data = pvVar7;
    c_01.data = pvStack0000000000000018;
    c_01.tab = prStack0000000000000010;
    args_01.len = 2;
    args_01.array = (interface___ *)local_b58;
    args_01.cap = 2;
    app/internal/pkg/log::app_internal_pkg_log_Error(c_01,args_01);
    auVar1 = ZEXT824(0);
    mVar20.~r1.len = 0;
    mVar20.~r2.str = (uint8 *)0x0;
    mVar20.~r0.str = (uint8 *)auVar1._0_8_;
    mVar20.~r0.len = auVar1._8_8_;
    mVar20.~r1.str = (uint8 *)auVar1._16_8_;
    mVar20.~r2.len = 0;
    return mVar20;
  }
  puVar5 = local_418;
  for (iVar9 = 0x82; iVar9 != 0; iVar9 = iVar9 + -1) {
    *puVar5 = 0;
    puVar5 = puVar5 + (uint)bVar13 * -2 + 1;
  }
  local_b28 = local_418;
  local_b38._0_8_ = puVar14;
  unique0x10000987 = prVar15;
  prStack_b20 = prVar15;
  local_b18 = puVar14;
  prStack_b10 = prVar15;
  uVar3 = runtime::runtime_fastrand();
  uStack_b2c = uVar3;
  runtime::runtime_duffzero_00474386(&local_9a8);
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ApiKeyBaseUrl
                       val@[???] */
  src = local_b40->array;
  iVar11 = local_b40->len;
  local_b78 = iVar11;
  for (iVar9 = 0; iVar9 < iVar11; iVar9 = iVar9 + 1) {
    runtime::runtime_duffcopy_004746de(&local_a08,src);
    if (local_a00 == 6) {
      local_b80 = iVar9;
      local_b60 = src;
      cVar2 = runtime::runtime_memequal(&DAT_010f2da6,local_a08,6);
      if (cVar2 == '\0') {
        iVar9 = local_b80;
        iVar11 = local_b78;
        src = local_b60;
      }
      else {
        pvVar7 = runtime::runtime_mapassign_faststr
                           (&map_string_openai_model_entity_ApiKeyBaseUrl___Map_type,
                            (runtime_hmap *)local_b38,local_9a8);
        runtime::runtime_duffcopy_004746de(pvVar7,&local_a08);
        iVar9 = local_b80;
        iVar11 = local_b78;
        src = local_b60;
      }
    }
    src = src + 1;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ApiKeyBaseUrl
                       val@[???] */
  runtime::runtime_duffzero_0047438b(&local_af8);
  runtime::runtime_mapiterinit
            (&map_string_openai_model_entity_ApiKeyBaseUrl___Map_type,(runtime_hmap *)local_b38,
             &local_ad8);
  if (local_ad8.key != (unsafe_Pointer)0x0) {
    runtime::runtime_duffcopy_004746de(local_a78,local_ad8.elem);
    if (local_a60 == 0) {
      local_a68 = local_a18;
      local_a60 = local_a10;
    }
    runtime::runtime_duffcopy_004746de(local_998,local_a78);
  }
  uVar8 = math/rand::math_rand_Intn(2);
  if (local_970 <= uVar8) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  mVar21.~r2.str = (uint8 *)*(undefined8 *)(local_978 + uVar8 * 0x10);
  mVar21.~r1.len = local_980;
  mVar21.~r2.len = *(undefined8 *)(local_978 + 8 + uVar8 * 0x10);
  mVar21.~r0.str = (uint8 *)local_998._0_8_;
  mVar21.~r0.len = local_998._8_8_;
  mVar21.~r1.str = (uint8 *)local_998._16_8_;
  return mVar21;
}

