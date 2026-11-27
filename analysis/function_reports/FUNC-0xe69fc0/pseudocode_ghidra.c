// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForImagesExtractImageFeature.func1  (FUNC-0xe69fc0, entry 0xe69fc0)


/* WARNING: Removing unreachable block (ram,0x00e6a0c9) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).ParamValidateForImagesExtractImageFeature.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f3780 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:1321
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).ParamValidateForImagesExtractImageFeature.func1(struct?
   {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__ParamValidateForImagesExtractImageFeature_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  int in_RAX;
  runtime_hmap *h;
  string (*pasVar1) [1];
  undefined8 *puVar2;
  string *psVar3;
  unsafe_Pointer pvVar4;
  undefined8 in_RBX;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined1 auVar7 [16];
  string sVar8;
  multireturn_int_int_string_ mVar9;
  string a1;
  string s;
  int iStack0000000000000008;
  undefined8 uStack0000000000000010;
  char *local_30;
  string local_28;
  string local_18;
  
  uVar5 = 0;
  uVar6 = 0;
  iStack0000000000000008 = in_RAX;
  uStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_30 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  mVar9 = app_internal_router_middleware___middleware__checkParamForImagesExtractImageFeature
                    (_context->X0);
  if (mVar9.~r0 == 200) {
    return;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
  auVar7 = (**(code **)(iStack0000000000000008 + 0x168))(uStack0000000000000010);
  h = (runtime_hmap *)(**(code **)(auVar7._0_8_ + 0x28))(auVar7._8_8_);
  sVar8.len = 0xc;
  sVar8.str = "Content-Type";
  sVar8 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar8);
  local_30 = sVar8.str;
  pasVar1 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*pasVar1)[0].len = 0x1f;
  (*pasVar1)[0].str = "application/json; charset=utf-8";
  s.len = sVar8.len;
  s.str = local_30;
  puVar2 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,h,s);
  puVar2[1] = 1;
  puVar2[2] = 1;
  *puVar2 = pasVar1;
  sVar8 = strconv::strconv_FormatInt(mVar9.~r1,10);
  psVar3 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      mVar9.~r1);
  local_18.len = uVar6;
  local_18.str = (char *)uVar5;
  a1.len = 1;
  a1.str = ":";
  local_28 = sVar8;
  local_18 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,*psVar3,a1,(string)mVar9.~r2);
  pvVar4 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_28);
  (**(code **)(iStack0000000000000008 + 0x28))
            (uStack0000000000000010,mVar9.~r0,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar4);
  return;
}

