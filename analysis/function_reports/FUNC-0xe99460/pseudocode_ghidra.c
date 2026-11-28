// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1.2  (FUNC-0xe99460, entry 0xe99460)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1.2(void)
   Golang function info: {@address 021f5d80 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:508
   Golang stacktrace signature: [partial] [error] func
   app/internal/router/middleware.(*middleware).GetSkillCategoryWithRagModeration.func1.2() ???
   Golang signature [recv_artificial, params_missing, return_info_missing]: func (*middleware)
   GetSkillCategoryWithRagModeration.func1.2(???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__GetSkillCategoryWithRagModeration_func1_2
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
  sync::sync___WaitGroup__Done(*(sync_WaitGroup **)(unaff_RDX + 8));
  return;
}

