// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1.1  (FUNC-0xe7c4a0, entry 0xe7c4a0)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1.1(void)
   Golang function info: {@address 021f4260 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_param_validate.go:3207
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).ParamValidateForModerations.func1.1() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*middleware)
   ParamValidateForModerations.func1.1(???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__ParamValidateForModerations_func1_1(void *self)

{
  time_Time tVar1;
  v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *self_00;
  int unaff_RDX;
  undefined8 uVar2;
  undefined8 uVar3;
  time_Time self_01;
  void *self_spill;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined8 uStack_10;
  
  uVar2 = 0;
  uVar3 = 0;
  while (self_00 = v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper,
        &uStack_20 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack(self);
  }
  tVar1 = *(time_Time *)(unaff_RDX + 8);
  self_01 = time::time_Now();
  time::time_Time_Sub((time_Time)self_01,tVar1);
  uStack_20 = 0xf;
  local_18 = uVar2;
  uStack_10 = uVar3;
  v.src.corp.qihoo.net/soweb/go-lego/prometheus::
  v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
            ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)self_00);
  return;
}

