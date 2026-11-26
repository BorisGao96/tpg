// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).checkApikeyLimitForProxies  (FUNC-0xe53320, entry 0xe53320)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).checkApikeyLimitForProxies(app/internal/router/middleware.middleware
   * m, v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context c, int ~r0, int ~r1, string ~r2)
   Golang function info: {@address 021f1b38 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_freq_limit.go:1156
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).checkApikeyLimitForProxies(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*middleware)
   checkApikeyLimitForProxies(???) ???
   Golang method in type {@address 010d6da0 *middleware.middleware} */

multireturn_int_int_string_
app/internal/router/middleware::
app_internal_router_middleware___middleware__checkApikeyLimitForProxies
          (app_internal_router_middleware_middleware *self)

{
  int iVar1;
  net_url_Values self_00;
  unsafe_Pointer pvVar2;
  undefined8 in_RCX;
  int in_RBX;
  string sVar3;
  multireturn_int_int_string_ mVar4;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_middleware *self_spill;
  int iStack0000000000000010;
  undefined8 uStack0000000000000018;
  
  uStack0000000000000018 = in_RCX;
  iStack0000000000000010 = in_RBX;
                    /* Unresolved local var: string model@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  iVar1 = (**(code **)(iStack0000000000000010 + 0x140))(uStack0000000000000018);
  self_00 = net/url::net_url___URL__Query(*(net_url_URL **)(iVar1 + 0x10));
  sVar3.len = 8;
  sVar3.str = "ref_prom";
  sVar3 = net/url::net_url_Values_Get(self_00,sVar3);
  if (sVar3.len == 0) {
    sVar3 = (string)(**(code **)(iStack0000000000000010 + 0x88))
                              (uStack0000000000000018,"Ref-Prom",8);
  }
  if (sVar3.len != 0) {
    pvVar2 = runtime::runtime_convTstring(sVar3);
    (**(code **)(iStack0000000000000010 + 0x170))
              (uStack0000000000000018,"model",5,&string___String_type,pvVar2);
  }
  mVar4.~r2 = (string)ZEXT816(0);
  mVar4.~r0 = 200;
  mVar4.~r1 = 0;
  return mVar4;
}

