// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestHeader.func5  (FUNC-0xd36d00, entry 0xd36d00)


/* WARNING: Removing unreachable block (ram,0x00d36d51) */
/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestHeader.func5(app/pkg/r3labs/sse.Client
   * c)
   Golang function info: {@address 021c8770 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:37
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.ClientRequestHeader.func5(8)
   ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/openai_model_repo::
     app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_ClientRequestHeader_func5
               (_closure *_context)

{
  _closureF *p_Var1;
  _closureF *p_Var2;
  int in_RAX;
  undefined8 *puVar3;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var: string key@[???]
                       Unresolved local var: string value@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  p_Var1 = _context[4].F;
  p_Var2 = _context[3].F;
  puVar3 = runtime::runtime_mapassign_faststr
                     (&map_string_string___Map_type,*(runtime_hmap **)(in_RAX + 0x40),
                      *(string *)(_context + 1));
  puVar3[1] = p_Var1;
  *puVar3 = p_Var2;
  return;
}

