// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByBrowser.func1  (FUNC-0xe89140, entry 0xe89140)


/* WARNING: Removing unreachable block (ram,0x00e89232) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByBrowser.func1(int idx, string url)
   Golang function info: {@address 021f5460 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_browser.go:117
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).updateParamByBrowser.func1(8, struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__updateParamByBrowser_func1
               (struct___F_uintptr__X0__sync_WaitGroup__X1___string__X2__middleware_middleware__X3_core_Context__X4__int__X5_int__
                *_context)

{
  string *psVar1;
  uint uVar2;
  uint in_RAX;
  void *self;
  string sVar3;
  undefined1 uStack0000000000000000;
  code *local_28;
  sync_WaitGroup *psStack_20;
  code **local_18;
  undefined **ppuStack_10;
  
                    /* Unresolved local var: sync.WaitGroup * &wg@[???]
                       Unresolved local var: int * &rstLen@[???]
                       Unresolved local var: app/internal/router/middleware.middleware * m@[???]
                       Unresolved local var: int urlCnt@[???]
                       Unresolved local var: []string urlContent@[???]
                       Unresolved local var: v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
                       c@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  psStack_20 = _context->X0;
  psVar1 = (_context->X1).array;
  uVar2 = (_context->X1).len;
  ppuStack_10 = &
                PTR_app_internal_router_middleware___middleware__updateParamByBrowser_func1_1_019bfc98
  ;
  local_28 = app_internal_router_middleware___middleware__updateParamByBrowser_func1_2;
  local_18 = &local_28;
  if (_context->X5 == 0) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicdivide();
  }
  sVar3 = app_internal_router_middleware___middleware__getUrlContent(_context->X2);
  if (uVar2 <= in_RAX) {
                    /* WARNING: Subroutine does not return */
    runtime::runtime_panicIndex(in_RAX);
  }
  psVar1[in_RAX].len = sVar3.len;
  psVar1[in_RAX].str = (char *)sVar3.str;
  self = (void *)(**local_18)();
  app_internal_router_middleware___middleware__updateParamByBrowser_func1_1(self);
  return;
}

