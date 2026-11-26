// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature  (FUNC-0xe51420, entry 0xe51420)


/* WARNING: Removing unreachable block (ram,0x00e51459) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.HandlerFunc * * ~r0)
   Golang function info: {@address 021f1838 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:1020
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).FreqLimitForImagesExtractImageFeature(8) ???
   Golang signature [from_rtti_method]: func (*middleware) FreqLimitForImagesExtractImageFeature()
   core.HandlerFunc
   Golang method in type {@address 010d6da0 *middleware.middleware} */

v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *
app/internal/router/middleware::
app_internal_router_middleware___middleware__FreqLimitForImagesExtractImageFeature
          (app_internal_router_middleware_middleware *self)

{
  struct___F_uintptr__X0__middleware_middleware__ *psVar1;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  psVar1 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0__middleware_middleware_____Struct_type.Type);
  psVar1->F = (uintptr)
              app_internal_router_middleware___middleware__FreqLimitForImagesExtractImageFeature_func1
  ;
  psVar1->X0 = self;
  return (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)psVar1;
}

