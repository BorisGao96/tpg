// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/log::app/internal/pkg/log.Error  (FUNC-0xd1bea0, entry 0xd1bea0)


/* DWARF original prototype: void
   app/internal/pkg/log.Error(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, []interface_{}
   args)
   Golang function info: {@address 021c5388 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/log/log.go:61
   Golang stacktrace signature: func app/internal/pkg/log.Error(struct? {8, 8}, struct? {8, 8, 8})
   ??? */

void app/internal/pkg/log::app_internal_pkg_log_Error
               (v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c,__interface___ args)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *self;
  go_uber_org_zap_SugaredLogger *self_00;
  v_src_corp_qihoo_net_soweb_go_lego_gin_core_Context c_spill;
  __interface___ args_spill;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  char *pcStack_30;
  int local_28;
  string sStack_20;
  undefined8 uStack_10;
  
  while (self = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper,
        &local_48 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((args.len != 0) && ((internal_abi_Type *)(args.array)->_type == &string___String_type)) {
    puVar1 = (args.array)->data;
    uVar2 = *puVar1;
    uVar3 = puVar1[1];
    sStack_20 = app/internal/pkg/intid::app_internal_pkg_intid_ModelString(c);
    local_48 = 0x3ff0000000000000;
    pcStack_30 = "Error Log";
    local_28 = 9;
    uStack_10 = 200;
    uStack_40 = uVar2;
    local_38 = uVar3;
    v.src.corp.qihoo.net/soweb/go-lego/prometheus::
    v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
              ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)self);
  }
  self_00 = (go_uber_org_zap_SugaredLogger *)app_internal_pkg_log_NewLogger(c);
  runtime::runtime_convTslice((__byte)args);
  go.uber.org/zap::go_uber_org_zap___SugaredLogger__log(self_00);
  return;
}

