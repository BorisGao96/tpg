// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: main::main.main.func2  (FUNC-0xeaa0a0, entry 0xeaa0a0)


/* WARNING: Removing unreachable block (ram,0x00eaa1b5) */
/* DWARF original prototype: void main.main.func2(void)
   Golang function info: {@address 021f8218 "Flags: []"}
   Golang source: /go/src/app/main.go:64
   Golang stacktrace signature: func main.main.func2() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void main::main_main_func2(struct___F_uintptr__X0__http_Server__X1__zap_Logger__ *_context)

{
  net_http_Server *self;
  go_uber_org_zap_Logger *self_00;
  go_uber_org_zap_zapcore_Field (*pagVar1) [1];
  char *pcVar2;
  int64 iVar3;
  context_Context parent;
  error eVar4;
  multireturn_context_Context_context_CancelFunc___ mVar5;
  string sVar6;
  string sVar7;
  __go_uber_org_zap_zapcore_Field _Var8;
  undefined8 local_80;
  runtime__type *local_60;
  unsafe_Pointer pvStack_58;
  char *local_50;
  int iStack_48;
  undefined8 local_40;
  int64 iStack_38;
  char *local_30;
  int64 iStack_28;
  runtime__type *local_20;
  unsafe_Pointer pvStack_18;
  context_CancelFunc *local_10;
  
  pcVar2 = (char *)0x0;
  iVar3 = 0;
                    /* Unresolved local var: net/http.Server * server@[???]
                       Unresolved local var: go.uber.org/zap.Logger * loggers@[???]
                       Unresolved local var: context.CancelFunc * * cancel@[???]
                       Unresolved local var: context.Context ctx@[???] */
  while (&local_60 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  self = _context->X0;
  self_00 = _context->X1;
  parent.data = &runtime_zerobase;
  parent.tab = (context_Context_itab *)
               &context::context_backgroundCtx__implements__context_Context__itab;
  local_10 = (context_CancelFunc *)pcVar2;
  mVar5 = context::context_WithTimeout(parent,10000000000);
  local_10 = mVar5.~r1;
                    /* Unresolved local var: error err@[???] */
  eVar4 = net/http::net_http___Server__Shutdown(self,mVar5.~r0);
  if (eVar4.tab == (error_itab *)0x0) {
    sVar7.len = 0x17;
    sVar7.str = "server shutdown success";
    go.uber.org/zap::go_uber_org_zap___Logger__Info
              (self_00,sVar7,(__go_uber_org_zap_zapcore_Field)ZEXT824(0));
  }
  else {
    local_80 = CONCAT71((int7)((uint)pcVar2 >> 8),0x1a);
    local_60 = (eVar4.tab)->_type;
    local_50 = "error";
    iStack_48 = 5;
    local_40 = local_80;
    pvStack_58 = eVar4.data;
    iStack_38 = iVar3;
    local_30 = pcVar2;
    iStack_28 = iVar3;
    local_20 = local_60;
    pvStack_18 = eVar4.data;
    pagVar1 = runtime::runtime_newobject
                        (&go.uber.org/zap/zapcore::_1_go_uber_org_zap_zapcore_Field___Array_type.
                          Type);
    (*pagVar1)[0].Key.str = local_50;
    (*pagVar1)[0].Key.len = iStack_48;
    *(undefined8 *)&(*pagVar1)[0].Type = local_40;
    (*pagVar1)[0].Integer = iStack_38;
    (*pagVar1)[0].String.str = local_30;
    (*pagVar1)[0].String.len = iStack_28;
    (*pagVar1)[0].Interface.tab = (interface____itab *)local_20;
    (*pagVar1)[0].Interface.data = pvStack_18;
    sVar6.len = 0x13;
    sVar6.str = "server shutdown err";
    _Var8.len = 1;
    _Var8.array = *pagVar1;
    _Var8.cap = 1;
    go.uber.org/zap::go_uber_org_zap___Logger__Error(self_00,sVar6,_Var8);
  }
  (*local_10->F)((context_CancelFunc *)local_10->F);
  return;
}

