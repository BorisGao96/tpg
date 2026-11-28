// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ModelDispatch.func1  (FUNC-0xe5c020, entry 0xe5c020)


/* WARNING: Removing unreachable block (ram,0x00e5c1e8) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).ModelDispatch.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f24c0 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_model_dispatch.go:22
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).ModelDispatch.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__ModelDispatch_func1
               (struct___F_uintptr__X0__middleware_middleware__ *_context)

{
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_00;
  app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse
  errRes;
  runtime_itab *in_RAX;
  int httpCode;
  time_Duration tVar1;
  unsafe_Pointer pvVar2;
  undefined8 *puVar3;
  string *psVar4;
  void *in_RBX;
  uint64 key;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined1 auVar7 [16];
  string sVar8;
  string val;
  time_Time tVar9;
  time_Time self;
  multireturn_int_int_string_ mVar10;
  string a1;
  time_Time tVar11;
  string s;
  string a2;
  runtime_itab *prStack0000000000000008;
  void *pvStack0000000000000010;
  int64 local_80;
  char *local_78;
  go_uber_org_zap_SugaredLogger *local_70;
  uint8 *local_68;
  app_internal_router_middleware_middleware *local_60;
  runtime_hmap *local_58;
  string (*local_50) [1];
  char *local_48;
  time_Location *local_40;
  internal_abi_Type *local_38;
  unsafe_Pointer pvStack_30;
  char *local_28;
  int iStack_20;
  char *local_18;
  int iStack_10;
  
  uVar5 = 0;
  uVar6 = 0;
  prStack0000000000000008 = in_RAX;
  pvStack0000000000000010 = in_RBX;
                    /* Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int httpCode@[???]
                       Unresolved local var: int errCode@[???]
                       Unresolved local var: string reason@[???]
                       Unresolved local var: uint8 * ~R0.ptr@[???]
                       Unresolved local var: int ~R0.len@[???] */
  while (&local_80 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_60 = _context->X0;
  tVar9 = time::time_Now();
  local_40 = tVar9.loc;
  local_80 = tVar9.ext;
  mVar10 = app_internal_router_middleware___middleware__doModelDispatch(local_60);
  local_68 = mVar10.~r2.str;
  key = mVar10.~r1;
  httpCode = mVar10.~r0;
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.OpenaiNotStreamErrorResponse
                       errRes@[???] */
  self = time::time_Now();
  tVar11.ext = local_80;
  tVar11.wall = tVar9.wall;
  tVar11.loc = (time_Location *)local_40;
  tVar1 = time::time_Time_Sub((time_Time)self,tVar11);
  pvVar2 = runtime::runtime_convT64(tVar1 / 1000000);
  (**(code **)&prStack0000000000000008[0xb].hash)
            (pvStack0000000000000010,"model_dispatch_cost",0x13,&int64___Int64_type,pvVar2);
  if (httpCode == 200) {
    return;
  }
  auVar7 = (*(code *)prStack0000000000000008[0xb]._type)(pvStack0000000000000010);
  local_58 = (runtime_hmap *)(**(code **)(auVar7._0_8_ + 0x28))(auVar7._8_8_);
  sVar8.len = 0xc;
  sVar8.str = "Content-Type";
  sVar8 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar8);
  local_48 = sVar8.str;
  local_50 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_50)[0].len = 0x1f;
  (*local_50)[0].str = "application/json; charset=utf-8";
  s.len = sVar8.len;
  s.str = local_48;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_58,s);
  puVar3[1] = 1;
  puVar3[2] = 1;
  *puVar3 = local_50;
  sVar8 = strconv::strconv_FormatInt(key,10);
  local_78 = sVar8.str;
  psVar4 = runtime::runtime_mapaccess1_fast64
                     (&map_int_string___Map_type,(runtime_hmap *)app_internal_web_code_codeText,key)
  ;
  local_28 = local_78;
  a1.len = 1;
  a1.str = ":";
  a2.len = mVar10.~r2.len;
  a2.str = (char *)local_68;
  iStack_20 = sVar8.len;
  local_18 = (char *)uVar5;
  iStack_10 = uVar6;
  sVar8 = runtime::runtime_concatstring3((runtime_tmpBuf *)0x0,*psVar4,a1,a2);
  local_18 = sVar8.str;
  iStack_10 = sVar8.len;
  c.data = pvStack0000000000000010;
  c.tab = prStack0000000000000008;
  local_70 = (go_uber_org_zap_SugaredLogger *)
             app/internal/pkg/log::app_internal_pkg_log_NewLogger(c);
  errRes.Error.Code.len = iStack_20;
  errRes.Error.Code.str = (uint8 *)local_28;
  errRes.Error.Message.str = (uint8 *)local_18;
  errRes.Error.Message.len = iStack_10;
  c_00.data = pvStack0000000000000010;
  c_00.tab = prStack0000000000000008;
  val = app_internal_router_middleware_getCompletionTraceLogData(c_00,httpCode,key,errRes);
  local_38 = (internal_abi_Type *)uVar5;
  pvStack_30 = (unsafe_Pointer)uVar6;
  pvStack_30 = runtime::runtime_convTstring((string)val);
  local_38 = &string___String_type;
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(local_70);
  pvVar2 = runtime::runtime_convT
                     (&app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
                       app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
                       .Type,&local_28);
  (*(code *)prStack0000000000000008[1]._type)
            (pvStack0000000000000010,httpCode,
             &app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity::
              app_internal_web_repository_api_repo_openai_model_repo_openai_model_entity_OpenaiNotStreamErrorResponse___Struct_type
             ,pvVar2);
  return;
}

