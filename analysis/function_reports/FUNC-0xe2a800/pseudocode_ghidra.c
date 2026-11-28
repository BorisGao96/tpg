// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1.1  (FUNC-0xe2a800, entry 0xe2a800)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1.1(void)
   Golang function info: {@address 021ea0c0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:653
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).doProcessQuestionForEvaluate.func1.1() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*service)
   doProcessQuestionForEvaluate.func1.1(???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__doProcessQuestionForEvaluate_func1_1
               (void *self)

{
  go_uber_org_zap_SugaredLogger *self_00;
  undefined8 uVar1;
  undefined8 uVar2;
  any aVar3;
  string val;
  __uint8 _Var4;
  void *self_spill;
  unsafe_Pointer pvStack_20;
  internal_abi_Type *local_18;
  unsafe_Pointer pvStack_10;
  
  uVar1 = 0;
  uVar2 = 0;
  while (&pvStack_20 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack_noctxt(self);
  }
                    /* Unresolved local var: interface_{} err@[???] */
  aVar3 = runtime::runtime_gorecover((uintptr)&self_spill);
  pvStack_20 = aVar3.data;
  if (aVar3.tab != (interface____itab *)0x0) {
    self_00 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    _Var4 = runtime/debug::runtime_debug_Stack();
    local_18 = (internal_abi_Type *)uVar1;
    pvStack_10 = (unsafe_Pointer)uVar2;
    val = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,_Var4.array,_Var4.len);
    pvStack_10 = runtime::runtime_convTstring(val);
    local_18 = &string___String_type;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(self_00);
  }
  return;
}

