// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getModelParamForEvaluate  (FUNC-0xe15000, entry 0xe15000)


/* WARNING: Removing unreachable block (ram,0x00e155d3) */
/* WARNING: Removing unreachable block (ram,0x00e15168) */
/* WARNING: Removing unreachable block (ram,0x00e15122) */
/* WARNING: Removing unreachable block (ram,0x00e15327) */
/* WARNING: Removing unreachable block (ram,0x00e15617) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).getModelParamForEvaluate(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsEvaluateParam params, encoding/json.RawMessage
   ~r0, error ~r1, int ~r2)
   Golang function info: {@address 021e92f0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2796
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).getModelParamForEvaluate(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*service) getModelParamForEvaluate(core.Context,
   chat_service.CompletionsEvaluateParam) (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__getModelParamForEvaluate
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsEvaluateParam param_3)

{
  double dVar1;
  int iVar2;
  char cVar3;
  uint32 uVar4;
  int iVar5;
  undefined8 *puVar6;
  unsafe_Pointer pvVar7;
  uint8 *puVar8;
  uint oldCap;
  uint newLen;
  uintptr *puVar9;
  int iVar10;
  bool bVar11;
  runtime_mapextra *prVar12;
  string val;
  any v;
  string sVar13;
  string val_00;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var14;
  multireturn___byte_error_ mVar15;
  multireturn_encoding_json_RawMessage_error_int_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  string s;
  string s_00;
  __interface___ args;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  int local_290;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_288;
  void *local_280;
  interface___ (*local_278) [3];
  char *local_260;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_MessageForEvaluate
  *local_258;
  undefined1 local_250 [12];
  uint32 uStack_244;
  undefined1 *local_240;
  runtime_mapextra *prStack_238;
  unsafe_Pointer local_230;
  runtime_mapextra *prStack_228;
  undefined8 local_220;
  undefined8 local_218;
  internal_abi_Type *local_210;
  unsafe_Pointer local_208;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_1b0;
  uint local_1a8;
  uint local_1a0;
  int local_198;
  double local_190;
  double local_188;
  uint local_180;
  double local_178;
  int local_170;
  undefined1 local_148 [48];
  undefined1 local_118 [272];
  
                    /* Unresolved local var: encoding/json.RawMessage modelParamRst@[???]
                       Unresolved local var: error err@[???] */
  pvVar7 = (unsafe_Pointer)0x0;
  prVar12 = (runtime_mapextra *)0x0;
  while (&local_290 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((param_3.Model.len < 6) ||
     (cVar3 = runtime::runtime_memequal(param_3.Model.str,"360GPT",6), cVar3 == '\0')) {
    sVar13.len = 6;
    sVar13.str = "360gpt";
    iVar5 = strings::strings_Index(param_3.Model,sVar13);
    bVar11 = -1 < iVar5;
  }
  else {
    bVar11 = true;
  }
  if (bVar11) {
                    /* Unresolved local var: map[string]string sendTypeMap@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messsages@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/so_model_repo/so_model_entity.SoModelParams
                       param@[???] */
    local_250._0_8_ = pvVar7;
    unique0x10000661 = prVar12;
    local_240 = pvVar7;
    prStack_238 = prVar12;
    local_230 = pvVar7;
    prStack_228 = prVar12;
    runtime::runtime_duffzero_0047434b(local_148);
    local_240 = local_118;
    uVar4 = runtime::runtime_fastrand();
    uStack_244 = uVar4;
    s.len = 4;
    s.str = "USER";
    puVar6 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_250,s);
    puVar6[1] = 4;
    *puVar6 = "user";
    s_00.len = 3;
    s_00.str = "BOT";
    puVar6 = runtime::runtime_mapassign_faststr
                       (&map_string_string___Map_type,(runtime_hmap *)local_250,s_00);
    puVar6[1] = 6;
    *puVar6 = &DAT_010f2512;
    local_290 = param_3.Messages.len;
    oldCap = 0;
    puVar9 = &runtime_zerobase;
    newLen = 0;
    for (iVar10 = 0; iVar10 < local_290; iVar10 = iVar10 + 1) {
      sVar13 = (param_3.Messages.array)->SenderType;
      local_260 = ((param_3.Messages.array)->Text).str;
      iVar2 = ((param_3.Messages.array)->Text).len;
      local_288 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)puVar9;
      local_258 = param_3.Messages.array;
      runtime::runtime_duffzero_00474386(&local_230);
      puVar6 = runtime::runtime_mapaccess1_faststr
                         (&map_string_string___Map_type,(runtime_hmap *)local_250,sVar13);
      newLen = newLen + 1;
      local_220 = *puVar6;
      local_218 = puVar6[1];
      val.len = iVar2;
      val.str = local_260;
      local_208 = runtime::runtime_convTstring(val);
      local_210 = &string___String_type;
      if (oldCap < newLen) {
        _Var14 = runtime::runtime_growslice
                           (local_288,newLen,oldCap,1,
                            &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                             ::
                             app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                             .Type);
        oldCap = _Var14.cap;
        newLen = _Var14.len;
        puVar9 = (uintptr *)_Var14.array;
      }
      else {
        puVar9 = (uintptr *)local_288;
      }
      runtime::runtime_duffcopy_004746de
                ((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                  *)((int)puVar9 + (newLen - 1) * 0x70),&local_220);
      param_3.Messages.array = local_258 + 1;
    }
    local_1b0 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)0x0;
    runtime::runtime_duffcopy_004746c2(&local_1a8,&DAT_01b0a350);
    if ((((param_3.Model.len == 0xe) && (*(int *)param_3.Model.str == 0x535f545047303633)) &&
        (*(sdword *)(param_3.Model.str + 8) == 0x39565f32)) &&
       (*(short *)(param_3.Model.str + 0xc) == 0x332e)) {
      local_188 = 0.7;
      local_178 = 1.0;
    }
    if (param_3.MaxTokens != (int *)0x0) {
      if (*param_3.MaxTokens - 1U < 0x800) {
        local_198 = *param_3.MaxTokens;
      }
    }
    if (param_3.Temperature != (float64 *)0x0) {
      dVar1 = (double)*param_3.Temperature;
      if ((0.0 <= dVar1) && (dVar1 <= 1.0)) {
        local_190 = dVar1;
      }
    }
    if (param_3.TopP != (float64 *)0x0) {
      dVar1 = (double)*param_3.TopP;
      if ((0.0 <= dVar1) && (dVar1 <= 1.0)) {
        local_188 = dVar1;
      }
    }
    if (param_3.TopK != (int *)0x0) {
      if ((uint)*param_3.TopK < 0x401) {
        local_180 = *param_3.TopK;
      }
    }
    if (param_3.RepetitionPenalty != (float64 *)0x0) {
      dVar1 = (double)*param_3.RepetitionPenalty;
      if ((1.0 <= dVar1) && (dVar1 <= 2.0)) {
        local_178 = dVar1;
      }
    }
    if (param_3.NumBeams != (int *)0x0) {
      if (*param_3.NumBeams - 1U < 5) {
        local_170 = *param_3.NumBeams;
      }
    }
    local_1b0 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                 *)puVar9;
    local_1a8 = newLen;
    local_1a0 = oldCap;
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                         app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
                         .Type,&local_1b0);
    v.data = pvVar7;
    v.tab = (interface____itab *)
            &app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
             app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
    ;
    mVar15 = encoding/json::encoding_json_Marshal(v);
    local_280 = mVar15.~r1.data;
    mVar17.~r1.tab = mVar15.~r1.tab;
    iVar5 = mVar15.~r0.cap;
    v.data = mVar15.~r0.len;
    puVar8 = mVar15.~r0.array;
    if (mVar17.~r1.tab != (error_itab *)0x0) {
      sVar13 = (*(mVar17.~r1.tab)->Error)(local_280);
      local_290 = sVar13.len;
      local_260 = sVar13.str;
      local_278 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
      (*local_278)[0].tab = (interface____itab *)&string___String_type;
      (*local_278)[0].data = &gostr_marshal_model_template_param_err;
      val_00.len = local_290;
      val_00.str = local_260;
      pvVar7 = runtime::runtime_convTstring(val_00);
      (*local_278)[1].tab = (interface____itab *)&string___String_type;
      (*local_278)[1].data = pvVar7;
      pvVar7 = runtime::runtime_convT
                         (&app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                           app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
                           .Type,&local_1b0);
      (*local_278)[2].tab =
           (interface____itab *)
           &app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
            app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
      ;
      (*local_278)[2].data = pvVar7;
      args.len = 3;
      args.array = (interface___ *)local_278;
      args.cap = 3;
      app/internal/pkg/log::app_internal_pkg_log_Error
                ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
      mVar17.~r1.data = local_280;
      mVar17.~r2 = 0x2788;
      mVar17.~r0 = (encoding_json_RawMessage)ZEXT824(0);
      return mVar17;
    }
  }
  else {
    iVar5 = 0;
    v.data = 0;
    puVar8 = (uint8 *)0x0;
  }
  mVar16.~r0.len = v.data;
  mVar16.~r0.array = puVar8;
  mVar16.~r0.cap = iVar5;
  mVar16.~r1.tab = (error_itab *)0x0;
  mVar16.~r1.data = (unsafe_Pointer)0x0;
  mVar16.~r2 = 0;
  return mVar16;
}

