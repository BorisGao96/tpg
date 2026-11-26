// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.resolveAppMetadata  (FUNC-0xe44160, entry 0xe44160)


/* DWARF original prototype: void
   app/internal/router/middleware.resolveAppMetadata(app/internal/router/middleware.appInfoGetter r,
   string rawApp, string app, string externalApp, string appName)
   Golang function info: {@address 021f0bd8 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/app_info.go:15
   Golang stacktrace signature: func app/internal/router/middleware.resolveAppMetadata(struct? {8,
   8}, struct? {8, 8}) ??? */

multireturn_string_string_string__conflict
app/internal/router/middleware::app_internal_router_middleware_resolveAppMetadata
          (app_internal_router_middleware_appInfoGetter r,string rawApp)

{
  int iVar1;
  int iVar2;
  char *extraout_RAX;
  app_internal_router_middleware_appInfo *paVar3;
  uint8 *puVar4;
  int extraout_RCX;
  int extraout_RBX;
  string sVar5;
  error eVar6;
  __byte data;
  multireturn_string_string_string__conflict mVar7;
  multireturn_string_string_string__conflict mVar8;
  multireturn_string_string_string__conflict mVar9;
  multireturn_string_string_string__conflict mVar10;
  any v;
  string s;
  undefined1 uStack0000000000000000;
  app_internal_router_middleware_appInfoGetter r_spill;
  string rawApp_spill;
  
                    /* Unresolved local var: app/internal/router/middleware.appInfo * &info@[???]
                       Unresolved local var: string value@[???]
                       Unresolved local var: error err@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((r.tab == (runtime_itab *)0x0) || (rawApp.len == 0)) {
    mVar10.externalApp.str = (uint8 *)0x0;
    mVar10.app = rawApp;
    mVar10.externalApp.len = 0;
    mVar10.appName.str = (uint8 *)0x0;
    mVar10.appName.len = 0;
    return mVar10;
  }
  sVar5.len = 0x16;
  sVar5.str = &DAT_01105c54;
  sVar5 = runtime::runtime_concatstring2((runtime_tmpBuf *)0x0,sVar5,(string)rawApp);
  (*(code *)(r.tab)->fun[0])(r.data,sVar5.str,sVar5.len);
  if ((extraout_RCX != 0) || (extraout_RBX == 0)) {
    mVar7.externalApp.str = (uint8 *)0x0;
    mVar7.app = rawApp;
    mVar7.externalApp.len = 0;
    mVar7.appName.str = (uint8 *)0x0;
    mVar7.appName.len = 0;
    return mVar7;
  }
                    /* Unresolved local var: error err@[???] */
  paVar3 = runtime::runtime_newobject(&app_internal_router_middleware_appInfo___Struct_type.Type);
  s.len = extraout_RBX;
  s.str = extraout_RAX;
  data = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,s);
  v.data = paVar3;
  v.tab = (interface____itab *)&_app_internal_router_middleware_appInfo___Pointer_type;
  eVar6 = encoding/json::encoding_json_Unmarshal(data,v);
  if (eVar6.tab != (error_itab *)0x0) {
    mVar8.externalApp.str = (uint8 *)0x0;
    mVar8.app = rawApp;
    mVar8.externalApp.len = 0;
    mVar8.appName.str = (uint8 *)0x0;
    mVar8.appName.len = 0;
    return mVar8;
  }
  iVar1 = (paVar3->AppId).len;
  puVar4 = rawApp.str;
  iVar2 = rawApp.len;
  if (iVar1 != 0) {
    puVar4 = (uint8 *)(paVar3->AppId).str;
    iVar2 = iVar1;
  }
  mVar9.app.len = iVar2;
  mVar9.app.str = puVar4;
  mVar9.externalApp.str = (uint8 *)(paVar3->ExternalId).str;
  mVar9._24_24_ = *(undefined1 (*) [24])&(paVar3->ExternalId).len;
  return mVar9;
}

