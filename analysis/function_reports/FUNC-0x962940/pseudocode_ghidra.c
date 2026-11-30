// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/docs::app/docs.init.0  (FUNC-0x962940, entry 0x962940)


/* DWARF original prototype: void app/docs.init.0(void)
   Golang function info: {@address 020af510 "Flags: []"}
   Golang source: /go/src/app/docs/docs.go:5057
   Golang stacktrace signature: func app/docs.init.0() ??? */

void app/docs::app_docs_init_0(void)

{
  github_com_swaggo_swag_Swagger swagger;
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  swagger.data = app_docs_SwaggerInfo;
  swagger.tab = (runtime_itab *)
                &github.com/swaggo/swag::
                 _github_com_swaggo_swag_Spec__implements__swag_Swagger__itab;
  github.com/swaggo/swag::github_com_swaggo_swag_Register
            (app_docs_SwaggerInfo->InfoInstanceName,swagger);
  return;
}

