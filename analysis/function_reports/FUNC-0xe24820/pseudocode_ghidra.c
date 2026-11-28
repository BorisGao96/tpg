// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/service/chat_service::app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1.1  (FUNC-0xe24820, entry 0xe24820)


/* DWARF original prototype: void
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1.1(void)
   Golang function info: {@address 021e9ad0 "Flags: []"}
   Golang source: /go/src/app/internal/web/service/chat_service/service_completions.go:4278
   Golang stacktrace signature: func
   app/internal/web/service/chat_service.(*service).processSensitiveAnswerNewForNotStream.func1.1()
   ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*service)
   processSensitiveAnswerNewForNotStream.func1.1(???) ???
   Golang method in type *service */

void app/internal/web/service/chat_service::
     app_internal_web_service_chat_service___service__processSensitiveAnswerNewForNotStream_func1_1
               (void *self)

{
  go_uber_org_zap_SugaredLogger *self_00;
  int unaff_RDX;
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
                    /* Unresolved local var: sync.WaitGroup * &wg@[???] */
  while (&pvStack_20 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack(self);
  }
  sync::sync___WaitGroup__Add(*(sync_WaitGroup **)(unaff_RDX + 8),-1);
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

