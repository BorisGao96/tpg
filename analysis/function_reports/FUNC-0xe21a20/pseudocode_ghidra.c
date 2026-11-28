// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew.func1  (FUNC-0xe21a20, entry 0xe21a20)


/* WARNING: Removing unreachable block (ram,0x00e22309) */
/* WARNING: Removing unreachable block (ram,0x00e225d0) */
/* WARNING: Removing unreachable block (ram,0x00e22810) */
/* WARNING: Removing unreachable block (ram,0x00e22e70) */
/* WARNING: Removing unreachable block (ram,0x00e23106) */
/* WARNING: Removing unreachable block (ram,0x00e23237) */
/* WARNING: Removing unreachable block (ram,0x00e21f2c) */
/* WARNING: Removing unreachable block (ram,0x00e21c8f) */
/* WARNING: Removing unreachable block (ram,0x00e21c0c) */
/* WARNING: Removing unreachable block (ram,0x00e234f3) */
/* WARNING: Removing unreachable block (ram,0x00e21faf) */
/* WARNING: Removing unreachable block (ram,0x00e23374) */
/* WARNING: Removing unreachable block (ram,0x00e23182) */
/* WARNING: Removing unreachable block (ram,0x00e23070) */
/* WARNING: Removing unreachable block (ram,0x00e22c55) */
/* WARNING: Removing unreachable block (ram,0x00e22a30) */
/* WARNING: Removing unreachable block (ram,0x00e22382) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew.func1(int i)
   Golang function info: {@address 021e9940 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:3935
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).processSensitiveQuestionNew.func1(8) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__processSensitiveQuestionNew_func1
               (struct___F_uintptr__X0__sync_WaitGroup__X1_core_Context__X2__string__X3__chat_service_service__X4__bool__X5__bool__X6_int__X7_int__X8_int__X9___string__X10___string__X11___chat_service_SensitiveRst__
                *_context)

{
  runtime_hmap *prVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar2;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar3;
  string sVar4;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar5;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar6;
  string sVar7;
  string sVar8;
  interface___ iVar9;
  string sVar10;
  __string _Var11;
  uint uVar12;
  app_internal_web_service_chat_service_SensitiveRst *paVar13;
  bool bVar14;
  uint in_RAX;
  undefined8 *puVar15;
  int extraout_RAX;
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_ *pmVar16
  ;
  int iVar17;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
  *pmVar18;
  unsafe_Pointer pvVar19;
  int extraout_RCX;
  int extraout_RCX_00;
  int iVar20;
  unsafe_Pointer extraout_RBX;
  unsafe_Pointer extraout_RBX_00;
  char cVar21;
  char cVar22;
  undefined8 uVar23;
  undefined8 uVar24;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  string sVar25;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string sVar26;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_01;
  undefined1 auVar27 [16];
  multireturn_map_string_map_string_string_error_int_ mVar28;
  string sep;
  string sep_00;
  string sep_01;
  string sep_02;
  string sep_03;
  string sep_04;
  string sep_05;
  string sep_06;
  string sep_07;
  string sep_08;
  string sep_09;
  string sep_10;
  string s;
  string ky;
  string ky_00;
  string s_00;
  string s_01;
  string ky_01;
  string ky_02;
  multireturn_unsafe_Pointer_bool_ mVar29;
  uint uStack0000000000000008;
  undefined1 auStackY_f48 [128];
  char *in_stack_fffffffffffff138;
  unsafe_Pointer in_stack_fffffffffffff140;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_stack_fffffffffffff148;
  unsafe_Pointer in_stack_fffffffffffff150;
  string in_stack_fffffffffffff158;
  int in_stack_fffffffffffff168;
  string in_stack_fffffffffffff170;
  undefined1 local_e48 [390];
  undefined1 local_cc2;
  undefined1 local_cc1;
  int local_cc0;
  int local_cb8;
  undefined8 local_cb0;
  int local_ca8;
  int local_ca0;
  uint local_c98;
  uint local_c90;
  uint local_c88;
  multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_
  *local_c78;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_c70;
  int local_c68;
  int local_c60;
  runtime_hmap *local_c58;
  string (*local_c50) [2];
  app_internal_web_service_chat_service_SensitiveRst *local_c48;
  app_internal_web_service_chat_service_service *local_c40;
  runtime_hmap *local_c38;
  string *local_c30;
  string *local_c28;
  runtime_hmap *local_c20;
  runtime_hmap *local_c10;
  map_string_sensitive_word_repo_UniSensitiveAbilityStage local_c08;
  runtime_hmap *local_c00;
  undefined8 local_bf8;
  char *local_bb8;
  uint8 *local_bb0;
  string (*local_ba0) [1];
  string (*local_b98) [1];
  string (*local_b90) [1];
  string (*local_b88) [1];
  string (*local_b80) [2];
  string *local_b78;
  bool *local_b70;
  bool *local_b68;
  code *local_b60;
  sync_WaitGroup *psStack_b58;
  runtime_hiter local_b50;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_af0;
  undefined1 local_ae8 [72];
  char *local_aa0;
  int local_a98;
  bool local_a90;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_a68;
  undefined8 auStack_a60 [16];
  undefined1 local_9e0 [40];
  undefined8 local_9b8;
  undefined8 uStack_9b0;
  undefined8 local_9a0;
  undefined8 local_998;
  char *local_980;
  int local_978;
  string local_970;
  int *local_960;
  int local_958;
  undefined8 local_950;
  undefined8 local_948;
  undefined8 local_940;
  undefined8 local_938;
  undefined1 local_930 [40];
  undefined8 local_908;
  undefined8 uStack_900;
  undefined8 local_8f0;
  undefined8 local_8e8;
  char *local_8d0;
  int local_8c8;
  string local_8c0;
  int *local_8b0;
  int local_8a8;
  undefined8 local_8a0;
  undefined8 local_898;
  undefined8 local_890;
  undefined8 local_888;
  undefined1 local_880 [40];
  undefined8 local_858;
  undefined8 uStack_850;
  undefined8 local_840;
  undefined8 local_838;
  undefined8 local_830;
  undefined8 local_828;
  char *local_820;
  int local_818;
  string local_810;
  int *local_800;
  int local_7f8;
  undefined8 local_7f0;
  undefined8 local_7e8;
  undefined8 local_7e0;
  undefined8 local_7d8;
  undefined1 local_7d0 [40];
  undefined8 local_7a8;
  undefined8 uStack_7a0;
  undefined8 local_790;
  undefined8 local_788;
  char *local_770;
  int local_768;
  string local_760;
  int *local_750;
  int local_748;
  undefined8 local_740;
  undefined8 local_738;
  undefined8 local_730;
  undefined8 local_728;
  undefined1 local_720 [40];
  undefined8 local_6f8;
  undefined8 uStack_6f0;
  undefined8 local_6e0;
  undefined8 local_6d8;
  char *local_6c0;
  int local_6b8;
  string local_6b0;
  int *local_6a0;
  int local_698;
  undefined8 local_690;
  undefined8 local_688;
  undefined8 local_680;
  undefined8 local_678;
  undefined1 local_670 [24];
  uint8 *local_658;
  int local_650;
  undefined8 local_648;
  undefined8 uStack_640;
  undefined8 local_630;
  undefined8 local_628;
  char *local_610;
  int local_608;
  string local_600;
  int *local_5f0;
  int local_5e8;
  undefined8 local_5e0;
  undefined8 local_5d8;
  undefined8 local_5d0;
  undefined8 local_5c8;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_5c0;
  undefined8 auStack_5b8 [6];
  undefined8 local_588;
  undefined8 local_580;
  int *local_558;
  int local_550;
  undefined8 local_548;
  __string local_540;
  __string local_528;
  undefined8 local_510;
  undefined8 local_508;
  undefined8 local_500;
  undefined8 local_4f8;
  undefined8 local_4f0;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_4e8;
  undefined8 auStack_4e0 [26];
  undefined1 local_410 [352];
  runtime_hmap *local_2b0;
  runtime_hmap *local_2a8;
  char *local_280;
  int local_278;
  undefined1 local_210 [512];
  code **local_10;
  
  uVar23 = 0;
  uVar24 = 0;
  uStack0000000000000008 = in_RAX;
                    /* Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: string * &safetyReplyMode@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: bool * &safeReplyEnabled@[???]
                       Unresolved local var: bool * &isSafetyReplyModelAdrNull@[???]
                       Unresolved local var: int textNum@[???]
                       Unresolved local var: int splitIdx@[???]
                       Unresolved local var: int splitIdxImg@[???]
                       Unresolved local var:
                       map[string]app/internal/web/repository/api_repo/sensitive_word_repo.UniSensitiveAbilityStage
                       imageAbilityStage@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: bool isHistory@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: []string questionAllArr@[???]
                       Unresolved local var: []string imgUrlArr@[???]
                       Unresolved local var: []app/internal/web/service/chat_service.SensitiveRst.5
                       sensitiveRst@[???]
                       Unresolved local var: []string textAbilityList@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/sensitive_word_repo.UniResult
                       result@[???] */
  while (local_e48 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  psStack_b58 = _context->X0;
  local_c48 = (_context->X11).array;
  local_c98 = (_context->X11).len;
  local_c70 = (_context->X1).tab;
  local_c08 = (_context->X1).data;
  local_b78 = _context->X2;
  local_c40 = _context->X3;
  local_cc0 = _context->X6;
  local_c30 = (_context->X9).array;
  local_c90 = (_context->X9).len;
  local_c28 = (_context->X10).array;
  local_c88 = (_context->X10).len;
  local_b70 = _context->X4;
  local_b68 = _context->X5;
  local_ca0 = _context->X7;
  local_ca8 = _context->X8;
  local_b60 = app_internal_web_service_chat_service___service__processSensitiveQuestionNew_func1_1;
  local_10 = &local_b60;
  local_cc1 = 1;
  time::time_Sleep(uStack0000000000000008 * 20000000);
  local_b80 = runtime::runtime_newobject(&_2_string___Array_type.Type);
  (*local_b80)[0].len = 5;
  (*local_b80)[0].str =
       "SW-01user_input<<varinfercleancolortokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
  ;
  (*local_b80)[1].len = 6;
  (*local_b80)[1].str = &DAT_010f2944;
  local_c20 = (runtime_hmap *)runtime::runtime_makemap_small();
  local_b88 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_b88)[0].len = 6;
  (*local_b88)[0].str = &DAT_010f294a;
  sVar26.len = 5;
  sVar26.str = "image";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_sensitive_word_repo_UniSensitiveAbilityStage___Map_type,local_c20
                       ,sVar26);
  puVar15[1] = 1;
  puVar15[2] = 1;
  *puVar15 = local_b88;
  local_b90 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_b90)[0].len = 5;
  (*local_b90)[0].str =
       "SW-01user_input<<varinfercleancolortokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
  ;
  s.len = 3;
  s.str = "ocr";
  puVar15 = runtime::runtime_mapassign_faststr
                      (&map_string_sensitive_word_repo_UniSensitiveAbilityStage___Map_type,local_c20
                       ,s);
  puVar15[1] = 1;
  puVar15[2] = 1;
  *puVar15 = local_b90;
  c.data = local_c08;
  c.tab = (runtime_itab *)local_c70;
  bVar14 = app/internal/pkg/intid::app_internal_pkg_intid_IsPrivateBool(c);
  if (!bVar14) goto LAB_00e21ff0;
                    /* Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
  runtime::runtime_duffzero_004742f8(local_210);
  app/internal/pkg/config::app_internal_pkg_config_GetCnf();
  runtime::runtime_duffcopy_00474580(local_210,auStackY_f48 + 0x80);
  runtime::runtime_duffcopy_00474580(local_410,local_210);
  if (extraout_RAX != 0) goto LAB_00e21ff0;
  ky.len = 5;
  ky.str = "input";
                    /* Unresolved local var: []string abilityList@[???]
                       Unresolved local var: bool ok@[???] */
  mVar29 = runtime::runtime_mapaccess2_faststr(&map_string___string___Map_type,local_2b0,ky);
  puVar15 = mVar29.~r0;
  if ((mVar29.~r1 == false) || (local_cb8 = puVar15[1], local_cb8 == 0)) {
    local_c50 = runtime::runtime_newobject(&_2_string___Array_type.Type);
    (*local_c50)[0].len = 5;
    (*local_c50)[0].str =
         "SW-01user_input<<varinfercleancolortokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
    ;
    (*local_c50)[1].len = 6;
    (*local_c50)[1].str = &DAT_010f2944;
    local_cb0 = 2;
    local_cb8 = 2;
  }
  else {
    local_c50 = (string (*) [2])*puVar15;
    local_cb0 = puVar15[2];
                    /* Unresolved local var: map[string]map[string]string dependency@[???]
                       Unresolved local var: error err2@[???]
                       Unresolved local var: error err3@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.KeyInfoResponse
                       admKeyInfo@[???] */
  }
  ky_00.len = 0xb;
  ky_00.str = "input_image";
                    /* Unresolved local var: map[string]app/configs.UniSensitiveAbilityStage
                       abilityStage@[???]
                       Unresolved local var: bool ok@[???] */
  mVar29 = runtime::runtime_mapaccess2_faststr
                     (&map_string_map_string_configs_UniSensitiveAbilityStage___Map_type,local_2a8,
                      ky_00);
  if (mVar29.~r1 == false) {
LAB_00e21eb4:
    local_c58 = (runtime_hmap *)runtime::runtime_makemap_small();
    local_b98 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_b98)[0].len = 6;
    (*local_b98)[0].str = &DAT_010f294a;
    s_00.len = 5;
    s_00.str = "image";
    puVar15 = runtime::runtime_mapassign_faststr
                        (&map_string_sensitive_word_repo_UniSensitiveAbilityStage___Map_type,
                         local_c58,s_00);
    puVar15[1] = 1;
    puVar15[2] = 1;
    *puVar15 = local_b98;
    local_ba0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_ba0)[0].len = 5;
    (*local_ba0)[0].str =
         "SW-01user_input<<varinfercleancolortokenBLOCKGrouppath\tuser-apikbproxy&sid=ECDSATRACEKey \"fd@%dAllow:8080/{2,}&#43;&#10;&#11;&#12;&#13;&#32;&#61;&#96;data-attr(\"\'<=`\t\n\f\r styletitleclassismapmediascopeshapesizesstartwidthxmlnsthrow/heapmutexType(eventredisInts:Ptrs:fcntlsse41sse42ssse3SHA-1P-224P-256P-384P-521 (at no IPClassframetype.%s-%salukubarlabciavbiskeboontcornugallojauerkkcorkscorlipawnedisnjivanulikosojspeanoputerrigikrozajrumgrsolbasotavuccor \t\n\f\rfree"
    ;
    s_01.len = 3;
    s_01.str = "ocr";
    puVar15 = runtime::runtime_mapassign_faststr
                        (&map_string_sensitive_word_repo_UniSensitiveAbilityStage___Map_type,
                         local_c58,s_01);
    puVar15[1] = 1;
    puVar15[2] = 1;
    *puVar15 = local_ba0;
    local_c20 = local_c58;
  }
  else {
    prVar1 = *(runtime_hmap **)mVar29.~r0;
    if (prVar1 == (runtime_hmap *)0x0) {
      iVar17 = 0;
    }
    else {
      iVar17 = prVar1->count;
    }
    if (iVar17 < 1) goto LAB_00e21eb4;
                    /* Unresolved local var:
                       map[string]app/internal/web/repository/api_repo/sensitive_word_repo.UniSensitiveAbilityStage
                       rst@[???]
                       Unresolved local var: string name@[???] */
    if (prVar1 == (runtime_hmap *)0x0) {
      iVar20 = 0;
    }
    else {
      iVar20 = prVar1->count;
    }
    local_c00 = prVar1;
    local_c38 = runtime::runtime_makemap
                          (&map_string_sensitive_word_repo_UniSensitiveAbilityStage___Map_type,
                           iVar20,(runtime_hmap *)0x0);
    runtime::runtime_duffzero_0047438b(&local_b70);
    runtime::runtime_mapiterinit
              (&map_string_configs_UniSensitiveAbilityStage___Map_type,local_c00,&local_b50);
    while (local_b50.key != (string *)0x0) {
      local_c60 = *(int *)((int)local_b50.elem + 8);
      local_c68 = *(undefined8 *)((int)local_b50.elem + 0x10);
      local_bf8 = *(undefined8 *)local_b50.elem;
      puVar15 = runtime::runtime_mapassign_faststr
                          (&map_string_sensitive_word_repo_UniSensitiveAbilityStage___Map_type,
                           local_c38,*(string *)local_b50.key);
      puVar15[1] = local_c60;
      puVar15[2] = local_c68;
      *puVar15 = local_bf8;
      runtime::runtime_mapiternext(&local_b50);
    }
    local_c20 = local_c38;
  }
  if (local_278 != 0) {
    local_b78->len = local_278;
    local_b78->str = local_280;
  }
  c_01.data = local_c08;
  c_01.tab = (runtime_itab *)local_c70;
  app/internal/pkg/intid::app_internal_pkg_intid_AisgApiKeyString(c_01);
  local_a68 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar23;
  auStack_a60[0] = uVar24;
  runtime::runtime_duffzero_00474382(auStack_a60);
  vVar5.data = in_stack_fffffffffffff140;
  vVar5.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)in_stack_fffffffffffff138;
  sVar10.len = (int)in_stack_fffffffffffff150;
  sVar10.str = (char *)in_stack_fffffffffffff148;
  pmVar18 = (*((local_c40->admManageApi).tab)->GetKeyInfo)
                      ((local_c40->admManageApi).data,local_c70,vVar5,sVar10);
  local_a68 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)in_stack_fffffffffffff138;
  runtime::runtime_duffcopy_004746d0(auStack_a60,auStackY_f48 + 0x88);
  local_af0 = local_a68;
  runtime::runtime_duffcopy_004746d0(local_ae8,auStack_a60);
  if ((pmVar18 ==
       (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_KeyInfoResponse_error_int_
        *)0x0) && (*local_b70 = local_a90, local_a98 != 0)) {
    local_b78->len = local_a98;
    local_b78->str = local_aa0;
  }
  vVar6.data = in_stack_fffffffffffff140;
  vVar6.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)in_stack_fffffffffffff138;
  mVar28 = (*((local_c40->admManageApi).tab)->GetModelRoute)((local_c40->admManageApi).data,vVar6);
  if (mVar28.~r1.tab == (error_itab *)0x0) {
    local_c10 = mVar28.~r0;
    auVar27 = (*(code *)v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type)
                        (v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.data,0,
                         v_src_corp_qihoo_net_soweb_go_lego_pkg_env_active.tab[1]._type,mVar28.~r2);
    local_c60 = auVar27._8_8_;
    local_bb0 = auVar27._0_8_;
    ky_01.len = 6;
    ky_01.str = "zhinao";
    puVar15 = runtime::runtime_mapaccess1_faststr
                        (&map_string_map_string_string___Map_type,local_c10,ky_01);
    ky_02.len = local_c60;
    ky_02.str = (char *)local_bb0;
    pvVar19 = runtime::runtime_mapaccess1_faststr
                        (&map_string_string___Map_type,(runtime_hmap *)*puVar15,ky_02);
    if (*(int *)((int)pvVar19 + 8) == 0) {
      *local_b68 = true;
    }
  }
LAB_00e21ff0:
  prVar1 = local_c20;
  uVar12 = uStack0000000000000008;
  if ((int)uStack0000000000000008 < local_cc0) {
    local_cc2 = (int)uStack0000000000000008 < local_ca0;
  }
  else {
    local_cc2 = (int)(uStack0000000000000008 - local_cc0) < local_ca8;
  }
  cVar22 = SBORROW8(uStack0000000000000008,local_cc0);
  cVar21 = (int)(uStack0000000000000008 - local_cc0) < 0;
  iVar20 = local_cc0;
  local_5c0 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar23;
  auStack_5b8[0] = uVar24;
  runtime::runtime_duffzero_00474362(&local_5e8);
  local_4e8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)uVar23;
  auStack_4e0[0] = uVar24;
  if (cVar22 == cVar21) {
    runtime::runtime_duffzero_00474362(&local_510);
    if (local_c88 <= uVar12 - iVar20) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(uVar12 - iVar20,prVar1);
    }
    vVar3.data = in_stack_fffffffffffff140;
    vVar3.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                in_stack_fffffffffffff138;
    sVar8.len = (int)in_stack_fffffffffffff150;
    sVar8.str = (char *)in_stack_fffffffffffff148;
    pmVar16 = (*((local_c40->sensitiveWord).tab)->UniSensitiveImage)
                        ((local_c40->sensitiveWord).data,local_c70,vVar3,sVar8,local_c08,
                         in_stack_fffffffffffff158);
    local_4e8 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)
                in_stack_fffffffffffff138;
    runtime::runtime_duffcopy_0047468a(auStack_4e0,auStackY_f48 + 0x88);
    local_5c0 = local_4e8;
    runtime::runtime_duffcopy_0047468a(auStack_5b8,auStack_4e0);
    iVar20 = extraout_RCX_00;
    pvVar19 = extraout_RBX_00;
  }
  else {
    runtime::runtime_duffzero_00474362(&local_510);
    if (local_c90 <= uVar12) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(uVar12,prVar1,local_c90);
    }
    in_stack_fffffffffffff138 = "tpg_api_1";
    in_stack_fffffffffffff140 = (unsafe_Pointer)0x9;
    vVar2.data = (unsafe_Pointer)0x9;
    vVar2.tab = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)"tpg_api_1";
    sVar7.len = (int)in_stack_fffffffffffff150;
    sVar7.str = (char *)in_stack_fffffffffffff148;
    _Var11.cap = in_stack_fffffffffffff168;
    _Var11.array = (string *)in_stack_fffffffffffff158.str;
    _Var11.len = in_stack_fffffffffffff158.len;
    pmVar16 = (*((local_c40->sensitiveWord).tab)->UniSensitive)
                        ((local_c40->sensitiveWord).data,local_c70,vVar2,sVar7,_Var11,
                         in_stack_fffffffffffff170);
    local_4e8 = in_stack_fffffffffffff148;
    runtime::runtime_duffcopy_0047468a(auStack_4e0,auStackY_f48 + 0x98);
    local_5c0 = local_4e8;
    runtime::runtime_duffcopy_0047468a(auStack_5b8,auStack_4e0);
    iVar20 = extraout_RCX;
    pvVar19 = extraout_RBX;
  }
  paVar13 = local_c48;
  local_c78 = pmVar16;
  if (pmVar16 !=
      (multireturn_app_internal_web_repository_api_repo_sensitive_word_repo_UniResult_error_int_ *)
      0x0) {
    if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex(uStack0000000000000008);
    }
    runtime::runtime_duffzero_0047436f
              (&local_c48[uStack0000000000000008 - 1].SensitiveEvidences.len);
    paVar13[uStack0000000000000008].Err.tab = (error_itab *)pmVar16;
    paVar13[uStack0000000000000008].Err.data = pvVar19;
    paVar13[uStack0000000000000008].ErrCode = iVar20;
    local_cc1 = 0;
    (**local_10)();
    return;
  }
  if (local_550 == 6) {
    if (((sdword)*local_558 == 0x454a4552) && (*(short *)((int)local_558 + 4) == 0x5443)) {
      sVar25 = app/internal/web/repository/api_repo/sensitive_word_repo::
               app_internal_web_repository_api_repo_sensitive_word_repo_GetRandomSensitiveAnswerReply
                         ();
      local_c60 = sVar25.len;
      local_bb0 = sVar25.str;
      sep.len = 1;
      sep.str = "|";
      sVar26 = strings::strings_Join(local_540,sep);
      local_c68 = sVar26.len;
      local_bb8 = sVar26.str;
      sep_00.len = 1;
      sep_00.str = "|";
      sVar26 = strings::strings_Join(local_528,sep_00);
      runtime::runtime_duffcopy_004746a6(local_670,&DAT_01b0b820);
      local_670[0] = local_cc2;
      local_658 = local_bb0;
      local_650 = local_c60;
      local_630 = local_588;
      local_628 = local_580;
      local_610 = local_bb8;
      local_608 = local_c68;
      local_5f0 = local_558;
      local_5e8 = local_550;
      local_5e0 = local_548;
      local_5d8 = local_500;
      local_5d0 = local_4f8;
      local_5c8 = local_4f0;
      local_648 = uVar23;
      uStack_640 = uVar24;
      local_600 = sVar26;
      if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex();
      }
      runtime::runtime_duffcopy_004746a6(local_c48 + uStack0000000000000008,local_670);
      local_cc1 = 0;
      (**local_10)();
      return;
    }
    if (((sdword)*local_558 == 0x49564552) && (*(short *)((int)local_558 + 4) == 0x5745)) {
      c_00.data = local_c08;
      c_00.tab = (runtime_itab *)local_c70;
      iVar17 = app/internal/pkg/intid::app_internal_pkg_intid_PromptTokensInt(c_00);
      if (30999 < iVar17) {
        sVar4.len = (int)in_stack_fffffffffffff140;
        sVar4.str = in_stack_fffffffffffff138;
        iVar9.data = in_stack_fffffffffffff150;
        iVar9.tab = (interface____itab *)in_stack_fffffffffffff148;
        (*local_c70->Set)(local_c08,sVar4,iVar9);
        sep_03.len = 1;
        sep_03.str = "|";
        sVar26 = strings::strings_Join(local_540,sep_03);
        local_c60 = sVar26.len;
        local_bb0 = (uint8 *)sVar26.str;
        sep_04.len = 1;
        sep_04.str = "|";
        sVar26 = strings::strings_Join(local_528,sep_04);
        runtime::runtime_duffcopy_004746a6(local_7d0,&DAT_01b0b980);
        local_7d0[0] = local_cc2;
        local_790 = local_588;
        local_788 = local_580;
        local_770 = (char *)local_bb0;
        local_768 = local_c60;
        local_750 = local_558;
        local_748 = local_550;
        local_740 = local_548;
        local_738 = local_500;
        local_730 = local_4f8;
        local_728 = local_4f0;
        local_7a8 = uVar23;
        uStack_7a0 = uVar24;
        local_760 = sVar26;
        if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
          runtime::runtime_panicIndex();
        }
        runtime::runtime_duffcopy_004746a6(local_c48 + uStack0000000000000008,local_7d0);
        local_cc1 = 0;
        (**local_10)();
        return;
      }
      sep_01.len = 1;
      sep_01.str = "|";
      sVar26 = strings::strings_Join(local_540,sep_01);
      local_c60 = sVar26.len;
      local_bb0 = (uint8 *)sVar26.str;
      sep_02.len = 1;
      sep_02.str = "|";
      sVar26 = strings::strings_Join(local_528,sep_02);
      runtime::runtime_duffcopy_004746a6(local_720,&DAT_01b0b8d0);
      local_720[0] = local_cc2;
      local_6e0 = local_588;
      local_6d8 = local_580;
      local_6c0 = (char *)local_bb0;
      local_6b8 = local_c60;
      local_6a0 = local_558;
      local_698 = local_550;
      local_690 = local_548;
      local_688 = local_500;
      local_680 = local_4f8;
      local_678 = local_4f0;
      local_6f8 = uVar23;
      uStack_6f0 = uVar24;
      local_6b0 = sVar26;
      if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
        runtime::runtime_panicIndex();
      }
      runtime::runtime_duffcopy_004746a6(local_c48 + uStack0000000000000008,local_720);
      local_cc1 = 0;
      (**local_10)();
      return;
    }
  }
  if ((local_550 == 8) && (*local_558 == 0x4b53414d41544144)) {
    sep_05.len = 1;
    sep_05.str = "|";
    sVar26 = strings::strings_Join(local_540,sep_05);
    local_c60 = sVar26.len;
    local_bb0 = (uint8 *)sVar26.str;
    sep_06.len = 1;
    sep_06.str = "|";
    sVar26 = strings::strings_Join(local_528,sep_06);
    runtime::runtime_duffcopy_004746a6(local_880,&DAT_01b0ba30);
    local_880[0] = local_cc2;
    local_840 = local_588;
    local_838 = local_580;
    local_830 = local_510;
    local_828 = local_508;
    local_820 = (char *)local_bb0;
    local_818 = local_c60;
    local_800 = local_558;
    local_7f8 = local_550;
    local_7f0 = local_548;
    local_7e8 = local_500;
    local_7e0 = local_4f8;
    local_7d8 = local_4f0;
    local_858 = uVar23;
    uStack_850 = uVar24;
    local_810 = sVar26;
    if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    runtime::runtime_duffcopy_004746a6(local_c48 + uStack0000000000000008,local_880);
    local_cc1 = 0;
    (**local_10)();
    return;
  }
  if ((((local_550 == 7) && ((sdword)*local_558 == 0x4553424f)) &&
      (*(short *)((int)local_558 + 4) == 0x5652)) && (*(char *)((int)local_558 + 6) == 'E')) {
    sep_07.len = 1;
    sep_07.str = "|";
    sVar26 = strings::strings_Join(local_540,sep_07);
    local_c60 = sVar26.len;
    local_bb0 = (uint8 *)sVar26.str;
    sep_08.len = 1;
    sep_08.str = "|";
    sVar26 = strings::strings_Join(local_528,sep_08);
    runtime::runtime_duffcopy_004746a6(local_930,&DAT_01b0bae0);
    local_930[0] = local_cc2;
    local_8f0 = local_588;
    local_8e8 = local_580;
    local_8d0 = (char *)local_bb0;
    local_8c8 = local_c60;
    local_8b0 = local_558;
    local_8a8 = local_550;
    local_8a0 = local_548;
    local_898 = local_500;
    local_890 = local_4f8;
    local_888 = local_4f0;
    local_908 = uVar23;
    uStack_900 = uVar24;
    local_8c0 = sVar26;
    if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    runtime::runtime_duffcopy_004746a6(local_c48 + uStack0000000000000008,local_930);
    local_cc1 = 0;
    (**local_10)();
    return;
  }
  if ((local_550 == 4) && ((sdword)*local_558 == 0x53534150)) {
    sep_09.len = 1;
    sep_09.str = "|";
    sVar26 = strings::strings_Join(local_540,sep_09);
    local_c60 = sVar26.len;
    local_bb0 = (uint8 *)sVar26.str;
    sep_10.len = 1;
    sep_10.str = "|";
    sVar26 = strings::strings_Join(local_528,sep_10);
    runtime::runtime_duffcopy_004746a6(local_9e0,&DAT_01b0b980);
    local_9e0[0] = local_cc2;
    local_9a0 = local_588;
    local_998 = local_580;
    local_980 = (char *)local_bb0;
    local_978 = local_c60;
    local_960 = local_558;
    local_958 = local_550;
    local_950 = local_548;
    local_948 = local_500;
    local_940 = local_4f8;
    local_938 = local_4f0;
    local_9b8 = uVar23;
    uStack_9b0 = uVar24;
    local_970 = sVar26;
    if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
      runtime::runtime_panicIndex();
    }
    runtime::runtime_duffcopy_004746a6(local_c48 + uStack0000000000000008,local_9e0);
    local_cc1 = 0;
    (**local_10)();
    return;
  }
  if (local_c98 <= uStack0000000000000008) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(uStack0000000000000008);
  }
  runtime::runtime_duffzero_0047436f(&local_c48[uStack0000000000000008 - 1].SensitiveEvidences.len);
  paVar13[uStack0000000000000008].Err.tab = (error_itab *)0x0;
  paVar13[uStack0000000000000008].Err.data = pvVar19;
  paVar13[uStack0000000000000008].ErrCode = iVar20;
  local_cc1 = 0;
  (**local_10)();
  return;
}

