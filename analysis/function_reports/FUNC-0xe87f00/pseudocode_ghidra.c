// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByBrowser  (FUNC-0xe87f00, entry 0xe87f00)


/* WARNING: Removing unreachable block (ram,0x00e88ba2) */
/* WARNING: Removing unreachable block (ram,0x00e88e44) */
/* WARNING: Removing unreachable block (ram,0x00e88706) */
/* WARNING: Removing unreachable block (ram,0x00e88622) */
/* WARNING: Removing unreachable block (ram,0x00e886ad) */
/* WARNING: Removing unreachable block (ram,0x00e88662) */
/* WARNING: Removing unreachable block (ram,0x00e88bf0) */
/* WARNING: Removing unreachable block (ram,0x00e884e0) */
/* WARNING: Removing unreachable block (ram,0x00e88748) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByBrowser(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsParam param,
   app/internal/web/service/chat_service.CompletionsParam ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021f53d0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_browser.go:71
   Golang stacktrace signature: [partial] func
   app/internal/router/middleware.(*middleware).updateParamByBrowser(???, struct? {???, ???}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   updateParamByBrowser(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *
app/internal/router/middleware::app_internal_router_middleware___middleware__updateParamByBrowser
          (app_internal_router_middleware_middleware *self)

{
  uint32 uVar1;
  sdword *psVar2;
  internal_abi_SliceType *piVar3;
  string *psVar4;
  internal_abi_MapType *piVar5;
  runtime_hmap *h;
  internal_abi_Type *piVar6;
  string sVar7;
  string ky;
  string ky_00;
  string sVar8;
  string sVar9;
  char cVar10;
  uint32 uVar11;
  int iVar12;
  int extraout_RAX;
  undefined8 *puVar13;
  int *piVar14;
  errors_errorString *peVar15;
  struct___F_uintptr__X0_func_int__string___X1_int__X2_string__ *fn;
  uint64 uVar16;
  unsafe_Pointer pvVar17;
  unsafe_Pointer in_RCX;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *paVar18;
  uint uVar19;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *pvVar20;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  int iVar21;
  int iVar22;
  uint uVar23;
  bool bVar24;
  internal_abi_Type *piVar25;
  runtime_mapextra *prVar26;
  string sVar27;
  string val;
  string val_00;
  string format;
  string val_01;
  string val_02;
  string format_00;
  string a0;
  string sVar28;
  __string _Var29;
  time_Time tVar30;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var31;
  string sVar32;
  string a1;
  string a1_00;
  string substr;
  string ky_01;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar33;
  string a0_00;
  string a0_01;
  __any a;
  __any a_00;
  string a2;
  app_internal_router_middleware_middleware *self_spill;
  undefined8 uStack0000000000000010;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  *in_stack_00000018;
  uint in_stack_00000020;
  uint in_stack_00000028;
  undefined8 *in_stack_00000058;
  uint in_stack_00000060;
  undefined1 uStack0000000000000138;
  internal_abi_Type *piStack0000000000000160;
  undefined1 uStack0000000000000168;
  undefined1 auStackY_ca8 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffff3d8;
  string in_stack_fffffffffffff3e8;
  undefined1 local_ba8 [384];
  int local_a28;
  int local_a20;
  int local_a18;
  int local_a10;
  int local_a08;
  int local_a00;
  int local_9f8;
  int local_9f0;
  int local_9e8;
  undefined8 local_9e0;
  int local_9d8;
  int local_9d0;
  uint local_9c8;
  uint local_9c0;
  char *local_9b8;
  char *local_9b0;
  char *local_9a8;
  char *local_9a0;
  char *local_998;
  runtime_hmap *local_990;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_988;
  undefined8 local_980;
  char *local_978;
  int *local_970;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_968;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_960;
  struct___F_uintptr__X0__sync_WaitGroup__X1___string__X2__middleware_middleware__X3_core_Context__X4__int__X5_int__
  *local_958;
  undefined8 *local_950;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_948;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_940;
  sync_WaitGroup *local_938;
  int *local_930;
  internal_abi_Type *local_928;
  runtime_mapextra *prStack_920;
  internal_abi_Type *local_918;
  runtime_mapextra *prStack_910;
  sdword *local_908;
  int iStack_900;
  undefined8 local_8f8;
  undefined8 uStack_8f0;
  undefined8 local_8e8;
  undefined8 uStack_8e0;
  undefined1 local_8d8 [12];
  uint32 uStack_8cc;
  internal_abi_Type *local_8c8;
  runtime_mapextra *prStack_8c0;
  internal_abi_Type *local_8b8;
  runtime_mapextra *prStack_8b0;
  runtime_hiter local_8a8;
  int local_848 [14];
  char *local_7d8;
  int local_7d0;
  char *local_7c8;
  undefined8 local_7c0;
  string local_7b8;
  char *local_7a8;
  undefined8 local_7a0;
  char *local_798;
  int local_790;
  undefined *local_788;
  undefined8 local_780;
  undefined8 local_778;
  undefined8 local_770;
  char *local_768;
  undefined8 local_760;
  internal_abi_Type local_758 [4];
  undefined1 local_688 [224];
  int local_5a8;
  undefined1 local_548 [320];
  undefined1 local_408 [152];
  runtime_hmap *local_370;
  undefined1 local_208 [512];
  
                    /* Unresolved local var: int browserCnt@[???]
                       Unresolved local var: int browserIndex@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.BrowserStruct
                       * browserCfg@[???]
                       Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: int * &rstLen@[???]
                       Unresolved local var: time.Weekday dayOfWeek@[???]
                       Unresolved local var: []string urlContent@[???]
                       Unresolved local var: string searchRst@[???]
                       Unresolved local var: string currentTime@[???]
                       Unresolved local var: string[7] weekdays@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  piVar25 = (internal_abi_Type *)0x0;
  prVar26 = (runtime_mapextra *)0x0;
  while (local_ba8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  piStack0000000000000160 = piVar25;
  _uStack0000000000000168 = prVar26;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  if (in_stack_00000060 == 0) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  }
  iVar22 = 0;
  uVar23 = 0xffffffffffffffff;
  puVar13 = in_stack_00000058;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.ToolStruct
                       val@[???] */
  for (uVar19 = 0; (int)uVar19 < (int)in_stack_00000060; uVar19 = uVar19 + 1) {
    local_908 = (sdword *)*puVar13;
    iStack_900 = puVar13[1];
    local_8f8 = puVar13[2];
    uStack_8f0 = puVar13[3];
    local_8e8 = puVar13[4];
    uStack_8e0 = puVar13[5];
    if ((((iStack_900 == 7) && (*local_908 == 0x776f7262)) && ((short)local_908[1] == 0x6573)) &&
       (*(char *)((int)local_908 + 6) == 'r')) {
      iVar22 = iVar22 + 1;
      uVar23 = uVar19;
    }
    puVar13 = puVar13 + 6;
  }
  if (iVar22 == 0) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  }
  if (1 < iVar22) {
    puVar13 = runtime::runtime_mapaccess1_fast64
                        (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                         0x277c);
    local_a28 = puVar13[1];
    local_9b8 = (char *)*puVar13;
    peVar15 = runtime::runtime_newobject(&errors::errors_errorString___Struct_type.Type);
    (peVar15->s).len = local_a28;
    (peVar15->s).str = local_9b8;
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)
           &errors::_errors_errorString__implements__error__itab;
  }
  if (in_stack_00000060 <= uVar23) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(uVar23);
  }
  local_970 = (int *)in_stack_00000058[uVar23 * 6 + 5];
  local_a18 = local_970[1];
  if (local_a18 == 0) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  }
  local_940 = in_RBX;
  local_938 = runtime::runtime_newobject(&sync::sync_WaitGroup___Struct_type.Type);
  sync::sync___WaitGroup__Add(local_938,local_a18);
  local_930 = runtime::runtime_newobject(&int___Int_type);
  *local_930 = 500;
  if ((uStack0000000000000010 < 6) ||
     (cVar10 = runtime::runtime_memequal(self_spill,"360GPT",6), cVar10 == '\0')) {
    sVar27.len = uStack0000000000000010;
    sVar27.str = (char *)self_spill;
    substr.len = 6;
    substr.str = "360gpt";
    iVar12 = strings::strings_Index(sVar27,substr);
    bVar24 = -1 < iVar12;
  }
  else {
    bVar24 = true;
  }
  if (bVar24) {
    sVar7.len = uStack0000000000000010;
    sVar7.str = (char *)self_spill;
                    /* Unresolved local var: string realModel@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
    vVar33.data = in_RCX;
    vVar33.tab = local_940;
    app_internal_router_middleware___middleware__getModelRedirect(self,vVar33,sVar7);
    runtime::runtime_duffzero_0047433d(local_548);
    (*((self->admManageApi).tab)->GetModelConfig)
              ((self->admManageApi).data,local_940,in_stack_fffffffffffff3d8,
               in_stack_fffffffffffff3e8);
    runtime::runtime_duffcopy_00474628(local_548,auStackY_ca8 + 0x80);
    runtime::runtime_duffcopy_00474628(local_688,local_548);
    if (0 < local_5a8) {
      *local_930 = local_5a8 / 2;
    }
  }
  else {
                    /* Unresolved local var: map[string]int modelPromptTokensMap@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: app/configs.ConfigExtCnfFile cfgContent@[???] */
    local_8d8._0_8_ = piVar25;
    unique0x100011a8 = prVar26;
    local_8c8 = piVar25;
    prStack_8c0 = prVar26;
    local_8b8 = piVar25;
    prStack_8b0 = prVar26;
    runtime::runtime_duffzero_00474362(&local_788);
    local_8c8 = local_758;
    uVar11 = runtime::runtime_fastrand();
    uStack_8cc = uVar11;
    runtime::runtime_duffzero_004742f8(local_208);
    app/internal/pkg/config::app_internal_pkg_config_GetCnf();
    runtime::runtime_duffcopy_00474580(local_208,auStackY_ca8 + 0x80);
    runtime::runtime_duffcopy_00474580(local_408,local_208);
    if (extraout_RAX == 0) {
      ky_01.len = 0xd;
      ky_01.str = "prompt_tokens";
                    /* Unresolved local var: map[string]map[string]int openaiModelConfig@[???] */
      puVar13 = runtime::runtime_mapaccess1_faststr
                          (&map_string_map_string_int___Map_type,local_370,ky_01);
      local_990 = (runtime_hmap *)*puVar13;
    }
    else {
      local_990 = (runtime_hmap *)local_8d8;
    }
    ky.len = uStack0000000000000010;
    ky.str = (char *)self_spill;
    piVar14 = runtime::runtime_mapaccess1_faststr(&map_string_int___Map_type,local_990,ky);
    if (0 < *piVar14) {
      ky_00.len = uStack0000000000000010;
      ky_00.str = (char *)self_spill;
      piVar14 = runtime::runtime_mapaccess1_faststr(&map_string_int___Map_type,local_990,ky_00);
      *local_930 = *piVar14 / 2;
    }
  }
  _Var29 = runtime::runtime_makeslice(&string___String_type,local_a18,local_a18);
  local_948 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
              _Var29.array;
  puVar13 = (undefined8 *)*local_970;
  local_9c0 = local_970[1];
  iVar22 = 0;
  while (iVar22 < (int)local_9c0) {
    local_9a8 = (char *)*puVar13;
    local_a10 = puVar13[1];
    local_9f0 = iVar22;
    local_950 = puVar13;
    local_958 = runtime::runtime_newobject
                          (&struct___F_uintptr__X0__sync_WaitGroup__X1___string__X2__middleware_middleware__X3_core_Context__X4__int__X5_int_____Struct_type
                            .Type);
    local_958->F = (uintptr)app_internal_router_middleware___middleware__updateParamByBrowser_func1;
    local_958->X0 = local_938;
    (local_958->X1).len = local_a18;
    (local_958->X1).cap = local_a18;
    (local_958->X1).array = &local_948->Role;
    local_958->X2 = self;
    (local_958->X3).tab = local_940;
    (local_958->X3).data = in_RCX;
    local_958->X4 = local_930;
    local_958->X5 = local_a18;
    fn = runtime::runtime_newobject
                   (&struct___F_uintptr__X0_func_int__string___X1_int__X2_string_____Struct_type.
                     Type);
    fn->F = (uintptr)app_internal_router_middleware___middleware__updateParamByBrowser_func2;
    fn->X0 = (func_int__string_ *)local_958;
    fn->X1 = local_9f0;
    (fn->X2).len = local_a10;
    (fn->X2).str = local_9a8;
    runtime::runtime_newproc((runtime_funcval *)fn);
    puVar13 = local_950 + 2;
    iVar22 = local_9f0 + 1;
                    /* Unresolved local var: int idx@[???]
                       Unresolved local var: string val@[???]
                       Unresolved local var: string currentUrl@[???] */
  }
  sync::sync___WaitGroup__Wait(local_938);
  sVar27 = (string)ZEXT816(0);
  iVar22 = 0;
  paVar18 = local_948;
  while( true ) {
    local_a00 = sVar27.len;
    local_998 = sVar27.str;
    if (local_a18 <= iVar22) break;
    if (iVar22 < local_970[1]) {
      local_9e0 = *(undefined8 *)(*local_970 + 8 + iVar22 * 0x10);
      local_980 = *(undefined8 *)(*local_970 + iVar22 * 0x10);
    }
    else {
      local_9e0 = 0;
      local_980 = 0;
    }
    local_9b0 = (paVar18->Role).str;
    local_a20 = (paVar18->Role).len;
    local_9e8 = iVar22 + 1;
    local_948 = paVar18;
    sVar27 = strconv::strconv_FormatInt(local_9e8,10);
    runtime::runtime_duffzero_00474382(&local_7d8);
    local_7d0 = local_a00;
    local_7d8 = local_998;
    local_7c0 = 1;
    local_7c8 = "[";
    local_7a0 = 1;
    local_7a8 = "]";
    local_790 = local_a20;
    local_798 = local_9b0;
    local_780 = 5;
    local_788 = &DAT_010eeef4;
    local_770 = local_9e0;
    local_778 = local_980;
    local_760 = 2;
    local_768 = ")\n";
    _Var29.len = 8;
    _Var29.array = (string *)&local_7d8;
    _Var29.cap = 8;
    local_7b8 = sVar27;
    sVar27 = runtime::runtime_concatstrings((runtime_tmpBuf *)0x0,_Var29);
    paVar18 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *)
              &local_948->Content;
    iVar22 = local_9e8;
  }
  if (local_a00 == 0) {
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
  }
  runtime::runtime_duffcopy_004746de(local_848,&::gostr_HAN_);
  tVar30 = time::time_Now();
  uVar16 = time::time_Time_abs((time_Time)tVar30);
                    /* Unresolved local var: uint64 sec@[???] */
  iVar21 = uVar16 + ((uVar16 + 0x15180) / 0x93a80) * -0x93a80;
  iVar22 = iVar21 + 0x15180;
  local_9c0 = (iVar21 + SUB168(SEXT816(-0x3dd1baf98d76b549) * SEXT816(iVar22),8) + 0x15180 >> 0x10)
              - (iVar22 >> 0x3f);
  tVar30 = time::time_Now();
  sVar32.len = 0x15;
  sVar32.str = s_2006_1_2_15_04_01104aaa;
  sVar27 = time::time_Time_Format((time_Time)tVar30,sVar32);
  if (6 < local_9c0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(local_9c0,sVar27.len,7);
  }
  a1.len = 3;
  a1.str = s__010e9961;
  a2.len = local_848[local_9c0 * 2 + 1];
  a2.str = (char *)local_848[local_9c0 * 2];
  val = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,sVar27,a1,a2);
  sVar8.len = local_9d8;
  sVar8.str = local_978;
  sVar9.len = local_9d8;
  sVar9.str = local_978;
  if (((in_stack_00000020 == 0) || ((in_stack_00000018->Role).len != 6)) ||
     ((psVar2 = (sdword *)(in_stack_00000018->Role).str, *psVar2 != 0x74737973 ||
      ((short)psVar2[1] != 0x6d65)))) {
    local_928 = piVar25;
    prStack_920 = prVar26;
    local_918 = piVar25;
    prStack_910 = prVar26;
                    /* Unresolved local var: string tmp@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messageTmp@[???] */
    prStack_920 = runtime::runtime_convTstring(val);
    local_928 = &string___String_type;
    val_00.len = local_a00;
    val_00.str = local_998;
    prStack_910 = runtime::runtime_convTstring(val_00);
    local_918 = &string___String_type;
    format.len = 0x55;
    format.str = s__s__s_01137bd3;
    a.len = 2;
    a.array = (any *)&local_928;
    a.cap = 2;
    sVar27 = fmt::fmt_Sprintf(format,a);
    local_a08 = sVar27.len;
    local_9a0 = sVar27.str;
    _Var31 = runtime::runtime_makeslice
                       (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                         ::
                         app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                         .Type,1,1);
    local_948 = _Var31.array;
    (local_948->Role).len = 6;
    (local_948->Role).str = (char *)&DAT_010f2512;
    val_01.len = local_a08;
    val_01.str = local_9a0;
    pvVar17 = runtime::runtime_convTstring(val_01);
    (local_948->Content).tab = (interface____itab *)&string___String_type;
    (local_948->Content).data = pvVar17;
    local_9c8 = in_stack_00000020 + 1;
    if (local_9c8 < 2) {
      uVar19 = 1;
      local_968 = local_948;
    }
    else {
      local_9c0 = in_stack_00000020;
      local_960 = in_stack_00000018;
      _Var31 = runtime::runtime_growslice
                         (local_948,local_9c8,1,in_stack_00000020,
                          &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                           ::
                           app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                           .Type);
      uVar19 = _Var31.cap;
      local_9c8 = _Var31.len;
      local_968 = _Var31.array;
      in_stack_00000020 = local_9c0;
      in_stack_00000018 = local_960;
    }
    local_9c0 = uVar19;
    runtime::runtime_typedslicecopy
              (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                .Type,(char *)((int)&(local_968->Role).str +
                              (uint)((dword)((int)-(uVar19 - 1) >> 0x3f) & 0x70)),local_9c8 - 1,
               in_stack_00000018,in_stack_00000020);
    in_stack_00000018 = local_968;
    in_stack_00000020 = local_9c8;
    in_stack_00000028 = local_9c0;
    goto LAB_00e88d22;
  }
                    /* Unresolved local var: string tmp@[???] */
  piVar3 = (internal_abi_SliceType *)(in_stack_00000018->Content).tab;
                    /* Unresolved local var: string inputStr@[???]
                       Unresolved local var: interface_{} val@[???]
                       Unresolved local var: interface_{} val2@[???] */
  if (piVar3 == (internal_abi_SliceType *)0x0) {
LAB_00e88ae7:
    a0 = (string)ZEXT816(0);
    sVar8 = sVar9;
  }
  else {
    uVar1 = (piVar3->Type).Hash;
    psVar4 = (in_stack_00000018->Content).data;
    if (uVar1 == 0x778cdb8) {
      if (piVar3 != (internal_abi_SliceType *)&string___String_type) goto LAB_00e88ae7;
      a0 = *psVar4;
    }
    else {
      if ((uVar1 != 0xd99de76) || (piVar3 != &__interface______Slice_type)) goto LAB_00e88ae7;
      paVar18 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)psVar4->str;
      uVar19 = psVar4->len;
      uVar23 = 0;
      a0 = (string)ZEXT816(0);
      local_9c0 = uVar19;
      sVar8 = val;
      while( true ) {
        local_9d8 = sVar8.len;
        local_978 = sVar8.str;
        if ((int)uVar19 <= (int)uVar23) break;
        piVar5 = (internal_abi_MapType *)(paVar18->Role).str;
        if (piVar5 != (internal_abi_MapType *)0x0) {
          uVar1 = (piVar5->Type).Hash;
          h = (runtime_hmap *)(paVar18->Role).len;
          local_9c8 = uVar23;
          local_948 = paVar18;
          if (uVar1 == 0x778cdb8) {
            if (piVar5 == (internal_abi_MapType *)&string___String_type) {
              a0 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,a0,*(string *)h);
              val.len = local_9d8;
              val.str = local_978;
              uVar23 = local_9c8;
              uVar19 = local_9c0;
              paVar18 = local_948;
              sVar8 = val;
            }
          }
          else if (uVar1 == 0x38a195a4) {
            if (piVar5 == &map_string_interface______Map_type) {
              local_9f8 = a0.len;
              local_988 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)a0.str;
              runtime::runtime_duffzero_0047438b(&local_8c8);
              runtime::runtime_mapiterinit(&map_string_interface______Map_type,h,&local_8a8);
              iVar22 = local_9f8;
              pvVar20 = local_988;
              while( true ) {
                sVar8.len = local_9d8;
                sVar8.str = local_978;
                a0.len = iVar22;
                a0.str = (char *)pvVar20;
                if (local_8a8.key == (unsafe_Pointer)0x0) break;
                piVar6 = *(internal_abi_Type **)local_8a8.elem;
                if (piVar6 == (internal_abi_Type *)0x0) {
                  sVar28.len = iVar22;
                  sVar28.str = (char *)pvVar20;
                }
                else if ((piVar6->Hash == 0x778cdb8) && (piVar6 == &string___String_type)) {
                  a0_01.len = iVar22;
                  a0_01.str = (char *)pvVar20;
                  sVar28 = runtime::runtime_concatstring2
                                     ((runtime_tmpBuf *)0x0,a0_01,
                                      **(string **)((int)local_8a8.elem + 8));
                }
                else {
                  sVar28.len = iVar22;
                  sVar28.str = (char *)pvVar20;
                }
                local_9d0 = sVar28.len;
                local_940 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)sVar28.str;
                runtime::runtime_mapiternext(&local_8a8);
                iVar22 = local_9d0;
                pvVar20 = local_940;
              }
              val.len = local_9d8;
              val.str = local_978;
              uVar23 = local_9c8;
              uVar19 = local_9c0;
              paVar18 = local_948;
            }
          }
        }
        paVar18 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)&paVar18->Content;
        uVar23 = uVar23 + 1;
      }
    }
  }
  local_9d8 = sVar8.len;
  local_978 = sVar8.str;
  local_9f8 = a0.len;
  local_988 = (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *)a0.str;
  local_928 = piVar25;
  prStack_920 = prVar26;
  local_918 = piVar25;
  prStack_910 = prVar26;
  prStack_920 = runtime::runtime_convTstring(val);
  local_928 = &string___String_type;
  val_02.len = local_a00;
  val_02.str = local_998;
  prStack_910 = runtime::runtime_convTstring(val_02);
  local_918 = &string___String_type;
  format_00.len = 0x55;
  format_00.str = s__s__s_01137bd3;
  a_00.len = 2;
  a_00.array = (any *)&local_928;
  a_00.cap = 2;
  sVar27 = fmt::fmt_Sprintf(format_00,a_00);
  a1_00.len = 1;
  a1_00.str = "\n";
  a0_00.len = local_9f8;
  a0_00.str = (char *)local_988;
  sVar27 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,a0_00,a1_00,sVar27);
  pvVar17 = runtime::runtime_convTstring(sVar27);
  if (in_stack_00000020 == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex();
  }
  (in_stack_00000018->Content).tab = (interface____itab *)&string___String_type;
  (in_stack_00000018->Content).data = pvVar17;
LAB_00e88d22:
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
  return (multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *)0x0;
}

