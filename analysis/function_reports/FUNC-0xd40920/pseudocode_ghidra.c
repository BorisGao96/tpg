// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.init  (FUNC-0xd40920, entry 0xd40920)


/* WARNING: Removing unreachable block (ram,0x00d40938) */
/* DWARF original prototype: void app/internal/web/repository/api_repo/openai_model_repo.init(void)
   Golang function info: {@address 021c8ea8 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:57
   Golang stacktrace signature: func app/internal/web/repository/api_repo/openai_model_repo.init()
   ??? */

void app/internal/web/repository/api_repo/openai_model_repo::
     app_internal_web_repository_api_repo_openai_model_repo_init(void)

{
  _closure *unaff_RDX;
  undefined1 uStack0000000000000000;
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  app_internal_web_repository_api_repo_openai_model_repo_modelTransport =
       app_internal_web_repository_api_repo_openai_model_repo_glob__func1(unaff_RDX);
  return;
}

