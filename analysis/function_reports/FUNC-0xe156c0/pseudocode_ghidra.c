// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).getModelParamForEval  (FUNC-0xe156c0, entry 0xe156c0)


/* WARNING: Removing unreachable block (ram,0x00e15b93) */
/* WARNING: Removing unreachable block (ram,0x00e15f7b) */
/* WARNING: Removing unreachable block (ram,0x00e158c8) */
/* WARNING: Removing unreachable block (ram,0x00e15882) */
/* WARNING: Removing unreachable block (ram,0x00e15ded) */
/* WARNING: Removing unreachable block (ram,0x00e15fc4) */
/* WARNING: Removing unreachable block (ram,0x00e15bd7) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).getModelParamForEval(app/internal/web/service/chat_service.service
   * s, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c,
   app/internal/web/service/chat_service.CompletionsEvalParam params, encoding/json.RawMessage ~r0,
   error ~r1, int ~r2)
   Golang function info: {@address 021e9348 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2852
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).getModelParamForEval(8, struct? {8, 8}) ???
   Golang signature [from_rtti_method]: func (*service) getModelParamForEval(core.Context,
   chat_service.CompletionsEvalParam) (json.RawMessage, error, int)
   Golang method in type {@address 010bfdc0 *chat_service.service} */

multireturn_encoding_json_RawMessage_error_int_
app/internal/web/service/chat_service::
app_internal_web_service_chat_service___service__getModelParamForEval
          (app_internal_web_service_chat_service_service *self,
          v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2,
          app_internal_web_service_chat_service_CompletionsEvalParam param_3)

{
  char cVar1;
  uint32 uVar2;
  multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
  *pmVar3;
  int iVar4;
  undefined8 *puVar5;
  uint8 *puVar6;
  unsafe_Pointer pvVar7;
  undefined8 extraout_RCX;
  uint uVar8;
  undefined8 extraout_RBX;
  uintptr *puVar9;
  uint uVar10;
  int iVar11;
  bool bVar12;
  runtime_mapextra *prVar13;
  any v;
  any v_00;
  string sVar14;
  string val;
  __byte val_00;
  __byte val_01;
  __app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message _Var15;
  multireturn___byte_error_ mVar16;
  multireturn_encoding_json_RawMessage_error_int_ mVar17;
  multireturn_encoding_json_RawMessage_error_int_ mVar18;
  multireturn_encoding_json_RawMessage_error_int_ mVar19;
  multireturn_encoding_json_RawMessage_error_int_ mVar20;
  string substr;
  string s;
  string s_00;
  __interface___ args;
  __interface___ args_00;
  app_internal_web_service_chat_service_service *self_spill;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context param_2_spill;
  undefined1 auStackY_850 [128];
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context in_stack_fffffffffffff830;
  string in_stack_fffffffffffff840;
  undefined1 local_750 [240];
  uint local_660;
  error_itab *local_658;
  int local_650;
  uint local_640;
  int local_638;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_630;
  void *local_628;
  interface___ (*local_620) [3];
  char *local_618;
  interface___ (*local_610) [3];
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_5f8;
  undefined1 local_5f0 [12];
  uint32 uStack_5e4;
  undefined1 *local_5e0;
  runtime_mapextra *prStack_5d8;
  unsafe_Pointer local_5d0;
  runtime_mapextra *prStack_5c8;
  string local_5c0;
  undefined8 local_5b0;
  undefined8 local_5a8;
  undefined1 local_560 [16];
  undefined8 local_550;
  undefined8 local_548;
  undefined8 local_540;
  undefined8 local_538;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_4e0;
  uint local_4d8;
  uint local_4d0;
  int local_4c8;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message *local_448;
  int local_440;
  int local_438;
  undefined8 local_418;
  undefined8 local_410;
  int local_400;
  undefined1 local_3f8;
  internal_abi_SliceType *local_3f0;
  unsafe_Pointer local_3e8;
  undefined1 local_3c8 [48];
  undefined1 local_398 [272];
  undefined1 local_288 [32];
  short *local_268;
  int local_260;
  int local_258;
  char local_24e;
  undefined1 local_148 [320];
  
                    /* Unresolved local var: int errCode@[???]
                       Unresolved local var: encoding/json.RawMessage modelParamRst@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/adm_manage_api_repo/adm_manage_api_entity.ModelConfigData
                       modelConfig@[???] */
  pvVar7 = (unsafe_Pointer)0x0;
  prVar13 = (runtime_mapextra *)0x0;
  while (local_750 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  runtime::runtime_duffzero_0047433d(local_148);
  pmVar3 = (*((self->admManageApi).tab)->GetModelConfig)
                     ((self->admManageApi).data,param_2.tab,in_stack_fffffffffffff830,
                      in_stack_fffffffffffff840);
  runtime::runtime_duffcopy_00474628(local_148,auStackY_850 + 0x80);
  runtime::runtime_duffcopy_00474628(local_288,local_148);
  if (pmVar3 != (multireturn_app_internal_web_repository_api_repo_adm_manage_api_repo_adm_manage_api_entity_ModelConfigData_error_int_
                 *)0x0) {
    mVar18.~r1.data = (unsafe_Pointer)extraout_RBX;
    mVar18.~r1.tab = (error_itab *)pmVar3;
    mVar18.~r2 = extraout_RCX;
    mVar18.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar18;
  }
  if (local_24e == '\0') {
    if ((param_3.Model.len < 6) ||
       (cVar1 = runtime::runtime_memequal(param_3.Model.str,"360GPT",6), cVar1 == '\0')) {
      substr.len = 6;
      substr.str = "360gpt";
      iVar4 = strings::strings_Index(param_3.Model,substr);
      bVar12 = -1 < iVar4;
    }
    else {
      bVar12 = true;
    }
    if (bVar12) {
                    /* Unresolved local var: map[string]string sendTypeMap@[???]
                       Unresolved local var:
                       []app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       messsages@[???]
                       Unresolved local var:
                       app/internal/web/repository/api_repo/so_model_repo/so_model_entity.SoModelParams
                       param@[???] */
      local_5f0._0_8_ = pvVar7;
      unique0x10000b6a = prVar13;
      local_5e0 = pvVar7;
      prStack_5d8 = prVar13;
      local_5d0 = pvVar7;
      prStack_5c8 = prVar13;
      runtime::runtime_duffzero_0047434b(local_3c8);
      local_5e0 = local_398;
      uVar2 = runtime::runtime_fastrand();
      uStack_5e4 = uVar2;
      s.len = 4;
      s.str = "user";
      puVar5 = runtime::runtime_mapassign_faststr
                         (&map_string_string___Map_type,(runtime_hmap *)local_5f0,s);
      puVar5[1] = 4;
      *puVar5 = "user";
      s_00.len = 5;
      s_00.str = "model";
      puVar5 = runtime::runtime_mapassign_faststr
                         (&map_string_string___Map_type,(runtime_hmap *)local_5f0,s_00);
      puVar5[1] = 6;
      *puVar5 = &DAT_010f2512;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.Message
                       val@[???] */
      local_650 = param_3.Dialogue.len;
      uVar8 = 0;
      puVar9 = &runtime_zerobase;
      uVar10 = 0;
      iVar11 = 0;
      while (iVar11 < local_650) {
        local_660 = uVar8;
        local_638 = iVar11;
        local_630 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                     *)puVar9;
        local_5f8 = param_3.Dialogue.array;
        runtime::runtime_duffcopy_004746de(&local_5c0,param_3.Dialogue.array);
        runtime::runtime_duffzero_00474386(local_560);
        local_640 = uVar10 + 1;
        puVar5 = runtime::runtime_mapaccess1_faststr
                           (&map_string_string___Map_type,(runtime_hmap *)local_5f0,local_5c0);
        local_548 = puVar5[1];
        local_550 = *puVar5;
        local_540 = local_5b0;
        local_538 = local_5a8;
        if (local_660 < local_640) {
          _Var15 = runtime::runtime_growslice
                             (local_630,local_640,local_660,1,
                              &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity
                               ::
                               app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message___Struct_type
                               .Type);
          uVar8 = _Var15.cap;
          uVar10 = _Var15.len;
          puVar9 = (uintptr *)_Var15.array;
        }
        else {
          puVar9 = (uintptr *)local_630;
          uVar8 = local_660;
          uVar10 = local_640;
        }
        runtime::runtime_duffcopy_004746de
                  ((app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                    *)((int)puVar9 + (uVar10 - 1) * 0x70),&local_550);
        param_3.Dialogue.array = local_5f8 + 1;
        iVar11 = local_638 + 1;
      }
      local_4e0 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)0x0;
      runtime::runtime_duffcopy_004746c2(&local_4d8,&DAT_01b0a350);
      if (param_3.MaxTokens != (int *)0x0) {
        if (*param_3.MaxTokens - 1U < 0x800) {
          local_4c8 = *param_3.MaxTokens;
        }
      }
      local_4e0 = (app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_Message
                   *)puVar9;
      local_4d8 = uVar10;
      local_4d0 = uVar8;
      pvVar7 = runtime::runtime_convT
                         (&app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                           app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
                           .Type,&local_4e0);
      v_00.data = pvVar7;
      v_00.tab = (interface____itab *)
                 &app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                  app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
      ;
      mVar16 = encoding/json::encoding_json_Marshal(v_00);
      local_628 = mVar16.~r1.data;
      local_658 = mVar16.~r1.tab;
      iVar4 = mVar16.~r0.cap;
      v.data = mVar16.~r0.len;
      puVar6 = mVar16.~r0.array;
      if (local_658 != (error_itab *)0x0) {
        sVar14 = (*local_658->Error)(local_628);
        local_650 = sVar14.len;
        local_618 = sVar14.str;
        local_610 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
        (*local_610)[0].tab = (interface____itab *)&string___String_type;
        (*local_610)[0].data = &gostr_marshal_model_template_param_err;
        val.len = local_650;
        val.str = local_618;
        pvVar7 = runtime::runtime_convTstring(val);
        (*local_610)[1].tab = (interface____itab *)&string___String_type;
        (*local_610)[1].data = pvVar7;
        pvVar7 = runtime::runtime_convT
                           (&app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                             app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
                             .Type,&local_4e0);
        (*local_610)[2].tab =
             (interface____itab *)
             &app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
              app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModelParams___Struct_type
        ;
        (*local_610)[2].data = pvVar7;
        args_00.len = 3;
        args_00.array = (interface___ *)local_610;
        args_00.cap = 3;
        app/internal/pkg/log::app_internal_pkg_log_Error
                  ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args_00);
        mVar20.~r1.data = local_628;
        mVar20.~r1.tab = local_658;
        mVar20.~r2 = 0x2788;
        mVar20.~r0 = (encoding_json_RawMessage)ZEXT824(0);
        return mVar20;
      }
    }
    else {
      iVar4 = 0;
      v.data = 0;
      puVar6 = (uint8 *)0x0;
    }
    goto LAB_00e15c4a;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/so_model_repo/so_model_entity.SoModel10BParams
                       param@[???] */
  val_00.array = runtime::runtime_newobject(&_9_uint8___Array_type.Type);
  *(uint8 *)((int)val_00.array + 0) = 0x5b;
  *(uint8 *)((int)val_00.array + 1) = 0x22;
  *(uint8 *)((int)val_00.array + 2) = 0x3c;
  *(uint8 *)((int)val_00.array + 3) = 0x65;
  *(uint8 *)((int)val_00.array + 4) = 0x6f;
  *(uint8 *)((int)val_00.array + 5) = 100;
  *(uint8 *)((int)val_00.array + 6) = 0x3e;
  *(uint8 *)((int)val_00.array + 7) = 0x22;
  (*val_00.array)[8] = 0x5d;
  runtime::runtime_duffcopy_004746a6(&local_448,&DAT_01b0b770);
  local_448 = param_3.Dialogue.array;
  local_440 = param_3.Dialogue.len;
  local_438 = param_3.Dialogue.cap;
  val_00.len = 9;
  val_00.cap = 9;
  local_3e8 = runtime::runtime_convTslice(val_00);
  local_3f0 = &encoding/json::encoding_json_RawMessage___Slice_type;
  if (param_3.Model.len < 0x23) {
    cVar1 = '\0';
  }
  else {
    cVar1 = runtime::runtime_memequal(param_3.Model.str,"text-360gpt-turbo-safegen-2k-231113",0x23);
  }
  if (cVar1 == '\0') {
    if (param_3.Model.len < 0x23) {
      cVar1 = '\0';
    }
    else {
      cVar1 = runtime::runtime_memequal
                        (param_3.Model.str,"360gpt-pro-responsibility-2k-240116",0x23);
    }
  }
  else {
    cVar1 = '\x01';
  }
  if (cVar1 == '\0') {
    if (param_3.Model.len < 0x1f) {
      cVar1 = '\0';
    }
    else {
      cVar1 = runtime::runtime_memequal(param_3.Model.str,"360gpt-turbo-32k-responsibility",0x1f);
    }
    if (cVar1 != '\0') goto LAB_00e15a4a;
  }
  else {
LAB_00e15a4a:
    local_418 = 0x3fb999999999999a;
    local_410 = 0x3fc999999999999a;
  }
  val_01.len = local_260;
  val_01.array = (uint8 *)local_268;
  if ((local_260 != 2) || (*local_268 != 0x5d5b)) {
    val_01.cap = local_258;
    local_3e8 = runtime::runtime_convTslice(val_01);
    local_3f0 = &encoding/json::encoding_json_RawMessage___Slice_type;
  }
  if (param_3.MaxTokens != (int *)0x0) {
    local_400 = *param_3.MaxTokens;
  }
  if (param_3.Stream != (bool *)0x0) {
    local_3f8 = *param_3.Stream;
  }
  pvVar7 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                       app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModel10BParams___Struct_type
                       .Type,&local_448);
  v.data = pvVar7;
  v.tab = (interface____itab *)
          &app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
           app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModel10BParams___Struct_type
  ;
  mVar16 = encoding/json::encoding_json_Marshal(v);
  local_628 = mVar16.~r1.data;
  local_658 = mVar16.~r1.tab;
  iVar4 = mVar16.~r0.cap;
  v.data = mVar16.~r0.len;
  puVar6 = mVar16.~r0.array;
  if (local_658 != (error_itab *)0x0) {
    sVar14 = (*local_658->Error)(local_628);
    local_650 = sVar14.len;
    local_618 = sVar14.str;
    local_620 = runtime::runtime_newobject(&_3_interface______Array_type.Type);
    (*local_620)[0].tab = (interface____itab *)&string___String_type;
    (*local_620)[0].data = &gostr_marshal_model_template_param_err;
    sVar14.len = local_650;
    sVar14.str = local_618;
    pvVar7 = runtime::runtime_convTstring(sVar14);
    (*local_620)[1].tab = (interface____itab *)&string___String_type;
    (*local_620)[1].data = pvVar7;
    pvVar7 = runtime::runtime_convT
                       (&app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
                         app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModel10BParams___Struct_type
                         .Type,&local_448);
    (*local_620)[2].tab =
         (interface____itab *)
         &app/internal/web/repository/api_repo/so_model_repo/so_model_entity::
          app_internal_web_repository_api_repo_so_model_repo_so_model_entity_SoModel10BParams___Struct_type
    ;
    (*local_620)[2].data = pvVar7;
    args.len = 3;
    args.array = (interface___ *)local_620;
    args.cap = 3;
    app/internal/pkg/log::app_internal_pkg_log_Error
              ((v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context)param_2,args);
    mVar17.~r1.data = local_628;
    mVar17.~r1.tab = local_658;
    mVar17.~r2 = 0x2788;
    mVar17.~r0 = (encoding_json_RawMessage)ZEXT824(0);
    return mVar17;
  }
LAB_00e15c4a:
  mVar19.~r0.len = v.data;
  mVar19.~r0.array = puVar6;
  mVar19.~r0.cap = iVar4;
  mVar19.~r1.tab = (error_itab *)0x0;
  mVar19.~r1.data = (unsafe_Pointer)0x0;
  mVar19.~r2 = 0;
  return mVar19;
}

