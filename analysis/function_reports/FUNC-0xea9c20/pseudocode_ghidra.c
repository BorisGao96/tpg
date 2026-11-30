// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: main::main.main.func4  (FUNC-0xea9c20, entry 0xea9c20)


/* WARNING: Removing unreachable block (ram,0x00ea9cf4) */
/* DWARF original prototype: void main.main.func4(void)
   Golang function info: {@address 021f8188 "Flags: []"}
   Golang source: /go/src/app/main.go:93
   Golang stacktrace signature: func main.main.func4() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void main::main_main_func4(struct___F_uintptr__X0__router_Server__X1__zap_Logger__ *_context)

{
  app_internal_pkg_cache_Repo_itab *paVar1;
  go_uber_org_zap_Logger *self;
  go_uber_org_zap_zapcore_Field (*pagVar2) [1];
  char *pcVar3;
  int64 iVar4;
  error eVar5;
  string sVar6;
  string sVar7;
  __go_uber_org_zap_zapcore_Field _Var8;
  undefined8 local_78;
  char *local_48;
  int iStack_40;
  undefined8 local_38;
  int64 iStack_30;
  char *local_28;
  int64 iStack_20;
  runtime__type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: app/internal/router.Server * s@[???]
                       Unresolved local var: go.uber.org/zap.Logger * loggers@[???] */
  pcVar3 = (char *)0x0;
  iVar4 = 0;
  while (&local_48 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  paVar1 = (_context->X0->Cache).tab;
  if (paVar1 != (app_internal_pkg_cache_Repo_itab *)0x0) {
                    /* Unresolved local var: error err@[???] */
    self = _context->X1;
    eVar5 = (*paVar1->Close)((_context->X0->Cache).data);
    pvStack_10 = eVar5.data;
    if (eVar5.tab == (error_itab *)0x0) {
      sVar7.len = 0x13;
      sVar7.str = "cache close success";
      go.uber.org/zap::go_uber_org_zap___Logger__Info
                (self,sVar7,(__go_uber_org_zap_zapcore_Field)ZEXT824(0));
    }
    else {
      local_78 = CONCAT71((int7)((uint)pcVar3 >> 8),0x1a);
      local_18 = (eVar5.tab)->_type;
      local_48 = "error";
      iStack_40 = 5;
      local_38 = local_78;
      iStack_30 = iVar4;
      local_28 = pcVar3;
      iStack_20 = iVar4;
      pagVar2 = runtime::runtime_newobject
                          (&go.uber.org/zap/zapcore::_1_go_uber_org_zap_zapcore_Field___Array_type.
                            Type);
      (*pagVar2)[0].Key.str = local_48;
      (*pagVar2)[0].Key.len = iStack_40;
      *(undefined8 *)&(*pagVar2)[0].Type = local_38;
      (*pagVar2)[0].Integer = iStack_30;
      (*pagVar2)[0].String.str = local_28;
      (*pagVar2)[0].String.len = iStack_20;
      (*pagVar2)[0].Interface.tab = (interface____itab *)local_18;
      (*pagVar2)[0].Interface.data = pvStack_10;
      sVar6.len = 0xf;
      sVar6.str = "cache close err";
      _Var8.len = 1;
      _Var8.array = *pagVar2;
      _Var8.cap = 1;
      go.uber.org/zap::go_uber_org_zap___Logger__Error(self,sVar6,_Var8);
    }
  }
  return;
}

