// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/pkg/httplib_filter::app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1.1  (FUNC-0xe2b5a0, entry 0xe2b5a0)


/* DWARF original prototype: void
   app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1.1(void)
   Golang function info: {@address 021ea4a0 "Flags: []"}
   Golang source: /go/src/app/internal/pkg/httplib_filter/prometheus.go:34
   Golang stacktrace signature: [partial] [error] func
   app/internal/pkg/httplib_filter.(*PrometheusBuilder).FilterChain-fm.(*PrometheusBuilder).FilterChain.func1.1()
   ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func
   (*PrometheusBuilder) FilterChain-fm.(*PrometheusBuilder).FilterChain.func1.1(???) ???
   Golang method in type *PrometheusBuilder */

void app/internal/pkg/httplib_filter::
     app_internal_pkg_httplib_filter___PrometheusBuilder__FilterChain_fm___PrometheusBuilder__FilterChain_func1_1
               (void *self)

{
  int unaff_RDX;
  undefined1 uStack0000000000000000;
  void *self_spill;
  undefined1 auStack_50 [72];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack(self);
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) && ((CURRENT_G._panic)->argp == &self_spill)) {
    (CURRENT_G._panic)->argp = auStack_50;
  }
  app_internal_pkg_httplib_filter___PrometheusBuilder__report
            (*(app_internal_pkg_httplib_filter_PrometheusBuilder **)(unaff_RDX + 8));
  return;
}

