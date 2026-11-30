// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.glob..func1  (FUNC-0xd33ae0, entry 0xd33ae0)


/* WARNING: Removing unreachable block (ram,0x00d33b40) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.glob..func1(net/http.Transport * ~r0)
   Golang function info: {@address 021c8408 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:50
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.glob..func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ??? */

net_http_Transport *
app/internal/web/repository/api_repo/openai_model_repo::
app_internal_web_repository_api_repo_openai_model_repo_glob__func1(_closure *_context)

{
  net_http_Transport *pnVar1;
  crypto_tls_Config *pcVar2;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: net/http.Transport * t@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  if ((runtime_itab *)net_http_DefaultTransport.tab !=
      &net/http::_net_http_Transport__implements__http_RoundTripper__itab) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicdottypeI
              ((runtime_itab *)net_http_DefaultTransport.tab,
               &net/http::_net_http_Transport___Pointer_type.Type,
               &net/http::net_http_RoundTripper___Interface_type.Type);
  }
  pnVar1 = (net_http_Transport *)
           net/http::net_http___Transport__Clone(net_http_DefaultTransport.data);
  pcVar2 = runtime::runtime_newobject(&crypto/tls::crypto_tls_Config___Struct_type.Type);
  pcVar2->InsecureSkipVerify = true;
  pnVar1->TLSClientConfig = (crypto_tls_Config *)pcVar2;
  pnVar1->DialContext =
       (func_context_Context__string__string___net_Conn__error_ **)
       &PTR_app_internal_web_repository_api_repo_openai_model_repo_hostsFirstDialContext_019c1270;
  return pnVar1;
}

