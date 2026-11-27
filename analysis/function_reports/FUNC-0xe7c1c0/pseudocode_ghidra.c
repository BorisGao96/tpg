// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1  (FUNC-0xe7c1c0, entry 0xe7c1c0)


/* WARNING: Removing unreachable block (ram,0x00e7c348) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f4208 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3205
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1(struct? {8, 8})
   ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__ParamValidateForModerations_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  app_internal_router_middleware_middleware *self;
  int in_RAX;
  undefined8 *puVar1;
  string *psVar2;
  unsafe_Pointer pvVar3;
  undefined8 in_RBX;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined1 auVar6 [16];
  string sVar7;
  time_Time tVar8;
  multireturn_int_int_string_ mVar9;
  string a1;
  string s;
  int iStack0000000000000008;
  undefined8 uStack0000000000000010;
  runtime_hmap *local_68;
  string (*local_60) [1];
  char *local_58;
  string local_50;
  string local_40;
  code *local_30;
  uint64 uStack_28;
  int64 local_20;
  time_Location *ptStack_18;
  code **local_10;
  
  uVar4 = 0;
  uVar5 = 0;
  iStack0000000000000008 = in_RAX;
  uStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_68 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  self = _context->X0;
  local_10 = (code **)uVar4;
  tVar8 = time::time_Now();
  ptStack_18 = tVar8.loc;
  local_20 = tVar8.ext;
  uStack_28 = tVar8.wall;
  local_30 = app_internal_router_middleware___middleware__ParamValidateForModerations_func1_1;
  local_10 = &local_30;
  mVar9 = app_internal_router_middleware___middleware__checkParamForModerations(self);
  if (mVar9.~r0 == 200) {
    (**local_10)();
    return;
  }
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
  auVar6 = (**(code **)(iStack0000000000000008 + 0x168))(uStack0000000000000010);
  local_68 = (runtime_hmap *)(**(code **)(auVar6._0_8_ + 0x28))(auVar6._8_8_);
  sVar7.len = 0xc;
  sVar7.str = "Content-Type";
  sVar7 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar7);
  local_58 = sVar7.str;
  local_60 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_60)[0].len = 0x1f;
  (*local_60)[0].str = "application/json; charset=utf-8";
  s.len = sVar7.len;
  s.str = local_58;
  puVar1 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_68,s);
  puVar1[1] = 1;
  puVar1[2] = 1;
  *puVar1 = local_60;
  sVar7 = strconv::strconv_FormatInt(mVar9.~r1,10);
  psVar2 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      mVar9.~r1);
  local_40.len = uVar5;
  local_40.str = (char *)uVar4;
  a1.len = 1;
  a1.str = ":";
  local_50 = sVar7;
  local_40 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,*psVar2,a1,(string)mVar9.~r2);
  pvVar3 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_50);
  (**(code **)(iStack0000000000000008 + 0x28))
            (uStack0000000000000010,mVar9.~r0,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar3);
  (**local_10)();
  return;
}

