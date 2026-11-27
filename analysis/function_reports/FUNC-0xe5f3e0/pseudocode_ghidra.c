// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForEvaluate.func1  (FUNC-0xe5f3e0, entry 0xe5f3e0)


/* WARNING: Removing unreachable block (ram,0x00e5f4d9) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).ParamValidateForEvaluate.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f29e0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:76
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).ParamValidateForEvaluate.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__ParamValidateForEvaluate_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  int in_RAX;
  undefined8 *puVar1;
  string *psVar2;
  unsafe_Pointer pvVar3;
  undefined8 in_RBX;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined1 auVar6 [16];
  string sVar7;
  multireturn_int_int_string_ mVar8;
  string a1;
  string s;
  string a2;
  int iStack0000000000000008;
  undefined8 uStack0000000000000010;
  int local_88;
  uint8 *local_80;
  runtime_hmap *local_78;
  string (*local_70) [1];
  char *local_68;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined1 local_50 [40];
  undefined *local_28;
  undefined8 local_20;
  string local_18;
  
  uVar4 = 0;
  uVar5 = 0;
  iStack0000000000000008 = in_RAX;
  uStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string reason@[???] */
  while (local_50 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  mVar8 = app_internal_router_middleware___middleware__checkParamForEvaluate(_context->X0);
  local_80 = mVar8.~r2.str;
  if (mVar8.~r1 == 0) {
    return;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
  auVar6 = (**(code **)(iStack0000000000000008 + 0x168))(uStack0000000000000010);
  local_78 = (runtime_hmap *)(**(code **)(auVar6._0_8_ + 0x28))(auVar6._8_8_);
  sVar7.len = 0xc;
  sVar7.str = "Content-Type";
  sVar7 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar7);
  local_88 = sVar7.len;
  local_68 = sVar7.str;
  local_70 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_70)[0].len = 0x1f;
  (*local_70)[0].str = "application/json; charset=utf-8";
  s.len = local_88;
  s.str = local_68;
  puVar1 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_78,s);
  puVar1[1] = 1;
  puVar1[2] = 1;
  *puVar1 = local_70;
  psVar2 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      mVar8.~r1);
  sVar7 = *psVar2;
  local_60 = uVar4;
  uStack_58 = uVar5;
  runtime::runtime_duffzero_00474390(&local_88);
  local_28 = &DAT_010f2500;
  local_20 = 6;
  a1.len = 1;
  a1.str = ":";
  a2.len = mVar8.~r2.len;
  a2.str = (char *)local_80;
  local_18 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,sVar7,a1,a2);
  pvVar3 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                       .Type,&local_60);
  (**(code **)(iStack0000000000000008 + 0x28))
            (uStack0000000000000010,200,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
             ,pvVar3);
  return;
}

