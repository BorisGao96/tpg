// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelRedirectForEvaluate.func1  (FUNC-0xe5dfe0, entry 0xe5dfe0)


/* WARNING: Removing unreachable block (ram,0x00e5e18d) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).ModelRedirectForEvaluate.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f2720 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_model_redirect.go:94
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).ModelRedirectForEvaluate.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__ModelRedirectForEvaluate_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  int in_RAX;
  time_Duration tVar1;
  unsafe_Pointer pvVar2;
  undefined8 *puVar3;
  string *psVar4;
  undefined8 in_RBX;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined1 auVar7 [16];
  string sVar8;
  time_Time tVar9;
  time_Time self;
  multireturn_int_int_string_ mVar10;
  string a1;
  time_Time tVar11;
  string s;
  int iStack0000000000000008;
  undefined8 uStack0000000000000010;
  app_internal_router_middleware_middleware *local_88;
  runtime_hmap *local_80;
  string (*local_78) [1];
  char *local_70;
  time_Location *local_68;
  undefined8 local_60;
  undefined8 uStack_58;
  undefined *local_28;
  undefined8 local_20;
  string local_18;
  
  uVar5 = 0;
  uVar6 = 0;
  iStack0000000000000008 = in_RAX;
  uStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string reason@[???] */
  while (&local_78 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_88 = _context->X0;
  tVar9 = time::time_Now();
  local_68 = tVar9.loc;
  mVar10 = app_internal_router_middleware___middleware__doModelRedirectForEvaluate(local_88);
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiForEvaluateResponse
                       errRes@[???] */
  self = time::time_Now();
  tVar11.loc = (time_Location *)local_68;
  tVar11.wall = tVar9.wall;
  tVar11.ext = tVar9.ext;
  tVar1 = time::time_Time_Sub((time_Time)self,tVar11);
  pvVar2 = runtime::runtime_convT64(tVar1 / 1000000);
  (**(code **)(iStack0000000000000008 + 0x170))
            (uStack0000000000000010,"model_redirect_cost",0x13,&int64___Int64_type,pvVar2);
  if (mVar10.~r0 == 200) {
    return;
  }
  auVar7 = (**(code **)(iStack0000000000000008 + 0x168))(uStack0000000000000010);
  local_80 = (runtime_hmap *)(**(code **)(auVar7._0_8_ + 0x28))(auVar7._8_8_);
  sVar8.len = 0xc;
  sVar8.str = "Content-Type";
  sVar8 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar8);
  local_70 = sVar8.str;
  local_78 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_78)[0].len = 0x1f;
  (*local_78)[0].str = "application/json; charset=utf-8";
  s.len = sVar8.len;
  s.str = local_70;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_80,s);
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_78;
  psVar4 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,
                      mVar10.~r1);
  sVar8 = *psVar4;
  local_60 = uVar5;
  uStack_58 = uVar6;
  runtime::runtime_duffzero_00474390(&local_88);
  local_28 = &DAT_010f2500;
  local_20 = 6;
  a1.len = 1;
  a1.str = ":";
  local_18 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,sVar8,a1,(string)mVar10.~r2);
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
                       .Type,&local_60);
  (**(code **)(iStack0000000000000008 + 0x28))
            (uStack0000000000000010,200,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiForEvaluateResponse___Struct_type
             ,pvVar2);
  return;
}

