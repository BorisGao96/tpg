// pseudocode_ghidra.c — Ghidra 12.2 decompiler output (E2 evidence)
// NOT reconstructed source; readability aid only (AGENTS §6/§10).
// function: app/pkg/r3labs/sse::app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1  (FUNC-0xd2d240, entry 0xd2d240)


/* WARNING: Removing unreachable block (ram,0x00d2d319) */
/* WARNING: Removing unreachable block (ram,0x00d2d2f3) */
/* WARNING: Removing unreachable block (ram,0x00d2d820) */
/* WARNING: Removing unreachable block (ram,0x00d2d6d1) */
/* DWARF original prototype: void app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1(error ~r0,
   error ~r0)
   Golang function info: {@address 021c7538 "Flags: []"}
   Golang source: /go/src/app/pkg/r3labs/sse/client.go:106
   Golang stacktrace signature: func app/pkg/r3labs/sse.(*Client).SubscribeWithContext.func1() ???
   Golang signature [params_missing, return_info_missing, closure]: func(.context, ???) ???
   Golang method in type *Client */

error app/pkg/r3labs/sse::app_pkg_r3labs_sse___Client__SubscribeWithContext_func1
                (_closure *_context)

{
  bytes_Buffer *pbVar1;
  int iVar2;
  backoff_PermanentError *pbVar3;
  error_itab *peVar4;
  internal_abi_Type *piVar5;
  void *pvVar6;
  io_Reader r;
  error eVar7;
  string sVar8;
  error eVar9;
  error eVar10;
  io_Reader eventStream;
  error eVar11;
  error eVar12;
  error eVar13;
  error eVar14;
  __byte _Var15;
  multireturn_net_http_Response___error_ mVar16;
  multireturn___byte_error_ mVar17;
  __any a;
  string sVar18;
  multireturn_int_bool_ mVar19;
  string substr;
  uint16 local_108 [4];
  app_pkg_r3labs_sse_Client *local_100;
  uint8 *local_f8;
  _closureF *local_f0;
  multireturn_chan__app_pkg_r3labs_sse_Event_chan_error_ local_e8;
  _closureF *local_d8;
  app_pkg_r3labs_sse_Client *local_d0;
  uint8 *local_c8;
  uint8 *local_c0;
  backoff_Notify *local_b8;
  int local_b0;
  error local_a8;
  error local_98;
  code *local_88;
  map_string_string local_80;
  backoff_Notify *pbStack_78;
  code *local_70;
  map_string_string local_68;
  backoff_Notify *pbStack_60;
  runtime_scase local_58;
  chan_error local_48;
  error *peStack_40;
  internal_abi_Type *local_38;
  void *pvStack_30;
  internal_abi_Type *local_28;
  void *pvStack_20;
  internal_abi_Type *local_18;
  code **ppcStack_10;
  
                    /* Unresolved local var: app/pkg/r3labs/sse.Client * c@[???]
                       Unresolved local var: func(*app/pkg/r3labs/sse.Event) * * handler@[???]
                       Unresolved local var: net/http.Response * resp@[???]
                       Unresolved local var: app/pkg/r3labs/sse.EventStreamReader * reader@[???]
                       Unresolved local var: chan_*app/pkg/r3labs/sse.Event eventChan@[???]
                       Unresolved local var: chan_error errorChan@[???]
                       Unresolved local var: string stream@[???]
                       Unresolved local var: context.Context ctx@[???]
                       Unresolved local var: error err@[???]
                       Unresolved local var: []uint8 podIp@[???] */
  piVar5 = (internal_abi_Type *)0x0;
  pvVar6 = (void *)0x0;
  while (&local_f8 <= CURRENT_G.stackguard0) {
    runtime::runtime_morestack();
  }
  local_d0 = (app_pkg_r3labs_sse_Client *)_context[1].F;
  local_f0 = _context[6].F;
  local_d8 = _context[5].F;
  local_18 = piVar5;
  ppcStack_10 = pvVar6;
  local_a8.tab = (error_itab *)piVar5;
  local_a8.data = pvVar6;
  _Var15 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,*(string *)(_context + 2));
  local_c8 = _Var15.array;
  pbVar1 = runtime::runtime_newobject(&bytes::bytes_Buffer___Struct_type.Type);
  (pbVar1->buf).len = _Var15.len;
  (pbVar1->buf).cap = _Var15.cap;
  (pbVar1->buf).array = local_c8;
  local_d0->Body = pbVar1;
  local_98.tab = (error_itab *)piVar5;
  local_98.data = pvVar6;
  mVar16 = app_pkg_r3labs_sse___Client__request(local_d0);
  local_b8 = mVar16.~r1.data;
  peVar4 = mVar16.~r1.tab;
  local_100 = (app_pkg_r3labs_sse_Client *)mVar16.~r0;
  local_98 = (error)mVar16.~r1;
  if (peVar4 != (error_itab *)0x0) {
    sVar8 = (*peVar4->Error)(local_b8);
    substr.len = 0x10;
    substr.str = "context canceled";
    iVar2 = strings::strings_Index(sVar8,substr);
    if (iVar2 < 0) {
      eVar13.data = local_b8;
      eVar13.tab = (runtime_itab *)peVar4;
      return eVar13;
    }
    pbVar3 = runtime::runtime_newobject
                       (&gopkg.in/cenkalti/backoff.v1::backoff_PermanentError___Struct_type.Type);
    (pbVar3->Err).tab = peVar4;
    (pbVar3->Err).data = local_b8;
    eVar12.tab = (runtime_itab *)
                 &gopkg.in/cenkalti/backoff.v1::_backoff_PermanentError__implements__error__itab;
    eVar12.data = pbVar3;
    return eVar12;
  }
                    /* Unresolved local var: app/pkg/r3labs/sse.ResponseValidator * *
                       validator@[???] */
  if (local_d0->ResponseValidator == (app_pkg_r3labs_sse_ResponseValidator *)0x0) {
    if ((local_100->Retry).loc != (time_Location *)0xc8) {
                    /* Unresolved local var: []uint8 body@[???] */
      pbStack_60 = local_100->ReconnectNotify;
      local_68 = local_100->Headers;
      local_70 = app_pkg_r3labs_sse___Client__SubscribeWithContext_func1_1;
      ppcStack_10 = &local_70;
      local_b8 = local_100->ReconnectNotify;
      local_98.tab = (error_itab *)piVar5;
      local_98.data = pvVar6;
      r.tab = (io_Reader_itab *)
              runtime::runtime_convI2I
                        (&io::io_Reader___Interface_type,(runtime_itab *)local_100->Headers);
      r.data = local_b8;
      mVar17 = io::io_ReadAll(r);
      local_c0 = mVar17.~r0.array;
      local_98 = mVar17.~r1;
      if (mVar17.~r1.tab == (error_itab *)0x0) {
        sVar8 = net/http::net_http_StatusText((int)(local_100->Retry).loc);
        local_38 = piVar5;
        pvStack_30 = pvVar6;
        local_28 = piVar5;
        pvStack_20 = pvVar6;
        pvStack_30 = runtime::runtime_convTstring(sVar8);
        local_38 = &string___String_type;
        sVar8 = runtime::runtime_slicebytetostring((runtime_tmpBuf *)0x0,local_c0,mVar17.~r0.len);
        pvStack_20 = runtime::runtime_convTstring(sVar8);
        local_28 = &string___String_type;
        sVar8.len = 0x22;
        sVar8.str = "could not connect to stream: %s %s";
        a.len = 2;
        a.array = (any *)&local_38;
        a.cap = 2;
        local_a8 = fmt::fmt_Errorf(sVar8,a);
        local_98 = local_a8;
        (**ppcStack_10)();
        eVar9.tab = (runtime_itab *)local_a8.tab;
        eVar9.data = local_a8.data;
        return eVar9;
      }
      local_a8 = local_98;
      (**ppcStack_10)(*ppcStack_10,mVar17.~r0.len,mVar17.~r0.cap);
      eVar7.tab = (runtime_itab *)local_a8.tab;
      eVar7.data = local_a8.data;
      return eVar7;
    }
  }
  else {
    eVar10 = (*local_d0->ResponseValidator->F)
                       ((app_pkg_r3labs_sse_ResponseValidator *)local_d0,local_100,
                        (net_http_Response *)local_d0);
    if (eVar10.tab != (error_itab *)0x0) {
      eVar11.tab = (runtime_itab *)eVar10.tab;
      eVar11.data = eVar10.data;
      return eVar11;
    }
  }
  local_80 = local_100->Headers;
  pbStack_78 = local_100->ReconnectNotify;
  local_88 = app_pkg_r3labs_sse___Client__SubscribeWithContext_func1_2;
  local_18 = (internal_abi_Type *)&local_88;
  local_b8 = local_100->ReconnectNotify;
  eventStream.tab =
       runtime::runtime_convI2I(&io::io_Reader___Interface_type,(runtime_itab *)local_100->Headers);
  eventStream.data = local_b8;
  app_pkg_r3labs_sse_NewEventStreamReader(eventStream,local_d0->maxBufferSize);
  local_e8 = app_pkg_r3labs_sse___Client__startReadLoop(local_d0);
  sVar18.len = 0xc;
  sVar18.str = "infer_pod_ip";
  sVar8 = net/textproto::net_textproto_MIMEHeader_Get(local_100->subscribed,sVar18);
  _Var15 = runtime::runtime_stringtoslicebyte((runtime_tmpBuf *)0x0,sVar8);
  local_f8 = _Var15.array;
                    /* Unresolved local var: app/pkg/r3labs/sse.Event * msg@[???] */
  while( true ) {
    local_98.data = pvVar6;
    local_98.tab = (error_itab *)piVar5;
    local_b0 = 0;
    local_48 = local_e8.~r1;
    peStack_40 = &local_98;
    local_58.c = (runtime_hchan *)local_e8.~r0;
    local_58.elem = &local_b0;
    mVar19 = runtime::runtime_selectgo(&local_58,local_108,(uintptr *)0x0,0,2,true);
    if (mVar19.~r0 != 0) break;
    *(int *)(local_b0 + 0x80) = _Var15.len;
    *(int *)(local_b0 + 0x88) = _Var15.cap;
    *(uint8 **)(local_b0 + 0x78) = local_f8;
    (**(code **)local_f0)();
  }
  local_a8 = local_98;
  (**(code **)local_18)(*(code **)local_18,mVar19.~r1);
  eVar14.tab = (runtime_itab *)local_a8.tab;
  eVar14.data = local_a8.data;
  return eVar14;
}

