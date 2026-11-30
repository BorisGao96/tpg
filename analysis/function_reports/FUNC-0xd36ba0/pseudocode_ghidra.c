// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/openai_model_repo::app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1.2  (FUNC-0xd36ba0, entry 0xd36ba0)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1.2(void)
   Golang function info: {@address 021c8640 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/openai_model_repo/repo_result.go:213
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/openai_model_repo.(*repo).GetResult.func1.2() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*repo)
   GetResult.func1.2(???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/openai_model_repo::
     app_internal_web_repository_api_repo_openai_model_repo___repo__GetResult_func1_2(void *self)

{
  int unaff_RDX;
  undefined1 uStack0000000000000000;
  void *self_spill;
  undefined1 auStack_88 [128];
  
                    /* Unresolved local var: chan_struct_{} replySig@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack(self);
  }
  runtime::runtime_chansend1(*(runtime_hchan **)(unaff_RDX + 8),auStack_88 + 0x80);
  return;
}

