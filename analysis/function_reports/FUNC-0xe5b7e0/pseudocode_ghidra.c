// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).InitProxyParam  (FUNC-0xe5b7e0, entry 0xe5b7e0)


/* WARNING: Removing unreachable block (ram,0x00e5b828) */
/* WARNING: Removing unreachable block (ram,0x00e5b863) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).InitProxyParam(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.HandlerFunc * * ~r0)
   Golang function info: {@address 021f23b8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_init_param.go:289
   Golang stacktrace signature: func app/internal/router/middleware.(*middleware).InitProxyParam(8)
   ???
   Golang signature [from_rtti_method]: func (*middleware) InitProxyParam() core.HandlerFunc
   Golang method in type {@address 010d6da0 *middleware.middleware} */

v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *
app/internal/router/middleware::app_internal_router_middleware___middleware__InitProxyParam
          (app_internal_router_middleware_middleware *self)

{
  runtime_hmap *h;
  undefined8 *puVar1;
  struct___F_uintptr__X0_map_string_string__ *psVar2;
  string s;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  
                    /* Unresolved local var: map[string]string pathModels@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (app_internal_router_middleware_middleware *)runtime::runtime_morestack_noctxt(self);
  }
  h = runtime::runtime_makemap_small();
  s.len = 0x13;
  s.str = "/v2/datasets/search";
  puVar1 = runtime::runtime_mapassign_faststr(&map_string_string___Map_type,(runtime_hmap *)h,s);
  puVar1[1] = 0x13;
  *puVar1 = &DAT_01101edc;
  psVar2 = runtime::runtime_newobject
                     (&struct___F_uintptr__X0_map_string_string_____Struct_type.Type);
  psVar2->F = (uintptr)app_internal_router_middleware___middleware__InitProxyParam_func1;
  psVar2->X0 = (map_string_string)h;
  return (v_src_corp_qihoo_net_soweb_go_lego_gin_core_HandlerFunc *)psVar2;
}

