// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).request  (FUNC-0xd2ddc0, entry 0xd2ddc0)


/* WARNING: Removing unreachable block (ram,0x00d2e3b3) */
/* WARNING: Removing unreachable block (ram,0x00d2e240) */
/* WARNING: Removing unreachable block (ram,0x00d2e0cc) */
/* WARNING: Removing unreachable block (ram,0x00d2dfe2) */
/* WARNING: Removing unreachable block (ram,0x00d2def5) */
/* WARNING: Removing unreachable block (ram,0x00d2de8f) */
/* WARNING: Removing unreachable block (ram,0x00d2df9a) */
/* WARNING: Removing unreachable block (ram,0x00d2e020) */
/* WARNING: Removing unreachable block (ram,0x00d2e188) */
/* WARNING: Removing unreachable block (ram,0x00d2e357) */
/* WARNING: Removing unreachable block (ram,0x00d2e4a3) */
/* WARNING: Removing unreachable block (ram,0x00d2e505) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*Client).request(app/pkg/r3labs/sse.Client *
   c, context.Context ctx, string stream, net/http.Response * ~r0, error ~r1)
   Golang function info: {@address 021c7710 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:320
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Client).request(8, struct? {8, 8}, struct?
   {8, 8}) ???
   Golang signature [params_missing, return_info_missing]: func (*Client) request(???) ???
   Golang method in type {@address 0108cf40 *sse.Client} */

multireturn_net_http_Response___error_
app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__request(app_pkg_r3labs_sse_Client *self)

{
  runtime_hmap *h;
  int iVar1;
  char *pcVar2;
  undefined1 auVar3 [24];
  net_http_Request *pnVar4;
  net_url_Values h_00;
  undefined8 *puVar5;
  string *oldPtr;
  undefined8 *puVar6;
  unsafe_Pointer in_RCX;
  context_Context_itab *in_RBX;
  uint newLen;
  int in_RSI;
  char *in_RDI;
  internal_abi_SliceType *piVar7;
  context_Context ctx;
  string sVar8;
  string s;
  string s_00;
  string s_01;
  string sVar9;
  any e;
  multireturn_net_http_Request___error_ mVar10;
  __string _Var11;
  multireturn_net_http_Response___error_ mVar12;
  string s_02;
  string s_03;
  string s_04;
  string s_05;
  string s_06;
  io_Reader body;
  app_pkg_r3labs_sse_Client *self_spill;
  context_Context_itab *pcStack0000000000000010;
  unsafe_Pointer pvStack0000000000000018;
  char *pcStack0000000000000020;
  int iStack0000000000000028;
  net_http_Header local_d8;
  net_http_Header local_d0;
  net_http_Header local_c8;
  net_http_Header local_c0;
  string (*local_b8) [1];
  net_http_Header local_b0;
  string *local_a8;
  string (*local_a0) [1];
  string (*local_98) [1];
  string (*local_90) [1];
  undefined8 *local_88;
  context_Context_itab *local_80;
  internal_abi_SliceType *local_78;
  undefined8 *puStack_70;
  runtime_hiter local_68;
  
  piVar7 = (internal_abi_SliceType *)0x0;
  puVar6 = (undefined8 *)0x0;
  pvStack0000000000000018 = in_RCX;
  pcStack0000000000000010 = in_RBX;
  iStack0000000000000028 = in_RSI;
  pcStack0000000000000020 = in_RDI;
                    /* Unresolved local var: net/http.Request * req@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: []uint8 lastID@[???] */
  while (&local_d8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack_noctxt();
  }
  ctx.data = &runtime_zerobase;
  ctx.tab = (context_Context_itab *)
            &context::context_backgroundCtx__implements__context_Context__itab;
  body.data = self->Body;
  body.tab = (io_Reader_itab *)&bytes::_bytes_Buffer__implements__io_Reader__itab;
  local_80 = pcStack0000000000000010;
  mVar10 = net/http::net_http_NewRequestWithContext(ctx,self->Method,self->URL,body);
  if (mVar10.~r1.tab != (error_itab *)0x0) {
    auVar3._16_8_ = 0;
    auVar3._0_8_ = mVar10.~r1.tab;
    auVar3._8_8_ = mVar10.~r1.data;
    return (multireturn_net_http_Response___error_)(auVar3 << 0x40);
  }
                    /* Unresolved local var: net/http.Request * r2@[???] */
  if (local_80 == (context_Context_itab *)0x0) {
    e.data = &gostr_nil_context;
    e.tab = (interface____itab *)&string___String_type;
                    /* WARNING: Subroutine does not return */
    runtime::runtime_gopanic(e);
  }
  pnVar4 = runtime::runtime_newobject(&net/http::net_http_Request___Struct_type.Type);
  (pnVar4->Method).str = ((mVar10.~r0)->Method).str;
  runtime::runtime_duffcopy_0047466e(&(pnVar4->Method).len,&((mVar10.~r0)->Method).len);
  (pnVar4->ctx).tab = local_80;
  (pnVar4->ctx).data = pvStack0000000000000018;
  if (iStack0000000000000028 != 0) {
                    /* Unresolved local var: net/url.Values query@[???] */
    h_00 = net/url::net_url___URL__Query(pnVar4->URL);
    sVar8.len = 6;
    sVar8.str = "stream";
    puVar5 = runtime::runtime_mapassign_faststr(&net/url::net_url_Values___Map_type,h_00,sVar8);
    newLen = puVar5[1] + 1;
    oldPtr = (string *)*puVar5;
    if ((uint)puVar5[2] < newLen) {
      local_88 = puVar5;
      _Var11 = runtime::runtime_growslice(oldPtr,newLen,puVar5[2],1,&string___String_type);
      newLen = _Var11.len;
      oldPtr = _Var11.array;
      local_88[2] = _Var11.cap;
      *local_88 = oldPtr;
      puVar5 = local_88;
    }
    puVar5[1] = newLen;
    oldPtr[newLen - 1].len = iStack0000000000000028;
    oldPtr[newLen - 1].str = pcStack0000000000000020;
    sVar8 = net/url::net_url_Values_Encode(h_00);
    pnVar4->URL->RawQuery = sVar8;
  }
  local_c0 = pnVar4->Header;
  sVar9.len = 0xd;
  sVar9.str = "Cache-Control";
  sVar8 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(sVar9);
  local_80 = (context_Context_itab *)sVar8.str;
  local_90 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_90)[0].len = 8;
  (*local_90)[0].str = "no-cache";
  s_02.len = sVar8.len;
  s_02.str = (char *)local_80;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_c0,s_02);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_90;
  local_c8 = pnVar4->Header;
  s.len = 6;
  s.str = "Accept";
  sVar8 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s);
  local_80 = (context_Context_itab *)sVar8.str;
  local_98 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_98)[0].len = 0x11;
  (*local_98)[0].str = "text/event-stream";
  s_03.len = sVar8.len;
  s_03.str = (char *)local_80;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_c8,s_03);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_98;
  local_d0 = pnVar4->Header;
  s_00.len = 10;
  s_00.str = "ConnectionKeep-Alivelocal-addrimage/webpimage/jpegaudio/aiffaudio";
  sVar8 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_00);
  local_80 = (context_Context_itab *)sVar8.str;
  local_a0 = runtime::runtime_newobject(&_1_string___Array_type.Type);
  (*local_a0)[0].len = 10;
  (*local_a0)[0].str = "keep-alive";
  s_04.len = sVar8.len;
  s_04.str = (char *)local_80;
  puVar5 = runtime::runtime_mapassign_faststr
                     (&net/textproto::net_textproto_MIMEHeader___Map_type,local_d0,s_04);
  puVar5[1] = 1;
  puVar5[2] = 1;
  *puVar5 = local_a0;
                    /* Unresolved local var: void * typ@[???]
                       Unresolved local var: void * data@[???] */
  local_78 = (internal_abi_SliceType *)(self->LastEventID).v.tab;
  if ((local_78 == (internal_abi_SliceType *)0x0) ||
     (local_78 == (internal_abi_SliceType *)&sync_atomic_firstStoreInProgress)) {
    local_78 = piVar7;
    puStack_70 = puVar6;
  }
  else {
    puStack_70 = (self->LastEventID).v.data;
  }
  if (local_78 == &__uint8___Slice_type) {
    if ((uint8 *)*puStack_70 != (uint8 *)0x0) {
      local_d8 = pnVar4->Header;
      sVar8 = runtime::runtime_slicebytetostring
                        ((runtime_tmpBuf *)0x0,(uint8 *)*puStack_70,puStack_70[1]);
      s_01.len = 0xd;
      s_01.str = "Last-Event-ID";
      sVar9 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(s_01);
      local_80 = (context_Context_itab *)sVar9.str;
      local_a8 = *runtime::runtime_newobject(&_1_string___Array_type.Type);
      *local_a8 = sVar8;
      s_05.len = sVar9.len;
      s_05.str = (char *)local_80;
      puVar6 = runtime::runtime_mapassign_faststr
                         (&net/textproto::net_textproto_MIMEHeader___Map_type,local_d8,s_05);
      puVar6[1] = 1;
      puVar6[2] = 1;
      *puVar6 = local_a8;
                    /* Unresolved local var: string k@[???]
                       Unresolved local var: string v@[???] */
    }
  }
  h = self->Headers;
  runtime::runtime_duffzero_0047438b(&local_88);
  runtime::runtime_mapiterinit(&map_string_string___Map_type,h,&local_68);
  while (local_68.key != (string *)0x0) {
    iVar1 = *(int *)((int)local_68.elem + 8);
    pcVar2 = *(char **)local_68.elem;
    local_b0 = pnVar4->Header;
    sVar8 = net/textproto::net_textproto_CanonicalMIMEHeaderKey(*(string *)local_68.key);
    local_80 = (context_Context_itab *)sVar8.str;
    local_b8 = runtime::runtime_newobject(&_1_string___Array_type.Type);
    (*local_b8)[0].len = iVar1;
    (*local_b8)[0].str = pcVar2;
    s_06.len = sVar8.len;
    s_06.str = (char *)local_80;
    puVar6 = runtime::runtime_mapassign_faststr
                       (&net/textproto::net_textproto_MIMEHeader___Map_type,local_b0,s_06);
    puVar6[1] = 1;
    puVar6[2] = 1;
    *puVar6 = local_b8;
    runtime::runtime_mapiternext(&local_68);
  }
  mVar12 = (multireturn_net_http_Response___error_)
           net/http::net_http___Client__do(self->Connection,pnVar4);
  return mVar12;
}

