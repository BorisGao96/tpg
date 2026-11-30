// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.NewClient  (FUNC-0xd2cfa0, entry 0xd2cfa0)


/* WARNING: Removing unreachable block (ram,0x00d2d040) */
/* WARNING: Removing unreachable block (ram,0x00d2d000) */
/* WARNING: Removing unreachable block (ram,0x00d2d0a2) */
/* DWARF original prototype: void app/pkg/r3labs/sse.NewClient(string url,
   []func(*app/pkg/r3labs/sse.Client) opts, app/pkg/r3labs/sse.Client * ~r0)
   Golang function info: {@address 021c7488 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:82
   Golang stacktrace signature: func app/pkg/r3labs/sse.NewClient(struct? {8, 8}, struct? {8, 8, 8})
   ??? */

app_pkg_r3labs_sse_Client *
app/pkg/r3labs/sse::app_pkg_r3labs_sse_NewClient(string url,__func__app_pkg_r3labs_sse_Client_ opts)

{
  map_string_string phVar1;
  map_chan__app_pkg_r3labs_sse_Event_chan_struct___ phVar2;
  app_pkg_r3labs_sse_Client *paVar3;
  net_http_Client *pnVar4;
  int iVar5;
  undefined1 uStack0000000000000000;
  string url_spill;
  __func__app_pkg_r3labs_sse_Client_ opts_spill;
  
                    /* Unresolved local var: app/pkg/r3labs/sse.Client * c@[???] */
  while (&uStack0000000000000000 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
                    /* Unresolved local var: func(*app/pkg/r3labs/sse.Client) * * opt@[???] */
  phVar1 = (map_string_string)runtime::runtime_makemap_small();
  phVar2 = (map_chan__app_pkg_r3labs_sse_Event_chan_struct___)runtime::runtime_makemap_small();
  paVar3 = (app_pkg_r3labs_sse_Client *)
           runtime::runtime_newobject(&app_pkg_r3labs_sse_Client___Struct_type.Type);
  (paVar3->URL).len = url.len;
  (paVar3->URL).str = url.str;
  pnVar4 = runtime::runtime_newobject(&net/http::net_http_Client___Struct_type.Type);
  paVar3->Connection = (net_http_Client *)pnVar4;
  paVar3->Headers = phVar1;
  paVar3->subscribed = phVar2;
  paVar3->maxBufferSize = 0x40000000;
  (paVar3->Method).len = 3;
  (paVar3->Method).str = (uint8 *)"GET";
  for (iVar5 = 0; iVar5 < opts.len; iVar5 = iVar5 + 1) {
    (**opts.array[iVar5])(paVar3);
  }
  return paVar3;
}

