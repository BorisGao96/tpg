// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: main::main.main.func1  (FUNC-0xeaa280, entry 0xeaa280)


/* WARNING: Removing unreachable block (ram,0x00eaa3b1) */
/* DWARF original prototype: void main.main.func1(void)
   Golang function info: {@address 021f8268 "Flags: []"}
   Golang source: /go/src/app/main.go:55
   Golang stacktrace signature: func main.main.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

void main::main_main_func1(struct___F_uintptr__X0__http_Server__X1__zap_Logger__ *_context)

{
  go_uber_org_zap_Logger *self;
  bool bVar1;
  bool bVar2;
  error_itab *tab;
  go_uber_org_zap_zapcore_Field (*pagVar3) [1];
  runtime__type *prVar4;
  unsafe_Pointer pvVar5;
  error eVar6;
  string sVar7;
  __go_uber_org_zap_zapcore_Field _Var8;
  runtime__type *local_88;
  unsafe_Pointer pvStack_80;
  undefined8 local_78;
  runtime__type *local_58;
  unsafe_Pointer pvStack_50;
  runtime__type *local_48;
  unsafe_Pointer pvStack_40;
  undefined8 local_38;
  unsafe_Pointer pvStack_30;
  runtime__type *local_28;
  unsafe_Pointer pvStack_20;
  runtime__type *local_18;
  unsafe_Pointer pvStack_10;
  
                    /* Unresolved local var: net/http.Server * server@[???]
                       Unresolved local var: go.uber.org/zap.Logger * loggers@[???] */
  prVar4 = (runtime__type *)0x0;
  pvVar5 = (unsafe_Pointer)0x0;
  while (&local_58 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  self = _context->X1;
                    /* Unresolved local var: error err@[???] */
  eVar6 = net/http::net_http___Server__ListenAndServe(_context->X0);
  tab = eVar6.tab;
  if (tab == (error_itab *)0x0) {
    bVar2 = false;
  }
  else if ((error_itab *)net_http_ErrServerClosed.tab == tab) {
    bVar1 = runtime::runtime_ifaceeq((runtime_itab *)tab,eVar6.data,net_http_ErrServerClosed.data);
    bVar2 = !bVar1;
  }
  else {
    bVar2 = true;
  }
  if (bVar2) {
    local_78._1_7_ = (undefined7)((uint)prVar4 >> 8);
    if (tab == (error_itab *)0x0) {
      local_78 = CONCAT71(local_78._1_7_,0x1b);
      local_88 = prVar4;
      pvStack_80 = pvVar5;
      local_58 = prVar4;
      pvStack_50 = pvVar5;
    }
    else {
      local_88 = (runtime__type *)0x10eb0d8;
      pvStack_80 = (unsafe_Pointer)0x5;
      local_78 = CONCAT71(local_78._1_7_,0x1a);
      local_58 = tab->_type;
      pvStack_50 = eVar6.data;
    }
    local_48 = local_88;
    pvStack_40 = pvStack_80;
    local_38 = local_78;
    local_18 = local_58;
    pvStack_10 = pvStack_50;
    pvStack_30 = pvVar5;
    local_28 = prVar4;
    pvStack_20 = pvVar5;
    pagVar3 = runtime::runtime_newobject
                        (&go.uber.org/zap/zapcore::_1_go_uber_org_zap_zapcore_Field___Array_type.
                          Type);
    (*pagVar3)[0].Key.str = (char *)local_48;
    (*pagVar3)[0].Key.len = (int)pvStack_40;
    *(undefined8 *)&(*pagVar3)[0].Type = local_38;
    (*pagVar3)[0].Integer = (int64)pvStack_30;
    (*pagVar3)[0].String.str = (char *)local_28;
    (*pagVar3)[0].String.len = (int)pvStack_20;
    (*pagVar3)[0].Interface.tab = (interface____itab *)local_18;
    (*pagVar3)[0].Interface.data = pvStack_10;
    sVar7.len = 0x17;
    sVar7.str = "http server startup err";
    _Var8.len = 1;
    _Var8.array = *pagVar3;
    _Var8.cap = 1;
    go.uber.org/zap::go_uber_org_zap___Logger__Fatal(self,sVar7,_Var8);
  }
  return;
}

