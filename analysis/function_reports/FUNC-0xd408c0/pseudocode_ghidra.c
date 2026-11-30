// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent.func1  (FUNC-0xd408c0, entry 0xd408c0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent.func1(void)
   Golang function info: {@address 021c8e68 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:782
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).RetrieveFileContent.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/openai_model_repo::
     app_internal_web_repository_api_repo_openai_model_repo___repo__RetrieveFileContent_func1
               (_closure *_context)

{
  undefined1 uStack0000000000000000;
  undefined1 uStack0000000000000008;
  undefined1 auStack_10 [8];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) &&
     ((CURRENT_G._panic)->argp == &uStack0000000000000008)) {
    (CURRENT_G._panic)->argp = auStack_10;
  }
  (**(code **)(_context[1].F + 0x18))(_context[2].F);
  return;
}

