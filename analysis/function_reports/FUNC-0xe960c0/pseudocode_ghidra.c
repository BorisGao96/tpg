// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/internal/router/middleware::app/internal/router/middleware.(*middleware).updateParamByWebSearch.func2  (FUNC-0xe960c0, entry 0xe960c0)


/* WARNING: Removing unreachable block (ram,0x00e9616c) */
/* WARNING: Removing unreachable block (ram,0x00e96136) */
/* DWARF original prototype: void
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func2(void)
   Golang function info: {@address 021f5b60 "Flags: []"}
   Golang source: /go/src/app/internal/router/middleware/middle_process_web_search.go:158
   Golang stacktrace signature: func
   app/internal/router/middleware.(*middleware).updateParamByWebSearch.func2() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *middleware */

void app/internal/router/middleware::
     app_internal_router_middleware___middleware__updateParamByWebSearch_func2
               (struct___F_uintptr__X0__openai_model_entity_WebSearchStruct__X1__string__X2_chan_bool__X3_chan_bool__
                *_context)

{
  string *psVar1;
  runtime_hchan *c;
  runtime_hchan *c_00;
  int iVar2;
  sdword *psVar3;
  void *extraout_RAX;
  void *extraout_RAX_00;
  void *self;
  undefined1 uStack0000000000000000;
  
                    /* Unresolved local var:
                       app/internal/web/repository/api_repo/openai_model_repo/openai_model_entity.WebSearchStruct
                       * webSearchCfg@[???]
                       Unresolved local var: string * &action@[???]
                       Unresolved local var: chan_bool chIntent@[???]
                       Unresolved local var: chan_bool chIntentSearch@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  psVar1 = _context->X1;
  c = _context->X2;
  c_00 = _context->X3;
  iVar2 = (_context->X0->SearchMode).len;
  psVar3 = (sdword *)(_context->X0->SearchMode).str;
  if ((((iVar2 == 6) && (*psVar3 == 0x61776c61)) && ((short)psVar3[1] == 0x7379)) || (iVar2 == 0)) {
    psVar1->len = 6;
    psVar1->str = "search";
  }
  else if ((iVar2 == 4) && (*psVar3 == 0x656e6f6e)) {
    psVar1->len = 3;
    psVar1->str = "llm";
  }
  if (((psVar1->len == 3) && (*(short *)psVar1->str == 0x6c6c)) &&
     ((char)*(short *)((int)psVar1->str + 2) == 'm')) {
    runtime::runtime_chansend1(c,&runtime_gcbits__);
    self = extraout_RAX;
  }
  else {
    runtime::runtime_chansend1(c_00,&runtime_gcbits__);
    self = extraout_RAX_00;
  }
  app_internal_router_middleware___middleware__updateParamByWebSearch_func2_1(self);
  return;
}

