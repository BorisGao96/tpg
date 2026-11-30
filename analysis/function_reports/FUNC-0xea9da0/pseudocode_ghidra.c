// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: main::main.main.func3  (FUNC-0xea9da0, entry 0xea9da0)


/* WARNING: Removing unreachable block (ram,0x00ea9ea2) */
/* WARNING: Removing unreachable block (ram,0x00ea9fe5) */
/* DWARF original prototype: void main.main.func3(void)
   Golang function info: {@address 021f81d0 "Flags: []"}
   Golang source: /go/src/app/main.go:76
   Golang stacktrace signature: func main.main.func3() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void main::main_main_func3(struct___F_uintptr__X0__router_Server__X1__zap_Logger__ *_context)

{
  app_internal_router_Server *paVar1;
  app_internal_pkg_db_Repo_itab *paVar2;
  go_uber_org_zap_Logger *self;
  go_uber_org_zap_zapcore_Field (*pagVar3) [1];
  char *pcVar4;
  int64 iVar5;
  error eVar6;
  string sVar7;
  string sVar8;
  string sVar9;
  string sVar10;
  __go_uber_org_zap_zapcore_Field _Var11;
  __go_uber_org_zap_zapcore_Field _Var12;
  undefined8 local_f8;
  runtime__type *local_d8;
  unsafe_Pointer pvStack_d0;
  char *local_c8;
  undefined8 uStack_c0;
  undefined8 local_b8;
  int64 iStack_b0;
  char *local_a8;
  int64 iStack_a0;
  runtime__type *local_98;
  unsafe_Pointer pvStack_90;
  char *local_88;
  int iStack_80;
  undefined8 local_78;
  int64 iStack_70;
  char *local_68;
  int64 iStack_60;
  runtime__type *local_58;
  unsafe_Pointer pvStack_50;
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
  pcVar4 = (char *)0x0;
  iVar5 = 0;
  while (&local_d8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  paVar1 = _context->X0;
  paVar2 = (paVar1->Db).tab;
  if (paVar2 != (app_internal_pkg_db_Repo_itab *)0x0) {
                    /* Unresolved local var: error err@[???] */
    self = _context->X1;
    eVar6 = (*paVar2->DbWClose)((paVar1->Db).data);
    if (eVar6.tab == (error_itab *)0x0) {
      sVar8.len = 0x11;
      sVar8.str = "dbw close success";
      go.uber.org/zap::go_uber_org_zap___Logger__Info
                (self,sVar8,(__go_uber_org_zap_zapcore_Field)ZEXT824(0));
    }
    else {
      local_c8 = "error";
      uStack_c0 = 5;
      local_b8 = CONCAT71((int7)((uint)pcVar4 >> 8),0x1a);
      local_98 = (eVar6.tab)->_type;
      local_48 = "error";
      iStack_40 = 5;
      local_38 = local_b8;
      iStack_b0 = iVar5;
      local_a8 = pcVar4;
      iStack_a0 = iVar5;
      pvStack_90 = eVar6.data;
      iStack_30 = iVar5;
      local_28 = pcVar4;
      iStack_20 = iVar5;
      local_18 = local_98;
      pvStack_10 = eVar6.data;
      pagVar3 = runtime::runtime_newobject
                          (&go.uber.org/zap/zapcore::_1_go_uber_org_zap_zapcore_Field___Array_type.
                            Type);
      (*pagVar3)[0].Key.str = local_48;
      (*pagVar3)[0].Key.len = iStack_40;
      *(undefined8 *)&(*pagVar3)[0].Type = local_38;
      (*pagVar3)[0].Integer = iStack_30;
      (*pagVar3)[0].String.str = local_28;
      (*pagVar3)[0].String.len = iStack_20;
      (*pagVar3)[0].Interface.tab = (interface____itab *)local_18;
      (*pagVar3)[0].Interface.data = pvStack_10;
      sVar7.len = 0xd;
      sVar7.str = "dbw close err";
      _Var11.len = 1;
      _Var11.array = *pagVar3;
      _Var11.cap = 1;
      go.uber.org/zap::go_uber_org_zap___Logger__Error(self,sVar7,_Var11);
    }
                    /* Unresolved local var: error err@[???] */
    eVar6 = (*((paVar1->Db).tab)->DbRClose)((paVar1->Db).data);
    pvStack_d0 = eVar6.data;
    if (eVar6.tab == (error_itab *)0x0) {
      sVar10.len = 0x11;
      sVar10.str = "dbr close success";
      go.uber.org/zap::go_uber_org_zap___Logger__Info
                (self,sVar10,(__go_uber_org_zap_zapcore_Field)ZEXT824(0));
    }
    else {
      local_f8 = CONCAT71((int7)((uint)pcVar4 >> 8),0x1a);
      local_d8 = (eVar6.tab)->_type;
      local_88 = "error";
      iStack_80 = 5;
      local_78 = local_f8;
      iStack_70 = iVar5;
      local_68 = pcVar4;
      iStack_60 = iVar5;
      local_58 = local_d8;
      pvStack_50 = pvStack_d0;
      pagVar3 = runtime::runtime_newobject
                          (&go.uber.org/zap/zapcore::_1_go_uber_org_zap_zapcore_Field___Array_type.
                            Type);
      (*pagVar3)[0].Key.str = local_88;
      (*pagVar3)[0].Key.len = iStack_80;
      *(undefined8 *)&(*pagVar3)[0].Type = local_78;
      (*pagVar3)[0].Integer = iStack_70;
      (*pagVar3)[0].String.str = local_68;
      (*pagVar3)[0].String.len = iStack_60;
      (*pagVar3)[0].Interface.tab = (interface____itab *)local_58;
      (*pagVar3)[0].Interface.data = pvStack_50;
      sVar9.len = 0xd;
      sVar9.str = "dbr close err";
      _Var12.len = 1;
      _Var12.array = *pagVar3;
      _Var12.cap = 1;
      go.uber.org/zap::go_uber_org_zap___Logger__Error(self,sVar9,_Var12);
    }
  }
  return;
}

