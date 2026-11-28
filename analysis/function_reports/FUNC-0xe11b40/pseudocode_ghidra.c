// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func2  (FUNC-0xe11b40, entry 0xe11b40)


/* WARNING: Removing unreachable block (ram,0x00e11e0e) */
/* WARNING: Removing unreachable block (ram,0x00e11d1c) */
/* WARNING: Removing unreachable block (ram,0x00e11de8) */
/* WARNING: Removing unreachable block (ram,0x00e11e4e) */
/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func2(void)
   Golang function info: {@address 021e91a0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:2481
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionNotStream.func2() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func2
               (struct___F_uintptr__X0__chat_service_CompletionsParam__X1__string__X2__error__X3__int__X4__chat_service_service__X5__core_context__X6__sync_Map__X7__chat_service_ErrorInfoStr__
                *_context)

{
  multireturn_app_internal_web_service_chat_service_CompletionsParam_string_error_int_ *pmVar1;
  time_Duration tVar2;
  unsafe_Pointer pvVar3;
  void *self;
  error_itab *extraout_RCX;
  int extraout_RBX;
  int extraout_RSI;
  unsafe_Pointer extraout_RDI;
  undefined8 uVar4;
  undefined8 uVar5;
  time_Time tVar6;
  interface___ iVar7;
  string sVar8;
  time_Time tVar9;
  undefined1 local_618 [120];
  undefined1 local_5a0 [216];
  char *local_4c8;
  undefined1 local_4c0 [375];
  undefined1 local_349;
  int64 local_338;
  uint64 local_330;
  app_internal_web_service_chat_service_service *local_328;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_context *local_320;
  time_Location *local_300;
  int *local_2f8;
  string *local_2f0;
  error *local_2e8;
  int *local_2e0;
  app_internal_web_service_chat_service_CompletionsParam *local_2d8;
  app_internal_web_service_chat_service_ErrorInfoStr *local_2d0;
  sync_Map *local_2c8;
  char *local_2c0;
  undefined8 auStack_2b8 [42];
  char *local_168;
  undefined1 local_160 [336];
  undefined **local_10;
  
  uVar4 = 0;
  uVar5 = 0;
                    /* Unresolved local var: app/internal/web/service/chat_service.CompletionsParam
                       * &params@[???]
                       Unresolved local var: string * &whiteAnswerSensitive@[???]
                       Unresolved local var: error * &tmpErrSensitive@[???]
                       Unresolved local var: int * &tmpErrCodeSensitive@[???]
                       Unresolved local var: app/internal/web/service/chat_service.service * s@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.context *
                       c@[???]
                       Unresolved local var: sync.Map * &dispatchMap@[???]
                       Unresolved local var: app/internal/web/service/chat_service.ErrorInfoStr *
                       &errorInfo@[???] */
  while (local_5a0 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_320 = _context->X5;
  local_328 = _context->X4;
  local_2d8 = _context->X0;
  local_2c8 = _context->X6;
  local_2f8 = &(local_2d8->Model).len;
  local_2e8 = _context->X2;
  local_2d0 = _context->X7;
  local_2f0 = _context->X1;
  local_2e0 = _context->X3;
  local_10 = &
             PTR_app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func2_1_019c09d8
  ;
  local_349 = 1;
  tVar6 = time::time_Now();
  local_300 = tVar6.loc;
  local_338 = tVar6.ext;
  local_330 = tVar6.wall;
  local_2c0 = (char *)uVar4;
  auStack_2b8[0] = uVar5;
  runtime::runtime_duffzero_00474334(&local_2e8);
  runtime::runtime_duffcopy_0047461a(local_618,local_2f8);
  pmVar1 = app_internal_web_service_chat_service___service__processSensitiveInput(local_328);
  local_2c0 = local_4c8;
  runtime::runtime_duffcopy_0047461a(auStack_2b8,local_4c0);
  local_168 = local_2c0;
  runtime::runtime_duffcopy_0047461a(local_160,auStack_2b8);
  (local_2d8->Model).str = local_168;
  runtime::runtime_duffcopy_0047461a(local_2f8,local_160);
  local_2f0->len = extraout_RBX;
  local_2f0->str = (char *)pmVar1;
  local_2e8->tab = extraout_RCX;
  local_2e8->data = extraout_RDI;
  *local_2e0 = extraout_RSI;
  if (local_2e8->tab != (error_itab *)0x0) {
    pvVar3 = local_2e8->data;
    (local_2d0->Error).tab = local_2e8->tab;
    (local_2d0->Error).data = pvVar3;
    local_2d0->ErrorCode = *local_2e0;
  }
  tVar6 = time::time_Now();
  tVar9.ext = local_338;
  tVar9.wall = local_330;
  tVar9.loc = (time_Location *)local_300;
  tVar2 = time::time_Time_Sub((time_Time)tVar6,tVar9);
  pvVar3 = runtime::runtime_convT64(tVar2 / 1000000);
  iVar7.data = pvVar3;
  iVar7.tab = (interface____itab *)&int64___Int64_type;
  sVar8.len = 0x14;
  sVar8.str = "sensitive_input_cost";
  github.com/gin-gonic/gin::github_com_gin_gonic_gin___Context__Set(local_320->ctx,sVar8,iVar7);
  local_349 = 0;
  app_internal_web_service_chat_service___service__doProcessQuestionNotStream_func2_1(self);
  return;
}

