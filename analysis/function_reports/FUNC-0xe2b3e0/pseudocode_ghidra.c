// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/httplib_filter::app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1  (FUNC-0xe2b3e0, entry 0xe2b3e0)


/* WARNING: Removing unreachable block (ram,0x00e2b4d3) */
/* WARNING: Removing unreachable block (ram,0x00e2b4a0) */
/* WARNING: Removing unreachable block (ram,0x00e2b513) */
/* DWARF original prototype: void
   app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1(context.Context
   ctx, github.com/beego/beego/v2/client/httplib.BeegoHTTPRequest * req, net/http.Response * ~r0,
   error ~r1)
   Golang function info: {@address 021ea448 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/httplib_filter/prometheus.go:25
   Golang stacktrace signature: func
   app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1(struct?
   {8, 8}, 8) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *PrometheusBuilder */

multireturn_net_http_Response___error_
app/internal/pkg/httplib_filter::
app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm___PrometheusBuilder__FilterChain_func1
          (struct___F_uintptr__X0_httplib_Filter__X1__httplib_filter_PrometheusBuilder__ *_context)

{
  github_com_beego_beego_v2_client_httplib_Filter *pgVar1;
  app_internal_pkg_httplib_filter_PrometheusBuilder *paVar2;
  github_com_beego_beego_v2_client_httplib_Filter *in_RAX;
  struct___F_uintptr__X0__httplib_filter_PrometheusBuilder__X1_time_Time__X2_time_Time__X3__httplib_BeegoHTTPRequest__X4__http_Response__
  *fn;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *in_RCX;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *in_RBX;
  time_Time tVar3;
  multireturn_net_http_Response___error_ mVar4;
  time_Time tVar5;
  undefined1 uStack0000000000000000;
  github_com_beego_beego_v2_client_httplib_Filter *pgStack0000000000000008;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *pgStack0000000000000010;
  github_com_beego_beego_v2_client_httplib_BeegoHTTPRequest *pgStack0000000000000018;
  context_Context in_stack_ffffffffffffff88;
  
  pgStack0000000000000008 = in_RAX;
  pgStack0000000000000018 = in_RCX;
  pgStack0000000000000010 = in_RBX;
                    /* Unresolved local var: github.com/beego/beego/v2/client/httplib.Filter * *
                       next@[???]
                       Unresolved local var: app/internal/pkg/httplib_filter.PrometheusBuilder *
                       builder@[???]
                       Unresolved local var: net/http.Response * resp@[???]
                       Unresolved local var: error err@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  pgVar1 = _context->X0;
  paVar2 = _context->X1;
  tVar3 = time::time_Now();
  mVar4 = (multireturn_net_http_Response___error_)
          (*pgVar1->F)(pgStack0000000000000008,in_stack_ffffffffffffff88,pgStack0000000000000010);
  tVar5 = time::time_Now();
  fn = runtime::runtime_newobject
                 (&struct___F_uintptr__X0__httplib_filter_PrometheusBuilder__X1_time_Time__X2_time_Time__X3__httplib_BeegoHTTPRequest__X4__http_Response_____Struct_type
                   .Type);
  fn->F = (uintptr)
          app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm___PrometheusBuilder__FilterChain_func1_1
  ;
  fn->X0 = paVar2;
  (fn->X1).wall = tVar3.wall;
  (fn->X1).ext = tVar3.ext;
  (fn->X1).loc = (time_Location *)tVar3.loc;
  (fn->X2).wall = tVar5.wall;
  (fn->X2).ext = tVar5.ext;
  (fn->X2).loc = (time_Location *)tVar5.loc;
  fn->X3 = pgStack0000000000000018;
  fn->X4 = (net_http_Response *)mVar4.~r0;
  runtime::runtime_newproc((runtime_funcval *)fn);
  return mVar4;
}

