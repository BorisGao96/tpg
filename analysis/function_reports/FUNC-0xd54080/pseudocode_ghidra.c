// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/web/repository/api_repo/so_model_repo::app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1.1  (FUNC-0xd54080, entry 0xd54080)


/* DWARF original prototype: void
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1.1(void)
   Golang function info: {@address 021ca858 "Flags: []"}
   Golang source: /go/src/app/internal/web/repository/api_repo/so_model_repo/repo_result.go:328
   Golang stacktrace signature: func
   app/internal/web/repository/api_repo/so_model_repo.(*repo).GetResultNotStream.func1.1() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*repo)
   GetResultNotStream.func1.1(???) ???
   Golang method in type *repo */

void app/internal/web/repository/api_repo/so_model_repo::
     app_internal_web_repository_api_repo_so_model_repo___repo__GetResultNotStream_func1_1
               (void *self)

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
  (**(code **)(*(int *)(unaff_RDX + 8) + 0x18))(*(undefined8 *)(unaff_RDX + 0x10));
  return;
}

