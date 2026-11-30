// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestBody.func7  (FUNC-0xd36c20, entry 0xd36c20)


/* WARNING: Removing unreachable block (ram,0x00d36c39) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestBody.func7(app/pkg/r3labs/sse.Client
   * c)
   Golang function info: {@address 021c86c0 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:43
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestBody.func7(8)
   ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/openai_model_repo::
     app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestBody_func7
               (_closure *_context)

{
  int in_RAX;
  undefined1 uStack0000000000000000;
  int iStack0000000000000008;
  
  iStack0000000000000008 = in_RAX;
                    /* Unresolved local var: bytes.Buffer * body@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  *(_closureF **)(iStack0000000000000008 + 0x98) = _context[1].F;
  return;
}

