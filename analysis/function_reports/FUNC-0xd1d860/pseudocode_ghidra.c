// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/httplib_filter::app/internal/pkg/httplib_filter.(*PrometheusBuilder).report  (FUNC-0xd1d860, entry 0xd1d860)


/* DWARF original prototype: void
   app/internal/pkg/httplib_filter.(*PrometheusBuilder).report(app/internal/pkg/httplib_filter.PrometheusBuilder
   * builder, time.Time startTime, time.Time endTime,
   github.com/beego/beego/v2/client/httplib.BeegoHTTPRequest * req, net/http.Response * resp)
   Golang function info: {@address 021c5ef8 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/httplib_filter/prometheus.go:40
   Golang stacktrace signature: func app/internal/pkg/httplib_filter.(*PrometheusBuilder).report(8,
   struct? {8, 8, 8}, struct? {8, 8, 8}, 8, 8) ???
   Golang signature [params_missing, return_info_missing]: func (*PrometheusBuilder) report(???) ???
   Golang method in type {@address 00fae5a0 *httplib_filter.PrometheusBuilder} */

void app/internal/pkg/httplib_filter::app_internal_pkg_httplib_filter___PrometheusBuilder__report
               (app_internal_pkg_httplib_filter_PrometheusBuilder *self)

{
  undefined8 uVar1;
  go_uber_org_zap_SugaredLogger *self_00;
  undefined8 in_RCX;
  undefined8 extraout_RCX;
  undefined8 extraout_RCX_00;
  undefined8 in_RBX;
  int iVar2;
  undefined8 in_RSI;
  time_Location *in_RDI;
  undefined8 in_R8;
  time_Location *in_R9;
  int in_R10;
  int in_R11;
  undefined8 uVar3;
  undefined8 uVar4;
  time_Time self_01;
  __interface___ _Var5;
  __interface___ _Var6;
  multireturn_bool_error__conflict9 mVar7;
  time_Time tVar8;
  app_internal_pkg_httplib_filter_PrometheusBuilder *self_spill;
  time_Location *ptStack0000000000000020;
  time_Location *ptStack0000000000000038;
  go_uber_org_zap_SugaredLogger *local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  time_Location *local_c0;
  time_Location *local_b8;
  internal_abi_Type *local_b0;
  string *psStack_a8;
  undefined8 local_a0;
  undefined8 uStack_98;
  internal_abi_StructType *local_90;
  unsafe_Pointer pvStack_88;
  time_Duration local_80;
  char *pcStack_78;
  int local_70;
  char *local_68;
  int iStack_60;
  undefined8 local_58;
  undefined8 uStack_50;
  undefined8 local_48;
  char *local_40;
  int local_38;
  char *pcStack_30;
  int local_28;
  undefined8 uStack_20;
  undefined8 local_18;
  undefined8 uStack_10;
  
  uVar3 = 0;
  uVar4 = 0;
  ptStack0000000000000020 = in_RDI;
  ptStack0000000000000038 = in_R9;
                    /* Unresolved local var: int status@[???]
                       Unresolved local var: string method@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/prometheus.QPSRecord
                       qps@[???]
                       Unresolved local var:
                       v.src.corp.qihoo.net/soweb/go-lego/prometheus.LatencyRecord latency@[???] */
  while (&local_d8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if (in_R11 == 0) {
    uStack_10 = 0xffffffffffffffff;
  }
  else {
    uStack_10 = *(undefined8 *)(in_R11 + 0x10);
  }
  local_d0 = **(undefined8 **)(in_R10 + 0x10);
  uVar1 = (*(undefined8 **)(in_R10 + 0x10))[1];
  local_48 = 0x3ff0000000000000;
  local_40 = (self->Api).str;
  local_38 = (self->Api).len;
  local_28 = (self->Module).len;
  pcStack_30 = (self->Module).str;
  local_c0 = ptStack0000000000000038;
  local_b8 = ptStack0000000000000020;
  uStack_20 = local_d0;
  local_18 = uVar1;
  mVar7 = v.src.corp.qihoo.net/soweb/go-lego/prometheus::
          v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__QpsCountLog
                    ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                     v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  iVar2 = mVar7.err._7_8_;
  if (iVar2 != 0) {
    local_c8 = CONCAT71((int7)((uint)extraout_RCX >> 8),mVar7.err.data._7_1_);
    local_d8 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    local_b0 = &string___String_type;
    psStack_a8 = &gostr_record_prometheus_QPS_error_;
    if (iVar2 == 0) {
      local_a0 = 0;
    }
    else {
      local_a0 = *(undefined8 *)(iVar2 + 8);
    }
    uStack_98 = local_c8;
    local_90 = (internal_abi_StructType *)uVar3;
    pvStack_88 = (unsafe_Pointer)uVar4;
    pvStack_88 = runtime::runtime_convT
                           (&v.src.corp.qihoo.net/soweb/go-lego/prometheus::
                             v_src_corp_qihoo_net_soweb_go_lego_prometheus_QPSRecord___Struct_type.
                             Type,&local_48);
    local_90 = &v.src.corp.qihoo.net/soweb/go-lego/prometheus::
                v_src_corp_qihoo_net_soweb_go_lego_prometheus_QPSRecord___Struct_type;
    _Var5.len = 3;
    _Var5.array = (interface___ *)&local_b0;
    _Var5.cap = 3;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(local_d8,_Var5);
  }
  self_01.ext = in_R8;
  self_01.wall = in_RSI;
  tVar8.ext = in_RCX;
  tVar8.wall = in_RBX;
  self_01.loc = local_c0;
  tVar8.loc = local_b8;
  local_80 = time::time_Time_Sub(self_01,tVar8);
  pcStack_78 = (self->Api).str;
  local_70 = (self->Api).len;
  local_68 = (self->Module).str;
  iStack_60 = (self->Module).len;
  local_58 = local_d0;
  uStack_50 = uVar1;
  mVar7 = v.src.corp.qihoo.net/soweb/go-lego/prometheus::
          v_src_corp_qihoo_net_soweb_go_lego_prometheus___prom__LatencyLog
                    ((v_src_corp_qihoo_net_soweb_go_lego_prometheus_prom *)
                     v_src_corp_qihoo_net_soweb_go_lego_prometheus_Wrapper);
  local_c8 = CONCAT71((int7)((uint)extraout_RCX_00 >> 8),mVar7.err.data._7_1_);
  iVar2 = mVar7.err._7_8_;
  if (iVar2 != 0) {
    self_00 = (go_uber_org_zap_SugaredLogger *)go.uber.org/zap::go_uber_org_zap_S();
    local_b0 = &string___String_type;
    psStack_a8 = &gostr_record_prometheus_latency_error_;
    if (iVar2 == 0) {
      local_a0 = 0;
    }
    else {
      local_a0 = *(undefined8 *)(iVar2 + 8);
    }
    uStack_98 = local_c8;
    local_90 = (internal_abi_StructType *)uVar3;
    pvStack_88 = (unsafe_Pointer)uVar4;
    pvStack_88 = runtime::runtime_convTstring(self->Api);
    local_90 = (internal_abi_StructType *)&string___String_type;
    _Var6.len = 3;
    _Var6.array = (interface___ *)&local_b0;
    _Var6.cap = 3;
    go.uber.org/zap::go_uber_org_zap___SugaredLogger__Error(self_00,_Var6);
  }
  return;
}

