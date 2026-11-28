// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func2  (FUNC-0xe9dfa0, entry 0xe9dfa0)


/* WARNING: Removing unreachable block (ram,0x00e9e1dc) */
/* WARNING: Removing unreachable block (ram,0x00e9e272) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func2(void)
   Golang function info: {@address 021f6068 "Flags: []"}
   Golang source:
   /go/src/app/internal/router/middleware/middle_process_web_search_and_retrieval.go:73
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).doProcessWebSearchAndRetrieval.func2() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__doProcessWebSearchAndRetrieval_func2
               (struct___F_uintptr__X0__chat_service_CompletionsParam__X1__chat_service_CompletionsParam__X2__error__X3__int__X4__middleware_middleware__X5_core_Context__X6_chan_bool__X7_chan_bool__
                *_context)

{
  string sVar1;
  bool bVar2;
  unsafe_Pointer pvVar3;
  multireturn_app_internal_web_service_chat_service_CompletionsParam_error_int_ *pmVar4;
  time_Duration tVar5;
  void *extraout_RAX;
  void *extraout_RAX_00;
  void *self;
  int extraout_RCX;
  unsafe_Pointer extraout_RBX;
  undefined8 uVar6;
  undefined8 uVar7;
  any v;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context ctx;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c;
  time_Time tVar8;
  multireturn___byte_error_ mVar9;
  any v_00;
  time_Time tVar10;
  undefined1 auStackY_690 [128];
  char *pcVar11;
  int in_stack_fffffffffffff9f8;
  interface___ in_stack_fffffffffffffa00;
  undefined1 local_590 [216];
  char *local_4b8;
  undefined1 local_4b0 [367];
  undefined1 local_341;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context_itab *local_340;
  uint64 local_330;
  int64 local_328;
  app_internal_router_middleware_middleware *local_320;
  chan_bool local_318;
  chan_bool local_310;
  unsafe_Pointer local_308;
  time_Location *local_2f0;
  int *local_2e8;
  app_internal_web_service_chat_service_CompletionsParam *local_2e0;
  app_internal_web_service_chat_service_CompletionsParam *local_2d8;
  error *local_2d0;
  int *local_2c8;
  char *local_2c0;
  undefined1 local_2b8 [296];
  undefined1 local_190 [40];
  char *local_168;
  undefined8 auStack_160 [42];
  undefined **local_10;
  
  uVar6 = 0;
  uVar7 = 0;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &reply@[???]
                       Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &replyRetrieval@[???]
                       Unresolved local var: error * &errRetrieval@[???]
                       Unresolved local var: int * &errCodeRetrieval@[???]
                       Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: chan_bool chRetrieveHit@[???]
                       Unresolved local var: chan_bool chRetrieve@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???]
                       Unresolved local var: []uint8 replyTmpJson@[???] */
  while (local_590 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_2d8 = _context->X0;
  local_320 = _context->X4;
  local_340 = (_context->X5).tab;
  local_308 = (_context->X5).data;
  local_2e0 = _context->X1;
  local_2e8 = &(local_2e0->Model).len;
  local_2d0 = _context->X2;
  local_2c8 = _context->X3;
  local_318 = _context->X6;
  local_310 = _context->X7;
  local_10 = &
             PTR_app_internal_router_middleware___middleware__doProcessWebSearchAndRetrieval_func2_1_019bfc90
  ;
  local_341 = 1;
  tVar8 = time::time_Now();
  local_2f0 = tVar8.loc;
  local_328 = tVar8.ext;
  local_330 = tVar8.wall;
  pvVar3 = runtime::runtime_convT
                     (&app/internal/web/service/chat_service::
                       app_internal_web_service_chat_service_CompletionsParam___Struct_type.Type,
                      local_2d8);
  v.data = pvVar3;
  v.tab = (interface____itab *)
          &app/internal/web/service/chat_service::
           app_internal_web_service_chat_service_CompletionsParam___Struct_type;
  mVar9 = encoding/json::encoding_json_Marshal(v);
  v_00.data = local_2e0;
  v_00.tab = (interface____itab *)
             &app/internal/web/service/chat_service::
              _app_internal_web_service_chat_service_CompletionsParam___Pointer_type;
  encoding/json::encoding_json_Unmarshal(mVar9.~r0,v_00);
  local_168 = (char *)uVar6;
  auStack_160[0] = uVar7;
  runtime::runtime_duffzero_00474334(local_190);
  pcVar11 = (local_2e0->Model).str;
  runtime::runtime_duffcopy_0047461a(auStackY_690 + 0x88,local_2e8);
  pmVar4 = app_internal_router_middleware___middleware__updateParamByRetrieval(local_320);
  local_168 = local_4b8;
  runtime::runtime_duffcopy_0047461a(auStack_160,local_4b0);
  local_2c0 = local_168;
  runtime::runtime_duffcopy_0047461a(local_2b8,auStack_160);
  (local_2e0->Model).str = local_2c0;
  runtime::runtime_duffcopy_0047461a(local_2e8,local_2b8);
  local_2d0->tab = (error_itab *)pmVar4;
  local_2d0->data = extraout_RBX;
  *local_2c8 = extraout_RCX;
  ctx.data = local_308;
  ctx.tab = (runtime_itab *)local_340;
  bVar2 = app/internal/pkg/util::app_internal_pkg_util_ContextIsNil(ctx);
  if (!bVar2) {
    tVar8 = time::time_Now();
    tVar10.ext = local_328;
    tVar10.wall = local_330;
    tVar10.loc = (time_Location *)local_2f0;
    tVar5 = time::time_Time_Sub((time_Time)tVar8,tVar10);
    runtime::runtime_convT64(tVar5 / 1000000);
    sVar1.len = in_stack_fffffffffffff9f8;
    sVar1.str = pcVar11;
    (*local_340->Set)(local_308,sVar1,in_stack_fffffffffffffa00);
  }
  c.data = local_308;
  c.tab = (runtime_itab *)local_340;
  bVar2 = app/internal/pkg/intid::app_internal_pkg_intid_IsRetrievalEmptyBool(c);
  if (bVar2) {
    runtime::runtime_chansend1(local_310,&runtime_gcbits__);
    self = extraout_RAX;
  }
  else {
    runtime::runtime_chansend1(local_318,&runtime_gcbits__);
    self = extraout_RAX_00;
  }
  local_341 = 0;
  app_internal_router_middleware___middleware__doProcessWebSearchAndRetrieval_func2_1(self);
  return;
}

