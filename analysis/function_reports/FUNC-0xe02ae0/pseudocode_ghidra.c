// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveInput  (FUNC-0xe02ae0, entry 0xe02ae0)


/* WARNING: Removing unreachable block (ram,0x00e02edf) */
/* WARNING: Removing unreachable block (ram,0x00e03025) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveInput(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, sync.Map * dispatchMap,
   app/internal/web/service/chat_service.CompletionsParam param,
   app/internal/web/service/chat_service.CompletionsParam ~r0, string ~r1, error ~r2, int ~r3)
   Golang function info: {@address 021e8bd8 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:1277
   Golang stacktrace signature: [partial] func
   app/internal/web/service/chat_service.(*service).processSensitiveInput(???, struct? {???, ???},
   ???) ???
   Golang signature [params_missing, return_info_missing]: func (*service)
   processSensitiveInput(???) ???
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__processSensitiveInput
          (app_internal_web_service_chat_service_service *self)

{
  runtime_hmap *h;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context vVar1;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  bool bVar2;
  char cVar3;
  uint8 *puVar4;
  sdword *psVar5;
  runtime_hmap *prVar6;
  void *in_RCX;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *in_RBX;
  int iVar7;
  sync_Map *in_RDI;
  internal_abi_Type *piVar8;
  undefined8 uVar9;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  string sVar10;
  string val;
  __byte data;
  __uint8 _Var11;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var12;
  multireturn_string_error_int_ mVar13;
  multireturn_string_string_error_int_ mVar14;
  interface___ iVar15;
  interface___ iVar16;
  interface___ iVar17;
  any v;
  interface___ iVar18;
  interface___ iVar19;
  interface___ iVar20;
  interface___ iVar21;
  interface___ iVar22;
  interface___ iVar23;
  interface___ iVar24;
  string s;
  interface___ iVar25;
  interface___ iVar26;
  interface___ iVar27;
  interface___ iVar28;
  __interface___ _Var29;
  app_internal_web_service_chat_service_service *self_spill;
  undefined1 uStack0000000000000010;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
  *in_stack_00000018;
  int in_stack_00000020;
  int in_stack_00000028;
  float64 *in_stack_00000080;
  float64 *in_stack_00000088;
  int *in_stack_000000a8;
  int *in_stack_00000108;
  undefined8 in_stack_00000120;
  undefined1 uStack0000000000000138;
  internal_abi_Type *piStack0000000000000160;
  undefined1 uStack0000000000000168;
  undefined1 auStackY_528 [128];
  string in_stack_fffffffffffffb58;
  string in_stack_fffffffffffffb68;
  undefined1 local_428 [232];
  int local_340;
  int64 local_338;
  runtime_itab *local_330;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *local_328;
  void *local_320;
  go_uber_org_zap_SugaredLogger *local_318;
  sync_Map *local_310;
  map_string_string *local_308;
  app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData
  *local_300;
  internal_abi_Type *local_2f8;
  unsafe_Pointer pvStack_2f0;
  runtime_hiter local_2e8;
  undefined1 local_288 [320];
  undefined1 local_148 [320];
  
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: string hitAction@[???]
                       Unresolved local var: string rstContent@[???]
                       Unresolved local var: error err@[???] */
  piVar8 = (internal_abi_Type *)0x0;
  uVar9 = 0;
  while (local_428 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  piStack0000000000000160 = piVar8;
  _uStack0000000000000168 = uVar9;
  local_310 = in_RDI;
  runtime::runtime_duffzero_00474334(&uStack0000000000000138);
  c_00.data = in_RCX;
  c_00.tab = (runtime_itab *)in_RBX;
  bVar2 = app_internal_web_service_chat_service_contentAuditEnabledForContext
                    (c_00,*(bool *)in_stack_00000120);
  if (!bVar2) {
    iVar20.data = runtime_staticuint64s + 1;
    iVar20.tab = (interface____itab *)&bool___Bool_type;
    iVar27.data = &gostr_3_3;
    iVar27.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(local_310,iVar27,iVar20);
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *)
           0x0;
  }
  mVar14 = app_internal_web_service_chat_service___service__processSensitiveQuestionNew(self);
  local_338 = mVar14.~r3;
  local_320 = mVar14.~r2.data;
  local_330 = mVar14.~r2.tab;
  local_340 = mVar14.~r1.len;
  local_328 = mVar14.~r1.str;
  iVar7 = mVar14.~r0.len;
  puVar4 = mVar14.~r0.str;
  if (local_330 != (runtime_itab *)0x0) {
    ctx.data = in_RCX;
    ctx.tab = (runtime_itab *)in_RBX;
    bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
    if (!bVar2) {
      sVar10 = strconv::strconv_FormatInt(local_338,10);
      runtime::runtime_convTstring(sVar10);
      (*in_RBX->Set)(in_RCX,in_stack_fffffffffffffb58,(interface___)in_stack_fffffffffffffb68);
      (*in_RBX->Set)(in_RCX,in_stack_fffffffffffffb58,(interface___)in_stack_fffffffffffffb68);
      _Var11 = app_internal_web_service_chat_service_getErrorEventDataFromErrCode(local_338);
      sVar10 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var11.array,_Var11.len);
      runtime::runtime_convTstring(sVar10);
      (*in_RBX->Set)(in_RCX,in_stack_fffffffffffffb58,(interface___)in_stack_fffffffffffffb68);
      c.data = in_RCX;
      c.tab = (runtime_itab *)in_RBX;
      local_318 = (go_uber_org_zap_SugaredLogger *)
                  app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
      val = app_internal_web_service_chat_service___service__getCompletionTraceLogData(self);
      local_2f8 = piVar8;
      pvStack_2f0 = (unsafe_Pointer)uVar9;
      pvStack_2f0 = runtime::runtime_convTstring((string)val);
      local_2f8 = &string___String_type;
      _Var29.len = 1;
      _Var29.array = (interface___ *)&local_2f8;
      _Var29.cap = 1;
      go.uber.org/zap::go_uber_org_zap___SugaredLogger__Info(local_318,_Var29);
    }
    iVar19.data = runtime_staticuint64s + 1;
    iVar19.tab = (interface____itab *)&bool___Bool_type;
    iVar26.data = &gostr_3_0;
    iVar26.tab = (interface____itab *)&string___String_type;
    sync::sync___Map__Swap(local_310,iVar26,iVar19);
    runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
    return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *)
           0x0;
  }
                    /* Unresolved local var: map[string]string * &tmp@[???] */
  if ((((iVar7 == 6) && (*(sdword *)puVar4 == 0x656a6572)) && (*(short *)(puVar4 + 4) == 0x7463)) ||
     (((iVar7 == 0xc && (*(int *)puVar4 == 0x6e615f6574696877)) &&
      (*(sdword *)(puVar4 + 8) == 0x72657773)))) {
    if (((iVar7 == 6) && (*(sdword *)puVar4 == 0x656a6572)) && (*(short *)(puVar4 + 4) == 0x7463)) {
      iVar15.data = runtime_staticuint64s + 1;
      iVar15.tab = (interface____itab *)&bool___Bool_type;
      iVar22.data = &gostr_3_4;
      iVar22.tab = (interface____itab *)&string___String_type;
      sync::sync___Map__Swap(local_310,iVar22,iVar15);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      return local_328;
    }
    if (((iVar7 == 0xc) && (*(int *)puVar4 == 0x6e615f6574696877)) &&
       (*(sdword *)(puVar4 + 8) == 0x72657773)) {
      iVar16.data = runtime_staticuint64s + 1;
      iVar16.tab = (interface____itab *)&bool___Bool_type;
      iVar23.data = &gostr_3_1;
      iVar23.tab = (interface____itab *)&string___String_type;
      sync::sync___Map__Swap(local_310,iVar23,iVar16);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      return local_328;
    }
  }
  else {
    if (((iVar7 == 10) && (*(int *)puVar4 == 0x646f6d5f65666173)) &&
       (*(short *)(puVar4 + 8) == 0x6c65)) {
      vVar1.data = in_RCX;
      vVar1.tab = in_RBX;
      sVar10.len = 0x1f;
      sVar10.str = "360gpt-turbo-32k-responsibility";
      mVar13 = app_internal_web_service_chat_service___service__getModelRedirect(self,vVar1,sVar10);
      _uStack0000000000000010 = mVar13.~r0.len;
      psVar5 = mVar13.~r0.str;
      if (_uStack0000000000000010 == 0x2b) {
        cVar3 = runtime::runtime_memequal
                          (psVar5,"360zhinao-turbo-safetyguard-bf16-16k-250807",0x2b,mVar13.~r1.data
                           ,mVar13.~r2);
      }
      else {
        cVar3 = '\0';
      }
      if ((cVar3 != '\0') ||
         (((_uStack0000000000000010 == 6 && (*psVar5 == 0x6e69687a)) && ((short)psVar5[1] == 0x6f61)
          ))) {
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       * &modelConfig@[???] */
        local_300 = runtime::runtime_newobject
                              (&app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity
                                ::
                                app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData___Struct_type
                                .Type);
        runtime::runtime_duffzero_0047433d(local_288);
        (*((self->admManageApi).tab)->GetModelConfig)
                  ((self->admManageApi).data,in_RBX,
                   (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)in_stack_fffffffffffffb58,
                   in_stack_fffffffffffffb68);
        runtime::runtime_duffcopy_00474628(local_288,auStackY_528 + 0x80);
        runtime::runtime_duffcopy_00474628(local_148,local_288);
        runtime::runtime_duffcopy_00474628(local_300,local_148);
        in_stack_00000080 = &(local_300->SuperParams).Default.Temperature;
        in_stack_00000088 = &(local_300->SuperParams).Default.TopP;
        in_stack_00000108 = &(local_300->SuperParams).Default.TopK;
        in_stack_000000a8 = &(local_300->SuperParams).Default.MaxTokens;
      }
      iVar17.data = runtime_staticuint64s + 1;
      iVar17.tab = (interface____itab *)&bool___Bool_type;
      iVar24.data = &gostr_3_2;
      iVar24.tab = (interface____itab *)&string___String_type;
      sync::sync___Map__Swap(local_310,iVar24,iVar17);
      piStack0000000000000160 = (internal_abi_Type *)psVar5;
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *
             )0x0;
    }
    if (((iVar7 == 9) && (*(int *)puVar4 == 0x73616d5f61746164)) && (puVar4[8] == 0x6b)) {
      local_308 = runtime::runtime_newobject(&map_string_string___Map_type.Type);
      prVar6 = runtime::runtime_makemap_small();
      *local_308 = (map_string_string)prVar6;
      s.len = local_340;
      s.str = (char *)local_328;
      data = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s);
      v.data = local_308;
      v.tab = (interface____itab *)&_map_string_string___Pointer_type;
      encoding/json::encoding_json_Unmarshal(data,v);
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string val@[???] */
      h = *local_308;
      runtime::runtime_duffzero_0047438b(&local_308);
      runtime::runtime_mapiterinit(&map_string_string___Map_type,h,&local_2e8);
      while (local_2e8.key != (string *)0x0) {
        _Var12.len = in_stack_00000020;
        _Var12.array = in_stack_00000018;
        _Var12.cap = in_stack_00000028;
        _Var12 = app_internal_web_service_chat_service_messagesDataMask
                           (_Var12,*(string *)local_2e8.key,*(string *)local_2e8.elem);
        in_stack_00000028 = _Var12.cap;
        in_stack_00000020 = _Var12.len;
        in_stack_00000018 = _Var12.array;
        runtime::runtime_mapiternext(&local_2e8);
      }
      iVar21.data = runtime_staticuint64s + 1;
      iVar21.tab = (interface____itab *)&bool___Bool_type;
      iVar28.data = &gostr_3_3;
      iVar28.tab = (interface____itab *)&string___String_type;
      sync::sync___Map__Swap(local_310,iVar28,iVar21);
      runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
      return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *
             )0x0;
    }
  }
  iVar18.data = runtime_staticuint64s + 1;
  iVar18.tab = (interface____itab *)&bool___Bool_type;
  iVar25.data = &gostr_3_3;
  iVar25.tab = (interface____itab *)&string___String_type;
  sync::sync___Map__Swap(local_310,iVar25,iVar18);
  runtime::runtime_duffcopy_0047461a(&uStack0000000000000168,&uStack0000000000000010);
  return (multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *)0x0
  ;
}

