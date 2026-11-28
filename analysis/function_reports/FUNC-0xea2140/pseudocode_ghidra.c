// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).DisableLog.func1  (FUNC-0xea2140, entry 0xea2140)


/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).DisableLog.func1(v.src.corp.qihoo.net/soweb/go-lego/gin-core.Context
   c)
   Golang function info: {@address 021f6608 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_disablelog.go:6
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).DisableLog.func1(struct? {8, 8}) ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::app_internal_router_middleware___middleware__DisableLog_func1
               (_closure *_context)

{
  int in_RAX;
  undefined8 in_RBX;
  undefined1 uStack0000000000000000;
  int iStack0000000000000008;
  undefined8 uStack0000000000000010;
  
  iStack0000000000000008 = in_RAX;
  uStack0000000000000010 = in_RBX;
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  (**(code **)(iStack0000000000000008 + 0x200))(uStack0000000000000010);
  return;
}

