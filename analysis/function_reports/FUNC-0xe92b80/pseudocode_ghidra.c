// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ProcessWebSearch.func1  (FUNC-0xe92b80, entry 0xe92b80)


/* WARNING: Removing unreachable block (ram,0x00e92d29) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).ProcessWebSearch.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f59c0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:54
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).ProcessWebSearch.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__ProcessWebSearch_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  app_internal_router_middleware_middleware *self;
  int in_RAX;
  time_Duration tVar1;
  unsafe_Pointer pvVar2;
  runtime_hmap *h;
  string (*pasVar3) [1];
  undefined8 *puVar4;
  undefined8 in_RBX;
  undefined1 auVar5 [16];
  string sVar6;
  time_Time tVar7;
  time_Time self_00;
  multireturn_int_int_string_ mVar8;
  time_Time tVar9;
  string s;
  int iStack0000000000000008;
  undefined8 uStack0000000000000010;
  char *local_38;
  time_Location *local_30;
  string local_28;
  uint8 *local_18;
  int iStack_10;
  
  iStack0000000000000008 = in_RAX;
  uStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string reason@[???] */
  while (&local_38 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  self = _context->X0;
  tVar7 = time::time_Now();
  local_30 = tVar7.loc;
  mVar8 = app_internal_router_middleware___middleware__doProcessWebSearch(self);
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
  self_00 = time::time_Now();
  tVar9.loc = (time_Location *)local_30;
  tVar9.wall = tVar7.wall;
  tVar9.ext = tVar7.ext;
  tVar1 = time::time_Time_Sub((time_Time)self_00,tVar9);
  pvVar2 = runtime::runtime_convT64(tVar1 / 1000000);
  (**(code **)(iStack0000000000000008 + 0x170))
            (uStack0000000000000010,"process_web_search_cost",0x17,&int64___Int64_type,pvVar2);
  if (mVar8.~r0 == 200) {
    return;
  }
  auVar5 = (**(code **)(iStack0000000000000008 + 0x168))(uStack0000000000000010);
  h = (runtime_hmap *)(**(code **)(auVar5._0_8_ + 0x28))(auVar5._8_8_);
  sVar6.len = 0xc;
  sVar6.str = "Content-Type";
  sVar6 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar6);
  local_38 = sVar6.str;
  pasVar3 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*pasVar3)[0].len = 0x1f;
  (*pasVar3)[0].str = "application/json; charset=utf-8";
  s.len = sVar6.len;
  s.str = local_38;
  puVar4 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,h,s);
  puVar4[1] = 1;
  puVar4[2] = 1;
  *puVar4 = pasVar3;
  local_28 = strconv::strconv_FormatInt(mVar8.~r1,10);
  local_18 = mVar8.~r2.str;
  iStack_10 = mVar8.~r2.len;
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_28);
  (**(code **)(iStack0000000000000008 + 0x28))
            (uStack0000000000000010,mVar8.~r0,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar2);
  return;
}

