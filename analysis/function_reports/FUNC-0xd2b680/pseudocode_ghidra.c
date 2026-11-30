// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/gpu_usage_api_repo::app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1.2  (FUNC-0xd2b680, entry 0xd2b680)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1.2(void)
   Golang function info: {@address 021c6c38 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/gpu_usage_api_repo/repo_result.go:102
   Golang stacktrace signature: [partial] [error] func
   app/internal/web/repository/api_repo/gpu_usage_api_repo.(*repo).GetGpuUsage.func1.2() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*repo)
   GetGpuUsage.func1.2(???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/gpu_usage_api_repo::
     app_internal_web_repository_api_repo_gpu_usage_api_repo___repo__GetGpuUsage_func1_2(void *self)

{
  int unaff_RDX;
  undefined1 uStack0000000000000000;
  void *self_spill;
  undefined1 auStack_10 [8];
  
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    self = (void *)runtime::runtime_morestack(self);
  }
  if ((CURRENT_G._panic != (runtime__panic *)0x0) && ((CURRENT_G._panic)->argp == &self_spill)) {
    (CURRENT_G._panic)->argp = auStack_10;
  }
  sync::sync___WaitGroup__Done(*(sync_WaitGroup **)(unaff_RDX + 8));
  return;
}

